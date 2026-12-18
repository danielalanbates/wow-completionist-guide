-- CompletionRoute :: tools/test_zone_first.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Owner, 2026-12-17: "when the user is in a town in a zone it shouldn't point them to a far away city unless they are
-- done with all the quests for the zone they are in, that are applicable to them".  A level 22 Tauren hunter at
-- Splintertree Post (Ashenvale) with real quests: Serpentbloom (962) is ready to hand in at Thunder Bluff.
--   luajit tools/test_zone_first.lua
local ASHENVALE, TB = 1440, 1456
arg = { [0] = "driver", "--level", "22", "--race", "Tauren", "--class", "HUNTER", "--at", "1440,73.6,61.0",
    "--log", "962:complete" }
local R = dofile("tools/replay_char.lua")
local NS, LOG, DONE = R.NS, R.LOG, R.DONE
local A, P, U = NS.Auto, NS.Progress, NS.Util
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end
local function stand(map, x, y)
    PLAYER.map, PLAYER.x, PLAYER.y = map, x / 100, y / 100
    PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(PLAYER.x, PLAYER.y, PLAYER.map)
end
local function restart() A.Reconsider() end
local function where() local s = P.current return s and (s.action .. " " .. tostring(s.title) .. " map " .. tostring(s.zone)) or "nothing" end

check(A.ZoneWork(), "there is work in Ashenvale")
check(P.current and P.current.zone == ASHENVALE, "#1 is in the zone, not the far city: " .. where())
local last = P.order[#P.order]
check(last.qid and last.qid[1] == 962 and last.zone == TB, "the Thunder Bluff hand-in is still listed, last")

-- nothing but the hand-in loaded (the pick ran out): a new pick in the zone follows, the city does not take over
local first = P.current
local list = A.TurnInsFirst({})
check(#list == 0, "a list with only the far city left asks for a new pick")
P.Refresh(true)
check(P.current and P.current.zone == ASHENVALE, "and that pick is in the zone: " .. where())

-- in a city nothing waits
stand(TB, 50, 50)
check(not A.FarCity(last) and not A.ZoneWork(), "in a city nothing is held back")
restart()
check(P.current and P.current.zone == TB, "in Thunder Bluff the route stays there: " .. where())

-- every quest on the Ashenvale map done: now the city
stand(ASHENVALE, 73.6, 61.0)
for _, u in ipairs(A.Pool("Quests")) do
    for _, s in ipairs(u.steps) do
        if s.zone == ASHENVALE and u.q and u.q ~= 962 then DONE[u.q] = true break end
    end
end
restart()
check(not A.ZoneWork(), "fixture: nothing left in Ashenvale")
check(P.current and P.current.qid and P.current.qid[1] == 962 and P.current.zone == TB,
    "with the zone done the city hand-in is #1: " .. where())

-- a skipped objective leaves a hand-in that cannot be done: that is not work, and does not hold the city back
DONE[6503], LOG[6503] = nil, "log"
restart()
check(A.ZoneWork() and P.current.action == "C" and P.current.zone == ASHENVALE, "fixture: an objective to do here: " .. where())
P.SkipHere()
check(not A.ZoneWork(), "skipped, it is no longer work in the zone")
restart()   -- (right after a Skip the list is held as it was on screen; this is the next plan)
check(P.current and P.current.qid and P.current.qid[1] == 962, "and the next plan goes to the city hand-in: " .. where())
LOG[6503] = nil

-- a city close by is not "far away"
local gate = last
local ok, gx, gy, gi = pcall(NS.Router.StepWorld, gate)
check(ok and gx, "fixture: the city hand-in has a world point")
stand(1412, 50, 50)
PLAYER.wx, PLAYER.wy, PLAYER.inst = gx + A.CITY_FAR - 100, gy, gi
check(not A.FarCity(gate), "a city within " .. A.CITY_FAR .. " yards is not held")
PLAYER.wx = gx + A.CITY_FAR + 100
check(A.FarCity(gate), "farther than that it is")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
