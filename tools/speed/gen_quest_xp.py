#!/usr/bin/env python3
# CompletionRoute :: tools/speed/gen_quest_xp.py
# Copyright (c) 2026 Daniel Bates / Bates LLC.
# SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
"""Writes CompletionRoute/Data/QuestXP_<name>.lua (Core/Speed.lua) from a cmangos world database (GPL-3.0; numbers only):
quest experience, the kills and object uses a quest takes (item objectives through their drop chances), the level of
the mobs killed, and the experience each level needs.
    python3 tools/speed/gen_quest_xp.py classic ClassicDB_1_12_1_z2815.sql.gz
    python3 tools/speed/gen_quest_xp.py tbc TBCDB_....sql.gz
The dumps are Full_DB/ of https://github.com/cmangos/classic-db and .../tbc-db."""
import gzip
import math
import re
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent.parent
TABLES = {"quest_template", "creature_template", "creature_loot_template", "reference_loot_template",
          "gameobject_template", "gameobject_loot_template", "player_xp_for_level"}
TOKEN = re.compile(r"'(?:[^'\\]|\\.|'')*'|[^,()'\s][^,()]*|[(),]")
MIN_CHANCE, MAX_KILLS = 5.0, 60     # a drop rarer than this is priced as this; no quest is priced above this many kills
GROUP_TYPES = {1, 41, 62, 81, 82, 83, 84, 85, 88, 89}   # group, PvP, raid, dungeon, world event, heroic


def rows(path):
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
                    cur.append(t[1:-1] if t.startswith("'") else t)
            if line.rstrip().endswith(";"):
                taking = None


def full_xp(quest_level, money_at_cap):
    """experience of a quest done at its own level (cmangos Quest::XPValue)"""
    if money_at_cap <= 0 or quest_level <= 0:
        return 0
    divisor = 6.0 if quest_level >= 65 else {64: 4.8, 63: 3.6, 62: 2.4, 61: 1.2}.get(quest_level, 0.6)
    return int(math.ceil(money_at_cap / divisor / 5.0) * 5)


def main():
    name, dump = sys.argv[1], sys.argv[2]
    quests, creatures, objects, curve = {}, {}, {}, {}
    creature_loot, object_loot, ref_loot = defaultdict(list), defaultdict(list), defaultdict(list)
    keep = ("MinLevel", "QuestLevel", "Type", "SuggestedPlayers", "QuestFlags", "SpecialFlags", "RewMoneyMaxLevel", "ZoneOrSort")
    for table, r in rows(dump):
        if table == "quest_template":
            q = {k: int(r[k]) for k in keep}
            q["items"] = [(int(r[f"ReqItemId{i}"]), int(r[f"ReqItemCount{i}"])) for i in range(1, 5)]
            q["targets"] = [(int(r[f"ReqCreatureOrGOId{i}"]), int(r[f"ReqCreatureOrGOCount{i}"])) for i in range(1, 5)]
            q["src"] = int(r["SrcItemId"])
            quests[int(r["entry"])] = q
        elif table == "creature_template":
            creatures[int(r["Entry"])] = (int(r["MinLevel"]), int(r["MaxLevel"]), int(r["Rank"]), int(r["LootId"]))
        elif table == "gameobject_template":
            # type 3 is a chest (herbs, crates, ore): data1 is its loot table
            if int(r["type"]) == 3:
                objects[int(r["entry"])] = int(r["data1"])
        elif table == "player_xp_for_level":
            curve[int(r["lvl"])] = int(r["xp_for_next_level"])
        else:
            store = {"creature_loot_template": creature_loot, "reference_loot_template": ref_loot,
                     "gameobject_loot_template": object_loot}[table]
            store[int(r["entry"])].append((int(r["item"]), float(r["ChanceOrQuestChance"]), int(r["mincountOrRef"])))

    def flatten(store):
        """item -> {loot table: chance %} with reference tables followed one level"""
        out = defaultdict(dict)
        for loot, entries in store.items():
            for item, chance, count in entries:
                if count < 0:
                    ref = ref_loot.get(-count, [])
                    for i2, c2, _ in ref:
                        p = abs(chance) * (abs(c2) if c2 else 100.0 / max(1, len(ref))) / 100.0
                        out[i2][loot] = max(out[i2].get(loot, 0), p)
                else:
                    out[item][loot] = max(out[item].get(loot, 0), abs(chance) or 25.0)
        return out

    drops, chests = flatten(creature_loot), flatten(object_loot)
    by_loot = defaultdict(list)
    for c, (_, _, _, loot) in creatures.items():
        if loot:
            by_loot[loot].append(c)
    object_loots = set(objects.values())

    lines, unknown_items = [], 0
    for qid in sorted(quests):
        q = quests[qid]
        kills, gathers = {}, 0           # creature (or item source) -> kills
        levels, elite = [], False

        def note(cid, n):
            nonlocal elite
            lo, hi, rank, _ = creatures[cid]
            levels.append(((lo + hi) / 2.0, n))
            elite = elite or rank in (1, 2, 3)

        for target, n in q["targets"]:
            if target > 0 and n > 0 and target in creatures:
                kills[target] = max(kills.get(target, 0), n)
                note(target, n)
            elif target < 0 and n > 0:
                gathers += n
        for item, n in q["items"]:
            if not item or n <= 0 or item == q["src"]:
                continue
            sources = [(p, loot) for loot, p in drops.get(item, {}).items() if loot in by_loot]
            if sources:
                chance, loot = max(sources)
                cid = by_loot[loot][0]
                need = min(MAX_KILLS, int(math.ceil(n * 100.0 / max(MIN_CHANCE, min(100.0, chance)))))
                kills[cid] = max(kills.get(cid, 0), need)     # items off the same mob drop together
                note(cid, need)
            elif any(loot in object_loots for loot in chests.get(item, {})):
                gathers += n
            else:
                unknown_items += 1
        total = min(MAX_KILLS * 2, sum(kills.values()))
        mob = int(round(sum(l * n for l, n in levels) / sum(n for _, n in levels))) if levels else 0
        flags = 0
        if elite or q["Type"] in GROUP_TYPES or q["SuggestedPlayers"] > 1:
            flags |= 1
        if q["QuestFlags"] & 2:
            flags |= 2                   # escort / party accept
        if q["SpecialFlags"] & 1:
            flags |= 4                   # repeatable
        xp = full_xp(q["QuestLevel"], q["RewMoneyMaxLevel"])
        lines.append(f'[{qid}]="{xp}:{total}:{mob}:{min(gathers, 60)}:{flags}",')

    out = ROOT / "CompletionRoute" / "Data" / f"QuestXP_{name}.lua"
    body = [f"-- Completionist's Guide :: QuestXP_{name}.lua - GENERATED by tools/speed/gen_quest_xp.py",
            "-- [quest] = \"experience at its level:kills:mob level:object uses:flags\" (1 group, 2 escort, 4 repeatable).",
            "-- Numbers only, from the cmangos world database (GPL-3.0, CREDITS.md).",
            "local _, NS = ...",
            "NS.XPToLevel = {" + ",".join(str(curve[k]) for k in sorted(curve)) + "}",
            "NS.QuestXP = {"] + lines + ["}"]
    out.write_text("\n".join(body) + "\n", encoding="utf-8")
    print(f"{out.name}: {len(lines)} quests, {len(curve)} levels, {unknown_items} item objectives with no known source")


if __name__ == "__main__":
    main()
