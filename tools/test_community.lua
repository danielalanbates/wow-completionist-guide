-- CompletionRoute :: tools/test_community.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC. All rights reserved.
-- Licensed under PolyForm Noncommercial 1.0.0 + 10% commercial-revenue rider (see LICENSE). https://batesai.org help@batesai.org
-- Recorded places in the guides (Core/Community.lua).  Run: luajit tools/test_community.lua
package.path = "./?.lua;" .. package.path
local ADDON, NS = "CompletionRoute", {}
dofile("tools/stubs.lua")
PLAYER = { map = 1429, x = 0.4, y = 0.6 }
PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(PLAYER.x, PLAYER.y, PLAYER.map)
local function load(path) assert(loadfile("CompletionRoute/" .. path))(ADDON, NS) end
for _, f in ipairs({ "Core/Init.lua", "Core/Util.lua", "Core/Conditions.lua", "Core/Guide.lua", "Routing/CostModel.lua",
    "Core/Contribute.lua", "Core/Community.lua", "Data/Community.lua" }) do load(f) end
CompletionRouteDB, CompletionRouteCharDB = nil, nil
for _, h in ipairs(NS.wowHandlers.ADDON_LOADED) do h("ADDON_LOADED", "CompletionRoute") end
NS.Print, NS.Debug = function() end, function() end
NS.HBD = HBD_STUB
local G, Cm = NS.Guide, NS.Community
local passed, failed = 0, 0
local function t(name, cond, detail)
    if cond then passed = passed + 1 print("ok   " .. name)
    else failed = failed + 1 print("FAIL " .. name .. (detail and (" :: " .. tostring(detail)) or "")) end
end
local TEXT = table.concat({
    "A Page Point|QID|1|M|47.5,62.7|Z|1429; Elwynn Forest|N|From Mull. (location: the wiki's Village page; Mull's own page has no point)|",
    "T Page Point|QID|1|M|47.5,62.7|Z|1429; Elwynn Forest|N|To Mull. (location: the wiki's Village page; Mull's own page has no point)|",
    "A Same Giver|QID|2|M|47.5,62.7|Z|1429; Elwynn Forest|N|From Mull. (location: the wiki's Village page; Mull's own page has no point)|",
    "A Exact|QID|3|M|20.0,20.0|Z|1429; Elwynn Forest|N|From Exact Ann.|",
    "C Spawn|QID|4|QO|1|M|30.0,30.0|Z|1429; Elwynn Forest|N|(location: community quest database spawn of npc 1)|",
    "C Nowhere|QID|5|N|Somewhere.|",
    "A From Item|QID|6|U|99|N|(location: zone)|",
}, "\n")
local function parse(id)
    G.Register({ id = id, name = id, type = "Quests", zone = 1429, text = TEXT })
    local by = {}
    for _, s in ipairs(G.Steps(id)) do by[s.action .. s.qid[1]] = s end
    return by, G.Steps(id)
end
local function at(s, x, y) return s.coords and math.abs(s.coords[1].x - x) < 0.003 and math.abs(s.coords[1].y - y) < 0.003 end

local plain, list = parse("c:none")
t("nothing recorded: the guide's points stand", at(plain.A1, 0.475, 0.627) and not plain.A1.community)
local sum = G.RouteChecksum(list)

-- the player's own accept of quest 1 (cells are 0.2 map-% steps: 50.0,60.0 -> 250,300)
NS.Contribute.Clear()      -- drops the areas cached while nothing was recorded
NS.db.global.contrib = { v = 1, spots = { era = { ["A:1"] = { ["1429,250,300"] = 3 }, ["A:3"] = { ["1429,50,50"] = 3 },
    ["C:4:1"] = { ["1429,50,50"] = 4 }, ["T:1"] = { ["1429,100,100"] = 1 }, ["A:6"] = { ["1429,50,50"] = 3 } } } }
NS.dataFlavor = "era"
local own = parse("c:own")
t("own accept replaces an approximate point", at(own.A1, 0.5, 0.6) and own.A1.community == "own", own.A1.coords[1].x)
t("and fixes the NPC's other quests", at(own.A2, 0.5, 0.6) and own.A2.community == "own")
t("an exact wiki point is never replaced", at(own.A3, 0.2, 0.2) and not own.A3.community)
t("a database spawn objective is left alone", at(own.C4, 0.3, 0.3))
t("a single forward-arrow click does not move a turn-in; the NPC's accept spot does", at(own.T1, 0.5, 0.6), own.T1.coords[1].x)
t("an accept started by an item takes no place", not own.A6.community)
t("the guide's own point is kept", own.A1.guideCoords and math.abs(own.A1.guideCoords[1].x - 0.475) < 1e-9)

-- shared places fill what the player has not seen
NS.Contribute.Clear()
NS.db.global.contrib = nil
NS.CommunityData.era = { ["C:5:0"] = "1429,12.5,80.0,3", ["A:1"] = "1429,150.0,2.0,3", ["A:2"] = "garbage" }
local shared = parse("c:shared")
t("a shared objective place fills a step with no point", at(shared.C5, 0.125, 0.8) and shared.C5.community == "players")
t("out-of-range and junk rows are ignored", not shared.A1.community and not shared.A2.community)
NS.db.profile.communitySpots = false
t("switched off: guide points only", not parse("c:off").C5.community)
NS.db.profile.communitySpots = nil
local _, moved = parse("c:sum")
local m = 0
for _, s in ipairs(moved) do if s.community then m = m + 1 end end
t("the guide's own steps keep their checksum input", m == 1 and G.RouteChecksum(list) == sum)

print(("\n%d passed, %d failed"):format(passed, failed))
os.exit(failed == 0 and 0 or 1)
