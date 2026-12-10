-- CompletionRoute :: Core/PetPick.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- The PvP pet guide points at the Spider closest to your level without going over it (owner, 2026-12-10).  The data
-- has no creature family, so the spiders are the creatures named Spider (Data/PetSpiders_forever.lua); whether each is
-- tameable is not in the data.  The guide's text is set when its route starts, from the hunter's level.
local _, NS = ...
local PP = {}
NS.PetPick = PP

local BASE = {}   -- guide id -> the text the data gives

-- The highest spider whose top level is at or below the level, or nil (a level below every spider)
function PP.Spider(level)
    local best
    for _, c in ipairs(NS.PetSpiders or {}) do
        if c.maxLevel <= level and (not best or c.maxLevel > best.maxLevel or (c.maxLevel == best.maxLevel and c.name < best.name)) then
            best = c
        end
    end
    return best
end

-- Puts the spider for the hunter's level first in the PvP guide.  Returns the spider, or nil.
function PP.Prepare()
    local id = "pets:pvp"
    local g = NS.Guide and NS.Guide.registry and NS.Guide.registry[id]
    if not g then return nil end
    if not BASE[id] then BASE[id] = g.text end
    local level = (NS.Util and NS.Util.PlayerLevel and NS.Util.PlayerLevel()) or UnitLevel("player") or 1
    local s = PP.Spider(level)
    local text = BASE[id]
    if s then
        local line = ("N Tame %s (level %d-%d), the closest spider to your level %d|M|%.1f,%.1f|Z|%d; %s|N|Not every spider can be tamed: check the taming prompt.|"):format(
            s.name, s.minLevel, s.maxLevel, level, s.x, s.y, s.map, s.zone)
        text = line .. "\n" .. BASE[id]
    end
    if g.text ~= text then g.text = text g.steps = nil end
    return s
end
