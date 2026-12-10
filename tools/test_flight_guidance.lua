-- CompletionRoute :: tools/test_flight_guidance.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Flight paths are guidance only (owner, 2026-12-10): no flight is picked or taken for you, the flight master gets a
-- circle and a still arrow.  Run from the repo root:  luajit tools/test_flight_guidance.lua
arg = { [0] = "driver", "--no-route", "--level", "10", "--race", "Human", "--class", "WARRIOR", "--faction", "Alliance", "--at", "1429,50,50" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
-- the replay harness skips UI/ files: load the beacon's module on its own
if not NS.Beacon then assert(loadfile("CompletionRoute/UI/Beacon.lua"))("CompletionRoute", NS) end
local QA, B, P = NS.QuestAuto, NS.Beacon, NS.Progress
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end

check(QA.FLIGHT_AUTOMATION == false, "the flight automation is switched off")
check(QA.Enabled("flight") == false and QA.FlightOn() == false, "flight is not enabled for the auto routes")
check(type(B.FlightLeg) == "function", "the beacon can tell a flight leg from other steps")

NS.Guide.Register({ id = "t:flight_guidance", name = "Flight guidance", type = "Quests", zone = 1429, minlevel = 1, maxlevel = 30,
    text = "f Kharanos|M|47.0,52.0|Z|1426; Dun Morogh|" })
P.Load("t:flight_guidance", { quiet = true })
check(P.current and P.current.action == "f", "a learn-the-flight-path step is current")
check(B.FlightLeg() == true, "a learn-the-flight-path step holds the marker still")

NS.Guide.Register({ id = "t:walk_guidance", name = "Walk guidance", type = "Quests", zone = 1429, minlevel = 1, maxlevel = 30,
    text = "C Wolf Meat|M|50.0,50.0|Z|1429; Elwynn Forest|" })
P.Load("t:walk_guidance", { quiet = true })
check(P.current and P.current.action ~= "f", "an ordinary step is current")
check(B.FlightLeg() == false, "an ordinary walking step keeps its marker bobbing")

-- the source: the flight checkbox and option are gone, and the marker reads FlightLeg
local gms = assert(io.open("CompletionRoute/UI/GuideMenu.lua")):read("*a")
check(gms:find("CompletionRouteGuideMenuAutoFlight", 1, true) == nil, "the routes list has no Auto flight path checkbox")
local bsrc = assert(io.open("CompletionRoute/UI/Beacon.lua")):read("*a")
check(bsrc:find("if B.FlightLeg() then bob = false end", 1, true) ~= nil, "the marker bob is held on flight legs")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
