#!/usr/bin/env python3
# Completionist's Guide :: tools/gen_zone_levels.py
# Copyright (c) 2026 Daniel Bates / Bates LLC.
# SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org  help@batesai.org
"""How high each zone is, from the project's own quest data -> NS.ZoneLevel in Data/QuestReq_<flavor>.lua.

A zone's level is the lower quarter of the levels of the quests with objectives there: what a character needs to be
around to work in it.  Zones with fewer than MIN_QUESTS such quests get no entry.  Retail zones scale: no table.

    python3 tools/gen_zone_levels.py [--print]
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
FLAVORS = ("era", "tbc", "mop", "forever")
MIN_QUESTS = 8
# capital cities and sanctuaries: never dangerous, whatever high quests send you there
SAFE = {1453, 1454, 1455, 1456, 1457, 1458, 1947, 1954, 1955, 1450, 84, 85, 87, 88, 89, 90, 103, 110, 111, 125, 80}


def zone_levels(flavor):
    req = ROOT / "CompletionRoute" / "Data" / f"QuestReq_{flavor}.lua"
    guide = ROOT / "CompletionRoute" / "Guides" / f"Imported_Wiki_{flavor}.lua"
    if not (req.is_file() and guide.is_file()):
        return None
    block = re.search(r"NS\.QuestLevel = \{(.*?)\n\}", req.read_text(encoding="utf-8"), re.S)
    level = {}
    for q, v in re.findall(r"\[(\d+)\]=(\d+)", block.group(1) if block else ""):
        required, quest = int(v) // 1000, int(v) % 1000
        level[int(q)] = quest or required
    zones = {}
    for line in guide.read_text(encoding="utf-8").splitlines():
        if not line.startswith("C "):
            continue
        q = re.search(r"\|QID\|(\d+)", line)
        z = re.search(r"\|Z\|(\d+)", line)
        if q and z and level.get(int(q.group(1)), 0) > 0:
            zones.setdefault(int(z.group(1)), {})[int(q.group(1))] = level[int(q.group(1))]
    out = {}
    for z, quests in zones.items():
        values = sorted(quests.values())
        if len(values) >= MIN_QUESTS and z not in SAFE:
            out[z] = values[len(values) // 4]
    return out


def write(flavor):
    table = zone_levels(flavor)
    if table is None:
        return None
    path = ROOT / "CompletionRoute" / "Data" / f"QuestReq_{flavor}.lua"
    text = re.sub(r"NS\.ZoneLevel = \{.*?\n\}\n", "", path.read_text(encoding="utf-8"), flags=re.S)
    path.write_text(text + "NS.ZoneLevel = {\n" + "".join(f"[{z}]={v},\n" for z, v in sorted(table.items())) + "}\n",
                    encoding="utf-8")
    return table


def main():
    for flavor in FLAVORS:
        table = write(flavor)
        if table is None:
            print(f"{flavor}: no data")
            continue
        print(f"{flavor}: {len(table)} zones")
        if "--print" in sys.argv and flavor in ("forever", "era"):
            print("  " + " ".join(f"{z}:{v}" for z, v in sorted(table.items())))


if __name__ == "__main__":
    main()
