-- CompletionRoute :: tools/test_kinds.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Gold, Professions and Items split into kinds, and each kind starts its own route; there is no route over a whole
-- category (owner 2026-12-10).  Gathering guides are split by profession from their name.
-- Run from the repo root:  luajit tools/test_kinds.lua
arg = { [0] = "driver", "--no-route", "--level", "7", "--race", "Tauren", "--class", "HUNTER", "--faction", "Horde", "--at", "1412,47.5,62.7" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
local A = NS.Auto
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end
local function ids(list) local out = {} for _, e in ipairs(list) do out[e.id] = true end return out end

-- the gathering split, by name
check(A.GoldKindOf({ goldKind = "Gathering", name = "Alterac Mountains Herbalism circuit (coarse)" }) == "Herbalism", "gathering: herbalism by name")
check(A.GoldKindOf({ goldKind = "Gathering", name = "Winterspring Mining circuit" }) == "Mining", "gathering: mining by name")
check(A.GoldKindOf({ goldKind = "Gathering", name = "Ore circuit, Stranglethorn" }) == "Mining", "gathering: ore by name")
check(A.GoldKindOf({ goldKind = "Gathering", name = "Mulgore Skinning circuit" }) == "Skinning", "gathering: skinning by name")
check(A.GoldKindOf({ goldKind = "Gathering", name = "Shore watch" }) == "Gathering", "gathering: 'shore' is not 'ore'")
check(A.GoldKindOf({ goldKind = "Fishing", name = "Anything" }) == "Fishing", "other gold kinds keep their goldKind")

-- the kind lists: no master entry, and the kinds this flavor has
NS.AuctionProfit.RegisterDisenchantGuide()   -- registered at login in the game
local gold = ids(A.KindsOf("Gold"))
check(gold.Herbalism and gold.Mining and gold.Skinning and gold.Fishing and gold["Mob Farming"] and gold.Disenchanting, "gold: herbalism, mining, skinning, fishing, mob farming, disenchanting are kinds")
check(not gold.Methods, "gold: no Methods kind (the methods guides were removed)")
check(not gold.Gathering, "gold: no leftover Gathering kind")
local prof = ids(A.KindsOf("Professions"))
check(prof.Cooking and prof["First Aid"], "professions: each profession is a kind")
local items = A.KindsOf("Items")
check(#items > 0, "items: kinds listed")
local hasNil = false
for _, e in ipairs(items) do if e.id == nil or e.name == "All collectible items" then hasNil = true end end
check(not hasNil, "items: no master 'All collectible items' kind")

-- starting a category without a kind is refused: no master route
local cat0 = NS.Store and NS.Store().cat
check(A.Start("Gold") == false, "gold: a start with no kind is refused")
check(A.Start("Items") == false, "items: a start with no kind is refused")
check(A.Start("Professions") == false, "professions: a start with no kind is refused")
check(A.KindOf("Gold") == nil, "gold: no kind is stored after a refused start")

-- a kind starts its own route, and the route is of that kind
check(A.Start("Gold", "Fishing") ~= false, "gold: Fishing starts")
check(A.KindOf("Gold") == "Fishing", "gold: the stored kind is Fishing")
A.Advance()
local u = A.current
check(u and u.guide and A.GoldKindOf(u.guide) == "Fishing", "gold: the picked route is a Fishing guide")
check(A.Describe("Gold"):find("Fishing", 1, true) ~= nil, "gold: the category row names the kind")
check(A.Start("Gold", { goldKind = "Mob Farming" }) ~= false and A.KindOf("Gold") == "Mob Farming", "gold: a table option sets the kind")
A.Advance()
u = A.current
check(u and u.guide and A.GoldKindOf(u.guide) == "Mob Farming", "gold: the next pick is a Mob Farming guide")

check(A.Start("Gold", "NoSuchKind") == false, "gold: an unknown kind is refused")
check(A.Start("Professions", "Cooking") ~= false and A.KindOf("Professions") == "Cooking", "professions: Cooking starts its own route")
check(A.Start("Items", "t") ~= false and A.KindOf("Items") == "t", "items: toys start their own route")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
