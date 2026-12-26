#!/usr/bin/env python3
# CompletionRoute :: tools/events/gen_events.py
# Copyright (c) 2026 Daniel Bates / Bates LLC.
# SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
"""Writes CompletionRoute/Data/Events_forever.lua: the holiday calendar and, for each event, a quest guide and an item guide.

Inputs (WoW Forever 1.60.1):
  tools/db2/forever/Holidays.csv, HolidayNames.csv, QuestSort.csv, UiMap.csv, ItemSparse.csv   (tools/wiki/fetch_db2.py)
  tools/db2/questie/quests.tsv, items.tsv   (tools/events/fetch_questie.sh, then tools/events/dump_questie.lua)
  tools/db2/questie/forever.sqlite          (spawn positions, Questie's Forever database)
  tools/events/seasonal.tsv                 (the Seasonal quest sort, classed by holiday)

Facts only are read: ids, positions, dates, names from the client.  No quest or item text is copied.
Run from the repo root:  python3 tools/events/gen_events.py
"""
import csv
import sqlite3
import sys
from collections import Counter, defaultdict
from pathlib import Path

csv.field_size_limit(10 ** 7)
ROOT = Path(__file__).resolve().parents[2]
DB2 = ROOT / "tools" / "db2" / "forever"
QUESTIE = ROOT / "tools" / "db2" / "questie"
OUT = ROOT / "CompletionRoute" / "Data" / "Events_forever.lua"
DEFAULT_HOURS = 24          # a holiday window with no duration in the client data

# race bits of requiredRaces: a quest open to one side only gets a FACTION tag
ALLIANCE_RACES = 1 | 4 | 8 | 64
HORDE_RACES = 2 | 16 | 32 | 128
# source turn-in corrected: the Horde "Great-father Winter is Here!" of Thunder Bluff and Undercity are listed as ending
# at Greatfather Winter (13444, Ironforge); their own objective says Orgrimmar, where Great-father Winter is 13445
END_FIX = {7021: [13445], 7024: [13445]}
# the source's giver for these Alliance quests is an NPC in Undercity: no pickup point until the real one is known
NO_GIVER = {7022, 7023}
# quests that open later than their holiday: (month, day).  The presents are under the tree from December 25
# (warcraft.wiki.gg), and Winter's Presents sends you to them
FROM = {q: (12, 25) for q in (8744, 8767, 8768, 8769, 8788, 8803, 8827, 8828)}


# each side's own maps, the preferred first: its capital of the holidays, its other cities, its starter zones.  A quest,
# vendor or object found on both sides is listed once per side, so nobody is sent into the other side's city
HOME = {"Alliance": [1455, 1453, 1457, 1426, 1429, 1438], "Horde": [1454, 1456, 1458, 1411, 1412, 1420]}
# the Darkmoon Faire moves between Elwynn and Mulgore by month and both sides go there: not split by side
ONE_PLACE = {"darkmoon-faire"}


def faction_tag(races):
    mask = int(races or 0)
    a, h = mask & ALLIANCE_RACES, mask & HORDE_RACES
    if a and not h:
        return "FACTION|Alliance|"
    if h and not a:
        return "FACTION|Horde|"
    return ""

# event key -> client holiday name, and the QuestSort ids whose quests are the event's
EVENTS = [
    ("darkmoon-faire", "Darkmoon Faire", [364]),
    ("lunar-festival", "Lunar Festival", [366]),
    ("midsummer-fire-festival", "Midsummer Fire Festival", [369]),
    ("hallows-end", "Hallow's End", []),
    ("feast-of-winter-veil", "Feast of Winter Veil", []),
    ("love-is-in-the-air", "Love is in the Air", []),
    ("noblegarden", "Noblegarden", []),
]


def lua_str(s):
    return '"' + str(s).replace("\\", "\\\\").replace('"', '\\"').replace("\n", " ") + '"'


def clean(s):
    # the guide format splits steps on "|" and ";"
    return str(s).replace("|", ",").replace(";", ",").replace("\n", " ").strip()


def ints(s):
    return [int(x) for x in s.split(",") if x.strip().isdigit()] if s else []


def read_rows(name):
    with open(DB2 / name, encoding="utf-8") as f:
        return list(csv.DictReader(f))


def decode_date(v):
    """A packed client date: minute 0-5, hour 6-10, weekday 11-13, day 14-19, month 20-23 (0 = January), year 24-31."""
    v = int(v)
    if v == 0:
        return None
    return {"day": (v >> 14) & 0x3F, "month": ((v >> 20) & 0xF) + 1, "year": (v >> 24) & 0xFF}


def windows_for(holiday_name_ids):
    """(month, day, year or None for every year, hours) for each date of the holiday's rows."""
    out = []
    for row in read_rows("Holidays.csv"):
        if row["HolidayNameID"] not in holiday_name_ids:
            continue
        durations = [int(row[f"Duration_{i}"]) for i in range(10) if row.get(f"Duration_{i}") and int(row[f"Duration_{i}"]) > 0]
        hours = durations[0] if durations else DEFAULT_HOURS
        for i in range(26):
            d = decode_date(row.get(f"Date_{i}", 0))
            if not d:
                continue
            # the year field counts from 2000; 31 marks a date that recurs every year
            year = None if d["year"] == 31 else 2000 + d["year"]
            out.append((d["month"], d["day"], year, hours))
    return sorted(set(out), key=lambda w: (w[2] or 0, w[0], w[1]))


def main():
    names = {r["ID"]: r["Name_lang"] for r in read_rows("HolidayNames.csv")}
    holiday_ids = defaultdict(set)
    for hid, nm in names.items():
        holiday_ids[nm].add(hid)
    map_name = {r["ID"]: r["Name_lang"] for r in read_rows("UiMap.csv")}
    item_name = {r["ID"]: r.get("Display_lang") for r in read_rows("ItemSparse.csv")}

    con = sqlite3.connect(QUESTIE / "forever.sqlite")
    spawns = defaultdict(list)
    for kind, entry, m, x, y in con.execute("select kind, entry, map, x, y from spawn"):
        spawns[(kind, entry)].append((m, x, y))

    def place(kind_entries, side=None):
        """The main spot of a group of NPCs or objects: the map with the most spawns, then the first spot in it.
        For a side: never the other side's map when there is another, and its own map on a tie."""
        spots = [s for kind, e in kind_entries for s in spawns.get((kind, e), [])]
        if not spots:
            return None
        if side:
            other = HOME["Horde" if side == "Alliance" else "Alliance"]
            spots = [s for s in spots if s[0] not in other] or spots
            count = Counter(m for m, _, _ in spots)
            rank = {m: i for i, m in enumerate(HOME[side])}
            main = max(count, key=lambda m: (count[m], -rank.get(m, len(rank))))
        else:
            main = Counter(m for m, _, _ in spots).most_common(1)[0][0]
        m, x, y = sorted(s for s in spots if s[0] == main)[0]
        return m, x, y

    def by_side(tag, key, spot_for):
        """[(faction tag, value)]: one entry when both sides get the same value, else one per side."""
        if key in ONE_PLACE:
            return [(tag, spot_for(None))]
        if tag:
            return [(tag, spot_for(tag.split("|")[1]))]
        a, h = spot_for("Alliance"), spot_for("Horde")
        return [("", a)] if a == h else [("FACTION|Alliance|", a), ("FACTION|Horde|", h)]

    quests = {}
    with open(QUESTIE / "quests.tsv", encoding="utf-8") as f:
        for r in csv.DictReader(f, delimiter="\t"):
            quests[int(r["id"])] = r
    items = {}
    with open(QUESTIE / "items.tsv", encoding="utf-8") as f:
        for r in csv.DictReader(f, delimiter="\t"):
            items[int(r["id"])] = r

    # reward items per quest: the items whose quest-reward list names it (choice rewards are all listed)
    rewards = defaultdict(list)
    for iid, r in items.items():
        for q in ints(r["questRewards"]):
            rewards[q].append(iid)

    sort_of = {}
    for q, r in quests.items():
        z = int(r["zoneOrSort"] or 0)
        if z < 0:
            sort_of.setdefault(-z, []).append(q)
    seasonal = {}
    with open(ROOT / "tools" / "events" / "seasonal.tsv", encoding="utf-8") as f:
        for line in f:
            if line.startswith("#") or not line.strip():
                continue
            qid, key = line.split("\t")[:2]
            seasonal[int(qid)] = key

    out = ["-- CompletionRoute :: Data/Events_forever.lua",
           "-- GENERATED by tools/events/gen_events.py (WoW Forever 1.60.1). Do not edit by hand.",
           "-- The holiday calendar (client Holidays table) and, per event, a quest guide and an item guide.  Quest ids and",
           "-- positions come from the community quest database (GPL-3.0, facts only; CREDITS.md); names and dates from the client.",
           "local _, NS = ...",
           "NS.EventRepeatable = {}",
           "NS.EventCalendar = {"]
    keys = []
    report = []
    for key, holiday, sorts in EVENTS:
        keys.append(key)
        wins = windows_for(holiday_ids[holiday])
        win_txt = ", ".join("{%d, %d, %s, %d}" % (m, d, ("nil" if y is None else y), h) for m, d, y, h in wins)
        out.append('  ["%s"] = { name = %s, windows = { %s } },' % (key, lua_str(holiday), win_txt))
        report.append((key, "calendar windows %d" % len(wins)))
    out.append("}")
    out.append("NS.EventOrder = { " + ", ".join(lua_str(k) for k in keys) + " }")

    event_of = []
    for key, holiday, sorts in EVENTS:
        qs = set()
        for s in sorts:
            qs.update(sort_of.get(s, []))
        qs.update(q for q, k in seasonal.items() if k == key and q in quests)
        qs = sorted(qs, key=lambda q: (int(quests[q]["requiredLevel"] or 0), int(quests[q]["questLevel"] or 0), q))

        steps, nostart, noend = [], 0, 0
        ids = []
        repeatable, rep_skipped = [], 0
        npcs = set()
        objs = set()
        for q in qs:
            r = quests[q]
            sc, so = ints(r["startCreatures"]), ints(r["startObjects"])
            ec, eo = ints(r["endCreatures"]), ints(r["endObjects"])
            if q in NO_GIVER:
                sc, so = [], []
            ec = END_FIX.get(q, ec)
            npcs.update(sc + ec)
            objs.update(ints(r["objectiveItems"]) + ints(r["requiredSourceItems"]))
            lvl = int(r["requiredLevel"] or 0) or int(r["questLevel"] or 0) or 1
            title = clean(r.get("name") or f"{holiday} quest {q}")
            side = faction_tag(r.get("requiredRaces"))
            pre = ints(r.get("preQuest"))
            after = ("PRE|" + ";".join(str(x) for x in pre) + "|") if pre else ""

            def ends(who):
                return (place([("c", e) for e in sc], who) or place([("g", e) for e in so], who),
                        place([("c", e) for e in ec], who) or place([("g", e) for e in eo], who))

            def at(spot):
                m, x, y = spot
                return f"M|{x:.1f},{y:.1f}|Z|{m}; {clean(map_name.get(str(m), m))}|"

            versions = by_side(side, key, ends)
            if int(r.get("specialFlags") or 0) & 1:
                # a repeatable quest is not on the event's route: the auto route picks the most valuable one at run time
                lines = []
                for tag, (start, end) in versions:
                    if start and end:
                        names = [clean(item_name.get(str(i)) or f"Item {i}") for i in rewards.get(q, [])]
                        note = "Repeatable. Rewards: " + (", ".join(names) if names else "none listed") + "."
                        lines += [f"A {title}|QID|{q}|{after}{at(start)}{tag}LVL|{lvl}|N|{note}|",
                                  f"T {title}|QID|{q}|{at(end)}{tag}N|Turn it in at the marked spot.|"]
                if lines:
                    repeatable.append((q, rewards.get(q, []), lines))
                else:
                    rep_skipped += 1
                continue
            ids.append(q)
            for tag, (start, end) in versions:
                if start:
                    steps.append(f"A {title}|QID|{q}|{after}{at(start)}{tag}LVL|{lvl}|N|Accept it from the marked spot.|")
                else:
                    nostart += 1
                    steps.append(f"N {title}|QID|{q}|{tag}LVL|{lvl}|N|No position for its giver in the data; find the quest's NPC.|")
                if end:
                    steps.append(f"T {title}|QID|{q}|{at(end)}{tag}N|Turn it in at the marked spot.|")
                else:
                    noend += 1
        qtext = "\n".join(steps)
        for q in ids:
            event_of.append((q, key))
        out.append(f'NS.EventRepeatable["{key}"] = {{')
        for q, rw, lines in repeatable:
            out.append("  { qid = %d, rewards = {%s}, lines = {%s} }," % (q, ", ".join(str(i) for i in rw), ", ".join(lua_str(l) for l in lines)))
        out.append("}")
        report.append((key, f"repeatable candidates {len(repeatable)} (no position for both ends, skipped {rep_skipped})"))
        out.append(f'NS.Guide.Register({{ id = "event:forever:{key}:quests", name = {lua_str(holiday + ": quests")}, type = "Events",')
        out.append(f'    eventKey = "{key}", eventKind = "quest", minlevel = 1, maxlevel = 60, forever = true,')
        out.append('    text = [==[\n' + qtext + '\n]==] })')

        # items: the items the event's quests ask for.  Not the wares of its NPCs: an innkeeper or quartermaster who gives an
        # event quest also sells ordinary goods, which would look like event items.
        item_ids = set(objs)
        isteps, nosrc = [], 0
        for iid in sorted(item_ids, key=lambda i: (item_name.get(str(i)) or "", i)):
            r = items.get(iid)
            name = clean(item_name.get(str(iid)) or f"Item {iid}")
            def source(who):
                if not r:
                    return None
                for verb, kind, field, note in (("B", "c", "vendors", "Sold by an NPC here."),
                                                ("G", "g", "objectDrops", "Gathered from an object here."),
                                                ("G", "c", "npcDrops", "Dropped by a creature here.")):
                    spot = place([(kind, e) for e in ints(r[field])], who)
                    if spot:
                        return verb, spot, note
                return None

            versions = by_side("", key, source)
            if any(v for _, v in versions):
                for tag, v in versions:
                    if v:
                        verb, (m, x, y), note = v
                        isteps.append(f"{verb} {name}|M|{x:.1f},{y:.1f}|Z|{m}; {clean(map_name.get(str(m), m))}|{tag}N|{note}|")
            elif r and ints(r["questRewards"]):
                isteps.append(f"N {name}|N|A reward of quest {ints(r['questRewards'])[0]}.|")
            else:
                nosrc += 1
                isteps.append(f"N {name}|N|No source in the data.|")
        itext = "\n".join(isteps)
        out.append(f'NS.Guide.Register({{ id = "event:forever:{key}:items", name = {lua_str(holiday + ": items")}, type = "Events",')
        out.append(f'    eventKey = "{key}", eventKind = "item", minlevel = 1, maxlevel = 60, forever = true,')
        out.append('    text = [==[\n' + itext + '\n]==] })')
        report.append((key, f"quests {len(qs)} (no giver spot {nostart}, no turn-in spot {noend}); items {len(item_ids)} (no source {nosrc})"))

    out.append("-- quest -> its holiday (not the repeatable ones), and the quests that open later than their holiday")
    out.append("NS.EventQuests = {")
    for q, key in sorted(event_of):
        out.append(f'  [{q}] = "{key}",')
    out.append("}")
    out.append("NS.EventFrom = { " + ", ".join(f"[{q}] = {{{m}, {d}}}" for q, (m, d) in sorted(FROM.items())) + " }")

    OUT.write_text("\n".join(out) + "\n", encoding="utf-8")
    for key, line in report:
        print(f"{key:26s} {line}")
    print(f"wrote {OUT.relative_to(ROOT)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
