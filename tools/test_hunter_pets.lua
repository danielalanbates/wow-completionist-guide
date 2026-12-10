-- CompletionRoute :: tools/test_hunter_pets.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Hunter pet guides (Data/HunterPets_forever.lua): per family, three automatic routes (PvP, Solo, Party); a route with no
-- sourced pick says so.  Run from the repo root:  luajit tools/test_hunter_pets.lua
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
check(#kinds == 30, "30 kinds: 10 families times PvP, Solo, Party (" .. #kinds .. ")")
check(kinds[1] and kinds[1].id == "bear:pvp" and kinds[2].id == "bear:solo" and kinds[3].id == "bear:party",
    "a family's three routes are next to each other, in PvP, Solo, Party order")
check(kinds[1] and kinds[1].name == "Bear: PvP", "the row is named for the family and mode")
check(A.Start("Pets") == false, "a start with no kind is refused")

check(A.Start("Pets", "spider:pvp") ~= false and A.KindOf("Pets") == "spider:pvp", "the Spider PvP route starts")
A.Advance()
local g = A.current and A.current.guide
check(g and g.petKind == "spider:pvp", "the Spider PvP route picks the Spider guide")
check(g and g.text and g.text:find("Spider", 1, true) ~= nil and g.text:find("PlayHub", 1, true) ~= nil, "the step names the pick and its source")

check(A.Start("Pets", "bear:pvp") ~= false, "a route with no sourced pick still starts")
A.Advance()
g = A.current and A.current.guide
check(g and g.text and g.text:find("no verified pick yet", 1, true) ~= nil, "a route with no sourced pick says so")

check(G.IsSideGuide(G.registry["pets:spider:pvp"]), "pet guides are side guides: never the next guide in a leveling chain")
check(G.registry["pets:bear:solo"] and G.registry["pets:wolf:party"] and G.registry["pets:tallstrider:party"], "the Solo and Party guides exist for Bear, Wolf and Tallstrider")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
