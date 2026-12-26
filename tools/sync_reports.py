#!/usr/bin/env python3
# CompletionRoute :: tools/sync_reports.py
# Copyright (c) 2026 Daniel Bates / Bates LLC.
# SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
"""Sync in-game Reports, Contribute coordinate conflicts, and placement spots to GitHub.

WoW addons cannot reach the network (docs/BLIZZARD_RULES.md). Run this after a play session (and /reload or logout)
to send anonymized reports and coordinate adjustments to GitHub without any background daemon:

  * WRONGTARGET flags (the per-step Report button) -> issues labelled `step-report` on wow-completionist-guide
  * CONFLICT adjustments (Contribute's >5 yd dialog placement check) -> issues labelled `coord-conflict` on
    wow-completionist-guide, with a ready-to-review Data/QuestCoordFixes.lua snippet
  * Combined spots + CONFLICT + WRONGTARGET export -> one `contribution` issue on wow-completionist-data
    (processed by tools/process_issues.py there into areas/*.json, adjustments/*.json, and contributions.sqlite)
  * Any beta bug reports (/cr bug) -> ingested and filed via tools/ingest_beta_reports.py + tools/file_step_issues.py

Never reads, prints, or sends account names, character names, realm names, or local machine paths.
Idempotent: dedupes by fingerprint in tools/.filed_reports.json (gitignored) and checks existing GitHub issue titles.

Usage:
  python3 tools/sync_reports.py --dry-run
  python3 tools/sync_reports.py
  python3 tools/sync_reports.py --wtf "/Applications/World of Warcraft/_forever_/WTF"
"""
import argparse
import hashlib
import json
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools"))
import wowdir  # noqa: E402

ADDON_REPO = "danielalanbates/wow-completionist-guide"
DATA_REPO = "danielalanbates/wow-completionist-data"
STATE_PATH = ROOT / "tools" / ".filed_reports.json"
EMAIL_RE = re.compile(r"[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}")
PATH_RE = re.compile(r"(?:/Users/|/home/|C:\\\\Users\\\\)")

LUA_EXTRACT = r'''
local path = arg[1]
local env = {}
local f = assert(loadfile(path))
setfenv(f, env)
f()
local db = env.CompletionRouteDB or {}
local g = db.contrib or {}
for flavor, keys in pairs(g.spots or {}) do
  for key, cells in pairs(keys) do
    local parts = {}
    for cell, w in pairs(cells) do
      local m, x, y = cell:match("^(%d+),(%-?%d+),(%-?%d+)$")
      if m and type(w) == "number" then
        parts[#parts + 1] = ("%d,%.1f,%.1f,%d"):format(m, x * 0.2, y * 0.2, math.floor(w + 0.5))
      end
    end
    if #parts > 0 then
      table.sort(parts)
      io.write("SPOT\t", flavor, "|", "", "|", key, "|", table.concat(parts, ";"), "\n")
    end
  end
end
for flavor, keys in pairs(g.conflicts or {}) do
  for key, r in pairs(keys) do
    io.write(("CONFLICT\t%s|%s|%s|%d|%.1f,%.1f|%.1f,%.1f|%d|%d\n"):format(
      flavor, "", key, tonumber(r.zone) or 0, tonumber(r.sx) or 0, tonumber(r.sy) or 0,
      tonumber(r.px) or 0, tonumber(r.py) or 0, tonumber(r.yd) or 0, tonumber(r.n) or 1))
  end
end
for flavor, keys in pairs(g.wrongTarget or {}) do
  for key, r in pairs(keys) do
    local sc = (r.sx and r.sx >= 0 and r.sy and r.sy >= 0) and ("%.1f,%.1f"):format(r.sx, r.sy) or "none"
    local pc = (r.px and r.px >= 0 and r.py and r.py >= 0) and ("%.1f,%.1f"):format(r.px, r.py) or "none"
    local tg = (r.tid and r.tid > 0 and r.tkind) and (r.tkind .. ":" .. r.tid) or "0"
    io.write(("WRONGTARGET\t%s|%s|%s|%s|%d|%s|%d|%s|%s|%d\n"):format(
      flavor, "", key, tostring(r.action or ""), tonumber(r.zone) or 0, sc,
      tonumber(r.pmap) or 0, pc, tg, tonumber(r.n) or 1))
  end
end
if db.bugReports and next(db.bugReports) then io.write("HAS_BUG_REPORTS\t1\n") end
'''


def check_clean_text(text):
    if EMAIL_RE.search(text):
        raise ValueError("refusing to send text containing an email address")
    if PATH_RE.search(text):
        raise ValueError("refusing to send text containing a local machine path")


def find_sv_files(wtf_root=None):
    if wtf_root:
        p = Path(wtf_root)
        return sorted(p.rglob("CompletionRoute.lua")) if p.is_dir() else []
    wow = wowdir.find()
    found = []
    for d in sorted(wow.glob("_*_/WTF")):
        found.extend(sorted(d.rglob("CompletionRoute.lua")))
    return found


def extract_sv(path):
    lj = shutil.which("luajit") or shutil.which("lua5.1") or shutil.which("lua")
    if not lj:
        raise RuntimeError("luajit (or lua 5.1) is required to read SavedVariables")
    r = subprocess.run([lj, "-e", LUA_EXTRACT.replace("arg[1]", json.dumps(str(path)))],
                       capture_output=True, text=True)
    if r.returncode != 0:
        raise RuntimeError("failed to parse a SavedVariables file")
    spots, conflicts, reports, has_bugs = [], [], [], False
    for ln in r.stdout.splitlines():
        if "\t" not in ln:
            continue
        kind, payload = ln.split("\t", 1)
        if kind == "SPOT":
            spots.append(payload)
        elif kind == "CONFLICT":
            conflicts.append("CONFLICT|" + payload)
        elif kind == "WRONGTARGET":
            reports.append("WRONGTARGET|" + payload)
        elif kind == "HAS_BUG_REPORTS":
            has_bugs = True
    return spots, conflicts, reports, has_bugs


def lookup_step_title(flavor, key):
    m = re.fullmatch(r"([AT]):(\d+)", key)
    if not m:
        return None
    act, qid = m.group(1), m.group(2)
    guide = ROOT / "CompletionRoute" / "Guides" / f"Imported_Wiki_{flavor}.lua"
    if not guide.exists():
        return None
    pat = re.compile(rf"^{act} ([^|]+)\|QID\|{qid}\|", re.M)
    hit = pat.search(guide.read_text(encoding="utf-8", errors="ignore"))
    return hit.group(1).strip() if hit else None


def load_state(path):
    if not path.exists():
        return {"reports": [], "conflicts": [], "contrib_hashes": []}
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except Exception:
        return {"reports": [], "conflicts": [], "contrib_hashes": []}


def save_state(path, state):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(state, indent=2, sort_keys=True) + "\n", encoding="utf-8")


def existing_titles(repo):
    r = subprocess.run(["gh", "issue", "list", "--repo", repo, "--state", "all", "--limit", "500",
                        "--json", "title"], capture_output=True, text=True)
    if r.returncode != 0:
        return set()
    return {item["title"] for item in json.loads(r.stdout or "[]")}


def ensure_label(repo, label, desc, dry_run):
    if dry_run:
        return
    subprocess.run(["gh", "label", "create", label, "--repo", repo, "--description", desc, "--force"],
                   capture_output=True)


def create_issue(repo, label, title, body, dry_run):
    check_clean_text(title + "\n" + body)
    if dry_run:
        print(f"DRY-RUN [{repo}] ({label}) {title}")
        return "dry-run"
    r = subprocess.run(["gh", "issue", "create", "--repo", repo, "--title", title, "--body", body, "--label", label],
                       capture_output=True, text=True)
    if r.returncode != 0:
        raise RuntimeError(r.stderr.strip() or "gh issue create failed")
    return r.stdout.strip()


def build_report_issue(line):
    parts = line.split("|")
    _, flavor, _build, key, action, zone, sc, pmap, pc, target, cnt = parts
    title_hint = lookup_step_title(flavor, key)
    label = f"{key} {title_hint}" if title_hint else key
    title = f"[report][{flavor}] {label} (zone {zone})"
    fp = hashlib.sha256(f"wt|{flavor}|{key}|{action}|{zone}|{sc}|{pmap}|{pc}|{target}".encode()).hexdigest()[:16]
    body = "\n".join([
        f"In-game **Report** button entry (fingerprint `{fp}`). No character, realm, or account names stored.",
        "",
        "| Field | Value |",
        "| :--- | :--- |",
        f"| Flavor | `{flavor}` |",
        f"| Step key | `{key}`{(' (' + title_hint + ')') if title_hint else ''} |",
        f"| Action | `{action}` |",
        f"| Guide zone / coords | `{zone}` / `{sc}` |",
        f"| Player map / coords | `{pmap}` / `{pc}` |",
        f"| Target id | `{target}` |",
        f"| Count | `{cnt}` |",
        "",
        "Raw contribution line:",
        "```",
        line,
        "```",
    ])
    return fp, title, body


def build_conflict_issue(line):
    parts = line.split("|")
    _, flavor, _build, key, zone, sc, pc, yd, cnt = parts
    title_hint = lookup_step_title(flavor, key)
    label = f"{key} {title_hint}" if title_hint else key
    title = f"[coord-fix][{flavor}] {label} ({yd} yd off in zone {zone})"
    fp = hashlib.sha256(f"cf|{flavor}|{key}|{zone}|{sc}|{pc}".encode()).hexdigest()[:16]
    fix_line = None
    if re.fullmatch(r"[AT]:\d+", key) and pc != "none" and sc != "none":
        act, qid = key.split(":")
        px, py = pc.split(",")
        fix_line = f'NS.QuestCoordFixes["{act}|{qid}||{zone}|{sc}"] = {{ {zone}, {px}, {py} }}'
    lines = [
        f"In-game Contribute placement conflict (fingerprint `{fp}`). No character, realm, or account names stored.",
        "",
        "| Field | Value |",
        "| :--- | :--- |",
        f"| Flavor | `{flavor}` |",
        f"| Step key | `{key}`{(' (' + title_hint + ')') if title_hint else ''} |",
        f"| Zone | `{zone}` |",
        f"| Guide coords | `{sc}` |",
        f"| Actual dialog coords | `{pc}` |",
        f"| Distance | `{yd} yd` |",
        f"| Count | `{cnt}` |",
    ]
    if fix_line:
        lines += ["", "Candidate `CompletionRoute/Data/QuestCoordFixes.lua` entry:", "```lua", fix_line, "```"]
    lines += ["", "Raw contribution line:", "```", line, "```"]
    return fp, title, "\n".join(lines)


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--wtf", help="Custom WTF directory (defaults to wowdir.find()/*/WTF)")
    ap.add_argument("--state", default=str(STATE_PATH), help="Dedup state JSON (gitignored)")
    ap.add_argument("--dry-run", action="store_true", help="Print actions without calling gh issue create")
    ap.add_argument("--skip-data-repo", action="store_true", help="Do not file the combined contribution issue")
    args = ap.parse_args(argv)

    sv_files = find_sv_files(args.wtf)
    if not sv_files:
        print("No CompletionRoute.lua SavedVariables files found.")
        return 0

    all_spots, all_conflicts, all_reports = {}, {}, {}
    any_bugs = False
    for path in sv_files:
        spots, cfs, wts, has_bugs = extract_sv(path)
        for s in spots:
            all_spots[s] = True
        for c in cfs:
            all_conflicts[c] = True
        for w in wts:
            all_reports[w] = True
        if has_bugs:
            any_bugs = True

    print(f"Scanned {len(sv_files)} SavedVariables file(s): {len(all_spots)} spot line(s), "
          f"{len(all_conflicts)} conflict(s), {len(all_reports)} report(s), bugReports={any_bugs}")

    state_path = Path(args.state)
    state = load_state(state_path)
    seen_r = set(state.get("reports", []))
    seen_c = set(state.get("conflicts", []))
    seen_h = set(state.get("contrib_hashes", []))
    addon_titles = set() if args.dry_run else existing_titles(ADDON_REPO)

    filed_r = filed_c = filed_d = 0
    if all_reports:
        ensure_label(ADDON_REPO, "step-report", "In-game Report button flag", args.dry_run)
    for line in sorted(all_reports):
        fp, title, body = build_report_issue(line)
        if fp in seen_r or title in addon_titles:
            continue
        url = create_issue(ADDON_REPO, "step-report", title, body, args.dry_run)
        print(f"report -> {url}")
        if not args.dry_run:
            seen_r.add(fp)
            addon_titles.add(title)
        filed_r += 1

    if all_conflicts:
        ensure_label(ADDON_REPO, "coord-conflict", "Contribute coordinate placement conflict", args.dry_run)
    for line in sorted(all_conflicts):
        fp, title, body = build_conflict_issue(line)
        if fp in seen_c or title in addon_titles:
            continue
        url = create_issue(ADDON_REPO, "coord-conflict", title, body, args.dry_run)
        print(f"conflict -> {url}")
        if not args.dry_run:
            seen_c.add(fp)
            addon_titles.add(title)
        filed_c += 1

    export_lines = sorted(all_spots) + sorted(all_conflicts) + sorted(all_reports)
    if export_lines and not args.skip_data_repo:
        payload = "\n".join(export_lines) + "\n"
        h = hashlib.sha256(payload.encode("utf-8")).hexdigest()[:16]
        title = f"Location contribution & placement adjustments ({h[:8]})"
        data_titles = set() if args.dry_run else existing_titles(DATA_REPO)
        if h not in seen_h and title not in data_titles:
            body = "\n".join([
                "### Export text",
                "```",
                payload.rstrip("\n"),
                "```",
                "",
                "- [x] I confirm this export contains only anonymized map positions and game IDs.",
            ])
            ensure_label(DATA_REPO, "contribution", "Player location contribution", args.dry_run)
            url = create_issue(DATA_REPO, "contribution", title, body, args.dry_run)
            print(f"contribution -> {url}")
            if not args.dry_run:
                seen_h.add(h)
            filed_d = 1

    if not args.dry_run:
        state["reports"] = sorted(seen_r)
        state["conflicts"] = sorted(seen_c)
        state["contrib_hashes"] = sorted(seen_h)
        save_state(state_path, state)

    if any_bugs and not args.dry_run:
        subprocess.run([sys.executable, str(ROOT / "tools" / "ingest_beta_reports.py")], cwd=ROOT, check=False)
        subprocess.run([sys.executable, str(ROOT / "tools" / "file_step_issues.py")], cwd=ROOT, check=False)

    print(f"done: reports_filed={filed_r} conflicts_filed={filed_c} data_issues_filed={filed_d}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
