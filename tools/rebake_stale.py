#!/usr/bin/env python3
# CompletionRoute :: tools/rebake_stale.py
# Copyright (c) 2026 Daniel Bates / Bates LLC. All rights reserved.
# Licensed under PolyForm Noncommercial 1.0.0 + 10% commercial-revenue rider (see LICENSE).
# https://batesai.org  help@batesai.org
"""Re-bake only the STALE entries of CompletionRoute/Data/RouteOrder_<flavor>.lua and keep every current one.

    CR_TMP=/some/dir /path/to/venv/bin/python tools/rebake_stale.py [flavor ...]

tools/bake_resume.py keeps its solved rows in $CR_TMP/routeopt; when that folder is gone (a cleared work dir) a plain
run would re-solve every guide (hours).  This finds the entries whose step count or checksum no longer matches their
guide, bakes just those (bake_resume.py --only-file, gate on), and merges the entries that were still current back into
the file the bake wrote.  Safe to run again: a finished flavor has nothing stale left.  Needs OR-Tools.
"""
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ENTRY = re.compile(r'^O\[(".*?")\] = \{ n = (\d+), sum = (\d+),')


def entries(path):
    """{id: (n, sum, line)} of a RouteOrder file"""
    out = {}
    if path.exists():
        for line in path.read_text(encoding="utf-8").splitlines():
            m = ENTRY.match(line)
            if m:
                out[json.loads(m.group(1))] = (int(m.group(2)), int(m.group(3)), line)
    return out


def current(flavor, work):
    """{id: (n, sum)} of the guides as they are now"""
    listing = work / f"list_{flavor}.jsonl"
    subprocess.run(["luajit", "tools/cost_matrix.lua", flavor, "--list", "--out", str(listing)], cwd=ROOT,
                   capture_output=True, check=True)
    out = {}
    with open(listing, encoding="utf-8") as f:
        for line in f:
            r = json.loads(line)
            out[r["id"]] = (r["n"], r["sum"])
    return out


def main():
    flavors = sys.argv[1:] or ["forever", "era", "tbc", "mop", "retail"]
    work = Path(tempfile.mkdtemp(prefix="rebake_stale_"))
    failed = []
    for flavor in flavors:
        path = ROOT / "CompletionRoute" / "Data" / f"RouteOrder_{flavor}.lua"
        old = entries(path)
        now = current(flavor, work)
        good = {i: v for i, v in old.items() if now.get(i) == (v[0], v[1])}
        stale = sorted(i for i in old if i in now and i not in good)
        print(f"{flavor}: {len(old)} entries, {len(good)} current, {len(stale)} stale", flush=True)
        if not stale:
            continue
        backup = work / path.name
        shutil.copy2(path, backup)
        ids = work / f"stale_{flavor}.txt"
        ids.write_text("\n".join(stale) + "\n", encoding="utf-8")
        run = subprocess.run([sys.executable, "tools/bake_resume.py", "--flavors", flavor,
                              "--only-file", f"{flavor}={ids}", "--min-free-gb", "9"], cwd=ROOT)
        new = entries(path)
        if run.returncode != 0:
            shutil.copy2(backup, path)          # keep the file we had; the solved rows stay in CR_TMP for a re-run
            failed.append(flavor)
            continue
        # the header of whatever the bake wrote (or the old one when it wrote nothing), then old-and-current + new
        header = [ln for ln in path.read_text(encoding="utf-8").splitlines() if not ENTRY.match(ln)]
        merged = {i: v[2] for i, v in good.items()}
        merged.update({i: v[2] for i, v in new.items() if now.get(i) == (v[0], v[1])})
        part = path.with_suffix(".lua.part")
        part.write_text("\n".join(header + [merged[i] for i in sorted(merged)]) + "\n", encoding="utf-8")
        os.replace(part, path)
        print(f"{flavor}: wrote {len(merged)} entries ({len(merged) - len(good)} re-baked)", flush=True)
    if failed:
        print("FAILED: " + ", ".join(failed))
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
