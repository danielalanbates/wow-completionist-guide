-- CompletionRoute :: tools/test_zephras_transit.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- WoW Forever Skyborne starting zone (Zephras Isle, uiMap 2521 / instance 2991) transit routing:
--   * Alliance routes out via the Valanaar East Dock (65.9, 83.5) skyboat to Dalaran (Alterac Mountains 12.5, 51.8);
--   * Horde routes out via the Valanaar West Dock (57.9, 80.9) skyboat to Mulgore (34.3, 25.8, unshifted Forever coords);
--   * Router.Recommendation() points directly to the dock on instance 2991 instead of "Different continent";
--   * Classic Era does NOT load the Forever-only Zephras Isle edges.
-- Run from the repo root:  luajit tools/test_zephras_transit.lua
local fails, checks = 0, 0
local function check(ok, what)
    checks = checks + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end

local function loadScenario(faction, map, x, y, extraArgs)
    arg = { [0] = "driver", "--no-route", "--level", "10", "--race", "Skyborne", "--class", "DRUID",
            "--faction", faction, "--at", ("%d,%.1f,%.1f"):format(map, x, y) }
    for _, a in ipairs(extraArgs or {}) do arg[#arg + 1] = a end
    return dofile("tools/replay_char.lua")
end

-- 1. Alliance Skyborne on Zephras Isle (2521) -> Teldrassil (1438)
do
    local R = loadScenario("Alliance", 2521, 50.0, 50.0)
    local NS = R.NS
    NS.Util.HearthReady = function() return false, 1800, "item", 6948 end
    local TG, RT, HBD = NS.TravelGraph, NS.Router, NS.HBD
    TG.Build()
    local target = { action = "T", title = "The Sisterhood of Elune", qid = { 98391 }, zone = 1457, coords = { { x = 0.296, y = 0.448 } } }
    NS.Progress.guide = { id = "test:zephras:a", name = "Test", type = "Quests" }
    NS.Progress.steps = { target }
    NS.Progress.current = target
    local path = RT.CurrentPath(true)
    check(path ~= nil and path.legs and #path.legs >= 2, "Alliance: path found from Zephras Isle (2521) to Darnassus")
    local rec = RT.Recommendation()
    check(rec ~= nil and rec.inst == 2991 and rec.wx ~= nil, "Alliance: arrow recommendation stays on Zephras Isle instance 2991")
    local dockX, dockY = HBD:GetWorldCoordinatesFromZone(0.659, 0.835, 2521)
    local d = rec and rec.wx and math.sqrt((rec.wx - dockX) ^ 2 + (rec.wy - dockY) ^ 2) or 1e9
    check(d < 5, "Alliance: arrow points directly at Valanaar East Dock (delta " .. string.format("%.1f", d) .. " yd)")
    check(rec and rec.text and rec.text:find("Dalaran", 1, true) ~= nil, "Alliance: arrow names the Dalaran skyboat: " .. tostring(rec and rec.text))
    -- Standing right on the East Dock: transit leg itself points at the dock
    PLAYER.x, PLAYER.y = 0.659, 0.835
    PLAYER.wx, PLAYER.wy, PLAYER.inst = HBD:GetWorldCoordinatesFromZone(0.659, 0.835, 2521)
    RT.CurrentPath(true)
    local recDock = RT.Recommendation()
    check(recDock and recDock.inst == 2991 and (recDock.dist or 999) < 1 and recDock.text:find("Dalaran", 1, true) ~= nil,
        "Alliance: on East Dock aims at dock (<1 yd) and names Dalaran skyboat")
    -- Return trip: Dalaran (1416) -> Zephras Isle (2521)
    PLAYER.map, PLAYER.x, PLAYER.y = 1416, 0.125, 0.518
    PLAYER.wx, PLAYER.wy, PLAYER.inst = HBD:GetWorldCoordinatesFromZone(0.125, 0.518, 1416)
    local zGoal = { action = "T", title = "Return", zone = 2521, coords = { { x = 0.666, y = 0.799 } } }
    NS.Progress.steps = { zGoal }; NS.Progress.current = zGoal
    local back = RT.CurrentPath(true)
    local hasBoat = false
    for _, l in ipairs(back and back.legs or {}) do if l.mode == "boat" then hasBoat = true break end end
    check(hasBoat, "Alliance: return skyboat works from Dalaran (1416) back to Zephras Isle")
    -- Alternate Zephras map 2665 shares instance 2991
    PLAYER.map, PLAYER.x, PLAYER.y = 2665, 0.50, 0.50
    PLAYER.wx, PLAYER.wy, PLAYER.inst = HBD:GetWorldCoordinatesFromZone(0.50, 0.50, 2665)
    NS.Progress.steps = { target }; NS.Progress.current = target
    local recAlt = RT.Recommendation()
    check(recAlt and recAlt.inst == 2991 and recAlt.text and recAlt.text:find("Dalaran", 1, true) ~= nil,
        "Alliance: alternate Zephras Isle map 2665 also routes to East Dock")
end

-- 2. Horde Skyborne on Zephras Isle (2521) -> Orgrimmar / Durotar (1411)
do
    local R = loadScenario("Horde", 2521, 50.0, 50.0)
    local NS = R.NS
    NS.Util.HearthReady = function() return false, 1800, "item", 6948 end
    local TG, RT, HBD = NS.TravelGraph, NS.Router, NS.HBD
    TG.Build()
    local target = { action = "T", title = "Call of Earth", qid = { 1518 }, zone = 1411, coords = { { x = 0.42, y = 0.69 } } }
    NS.Progress.guide = { id = "test:zephras:h", name = "Test", type = "Quests" }
    NS.Progress.steps = { target }
    NS.Progress.current = target
    local path = RT.CurrentPath(true)
    check(path ~= nil and path.legs and #path.legs >= 2, "Horde: path found from Zephras Isle (2521) to Durotar")
    local rec = RT.Recommendation()
    check(rec ~= nil and rec.inst == 2991 and rec.wx ~= nil, "Horde: arrow recommendation stays on Zephras Isle instance 2991")
    local dockX, dockY = HBD:GetWorldCoordinatesFromZone(0.579, 0.809, 2521)
    local d = rec and rec.wx and math.sqrt((rec.wx - dockX) ^ 2 + (rec.wy - dockY) ^ 2) or 1e9
    check(d < 5, "Horde: arrow points directly at Valanaar West Dock (delta " .. string.format("%.1f", d) .. " yd)")
    check(rec and rec.text and rec.text:find("Mulgore", 1, true) ~= nil, "Horde: arrow names the Mulgore skyboat: " .. tostring(rec and rec.text))
    -- Verify Mulgore endpoint was NOT shifted by EraToForever conversion
    local mwx, mwy, mi = HBD:GetWorldCoordinatesFromZone(0.343, 0.258, 1412)
    local foundExact = false
    for _, n in ipairs(TG.nodes or {}) do
        if n.mode == "boat" and n.inst == mi and math.abs(n.wx - mwx) < 2 and math.abs(n.wy - mwy) < 2 then
            foundExact = true break
        end
    end
    check(foundExact, "Horde: Mulgore (34.3, 25.8) dock uses raw Forever coords (not EraToForever-shifted)")
    -- Make sure Alliance Dalaran edge is NOT built for Horde
    local sawDal = false
    for _, n in ipairs(TG.nodes or {}) do
        if n.mode == "boat" and n.name == "Dalaran" then sawDal = true break end
    end
    check(not sawDal, "Horde: Alliance Dalaran skyboat is not added to Horde graph")
end

-- 3. Classic Era must NOT load Forever-only Zephras Isle transit edges
do
    local R = loadScenario("Alliance", 1429, 50.0, 50.0)
    local NS = R.NS
    NS.isForever, NS.dataFlavor = false, "era"
    NS.TravelGraph.Build()
    local sawZeph = false
    for _, n in ipairs(NS.TravelGraph.nodes or {}) do
        if n.name and n.name:find("Valanaar", 1, true) then sawZeph = true break end
    end
    check(not sawZeph, "Era: Forever-only Valanaar skyboats are excluded when isForever is false")
end

print(("%d checks, %d failed"):format(checks, fails))
os.exit(fails == 0 and 0 or 1)
