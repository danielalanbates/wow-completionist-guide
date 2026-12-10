-- CompletionRoute :: tools/test_auction_profit.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Auction prices (Core/AuctionProfit.lua): only the latest scan day is priced, a price is the lowest seen that day, and
-- other sources fill in what Auctionator does not have.  A synthetic Auctionator database is used.
-- Run from the repo root:  luajit tools/test_auction_profit.lua
arg = { [0] = "driver", "--no-route", "--level", "10", "--race", "NightElf", "--class", "WARRIOR", "--faction", "Alliance", "--at", "1438,50,50" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
local AP = NS.AuctionProfit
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

check(AP.Money(10000) == "1g" and AP.Money(100) == "1s" and AP.Money(0) == "0c", "money reads as gold, silver, copper")
check(AP.Money(-132) == "-1s 32c", "a loss is shown with a minus")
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

NS.player.faction = "Horde"
check(AP.RealmKey() == "PvE Horde" and AP.Index("PvE Horde") == nil, "a Horde character has no Alliance prices")
NS.player.faction = "Alliance"

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
