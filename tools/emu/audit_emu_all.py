#!/usr/bin/env python3
# CompletionRoute :: tools/emu/audit_emu_all.py
# Copyright (c) 2026 Daniel Bates / Bates LLC. All rights reserved.
# Licensed under PolyForm Noncommercial 1.0.0 + 10% commercial-revenue rider (see LICENSE).
# https://batesai.org  help@batesai.org
"""Offline server-data audit of EVERY A/T/C quest step in every shipped guide (all categories, all flavors) against
the emulator spawn databases (tools/db2/emu/*.sqlite).  Each step is placed again from the server's own NPC/object
spawns and compared with the guide's point.

    python3 tools/emu/audit_emu_all.py OUT.sqlite [--fix]

status: ok (<=3 map units) | near (<=8) | far (>8) | missing_fixable (no point, server has one)
        | no_reference (server data cannot place it in the step's zone)
--fix   writes the server point into steps that have none (missing_fixable).  Points the guide already has are never
        overwritten: wiki and server disagree for legitimate reasons (phasing, moved NPCs), so 'far' is a review list.
"""
import re
import sqlite3
import sys
import time
from pathlib import Path

sys.path[:0] = [str(Path(__file__).resolve().parents[1] / "wiki"), str(Path(__file__).resolve().parent)]
import wikimaps  # noqa: E402
import emu_points as EP  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
GUIDES = ROOT / "CompletionRoute" / "Guides"
CATS = ("Wiki", "Dungeons", "Achievements", "Missions", "QuestLines", "Spine", "Professions", "Legacy")
M = re.compile(r"\|M\|([\d.]+),([\d.]+)")
ZID = re.compile(r"\|Z\|(\d+)")


def main(out, fix):
    db = sqlite3.connect(out)
    db.executescript("""drop table if exists emu_audit; drop table if exists emu_audit_summary;
        create table emu_audit(flavor, category, file, line int, qid int, act, status, guide_zone int, guide_x real,
            guide_y real, emu_zone int, emu_x real, emu_y real, dist real);
        create table emu_audit_summary(flavor, category, steps int, ok int, near int, far int, missing_fixable int,
            no_reference int, fixed int, run_at);""")
    atlas = wikimaps.Atlas()
    for f in sorted(GUIDES.glob("Imported_*_*.lua")):
        cat, fl = f.stem.split("_")[1], f.stem.split("_")[2]
        if cat not in CATS or fl not in atlas.sets:
            continue
        e = EP.EmuPoints(fl, atlas.sets[fl])
        if not e.sources:
            continue
        lines = f.read_text(encoding="utf-8").split("\n")
        cnt = dict(ok=0, near=0, far=0, missing_fixable=0, no_reference=0)
        fixed, rows = 0, []
        for i, ln in enumerate(lines):
            if not EP.STEP.match(ln):
                continue
            m = M.search(ln)
            probe = ln[:m.start()] + ln[m.end():] if m else ln
            new = e.fill_line(probe)
            n = new and M.search(new)
            gz = ZID.search(ln)
            ez = new and ZID.search(new)
            gx, gy = (float(m.group(1)), float(m.group(2))) if m else (None, None)
            ex, ey = (float(n.group(1)), float(n.group(2))) if n else (None, None)
            d = None
            if not n:
                st = "no_reference"
            elif not m:
                st = "missing_fixable"
                if fix:
                    lines[i] = new
                    fixed += 1
            else:
                d = round(((gx - ex) ** 2 + (gy - ey) ** 2) ** .5, 2)
                st = "ok" if d <= 3 else "near" if d <= 8 else "far"
            cnt[st] += 1
            rows.append((fl, cat, f.name, i + 1, int(EP.STEP.match(ln).group(2)), ln[0], st,
                         gz and int(gz.group(1)), gx, gy, ez and int(ez.group(1)), ex, ey, d))
        db.executemany("insert into emu_audit values (?,?,?,?,?,?,?,?,?,?,?,?,?,?)", rows)
        db.execute("insert into emu_audit_summary values (?,?,?,?,?,?,?,?,?,?)",
                   (fl, cat, len(rows), *cnt.values(), fixed, time.strftime("%Y-%m-%d %H:%M")))
        db.commit()
        if fix and fixed:
            f.write_text("\n".join(lines), encoding="utf-8")
        print(f"{fl:8} {cat:12} steps {len(rows):6}  " + "  ".join(f"{k} {v}" for k, v in cnt.items())
              + f"  fixed {fixed}", flush=True)


if __name__ == "__main__":
    main(sys.argv[1], "--fix" in sys.argv)
