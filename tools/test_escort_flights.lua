-- CompletionRoute :: tools/test_escort_flights.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Owner, 2026-12-11: escort quests say "Escort" (and why the NPC may be missing), and a flight through other flight
-- masters is one flight: Orgrimmar to Ratchet must not read "fly to Crossroads" first.
-- Run from the repo root:  luajit tools/test_escort_flights.lua
arg = { [0] = "driver", "--no-route", "--level", "20" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
local G, P, TG = NS.Guide, NS.Progress, NS.TravelGraph
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end
local function parse(line) return assert(G.ParseLine(line, 1, nil)) end

-- escort quests
local acc = parse("A Free From the Hold|QID|898|M|30,30|Z|1412; Mulgore|")
local turn = parse("T Free From the Hold|QID|898|M|30,30|Z|1412; Mulgore|")
local plain = parse("A Plainstrider Menace|QID|844|M|30,30|Z|1412; Mulgore|")
check(G.IsEscort(acc) and G.StepTitle(acc) == "Free From the Hold (Escort)", "a listed escort quest says (Escort)")
check(G.EscortWhy(acc) == G.ESCORT_WHY and G.EscortWhy(turn) == nil, "accepting says why the NPC may be missing")
check(not G.IsEscort(plain) and G.StepTitle(plain) == "Plainstrider Menace" and G.EscortWhy(plain) == nil, "other quests are unchanged")
local e = P.StepEntry(acc)
check(e.text == "Accept Free From the Hold (Escort)" and e.note and e.note:find(G.ESCORT_WHY, 1, true) == 1,
    "the current-steps list says it too")
local realTitle = C_QuestLog.GetTitleForQuestID
C_QuestLog.GetTitleForQuestID = function() return "Free From the Hold" end
check(P.StepEntry(acc).text == "Accept Free From the Hold (Escort)", "once, with the client's own quest name")
C_QuestLog.GetTitleForQuestID = realTitle
parse("C Some New Quest|QID|999001|QO|1|N|Escort Pal out of the cave.|")
check(G.IsEscort(parse("A Some New Quest|QID|999001|")), "an unlisted quest is found by its 'Escort ...' objective")

G.Register({ id = "t:escort", name = "Escort", type = "Quests", zone = 1412, minlevel = 1, maxlevel = 30,
    text = "A Free From the Hold|QID|898|M|30.0,30.0|Z|1412; Mulgore|" })
P.Load("t:escort", { quiet = true })
local rec = NS.Router.Recommendation()
check(rec and rec.text and rec.text:find("Free From the Hold (Escort)", 1, true) ~= nil, "the arrow says (Escort): " .. tostring(rec and rec.text))

-- one flight through the Crossroads
local cfg = NS.db.profile.routing
cfg.assumeAllTaxi, cfg.taxiPolicy = nil, "known"
TG.Ensure()
local org, cross, ratchet = TG.taxiByID[23], TG.taxiByID[25], TG.taxiByID[80]
assert(org and cross and ratchet, "Forever taxi data lacks Orgrimmar, Crossroads or Ratchet")
local function fly(known)
    NS.db.char.knownTaxi = known
    TG.TaxiChanged()
    return TG.FindPath(org.wx + 5, org.wy, org.inst, ratchet.wx + 5, ratchet.wy, ratchet.inst, { hearth = false })
end
local function taxiLegs(path)
    local out = {}
    for _, l in ipairs(path and path.legs or {}) do if l.mode == "taxi" then out[#out + 1] = l end end
    return out
end
local path = fly({ [23] = true, [25] = true, [80] = true })
local legs = taxiLegs(path)
check(#legs == 1 and legs[1].from == org and legs[1].to == ratchet, "one flight, Orgrimmar to Ratchet: " .. TG.Describe(path))
check(legs[1] and legs[1].hops and #legs[1].hops == 1 and legs[1].hops[1] == cross, "it still knows it passes the Crossroads")
local sum = TG.Summary(path)
check(sum:find("Ratchet", 1, true) ~= nil and sum:find("Crossroads", 1, true) == nil, "the step window says: " .. sum)
check(#taxiLegs(fly({ [23] = true, [80] = true })) == 0 or taxiLegs(fly({ [23] = true, [80] = true }))[1].to ~= cross,
    "without the Crossroads flight path no flight goes through it")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
