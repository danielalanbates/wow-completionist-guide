-- CompletionRoute :: Data/Escorts.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org  help@batesai.org
--
-- Escort quests: the NPC walks (or flies) off with whoever is on the quest, so it can be missing from its spot.
-- Quest ids only, hand-reviewed from the cmangos classic-db and tbc-db quest tables (GPL-3.0): quests with the
-- party-accept flag whose NPC leaves its place. Defend-in-place events are not listed. Read by G.IsEscort
-- (Core/Guide.lua) on Classic Era, WoW Forever and TBC; quests outside this list are found by their guide notes.
local _, NS = ...

NS.EscortQuests = {
    -- Classic
    [155] = true, -- The Defias Brotherhood
    [219] = true, -- Missing In Action
    [309] = true, -- Protecting the Shipment
    [435] = true, -- Escorting Erland
    [648] = true, -- Rescue OOX-17/TN!
    [660] = true, -- Hints of a New Plague?
    [665] = true, -- Sunken Treasure
    [731] = true, -- The Absent Minded Prospector
    [836] = true, -- Rescue OOX-09/HL!
    [863] = true, -- The Escape
    [898] = true, -- Free From the Hold
    [938] = true, -- Mist
    [945] = true, -- Therylune's Escape
    [976] = true, -- Supplies to Auberdine
    [994] = true, -- Escape Through Force
    [995] = true, -- Escape Through Stealth
    [1144] = true, -- Willix the Importer
    [1222] = true, -- Stinky's Escape
    [1270] = true, -- Stinky's Escape
    [1273] = true, -- Questioning Reethe
    [1393] = true, -- Galen's Escape
    [1440] = true, -- Return to Vahlarriel
    [1560] = true, -- Tooga's Quest
    [2742] = true, -- Rin'ji is Trapped!
    [2767] = true, -- Rescue OOX-22/FE!
    [2845] = true, -- Wandering Shay
    [2904] = true, -- A Fine Mess
    [3367] = true, -- Suntara Stones
    [3525] = true, -- Extinguishing the Idol
    [4121] = true, -- Precarious Predicament
    [4245] = true, -- Chasing A-Me 01
    [4261] = true, -- Ancient Spirit
    [4322] = true, -- Jail Break!
    [4491] = true, -- A Little Help From My Friends
    [4770] = true, -- Homeward Bound
    [4901] = true, -- Guardians of the Altar
    [4904] = true, -- Free at Last
    [5203] = true, -- Rescue From Jaedenar
    [5321] = true, -- The Sleeper Has Awakened
    [5821] = true, -- Bodyguard for Hire
    [5943] = true, -- Gizelton Caravan
    [5944] = true, -- In Dreams
    [6132] = true, -- Get Me Out of Here!
    [6403] = true, -- The Great Masquerade
    [6482] = true, -- Freedom to Ruul
    [6523] = true, -- Protect Kaya
    [6544] = true, -- Torek's Assault
    [6641] = true, -- Vorsha the Lasher
    -- The Burning Crusade
    [9212] = true, -- Escape from the Catacombs
    [9375] = true, -- The Road to Falcon Watch
    [9446] = true, -- Tomb of the Lightbringer
    [9528] = true, -- A Cry For Help
    [9729] = true, -- Fhwoor Smash!
    [9752] = true, -- Escape from Umbrafen
    [9759] = true, -- Ending Their World
    [9868] = true, -- The Totem of Kar'dash
    [9879] = true, -- The Totem of Kar'dash
    [10051] = true, -- Escape from Firewing Point!
    [10052] = true, -- Escape from Firewing Point!
    [10191] = true, -- Mark V is Alive!
    [10211] = true, -- City of Light
    [10218] = true, -- Someone Else's Hard Work Pays Off
    [10277] = true, -- The Caverns of Time
    [10310] = true, -- Sabotage the Warp-Gate!
    [10337] = true, -- When the Cows Come Home
    [10425] = true, -- Escape from the Staging Grounds
    [10451] = true, -- Escape from Coilskar Cistern
    [10887] = true, -- Escaping the Tomb
    [10898] = true, -- Skywing
    [10922] = true, -- Digging Through Bones
    [11064] = true, -- Dragonmaw Race: The Ballad of Oldie McOld
    [11067] = true, -- Dragonmaw Race: Trope the Filth-Belcher
    [11068] = true, -- Dragonmaw Race: Corlok the Vet
    [11069] = true, -- Dragonmaw Race: Wing Commander Ichman
    [11070] = true, -- Dragonmaw Race: Wing Commander Mulverick
    [11071] = true, -- Dragonmaw Race: Captain Skyshatter
    [11085] = true, -- Escape from Skettis
}
