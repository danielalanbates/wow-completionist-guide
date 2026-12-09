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
