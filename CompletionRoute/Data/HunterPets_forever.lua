-- CompletionRoute :: Data/HunterPets_forever.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Hunter pet guides for WoW Forever (owner, 2026-12-10): one top pick per mode (PvP, Solo, Party), filed under the Hunter
-- class folder.  Core/PetPick.lua writes each guide's one step (the beast to tame) for the character's level, faction and
-- position; the text here shows only when it finds none.  Family picks: PlayHub (Spider, PvP), ExitLag and Rankedboost
-- (Cat, solo), Rankedboost and Leprestore (Wolf, party).
local _, NS = ...

local PICKS = { { mode = "PvP", family = "Spider" }, { mode = "Solo", family = "Cat" }, { mode = "Party", family = "Wolf" } }

for order, p in ipairs(PICKS) do
    NS.Guide.Register({ id = "pets:" .. p.mode:lower(), name = p.mode .. " pet: " .. p.family, type = "Pets",
        classFolder = "Hunter", minlevel = 1, maxlevel = 60, forever = true,
        petKind = p.mode:lower(), petFamily = p.family, petPick = true, petOrder = order,
        text = ("N No %s found that you can reach|N|Tame any %s near your level.|"):format(p.family:lower(), p.family:lower()) })
end
