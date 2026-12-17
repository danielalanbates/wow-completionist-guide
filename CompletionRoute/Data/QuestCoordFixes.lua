-- Completionist's Guide :: Data/QuestCoordFixes.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Hand-checked location corrections for single quest steps (Core/Guide.lua G.ApplyCoordFix).  A key is the step's own
-- wrong point: "<action>|<quest>|<objective>|<zone>|<x>,<y>" with the zone-percent point as written in the guide.
-- The value is { zone, x*100, y*100 } of the corrected point.  Only that step moves; the step keys do not change.
--
-- Magistrate Sevren (NPC 1499), The Prodigal Lich (quest 405), accept step, Tirisfal Glades:
--   the wiki infobox point 60.0, 50.0 is about 60 yards from where he stands (reported 2026-12-09: the arrow ended on an
--   empty spot in Brill, next to the right place).  Corrected to 61.3, 50.8 from the emulator spawn: cmangos classic-db
--   (commit 64adf9f62008df8d530e5d88e3c89aa85e42dc38, creature 1499, world 2305.9, 265.2) read through the Blizzard
--   UiMapAssignment bounds of Tirisfal Glades (tools/maps_era.lua).  The same reading puts Bethor Iceshard (1498) at
--   84.1, 17.4 and Gunther Arcanus at 68.2, 41.9, exactly as the wiki has them.
--   Cross-checks: TrinityCore TDB442 spawn reads 61.1, 50.5; the Warcraft Wiki quest page gives 61.0, 50.6.
--
-- Loaded by the Classic TOCs only (Vanilla, TBC, Mists, Forever).  Retail has no such step.

local _, NS = ...
NS.QuestCoordFixes = NS.QuestCoordFixes or {}
NS.QuestCoordFixes["A|405||1420|60.0,50.0"] = { 1420, 61.3, 50.8 }

-- A fix may also carry `obj`, the objective's name in the quest log, for a step the wiki numbers differently from the game.
-- Everything below is the world before Cataclysm: on Mists the same points are right as they are.
if NS.flavor == "era" or NS.flavor == "tbc" then
    local F = NS.QuestCoordFixes
    -- Ashenvale quest givers the wiki draws where they moved to in Cataclysm (reported 2026-12-16: "ashenvale outrunners
    -- quest is MIA", the arrow ended in Splintertree Post with nobody there).  Each is a stationary NPC with one spawn in
    -- the community quest database (Forever, commit 925c72f).
    F["A|6503||1440|73.6,60.8"] = { 1440, 71.1, 68.1 }   -- Kuray'bin (12867), Ashenvale Outrunners
    F["T|6503||1440|73.6,60.8"] = { 1440, 71.1, 68.1 }
    F["A|6571||1440|73.6,61.6"] = { 1440, 71.4, 67.6 }   -- Locke Okarr (11820), Warsong Supplies
    F["T|6571||1440|73.6,61.6"] = { 1440, 71.4, 67.6 }
    F["A|6482||1440|39.8,31.8"] = { 1440, 41.5, 34.5 }   -- Ruul Snowhoof (12818), Freedom to Ruul
    F["T|991||1440|20.2,38.8"] = { 1440, 20.3, 42.3 }    -- Teronis' Corpse (3891), Raene's Cleansing
    F["A|1023||1440|20.2,38.8"] = { 1440, 20.3, 42.3 }
    -- The Warsong Reports (6543): the wiki files the three deliveries under the Barrens with no point, and numbers them
    -- Outrider, Runner, Scout; the game's objectives run Scout, Runner, Outrider.
    F["C|6543|1|1413|"] = { 1440, 81.8, 53.5, obj = "Warsong Outrider Update" }   -- patrols the road east
    F["C|6543|2|1413|"] = { 1440, 12.2, 34.2, obj = "Warsong Runner Update" }     -- Zoram'gar Outpost
    F["C|6543|3|1413|"] = { 1440, 71.1, 68.4, obj = "Warsong Scout Update" }      -- south of Splintertree Post
    -- [quest] = what the objectives need comes out of a bag the quest hands over: open `item` to get `gives`
    NS.QuestContainers = { [6543] = { item = 16783, gives = 16746 } }
end
