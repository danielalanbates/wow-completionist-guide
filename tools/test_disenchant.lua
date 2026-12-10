-- CompletionRoute :: tools/test_disenchant.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Gold > Disenchanting (Core/Disenchant.lua): yields are learned from disenchants, grouped by quality, kind and item
-- level band; the items to buy are ranked by the learned value minus the auction price.  Bags, item info, loot and the
-- auction database are synthetic.  Run from the repo root:  luajit tools/test_disenchant.lua
arg = { [0] = "driver", "--no-route", "--level", "10", "--race", "Orc", "--class", "WARRIOR", "--faction", "Horde", "--at", "1438,50,50" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
local AP, D = NS.AuctionProfit, NS.Disenchant
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end

-- item info: id -> name, quality, item level, class (what GetItemInfo would return for a cached item)
local ITEMS = {
    [100] = { "Green Helm", 2, 25, "Armor" },
    [101] = { "Blue Sword", 3, 52, "Weapon" },
    [102] = { "Epic Ring", 4, 60, "Armor" },
    [104] = { "Cheap Helm", 2, 27, "Armor" },
}
local function itemId(x)
    if type(x) == "number" then return x end
    return tonumber(tostring(x):match("item:(%d+)"))
end
GetItemInfo = function(x)
    local id = itemId(x)
    local it = id and ITEMS[id]
    if not it then return nil end
    return it[1], "|Hitem:" .. id .. "|h", it[2], it[3], 1, it[4]
end

-- bags: one slot per item, bag 0 only
local BAG = {}
local function putItem(slot, id) BAG[slot] = { link = "|Hitem:" .. id .. "|h[item]|h|r", count = 1 } end
GetContainerNumSlots = function(bag) return bag == 0 and 4 or 0 end
GetContainerItemInfo = function(bag, slot)
    local s = bag == 0 and BAG[slot]
    if not s then return nil end
    return "texture", s.count, false, 2, true, false, s.link
end

-- timers run when the test says so (the window after a successful cast)
local TIMERS = {}
C_Timer = { After = function(_, fn) TIMERS[#TIMERS + 1] = fn end }
local function runTimers()
    local ts = TIMERS
    TIMERS = {}
    for _, fn in ipairs(ts) do fn() end
end

-- the auction database: the latest scan is day 100 on the Horde PvE realm.  Item 103 has a price but no item info.
AUCTIONATOR_PRICE_DATABASE = { ["PvE Horde"] = { {
    ["11082"] = { l = { ["100"] = 300 }, h = { ["100"] = 300 }, m = 300 },   -- Greater Astral Essence
    ["10998"] = { l = { ["100"] = 50 },  h = { ["100"] = 50 },  m = 50 },    -- Lesser Astral Essence
    ["100"]   = { l = { ["100"] = 200 }, h = { ["100"] = 200 }, m = 200 },   -- Green Helm
    ["101"]   = { l = { ["100"] = 5000 }, h = { ["100"] = 5000 }, m = 5000 }, -- Blue Sword
    ["102"]   = { l = { ["100"] = 9000 }, h = { ["100"] = 9000 }, m = 9000 }, -- Epic Ring
    ["103"]   = { l = { ["100"] = 100 }, h = { ["100"] = 100 }, m = 100 },   -- an item the client has not loaded
    ["104"]   = { l = { ["100"] = 100 }, h = { ["100"] = 100 }, m = 100 },   -- Cheap Helm
} } }
NS.db = NS.db or { global = {}, profile = {}, char = {} }
NS.db.global.disenchant = nil

-- one disenchant: the item in the bag slot is consumed and the loot messages arrive
local function disenchant(slot, loot)
    D.OnCastStart("player", 13262)
    BAG[slot] = nil
    for _, m in ipairs(loot) do D.OnLoot(m) end
    D.OnCastSucceeded("player", 13262)
    runTimers()
end
local function loot(id, count)
    return ("You receive loot: |cffffffff|Hitem:%d::::|h[mat]|h|r%s."):format(id, count and count > 1 and ("x" .. count) or "")
end

-- groups
check(D.GroupKeyFrom(2, "Armor", 25) == "2:armor:20", "an uncommon armor at item level 25 is group 2:armor:20")
check(D.GroupKeyFrom(3, "Weapon", 52) == "3:weapon:50", "a rare weapon at item level 52 is group 3:weapon:50")
check(D.GroupKeyFrom(1, "Armor", 25) == nil, "a grey item has no group")
check(D.GroupKeyFrom(5, "Armor", 25) == nil, "a legendary item has no group")
check(D.GroupKeyFrom(2, "Consumable", 25) == nil, "a consumable has no group")
check(D.GroupKeyFrom(2, "Armor", nil) == nil, "an item without an item level has no group")

-- loot messages
local id, c = D.ParseLoot(loot(11082, 2))
check(id == 11082 and c == 2, "a loot message with a count gives the item and the count")
id, c = D.ParseLoot(loot(10998))
check(id == 10998 and c == 1, "a loot message without a count is one item")
check(D.ParseLoot("You receive item: |Hitem:1|h[X]|h|r.") == nil, "a message that is not loot is ignored")
check(D.ParseLoot("Some chat line") == nil, "chat is ignored")

-- a disenchant of Green Helm (group 2:armor:20) returns 2 Greater Astral Essence and 1 Lesser Astral Essence
putItem(1, 100)
disenchant(1, { loot(11082, 2), loot(10998) })
local g = NS.db.global.disenchant and NS.db.global.disenchant["2:armor:20"]
check(g and g.samples == 1, "one disenchant is recorded in its group")
check(g and g.mats[11082] == 2 and g.mats[10998] == 1, "its materials are recorded with their counts")

-- a disenchant of Blue Sword (group 3:weapon:50) returns 1 Greater Astral Essence: worth 300, not worth buying at 5000
putItem(2, 101)
disenchant(2, { loot(11082) })
check(NS.db.global.disenchant["3:weapon:50"] ~= nil, "a second group is recorded")

-- a disenchant of Epic Ring (group 4:armor:60) returns a material with no price: the group cannot be valued yet
putItem(3, 102)
disenchant(3, { loot(99999) })
check(NS.db.global.disenchant["4:armor:60"] ~= nil, "a group with an unpriced material is still recorded")

-- a cast that never succeeds is not recorded
putItem(1, 100)
D.OnCastStart("player", 13262)
BAG[1] = nil
D.OnLoot(loot(11082))
check(D.Finish() == false and NS.db.global.disenchant["2:armor:20"].samples == 1, "a cast that never succeeds is not recorded")

-- two items gone at once is ambiguous and is not recorded
putItem(1, 100)
putItem(2, 101)
D.OnCastStart("player", 13262)
BAG[1], BAG[2] = nil, nil
D.OnLoot(loot(11082))
D.OnCastSucceeded("player", 13262)
runTimers()
check(NS.db.global.disenchant["2:armor:20"].samples == 1 and NS.db.global.disenchant["3:weapon:50"].samples == 1,
    "two items consumed at once are not recorded")

-- ranking: the learned value of 2:armor:20 is 2 x 300 + 1 x 50 = 650 copper a disenchant
local top, notLoaded, unpriced = D.Ranked(10)
check(#top == 2 and top[1].name == "Cheap Helm" and top[2].name == "Green Helm", "the two profitable items are ranked, Cheap Helm first")
check(top[1] and top[1].value == 650 and top[1].profit == 550, "Cheap Helm: value 650, profit 550 (650 minus 100)")
check(top[2] and top[2].profit == 450, "Green Helm: value 650, profit 450 (650 minus 200)")
check(notLoaded == 3, "priced items with no item info are counted (the two materials and the unloaded helm)")
check(unpriced == 1, "the Epic Ring group is skipped because its material has no price (Blue Sword is valued, just not profitable)")

-- guide text
check(D.RegisterGuide() == 1, "the disenchant guide registers")
local gd = NS.Guide.registry["disenchant:forever:top"]
check(gd and gd.goldKind == "Disenchanting" and gd.type == "Gold", "the guide is a gold guide of the Disenchanting kind")
local lines = gd and gd.text:match("|N|(.*)$") or ""
check(lines:find("1. Cheap Helm: buy 1s, returns 6s 50c, profit 5s 50c", 1, true) ~= nil, "the guide lists the item, its buy price, the learned return and the profit")
check(not lines:find("[|;]"), "the guide's list has no '|' or ';'")
check(AP.RegisterDisenchantGuide == nil, "the old static disenchant guide is gone")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
