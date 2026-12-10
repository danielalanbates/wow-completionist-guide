-- CompletionRoute :: tools/test_hearth_bind.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- A "set your home" step completes when the bind location is that inn, whatever the spelling (owner, 2026-12-10: a home
-- step never completed when the bind location was "The Sun Rock Retreat" and the step said "Sun Rock Retreat").  Run from
-- the repo root:  luajit tools/test_hearth_bind.lua
arg = { [0] = "driver", "--no-route", "--level", "7", "--race", "Tauren", "--class", "HUNTER", "--faction", "Horde", "--at", "1442,50,50" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
local U, P = NS.Util, NS.Progress
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end

check(U.SameInn("The Sun Rock Retreat", "Sun Rock Retreat"), "a leading 'The' does not matter")
check(U.SameInn("Gallows\226\128\153 End Tavern", "Gallows' End Tavern"), "a curly apostrophe matches a straight one")
check(U.SameInn("SUN ROCK retreat", "Sun Rock Retreat"), "case does not matter")
check(not U.SameInn("Stonetalon Mountains", "Sun Rock Retreat"), "a different place is not the same inn")
check(not U.SameInn(nil, "Sun Rock Retreat") and not U.SameInn("", "Sun Rock Retreat"), "no bind location is not the inn")

local step = { action = "h", homeInn = "Sun Rock Retreat", title = "Set Sun Rock Retreat as your home" }
GetBindLocation = function() return "The Sun Rock Retreat" end
check(P.CheckStep(step) == true, "bound to 'The Sun Rock Retreat': the home step is done")
GetBindLocation = function() return "Stonetalon Mountains" end
check(P.CheckStep(step) ~= true, "bound somewhere else: the home step is not done")
step.bindDone = true
check(P.CheckStep(step) == true, "a home step marked bound is done")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
