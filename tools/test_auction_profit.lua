-- CompletionRoute :: tools/test_auction_profit.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Profession guides by auction profit (Core/AuctionProfit.lua): only the latest scan day is priced, profit is product
-- minus reagents, the band filter, and one single-step guide per band.  A synthetic Auctionator database is used.
-- Run from the repo root:  luajit tools/test_auction_profit.lua
arg = { [0] = "driver", "--no-route", "--level", "10", "--race", "NightElf", "--class", "WARRIOR", "--faction", "Alliance", "--at", "1438,50,50" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
local AP, P = NS.AuctionProfit, NS.Progress
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end

-- days are string keys; the latest day in the realm is 100
AUCTIONATOR_PRICE_DATABASE = { ["PvE Alliance"] = { {
    ["11287"] = { l = { ["100"] = 160 }, h = { ["99"] = 50, ["100"] = 172 }, m = 172 },   -- Lesser Magic Wand (product)
    ["4470"]  = { l = { ["100"] = 10 },  h = { ["100"] = 10 },  m = 10 },                -- Simple Wood
    ["10938"] = { l = { ["100"] = 50 },  h = { ["100"] = 50 },  m = 50 },                -- Lesser Magic Essence
    ["11288"] = { l = { ["99"] = 300 },  h = { ["99"] = 300 },  m = 300 },               -- Greater Magic Wand: only an old scan
} } }

check(AP.RealmKey() == "PvE Alliance", "the faction's PvE realm is the price key")
check(AP.Price("PvE Alliance", 11287) == 160, "the price is the lowest buyout on the latest scan day (160, not the old 50)")
check(AP.Price("PvE Alliance", 11288) == nil, "a price only on an older scan is not used")
check(AP.Price("PvE Alliance", 999999) == nil, "an item not in the database has no price")

local lesser
for _, r in ipairs(AP.Top("Enchanting", 75, 150, 10)) do if r.recipe.name == "Lesser Magic Wand" then lesser = r end end
check(lesser ~= nil and lesser.profit == 100, "Lesser Magic Wand: profit 160 - (10 + 50) = 100 copper")
check(lesser and lesser.cost == 60 and lesser.product == 160, "its product and reagent costs are right")
local top, unpriced, priced = AP.Top("Enchanting", 75, 150, 10)
check(#top >= 1 and top[1].recipe.name == "Lesser Magic Wand", "the top recipe in 75-150 is the one priced")
check(unpriced > 0 and priced == #top, "recipes with a missing price are counted, not listed")
local outside = AP.Top("Enchanting", 225, 300, 10)
check(#outside == 0, "a band with no priced recipe lists none")

check(AP.Money(10000) == "1g" and AP.Money(100) == "1s" and AP.Money(0) == "0c", "money reads as gold, silver, copper")
check(AP.Money(-132) == "-1s 32c", "a loss is shown with a minus")
check(AP.Lines("Enchanting", 75, 150, 10):find("Lesser Magic Wand: profit 1s", 1, true) ~= nil, "the step text names the recipe and its profit")
check(not AP.Lines("Enchanting", 75, 150, 10):find("[|;]"), "the step text has no '|' or ';' (the guide format uses them)")
check(AP.Lines("Enchanting", 225, 300, 10):find("makes a profit", 1, true) ~= nil, "a band with no profitable craft says so, rather than listing a loss")

local made = AP.RegisterGuides()
check(made == 4, "one guide per band (4)")
check(NS.Guide.registry["auction:enchanting:75-150"] ~= nil and NS.Guide.registry["auction:enchanting:75-150"].type == "Gold", "the 75-150 band guide is registered as a gold guide")
P.Load("auction:enchanting:75-150", { quiet = true })
local first = P.Upcoming(1)[1]
check(first and first.action == "N" and first.title:find("Top 10 by AH profit", 1, true) ~= nil, "the band guide is one note step listing the top 10")

-- a second source fills an item Auctionator does not have, and Auctionator still wins where it has the item
AP.RegisterSource({ name = "Other", price = function(id) if id == 4470 then return 999 end if id == 11287 then return 1 end return nil end })
check(AP.Quote(11287) == 160, "Auctionator is asked first: 11287 is 160 there, not the other source's 1")
check(AP.Quote(4470) == 10, "an item Auctionator has is priced from Auctionator")
check(AP.Quote(999999) == nil, "an item no source has has no price")
local fallback = { name = "Fallback", price = function(id) if id == 10938 then return 40 end return nil end }
AP.sources[#AP.sources + 1] = fallback
check(AP.Quote(10938) == 50 and select(2, AP.Quote(10938)) == "Auctionator", "the first source with a price answers, here Auctionator's 50")
AP.sources[#AP.sources] = nil
AP.sources[#AP.sources] = nil
check(#AP.sources == 1 and AP.sources[1].name == "Auctionator", "the test sources are removed again")

check(AP.RegisterDisenchantGuide() == 1 and NS.Guide.registry["disenchant:forever:top"] ~= nil, "the disenchant guide is registered")
check(NS.Guide.registry["disenchant:forever:top"].goldKind == "Disenchanting", "the disenchant guide is a gold guide of the Disenchanting kind")
local dis = AP.DisenchantLines(10)
check(dis:find("Lesser Magic Essence: 50c each", 1, true) ~= nil, "the disenchant line shows a priced material's price")
check(dis:find("Strange Dust", 1, true) == nil, "a material with no price on the latest scan is not listed")
check(not dis:find("[|;]"), "the disenchant line has no '|' or ';'")
NS.player.faction = "Horde"
check(AP.RealmKey() == "PvE Horde" and AP.Index("PvE Horde") == nil, "a Horde character has no Alliance prices")
NS.player.faction = "Alliance"

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
