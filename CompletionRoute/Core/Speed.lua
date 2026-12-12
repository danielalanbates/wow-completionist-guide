-- CompletionRoute :: Core/Speed.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Speed leveling (owner, 2026-12-11: "route the player from 1 to last level in the most efficient route possible ...
-- based on quests done and level and position").  It is an estimate, not a proof: experience from Data/QuestXP_*.lua,
-- walking and flying times from straight lines, and a fixed time for each kill and pickup.
-- The route is taken one group of quests at a time: the group that pays the most experience per second from where the
-- character stands, at their level.  The Quests route walks it (Core/AutoRoute.lua A.Offer and A.LookAhead).
-- SP.Project runs the same choice over and over to the level cap: the whole plan, worked a few milliseconds a frame.
local _, NS = ...
local U = NS.Util
local SP = {}
NS.Speed = SP

SP.ACCEPT_S, SP.TURNIN_S, SP.KILL_S, SP.GATHER_S, SP.ESCORT_S = 8, 8, 25, 20, 180
SP.CROSS_S = 420                 -- seconds to the other continent
SP.DETOUR = 1.2                  -- roads and hills over the straight line
SP.FLY_OVER, SP.FLY_SPEED = 2500, 28
SP.SEEDS, SP.MAX_BATCH, SP.MIN_BATCH, SP.TRY = 8, 12, 4, 30
SP.NEAR, SP.CELL = 1200, 600
SP.KEEP = 0.97                   -- a quest joins a group while it keeps at least this share of the group's pace
SP.GRIND_SHARE = 0.8             -- quests paying less than this share of plain killing: kill instead.  By these
                                 -- numbers 1.0 is a little faster still, but then most of the way is killing
SP.LEVEL_ABOVE = 2
SP.SLICE_MS = 8
SP.scaleXP, SP.scaleNeed = 1, 1

local clock = debugprofilestop or function() return os.clock() * 1000 end

function SP.Supported() return NS.QuestXP ~= nil and NS.XPToLevel ~= nil end

-- ---------------------------------------------------------------------------
-- Experience
-- ---------------------------------------------------------------------------
local parsed, medians = {}, nil
function SP.Info(q)
    local v = parsed[q]
    if v == nil then
        v = false
        local row = NS.QuestXP and NS.QuestXP[q]
        if row then
            local xp, kills, mob, gathers, flags = row:match("^(%d+):(%d+):(%d+):(%d+):(%d+)$")
            flags = tonumber(flags) or 0
            v = { xp = tonumber(xp), kills = tonumber(kills), mob = tonumber(mob), gathers = tonumber(gathers),
                group = flags % 2 == 1, escort = math.floor(flags / 2) % 2 == 1, again = math.floor(flags / 4) % 2 == 1 }
        end
        parsed[q] = v
    end
    return v or nil
end

-- a quest the database does not have (new to this game): the middle value of the quests of its level
local function typicalXP(level)
    if not medians then
        medians = {}
        local by = {}
        for q, row in pairs(NS.QuestXP) do
            local d, xp = NS.QuestLevel and NS.QuestLevel[q], tonumber(row:match("^(%d+)"))
            if d and xp and xp > 0 then
                local l = d % 1000
                by[l] = by[l] or {}
                by[l][#by[l] + 1] = xp
            end
        end
        for l, t in pairs(by) do table.sort(t) medians[l] = t[math.ceil(#t / 2)] end
    end
    for d = 0, 5 do
        if medians[level - d] then return medians[level - d] end
        if medians[level + d] then return medians[level + d] end
    end
    return 80 + 60 * level
end

-- experience needed to leave this level
function SP.Need(level)
    local t = NS.XPToLevel
    return (t[level] or t[#t]) * SP.scaleNeed
end

function SP.Cap()
    local max = _G.GetMaxPlayerLevel
    local top = max and max()
    if type(top) == "number" and top > 1 then return math.min(top, #NS.XPToLevel + 1) end
    return #NS.XPToLevel
end

-- level (with fraction) after gaining xp
function SP.Advance(level, xp)
    local cap = SP.Cap()
    while xp > 0 and level < cap do
        local l = math.floor(level)
        local left = (l + 1 - level) * SP.Need(l)
        if xp >= left then xp, level = xp - left, l + 1
        else level, xp = level + xp / SP.Need(l), 0 end
    end
    return level
end

-- share of a quest's experience still paid at this level
function SP.Factor(level, questLevel)
    local d = math.floor(level) - questLevel
    if d <= 5 then return 1 elseif d == 6 then return 0.8 elseif d == 7 then return 0.6 elseif d == 8 then return 0.4
    elseif d == 9 then return 0.2 end
    return 0.1
end

local ZD = { { 8, 5 }, { 10, 6 }, { 12, 7 }, { 16, 8 }, { 20, 9 }, { 30, 11 }, { 40, 12 }, { 45, 13 }, { 50, 14 }, { 55, 15 }, { 60, 16 } }
function SP.MobXP(level, mob, inst)
    level = math.floor(level)
    local base = (inst == 530) and (235 + 5 * level) or (45 + 5 * level)     -- 530: Outland
    if mob >= level then return base * (1 + 0.05 * math.min(mob - level, 4)) end
    if mob <= NS.Auto.GreyMobLevel(level) then return 0 end
    local zd = 17
    for _, e in ipairs(ZD) do if level < e[1] then zd = e[2] break end end
    return math.max(0, base * (1 - (level - mob) / zd))
end

-- experience per second from plain killing of monsters your level
function SP.GrindRate(level) return SP.MobXP(level, math.floor(level), 0) / SP.KILL_S end

local function speedAt(level)
    local p = NS.db and NS.db.profile.routing or {}
    return NS.CostModel.GroundSpeed(math.floor(level), NS.isClassic, p.runSpeed)
end

-- seconds from a to b
local function leg(a, b, speed)
    if a.inst ~= b.inst then return SP.CROSS_S end
    local dx, dy = a.x - b.x, a.y - b.y
    local d = math.sqrt(dx * dx + dy * dy) * SP.DETOUR
    local t = d / speed
    if d > SP.FLY_OVER then t = math.min(t, 60 + d / SP.FLY_SPEED) end
    return t
end

-- ---------------------------------------------------------------------------
-- Time slicing: long work runs in a coroutine, a few milliseconds a frame
-- ---------------------------------------------------------------------------
local job, sliceStart = nil, 0
local function breathe()
    if job and coroutine.running() == job.co and clock() - sliceStart > SP.SLICE_MS then coroutine.yield() end
end

-- ---------------------------------------------------------------------------
-- The quests there are
-- ---------------------------------------------------------------------------
local ACCEPT, TURNIN = { A = true, a = true }, { T = true, t = true }
local model

local function point(s)
    if not (s and (s.coords or s.zone)) then return nil end
    local ok, x, y, i = pcall(NS.Router.StepWorld, s)
    if ok and x then return { x = x, y = y, inst = i, zone = s.zone, guess = s._locSource == "zone" } end
end

-- race, class and faction, without the level and the quest chain (those are asked per level)
local function forMe(step)
    local c = {}
    for k, v in pairs(step) do c[k] = v end
    c.pre, c.minlevel, c.active, c.available = nil, nil, nil, nil
    local ok, yes = pcall(NS.Cond.StepApplies, c)
    return ok and yes
end

local function entryFor(u, onLog)
    local q = u.q
    local accept, turnin, objs = nil, nil, {}
    for _, s in ipairs(u.steps) do
        if ACCEPT[s.action] then accept = accept or s
        elseif TURNIN[s.action] then turnin = turnin or s
        elseif #objs < 4 then
            local p = point(s)
            if p then
                local twin = false
                for _, o in ipairs(objs) do if o.inst == p.inst and (o.x - p.x) ^ 2 + (o.y - p.y) ^ 2 < 900 then twin = true end end
                if not twin then objs[#objs + 1] = p end
            end
        end
    end
    local turn = point(turnin)
    if not turn then return nil end
    -- the highest zone level among its places: not walked into early (A.DANGER_ABOVE)
    local zl, zlMap = 0, nil
    for _, s in ipairs(u.steps) do
        local v = s.zone and NS.ZoneLevel and NS.ZoneLevel[s.zone]
        if v and v > zl then zl, zlMap = v, s.zone end
    end
    local d = SP.Info(q)
    local data = NS.QuestLevel and NS.QuestLevel[q]
    local req, lvl = u.lvl, u.lvl
    if data then req, lvl = math.floor(data / 1000), data % 1000 end
    if not lvl or lvl <= 0 then
        if not onLog then return nil end
        lvl = math.floor(U.PlayerLevel())
    end
    local e = { q = q, onLog = onLog, objs = objs, turn = turn, req = req or 1, lvl = lvl, zl = zl, zlMap = zlMap,
        xp = d and d.xp or typicalXP(lvl), kills = d and d.kills or (#objs > 0 and 8 or 0),
        mob = (d and d.mob > 0) and d.mob or lvl, gathers = d and d.gathers or 0, escort = d and d.escort or false }
    if onLog then
        local _, complete = U.QuestLogState(q)
        e.complete = complete and true or false
        return e
    end
    if turn.guess or not accept then return nil end
    e.give = point(accept)
    if not e.give or e.give.guess then return nil end
    -- an objective with no place at all: the time it takes cannot be judged
    if e.kills + e.gathers > 0 and #objs == 0 then return nil end
    if (d and d.again) or (NS.QuestEvent and NS.QuestEvent[q]) or (NS.QuestReq and NS.QuestReq[q]) then return nil end
    if not NS.Auto.GroupContentOn() and ((d and d.group) or NS.Auto.IsGroupQuest(q)) then return nil end
    if not forMe(accept) then return nil end
    if accept.pre then
        e.pre, e.all = NS.Cond.HardPre(accept), accept.pre.andor == "and"
    end
    return e
end

local function who()
    return tostring(NS.player and NS.player.faction) .. tostring(NS.player and NS.player.class) .. tostring(NS.player and NS.player.race)
        .. tostring(NS.Auto.GroupContentOn())
end

local function buildModel()
    local pool = NS.Auto.AddLogQuests(NS.Auto.Pool("Quests"))
    local onLog, logKey = {}, {}
    for _, q in ipairs(U.LogQuests()) do
        onLog[q] = true
        local _, complete = U.QuestLogState(q)
        logKey[#logKey + 1] = q .. (complete and "+" or "")
    end
    local key = who() .. table.concat(logKey, ",")
    if model and model.key == key and model.pool == pool then return model end
    local m = { key = key, pool = pool, list = {}, byQ = {}, cells = {}, after = {}, logCount = #logKey }
    for n, u in ipairs(pool) do
        if u.q and not m.byQ[u.q] then
            local e = entryFor(u, onLog[u.q] or false)
            if e then
                m.byQ[u.q] = e
                m.list[#m.list + 1] = e
                local at = e.give or e.turn
                local k = at.inst .. ":" .. math.floor(at.x / SP.CELL) .. ":" .. math.floor(at.y / SP.CELL)
                m.cells[k] = m.cells[k] or {}
                m.cells[k][#m.cells[k] + 1] = e
                for _, p in ipairs(e.pre or {}) do
                    m.after[p] = m.after[p] or {}
                    m.after[p][#m.after[p] + 1] = e
                end
            end
        end
        if n % 40 == 0 then breathe() end
    end
    model = m
    return m
end

function SP.Model() return buildModel() end

-- ---------------------------------------------------------------------------
-- One group of quests
-- ---------------------------------------------------------------------------
local function done(q, sim) return sim[q] or U.IsQuestComplete(q) end

local function chainOpen(e, sim, set)
    local pre = e.pre
    if not pre or #pre == 0 then return true end
    for _, p in ipairs(pre) do
        local have = done(p, sim) or (set and set[p])
        if e.all and not have then return false end
        if not e.all and have then return true end
    end
    return e.all
end

local function shut(q, sim, set)
    local list = NS.QuestGone and NS.QuestGone[q]
    if not list then return false end
    for other in list:gmatch("%d+") do
        other = tonumber(other)
        if done(other, sim) or (set and set[other]) then return true end
    end
    return false
end

local function open(e, st, set)
    -- (a finished quest is not a choice: the route hands it in whatever the group is)
    if st.sim[e.q] or st.skip[e.q] or e.complete then return false end
    if NS.Skip and NS.Skip.IsRemoved(e.q) then return false end
    if e.onLog then return true end
    if U.IsQuestComplete(e.q) then return false end
    local l = math.floor(st.L)
    if e.zl > l + NS.Auto.DANGER_ABOVE and e.zlMap ~= st.map then return false end
    if e.req > l or e.lvl > l + SP.LEVEL_ABOVE or SP.Factor(st.L, e.lvl) < 0.2 then return false end
    return chainOpen(e, st.sim, set) and not shut(e.q, st.sim, set)
end

local function value(e, level)
    local xp = e.xp * SP.Factor(level, e.lvl) * SP.scaleXP
    if e.kills > 0 and not e.complete then xp = xp + e.kills * SP.MobXP(level, e.mob, e.turn.inst) end
    return xp
end

local function work(e, level)
    local s = SP.TURNIN_S + (e.onLog and 0 or SP.ACCEPT_S)
    if e.complete then return s end
    local hard = 1 + 0.15 * math.max(0, e.mob - math.floor(level))
    s = s + e.kills * SP.KILL_S * hard + e.gathers * SP.GATHER_S
    if e.escort then s = s + SP.ESCORT_S end
    return s
end

-- the path with this quest's stops at their cheapest places (accept, then objectives, then hand-in), and the seconds added
local function insert(path, start, e, speed)
    local out = {}
    for i = 1, #path do out[i] = path[i] end
    local added, firstAllowed = 0, 1
    -- a follow-up starts after the hand-in that opens it
    if e.pre and not e.onLog then
        for i = 1, #out do
            local o = out[i]
            if o.rank == 3 then for _, p in ipairs(e.pre) do if o.q == p then firstAllowed = i + 1 end end end
        end
    end
    local function place(p, rank)
        local lo, hi = firstAllowed, #out + 1
        for i = 1, #out do
            local o = out[i]
            if o.q == e.q then
                if o.rank < rank then lo = math.max(lo, i + 1) elseif o.rank > rank and i < hi then hi = i end
            end
        end
        local best, bc
        for i = lo, hi do
            local a, b = out[i - 1] or start, out[i]
            local c = leg(a, p, speed) + (b and (leg(p, b, speed) - leg(a, b, speed)) or 0)
            if not bc or c < bc then best, bc = i, c end
        end
        table.insert(out, best, { x = p.x, y = p.y, inst = p.inst, zone = p.zone, q = e.q, rank = rank })
        added = added + bc
    end
    if not e.onLog then place(e.give, 1) end
    if not e.complete then for _, p in ipairs(e.objs) do place(p, 2) end end
    place(e.turn, 3)
    return out, added
end

local function build(m, st, seed)
    local B = { set = {}, list = {}, path = {}, time = 0, value = 0 }
    local near, seen, newOnes = {}, {}, 0
    local function consider(e, d)
        if not seen[e] then seen[e] = { e = e, d = d } near[#near + 1] = seen[e] elseif d < seen[e].d then seen[e].d = d end
    end
    local function around(p)
        local cx, cy = math.floor(p.x / SP.CELL), math.floor(p.y / SP.CELL)
        local r = math.ceil(SP.NEAR / SP.CELL)
        for i = cx - r, cx + r do
            for j = cy - r, cy + r do
                for _, e in ipairs(m.cells[p.inst .. ":" .. i .. ":" .. j] or {}) do
                    local at = e.give or e.turn
                    local d = (at.x - p.x) ^ 2 + (at.y - p.y) ^ 2
                    if d <= SP.NEAR ^ 2 then consider(e, d) end
                end
            end
        end
    end
    local function take(e, path, secs)
        B.set[e.q], B.list[#B.list + 1] = true, e
        B.path = path
        B.time, B.value = B.time + secs + work(e, st.L), B.value + value(e, st.L)
        if not e.onLog then newOnes = newOnes + 1 end
        around(e.turn)
        if e.give then around(e.give) end
        for _, o in ipairs(e.objs) do around(o) end
        for _, f in ipairs(m.after[e.q] or {}) do consider(f, 0) end
    end
    take(seed, insert({}, st.pos, seed, st.speed))
    while #B.list < SP.MAX_BATCH do
        table.sort(near, function(a, b) if a.d ~= b.d then return a.d < b.d end return a.e.q < b.e.q end)
        local rate = B.value / B.time
        local best, bestPath, bestSecs, bestRate
        local tried = 0
        for _, c in ipairs(near) do
            local e = c.e
            if not B.set[e.q] and (e.onLog or newOnes < st.room) and open(e, st, B.set) then
                local path, secs = insert(B.path, st.pos, e, st.speed)
                local r = (B.value + value(e, st.L)) / (B.time + secs + work(e, st.L))
                if not bestRate or r > bestRate then best, bestPath, bestSecs, bestRate = e, path, secs, r end
                tried = tried + 1
                if tried >= SP.TRY then break end
            end
        end
        -- stop when the next quest slows the group down and would not be worth doing on its own either
        if not best then break end
        local own = value(best, st.L) / (bestSecs + work(best, st.L))
        if own < SP.GrindRate(st.L) * SP.GRIND_SHARE
            and (bestRate < rate * 0.6 or (bestRate < rate * SP.KEEP and #B.list >= SP.MIN_BATCH)) then break end
        take(best, bestPath, bestSecs)
    end
    B.rate = B.value / B.time
    return B
end

-- The best group from state st = { L, pos, sim, skip, speed, room }; nil when no quest is open
function SP.Best(st)
    local m = buildModel()
    local singles = {}
    for n, e in ipairs(m.list) do
        if open(e, st) and (e.onLog or st.room > 0) then
            local _, secs = insert({}, st.pos, e, st.speed)
            singles[#singles + 1] = { e = e, rate = value(e, st.L) / (secs + work(e, st.L)) }
        end
        if n % 200 == 0 then breathe() end
    end
    table.sort(singles, function(a, b) if a.rate ~= b.rate then return a.rate > b.rate end return a.e.q < b.e.q end)
    -- the best starts in different places
    local seeds = {}
    for _, s in ipairs(singles) do
        local at = s.e.give or s.e.turn
        local apart = true
        for _, o in ipairs(seeds) do
            local p = o.give or o.turn
            if p.inst == at.inst and (p.x - at.x) ^ 2 + (p.y - at.y) ^ 2 < 600 ^ 2 then apart = false break end
        end
        if apart then seeds[#seeds + 1] = s.e end
        if #seeds >= SP.SEEDS then break end
    end
    local best
    for _, e in ipairs(seeds) do
        local B = build(m, st, e)
        if not best or B.rate > best.rate then best = B end
        breathe()
    end
    if not best then return nil end
    local count, top = {}, nil
    for _, e in ipairs(best.list) do
        local z = (e.give or e.turn).zone
        if z then
            count[z] = (count[z] or 0) + 1
            if not top or count[z] > count[top] then top = z end
        end
    end
    best.zone = top
    return best
end

local function questRoom()
    local QA = NS.QuestAuto
    if QA and QA.QuestLog then
        local n, cap = QA.QuestLog()
        if n and cap then return math.max(0, cap - n) end
    end
    return 15
end

-- where the character is now
function SP.Now()
    local map, _, _, inst, x, y = U.PlayerPos()
    if not x then return nil end
    local L = U.PlayerLevel()
    -- what this client asks for this level, against the database's table (a game version may change the curve)
    local lvl = math.floor(L)
    local mx = UnitXPMax and UnitXPMax("player")
    local base = NS.XPToLevel[lvl]
    if mx and base and mx > base * 0.25 and mx < base * 4 then SP.scaleNeed = mx / base end
    local skip = {}
    for q in pairs(NS.Auto.Store().ignoredQuests) do skip[q] = true end
    for q in pairs(SP.unreachable) do skip[q] = true end
    return { L = L, map = map, pos = { x = x, y = y, inst = inst }, sim = {}, skip = skip, speed = speedAt(L), room = questRoom() }
end

local grindRate = SP.GrindRate


-- From state st to level `cap`: { { from, to, secs, zone, quests } | { grind = true, from, to, secs } }
function SP.Walk(st, cap, progress)
    local legs, total = {}, 0
    local room = math.max(st.room, 15)
    -- what is finished already is handed in first
    local ready = { from = st.L, secs = 0, quests = {} }
    for _, e in ipairs(buildModel().list) do
        if e.complete and not st.sim[e.q] then
            st.sim[e.q] = true
            ready.quests[#ready.quests + 1] = e.q
            ready.secs = ready.secs + leg(st.pos, e.turn, speedAt(st.L)) + SP.TURNIN_S
            st.L = SP.Advance(st.L, value(e, st.L))
            st.pos, ready.zone = e.turn, e.turn.zone or ready.zone
        end
    end
    if #ready.quests > 0 then ready.to = st.L legs[1], total = ready, ready.secs end
    for _ = 1, 600 do
        if st.L >= cap - 0.001 then break end
        st.speed, st.room = speedAt(st.L), room
        local B = SP.Best(st)
        local from = st.L
        if not B or B.rate < grindRate(st.L) * SP.GRIND_SHARE then
            local to = math.min(cap, math.floor(st.L) + 1)
            local secs = (to - st.L) * SP.Need(math.floor(st.L)) / grindRate(st.L)
            legs[#legs + 1] = { grind = true, from = from, to = to, secs = secs }
            st.L, total = to, total + secs
        else
            local to = SP.Advance(st.L, B.value)
            local quests = {}
            for _, e in ipairs(B.list) do quests[#quests + 1] = e.q st.sim[e.q] = true end
            legs[#legs + 1] = { from = from, to = to, secs = B.time, zone = B.zone, quests = quests }
            st.L, total = to, total + B.time
            local last = B.path[#B.path]
            st.pos = { x = last.x, y = last.y, inst = last.inst }
        end
        if progress then progress(st.L) end
        breathe()
    end
    return legs, total
end

-- ---------------------------------------------------------------------------
-- The route being played
-- ---------------------------------------------------------------------------
function SP.Store()
    local a = NS.Auto.Store()
    a.speedRoute = a.speedRoute or {}
    return a.speedRoute
end

function SP.Active()
    local g = NS.Progress and NS.Progress.guide
    return SP.Supported() and g ~= nil and g.auto == "Quests" and SP.Store().on == true
end

local setFor, set
-- the quests of the group being walked, or nil (not speed leveling, or nothing chosen yet)
function SP.Batch()
    if not SP.Active() then return nil end
    local list = SP.Store().batch
    if not list then return nil end
    if setFor ~= list then
        setFor, set = list, {}
        for _, q in ipairs(list) do set[q] = true end
    end
    return set
end

function SP.Excludes(q)
    local b = SP.Batch()
    return b ~= nil and not b[q]
end

-- is there anything of the group still to do?
local function left(list)
    local level = math.floor(U.PlayerLevel())
    for _, q in ipairs(list) do
        if not U.IsQuestComplete(q) and not NS.Auto.IsQuestIgnored(q) then
            local d = NS.QuestLevel and NS.QuestLevel[q]
            if U.IsOnQuest(q) or not d or math.floor(d / 1000) <= level then return true end
        end
    end
    return false
end

local function minutes(secs) return math.max(1, math.floor(secs / 60 + 0.5)) end

local function use(B)
    local s = SP.Store()
    s.level = math.floor(U.PlayerLevel())
    -- killing pays better than what there is: say so above the steps (the group is still worth doing on the way)
    local slow = not B or B.rate < SP.GrindRate(s.level) * SP.GRIND_SHARE
    s.grind = (slow and s.level < SP.Cap()) and (s.level + 1) or nil
    if not B then
        s.batch = nil
        s.none = true
        NS:Print("Speed leveling: no quest is open at your level. Killing monsters your level is the fastest way to the next one.")
    else
        local list = {}
        for _, e in ipairs(B.list) do list[#list + 1] = e.q end
        s.batch, s.none = list, nil
        NS:Print(("Speed leveling: %d quest%s%s next, about %d min."):format(#list, #list == 1 and "" or "s",
            B.zone and (" around " .. U.MapName(B.zone)) or "", minutes(B.time)))
        if s.grind then NS:Print(("No quest group is fast here: kill monsters your level, on the way and until level %d."):format(s.grind)) end
    end
    NS.Auto.Reconsider()
    if NS.Progress.Refresh then NS.Progress.Refresh() end
end

local queue = {}
-- start a piece of work; `front` puts it ahead of what is waiting
local function run(name, fn, after, front)
    for _, j in ipairs(queue) do if j.name == name then return end end
    if job and job.name == name then return end
    local j = { name = name, fn = fn, after = after }
    if front then table.insert(queue, 1, j) else queue[#queue + 1] = j end
end

local function stepJob()
    if not job then
        local j = table.remove(queue, 1)
        if not j then return false end
        j.co = coroutine.create(j.fn)
        job = j
    end
    sliceStart = clock()
    local ok, a, b = coroutine.resume(job.co)
    if not ok then
        NS:Error("speed leveling: " .. tostring(a))
        job = nil
    elseif coroutine.status(job.co) == "dead" then
        local after = job.after
        job = nil
        if after then after(a, b) end
    end
    return true
end
-- run everything waiting, now (tools)
function SP.Pump() for _ = 1, 100000 do if not stepJob() then break end end end
function SP.Busy() return job ~= nil or #queue > 0 end

if CreateFrame then
    local driver = CreateFrame("Frame")
    driver:SetScript("OnUpdate", function()
        if (job or queue[1]) and not (InCombatLockdown and InCombatLockdown()) then
            local ok, err = pcall(stepJob)
            if not ok then NS:Error("speed leveling: " .. tostring(err)) end
        end
    end)
    SP.driver = driver
end

-- choose the next group
function SP.Plan()
    run("group", function()
        local st = SP.Now()
        if st then return SP.Best(st) or false end
    end, function(B)
        if SP.Store().on and B ~= nil then use(B or nil) end
    end, true)
end

-- called while the route is followed (A.LookAhead): choose again when the group is finished or two levels have passed
function SP.Tick()
    if not SP.Active() then return end
    local s = SP.Store()
    local level = math.floor(U.PlayerLevel())
    if s.grind and level >= s.grind then s.grind = nil SP.Plan() return end
    if s.batch then
        if level < (s.level or 0) + 2 and left(s.batch) then return end
    elseif s.none and level == s.level then return end
    SP.Plan()
end

-- quests of a group that turned out to have no step open to this character now (session only)
SP.unreachable = {}
-- the route found nothing to show (A.Advance): true while another group is on its way
function SP.Stuck()
    if not SP.Active() then return false end
    if SP.Busy() then return true end
    local s = SP.Store()
    if not s.batch then return false end
    for _, q in ipairs(s.batch) do
        if not U.IsOnQuest(q) and not U.IsQuestComplete(q) then SP.unreachable[q] = true end
    end
    s.batch = nil
    SP.Plan()
    return true
end

-- the window heading while speed leveling
function SP.Title()
    local s = SP.Store()
    if s.grind then return ("Speed: kill to level %d"):format(s.grind) end
    return "Speed leveling"
end

function SP.Start()
    if not SP.Supported() then
        NS:Print("Speed leveling needs quest experience numbers, which this game version does not have.")
        return false
    end
    local s = SP.Store()
    s.on, s.batch, s.none, s.grind = true, nil, nil, nil
    SP.unreachable = {}
    NS.Auto.Start("quests", { speed = true })
    s.on = true
    NS:Print("Speed leveling: choosing your first quests...")
    SP.Plan()
    return true
end

function SP.Stop()
    local s = SP.Store()
    s.on, s.batch, s.none, s.grind = false, nil, nil, nil
end

-- the whole way to the level cap.  done(plan) is called with { legs, secs, from, cap }
function SP.Project(finished)
    if not SP.Supported() then return false end
    SP.projected = math.floor(U.PlayerLevel())
    run("plan", function()
        local st = SP.Now()
        if not st then return end
        local from, cap = st.L, SP.Cap()
        local legs, secs = SP.Walk(st, cap, function(level) SP.projected = math.floor(level) end)
        return { legs = legs, secs = secs, from = from, cap = cap }
    end, function(plan)
        if plan then SP.Store().plan = SP.Summary(plan) end
        if finished then finished(plan) end
    end)
    return true
end

-- the plan as lines of text: legs in the same zone are one line
function SP.Summary(plan)
    local lines, last = {}, nil
    for _, l in ipairs(plan.legs) do
        local name = l.grind and "Kill monsters your level (no better quests)" or (l.zone and U.MapName(l.zone) or "Quests")
        if last and last.name == name then
            last.to, last.secs, last.quests = l.to, last.secs + l.secs, last.quests + (l.quests and #l.quests or 0)
        else
            last = { name = name, from = l.from, to = l.to, secs = l.secs, quests = l.quests and #l.quests or 0 }
            lines[#lines + 1] = last
        end
    end
    local out = { ("From level %d to %d: about %.0f hours of play (an estimate)."):format(math.floor(plan.from), plan.cap, plan.secs / 3600) }
    for _, e in ipairs(lines) do
        out[#out + 1] = ("%d-%d  %s%s  (%s)"):format(math.floor(e.from), math.floor(e.to), e.name,
            e.quests > 0 and (", %d quests"):format(e.quests) or "",
            e.secs >= 5400 and ("%.1f h"):format(e.secs / 3600) or (minutes(e.secs) .. " min"))
    end
    return out
end
