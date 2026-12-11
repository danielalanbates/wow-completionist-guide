-- CompletionRoute :: Core/PetPick.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Each hunter pet guide is one step pointing at one beast (owner, 2026-12-10), from Data/PetTargets_forever.lua:
--   PvP    a Spider that teaches Web           (the highest rank the hunter's level allows)
--   Party  a Wolf that teaches Furious Howl    (the same rule)
--   Solo   Broken Tooth from level 37, a cat at the hunter's level before that
-- Never a beast in the other faction's own zones.  Not above the hunter's level; among beasts within NEAR levels of the
-- highest such one, the quickest to reach.
local _, NS = ...
local PP = {}
NS.PetPick = PP

PP.MODES = { "pvp", "solo", "party" }
local NEAR = 2
-- the zones and cities a faction's guards hold, by uiMap id
local ENEMY = {
    Horde = { [1426] = true, [1429] = true, [1432] = true, [1436] = true, [1438] = true, [1439] = true, [1453] = true,
              [1455] = true, [1457] = true },
    Alliance = { [1411] = true, [1412] = true, [1413] = true, [1420] = true, [1421] = true, [1454] = true, [1456] = true,
                 [1458] = true },
}

-- The beasts with a spot this faction can use: { b = beast, spots = {...} }
local function reachable(data, faction, skip)
    local enemy, out = ENEMY[faction] or {}, {}
    for _, b in ipairs(data.beasts) do
        if not (skip and skip[b.name]) then
            local spots = {}
            for _, s in ipairs(b.spots) do if not enemy[s[1]] then spots[#spots + 1] = s end end
            if #spots > 0 then out[#out + 1] = { b = b, spots = spots } end
        end
    end
    return out
end

local function filter(list, ok)
    local out = {}
    for _, e in ipairs(list) do if ok(e.b) then out[#out + 1] = e end end
    return out
end

-- The beasts that qualify for a level, before distance: list, and the level the hunter must reach first (or nil)
local function candidates(data, list, level)
    local lv = data.rankLevel
    local usable = filter(list, function(b) return b.min <= level and (not lv or lv[b.teach] <= level) end)
    if #usable == 0 then
        -- too low for any of them: the first one to come back for
        local need
        local function at(b) return math.max(b.min, lv and lv[b.teach] or 1) end
        for _, e in ipairs(list) do if not need or at(e.b) < need then need = at(e.b) end end
        return filter(list, function(b) return at(b) == need end), need
    end
    if lv then
        local top = 0
        for _, e in ipairs(usable) do top = math.max(top, e.b.teach) end
        usable = filter(usable, function(b) return b.teach == top end)
    end
    local plain = filter(usable, function(b) return b.rank == 0 end)      -- no elites or rares while there is another
    if #plain > 0 then usable = plain end
    local best = 0
    for _, e in ipairs(usable) do best = math.max(best, math.min(e.b.max, level)) end
    return filter(usable, function(b) return math.min(b.max, level) >= best - NEAR end)
end

-- The quickest spot to reach among the candidates: one spot per beast and map (the nearest on the hunter's own map)
local function nearest(list, map, px, py)
    local tries = {}
    for _, e in ipairs(list) do
        local byMap = {}
        for _, s in ipairs(e.spots) do
            local d = (s[1] == map) and ((s[2] - px * 100) ^ 2 + (s[3] - py * 100) ^ 2) or 0
            local cur = byMap[s[1]]
            if not cur then
                byMap[s[1]] = { b = e.b, s = s, d = d }
                tries[#tries + 1] = byMap[s[1]]
            elseif d < cur.d then
                cur.s, cur.d = s, d
            end
        end
    end
    local router = NS.Router and NS.Router.TravelSecondsFromPlayer
    local best, bestSecs
    for _, t in ipairs(tries) do
        local secs
        if router then
            local ok, v = pcall(router, { zone = t.s[1], coords = { { x = t.s[2] / 100, y = t.s[3] / 100 } }, action = "N" }, nil, true)
            secs = ok and v or nil
        end
        -- no travel time: the hunter's own map first, by distance
        secs = secs or (t.s[1] == map and 1e6 + t.d or 2e6)
        if not bestSecs or secs < bestSecs then best, bestSecs = t, secs end
    end
    if best then return best.b, best.s end
end

-- The beast and spot for a mode, level, faction and position (px, py in 0..1).  skip = { [name] = true }, ignored when it
-- would leave nothing.  Third result: the level to reach first, when the hunter is still too low.
function PP.Pick(mode, level, faction, map, px, py, skip)
    local data = NS.PetTargets and NS.PetTargets[mode]
    if not data then return nil end
    local list = reachable(data, faction, skip)
    if #list == 0 and skip then list = reachable(data, faction) end
    if #list == 0 then return nil end
    if data.named then
        local named = filter(list, function(b) return b.name == data.named end)
        if named[1] and level >= named[1].b.min then
            return nearest(named, map, px or 0, py or 0)
        end
        list = filter(list, function(b) return b.name ~= data.named end)
    end
    local cands, need = candidates(data, list, level)
    local b, s = nearest(cands, map, px or 0, py or 0)
    return b, s, need
end

-- The guide's one step.  No ";" or "|" in the note: both split the guide format.
local function line(data, b, s, level, need)
    local zone = (NS.PetZones and NS.PetZones[s[1]]) or tostring(s[1])
    local range = (b.min == b.max) and tostring(b.min) or (b.min .. "-" .. b.max)
    local title, note
    if data.ability then
        local nextAt = data.rankLevel[b.teach + 1]
        title = ("Tame %s (level %s) to learn %s rank %d"):format(b.name, range, data.ability, b.teach)
        note = ("Fight with it until chat says you learned %s, then teach it to your %s with Beast Training."):format(
            data.ability, data.family:lower())
        if nextAt then note = note .. (" Next rank at level %d."):format(nextAt) end
    else
        title = ("Tame %s (level %s)"):format(b.name, range)
        if b.name == data.named then note = "Rare cat with a very fast attack. It may not be up when you arrive."
        else note = ("The cat for your level. From level 37 this guide points at %s."):format(data.named) end
    end
    if need then title = ("At level %d: "):format(need) .. title
    elseif b.max > level then note = note .. (" Pick one that is level %d or lower."):format(level) end
    return ("N %s|M|%.1f,%.1f|Z|%d; %s|N|%s|"):format(title, s[2], s[3], s[1], zone, note)
end

local function skips()
    local st = NS.Auto and NS.Auto.Store and NS.Auto.Store()
    return st, st and st.petSkip
end

local BASE = {}    -- guide id -> the text the data gives
-- The step is settled when its route starts (PP.Reset), not on every re-pick: a step whose text moves with the hunter's
-- position changes its key.
local ready = {}
function PP.Reset(mode)
    if mode then ready[mode] = nil else ready = {} end
end

function PP.Prepare(mode)
    local id = "pets:" .. tostring(mode)
    local g = NS.Guide and NS.Guide.registry and NS.Guide.registry[id]
    local data = NS.PetTargets and NS.PetTargets[mode]
    if not (g and data) then return nil end
    if not BASE[id] then BASE[id] = g.text end
    local level = math.floor((NS.Util and NS.Util.PlayerLevel and NS.Util.PlayerLevel()) or UnitLevel("player") or 1)
    local r = ready[mode]
    if r and r.placed and r.level == level then return r.b, r.s end
    local faction = UnitFactionGroup and UnitFactionGroup("player")
    local map, px, py = nil, 0, 0
    if NS.Util and NS.Util.PlayerPos then map, px, py = NS.Util.PlayerPos() end
    local _, skip = skips()
    local b, s, need = PP.Pick(mode, level, faction, map, px, py, skip)
    local text = b and line(data, b, s, level, need) or BASE[id]
    if g.text ~= text then g.text = text g.steps = nil end
    -- a pick made before the client knew where the hunter stands is made again next time
    ready[mode] = { b = b, s = s, level = level, placed = map ~= nil }
    return b, s
end

-- The player passed on the beast shown: remember it and let the next Prepare name another.  Returns its name.
function PP.Skip(mode)
    local r, st = ready[mode], skips()
    if not (r and r.b and st) then return nil end
    st.petSkip = st.petSkip or {}
    st.petSkip[r.b.name] = true
    ready[mode] = nil
    return r.b.name
end
