-- CompletionRoute :: tools/test_taxi_forever.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Flight paths on WoW Forever (owner, 2026-12-10: a new character was sent to a flight path it had not found).  A node
-- counts as discovered only when the client's own state names it (Reachable or Current in Enum.FlightPathState), or when
-- the client says isUndiscovered = false.  Forever flight paths belong to each character: the account-wide set is not
-- routed on.  Run from the repo root:  luajit tools/test_taxi_forever.lua
arg = { [0] = "driver", "--no-route", "--level", "7", "--race", "NightElf", "--class", "WARRIOR",
        "--faction", "Alliance", "--at", "1438,50,50" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
local TG = NS.TravelGraph
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end
local function reset()
    NS.db.char.knownTaxi = {}
    NS.db.global.knownTaxi = {}
end
local function learnFrom(list)
    reset()
    C_TaxiMap = { GetAllTaxiNodes = function() return list end, GetTaxiNodesForMap = function() return {} end }
    TG.LearnTaxi(true, true)          -- at an open flight map
    return NS.db.char.knownTaxi
end
local function count(t) local c = 0 for _ in pairs(t or {}) do c = c + 1 end return c end

local saved = Enum
local list = {
    { nodeID = 2, state = 0 },          -- Unreachable: not discovered
    { nodeID = 4, state = 1 },          -- Reachable: discovered
    { nodeID = 5, state = 2 },          -- Current: discovered
    { nodeID = 6, isUndiscovered = false },
    { nodeID = 7, isUndiscovered = true },
}
Enum = { FlightPathState = { Unreachable = 0, Reachable = 1, Current = 2 } }
local t = learnFrom(list)
check(t[2] == nil, "the client's Unreachable node is not counted as known")
check(t[4] == true and t[5] == true, "the client's Reachable and Current nodes are known")
check(t[6] == true and t[7] == nil, "isUndiscovered = false counts; isUndiscovered = true does not")

Enum = nil
t = learnFrom({ { nodeID = 2, state = 0 }, { nodeID = 4, state = 1 }, { nodeID = 6, isUndiscovered = false } })
check(count(t) == 1 and t[6] == true, "without the client's enum no state number is trusted; only isUndiscovered = false counts")
Enum = saved

-- what the game did on Forever (owner, 2026-12-11): the world map calls every flight master discovered
local everything = { { nodeID = 2, isUndiscovered = false }, { nodeID = 4, isUndiscovered = false }, { nodeID = 80, isUndiscovered = false } }
C_TaxiMap = { GetAllTaxiNodes = function() return {} end, GetTaxiNodesForMap = function() return everything end }
reset()
TG.LearnTaxi(true)
TG.LearnTaxi(true, true)
check(count(NS.db.char.knownTaxi) == 0, "the world map's list is not taken as discovery, at login or at a flight master")
C_TaxiMap.GetAllTaxiNodes = function() return everything end
TG.LearnTaxi(true)
check(count(NS.db.char.knownTaxi) == 0, "nothing is read while no flight map is open")

-- AllTheThings' record of this character's flight paths is a starting point
local realGUID = UnitGUID
UnitGUID = function(u) return u == "player" and "Player-1" or nil end
ATTCharacterData = { ["Player-1"] = { FlightPaths = { [25] = 1, [80] = 1 } }, ["Player-2"] = { FlightPaths = { [2] = 1 } } }
reset()
check(TG.ImportTaxi() == 2 and NS.db.char.knownTaxi[80] == true and NS.db.char.knownTaxi[2] == nil,
    "this character's own recorded flight paths are imported, no one else's")
ATTCharacterData, UnitGUID = nil, realGUID

-- Forever: the account-wide set is not routed on
NS.isForever = true
NS.taxiShared = nil               -- as if Core/Init.lua had not decided: the fallback must not share Forever's set
reset()
NS.db.global.knownTaxi[9] = true                  -- another character found this one
check(TG.TaxiShared() == false, "Forever flight paths are per character")
check(TG.IsTaxiKnownID(9) == false, "a flight path only another character found is not known here")
NS.db.char.knownTaxi[9] = true
check(TG.IsTaxiKnownID(9) == true, "a flight path this character found is known")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
