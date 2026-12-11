-- CompletionRoute :: tools/test_pet_pick.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- The hunter pet guides name one beast (Core/PetPick.lua): the right ability, never in the other faction's zones, not
-- above the level, and the route is never left empty by an old skip.  Run from the repo root:  luajit tools/test_pet_pick.lua
arg = { [0] = "driver", "--no-route", "--level", "19", "--race", "Tauren", "--class", "HUNTER", "--faction", "Horde", "--at", "1413,52,30" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
local PP, G, A, P = NS.PetPick, NS.Guide, NS.Auto, NS.Progress
local fails, n = 0, 0
local function check(ok, what) n = n + 1 if ok then print("ok   " .. what) else fails = fails + 1 print("FAIL " .. what) end end
local function pick(mode, level, faction, map)
    local b, s, need = PP.Pick(mode, level, faction, map or 1413, 0.52, 0.30)
    return b and b.name or "nil", b, s, need
end
local ENEMY = { Horde = { [1426] = 1, [1429] = 1, [1432] = 1, [1436] = 1, [1438] = 1, [1439] = 1, [1453] = 1, [1455] = 1, [1457] = 1 },
    Alliance = { [1411] = 1, [1412] = 1, [1413] = 1, [1420] = 1, [1421] = 1, [1454] = 1, [1456] = 1, [1458] = 1 } }

-- every mode, level and faction: a pick, outside enemy zones, tameable at that level unless it says "come back"
local bad = {}
for _, faction in ipairs({ "Horde", "Alliance" }) do
    for _, mode in ipairs(PP.MODES) do
        for level = 1, 60 do
            local name, b, s, need = pick(mode, level, faction, faction == "Horde" and 1413 or 1429)
            local lv = NS.PetTargets[mode].rankLevel
            if not b then bad[#bad + 1] = faction .. " " .. mode .. " " .. level .. " nothing"
            elseif ENEMY[faction][s[1]] then bad[#bad + 1] = faction .. " " .. mode .. " " .. level .. " enemy zone " .. name
            elseif not need and (b.min > level or (lv and lv[b.teach] > level)) then bad[#bad + 1] = faction .. " " .. mode .. " " .. level .. " too high " .. name
            end
        end
    end
end
check(#bad == 0, "60 levels, 3 modes, 2 factions: a beast, not in enemy zones, not above the level " .. table.concat(bad, ", ", 1, math.min(#bad, 5)))

-- the owner's hunter: Horde Tauren 19 in the Barrens
local name, b, s = pick("pvp", 19, "Horde")
print("     Horde 19 PvP:   " .. name .. " (" .. (b and NS.PetZones[s[1]] or "?") .. ")")
check(b and b.teach == 1 and NS.PetZones[s[1]] == "Stonetalon Mountains", "PvP is a Web teacher in Stonetalon, not a Duskwood trip")
name, b, s = pick("party", 19, "Horde")
print("     Horde 19 Party: " .. name .. " (" .. (b and NS.PetZones[s[1]] or "?") .. ")")
check(b and b.teach == 1 and NS.PetTargets.party.ability == "Furious Howl", "Party is a named wolf that teaches Furious Howl")
name, b, s = pick("solo", 19, "Horde")
print("     Horde 19 Solo:  " .. name .. " (" .. (b and NS.PetZones[s[1]] or "?") .. ")")
check(b and name ~= "Broken Tooth" and b.max >= 17, "Solo below 37 is a cat near the level")
check(pick("solo", 37, "Horde") == "Broken Tooth" and pick("solo", 60, "Alliance") == "Broken Tooth", "Solo from 37 is Broken Tooth")
check(select(2, pick("pvp", 24, "Horde")).teach == 2, "at 24 the PvP pick teaches Web rank 2")
local _, early, _, need = pick("pvp", 10, "Horde")
check(early and need == 12 and early.name == "Moss Stalker", "below 12 it says to come back at 12 for the first Web spider")

-- the PvP guide is one step with a position
PP.Reset()
PP.Prepare("pvp")
local steps = G.Steps("pets:pvp")
check(#steps == 1 and steps[1].coords ~= nil and steps[1].title:find("to learn Web rank 1", 1, true) ~= nil, "one step, with a position: " .. tostring(steps[1] and steps[1].title))

-- settled for the route, made again on a level up
local real = NS.Util.PlayerLevel
NS.Util.PlayerLevel = function() return 24 end
PP.Prepare("pvp")
check(G.registry["pets:pvp"].text:find("Web rank 2", 1, true) ~= nil, "a level up picks the next rank")
NS.Util.PlayerLevel = real
PP.Reset()
PP.Prepare("pvp")

-- the saved state that gave "no steps left": the guide had been skipped on this character
local st = A.Store()
st.ignored["gpets:pvp"] = "Pets"
check(A.Start("Pets", "pvp") ~= false, "the PvP route starts")
check(P.current ~= nil and A.current and A.current.guide.id == "pets:pvp", "an old skip does not leave the route empty")
local first = P.current and P.current.title
check(A.IgnoreCurrent() and P.current ~= nil and P.current.title ~= first, "Skip shows another beast: " .. tostring(P.current and P.current.title))
A.Start("Pets", "pvp")
check(P.current and P.current.title == first, "choosing the route again brings the first one back")
-- ticked off, then chosen again
P.MarkDone(P.current, true)
local said, real = {}, NS.Print
NS.Print = function(self, msg) said[#said + 1] = tostring(msg) return real(self, msg) end
A.Start("Pets", "pvp")
NS.Print = real
check(P.current and P.current.title == first, "a ticked pick comes back when the route is chosen again")
check(not table.concat(said, "\n"):find("nothing left", 1, true), "and chat does not say there is nothing left")
-- opened from the Hunter class folder (not the category route)
PP.Reset()
check(P.Load("pets:party") and P.current ~= nil and P.current.title:find("Furious Howl", 1, true) ~= nil, "the class-folder guide names its wolf too")
P.MarkDone(P.current, true)
P.Load("pets:party")
check(P.current ~= nil, "and is not empty when opened again")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
