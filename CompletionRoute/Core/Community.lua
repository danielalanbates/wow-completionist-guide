-- CompletionRoute :: Core/Community.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Recorded places correct the guides (owner, 2026-12-03: contributions should update the add-on by themselves).
-- A step whose guide point is missing or only approximate takes the recorded one: first the player's own
-- (Core/Contribute.lua), then the place several players agree on (Data/Community.lua: empty today; players' shared places reach releases through the guide data,
-- tools/wiki/gen_wiki_guides.py --contributions).
-- An exact wiki point is never replaced.  One visit to a quest giver fixes the other quests of that NPC in the same
-- guide.  Applied once, when a guide is parsed, after the baked order has been matched on the guide's own points.
local ADDON, NS = ...
local U, G = NS.Util, NS.Guide
local Cm = {}
NS.Community = Cm

-- weight a record needs: one accept or turn-in (3) places an NPC; an objective needs two ticks (2 each)
Cm.MIN_OWN = { A = 3, T = 3, C = 4 }
local KIND = { A = "A", a = "A", T = "T", t = "T", C = "C", K = "C", l = "C" }

function Cm.On() return not (NS.db and NS.db.profile and NS.db.profile.communitySpots == false) end

-- Is the guide's own point only a stand-in?  An accept / turn-in: any fallback source (its note says "(location: ...").
-- An objective: only no point, or a place-page point - a database spawn is a real spawn and is left alone.
function Cm.Approximate(s)
    if not s.coords or s.zoneInherited then return true end
    local note = s.note
    if not note then return false end
    if KIND[s.action] == "C" then return note:find(" page; ", 1, true) ~= nil or note:find("(zone only", 1, true) ~= nil end
    return note:find("(location:", 1, true) ~= nil or note:find("No exact spot", 1, true) ~= nil
        or note:find("(zone only", 1, true) ~= nil
end

local function valid(m, x, y) return m and x and y and x > 0 and x < 1 and y > 0 and y < 1 end

local function ownSpot(key, need)
    local C = NS.Contribute
    if not (C and C.Areas and NS.db and NS.db.global) then return nil end
    local a = C.Areas(key)[1]
    if a and (a.w or 0) >= need and valid(a.m, a.x / 100, a.y / 100) then return a.m, a.x / 100, a.y / 100, "own" end
end

local function sharedSpot(key)
    local data = NS.CommunityData and NS.CommunityData[NS.dataFlavor or NS.flavor]
    local row = data and data[key]
    if type(row) ~= "string" then return nil end
    local m, x, y = row:match("^(%d+),([%d%.]+),([%d%.]+),%d+$")
    m, x, y = tonumber(m), tonumber(x), tonumber(y)
    if x and y and valid(m, x / 100, y / 100) then return m, x / 100, y / 100, "players" end
end

-- map, x, y (0..1), "own" | "players" for a step key
function Cm.Spot(key, kind)
    if not key then return nil end
    local m, x, y, who = ownSpot(key, Cm.MIN_OWN[kind] or 3)
    if m then return m, x, y, who end
    return sharedSpot(key)
end

local function continent(map)
    local HBD = NS.HBD
    if not (HBD and map) then return nil end
    local wx, _, inst = HBD:GetWorldCoordinatesFromZone(0.5, 0.5, map)
    return wx and inst or nil
end

local function place(s, m, x, y, who)
    -- a record on another continent than the step names is not this step's place
    local a, b = continent(s.zone), continent(m)
    if a and b and a ~= b then return false end
    s.guideCoords, s.guideZone = s.coords, s.zone
    s.coords = { { x = x, y = y } }
    s.zone, s.zoneName, s.zoneInherited = m, U.MapName(m), nil
    s.community = who
    return true
end

function Cm.Apply(steps)
    if not Cm.On() then return 0 end
    local C, CM = NS.Contribute, NS.CostModel
    if not (C and C.KeyFor) then return 0 end
    local npcs, waiting, n = {}, {}, 0
    for _, s in ipairs(steps) do
        local kind = KIND[s.action]
        -- an accept that an item starts happens wherever the item is opened: no place of its own
        if kind and s.qid and not (kind == "A" and (s.item or s.loot)) then
            local m, x, y, who = Cm.Spot(C.KeyFor(s), kind)
            local npc = kind ~= "C" and CM and CM.NpcName and CM.NpcName(s) or nil
            if m and npc and not npcs[npc] then npcs[npc] = { m, x, y, who } end
            if Cm.Approximate(s) then
                if m then
                    if place(s, m, x, y, who) then n = n + 1 end
                elseif npc then
                    waiting[#waiting + 1] = { s, npc }
                end
            end
        end
    end
    for _, w in ipairs(waiting) do
        local at = npcs[w[2]]
        if at and place(w[1], at[1], at[2], at[3], at[4]) then n = n + 1 end
    end
    return n
end
