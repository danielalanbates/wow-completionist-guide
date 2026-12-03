#!/usr/bin/env python3
# CompletionRoute :: tools/gen_obj_spots.py
# Copyright (c) 2026 Daniel Bates / Bates LLC.
# SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE).
# https://batesai.org  help@batesai.org
"""Where the objectives are, for quests whose guide has no objective step -> CompletionRoute/Data/ObjSpots_<flavor>.lua
(generated, gitignored).

    sh tools/questie/fetch_questie.sh          # tools/db2/questie/<source>.sqlite (or extract + build by hand)
    python3 tools/gen_obj_spots.py [--out CompletionRoute/Data] [flavor ...]

The Warcraft Wiki gives many quests an accept and a turn-in but no objective rows.  Core/Progress.lua stands an
"objectives" step in for the turn-in while the client says the quest is not complete; the client's own map marker places
it when there is one, and this file when there is not.  One point per objective: the spawn with the most other spawns of
that objective around it (a real spawn, never an average that could fall in a lake).

NS.ObjSpots[quest] = "idx:uiMap:x:y;..."   idx = objective number as the client lists it (1-based), x / y in map %.
Facts only (ids, coordinates) from the community quest database (GPLv3; CREDITS.md, docs/EMU_DATA.md).
"""
import argparse
import datetime
import re
import sqlite3
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
QDB = ROOT / "tools" / "db2" / "questie"
GUIDES = ROOT / "CompletionRoute" / "Guides"
# flavor -> databases, the first that knows the quest wins.  Retail has none: its client marks every quest itself.
SOURCES = {"era": ("classic",), "tbc": ("tbc",), "mop": ("mop",), "forever": ("forever", "classic")}
OBJECTIVE_ACTIONS = set("CKlUBb")
LINE = re.compile(r"^(\S) .*?\|QID\|([\d;&^]+)\|")
RADIUS = 4.0            # map percent: spawns this close count as one area
SAMPLE = 400            # densest-point search is quadratic: thin very large spawn lists evenly


def quests_without_objectives(flavor):
    """Quests whose wiki guide hands them in but never says where to do them."""
    acts = {}
    path = GUIDES / f"Imported_Wiki_{flavor}.lua"
    with open(path, encoding="utf-8", errors="replace") as f:
        for ln in f:
            m = LINE.match(ln)
            if m:
                for q in re.split(r"[;&^]", m.group(2)):
                    if q:
                        acts.setdefault(int(q), set()).add(m.group(1))
    return {q for q, a in acts.items() if a & {"T", "t"} and not a & OBJECTIVE_ACTIONS}


def densest(points):
    """(map, x, y): the real spawn with the most spawns of the same map within RADIUS."""
    by_map = {}
    for m, x, y in points:
        by_map.setdefault(m, []).append((x, y))
    best = None
    for m in sorted(by_map, key=lambda k: (-len(by_map[k]), k)):
        pts = sorted(by_map[m])
        if len(pts) > SAMPLE:
            pts = pts[::len(pts) // SAMPLE + 1]
        for x, y in pts:
            n = sum(1 for a, b in pts if (a - x) ** 2 + (b - y) ** 2 <= RADIUS ** 2)
            if best is None or n > best[0]:
                best = (n, m, x, y)
    return None if best is None else best[1:]


def spots(db, quest):
    """{client objective number: (map, x, y)} or {}"""
    rows = db.execute("select idx, kind, entry from obj where quest=? order by idx, kind, entry", (quest,)).fetchall()
    groups = {}
    for idx, kind, entry in rows:
        groups.setdefault(idx, []).append((kind, entry))
    out = {}
    for idx, ents in groups.items():
        pts = []
        for kind, entry in sorted(set(ents)):
            pts += db.execute("select map, x, y from spawn where kind=? and entry=?", (kind, entry)).fetchall()
        p = densest([(m, x, y) for m, x, y in pts if 0 < x < 100 and 0 < y < 100])
        if p:
            out[idx + 1] = p
    return out


def guide_quests(flavor):
    wanted = set()
    with open(GUIDES / f"Imported_Wiki_{flavor}.lua", encoding="utf-8", errors="replace") as f:
        for ln in f:
            m = LINE.match(ln)
            if m:
                wanted.update(int(q) for q in re.split(r"[;&^]", m.group(2)) if q)
    return wanted


def database_quests(dbs):
    out = set()
    for db in dbs:
        out.update(r[0] for r in db.execute("select quest from rel union select quest from obj"))
    return out


def place(db, ents):
    """"map,x,y" of the densest spawn of these (kind, entry), "0,0,0" when there is none"""
    pts = []
    for kind, entry in sorted(set(ents)):
        pts += db.execute("select map, x, y from spawn where kind=? and entry=?", ("c" if kind == "v" else kind, entry)).fetchall()
    p = densest([(m, x, y) for m, x, y in pts if 0 < x < 100 and 0 < y < 100])
    return "%d,%.1f,%.1f" % p if p else "0,0,0"


def extra_quests(flavor, paths):
    """{quest: "map,x,y,map,x,y"}: quests the community database has and the wiki guides do not (new quests of a game
    version): where the objective is and where it is handed in.  The add-on uses a row only for a quest in the log."""
    dbs = [sqlite3.connect(p) for p in paths]
    known, out = guide_quests(flavor), {}
    for q in sorted(database_quests(dbs[:1]) - known):      # the version's own database only
        db = dbs[0]
        targets = db.execute("select idx, kind, entry from obj where quest=? order by idx", (q,)).fetchall()
        first = [(k, e) for i, k, e in targets if i == targets[0][0]] if targets else []
        enders = db.execute("select kind, entry from rel where quest=? and role='end' and via=0", (q,)).fetchall()
        row = place(db, first) + "," + place(db, enders)
        if row != "0,0,0,0,0,0":
            out[q] = row
    for db in dbs:
        db.close()
    return out


def extra_objectives(paths, quests):
    """{quest: "idx,map,x,y,item;..."}: for the quests only the database has, EVERY objective (idx 1-based, item 0 when
    it is not an item), so each gets its own step and ticks off on its own."""
    db = sqlite3.connect(paths[0])
    out = {}
    for q in sorted(quests):
        groups = {}
        for idx, kind, entry, via in db.execute("select idx, kind, entry, via from obj where quest=? order by idx, kind, entry", (q,)):
            groups.setdefault(idx, []).append((kind, entry, via))
        if len(groups) < 2:
            continue
        parts = []
        for idx, ents in sorted(groups.items()):
            item = min((v for _, _, v in ents if v > 0), default=0)
            parts.append("%d,%s,%d" % (idx + 1, place(db, [(k, e) for k, e, _ in ents]), item))
        out[q] = ";".join(parts)
    db.close()
    return out


def creature_objectives(flavor, paths):
    """{quest: "1,2"}: the client objective numbers that are done by killing a creature or looting one (every target or
    drop source of that objective is a creature).  Used for the kill symbol on the arrow."""
    out = {}
    dbs = [sqlite3.connect(p) for p in paths]
    for q in sorted(guide_quests(flavor) | database_quests(dbs[:1])):
        for db in dbs:
            rows = db.execute("select idx, kind from obj where quest=?", (q,)).fetchall()
            if rows:
                kinds = {}
                for idx, kind in rows:
                    kinds.setdefault(idx + 1, set()).add(kind)
                kill = [str(i) for i, k in sorted(kinds.items()) if k == {"c"}]
                if kill:
                    out[q] = ",".join(kill)
                break
    for db in dbs:
        db.close()
    return out


def two_step(flavor, paths):
    """{quest: "item,how,map,x,y,map,x,y;..."}: quests that need an item first and then do something with it.  Per such
    item: how it is got (1 off a creature, 2 bought from a vendor, 0 otherwise), where, and where the objective is (where
    the item is used).  Zeros where the database has no place."""
    out = {}
    dbs = [sqlite3.connect(p) for p in paths]
    spot = place
    for q in sorted(guide_quests(flavor) | database_quests(dbs[:1])):
        for db in dbs:
            if not db.execute("select 1 from sqlite_master where name='part'").fetchone():
                continue
            rows = db.execute("select item, kind, entry from part where quest=? order by item, kind, entry", (q,)).fetchall()
            if not rows:
                continue
            items = {}
            for item, kind, entry in rows:
                items.setdefault(item, [])
                if kind:
                    items[item].append((kind, entry))
            targets = db.execute("select kind, entry from obj where quest=?", (q,)).fetchall()
            used = spot(db, [t for t in targets if t[0] == "g"] or targets)
            parts = []
            for item, src in sorted(items.items()):
                drops = [x for x in src if x[0] != "v"]
                how = 1 if any(k == "c" for k, _ in drops) else (2 if not drops and src else 0)
                parts.append("%d,%d,%s,%s" % (item, how, spot(db, drops or src), used))
            out[q] = ";".join(parts)
            break
    for db in dbs:
        db.close()
    return out


def collect(flavor, paths):
    dbs = [sqlite3.connect(p) for p in paths]
    out = {}
    wanted = quests_without_objectives(flavor)
    for q in sorted(wanted):
        for db in dbs:
            s = spots(db, q)
            if s:
                out[q] = ";".join(f"{i}:{m}:{x:.1f}:{y:.1f}" for i, (m, x, y) in sorted(s.items()))
                break
    for db in dbs:
        db.close()
    return out, len(wanted)


def write(path, flavor, rows, kills, parts, extra, several=()):
    day = datetime.date.today().isoformat()
    guard = "(NS.dataFlavor or NS.flavor)"
    path.write_text(
        f"-- Completionist's Guide :: {path.name} - GENERATED {day} by tools/gen_obj_spots.py\n"
        f"-- Where the objectives are, for {flavor} quests whose guide has no objective step: [quest] =\n"
        "-- \"objective:uiMap:x:y;...\".  Ids and coordinates only, from community quest databases (CREDITS.md).\n"
        f"local _, NS = ...\nif {guard} ~= \"{flavor}\" then return end\nNS.ObjSpots = {{\n"
        + "".join(f'[{q}]="{v}",\n' for q, v in sorted(rows.items())) + "}\n"
        "-- objectives done by killing (or looting) a creature: [quest] = \"objective,...\"\nNS.ObjKill = {\n"
        + "".join(f'[{q}]="{v}",\n' for q, v in sorted(kills.items())) + "}\n"
        "-- two-step quests: [quest] = \"item,fromCreature,getMap,x,y,useMap,x,y;...\"\nNS.QuestParts = {\n"
        + "".join(f'[{q}]="{v}",\n' for q, v in sorted(parts.items())) + "}\n"
        "-- quests no guide has, used only while in the log: [quest] = \"objectiveMap,x,y,turnInMap,x,y\"\nNS.ExtraQuests = {\n"
        + "".join(f'[{q}]="{v}",\n' for q, v in sorted(extra.items())) + "}\n"
        "-- ...and each objective of those with several: [quest] = \"idx,map,x,y,item;...\"\nNS.ExtraObjectives = {\n"
        + "".join(f'[{q}]="{v}",\n' for q, v in sorted(dict(several).items())) + "}\n", encoding="utf-8")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("flavors", nargs="*", default=list(SOURCES))
    ap.add_argument("--out", type=Path, default=ROOT / "CompletionRoute" / "Data")
    a = ap.parse_args()
    for flavor in a.flavors or list(SOURCES):
        paths = [QDB / f"{n}.sqlite" for n in SOURCES[flavor] if (QDB / f"{n}.sqlite").exists()]
        if not paths:
            raise SystemExit(f"{flavor}: no database in {QDB} (run tools/questie/fetch_questie.sh)")
        rows, wanted = collect(flavor, paths)
        kills = creature_objectives(flavor, paths)
        parts = two_step(flavor, paths)
        extra = extra_quests(flavor, paths)
        several = extra_objectives(paths, extra)
        write(a.out / f"ObjSpots_{flavor}.lua", flavor, rows, kills, parts, extra, several)
        print(f"{flavor}: {wanted} quests without an objective step, {len(rows)} placed; {len(kills)} quests with kill "
              f"objectives; {len(parts)} two-step quests; {len(extra)} quests only the database has "
              f"({len(several)} with several objectives)")


if __name__ == "__main__":
    main()
