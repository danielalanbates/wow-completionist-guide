#!/usr/bin/env python3
# CompletionRoute :: tools/emu/resolve_far.py
# Copyright (c) 2026 Daniel Bates / Bates LLC. All rights reserved.
# Licensed under PolyForm Noncommercial 1.0.0 + 10% commercial-revenue rider (see LICENSE).
# https://batesai.org  help@batesai.org
"""Settle the 'far' rows of audit_emu_all.py with a third, independent source (community quest database,
tools/db2/questie/<src>.sqlite; spawns already in uiMap %).

  third source within 3 units of the SERVER point and >8 from the guide point -> guide point replaced by server point
  third source within 3 units of the GUIDE point                             -> guide kept (verdict keep)
  otherwise                                                                  -> undecided (no third source / disagree)

    python3 tools/emu/resolve_far.py AUDIT.sqlite [--fix]     (writes table emu_far_verdict into AUDIT.sqlite)
Retail has no third source and stays undecided.
"""
import re
import sqlite3
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
GUIDES = ROOT / "CompletionRoute" / "Guides"
Q = ROOT / "tools" / "db2" / "questie"
SRC = {"era": ["classic"], "forever": ["forever", "classic"], "tbc": ["tbc"], "mop": ["mop", "cata"]}
M = re.compile(r"\|M\|([\d.]+),([\d.]+)")


def qpoints(dbs, act, qid, zone):
    pts = []
    for db in dbs:
        if act in "AT":
            ents = db.execute("select kind, entry from rel where quest=? and role=?",
                              (qid, "start" if act == "A" else "end")).fetchall()
        else:
            ents = db.execute("select kind, entry from obj where quest=?", (qid,)).fetchall()
        for k, e in ents:
            pts += db.execute("select x, y from spawn where kind=? and entry=? and map=?", (k, e, zone)).fetchall()
        if pts:
            return pts
    return pts


def mind(pts, x, y):
    return min(((px - x) ** 2 + (py - y) ** 2) ** .5 for px, py in pts)


def main(audit, fix):
    a = sqlite3.connect(audit)
    a.executescript("drop table if exists emu_far_verdict; create table emu_far_verdict(flavor, category, file, "
                    "line int, qid int, act, verdict, d_third_guide real, d_third_server real, fixed int);")
    dbs = {fl: [sqlite3.connect(Q / f"{s}.sqlite") for s in ss if (Q / f"{s}.sqlite").exists()] for fl, ss in SRC.items()}
    files = {}
    tally = {}
    for fl, cat, fn, ln, qid, act, gz, gx, gy, ex, ey in a.execute(
            "select flavor, category, file, line, qid, act, guide_zone, guide_x, guide_y, emu_x, emu_y "
            "from emu_audit where status='far' order by file, line").fetchall():
        verdict, dg, ds, fixed = "undecided", None, None, 0
        pts = qpoints(dbs.get(fl, []), act, qid, gz) if gz else []
        if pts:
            dg, ds = round(mind(pts, gx, gy), 2), round(mind(pts, ex, ey), 2)
            if dg <= 3:
                verdict = "keep"
            elif ds <= 3:
                verdict = "replace"
        if verdict == "replace" and fix:
            lines = files.setdefault(fn, (GUIDES / fn).read_text(encoding="utf-8").split("\n"))
            s = lines[ln - 1]
            m = M.search(s)
            if m and f"|QID|{qid}|" in s and s[0] == act:
                s = (s[:m.start()] + f"|M|{ex:.1f},{ey:.1f}" + s[m.end():]).rstrip("|")
                tag = "(location: server spawn data and community quest database agree)"
                lines[ln - 1] = s + (" " if "|N|" in s else "|N|") + tag + "|"
                fixed = 1
        tally[(fl, verdict)] = tally.get((fl, verdict), 0) + 1
        a.execute("insert into emu_far_verdict values (?,?,?,?,?,?,?,?,?,?)", (fl, cat, fn, ln, qid, act, verdict, dg, ds, fixed))
    a.commit()
    for fn, lines in files.items():
        (GUIDES / fn).write_text("\n".join(lines), encoding="utf-8")
    for k in sorted(tally):
        print(*k, tally[k])


if __name__ == "__main__":
    main(sys.argv[1], "--fix" in sys.argv)
