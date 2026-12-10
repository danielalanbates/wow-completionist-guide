-- CompletionRoute :: tools/test_accordion.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Routes menu, one section open at a time (UI/GuideMenu.lua openOne): opening a folder closes the folders beside it
-- and what is under them; the folders on its path stay open.  Run from the repo root:  luajit tools/test_accordion.lua
arg = { [0] = "driver", "--no-route", "--level", "20", "--race", "Orc", "--class", "HUNTER", "--faction", "Horde", "--at", "1438,50,50" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
assert(loadfile("CompletionRoute/UI/GuideMenu.lua"))("CompletionRoute", NS)
local T = NS.GuideMenu._test
local ex = T.expanded
local fails, n = 0, 0
local function check(ok, what) n = n + 1 if ok then print("ok   " .. what) else fails = fails + 1 print("FAIL " .. what) end end
local function clear() for k in pairs(ex) do ex[k] = nil end end

clear()
ex["\\Category\\Quests"] = true
T.openOne("\\Category\\Gold")
check(ex["\\Category\\Quests"] == nil and ex["\\Category\\Gold"] == true, "opening a category closes the other category")

clear()
ex["\\Category\\Gold"] = true
ex["\\AutoItems"] = true
T.openOne("\\Category\\Pets")
check(ex["\\Category\\Gold"] == nil and ex["\\AutoItems"] == nil and ex["\\Category\\Pets"], "opening a category closes Items too")

clear()
ex["\\Gold"] = true
ex["\\Gold\\Herbalism"] = true
ex["\\Gold\\Herbalism\\Circuit"] = true
T.openOne("\\Quests")
check(ex["\\Gold"] == nil and ex["\\Gold\\Herbalism"] == nil and ex["\\Gold\\Herbalism\\Circuit"] == nil, "a browse section closes with everything under it")

clear()
ex["\\Quests"] = true
ex["\\Quests\\ZoneA"] = true
T.openOne("\\Quests\\ZoneB")
check(ex["\\Quests"] == true and ex["\\Quests\\ZoneA"] == nil and ex["\\Quests\\ZoneB"], "a folder inside an open section closes its sibling and keeps its section")

clear()
ex["\\Category\\Quests"] = true
ex["\\Quests"] = true
T.openOne("\\Quests\\ZoneA")
check(ex["\\Quests"] == true and ex["\\Quests\\ZoneA"] and ex["\\Category\\Quests"] == true, "a node opened under a category keeps the open category")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
