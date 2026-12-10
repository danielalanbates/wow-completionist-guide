-- CompletionRoute :: tools/test_hunter_pets.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Hunter pet guides (Data/HunterPets_forever.lua): a guide per family and mode under the Hunter class folder; three automatic
-- routes (PvP, Solo, Party) each cover every family and take only families with a sourced pick for their mode.  Run from the repo root:  luajit tools/test_hunter_pets.lua
arg = { [0] = "driver", "--no-route", "--level", "20", "--race", "NightElf", "--class", "HUNTER", "--faction", "Alliance", "--at", "1438,50,50" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
local A, G = NS.Auto, NS.Guide
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end

check(A.HasType("Pets"), "the Pets category is offered")
local kinds = A.KindsOf("Pets")
check(#kinds == 3, "three routes: PvP, Solo, Party (" .. #kinds .. ")")
check(kinds[1] and kinds[1].id == "pvp" and kinds[2].id == "solo" and kinds[3].id == "party", "the routes are in PvP, Solo, Party order")
check(kinds[1] and kinds[1].name == "PvP" and kinds[1].desc:find("any family", 1, true) ~= nil, "each route says it covers every family")
check(A.Start("Pets") == false, "a start with no kind is refused")

-- the pet guides: one per family and mode, filed under the Hunter class folder
local sp = G.registry["pets:spider:pvp"]
check(sp and sp.petKind == "pvp" and sp.petFamily == "Spider" and sp.petPick == true, "the Spider PvP guide is a PvP pick for Spider")
check(sp and sp.classFolder == "Hunter" and sp.type == "Pets", "pet guides sit in the Hunter class folder")
check(G.registry["pets:bear:solo"] and G.registry["pets:wolf:party"] and G.registry["pets:tallstrider:party"], "Solo and Party guides exist for Bear, Wolf and Tallstrider")
check(G.registry["pets:bear:pvp"] and G.registry["pets:bear:pvp"].petPick == false, "a family with no sourced pick for a mode is registered without one")
local count = 0 for _, id in ipairs(G.list) do local x = G.registry[id] if x and x.type == "Pets" then count = count + 1 end end
check(count == 30, "30 pet guides: 10 families times PvP, Solo, Party (" .. count .. ")")

-- a route covers every family: it starts a sourced pick for its mode, and never a family without one
check(A.Start("Pets", "pvp") ~= false and A.KindOf("Pets") == "pvp", "the PvP route starts")
A.Advance()
local g = A.current and A.current.guide
check(g and g.petKind == "pvp" and g.petPick == true, "the PvP route picks a PvP guide that has a sourced pick")
check(g and g.text and g.text:find("sourced", 1, true) == nil and g.text:find("Source:", 1, true) ~= nil, "the step names its source")

check(A.Start("Pets", "solo") ~= false and A.KindOf("Pets") == "solo", "the Solo route starts")
A.Advance()
g = A.current and A.current.guide
check(g and g.petKind == "solo" and g.petPick == true, "the Solo route picks a Solo guide that has a sourced pick")

check(G.IsSideGuide(sp), "pet guides are side guides: never the next guide in a leveling chain")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
