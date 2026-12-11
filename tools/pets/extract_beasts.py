#!/usr/bin/env python3
# CompletionRoute :: tools/pets/extract_beasts.py
# Copyright (c) 2026 Daniel Bates / Bates LLC.
# SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
"""Writes tools/pets/classic_beasts.tsv from a cmangos classic-db dump (GPL-3.0; facts only): the tameable wolves, cats
and spiders, and every creature named in tools/pets/teachers.tsv, with levels, rank and spawn points (world coordinates).
    python3 tools/pets/extract_beasts.py ClassicDB_1_12_1_z2815.sql.gz
The dump is Full_DB/ of https://github.com/cmangos/classic-db."""
import gzip
import re
import sys
from collections import defaultdict
from pathlib import Path

PETS = Path(__file__).resolve().parent
FAMILY = {"1": "wolf", "2": "cat", "3": "spider"}
TABLES = {"creature_template", "creature", "creature_spawn_entry", "spawn_group", "spawn_group_entry", "spawn_group_spawn"}
TOKEN = re.compile(r"'(?:[^'\\]|\\.|'')*'|[^,()'\s][^,()]*|[(),]")
GRID = 80.0     # one spawn point is kept per GRID x GRID yards


def rows(path):
    """(table, {column: value}) for every row of the wanted tables"""
    cols, creating, taking = {}, None, None
    with gzip.open(path, "rt", encoding="utf-8", errors="replace") as f:
        for line in f:
            if line.startswith("CREATE TABLE `"):
                creating = line.split("`")[1]
                cols[creating] = []
                continue
            if creating:
                m = re.match(r"\s+`(\w+)`", line)
                if m:
                    cols[creating].append(m.group(1))
                elif line.startswith(")"):
                    creating = None
                continue
            if line.startswith("INSERT INTO `"):
                taking = line.split("`")[1]
                if taking not in TABLES:
                    taking = None
                    continue
                line = line.split("VALUES", 1)[1] if "VALUES" in line else ""
            if not taking:
                continue
            cur = None
            for t in TOKEN.findall(line):
                if t == "(" and cur is None:
                    cur = []
                elif t == ")" and cur is not None:
                    yield taking, dict(zip(cols[taking], cur))
                    cur = None
                elif t != "," and cur is not None:
                    t = t.strip()
                    cur.append(t[1:-1].replace("\\'", "'").replace("''", "'") if t.startswith("'") else t)
            if line.rstrip().endswith(";"):
                taking = None


def main():
    with open(PETS / "teachers.tsv", encoding="utf-8") as f:
        teachers = {l.split("\t")[2] for l in f if l[0] != "#" and not l.startswith("ability\t")}
    beasts, spawn, extra, group_of, group_entries, group_type = {}, {}, defaultdict(set), defaultdict(set), defaultdict(set), {}
    for table, r in rows(sys.argv[1]):
        if table == "creature_template":
            tame = r["Family"] in FAMILY and int(r["CreatureTypeFlags"]) & 1
            if tame or r["Name"] in teachers:
                beasts[int(r["Entry"])] = (FAMILY.get(r["Family"], "-"), r["Name"], int(r["MinLevel"]), int(r["MaxLevel"]), int(r["Rank"]))
        elif table == "creature":
            spawn[int(r["guid"])] = (int(r["id"]), int(r["map"]), float(r["position_x"]), float(r["position_y"]))
        elif table == "creature_spawn_entry":
            extra[int(r["guid"])].add(int(r["entry"]))
        elif table == "spawn_group":
            group_type[int(r["Id"])] = int(r["Type"])
        elif table == "spawn_group_entry":
            group_entries[int(r["Id"])].add(int(r["Entry"]))
        elif table == "spawn_group_spawn":
            group_of[int(r["Guid"])].add(int(r["Id"]))
    cells = defaultdict(dict)
    for guid, (entry, m, x, y) in sorted(spawn.items()):
        entries = {entry} if entry else set(extra[guid])
        if not entry:
            for g in group_of[guid]:
                if group_type.get(g) == 0:
                    entries |= group_entries[g]
        for e in entries:
            if e in beasts:
                cells[e].setdefault((m, int(x // GRID), int(y // GRID)), (m, x, y))
    out = ["# Wolves, cats and spiders a hunter can tame, and the ability teachers of teachers.tsv: cmangos/classic-db (GPL-3.0),",
           "# creature_template and spawns.  Facts only.  Written by tools/pets/extract_beasts.py.  spawns = map:x:y (world).",
           "family\tentry\tname\tminLevel\tmaxLevel\trank\tspawns"]
    for e, (fam, name, lo, hi, rank) in sorted(beasts.items(), key=lambda kv: (kv[1][0], kv[0])):
        pts = " ".join("%d:%.0f:%.0f" % p for p in sorted(cells[e].values()))
        out.append("\t".join([fam, str(e), name, str(lo), str(hi), str(rank), pts]))
    (PETS / "classic_beasts.tsv").write_text("\n".join(out) + "\n", encoding="utf-8")
    placed = sum(1 for e in beasts if cells[e])
    print(f"{len(beasts)} beasts, {placed} with spawn points")


if __name__ == "__main__":
    main()
