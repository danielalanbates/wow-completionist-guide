-- CompletionRoute :: tools/test_starter_race.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- A race's starting zone at levels 1-10 is not offered to another race (Core/Guide.lua RACE_START): the login
-- fallbacks, the Recommended section and the authored chain.  Run from the repo root:
--   luajit tools/test_starter_race.lua
arg = { [0] = "driver", "--no-route", "--level", "7", "--race", "NightElf", "--class", "WARRIOR",
        "--faction", "Alliance", "--at", "1438,50,50" }
local R = dofile("tools/replay_char.lua")
local NS, G = R.NS, R.NS.Guide

local ELWYNN_START, TELDRASSIL, DUN_MOROGH = "spine:forever:A:005", "spine:forever:A:006", "spine:forever:A:003"
local LODA = "spine:forever:A:011"          -- Loch Modan, no race start: shared by every race
local WIKI_ELWYNN = "wiki:forever:1429:Alliance"   -- Elwynn Forest 1-10 as a Quests-typed guide
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end
local function recommendedIds()
    local ids = {}
    local list = NS.Recommend.ForLevel(7, {})
    for _, e in ipairs(list or {}) do
        local g = (type(e) == "table" and (e.g or e.guide)) or e
        if type(g) == "table" and g.id then ids[g.id] = true end
    end
    return ids
end

check(G.registry[ELWYNN_START] ~= nil and G.registry[TELDRASSIL] ~= nil, "spine start guides are in the data")

-- Night Elf (set by the arguments above)
check(G.WrongStarter(G.registry[ELWYNN_START]) == true, "Night Elf: the Elwynn Forest (Human) start is another race's")
check(G.WrongStarter(G.registry[TELDRASSIL]) == false, "Night Elf: the Teldrassil start is this race's")
check(G.WrongStarter(G.registry[LODA]) == false, "Night Elf: a zone with no race start is shared")
check(G.registry[WIKI_ELWYNN] ~= nil and G.WrongStarter(G.registry[WIKI_ELWYNN]) == true, "Night Elf: the wiki Elwynn 1-10 guide (type Quests) is gated too")
local nx = G.SuggestNext(nil)
check(nx ~= nil and nx.id ~= ELWYNN_START and not G.WrongStarter(nx), "Night Elf: the next-route pick is not the Elwynn start")
local sg = G.Suggest()
check(sg ~= nil and not G.WrongStarter(sg), "Night Elf: the login suggestion is not another race's start")
local rec = recommendedIds()
check(next(rec) ~= nil, "Night Elf: the Recommended list has guides")
check(not rec[ELWYNN_START], "Night Elf: the Recommended list leaves out the Elwynn Forest start")

-- Human, same data, same level
NS.player.race = "Human"
NS.Recommend.Invalidate()   -- the list is cached per level, not per race
check(G.WrongStarter(G.registry[ELWYNN_START]) == false, "Human: the Elwynn Forest start is this race's")
check(G.WrongStarter(G.registry[TELDRASSIL]) == true, "Human: the Teldrassil start is another race's")
local nh = G.SuggestNext(nil)
check(nh ~= nil and nh.id ~= TELDRASSIL, "Human: the next-route pick is not the Teldrassil start")
check(recommendedIds()[ELWYNN_START] == true, "Human: the Recommended list keeps the Elwynn Forest start")

-- Dwarf shares Dun Morogh with Gnome
NS.player.race = "Dwarf"
NS.Recommend.Invalidate()
check(G.WrongStarter(G.registry[DUN_MOROGH]) == false, "Dwarf: the Dun Morogh start is this race's")
check(G.WrongStarter(G.registry[ELWYNN_START]) == true, "Dwarf: the Elwynn Forest start is another race's")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
