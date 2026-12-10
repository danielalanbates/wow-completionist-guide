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

-- The skill bands a profession's guides are split into (Enchanting: the Classic bands of 75 skill points)
AP.BANDS = { { 1, 75 }, { 75, 150 }, { 150, 225 }, { 225, 300 } }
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

-- One craft: product value, reagent cost and profit.  profit is nil when any price is missing.
function AP.Profit(realm, recipe)
    local product = AP.Quote(recipe.item)
    local cost, missing = 0, {}
    for _, r in ipairs(recipe.reagents) do
        local p = AP.Quote(r[1])
        if p then cost = cost + p * r[2] else missing[#missing + 1] = r[3] end
    end
    if not product then missing[#missing + 1] = recipe.name end
    local complete = #missing == 0
    return { recipe = recipe, product = product, cost = cost, profit = complete and (product * (recipe.qty or 1) - cost) or nil,
             missing = missing }
end

-- The recipes of a profession whose skill band overlaps [lo, hi], priced and ranked by profit.  Returns the top n,
-- how many were priced, and how many had no complete price.
function AP.Top(profession, lo, hi, n, realm)
    realm = realm or AP.RealmKey()
    local priced, unpriced = {}, 0
    for _, rc in ipairs((NS.AuctionRecipes or {})[profession] or {}) do
        if rc.band[1] <= hi and rc.band[2] >= lo then
            local r = AP.Profit(realm, rc)
            if r.profit then priced[#priced + 1] = r else unpriced = unpriced + 1 end
        end
    end
    table.sort(priced, function(a, b)
        if a.profit ~= b.profit then return a.profit > b.profit end
        return a.recipe.spell < b.recipe.spell
    end)
    local top = {}
    for i = 1, math.min(n or AP.TOP_N, #priced) do top[i] = priced[i] end
    return top, unpriced, #priced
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

-- The step text for a band: the most profitable recipes, one line each.  Only crafts that make money are named (a loss
-- is not a recommendation); the count of the rest is given.  No "|" or ";" (the guide format uses them).
function AP.Lines(profession, lo, hi, n)
    local priced, unpriced = AP.Top(profession, lo, hi, 1000)
    local winners = {}
    for _, r in ipairs(priced) do if r.profit > 0 then winners[#winners + 1] = r end end
    if #winners == 0 then
        return ("no %s recipe in %d-%d makes a profit on the latest scan (%d priced, %d unpriced)."):format(
            profession, lo, hi, #priced, unpriced)
    end
    local parts = {}
    for i = 1, math.min(n or AP.TOP_N, #winners) do
        local r = winners[i]
        parts[#parts + 1] = ("%d. %s: profit %s (sells %s, mats %s)"):format(i, r.recipe.name, AP.Money(r.profit),
            AP.Money(r.product), AP.Money(r.cost))
    end
    local more = #winners - (n or AP.TOP_N)
    if more > 0 then parts[#parts + 1] = ("%d more profitable"):format(more) end
    return table.concat(parts, " / ")
end

-- One single-step guide per profession band, registered for the routes list and the professions auto route.
function AP.RegisterGuides()
    if not (NS.Guide and NS.Guide.Register and NS.AuctionRecipes) then return 0 end
    local realm = AP.RealmKey()
    if not realm or not AP.Index(realm) then return 0 end
    local day = AP.ScanDate(realm)
    local source = AP.SourceLabel()
    local made = 0
    for profession in pairs(NS.AuctionRecipes) do
        for _, b in ipairs(AP.BANDS) do
            local lo, hi = b[1], b[2]
            local id = ("auction:%s:%d-%d"):format(profession:lower(), lo, hi)
            local title = ("Top %d by AH profit, %s %d-%d%s%s"):format(AP.TOP_N, profession, lo, hi,
                source and (" (" .. source .. ")") or "", day and (", scan " .. day) or "")
            -- a gold guide: the Gold category's kinds are gold-making methods, and this one is the Enchanting kind
            NS.Guide.Register({ id = id, name = ("%s %d-%d: top AH profit"):format(profession, lo, hi), type = "Gold",
                goldKind = profession, skillMin = lo, skillMax = hi, minlevel = 1, maxlevel = 60, forever = true,
                text = ("N %s|N|%s"):format(title, AP.Lines(profession, lo, hi, AP.TOP_N)) })
            made = made + 1
        end
    end
    return made
end

-- Disenchanting (owner, 2026-12-10): the materials a disenchant can return, ranked by their price on the latest scan.
-- The disenchant yields are not in the client data, so no yield is claimed: only the prices.  Item ids are the
-- Classic-era materials (names from the client's item table).
AP.DISENCHANT_MATERIALS = {
    { 10940, "Strange Dust" }, { 11083, "Soul Dust" }, { 11137, "Vision Dust" }, { 11176, "Dream Dust" },
    { 16204, "Illusion Dust" }, { 17019, "Arcane Dust" }, { 20028, "Glittering Dust" },
    { 10938, "Lesser Magic Essence" }, { 10939, "Greater Magic Essence" }, { 11134, "Lesser Mystic Essence" },
    { 11135, "Greater Mystic Essence" }, { 10998, "Lesser Astral Essence" }, { 11082, "Greater Astral Essence" },
    { 11174, "Lesser Nether Essence" }, { 11175, "Greater Nether Essence" }, { 16202, "Lesser Eternal Essence" },
    { 16203, "Greater Eternal Essence" },
    { 10978, "Small Glimmering Shard" }, { 11084, "Large Glimmering Shard" }, { 11138, "Small Glowing Shard" },
    { 11139, "Large Glowing Shard" }, { 11177, "Small Radiant Shard" }, { 11178, "Large Radiant Shard" },
    { 14343, "Small Brilliant Shard" }, { 14344, "Large Brilliant Shard" },
    { 20725, "Nexus Crystal" }, { 22202, "Small Obsidian Shard" }, { 22203, "Large Obsidian Shard" },
}

-- The disenchant materials with a price on the latest scan, dearest first: "1. Name: price each / ..."
function AP.DisenchantLines(n)
    local rows = {}
    for _, m in ipairs(AP.DISENCHANT_MATERIALS) do
        local price = AP.Quote(m[1])
        if price then rows[#rows + 1] = { name = m[2], price = price } end
    end
    if #rows == 0 then return "no disenchant material has a price on the latest scan." end
    table.sort(rows, function(a, b) if a.price ~= b.price then return a.price > b.price end return a.name < b.name end)
    local parts = {}
    for i = 1, math.min(n or AP.TOP_N, #rows) do
        parts[#parts + 1] = ("%d. %s: %s each"):format(i, rows[i].name, AP.Money(rows[i].price))
    end
    return table.concat(parts, " / ")
end

-- The one disenchant guide: a single note step, a gold guide of the Disenchanting kind
function AP.RegisterDisenchantGuide()
    if not (NS.Guide and NS.Guide.Register) then return 0 end
    local day, source = AP.ScanDate(), AP.SourceLabel()
    NS.Guide.Register({ id = "disenchant:forever:top", name = "Disenchanting: top materials by AH price", type = "Gold",
        goldKind = "Disenchanting", minlevel = 1, maxlevel = 60, forever = true,
        text = ("N Top %d disenchant materials by AH price%s%s|N|%s"):format(AP.TOP_N,
            source and (" (" .. source .. ")") or "", day and (", scan " .. day) or "", AP.DisenchantLines(AP.TOP_N)) })
    return 1
end

if NS.On then
    NS:On("PLAYER_READY", function()
        if NS.After then NS:After(3, function() AP.RegisterGuides() AP.RegisterDisenchantGuide() end) end
    end)
end
