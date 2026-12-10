-- CompletionRoute :: Core/Disenchant.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Gold > Disenchanting (owner, 2026-12-10): the items to buy, ranked by what their disenchant returns minus the price.
-- The returns are not in the client data for WoW Forever (the loot table is not exported), so they are learned in game.
-- Each disenchant records the item's group (quality, armor or weapon, item level band) and the materials its loot
-- messages report.  The yields are kept per group, account-wide (NS.db.global.disenchant).  Prices come from the
-- auction scan (Core/AuctionProfit.lua).
local _, NS = ...
local D = {}
NS.Disenchant = D

local DISENCHANT_SPELL = 13262   -- Disenchant (Classic spell id)
local WINDOW_S = 3               -- seconds after the cast succeeds in which its loot messages still count
local GUIDE_ID = "disenchant:forever:top"
local QUALITY = { [2] = "uncommon", [3] = "rare", [4] = "epic" }
local pending = nil              -- the disenchant being cast: { id, before = bag counts, mats = {}, open }
local seq = 0

-- The group of an item: "quality:kind:ilvl-band" for uncommon, rare and epic armor or weapons; nil for anything else
function D.GroupKeyFrom(quality, itemClass, ilvl)
    if type(quality) ~= "number" or quality < 2 or quality > 4 or type(ilvl) ~= "number" then return nil end
    local kind = (itemClass == "Armor" and "armor") or (itemClass == "Weapon" and "weapon") or nil
    if not kind then return nil end
    return quality .. ":" .. kind .. ":" .. (math.floor(ilvl / 10) * 10)
end

function D.GroupKey(link)
    if type(GetItemInfo) ~= "function" or not link then return nil end
    local _, _, quality, ilvl, _, itemClass = GetItemInfo(link)
    return D.GroupKeyFrom(quality, itemClass, ilvl)
end

-- A loot message "You receive loot: [item]x3." as (item id, count), or nil for any other message
function D.ParseLoot(msg)
    if type(msg) ~= "string" or not msg:find("You receive loot", 1, true) then return nil end
    local id = msg:match("item:(%d+)")
    if not id then return nil end
    local count = tonumber(msg:match("x(%d+)%.?%s*$")) or 1
    return tonumber(id), count
end

-- The bags as item link -> count, read at the start of a cast
local function bagCounts()
    local counts = {}
    if type(GetContainerNumSlots) ~= "function" or type(GetContainerItemInfo) ~= "function" then return counts end
    for bag = 0, 4 do
        for slot = 1, (GetContainerNumSlots(bag) or 0) do
            local _, count, _, _, _, _, link = GetContainerItemInfo(bag, slot)
            if link then counts[link] = (counts[link] or 0) + (count or 1) end
        end
    end
    return counts
end

-- The one item whose count went down between the two readings: the item the disenchant consumed.  nil when the
-- count of such items is not exactly one (the reading is then ambiguous and is not recorded).
local function consumed(before, after)
    local found, n = nil, 0
    for link, c in pairs(before) do
        if (after[link] or 0) < c then found = link; n = n + 1 end
    end
    if n == 1 then return found end
    return nil
end

-- One disenchant's materials, added to its group's tally
function D.Record(group, mats)
    local db = NS.db and NS.db.global
    if not (db and group and mats and next(mats) ~= nil) then return false end
    db.disenchant = db.disenchant or {}
    local g = db.disenchant[group] or { samples = 0, mats = {} }
    db.disenchant[group] = g
    g.samples = g.samples + 1
    for id, c in pairs(mats) do g.mats[id] = (g.mats[id] or 0) + c end
    return true
end

-- The learned value of one disenchant of a group (copper), its sample count, and how many of its materials have no
-- price on the latest scan.  nil when the group has not been learned.
function D.Expected(group)
    local tally = NS.db and NS.db.global and NS.db.global.disenchant
    local g = tally and tally[group]
    if not g or g.samples < 1 then return nil end
    local value, unpriced = 0, 0
    for id, c in pairs(g.mats) do
        local p = NS.AuctionProfit.Quote(id)
        if p then value = value + (c / g.samples) * p else unpriced = unpriced + 1 end
    end
    return value, g.samples, unpriced
end

-- Items to buy, most profitable first: the cheapest listing on the latest scan minus the learned disenchant value.
-- Also returns how many priced items the client has no item info for (materials included, so this is not a count of
-- gear) and how many were skipped because a material of their group has no price.
function D.Ranked(n)
    local AP = NS.AuctionProfit
    local realm = AP.RealmKey()
    local c = realm and AP.Index(realm)
    local rows, notLoaded, unpriced = {}, 0, 0
    if not c then return rows, notLoaded, unpriced end
    for key in pairs(c.idx) do
        local id = tonumber(key)
        local price = id and AP.Price(realm, id)
        if price then
            local name, _, quality, ilvl, _, itemClass = GetItemInfo(id)
            if not name then
                notLoaded = notLoaded + 1
            else
                local group = D.GroupKeyFrom(quality, itemClass, ilvl)
                local value, samples, missing
                if group then value, samples, missing = D.Expected(group) end
                if value and missing == 0 then
                    rows[#rows + 1] = { id = id, name = name, price = price, value = value, profit = value - price,
                        group = group, samples = samples }
                elseif value then
                    unpriced = unpriced + 1
                end
            end
        end
    end
    table.sort(rows, function(a, b)
        if a.profit ~= b.profit then return a.profit > b.profit end
        return a.id < b.id
    end)
    local top = {}
    for i = 1, math.min(n or 10, #rows) do
        if rows[i].profit > 0 then top[#top + 1] = rows[i] end
    end
    return top, notLoaded, unpriced
end

-- The guide's step text: the top items to buy, one line each, or what is still missing.  No "|" or ";" inside it.
function D.Lines(n)
    local AP = NS.AuctionProfit
    local tally = NS.db and NS.db.global and NS.db.global.disenchant or {}
    local groups, samples = 0, 0
    for _, g in pairs(tally) do groups = groups + 1; samples = samples + g.samples end
    if groups == 0 then
        return "nothing learned yet: disenchant some uncommon, rare or epic armor or weapons and this list fills in with what each one returns."
    end
    if not (AP.RealmKey() and AP.Index(AP.RealmKey())) then
        return "no auction scan for this realm yet: scan the auction house with an auction addon and this list fills in."
    end
    local top, _, unpriced = D.Ranked(n or AP.TOP_N)
    if #top == 0 then
        return ("no learned item is profitable on the latest scan (%d groups, %d disenchants learned; %d items skipped for an unpriced material)."):format(groups, samples, unpriced)
    end
    local parts = {}
    for i, r in ipairs(top) do
        local quality = QUALITY[tonumber(r.group:match("^(%d)"))] or "gear"
        local kind = r.group:match("^%d:(%a+)")
        local band = tonumber(r.group:match(":(%d+)$"))
        parts[#parts + 1] = ("%d. %s: buy %s, returns %s, profit %s (%s %s ilvl %d-%d, %d learned)"):format(i, r.name,
            AP.Money(r.price), AP.Money(r.value), AP.Money(r.profit), quality, kind, band, band + 9, r.samples)
    end
    return table.concat(parts, " / ")
end

-- Register (or re-register) the one disenchant guide
function D.RegisterGuide()
    if not (NS.Guide and NS.Guide.Register) then return 0 end
    local AP = NS.AuctionProfit
    local day, source = AP.ScanDate(), AP.SourceLabel()
    NS.Guide.Register({ id = GUIDE_ID, name = "Disenchanting: top items to buy by profit", type = "Gold",
        goldKind = "Disenchanting", minlevel = 1, maxlevel = 60, forever = true,
        text = ("N Top %d items to buy by disenchant profit%s%s|N|%s"):format(AP.TOP_N,
            source and (" (" .. source .. ")") or "", day and (", scan " .. day) or "", D.Lines(AP.TOP_N)) })
    return 1
end

-- The guide's text changes as yields are learned: drop the registered copy and register it again
function D.Refresh()
    local G = NS.Guide
    if not G then return end
    G.registry[GUIDE_ID] = nil
    for i = #G.list, 1, -1 do if G.list[i] == GUIDE_ID then table.remove(G.list, i) end end
    G.InvalidateAvailable()
    D.RegisterGuide()
end

-- Records the pending disenchant when its window is over: the consumed item's group and the loot it returned
function D.Finish()
    local p = pending
    pending = nil
    if not (p and p.open) then return false end
    local link = consumed(p.before, bagCounts())
    local group = link and D.GroupKey(link)
    if not group or next(p.mats) == nil then
        NS:Debug("disenchant not recorded: " .. (link and "no uncommon, rare or epic armor or weapon, or no loot" or "the item was not one bag item"))
        return false
    end
    if not D.Record(group, p.mats) then return false end
    NS:Debug("disenchant recorded: " .. group)
    D.Refresh()
    return true
end

-- The cast starts: the bags are read.  A cast that never succeeded is dropped here.
function D.OnCastStart(unit, spellID)
    if unit ~= "player" or spellID ~= DISENCHANT_SPELL then return end
    D.Finish()
    seq = seq + 1
    pending = { id = seq, before = bagCounts(), mats = {}, open = false }
end

-- The cast succeeds: the window for its loot opens and closes WINDOW_S later
function D.OnCastSucceeded(unit, spellID)
    if unit ~= "player" or spellID ~= DISENCHANT_SPELL or not pending then return end
    pending.open = true
    local id = pending.id
    NS:After(WINDOW_S, function() if pending and pending.id == id then D.Finish() end end)
end

-- A loot message while a disenchant is pending.  Any loot in that time counts, so a mob drop in the same seconds would
-- be counted too; the averages over many disenchants wash that out.
function D.OnLoot(msg)
    if not pending then return end
    local id, count = D.ParseLoot(msg)
    if id then pending.mats[id] = (pending.mats[id] or 0) + count end
end

NS:RegisterEvent("UNIT_SPELLCAST_START", function(_, unit, _, spellID) D.OnCastStart(unit, spellID) end)
NS:RegisterEvent("UNIT_SPELLCAST_SUCCEEDED", function(_, unit, _, spellID) D.OnCastSucceeded(unit, spellID) end)
NS:RegisterEvent("CHAT_MSG_LOOT", function(_, msg) D.OnLoot(msg) end)

if NS.On then
    NS:On("PLAYER_READY", function()
        if NS.After then NS:After(3, function() D.RegisterGuide() end) end
    end)
end
