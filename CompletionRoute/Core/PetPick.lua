-- CompletionRoute :: Core/PetPick.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- The PvP pet guide points at the closest Spider to the hunter's level without going over it (owner, 2026-12-10).  Among the
-- spiders whose top level is at or below the hunter's level, the highest level wins; among the spots of those spiders, the one
-- nearest the hunter (on the hunter's map, else by travel time) is named.  The data has no creature family, so the spiders
-- are the creatures named Spider (Data/PetSpiders_forever.lua); whether each is tameable is not in the data.
local _, NS = ...
local PP = {}
NS.PetPick = PP

local BASE = {}   -- guide id -> the text the data gives

-- The highest spider whose top level is at or below the level (ties by name), or nil
function PP.Spider(level)
    local best
    for _, c in ipairs(NS.PetSpiders or {}) do
        if c.maxLevel <= level and (not best or c.maxLevel > best.maxLevel or (c.maxLevel == best.maxLevel and c.name < best.name)) then
            best = c
        end
    end
    return best
end

-- The spot to name: the spot nearest the hunter on the hunter's map; else the spot with the least travel time (one per map,
-- at most 30); else the first spot.  px, py are the hunter's position in 0..1.
local function spotFor(spots, map, px, py)
    local best, bestD
    for _, s in ipairs(spots) do
        if map and s.map == map then
            local dx, dy = s.x - px * 100, s.y - py * 100
            local d = dx * dx + dy * dy
            if not bestD or d < bestD then best, bestD = s, d end
        end
    end
    if best then return best end
    local seen, tried = {}, {}
    for _, s in ipairs(spots) do
        if not seen[s.map] and #tried < 30 then seen[s.map] = true tried[#tried + 1] = s end
    end
    local router = NS.Router and NS.Router.TravelSecondsFromPlayer
    if router then
        local bestSecs
        for _, s in ipairs(tried) do
            local ok, secs = pcall(router, { zone = s.map, coords = { { x = s.x / 100, y = s.y / 100 } }, action = "N" }, nil, true)
            if ok and secs and (not bestSecs or secs < bestSecs) then best, bestSecs = s, secs end
        end
        if best then return best end
    end
    return spots[1]
end

-- The creature and spot to point at for a level and a position: nil when no spider is at or below the level
function PP.Pick(level, map, px, py)
    local top = PP.Spider(level)
    if not top then return nil end
    local spots, owner = {}, {}
    for _, c in ipairs(NS.PetSpiders or {}) do
        if c.maxLevel == top.maxLevel then
            for _, s in ipairs(c.spots) do spots[#spots + 1] = s owner[s] = c end
        end
    end
    local s = spotFor(spots, map, px or 0, py or 0)
    return owner[s] or top, s
end

-- The guide's step is settled when its route starts (PP.Reset from Core/AutoRoute.lua), not on every re-pick: a step whose
-- text moves with the hunter's position changes its key and leaves the guide with nothing pending.
local ready = {}
function PP.Reset(id) ready[id] = nil end

-- Puts the spider for the hunter's level and position first in the PvP guide.  Returns the creature and spot, or nil.
function PP.Prepare(force)
    local id = "pets:pvp"
    local g = NS.Guide and NS.Guide.registry and NS.Guide.registry[id]
    if not g then return nil end
    if not BASE[id] then BASE[id] = g.text end
    if ready[id] and not force then return ready[id].c, ready[id].s end
    local level = (NS.Util and NS.Util.PlayerLevel and NS.Util.PlayerLevel()) or UnitLevel("player") or 1
    local map, px, py = nil, 0, 0
    if NS.Util and NS.Util.PlayerPos then map, px, py = NS.Util.PlayerPos() end
    local c, s = PP.Pick(level, map, px, py)
    local text = BASE[id]
    if c then
        local line = ("N Tame %s (level %d-%d), the closest spider to your level %d|M|%.1f,%.1f|Z|%d; %s|N|Not every spider can be tamed: check the taming prompt.|"):format(
            c.name, c.minLevel, c.maxLevel, level, s.x, s.y, s.map, s.zone)
        text = line .. "\n" .. BASE[id]
    end
    if g.text ~= text then g.text = text g.steps = nil end
    ready[id] = { c = c, s = s }
    return c, s
end

-- The Solo guide points at its named pick (NS.PetNamed.solo, Data/PetNamed_forever.lua): its nearest spot.  Settled when
-- the route starts, as the PvP guide is.
function PP.PrepareSolo()
    local id = "pets:solo"
    local g = NS.Guide and NS.Guide.registry and NS.Guide.registry[id]
    local pick = NS.PetNamed and NS.PetNamed.solo
    if not (g and pick) then return nil end
    if not BASE[id] then BASE[id] = g.text end
    if ready[id] then return ready[id].c, ready[id].s end
    local map, px, py = nil, 0, 0
    if NS.Util and NS.Util.PlayerPos then map, px, py = NS.Util.PlayerPos() end
    local spots = pick.spots
    local s = spotFor(spots, map, px or 0, py or 0)
    -- the guide format splits steps on ";", so the source list uses commas
    local src = pick.sources:gsub(";", ",")
    local line = ("N Tame %s (level %d), the rare cat the solo guide points at|M|%.1f,%.1f|Z|%d; %s|N|%s.|"):format(
        pick.name, pick.minLevel, s.x, s.y, s.map, s.zone, src)
    local text = line .. "\n" .. BASE[id]
    if g.text ~= text then g.text = text g.steps = nil end
    ready[id] = { c = pick, s = s }
    return pick, s
end
