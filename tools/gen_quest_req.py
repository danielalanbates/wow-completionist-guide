#!/usr/bin/env python3
# CompletionRoute :: tools/gen_quest_req.py
# Copyright (c) 2026 Daniel Bates / Bates LLC.
# SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE).
# https://batesai.org  help@batesai.org
"""Which quests need a trade -> CompletionRoute/Data/QuestReq_<flavor>.lua (generated, gitignored).

    python3 tools/gen_quest_req.py ROWS_DIR [--out CompletionRoute/Data]

ROWS_DIR holds the TSVs of tools/questie/extract_questie.lua (q_<source>.tsv: classic, tbc, mop, forever) and of
tools/att/extract_att.lua (a_<source>.tsv: vanilla, tbc, mists, camelot, standard); only their `req` rows are read.
Each entry is "skill line:skill value:specialization spell".  Facts only (ids); sources are credited in CREDITS.md.
Core/Conditions.lua hides a listed quest from a character without that trade, skill or specialization.
"""
import argparse
import datetime
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
FLAVORS = {"era": ("classic", "vanilla"), "tbc": ("tbc", "tbc"), "mop": ("mop", "mists"),
           "forever": ("forever", "camelot"), "retail": (None, "standard")}
# profession skill lines (riding and class skills are not trades)
TRADES = {129, 164, 165, 171, 182, 185, 186, 197, 202, 333, 356, 393, 755, 773, 794}
# specialization spell -> its trade
SPECS = {9787: 164, 9788: 164, 17039: 164, 17040: 164, 17041: 164, 10656: 165, 10658: 165, 10660: 165,
         28672: 171, 28675: 171, 28677: 171, 26797: 197, 26798: 197, 26801: 197, 20219: 202, 20222: 202}
# quest-log categories that belong to a trade (negative QuestSort ids)
SORTS = {-377: 794, -373: 755, -371: 773, -324: 129, -304: 185, -264: 197, -201: 202, -182: 165, -181: 171,
         -121: 164, -101: 356, -24: 182}


def rows(path):
    if not path.exists():
        raise SystemExit(f"missing {path}")
    with open(path, encoding="utf-8") as f:
        for ln in f:
            if ln.startswith("req\t"):
                yield [int(float(v)) for v in ln.rstrip("\n").split("\t")[1:6]]


def requirement(skill, value, spec, sort):
    """(skill line, value, specialization spell) or None when no trade is involved."""
    if spec in SPECS:
        return SPECS[spec], max(value if skill == SPECS[spec] else 0, 1), spec
    if skill in SPECS:                      # the collection database names a specialization as the skill
        return SPECS[skill], 1, skill
    if skill in TRADES:
        return skill, max(value, 1), 0
    if sort in SORTS:
        return SORTS[sort], 1, 0
    return None


def merge(old, new):
    if old is None or old[0] != new[0]:
        return old or new
    return old[0], max(old[1], new[1]), old[2] or new[2]


# quest-log categories that only run during a holiday or world event
EVENT_SORTS = {-404, -402, -378, -376, -375, -374, -370, -369, -368, -366, -365, -364, -41, -22, -21}


def levels(rows_dir, flavor):
    """({quest: required level * 1000 + quest level}, {holiday and event quests}) from the `lvl` rows."""
    community = FLAVORS[flavor][0]
    lvl, events = {}, set()
    if community:
        with open(rows_dir / f"q_{community}.tsv", encoding="utf-8") as f:
            for ln in f:
                if ln.startswith("lvl\t"):
                    q, req, quest, sort = (int(float(v)) for v in ln.rstrip("\n").split("\t")[1:5])
                    if sort in EVENT_SORTS:
                        events.add(q)
                    if req > 0 or quest > 0:
                        lvl[q] = max(req, 0) * 1000 + min(max(quest, 0), 999)
    return lvl, events


def gone(rows_dir, flavor):
    """{quest: quests that close it once taken or done} from the `gone` rows."""
    out = {}
    community = FLAVORS[flavor][0]
    if community:
        with open(rows_dir / f"q_{community}.tsv", encoding="utf-8") as f:
            for ln in f:
                if ln.startswith("gone\t"):
                    q, other = (int(float(v)) for v in ln.rstrip("\n").split("\t")[1:3])
                    out.setdefault(q, set()).add(other)
    return out


def gone_block(table):
    return "NS.QuestGone = {\n" + "".join(
        f'[{q}]="{",".join(map(str, sorted(v)))}",\n' for q, v in sorted(table.items())) + "}\n"


def rare_starts(rows_dir, flavor):
    """{quest: item} for quests that only an item from a rare creature starts."""
    rare, starts = set(), {}
    community = FLAVORS[flavor][0]
    if community:
        with open(rows_dir / f"q_{community}.tsv", encoding="utf-8") as f:
            for ln in f:
                p = ln.rstrip("\n").split("\t")
                if p[0] == "rare":
                    rare.add(int(p[1]))
                elif p[0] == "rel" and p[2] == "start":
                    starts.setdefault(int(p[1]), []).append((p[3], int(p[4]), int(p[5])))
    return {q: min(v for _, _, v in s) for q, s in starts.items()
            if all(kind == "c" and via > 0 and entry in rare for kind, entry, via in s)}


def rare_block(table):
    return "NS.QuestRare = {\n" + "".join(f"[{q}]={v},\n" for q, v in sorted(table.items())) + "}\n"


def repeat_quests(rows_dir, flavor):
    """Quest IDs marked repeatable, daily, weekly or monthly in QuestieDB."""
    out = set()
    community = FLAVORS[flavor][0]
    path = community and (rows_dir / f"q_{community}.tsv")
    if path and path.exists():
        with open(path, encoding="utf-8") as f:
            for ln in f:
                if ln.startswith("repeat\t"):
                    out.add(int(ln.rstrip("\n").split("\t")[1]))
    return out


def repeat_block(table):
    return "NS.QuestRepeat = {\n" + "".join(f"[{q}]=true,\n" for q in sorted(table)) + "}\n"


def group_quests(rows_dir, flavor):
    """Quest IDs tagged as Raid or targeting Elite/Boss NPCs in QuestieDB."""
    out = set()
    community = FLAVORS[flavor][0]
    path = community and (rows_dir / f"q_{community}.tsv")
    if path and path.exists():
        with open(path, encoding="utf-8") as f:
            for ln in f:
                if ln.startswith("group\t"):
                    out.add(int(ln.rstrip("\n").split("\t")[1]))
    return out


def group_block(table):
    return "NS.QuestGroup = {\n" + "".join(f"[{q}]=true,\n" for q in sorted(table)) + "}\n"


def mob_levels(rows_dir, flavor):
    """{quest: max level of needed mobs} from the `mobmax` rows in QuestieDB."""
    out = {}
    community = FLAVORS[flavor][0]
    path = community and (rows_dir / f"q_{community}.tsv")
    if path and path.exists():
        with open(path, encoding="utf-8") as f:
            for ln in f:
                if ln.startswith("mobmax\t"):
                    p = ln.rstrip("\n").split("\t")
                    out[int(p[1])] = int(p[2])
    return out


def mob_block(table):
    return "NS.QuestMobLevel = {\n" + "".join(f"[{q}]={v},\n" for q, v in sorted(table.items())) + "}\n"


def collect(rows_dir, flavor):
    community, collection = FLAVORS[flavor]
    out = {}
    paths = ([rows_dir / f"q_{community}.tsv"] if community else []) + [rows_dir / f"a_{collection}.tsv"]
    for path in paths:
        for quest, skill, value, spec, sort in rows(path):
            r = requirement(skill, value, spec, sort)
            if r:
                out[quest] = merge(out.get(quest), r)
    return out


def write(path, flavor, req, lvl, events, closed=(), rare=(), repeat=(), group=(), mob=()):
    day = datetime.date.today().isoformat()
    body = "".join(f'[{q}]="{s}:{v}:{sp}",\n' for q, (s, v, sp) in sorted(req.items()))
    path.write_text(
        f"-- Completionist's Guide :: {path.name} - GENERATED {day} by tools/gen_quest_req.py\n"
        f"-- Quests that need a trade ({flavor}): [quest] = \"skill line:skill value:specialization spell\".\n"
        "-- Ids only, from community quest databases (CREDITS.md).\n"
        "-- NS.QuestLevel[quest] = required level * 1000 + quest level; NS.QuestEvent[quest] = holiday or world event.\n"
        "local _, NS = ...\nNS.QuestReq = {\n" + body + "}\nNS.QuestLevel = {\n"
        + "".join(f"[{q}]={v},\n" for q, v in sorted(lvl.items())) + "}\nNS.QuestEvent = {\n"
        + "".join(f"[{q}]=true,\n" for q in sorted(events)) + "}\n" + gone_block(dict(closed)) + rare_block(dict(rare))
        + repeat_block(repeat) + group_block(group) + mob_block(dict(mob)),
        encoding="utf-8")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("rows_dir", type=Path)
    ap.add_argument("--out", type=Path, default=ROOT / "CompletionRoute" / "Data")
    ap.add_argument("--gone-only", action="store_true", help="only replace the NS.QuestGone table of files already built")
    ap.add_argument("--repeat-only", action="store_true", help="only update NS.QuestRepeat in files already built")
    ap.add_argument("--group-only", action="store_true", help="only update NS.QuestGroup in files already built")
    ap.add_argument("--mob-only", action="store_true", help="only update NS.QuestMobLevel in files already built")
    a = ap.parse_args()
    build(a)
    # zone levels come from the tables just written (tools/gen_zone_levels.py appends NS.ZoneLevel)
    if a.out == ROOT / "CompletionRoute" / "Data":
        import gen_zone_levels
        for flavor in gen_zone_levels.FLAVORS:
            gen_zone_levels.write(flavor)


def build(a):
    import re
    for flavor in FLAVORS:
        if a.mob_only:
            path = a.out / f"QuestReq_{flavor}.lua"
            community = FLAVORS[flavor][0]
            if path.exists() and community and (a.rows_dir / f"q_{community}.tsv").exists():
                text = re.sub(r"NS\.QuestMobLevel = \{.*?\n\}\n", "", path.read_text(encoding="utf-8"), flags=re.S)
                zone = re.search(r"NS\.ZoneLevel = \{.*?\n\}\n", text, flags=re.S)
                if zone:
                    text = text[:zone.start()] + text[zone.end():]
                mob = mob_levels(a.rows_dir, flavor)
                path.write_text(text + mob_block(mob) + (zone.group(0) if zone else ""), encoding="utf-8")
                print(f"{flavor}: {len(mob)} quests with needed mob levels")
            continue
        if a.group_only:
            path = a.out / f"QuestReq_{flavor}.lua"
            community = FLAVORS[flavor][0]
            if path.exists() and community and (a.rows_dir / f"q_{community}.tsv").exists():
                text = re.sub(r"NS\.QuestGroup = \{.*?\n\}\n", "", path.read_text(encoding="utf-8"), flags=re.S)
                zone = re.search(r"NS\.ZoneLevel = \{.*?\n\}\n", text, flags=re.S)
                if zone:
                    text = text[:zone.start()] + text[zone.end():]
                grp = group_quests(a.rows_dir, flavor)
                path.write_text(text + group_block(grp) + (zone.group(0) if zone else ""), encoding="utf-8")
                print(f"{flavor}: {len(grp)} elite/group quests")
            continue
        if a.repeat_only:
            path = a.out / f"QuestReq_{flavor}.lua"
            community = FLAVORS[flavor][0]
            if path.exists() and community and (a.rows_dir / f"q_{community}.tsv").exists():
                text = re.sub(r"NS\.QuestRepeat = \{.*?\n\}\n", "", path.read_text(encoding="utf-8"), flags=re.S)
                zone = re.search(r"NS\.ZoneLevel = \{.*?\n\}\n", text, flags=re.S)
                if zone:
                    text = text[:zone.start()] + text[zone.end():]
                rep = repeat_quests(a.rows_dir, flavor)
                path.write_text(text + repeat_block(rep) + (zone.group(0) if zone else ""), encoding="utf-8")
                print(f"{flavor}: {len(rep)} repeatable/daily/weekly quests")
            continue
        if a.gone_only:
            path = a.out / f"QuestReq_{flavor}.lua"
            community = FLAVORS[flavor][0]
            if path.exists() and community and (a.rows_dir / f"q_{community}.tsv").exists():
                text = path.read_text(encoding="utf-8").split("NS.QuestGone = {")[0]
                table = gone(a.rows_dir, flavor)
                rare = rare_starts(a.rows_dir, flavor)
                rep = repeat_quests(a.rows_dir, flavor)
                path.write_text(text + gone_block(table) + rare_block(rare) + repeat_block(rep), encoding="utf-8")
                print(f"{flavor}: {len(table)} quests can be closed by another; {len(rare)} start from a rare's drop; {len(rep)} repeat")
            continue
        req = collect(a.rows_dir, flavor)
        lvl, events = levels(a.rows_dir, flavor)
        write(a.out / f"QuestReq_{flavor}.lua", flavor, req, lvl, events, gone(a.rows_dir, flavor), rare_starts(a.rows_dir, flavor),
              repeat_quests(a.rows_dir, flavor), group_quests(a.rows_dir, flavor), mob_levels(a.rows_dir, flavor))
        eng = sum(1 for s, _, sp in req.values() if sp)
        print(f"{flavor}: {len(req)} quests need a trade ({eng} need a specialization); {len(lvl)} levels, {len(events)} event quests")


if __name__ == "__main__":
    main()
