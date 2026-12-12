-- CompletionRoute :: Routing/Router.lua
-- Facade between guide steps and the travel graph.  Provides:
--   Router.OrderSteps(steps)   -> reordered steps (optimizer)
--   Router.CurrentPath()       -> path from player to the current step (legs)
--   Router.Recommendation()    -> what the arrow should do right now (walk / hearth / teleport / item / taxi / transit)
local ADDON, NS = ...
local U, HBD, TG = NS.Util, NS.HBD, NS.TravelGraph
local CM = assert(NS.CostModel, "Routing/CostModel.lua must load before Routing/Router.lua")
local R = {}
NS.Router = R

-- Many imported guide lines carry no |M| coordinates at all. Rather than showing nothing, ask the
-- GAME where the quest objective is - that is exactly what the built-in quest tracker points at.
-- Not cached on the step: the answer moves as objectives complete.
function R.QuestWorld(step)
    if not step or not step.qid or not C_QuestLog then return nil end
    local map = U.PlayerPos()
    local isTurnIn = (step.action == "T" or step.action == "t")
    for _, q in ipairs(step.qid) do
        if U.IsOnQuest(q) then
            local uiMapID, qx, qy
            if isTurnIn and NS.Progress and NS.Progress.QuestSpot then
                local m, x, y = NS.Progress.QuestSpot(q, step.zone, true)
                if m and x and y then uiMapID, qx, qy = m, x, y end
            end
            if not uiMapID and C_QuestLog.GetNextWaypoint then
                local ok, a, b, c = pcall(C_QuestLog.GetNextWaypoint, q)
                if ok and a and b and c then uiMapID, qx, qy = a, b, c end
            end
            if not uiMapID and map and C_QuestLog.GetNextWaypointForMap then
                local ok, a, b = pcall(C_QuestLog.GetNextWaypointForMap, q, map)
                if ok and a and b then uiMapID, qx, qy = map, a, b end
            end
            if uiMapID and qx and qy and (qx ~= 0 or qy ~= 0) then
                local wx, wy, inst = HBD:GetWorldCoordinatesFromZone(qx, qy, uiMapID)
                if wx then return wx, wy, inst, uiMapID, qx, qy end
            end
        end
    end
    return nil
end

-- world position of a step (first coordinate). returns wx, wy, inst
-- step._locSource records how we got it, so the UI can be honest about a fuzzy answer.
-- If `step` sits inside an instance map and the player is not in that instance, return the learned
-- (or journal-supplied) entrance in the outdoor world.  nil = no substitution.
function R.EntranceFor(step)
    local I = NS.Instances
    if not (I and step and step.zone and I.IsInstanceMap(step.zone)) then return nil end
    -- Inside any instance, the real in-instance coordinates are the useful ones (HBD instance ids are
    -- not a reliable "am I in this dungeon" test - several outdoor maps share instance 0 with them).
    if IsInInstance and IsInInstance() then return nil end
    local ex, ey, ei, rec = I.Entrance(step.zone)
    if not ex then return nil end
    step._entrance = rec
    step._locSource = "entrance"
    return ex, ey, ei
end

-- the step's own |M| point (the first one), or the dungeon door for one inside an instance: wx, wy, inst, source
function R.OwnWorld(step)
    if not (step and step.coords and step.zone) then return nil end
    if step._wx and step._winst then return step._wx, step._wy, step._winst, "guide" end
    local c = step.coords[1]
    local wx, wy, inst = HBD:GetWorldCoordinatesFromZone(c.x, c.y, step.zone)
    if not wx then return nil end
    -- Target inside a dungeon/raid we are not standing in? Route to the DOOR (Core/Instances.lua)
    -- instead of reporting "no route": the player's job is to get there, the boss is inside.
    local ex, ey, ei = R.EntranceFor(step)
    if ex then return ex, ey, ei, "entrance" end
    step._wx, step._wy, step._winst = wx, wy, inst
    return wx, wy, inst, "guide"
end

function R.StepWorld(step)
    if not step then return nil end
    if step.coords and step.zone then
        local wx, wy, inst, src = R.OwnWorld(step)
        if wx then step._locSource = src return wx, wy, inst end
    end
    -- no coordinates in the guide: fall back to the live quest objective
    local qx, qy, qi = R.QuestWorld(step)
    if qx then step._locSource = "quest" return qx, qy, qi end
    -- then where players were standing when they did this step (Core/Contribute.lua), when anything was learned
    if NS.Contribute then
        local lx, ly, li = NS.Contribute.StepWorld(step)
        if lx then step._locSource = "learned" return lx, ly, li end
    end
    -- then the cost model's point (Routing/CostModel.lua): the NPC's point from elsewhere in the guide, the step it rides
    -- with (it is done where the player already is), or the centre of a zone the route is not in yet
    local wx, wy, inst, src = CM.World(step, R.OwnWorld)
    step._locSource = wx and src or nil
    return wx, wy, inst
end

-- Nearest coordinate of a multi-coord step to the player (or entrance when outside an instance)
function R.NearestCoord(step)
    if not step or not step.coords or not step.zone then return nil end
    local ex, ey, ei = R.EntranceFor(step)
    if ex then return { wx = ex, wy = ey, inst = ei } end
    local map, x, y, inst, pwx, pwy = U.PlayerPos()
    local best, bd
    for _, c in ipairs(step.coords) do
        local wx, wy, wi = HBD:GetWorldCoordinatesFromZone(c.x, c.y, step.zone)
        if wx then
            local d = (wi == inst and pwx) and math.sqrt((wx - pwx) ^ 2 + (wy - pwy) ^ 2) or 1e9
            if not bd or d < bd then bd, best = d, { wx = wx, wy = wy, inst = wi, x = c.x, y = c.y } end
        end
    end
    return best, bd
end

-- yards: below this, never bother with the full graph (Routing/CostModel.lua)
local WALK_ONLY_BELOW = CM.WALK_ONLY_BELOW
-- the walking factor of a short walk: the graph's own (Routing/CostModel.lua: flying flattens the terrain)
local function shortFactor() return TG.WalkFactor() end

-- pairwise: seconds between two steps (no hearth — hearth is a one-shot resource)
-- tick (optional) is handed to TravelGraph.FindPath: the quest-skip re-planner yields from it (Routing/Replan.lua)
function R.TravelSeconds(a, b, tick)
    local ax, ay, ai = R.StepWorld(a)
    local bx, by, bi = R.StepWorld(b)
    if not ax or not bx then return nil end
    local speed = U.TravelSpeed()
    if ai == bi then
        local d = math.sqrt((ax - bx) ^ 2 + (ay - by) ^ 2)
        if d < WALK_ONLY_BELOW then return d * shortFactor() / speed end
    end
    local p = TG.FindPath(ax, ay, ai, bx, by, bi, { hearth = false, speed = speed, tick = tick })
    return p and p.cost or nil
end
local EXIT_INSTANCE_SECONDS = 30
R.EXIT_INSTANCE_SECONDS = EXIT_INSTANCE_SECONDS   -- Routing/Replan.lua prices the leg from the player the same way
-- walkOnly: no hearthstone and no teleports (choosing what is closest must not count on spending them: a home in the
-- last town made everything there look seconds away, 2026-12-03)
function R.TravelSecondsFromPlayer(b, tick, walkOnly)
    local map, x, y, inst, wx, wy = U.PlayerPos()
    local bx, by, bi = R.StepWorld(b)
    if not wx or not bx then return nil end
    local speed = U.TravelSpeed()
    -- Standing inside a dungeon and the next step is outside it: the graph has no edges out of an
    -- instance, so start from its door (learned or journal entrance) plus the walk out.
    local I = NS.Instances
    if inst ~= bi and I and I.IsInstanceMap(map) then
        local ex, ey, ei = I.Entrance(map)
        if ex then
            local p = TG.FindPath(ex, ey, ei, bx, by, bi, { speed = speed, tick = tick })
            return p and (p.cost + EXIT_INSTANCE_SECONDS) or nil
        end
    end
    if inst == bi then
        local d = math.sqrt((wx - bx) ^ 2 + (wy - by) ^ 2)
        if d < WALK_ONLY_BELOW then return d * shortFactor() / speed end
    end
    local opts = { speed = speed, tick = tick }
    if walkOnly then opts.hearth = false end        -- (hearth = false also leaves teleports out: TravelGraph)
    local p = TG.FindPath(wx, wy, inst, bx, by, bi, opts)
    return p and p.cost or nil
end

-- The player's position as a point for TravelRow (inside an instance: with its door, for goals outside it)
function R.PlayerPoint()
    local map, x, y, inst, wx, wy = U.PlayerPos()
    if not wx then return nil end
    local pt = { wx = wx, wy = wy, inst = inst }
    local I = NS.Instances
    if I and map and I.IsInstanceMap(map) then
        local ex, ey, ei = I.Entrance(map)
        if ex then pt.exit = { wx = ex, wy = ey, inst = ei } end
    end
    return pt
end

-- Seconds from point `a` to every point in `goals` ({ wx, wy, inst }) by TravelSeconds' rule - a walk below 700 yards,
-- else the graph without the hearth - from ONE graph search (TravelGraph.FindPaths) instead of one per goal.  a.exit
-- (R.PlayerPoint inside an instance): goals on another continent start from the door, plus the walk out, as
-- TravelSecondsFromPlayer does.  opts: speed, walkFactor, graph, tick (TravelGraph.FindPaths); a short walk uses
-- walkFactor too (Routing/CostModel.lua).  The quest-skip re-planner (Routing/Replan.lua) and the offline bake
-- (tools/cost_matrix.lua) fix all of them for a whole job.
function R.TravelRow(a, goals, opts, out)
    opts = opts or {}
    out = out or {}
    local speed = opts.speed or U.TravelSpeed()
    local tfShort = opts.walkFactor or shortFactor()
    local far, farAt, out2, out2At = {}, {}, {}, {}
    for i = 1, #goals do
        local g = goals[i]
        out[i] = nil
        if g and a then
            if a.exit and g.inst ~= a.inst then
                out2[#out2 + 1] = g out2At[#out2At + 1] = i
            else
                local short = false
                if g.inst == a.inst then
                    local dx, dy = a.wx - g.wx, a.wy - g.wy
                    local d = math.sqrt(dx * dx + dy * dy)
                    if d < WALK_ONLY_BELOW then out[i] = d * tfShort / speed short = true end
                end
                if not short then far[#far + 1] = g farAt[#farAt + 1] = i end
            end
        end
    end
    if #far > 0 then
        local res = TG.FindPaths(a.wx, a.wy, a.inst, far, opts)
        for j = 1, #far do out[farAt[j]] = res[j] end
    end
    if #out2 > 0 then
        local e = a.exit
        local res = TG.FindPaths(e.wx, e.wy, e.inst, out2, opts)
        for j = 1, #out2 do out[out2At[j]] = res[j] and (res[j] + EXIT_INSTANCE_SECONDS) or nil end
    end
    return out
end

-- The quest log's size now and its capacity, for the repair's log check (nil when the client will not say).
local QUEST_LOG_CAP = { era = 20, tbc = 25, mop = 25, retail = 35 }
local function questLog()
    local entries, quests
    if C_QuestLog and C_QuestLog.GetNumQuestLogEntries then
        entries, quests = C_QuestLog.GetNumQuestLogEntries()
    elseif GetNumQuestLogEntries then
        entries, quests = GetNumQuestLogEntries()
    end
    local cap
    if C_QuestLog and C_QuestLog.GetMaxNumQuestsCanAccept then
        local ok, v = pcall(C_QuestLog.GetMaxNumQuestsCanAccept)
        if ok then cap = v end
    end
    return quests or entries or 0, cap or QUEST_LOG_CAP[NS.isForever and "era" or NS.flavor]
end
R.QuestLog = questLog

-- Reorder the upcoming window (Routing/StepOrder.lua): the baked order unless a repair wins by a real margin.
function R.OrderSteps(steps)
    if not steps or #steps < 3 or not NS.StepOrder then return steps end
    local r = NS.db.profile.routing
    local window = math.min(#steps, r.window or 10)
    local head = {}
    for i = 1, window do head[i] = steps[i] end
    local logStart, logCap = questLog()
    local ok, ordered = pcall(NS.StepOrder.Plan, head, R, { after = steps[window + 1], budget = r.liveBudgetMs or NS.StepOrder.FRAME_MS,
                                                             logStart = logStart, logCap = logCap })
    if not ok then NS:Debug("StepOrder error: " .. tostring(ordered)) return steps end
    -- out of budget this frame: the baseline stands for now and the kept costs make the retry cheaper
    if NS.StepOrder.needsMore then NS:Throttle("route-repair", 0.2, function() if NS.Progress and NS.Progress.guide then NS.Progress.Refresh() end end) end
    local out = {}
    for i = 1, #ordered do out[i] = ordered[i] end
    for i = window + 1, #steps do out[#out + 1] = steps[i] end
    return out
end

-- ---------------------------------------------------------------------------
-- Current path to the active step (cached, refreshed when player moves)
-- ---------------------------------------------------------------------------
local cache = { step = nil, path = nil, at = 0, wx = nil, wy = nil }
local arrivedHunt = { step = nil, wx = nil, wy = nil, inst = nil }
function R.CurrentPath(force)
    local step = NS.Progress.current
    if not step then cache.path = nil return nil end
    local map, x, y, inst, wx, wy = U.PlayerPos()
    if not wx then return cache.path end
    local target = R.NearestCoord(step)
    if not target then
        local tx, ty, ti = R.StepWorld(step)
        if not tx then cache.path = nil return nil end
        target = { wx = tx, wy = ty, inst = ti }
    end
    local now = GetTime()
    local moved = (not cache.wx) or math.abs(cache.wx - wx) + math.abs(cache.wy - wy) > 40
    -- a search that found nothing is kept too (cache.path == nil): the arrow asks 20 times a second, and "no route" must
    -- not be searched again that often
    if not force and cache.step == step and (now - cache.at < 3 or not moved) and (now - cache.at < 20) then
        return cache.path, target
    end
    local opts = {}
    -- quests still to do out here: no "use your Hearthstone" (Core/AutoRoute.lua HoldHearth)
    if NS.Auto and NS.Auto.HoldHearth and NS.Auto.HoldHearth() then opts.hearth = false end
    local ok, path = pcall(TG.FindPath, wx, wy, inst, target.wx, target.wy, target.inst, opts)
    if not ok then NS:Debug("FindPath error: " .. tostring(path)) path = nil end
    cache.step, cache.path, cache.at, cache.wx, cache.wy = step, path, now, wx, wy
    return path, target
end
function R.Invalidate() cache.step = nil cache.path = nil cache.wx = nil arrivedHunt.step = nil end
NS:On("STEP_CHANGED", R.Invalidate)

-- ---------------------------------------------------------------------------
-- Death: nothing in the guide is doable as a corpse.  The Hearthstone, quest items and vendors are
-- all unusable while dead, so the pointer stops advertising them and points at the body instead.
-- ---------------------------------------------------------------------------
function R.IsDead() return UnitIsDeadOrGhost and UnitIsDeadOrGhost("player") or false end

-- Where is the corpse, in world coordinates?  C_DeathInfo answers per-map and only for the map the
-- corpse is actually on, so ask the current map first and then its parent (the continent).
function R.CorpseWorld()
    if not (C_DeathInfo and C_DeathInfo.GetCorpseMapPosition) then return nil end
    local map = U.PlayerPos()
    if not map then return nil end
    local tries = { map }
    local info = C_Map.GetMapInfo(map)
    if info and info.parentMapID and info.parentMapID > 0 then tries[#tries + 1] = info.parentMapID end
    for _, m in ipairs(tries) do
        local ok, pos = pcall(C_DeathInfo.GetCorpseMapPosition, m)
        if ok and pos then
            local cx, cy
            if pos.GetXY then cx, cy = pos:GetXY() else cx, cy = pos.x, pos.y end
            if cx and cy and (cx ~= 0 or cy ~= 0) then
                local wx, wy, inst = HBD:GetWorldCoordinatesFromZone(cx, cy, m)
                if wx then return wx, wy, inst, m, cx, cy end
            end
        end
    end
    return nil
end

function R.CorpseRecommendation()
    local rec = { mode = "corpse", dead = true }
    if UnitIsGhost and not UnitIsGhost("player") then
        rec.mode = "release"
        rec.text = "You are dead - release your spirit"
        rec.why = "the Hearthstone, quest items and turn-ins cannot be used while dead"
        return rec
    end
    rec.text = "Run to your corpse"
    local cwx, cwy, cinst = R.CorpseWorld()
    if not cwx then
        rec.why = "the client will not say where your corpse is - follow the minimap corpse marker"
        return rec
    end
    rec.wx, rec.wy, rec.inst = cwx, cwy, cinst
    local _, _, _, inst, wx, wy = U.PlayerPos()
    if wx and inst == cinst then
        rec.dist = math.sqrt((wx - cwx) ^ 2 + (wy - cwy) ^ 2)
        -- ghosts move faster than the living; do not promise a walking ETA off the live speed
        rec.eta = rec.dist / ((NS.db.profile.routing.runSpeed or CM.RUN_SPEED) * 1.5)
    end
    local delay = GetCorpseRecoveryDelay and GetCorpseRecoveryDelay() or 0
    if delay and delay > 0 then rec.why = ("resurrection sickness timer: %ds"):format(delay) end
    return rec
end

-- What should the arrow show?
-- returns rec = { mode, wx, wy, inst, text, item, spell, eta, dist, step }
-- Clear far-distance arrow text: tell Accept / Turn in / counted objectives apart instead of "Go to <quest>" for all of them.
local function escortMark(step, text)          -- the arrow says "(Escort)" too, once
    local tag = NS.Guide and NS.Guide.EscortTag and NS.Guide.EscortTag(step) or ""
    if tag == "" or not text or text:find(tag, 1, true) then return text end
    return text .. tag
end
local function farWords(step, fly)
    local t = step.title or ""
    local a = step.action
    local G = NS.Guide
    if G and G.IsExploreStep and G.IsExploreStep(step) then
        return (fly and "Fly to explore " or "Go explore ") .. t
    end
    if a == "A" or a == "a" or a == "!" then return (fly and "Fly to accept " or "Go accept ") .. t end
    if a == "T" or a == "t" then return (fly and "Fly to turn in " or "Go turn in ") .. t end
    local verb = fly and "Fly to " or "Go to "
    local now = step.qid and NS.Progress and NS.Progress.nowText
    if (a == "C" or a == "K" or a == "l") and type(now) == "string" and now:find(": %d+/%d+") then
        if t ~= "" and now:lower():sub(1, #t) == t:lower() then return verb .. now end
        return verb .. t .. " (" .. now .. ")"
    end
    return verb .. t
end

local function farText(step, fly) return escortMark(step, farWords(step, fly)) end

R.NEAR_YARDS = 100
R.KILL_ARRIVE_YARDS = 60
R.KILL_NEAR_YARDS = 240
R.MAX_AREA_YARDS = 400
local OBJ_ACTION = { C = true, K = true, l = true }

local function areaYards(step, target, isKill)
    local yards = isKill and R.KILL_NEAR_YARDS or R.NEAR_YARDS
    if not (step and target and OBJ_ACTION[step.action] and not step.item and step._locSource ~= "zone") then
        return yards
    end
    local spread = 0
    local function scanCoords(s)
        if not (s and s.coords and s.zone) then return end
        for _, c in ipairs(s.coords) do
            local px, py, pi = HBD:GetWorldCoordinatesFromZone(c.x, c.y, s.zone)
            if px and pi == target.inst then
                local d = math.sqrt((px - target.wx) ^ 2 + (py - target.wy) ^ 2)
                if d > spread then spread = d end
            end
        end
    end
    scanCoords(step)
    local q = step.qid and step.qid[1]
    if q and NS.Progress and NS.Progress.steps then
        for _, s in ipairs(NS.Progress.steps) do
            if s ~= step and OBJ_ACTION[s.action] and not (s.done or s.skipped) and s.qid and s.qid[1] == q then
                scanCoords(s)
            end
        end
    end
    if spread > 0 then yards = math.max(yards, math.min(R.MAX_AREA_YARDS, spread + 120)) end
    local C = NS.Contribute
    local areas = C and C.Areas and step.key and C.Areas(step.key)
    local a = areas and areas[1]
    if a and a.m == step.zone and a.r and a.r > 0 and HBD.GetZoneDistance then
        local ryd = HBD:GetZoneDistance(a.m, 0.5, 0.5, a.m, 0.5 + a.r / 100, 0.5)
        if ryd then yards = math.max(yards, math.min(R.MAX_AREA_YARDS, ryd)) end
    end
    return yards
end
R.NearYards = areaYards

function R.Recommendation()
    -- dead first: this overrides the guide entirely, and works even with no guide loaded
    if R.IsDead() then return R.CorpseRecommendation() end
    local step = NS.Progress.current
    if not step then return nil end
    local rec = { step = step, mode = "none", text = step.title }
    local map, x, y, inst, wx, wy = U.PlayerPos()
    local path, target = R.CurrentPath()
    -- distance to target
    local dist
    if target and wx and target.inst == inst then dist = math.sqrt((wx - target.wx) ^ 2 + (wy - target.wy) ^ 2) end
    rec.dist = dist
    -- 1) item use: step wants an item and we're there (or step has no location)
    if step.item and U.HasItem(step.item) and (not target or (dist and dist < 40)) then
        rec.mode = "item"; rec.item = step.item; rec.text = "Use " .. U.ItemName(step.item)
        if target then rec.wx, rec.wy, rec.inst = target.wx, target.wy, target.inst end
        return rec
    end
    -- 2) hearth step itself
    if step.action == "H" then
        local ready, cd, kind, id, isToy = U.HearthReady()
        rec.mode = "hearth"; rec.item = id or NS.HEARTH_ITEM; rec.toy = isToy or nil
        local what = (not id or id == NS.HEARTH_ITEM) and "your Hearthstone" or U.ItemName(id)
        rec.text = ready and ("Use " .. what) or ((id and id ~= NS.HEARTH_ITEM) and (what .. " ready in ") or "Hearthstone ready in ") .. U.FmtTime(cd)
        return rec
    end
    -- No borrowing a later step's point: an arrow aimed at a different step reads as "go here" and sends the player to a
    -- spot that has nothing to do with this one (Daniel, 2026-11-30: a Mulgore swoop step pointed at two unrelated spots).
    -- A zone-centre stand-in is only honest while the player is still outside that zone ("get to Mulgore"); once inside,
    -- the centre is a random spot, so the arrow says "no exact location" instead of pointing at it.
    if target and step._locSource == "zone" and step.zone and map then
        local inZone = (map == step.zone)
        if not inZone and C_Map and C_Map.GetMapInfo then
            local m, guard = map, 0
            while m and m > 0 and guard < 8 do
                if m == step.zone then inZone = true break end
                local info = C_Map.GetMapInfo(m)
                m = info and info.parentMapID; guard = guard + 1
            end
        end
        if inZone then
            rec.mode = "none"
            rec.why = "no exact location for this step in " .. tostring(U.MapName and U.MapName(step.zone) or step.zone) .. " - check the quest log / map"
            return rec
        end
    end
    if not target then rec.mode = "none" rec.why = "no coordinates, no quest objective and no zone on this step" return rec end
    rec.locSource = step._locSource
    rec.wx, rec.wy, rec.inst = target.wx, target.wy, target.inst
    -- Specific NPC kills and ground-pickup items keep the directional arrow pointing at their spawn.
    -- Multi-mob hunt objectives send the player to the best location first (<= KILL_ARRIVE_YARDS), then switch
    -- to crossed bones with hunt-area hysteresis while fighting around the camp.
    local isKill = (NS.Progress.IsKillStep and NS.Progress.IsKillStep(step)) and true or false
    local specificKill = isKill and (NS.Progress.IsSpecificKill and NS.Progress.IsSpecificKill(step)) and true or false
    local useCrossbones = isKill and not specificKill
    local nearYards = useCrossbones and areaYards(step, target, true) or R.NEAR_YARDS
    local huntArrived = false
    if useCrossbones and dist and wx and rec.locSource ~= "zone" then
        if dist <= R.KILL_ARRIVE_YARDS then
            arrivedHunt.step, arrivedHunt.wx, arrivedHunt.wy, arrivedHunt.inst = step, target.wx, target.wy, target.inst
            huntArrived = true
        elseif arrivedHunt.step == step and arrivedHunt.inst == inst and arrivedHunt.wx and dist <= nearYards then
            local hd = math.sqrt((wx - arrivedHunt.wx) ^ 2 + (wy - arrivedHunt.wy) ^ 2)
            if hd <= nearYards then huntArrived = true else arrivedHunt.step = nil end
        elseif arrivedHunt.step == step then
            arrivedHunt.step = nil
        end
    else
        arrivedHunt.step = nil
    end
    local showNear = dist and rec.locSource ~= "zone" and (useCrossbones and huntArrived or (not useCrossbones and dist <= nearYards))
    if showNear then
        rec.mode = "walk"
        rec.near = true
        rec.kill = useCrossbones or nil
        rec.area = (useCrossbones and nearYards > R.NEAR_YARDS) or nil
        local G = NS.Guide
        local explorePrefix = (G and G.IsExploreStep and G.IsExploreStep(step)) and "Explore " or nil
        rec.text = escortMark(step, NS.Progress.nowText or (explorePrefix and (explorePrefix .. (step.title or "")) or step.title))
        return rec
    end
    if rec.locSource == "zone" then rec.text = "Travel to " .. tostring(U.MapName and U.MapName(step.zone) or "the zone") .. " (no exact spot)" end
    if not path or not path.legs[1] then
        rec.mode = "walk"
        if rec.locSource ~= "zone" then rec.text = farText(step, false) end
        return rec
    end
    rec.eta = path.cost
    local leg = path.legs[1]
    if leg.mode == "hearth" or leg.mode == "teleport" then
        -- the secure button casts the spell, uses the item, or uses the toy (Data/Teleports.lua) for this leg
        rec.mode = leg.mode
        rec.item = leg.data and leg.data.kind == "item" and leg.data.id or nil
        rec.spell = leg.data and leg.data.kind == "spell" and leg.data.id or nil
        rec.toy = leg.data and leg.data.toy or nil
        rec.text = leg.title .. " (saves time)"
        rec.wx, rec.wy, rec.inst = leg.to.wx, leg.to.wy, leg.to.inst
    elseif leg.mode == "walk" then
        rec.mode = "walk"
        rec.wx, rec.wy, rec.inst = leg.to.wx, leg.to.wy, leg.to.inst
        local nxt = path.legs[2]
        if nxt then
            if nxt.mode == "taxi" then rec.text = (U.CanFly() and "Fly to flight master: " or "Flight master: ") .. (leg.to.name or "") .. " -> fly to " .. (nxt.to.name or "")
                                              .. (leg.pickup and " (pick up the flight path)" or (nxt.discover and " (new path)" or ""))
            else rec.text = nxt.title or ((U.CanFly() and "Fly to " or "Go to ") .. (leg.to.name or "transport")) end
        elseif rec.locSource ~= "zone" then
            rec.text = farText(step, U.CanFly())
        end
        rec.dist = (wx and leg.to.inst == inst) and math.sqrt((leg.to.wx - wx) ^ 2 + (leg.to.wy - wy) ^ 2) or leg.dist
    elseif leg.mode == "taxi" then
        rec.mode = "taxi"; rec.text = "Fly to " .. (leg.to.name or "?") .. (leg.discover and " (new flight path)" or "")
        rec.wx, rec.wy, rec.inst = leg.from.wx, leg.from.wy, leg.from.inst
    else
        rec.mode = "transit"; rec.text = leg.title or leg.mode
        rec.wx, rec.wy, rec.inst = leg.from.wx, leg.from.wy, leg.from.inst
    end
    return rec
end
