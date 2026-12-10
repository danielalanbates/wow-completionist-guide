-- CompletionRoute :: tools/test_hunter_pets.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Hunter pet guides (Data/HunterPets_forever.lua): one top pick per mode (PvP, Solo, Party) under the Hunter class folder.  Run from the repo root:  luajit tools/test_hunter_pets.lua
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
check(kinds[1] and kinds[1].desc == "top PvP pet: Spider" and kinds[2].desc == "top Solo pet: Cat" and kinds[3].desc == "top Party pet: Wolf",
    "each route names its top pet: Spider, Cat, Wolf")
check(A.Start("Pets") == false, "a start with no kind is refused")

-- one guide per mode: the top pick, in the Hunter class folder
local pvp, solo, party = G.registry["pets:pvp"], G.registry["pets:solo"], G.registry["pets:party"]
check(pvp and pvp.petFamily == "Spider" and pvp.petKind == "pvp" and pvp.petPick == true, "the PvP guide is the Spider pick")
check(solo and solo.petFamily == "Cat" and solo.petKind == "solo", "the Solo guide is the Cat pick")
check(party and party.petFamily == "Wolf" and party.petKind == "party", "the Party guide is the Wolf pick")
check(pvp and pvp.classFolder == "Hunter" and pvp.type == "Pets", "pet guides sit in the Hunter class folder")
local count = 0 for _, id in ipairs(G.list) do local x = G.registry[id] if x and x.type == "Pets" then count = count + 1 end end
check(count == 3, "three pet guides, one per mode (" .. count .. ")")
check(pvp and pvp.text:find("Source:", 1, true) ~= nil and pvp.text:find("PlayHub", 1, true) ~= nil, "the PvP step names its pick and sources")

-- each route starts its mode's pick
check(A.Start("Pets", "pvp") ~= false and A.KindOf("Pets") == "pvp", "the PvP route starts")
A.Advance()
local g = A.current and A.current.guide
check(g and g.petKind == "pvp" and g.petFamily == "Spider", "the PvP route is the Spider pick")
check(A.Start("Pets", "solo") ~= false and A.KindOf("Pets") == "solo", "the Solo route starts")
A.Advance()
g = A.current and A.current.guide
check(g and g.petKind == "solo" and g.petFamily == "Cat", "the Solo route is the Cat pick")
check(G.IsSideGuide(pvp), "pet guides are side guides: never the next guide in a leveling chain")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
