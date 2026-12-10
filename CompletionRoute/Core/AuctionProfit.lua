-- CompletionRoute :: Core/AuctionProfit.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Profession guides by auction profit (owner, 2026-12-10).  Prices come from Auctionator's price database
-- (AUCTIONATOR_PRICE_DATABASE, the faction's PvE realm), and only the latest scan day is used: a price on an older day
-- is not a price now.  Each skill band gets one guide with a single step that lists the top 10 recipes by profit.
-- Profit per craft = product price - reagent prices.  Money is copper in Auctionator's database.
local ADDON, NS = ...
local AP = {}
NS.AuctionProfit = AP

AP.TOP_N = 10

-- Auctionator's realm key for the character's faction on a PvE realm: "PvE Alliance" or "PvE Horde"
function AP.RealmKey()
    local f = NS.player and NS.player.faction
    if f ~= "Alliance" and f ~= "Horde" then return nil end
    return "PvE " .. f
end

-- An index of one realm's price records by item id, and the latest scan day (days are string keys in the database)
local cache = {}
function AP.Index(realm)
    local db = _G.AUCTIONATOR_PRICE_DATABASE
    local t = db and realm and db[realm]
    if type(t) ~= "table" then return nil end
    local c = cache[realm]
    if c and c.src == t then return c end
    local idx, latest = {}, nil
    for _, part in ipairs(t) do
        if type(part) == "table" then
            for key, rec in pairs(part) do
                if type(rec) == "table" then
                    idx[tostring(key)] = rec
                    if type(rec.h) == "table" then
                        for d in pairs(rec.h) do
                            local n = tonumber(d)
                            if n and (not latest or n > latest) then latest = n end
                        end
                    end
                end
            end
        end
    end
    c = { src = t, idx = idx, latest = latest }
    cache[realm] = c
    return c
end

-- The price of an item on the latest scan day (copper): the lowest buyout seen that day, or the only one.  nil when
-- the item was not seen on the latest scan.
function AP.Price(realm, id)
    local c = AP.Index(realm)
    local rec = c and c.idx[tostring(id)]
    if type(rec) ~= "table" or not c.latest then return nil end
    local day = tostring(c.latest)
    return (type(rec.l) == "table" and rec.l[day]) or (type(rec.h) == "table" and rec.h[day]) or nil
end

-- Price sources.  Each auction addon's saved price data is one source: { name, price(id) -> copper or nil, scanDay() }.
-- Auctionator is verified against its saved variables (AUCTIONATOR_PRICE_DATABASE).  A source is only added once its
-- layout has been checked against a real saved file: a wrong layout would price everything wrongly.
AP.sources = {}
function AP.RegisterSource(src)
    if type(src) == "table" and type(src.price) == "function" then AP.sources[#AP.sources + 1] = src end
end
AP.RegisterSource({
    name = "Auctionator",
    price = function(id) local realm = AP.RealmKey() return realm and AP.Price(realm, id) or nil end,
    scanDay = function() local c = AP.Index(AP.RealmKey()) return c and c.latest or nil end,
})

-- The price of an item from the first source that has it on its latest scan, and that source's name
function AP.Quote(id)
    for _, src in ipairs(AP.sources) do
        local p = src.price(id)
        if p then return p, src.name end
    end
    return nil
end

-- The name of the first source that has a scan, for the guide's title
function AP.SourceLabel()
    for _, src in ipairs(AP.sources) do
        if src.scanDay and src.scanDay() then return src.name end
    end
    return nil
end

-- Copper as gold, silver, copper
function AP.Money(c)
    if type(c) ~= "number" then return "?" end
    local neg = c < 0
    c = math.floor(math.abs(c) + 0.5)
    local g, s, k = math.floor(c / 10000), math.floor((c % 10000) / 100), c % 100
    local parts = {}
    if g > 0 then parts[#parts + 1] = g .. "g" end
    if s > 0 then parts[#parts + 1] = s .. "s" end
    if k > 0 or #parts == 0 then parts[#parts + 1] = k .. "c" end
    return (neg and "-" or "") .. table.concat(parts, " ")
end

-- The latest scan day as a date, when the client can tell dates
function AP.ScanDate(realm)
    local c = AP.Index(realm or AP.RealmKey())
    if not (c and c.latest) then return nil end
    local ok, txt = pcall(function()
        return date("%Y-%m-%d", time({ year = 2020, month = 1, day = 1, hour = 0 }) + c.latest * 86400)
    end)
    return ok and txt or nil
end
