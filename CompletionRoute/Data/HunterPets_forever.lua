-- CompletionRoute :: Data/HunterPets_forever.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Hunter pet guides for WoW Forever (owner, 2026-12-10): for each pet family, three automatic routes (PvP, Solo, Party).
-- Each route is one guide with one note step.  Picks are family-level and come only from the sources named; a family and
-- mode without a sourced pick says so.  Sources: Rankedboost (tier list updated 2026-11-22), PlayHub (undated), ExitLag,
-- Leprestore (beta), Destructoid.  Add a pick only with a source, and name the source.
local _, NS = ...

local FAMILIES = { "Bear", "Boar", "Cat", "Crab", "Crocolisk", "Hyena", "Spider", "Wolf", "Tallstrider", "Bat" }
local MODES = { "PvP", "Solo", "Party" }
local MODE_DESC = {
    PvP = "best pick for player-versus-player",
    Solo = "best pick for solo leveling and single targets",
    Party = "best pick for dungeons and groups",
}
-- family|mode -> { pick, why, source }
local PICKS = {
    ["Spider|PvP"] = { "Spider", "Best PvP pet per PlayHub; Web Spray immobilizes a target for a slow.", "PlayHub; Destructoid" },
    ["Hyena|PvP"] = { "Hyena", "Solid PvP tier.", "Rankedboost" },
    ["Crocolisk|PvP"] = { "Crocolisk", "Swap in against healers for their healing reduction.", "PlayHub" },
    ["Crab|PvP"] = { "Crab", "Situational PvP pick.", "Rankedboost" },
    ["Bat|PvP"] = { "Bat", "Situational PvP pick.", "Rankedboost" },
    ["Bear|Solo"] = { "Bear", "Default solo leveling pet: durable, and holds several enemies at once.", "ExitLag" },
    ["Cat|Solo"] = { "Cat", "Strong against single bosses; top leveling tier.", "ExitLag; Rankedboost" },
    ["Boar|Solo"] = { "Boar", "A tier for leveling.", "Rankedboost" },
    ["Wolf|Party"] = { "Wolf", "Dungeon pick; the strongest group melee pet.", "Rankedboost; Leprestore" },
    ["Bear|Party"] = { "Bear", "Pet tanking for groups.", "Rankedboost" },
    ["Tallstrider|Party"] = { "Tallstrider", "For a hunter whose own physical damage matters most.", "Leprestore" },
}

local order = 0
for fi, family in ipairs(FAMILIES) do
    for mi, mode in ipairs(MODES) do
        order = order + 1
        local kind = family:lower() .. ":" .. mode:lower()
        local label = family .. ": " .. mode
        local pick = PICKS[family .. "|" .. mode]
        local text
        if pick then
            -- the guide format splits steps on ";", so the source list uses commas
            local why = pick[2]:gsub(";", ",")
            local src = pick[3]:gsub(";", ",")
            text = ("N %s for %s: %s|N|%s Source: %s."):format(family, mode, pick[1], why, src)
        else
            text = ("N %s for %s: no verified pick yet|N|The sources do not rank this family for this mode. Pick from the family's other modes or check a current Forever list."):format(family, mode)
        end
        local desc = pick and (pick[1] .. " (" .. MODE_DESC[mode] .. ")") or ("no verified pick yet (" .. MODE_DESC[mode] .. ")")
        NS.Guide.Register({ id = "pets:" .. kind, name = label .. " pet", type = "Pets", minlevel = 1, maxlevel = 60,
            forever = true, petKind = kind, petLabel = label, petDesc = desc, petOrder = order, text = text })
    end
end
