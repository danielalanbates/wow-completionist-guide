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
    TG.LearnTaxi(true)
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
