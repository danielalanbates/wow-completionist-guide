-- CompletionRoute :: tools/test_pet_spider.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- The PvP pet guide points at the Spider closest to the hunter's level without going over (Core/PetPick.lua).  The level is
-- stubbed.  Run from the repo root:  luajit tools/test_pet_spider.lua
arg = { [0] = "driver", "--no-route", "--level", "20", "--race", "Orc", "--class", "HUNTER", "--faction", "Horde", "--at", "1438,50,50" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
local PP, G = NS.PetPick, NS.Guide
local fails, n = 0, 0
local function check(ok, what) n = n + 1 if ok then print("ok   " .. what) else fails = fails + 1 print("FAIL " .. what) end end
local function name(c) return c and c.name or "nil" end

check(#NS.PetSpiders == 15, "fifteen spiders in the data (" .. #NS.PetSpiders .. ")")
check(name(PP.Spider(10)) == "Vicious Night Web Spider", "at level 10 the spider is the one topping out at 10: " .. name(PP.Spider(10)))
check(name(PP.Spider(9)) == "Mine Spider", "at level 9 it is not the level-10 spider: " .. name(PP.Spider(9)))
check(name(PP.Spider(4)) == "Night Web Spider", "at level 4, a tie goes by name: " .. name(PP.Spider(4)))
check(name(PP.Spider(60)) == "Greater Lava Spider", "at level 60 it is the highest spider there is: " .. name(PP.Spider(60)))
check(PP.Spider(1) == nil, "at level 1 there is no spider to point at")
for _, c in ipairs(NS.PetSpiders) do if c.maxLevel > 60 then check(false, "a spider above 60") end end

-- the spot: nearest on the hunter's own map, else by travel; always a spider of the top level for the hunter's level
local near, nearD
for _, sp in ipairs(NS.PetSpiders) do if sp.maxLevel == 10 then for _, s in ipairs(sp.spots) do
    if s.map == 1420 then
        local d = (s.x - 50) ^ 2 + (s.y - 50) ^ 2
        if not nearD or d < nearD then near, nearD = s, d end
    end
end end end
local pc, ps = PP.Pick(10, 1420, 0.5, 0.5)
check(pc and pc.name == "Vicious Night Web Spider" and ps.map == 1420 and ps.x == near.x and ps.y == near.y, "on its own map the spot nearest the hunter is named")
local oc, os_ = PP.Pick(10, 1429, 0.5, 0.5)
check(oc and oc.name == "Vicious Night Web Spider" and os_ ~= nil, "off its maps a spot of the top level is still named")
check(PP.Pick(1, 1420, 0.5, 0.5) == nil, "below every spider no spot is named")

-- the PvP guide's text, from the level
local realUtil = NS.Util.PlayerLevel
local base = G.registry["pets:pvp"].text
NS.Util.PlayerLevel = function() return 10 end
PP.Prepare()
local txt = G.registry["pets:pvp"].text
check(txt:find("Tame Vicious Night Web Spider (level 9-10)", 1, true) ~= nil, "the PvP guide names the spider for level 10")
check(txt:find("|M|", 1, true) ~= nil and txt:find("Z|1420; Tirisfal Glades", 1, true) ~= nil, "the spider's step has its position and zone")
check(txt:find(base, 1, true) ~= nil, "the family pick's text stays under it")
NS.Util.PlayerLevel = function() return 9 end
PP.Prepare(true)
check(G.registry["pets:pvp"].text:find("Tame Mine Spider", 1, true) ~= nil and not G.registry["pets:pvp"].text:find("Vicious", 1, true), "the guide changes when the level changes")
NS.Util.PlayerLevel = function() return 1 end
PP.Prepare(true)
check(G.registry["pets:pvp"].text == base, "below every spider the guide is the family pick, as the data gives it")
-- the choice is settled for a route: a plain Prepare keeps it until the route starts again
NS.Util.PlayerLevel = function() return 10 end
PP.Prepare(true)
local kept = G.registry["pets:pvp"].text
NS.Util.PlayerLevel = function() return 9 end
PP.Prepare()
check(G.registry["pets:pvp"].text == kept, "a re-pick keeps the spider the route started with")
PP.Reset("pets:pvp")
PP.Prepare()
check(G.registry["pets:pvp"].text:find("Tame Mine Spider", 1, true) ~= nil, "a new route picks again at the current level")

-- the Solo guide points at Broken Tooth, the rare cat of the Badlands
NS.Util.PlayerPos = function() return 1418, 0.5, 0.5, 0, 0, 0 end
local sc, ss = PP.PrepareSolo()
check(sc and sc.name == "Broken Tooth" and sc.minLevel == 37 and ss.map == 1418, "the solo pick is Broken Tooth, in the Badlands")
local stxt = G.registry["pets:solo"].text
check(stxt:find("Tame Broken Tooth (level 37)", 1, true) ~= nil and stxt:find("Z|1418; Badlands", 1, true) ~= nil, "the solo guide names Broken Tooth with its position and zone")
check(not stxt:find(";", 1, true) or not stxt:match("|N|[^\n]*;"), "the solo step's note has no stray separator")
NS.Util.PlayerPos = nil
NS.Util.PlayerLevel = realUtil

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
