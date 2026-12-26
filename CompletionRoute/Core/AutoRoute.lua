-- CompletionRoute :: Core/AutoRoute.lua
-- Category routing (owner spec 2026-11-27): the player picks a CATEGORY (Quests, Dungeons, Items, Professions,
-- Achievements, Legacy Points on WoW Forever) and the add-on routes to the closest thing this character has not done,
-- choosing again after every completion.  The registered guides are only data for the categories.
--
--   Quests        one quest at a time: its accept, objectives and turn-in, then the next closest quest.  Every quest of
--                 every quest/storyline/mission/leveling route counts (each quest id once); nothing is dropped for XP.
--   Dungeons      the closest level-fitting dungeon not done: every quest for it (lead-up chains included) one at a
--                 time, then the entrance and what is done inside, then the turn-ins.
--   Professions   the closest profession route that fits the character's skill (or an apprentice route).
--   Achievements  the closest undone achievement / criterion step (quest-based criteria one quest at a time).
--   Legacy Points the closest undone WoW Forever Legacy challenge.
--   Gold          (owner 2026-12-09, back on the list for everyone) the closest gold route that fits your level and is
--                 not done: one unit per guide.
--   Items         (owner 2026-11-28, replaces Gold) the closest item this character does not own yet, one item id per
--                 unit, from every route step that names an item (loot, buy, treasure, quest objective items, mount and
--                 pet routes).  Owned = in bags/bank, or the step that gets it is done.  Coverage is the items our
--                 community data gives a source for, not literally every item id in the game (docs/ITEMS.md).
--
-- Batch mode (owner 2026-11-28, A.BatchOn, the "Batch" box on the routes list, /cr batch): Quests / Achievements /
-- Legacy Points load the closest unit plus every other open unit in the player's zone or that unit's zone (up to
-- A.BATCH_MAX) as one route; accepts first, then objectives, then turn-ins, and the step optimizer orders them.
-- Dungeons always gather every quest first, batch or not.
--
-- Mechanism: one synthetic route per category ("auto:<cat>", in G.registry but not in G.list, so the advanced list never
-- shows it) whose steps are the steps of ONE unit.  When the unit has nothing left, Progress.Refresh calls A.Advance,
-- which picks the next unit and swaps the steps in.  Closest = Router.TravelSecondsFromPlayer without hearthstone or teleports (TravelGraph: walking,
-- flight paths, portals) to the unit's next step, after a straight-line shortlist.  Gating: faction / class / race /
-- profession / level and prerequisites through Cond.StepApplies (a quest is never offered before its prerequisite);
-- a quest already in the log and the follow-up of the quest just finished are preferred when close.
-- Per character: NS.db.char.auto (category, finished units, current dungeon).
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
local ADDON, NS = ...
local U, G, Cond = NS.Util, NS.Guide, NS.Cond
local A = {}
NS.Auto = A

A.ORDER = { "Quests", "Dungeons", "Items", "Professions", "Gold", "Events", "Pets", "Achievements", "Legacy Points" }
A.BATCH_MAX = 15
-- a batch is what lies together (owner, 2026-12-02: it pulled quests thousands of yards off): a quest joins when it
-- starts this close to the picked one (or to the player) and none of its points reaches farther than this from it
A.BATCH_START_YARDS, A.BATCH_REACH_YARDS = 300, 1200
A.LEVEL_ABOVE = 2        -- wait until quests turn yellow (quest <= playerLevel + 2; orange +3/+4 and red +5 wait)
-- guide types that feed each category (Core/Guide.lua G.NormalizeType names)
A.SOURCES = {
    Quests = { Quests = true, Storylines = true, Missions = true, Leveling = true, Dailies = true, Reputation = true },
    Achievements = { Achievements = true },
    ["Legacy Points"] = { ["Legacy Points"] = true },
    Gold = { Gold = true },
}
A.SHORTLIST = 6          -- units priced with the travel graph per pick
A.OTHER_INST = 2         -- of those, at most this many from other continents / instances
A.INLOG_BONUS = 60       -- seconds: a quest already accepted
A.FOLLOWUP_BONUS = 45    -- seconds: the follow-up of the quest just turned in
A.OFFSPINE_PENALTY = 900 -- seconds: a quest the leveling spine leaves out (events, raid drops) waits behind spine quests

local CAT_ALIAS = { quest = "Quests", quests = "Quests", q = "Quests", dungeon = "Dungeons", dungeons = "Dungeons", d = "Dungeons",
    items = "Items", item = "Items", i = "Items", prof = "Professions", profs = "Professions", profession = "Professions", professions = "Professions",
    ach = "Achievements", achievement = "Achievements", achievements = "Achievements", legacy = "Legacy Points",
    ["legacy points"] = "Legacy Points", lp = "Legacy Points", gold = "Gold", gp = "Gold", pets = "Pets", pet = "Pets" }
function A.Canon(s) return s and CAT_ALIAS[U.trim(tostring(s)):lower()] or nil end
local function autoId(cat) return "auto:" .. cat:lower():gsub("%s+", "-") end
A.AutoId = autoId

-- ---------------------------------------------------------------------------
-- Per-character state
-- ---------------------------------------------------------------------------
function A.Store()
    local c = NS.db.char
    c.auto = c.auto or {}
    local s = c.auto
    s.done = s.done or {}
    s.ignored = s.ignored or {}
    s.ignoredQuests = s.ignoredQuests or {}
    s.ignoredHandIns = s.ignoredHandIns or {}          -- ignored when already finished: the hand-in itself is unwanted
    for k in pairs(s.ignored) do
        if type(k) == "string" and k:sub(1, 6) == "batch:" then s.ignored[k] = nil end
    end
    return s
end
local function doneSet(cat)
    local s = A.Store()
    s.done[cat] = s.done[cat] or {}
    return s.done[cat]
end
local ignoreHistory = {}
function A.IsQuestIgnored(q) return q and A.Store().ignoredQuests[q] ~= nil or false end
-- "Ignore" says "do not send me to do this".  A quest ignored while unfinished and finished anyway is still handed in
-- when the player passes its turn-in (owner, 2026-12-11: question marks all around Ratchet, sent to the flight master).
function A.IsHandInIgnored(q) return A.IsQuestIgnored(q) and A.Store().ignoredHandIns[q] == true end
function A.IsIgnored(u)
    if not u then return false end
    local st = A.Store()
    if u.key and st.ignored[u.key] then return true end
    if u.q and st.ignoredQuests[u.q] then return true end
    return false
end
function A.HasIgnoredUndo()
    local P2 = NS.Progress
    local g = P2 and P2.guide
    return (g and g.auto and #ignoreHistory > 0 and ignoreHistory[#ignoreHistory].cat == g.auto) and true or false
end
function A.ClearIgnored(cat)
    local st = A.Store()
    if not cat then
        st.ignored, st.ignoredQuests, st.ignoredHandIns = {}, {}, {}
        ignoreHistory = {}
    else
        for k, v in pairs(st.ignored) do if v == cat then st.ignored[k] = nil end end
        for k, v in pairs(st.ignoredQuests) do if v == cat then st.ignoredQuests[k], st.ignoredHandIns[k] = nil, nil end end
        for i = #ignoreHistory, 1, -1 do if ignoreHistory[i].cat == cat then table.remove(ignoreHistory, i) end end
    end
    A.gen = A.gen + 1
end
A.gen = 0                -- bumped on every unit finished (the "nothing to do" memo below keys on it)

-- ---------------------------------------------------------------------------
-- Units
-- ---------------------------------------------------------------------------
-- A unit: { key, cat, steps = { source step tables }, q = quest id or nil, guide = source guide, pre = { ids } }.
local QUEST_ACTION = { A = true, a = true, ["!"] = true, C = true, K = true, l = true, U = true, T = true, t = true }
local OBJ_ACTION = { C = true, K = true, l = true, U = true }
local function guideApplies(g)
    return Cond.FactionMatch(g.faction) and (not g.class or Cond.ClassMatch(g.class)) and (not g.race or Cond.RaceMatch(g.race))
end
-- Group a step list into units: quest steps by their first quest id (each id once over the whole pool, `seen`), the other
-- steps one unit each when keepOther (achievement criteria, legacy challenges).
local function addUnits(out, seen, steps, g, cat, keepOther, keyPrefix)
    local byQ = {}
    for _, s in ipairs(steps) do
        local q = s.qid and s.qid[1]
        if q and QUEST_ACTION[s.action] then
            local u = byQ[q]
            if not u and not seen[q] then
                u = { key = (keyPrefix or "q") .. q, cat = cat, q = q, steps = {}, guide = g, pre = {} }
                byQ[q], seen[q] = u, true
                out[#out + 1] = u
            end
            if u then
                u.steps[#u.steps + 1] = s
                for _, p in ipairs(s.pre or {}) do u.pre[#u.pre + 1] = p end
            end
        elseif keepOther and s.action ~= "h" and (s.ach or s.coords or s.zone or s.title) then
            -- an achievement criterion is one item however many routes list it
            local k = s.ach and ("a" .. s.ach .. "/" .. tostring(s.achCrit or 0))
                or ((keyPrefix or "s") .. tostring(g.id) .. "/" .. tostring(s.key or s.index))
            if not seen[k] then
                seen[k] = true
                out[#out + 1] = { key = k, cat = cat, steps = { s }, guide = g, pre = {} }
            end
        end
    end
end

-- A holiday's quests in the Quests pool.  Its own guide (Data/Events_<flavor>.lua) says who gives and takes each one, for
-- which side and after which quest, so its accept and turn-in replace a quest guide's; that guide's objective steps stay.
-- They are offered only while the holiday runs (A.Offer), so they are in the pool all year.
local function addHolidayUnits(units)
    if not NS.EventQuests then return end
    local hol, seen, listed = {}, {}, {}
    for _, id in ipairs(G.list) do
        local g = G.registry[id]
        if g and g.type == "Events" and g.eventKind == "quest" then
            local ok, steps = pcall(G.Steps, g.id)
            local mine = {}
            for _, s in ipairs(ok and steps or {}) do
                if s.qid then listed[s.qid[1]] = true end
                if Cond.FactionMatch(s.faction) then mine[#mine + 1] = s end
            end
            addUnits(hol, seen, mine, g, "Quests", false)
        end
    end
    local at = {}
    for i, u in ipairs(units) do if u.q then at[u.q] = i end end
    -- an event quest its guide lists only for the other side: a quest guide with no side of its own must not offer it
    for q, i in pairs(at) do if listed[q] and not seen[q] then units[i].otherSide = true end end
    for _, h in ipairs(hol) do
        if NS.EventQuests[h.q] then
            local hasA = false
            for _, s in ipairs(h.steps) do if s.action == "A" then hasA = true end end
            h.holiday, h.noGiver = true, not hasA
            local i = at[h.q]
            if not i then
                units[#units + 1] = h
            elseif hasA then
                local u, merged, last = units[i], {}, {}
                for _, s in ipairs(h.steps) do
                    if s.action == "T" then last[#last + 1] = s else merged[#merged + 1] = s end
                end
                for _, s in ipairs(u.steps) do
                    if OBJ_ACTION[s.action] and Cond.FactionMatch(s.faction) then merged[#merged + 1] = s end
                end
                for _, s in ipairs(last) do merged[#merged + 1] = s end
                h.steps = merged
                units[i] = h
            else
                units[i].holiday, units[i].noGiver = true, true
            end
        end
    end
end

local pools, dQuests, dInsideQuests = {}, nil, nil -- [cat] = { units, who }
local observedElite, observedRed, observedGrey = {}, {}, {}
NS:On("GUIDE_REGISTERED", function() pools = {} dQuests, dInsideQuests = nil, nil end)
function A.Invalidate() pools = {} dQuests, dInsideQuests = nil, nil A.look = nil end
local function isInstanceMap(m)
    if not m then return false end
    if NS.Instances and NS.Instances.IsInstanceMap then return NS.Instances.IsInstanceMap(m) end
    local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(m)
    local t = info and info.mapType
    return t == 4 or t == 5 or t == 6
end
local function who() return tostring(NS.player and NS.player.faction) .. tostring(NS.player and NS.player.class) .. tostring(NS.player and NS.player.race) end

-- The quest / achievement / legacy pool, built once per session and character (parses every source guide once).
function A.Pool(cat)
    local p = pools[cat]
    if p and p.who == who() then return p.units end
    if cat == "Items" then
        local units = A.ItemUnits()
        pools[cat] = { units = units, who = who() }
        return units
    end
    local src = A.SOURCES[cat]
    if not src then return {} end
    local units, seen = {}, {}
    -- quest-route guides first (they are where a quest's own points live), the leveling spine after (same quests)
    local list = {}
    for _, id in ipairs(G.list) do
        local g = G.registry[id]
        if g and not g.auto and src[g.type] and guideApplies(g) then list[#list + 1] = g end
    end
    local rank = { Quests = 1, Storylines = 2, Missions = 3, Dailies = 4, Reputation = 5, Leveling = 6 }
    table.sort(list, function(a, b)
        local ra, rb = rank[a.type] or 0, rank[b.type] or 0
        if ra ~= rb then return ra < rb end
        return tostring(a.id) < tostring(b.id)
    end)
    -- the leveling spine places each quest at a level band: the planning level of quests the wiki gives no level for
    local spineLvl = {}
    for _, g in ipairs(list) do
        if g.type == "Leveling" and g.minlevel then
            local ok, steps = pcall(G.Steps, g.id)
            for _, s in ipairs(ok and steps or {}) do
                local q = s.qid and s.qid[1]
                if q and (not spineLvl[q] or g.minlevel < spineLvl[q]) then spineLvl[q] = g.minlevel end
            end
        end
    end
    local hasSpine = next(spineLvl) ~= nil
    for _, g in ipairs(list) do
        local ok, steps = pcall(G.Steps, g.id)
        if ok and steps then addUnits(units, seen, steps, g, cat, cat ~= "Quests") end
    end
    if cat == "Quests" then addHolidayUnits(units) end
    local dMin
    local function dungeonMinLevels()
        if dMin then return dMin end
        dMin = {}
        for _, id in ipairs(G.list or {}) do
            local dg = G.registry and G.registry[id]
            if dg and not dg.auto and dg.type == "Dungeons" and dg.minlevel and dg.name then
                local nm = dg.name:gsub("%s*%([^)]*%)%s*$", ""):lower()
                if not dMin[nm] or dg.minlevel < dMin[nm] then dMin[nm] = dg.minlevel end
                local bare = nm:gsub("^the%s+", "")
                if not dMin[bare] or dg.minlevel < dMin[bare] then dMin[bare] = dg.minlevel end
            end
        end
        return dMin
    end
    local LEGACY_GROUP = {
        ["legacy:forever:novice-spelunker"] = 10,
        ["legacy:forever:experienced-spelunker"] = 18,
        ["legacy:forever:master-spelunker"] = 36,
        ["legacy:forever:raids"] = 60,
        ["legacy:forever:valthalak"] = 58,
    }
    local SPELUNKER_CAP = {
        ["legacy:forever:novice-spelunker"] = 18,
        ["legacy:forever:experienced-spelunker"] = 32,
        ["legacy:forever:master-spelunker"] = 56,
    }
    local function legacyLevel(u)
        local s = u.steps[1]
        local gid = u.guide and u.guide.id
        if LEGACY_GROUP[gid] then
            u.groupContent = true
            if u.lvl then return u.lvl, true end
            if SPELUNKER_CAP[gid] and s and not s.coords and s.ach and not s.achCrit then return SPELUNKER_CAP[gid], true end
            local title = s and type(s.title) == "string" and s.title:lower() or ""
            local mins = dungeonMinLevels()
            local base = (title:match("^([^:]+)") or title):gsub("^the%s+", "")
            local dl = mins[title] or mins[title:gsub("^the%s+", "")] or mins[base]
            if dl then return dl, true end
            local zl = s and s.zone and NS.ZoneLevel and NS.ZoneLevel[s.zone] or 0
            return math.max(LEGACY_GROUP[gid], zl), true
        end
        local note = s and type(s.note) == "string" and s.note or ""
        local req = tonumber(note:match("^Reach level (%d+)"))
        if req then return req, true end
        if gid == "legacy:forever:player-vs-player" then
            if note:find("Frostwolf Clan", 1, true) then return 51, true end
            if note:find("Defilers", 1, true) then return 20, true end
            if note:find("Warsong Outriders", 1, true) then return 10, true end
        end
        return u.lvl, u.lvlExact
    end
    for _, u in ipairs(units) do
        local lvl, located = nil, false
        for _, s in ipairs(u.steps) do
            if s.minlevel and (not lvl or s.minlevel > lvl) then lvl = s.minlevel end
            if s.coords and not s.zoneInherited then located = true end
        end
        u.lvlExact = lvl ~= nil
        if u.q and not lvl then lvl = spineLvl[u.q] end
        if not lvl then
            -- no level anywhere: a quest with no point of its own (item drops in raids, events) at the top of its
            -- route's range, else the bottom of it
            lvl = located and tonumber(u.guide.minlevel) or tonumber(u.guide.maxlevel) or tonumber(u.guide.minlevel)
        end
        u.lvl = lvl
        if cat == "Legacy Points" then
            u.lvl, u.lvlExact = legacyLevel(u)
        elseif cat == "Achievements" and u.steps[1] and u.steps[1].zone and isInstanceMap(u.steps[1].zone) then
            u.groupContent = true
        end
        -- quests the leveling spine leaves out (holiday events, raid drops, odd one-offs) come after the spine's
        -- quests at the same distance: they are still offered, never dropped
        if hasSpine and u.q and not spineLvl[u.q] then u.offSpine = true end
    end
    pools[cat] = { units = units, who = who() }
    return units
end

-- ---------------------------------------------------------------------------
-- State of a unit for this character
-- ---------------------------------------------------------------------------
local P
local function stepDone(s)
    if P.IsDone(s) then return true end
    local ok, v = pcall(P.CheckStep, s)
    return ok and v or false
end
-- Another character in scope finished this unit's quest (the Server / Game type / Account scopes: Core/Account.lua
-- A.OtherDidQuest, which also reads the characters other addons saved, Core/External.lua).  It counts as done for
-- picking, but is never written into this character's done list: narrowing the scope back to "This character"
-- brings the quest back (owner, 2026-11-29: a Tauren alt's Mulgore quests on another server were not seen).
local function otherDid(u)
    local Acc = NS.Account
    if not (u.q and Acc and Acc.Enabled and Acc.OtherDidQuest) or not Acc.Enabled() then return false end
    return Acc.OtherDidQuest({ u.q }) and true or false
end
-- The loaded unit is finished although a step is left, because other characters did its quests (a batch: every
-- member is done, at least one of them by another character).  Core/Progress.lua then moves the route on.
function A.OtherDid(u)
    if not u then return false end
    if u.batch then
        local any = false
        for _, b in ipairs(u.batch) do
            local st, other = A.UnitState(b)
            if st ~= "done" then return false end
            if other then any = true end
        end
        return any
    end
    return otherDid(u)
end
-- What the "nothing left" memo depends on, besides finished units: level, completed quests, the scope and the
-- imported characters.
local function memoKey()
    local Acc = NS.Account
    return U.PlayerLevel() .. ":" .. tostring(Acc and Acc.questGen or 0) .. ":" .. A.gen .. ":"
        .. tostring(Acc and Acc.Scope and Acc.Scope() or "char") .. ":" .. tostring(NS.External and NS.External.gen or 0)
        .. ":" .. tostring((U.PlayerPos()))                    -- which places are dangerous depends on where you are
end

-- "done" | "blocked" (something left, nothing this character can do now) | first pending step.
-- A second result, true, comes with "done" when only another character in scope did it (see otherDid).
function A.UnitState(u)
    if u.batch then
        for _, b in ipairs(u.batch) do
            local st = A.UnitState(b)
            if st ~= "done" and st ~= "blocked" then
                for _, s in ipairs(u.steps) do if not stepDone(s) and Cond.StepApplies(s) then return P.Shown(s) end end
                return st
            end
        end
        return "done"
    end
    if u.item and (u.ckind and A.ATTOwned(u) or U.ItemCount(u.item) > 0) then return "done" end
    if u.q and U.IsQuestComplete(u.q) then return "done" end
    if u.logOnly and not U.IsOnQuest(u.q) then return "blocked" end
    if otherDid(u) then return "done", true end
    if NS.Skip and u.q and NS.Skip.IsRemoved(u.q) then return "done" end
    local mark = doneSet(u.cat)[u.key]
    -- (a quest still in the log was never finished, whatever an earlier record says)
    if mark and not (mark == true and u.q and U.IsOnQuest(u.q)) then return "done" end
    -- cheap level gate first (most of a big pool waits for level): an estimated level is coarse, two levels early is fine
    if u.lvl and U.PlayerLevel() < u.lvl - (u.lvlExact and 0 or 2) and not (u.q and U.IsOnQuest(u.q)) then return "blocked" end
    local left = false
    for _, s in ipairs(u.steps) do
        if not stepDone(s) then
            left = true
            if not Cond.StepApplies(s) then return "blocked" end
            return P.Shown(s)
        end
    end
    if not left and not u.held then return "done" end
    return "blocked"
end

-- straight-line yards from the player (same continent / instance), or nil
local function lineYards(s, pinst, pwx, pwy)
    local w = s._aw
    if w == nil and s.zoneInherited and not s.coords then w = false s._aw = w end
    if w == nil then
        local ok, wx, wy, wi = pcall(NS.Router.StepWorld, s)
        w = (ok and wx) and { wx, wy, wi } or false
        s._aw = w
    end
    if not w then return nil, nil end
    if w[3] ~= pinst or not pwx then return nil, true end
    return math.sqrt((w[1] - pwx) ^ 2 + (w[2] - pwy) ^ 2), true
end

-- Which quests the Quests route offers (owner, 2026-12-02): ones this level can take and is not far below, no holiday
-- or world-event quests, and with "XP quests only" (on unless unticked) none that are grey.  Levels and event marks are
-- Data/QuestReq_<flavor>.lua; a quest with no data is offered.
function A.XPOnly() return not (NS.db and NS.db.profile and NS.db.profile.xpOnly == false) end
function A.GroupContentOn() return NS.db and NS.db.profile and NS.db.profile.groupContent == true or false end
local GROUP_TAGS = { [1] = true, [62] = true, [81] = true, [85] = true, [88] = true, [89] = true }
local OBJ_INSIDE = { C = true, K = true, l = true, U = true }
local function isGroupTag(v)
    if type(v) == "table" then return (GROUP_TAGS[v.tagID] or v.isElite) and true or false end
    return GROUP_TAGS[v] and true or false
end
local function isGroupValue(g)
    if type(g) == "number" then return g > 1 end
    if type(g) == "string" then return g ~= "" and g ~= "0" and g ~= "1" end
    return false
end
local function buildDungeonQuests()
    if dQuests and dInsideQuests then return dQuests, dInsideQuests end
    dQuests, dInsideQuests = {}, {}
    for _, id in ipairs(G.list or {}) do
        local g = G.registry and G.registry[id]
        if g and not g.auto and g.type == "Dungeons" then
            local ok, steps = pcall(G.Steps, g.id)
            local entered = false
            for _, s in ipairs(ok and steps or {}) do
                if s.action == "D" then entered = true end
                local q = s.qid and s.qid[1]
                if q and QUEST_ACTION[s.action] then
                    dQuests[q] = true
                    if entered and OBJ_INSIDE[s.action] then dInsideQuests[q] = true end
                end
            end
        end
    end
    return dQuests, dInsideQuests
end
local function dungeonQuests() local d = buildDungeonQuests() return d end
local function dungeonInsideQuests() local _, di = buildDungeonQuests() return di end
local function liveQuestMeta(q)
    if not q then return 0, false end
    local lvl, isGroup = 0, false
    if C_QuestLog and C_QuestLog.GetQuestTagInfo then
        local ok, info = pcall(C_QuestLog.GetQuestTagInfo, q)
        if ok and isGroupTag(info) then isGroup = true end
    end
    if not isGroup and GetQuestTagInfo then
        local ok, tagID = pcall(GetQuestTagInfo, q)
        if ok and isGroupTag(tagID) then isGroup = true end
    end
    if U.IsOnQuest(q) then
        if C_QuestLog and C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetInfo then
            local ok, n = pcall(C_QuestLog.GetNumQuestLogEntries)
            for i = 1, (ok and n or 0) do
                local ok2, info = pcall(C_QuestLog.GetInfo, i)
                if ok2 and info and info.questID == q then
                    local il = (info.level and info.level > 0) and info.level or info.difficultyLevel
                    if il and il > 0 then lvl = il end
                    if info.isElite or isGroupValue(info.suggestedGroup) then isGroup = true end
                    break
                end
            end
        elseif GetNumQuestLogEntries and GetQuestLogTitle then
            for i = 1, (GetNumQuestLogEntries() or 0) do
                local _, il, group, _, _, _, _, id = GetQuestLogTitle(i)
                if id == q then
                    if il and il > 0 then lvl = il end
                    if isGroupValue(group) then isGroup = true end
                    break
                end
            end
        end
    end
    return lvl, isGroup
end
function A.IsGroupQuest(q)
    if not q then return false end
    if (NS.QuestGroup and NS.QuestGroup[q]) or dungeonInsideQuests()[q] then return true end
    local _, isGroup = liveQuestMeta(q)
    return isGroup
end
function A.GreenRange(level)
    for _, fn in ipairs({ UnitQuestTrivialLevelRange or false, GetQuestGreenRange or false }) do
        if fn then
            local ok, v = pcall(fn, "player")
            if ok and type(v) == "number" and v > 0 then return v end
        end
    end
    -- the Classic rule when the client does not say
    if level <= 5 then return level end
    if level <= 39 then return math.floor(level / 10) + 4 end
    if level <= 59 then return math.floor(level / 5) end
    return 8
end
function A.GreyMobLevel(level)
    if not level or level <= 5 then return 0 end
    if NS.flavor == "retail" then
        if level <= 39 then return level - math.floor(level / 10) - 5 end
        return level - math.floor(level / 5) - 5
    end
    if level <= 39 then return level - math.floor(level / 10) - 5 end
    if level <= 59 then return level - math.floor(level / 5) - 1 end
    return level - 9
end
local function levelCap()
    local ok, v = pcall(function() return NS.Recommend.LevelCap() end)
    return ok and v or math.huge
end
-- "Only goals that give exp" (owner, 2026-12-10) also applies to the step guides: a quest step is left out while the
-- quest is grey for this character, not in the log and not done (Core/Conditions.lua StepApplies, Core/Progress.lua
-- P.XPCandidates).  The grey test is the one A.Offer uses for the auto routes.
function A.QuestGrey(q)
    if not q then return false end
    local level = U.PlayerLevel()
    local quest = 0
    local data = NS.QuestLevel and NS.QuestLevel[q]
    if data then quest = data % 1000 end
    local liveLvl = liveQuestMeta(q)
    if liveLvl > quest then quest = liveLvl end
    return quest > 0 and level < levelCap() and level - quest > A.GreenRange(level)
end
function A.XPSkipped(q)
    if not (q and A.XPOnly() and A.QuestGrey(q)) then return false end
    if NS.Events and NS.Events.QuestLive and NS.Events.QuestLive(q) then return false end
    return not (U.IsOnQuest(q) or U.IsQuestComplete(q))
end
function A.Offer(u)
    if not u then return true end
    if A.IsIgnored(u) then return false end
    if u.q and P and P.guide and P.SkippedAccept and P.SkippedAccept(u.q) then return false end
    -- speed leveling (Core/Speed.lua): only the group of quests being walked
    if u.cat == "Quests" and u.q and NS.Speed and NS.Speed.Excludes(u.q) then return false end
    local level = U.PlayerLevel()
    if observedElite[u.key] and not A.GroupContentOn() then return false end
    if observedRed[u.key] and observedRed[u.key] > level + A.LEVEL_ABOVE then return false end
    if u.cat == "Items" then
        local wantKind = A.ItemKind and A.ItemKind()
        if wantKind and u.ckind ~= wantKind then return false end
        local z = u.steps and u.steps[1] and u.steps[1].zone
        if z and isInstanceMap(z) and not A.GroupContentOn() then return false end
        if u.src == "q" and u.srcid and u.srcid > 0 then
            local q = u.srcid
            if not A.GroupContentOn() and (A.IsGroupQuest(q) or dungeonQuests()[q]) then return false end
            if NS.QuestEvent and NS.QuestEvent[q] then return false end
            local data = NS.QuestLevel and NS.QuestLevel[q]
            if data then
                local req, qlvl = math.floor(data / 1000), data % 1000
                if req > level or qlvl > level + A.LEVEL_ABOVE then return false end
            end
        end
        return true
    end
    if u.cat == "Legacy Points" or u.cat == "Achievements" then
        if u.groupContent and not A.GroupContentOn() then return false end
        if u.q then
            local data = NS.QuestLevel and NS.QuestLevel[u.q]
            if data then
                local req, qlvl = math.floor(data / 1000), data % 1000
                if req > level or qlvl > level + A.LEVEL_ABOVE then return false end
            end
        end
        return true
    end
    local q = u.q
    if not q or u.cat ~= "Quests" then return true end
    local data = NS.QuestLevel and NS.QuestLevel[q]
    local required, quest = 0, 0
    if data then required, quest = math.floor(data / 1000), data % 1000 end
    local liveLvl, liveGroup = liveQuestMeta(q)
    if liveLvl > quest then quest = liveLvl end
    if quest == 0 and u.lvlExact and u.lvl and u.lvl > 0 then quest = u.lvl end
    -- a holiday quest that opens low scales with the character: the data calls it level 60
    local holiday = u.eventKey or (NS.EventQuests and NS.EventQuests[q])
    local live = holiday and NS.Events and ((u.eventKey and NS.Events.IsActive(u.eventKey)) or NS.Events.QuestLive(q))
    local scaled = holiday and data and data % 1000 >= 60 and required < 60
    if scaled then quest = 0 end
    local isGroup = ((NS.QuestGroup and NS.QuestGroup[q]) or liveGroup or dungeonInsideQuests()[q]) and true or false
    -- grey: no worthwhile experience (either quest itself or needed mobs are grey).  At the level cap nothing gives
    -- XP, so the box does not empty the list there.
    local grey = quest > 0 and level < levelCap() and level - quest > A.GreenRange(level)
    local mob = NS.QuestMobLevel and NS.QuestMobLevel[q]
    local gkey = u.key or q
    local mobGrey = not scaled and level < levelCap() and ((mob and mob > 0 and mob <= A.GreyMobLevel(level))
        or (gkey and observedGrey[gkey] and observedGrey[gkey] <= level))
    -- a running holiday's quests are done for the holiday, not for experience
    local xpTooOld = (grey or mobGrey) and A.XPOnly() and not live
    -- the mobs it needs count like its own level: a yellow quest can stand in a camp of red ones
    local mobHigh = not scaled and level < levelCap() and mob ~= nil and mob > level + A.LEVEL_ABOVE
    if U.IsOnQuest(q) then
        local _, complete = U.QuestLogState(q)
        if complete then return true end
        if isGroup and not A.GroupContentOn() then return false end
        if mobHigh or quest > level + A.LEVEL_ABOVE then return false end
        return not xpTooOld
    end
    if holiday then
        if u.noGiver or u.otherSide or not live then return false end
    elseif NS.QuestEvent and NS.QuestEvent[q] then return false end
    if isGroup and not A.GroupContentOn() then return false end
    if NS.Cond and NS.Cond.NeedsRareItem(q) then return false end
    if mobHigh or required > level or quest > level + A.LEVEL_ABOVE then return false end
    return not xpTooOld
end

function A.SetXPOnly(on)
    NS.db.profile.xpOnly = on and true or false
    if NS.Progress and NS.Progress.Refresh then NS.Progress.Refresh() end
    NS:Print("XP quests only: " .. (on and "on." or "off: low level quests are offered too."))
    A.Reconsider()
end
function A.SetGroupContent(on)
    NS.db.profile.groupContent = on and true or false
    NS:Print("Group content: " .. (on and "on (elite, group, and dungeon items/quests included)." or "off (elite, group, and dungeon items/quests skipped)."))
    A.Reconsider()
end

-- Dangerous places (owner, 2026-12-03: "if there are no quests within the level range of the user or it would require
-- the user traverse thru a dangerous zone, it should say no quests available").  A zone's level is NS.ZoneLevel
-- (tools/gen_zone_levels.py; none on Retail, whose zones scale).  The zone the character already stands in never counts.
A.DANGER_ABOVE = 5                       -- a zone this many levels above the character is not walked into
A.WAY_STEP, A.WAY_HITS, A.WAY_TRIES = 150, 2, 30
function A.DangerZone(map)
    local lvl = map and NS.ZoneLevel and NS.ZoneLevel[map]
    if not lvl or lvl <= U.PlayerLevel() + A.DANGER_ABOVE then return false end
    return map ~= (U.PlayerPos())
end
-- no step still to do lies in a dangerous zone
function A.SafeUnit(u)
    if not NS.ZoneLevel then return true end
    P = P or NS.Progress
    for _, s in ipairs(u.steps or {}) do
        if s.zone and A.DangerZone(s.zone) and not P.IsDone(s) then return false end
    end
    return true
end
local function continentOf(map)
    for _ = 1, 6 do
        local info = map and C_Map.GetMapInfo(map)
        if not info then return nil end
        if info.mapType == 2 then return map end
        map = info.parentMapID
    end
end
local ways = setmetatable({}, { __mode = "k" })       -- step -> { key, safe }
-- the walk to step `s` crosses no dangerous zone (flights, boats and portals go over it)
function A.SafeWay(s)
    if not (s and NS.ZoneLevel and C_Map.GetMapInfoAtPosition) then return true end
    local map, _, _, inst, px, py = U.PlayerPos()
    local continent = continentOf(map)
    if not (px and continent) then return true end
    local key = ("%d:%d:%d:%d"):format(math.floor(px / 150), math.floor(py / 150), map, U.PlayerLevel())
    local c = ways[s]
    if c and c.key == key then return c.safe end
    local safe = true
    local ok, tx, ty, ti = pcall(NS.Router.StepWorld, s)
    local found, path
    if ok and tx then found, path = pcall(NS.TravelGraph.FindPath, px, py, inst, tx, ty, ti, { hearth = false }) end
    -- the walking after a boat or portal counts as much as the walking here (a low Night Elf landing in the Wetlands)
    local there = ok and ti ~= inst and continentOf(s.zone) or nil
    for _, leg in ipairs(found and path and path.legs or {}) do
        local li = leg.from.inst
        local land = (li == inst and continent) or (ok and li == ti and there) or nil
        if safe and leg.mode == "walk" and land then
            local points = { leg.from }
            for _, v in ipairs(leg.via or {}) do points[#points + 1] = v end
            points[#points + 1] = leg.to
            local hits = 0
            for i = 2, #points do
                local a, b = points[i - 1], points[i]
                local n = math.max(1, math.ceil(math.sqrt((b.wx - a.wx) ^ 2 + (b.wy - a.wy) ^ 2) / A.WAY_STEP))
                for k = 1, n do
                    local x, y = U.ZoneFromWorld(a.wx + (b.wx - a.wx) * k / n, a.wy + (b.wy - a.wy) * k / n, li, land)
                    local info = x and y and C_Map.GetMapInfoAtPosition(land, x, y)
                    hits = (info and A.DangerZone(info.mapID)) and hits + 1 or 0
                    if hits >= A.WAY_HITS then safe = false break end
                end
                if not safe then break end
            end
        end
    end
    ways[s] = { key = key, safe = safe }
    return safe
end

-- Pick the closest available unit of a list.  Returns unit, first pending step, travel seconds, counts.
function A.PickClosest(units, opts)
    opts = opts or {}
    local _, _, _, pinst, pwx, pwy = U.PlayerPos()
    local near, far, unlocated, held = {}, {}, {}, {}
    local zoneFirst                        -- asked only when a quest on offer is in a far city
    local nAvail, nBlocked, nDone, nOther, nDanger = 0, 0, 0, 0, 0
    local last = A.Store().lastQuest
    local dead = 0
    local SAFE_CATS = { Quests = true, Items = true, Achievements = true, ["Legacy Points"] = true }
    for _, u in ipairs(units) do
        local st, other
        if u.dead then st = "done" else st, other = A.UnitState(u) end
        if st == "done" then
            nDone = nDone + 1
            if other then nOther = nOther + 1 end
            -- only this character's own completions leave the list for good (a scope change can bring the rest back)
            if not u.dead and not other and not opts.keep then u.dead = true end
            if u.dead then dead = dead + 1 end
        elseif st == "blocked" or not A.Offer(u) then nBlocked = nBlocked + 1
        elseif SAFE_CATS[u.cat] and not A.SafeUnit(u) then nBlocked, nDanger = nBlocked + 1, nDanger + 1
        else
            nAvail = nAvail + 1
            local d, located = lineYards(st, pinst, pwx, pwy)
            -- a running holiday's quests are here for a few days only: they do not wait behind the leveling quests
            local bonus = (u.offSpine and not (u.holiday and NS.Events.QuestLive(u.q))) and -A.OFFSPINE_PENALTY or 0
            if u.q and U.IsOnQuest(u.q) then bonus = bonus + A.INLOG_BONUS end
            if last then for _, p in ipairs(u.pre) do if p == last then bonus = bonus + A.FOLLOWUP_BONUS break end end end
            local e = { u = u, s = st, d = d, bonus = bonus, located = located }
            local waits = false
            if u.cat == "Quests" and type(st) == "table" and A.FarCity(st) then
                if zoneFirst == nil then zoneFirst = A.ZoneWork() end
                waits = zoneFirst
            end
            local to = waits and held or d and near or located and far or unlocated
            to[#to + 1] = e
        end
    end
    local counts = { available = nAvail, blocked = nBlocked, done = nDone, other = nOther, total = #units, danger = nDanger }
    -- finished units leave the list for good (done never comes undone for a character in a session): later picks
    -- scan only what is left
    if dead > 64 and not opts.keep then
        local j = 0
        for i = 1, #units do local u = units[i] if not u.dead then j = j + 1 units[j] = u end end
        for i = #units, j + 1, -1 do units[i] = nil end
        A.prunedDone = (A.prunedDone or 0) + dead
        counts.total = counts.total     -- totals of this pick are unchanged
    end
    if nAvail == 0 then return nil, nil, nil, counts end
    -- nothing but the far city after all: go there (a narrowed pool says nothing instead, and the whole one is tried)
    if #held > 0 and not opts.keep and #near + #far + #unlocated == 0 then
        for _, e in ipairs(held) do local to = e.d and near or e.located and far or unlocated to[#to + 1] = e end
    end
    table.sort(near, function(a, b) return a.d - a.bonus * 7 < b.d - b.bonus * 7 end)   -- ~7 yd per second of travel
    local short = {}
    for i = 1, math.min(#near, A.SHORTLIST) do short[#short + 1] = near[i] end
    -- other continents: the lowest-level ones (the closest the straight line cannot tell), a few only
    table.sort(far, function(a, b)
        local la, lb = a.s.minlevel or 0, b.s.minlevel or 0
        if la ~= lb then return la < lb end
        return a.u.key < b.u.key
    end)
    for i = 1, math.min(#far, #short >= A.SHORTLIST and A.OTHER_INST or (A.SHORTLIST - #short + A.OTHER_INST)) do short[#short + 1] = far[i] end
    local function cost(e)
        local ok, secs = pcall(NS.Router.TravelSecondsFromPlayer, e.s, nil, true)
        if not (ok and secs) then secs = e.d and (e.d / 7) or 1e6 end
        return secs
    end
    local function safe(e)
        if not SAFE_CATS[e.u.cat] or A.SafeWay(e.s) then return true end
        counts.danger = counts.danger + 1
        return false
    end
    local ranked = {}
    for i, e in ipairs(short) do
        e.secs, e.n = cost(e), i
        e.score = e.secs - e.bonus
        ranked[#ranked + 1] = e
    end
    table.sort(ranked, function(x, y) if x.score ~= y.score then return x.score < y.score end return x.n < y.n end)
    local best, bestSecs
    for _, e in ipairs(ranked) do
        if safe(e) then best, bestSecs = e, e.secs break end
    end
    -- every walk on the short list goes through danger: look at the next nearest ones
    if not best then
        local tries = 0
        for _, e in ipairs(near) do
            if not e.n then
                tries = tries + 1
                if safe(e) then best, bestSecs = e, cost(e) break end
                if tries >= A.WAY_TRIES then break end
            end
        end
    end
    if not best then
        -- nothing located: the first one in data order (a counter, a note the player does where they stand)
        table.sort(unlocated, function(a, b) return a.u.key < b.u.key end)
        best = unlocated[1]
    end
    if not best then return nil, nil, nil, counts end
    return best.u, best.s, bestSecs, counts
end

-- The Items pool is huge (retail ~68,000 AllTheThings items): checking every unit's owned state on every pick costs
-- a visible hitch.  Straight-line distance first (world points cached on the step), owned checks only for the nearest
-- few, doubling until an available one turns up; nothing on this continent -> the general picker.
function A.PickClosestItems(units)
    local _, _, _, pinst, pwx, pwy = U.PlayerPos()
    if not pwx then return A.PickClosest(units) end
    local wantKind = A.ItemKind and A.ItemKind()
    local K = 32
    local live = 0
    while true do
        local best = {}            -- the K nearest live units, sorted by distance
        live = 0
        for _, u in ipairs(units) do
            if not u.dead and (not wantKind or u.ckind == wantKind) then
                live = live + 1
                local d = lineYards(u.steps[1], pinst, pwx, pwy)
                if d and (#best < K or d < best[#best].d) then
                    local e, i = { u = u, d = d }, #best
                    if #best == K then best[K] = nil i = K - 1 end
                    while i >= 1 and best[i].d > d do best[i + 1] = best[i] i = i - 1 end
                    best[i + 1] = e
                end
            end
        end
        if #best == 0 then return A.PickClosest(units) end
        local short = {}
        for _, e in ipairs(best) do
            local st, other = A.UnitState(e.u)
            if st == "done" then if not other then e.u.dead = true end
            elseif st ~= "blocked" and A.Offer(e.u) and A.SafeUnit(e.u) and A.SafeWay(st) then
                e.s = st short[#short + 1] = e if #short >= A.SHORTLIST then break end
            end
        end
        if #short > 0 then
            local pick, bestScore, bestSecs
            for _, e in ipairs(short) do
                local ok, secs = pcall(NS.Router.TravelSecondsFromPlayer, e.s, nil, true)
                if not (ok and secs) then secs = e.d / 7 end
                if not bestScore or secs < bestScore then pick, bestScore, bestSecs = e, secs, secs end
            end
            return pick.u, pick.s, bestSecs, { available = live, blocked = 0, done = #units - live, total = #units }
        end
        if #best < K then return A.PickClosest(units) end    -- every unit on this continent checked: look further
        K = K * 2
    end
end

-- ---------------------------------------------------------------------------
-- Guide-level categories (Dungeons, Professions)
-- ---------------------------------------------------------------------------
local function guideCands(cat, filter)
    local R = NS.Recommend
    local out = {}
    local done = doneSet(cat)
    for _, e in ipairs(R.ForLevel(U.PlayerLevel(), { category = cat, fitOnly = true })) do
        if not done[e.g.id] and not e.g.empty and (not filter or filter(e)) then out[#out + 1] = e end
    end
    return out
end
local function guideStartStep(g)
    for _, s in ipairs(G.Steps(g.id) or {}) do if (s.coords or s.zone) and s.action ~= "h" then return s end end
end
local function travelTo(s)
    if not s then return nil end
    local ok, v = pcall(NS.Router.TravelSecondsFromPlayer, s, nil, true)
    return ok and v or nil
end

-- Lead-up quests the dungeon's own guide misses (owner: every quest leading up to the dungeon).  A prerequisite no
-- step of the guide accepts is taken from the quest data, and so are its own prerequisites; only then is the quest pool
-- parsed.  An "any one of" list that the guide already covers needs nothing more.
local function addLeadUps(units, steps, g)
    local have, want = {}, {}
    for _, s in ipairs(steps) do if s.action == "A" and s.qid then for _, q in ipairs(s.qid) do have[q] = true end end end
    local function need(pre)
        if not pre or #pre == 0 then return end
        if pre.andor ~= "and" then
            for _, q in ipairs(pre) do if have[q] then return end end
        end
        for _, q in ipairs(pre) do
            if not have[q] and not U.IsQuestComplete(q) then
                want[#want + 1] = q
                have[q] = true
                if pre.andor ~= "and" then return end
            end
        end
    end
    for _, s in ipairs(steps) do if s.action == "A" then need(s.pre) end end
    if #want == 0 then return end
    local byQ = {}
    for _, u in ipairs(A.Pool("Quests")) do if u.q then byQ[u.q] = u end end
    local i = 1
    while i <= #want and i <= 40 do
        local u = byQ[want[i]]
        if u then
            -- a copy: the quest pool prunes and marks its own units
            units[#units + 1] = { key = "d" .. g.id .. "/q" .. u.q, cat = "Dungeons", q = u.q, steps = u.steps,
                guide = g, pre = u.pre, lvl = u.lvl, lvlExact = u.lvlExact }
            for _, s in ipairs(u.steps) do if s.action == "A" then need(s.pre) end end
        end
        i = i + 1
    end
end

-- A dungeon's units: its quests before the entrance, one unit each, then everything from the entrance on as one unit.
local dungeonUnits = {}
function A.DungeonUnits(g)
    local c = dungeonUnits[g.id]
    if c then return c end
    local steps = G.Steps(g.id) or {}
    local enter
    for _, s in ipairs(steps) do if s.action == "D" and (not enter or s.index < enter) then enter = s.index end end
    local pre, rest = {}, {}
    local byIndex = {}
    for _, s in ipairs(steps) do byIndex[#byIndex + 1] = s end
    table.sort(byIndex, function(a, b) return a.index < b.index end)
    for _, s in ipairs(byIndex) do
        if enter and s.index >= enter then rest[#rest + 1] = s else pre[#pre + 1] = s end
    end
    local units = {}
    addUnits(units, {}, pre, g, "Dungeons", false, "d" .. g.id .. "/q")
    addLeadUps(units, byIndex, g)
    local inside
    if #rest > 0 then inside = { key = "d" .. g.id .. "/run", cat = "Dungeons", steps = rest, guide = g, pre = {}, inside = true } end
    c = { gather = units, inside = inside }
    dungeonUnits[g.id] = c
    return c
end

-- the next dungeon unit: the current dungeon's quests, closest first, then its run; then the next dungeon
local function nextDungeon()
    local st = A.Store()
    for _ = 1, 50 do
        local g = st.dungeon and G.registry[st.dungeon]
        if not g then
            -- choose: level-fitting, undone, 5-player before raids, closest entrance (shortlist by the level centre)
            local cands = guideCands("Dungeons")
            local lv = U.PlayerLevel()
            table.sort(cands, function(a, b)
                local ra, rb = a.g.instance == "Raid" and 1 or 0, b.g.instance == "Raid" and 1 or 0
                if ra ~= rb then return ra < rb end
                local ma = math.abs(((a.g.minlevel or lv) + (a.g.maxlevel or a.g.minlevel or lv)) / 2 - lv)
                local mb = math.abs(((b.g.minlevel or lv) + (b.g.maxlevel or b.g.minlevel or lv)) / 2 - lv)
                if ma ~= mb then return ma < mb end
                return tostring(a.g.id) < tostring(b.g.id)
            end)
            local best, bestSecs
            for i = 1, math.min(#cands, 6) do
                local e = cands[i]
                local du = A.DungeonUnits(e.g)
                local s = du.inside and du.inside.steps[1] or guideStartStep(e.g)
                local secs = travelTo(s) or 1e6
                if e.g.instance == "Raid" then secs = secs + 1e7 end
                if not bestSecs or secs < bestSecs then best, bestSecs = e.g, secs end
            end
            if not best then return nil end
            st.dungeon = best.id
            g = best
            NS:Print(("Dungeons: %s next - collecting its quests first."):format(G.DisplayName(g)))
        end
        local du = A.DungeonUnits(g)
        local u, s, _, gc = A.PickClosest(du.gather)
        if u then return u, s end
        -- a dungeon finished only by other characters in scope is passed over for this sitting, never recorded done
        local byOther = gc and (gc.other or 0) > 0
        if du.inside then
            local ist, iother = A.UnitState(du.inside)
            if ist ~= "done" and ist ~= "blocked" then return du.inside, ist end
            if ist == "blocked" or iother or byOther then
                -- what is left inside is gated (level): move on for this sitting, the dungeon comes back later
                -- (a "blocked" mark is cleared by the next A.Start; it must never be recorded as done)
                doneSet("Dungeons")[g.id] = "blocked"
                st.dungeon = nil
            else
                doneSet("Dungeons")[g.id] = true
                st.dungeon = nil
            end
        else
            doneSet("Dungeons")[g.id] = byOther and "blocked" or true
            st.dungeon = nil
        end
    end
end

local function guideUnit(cat, g)
    local steps = G.Steps(g.id) or {}
    local held
    if cat == "Events" then
        -- an event's item guide lists both sides' places: keep this side's, and none in a zone too high to walk into
        local mine = {}
        for _, s in ipairs(steps) do
            if Cond.FactionMatch(s.faction) then
                if s.zone and A.DangerZone(s.zone) then held = true else mine[#mine + 1] = s end
            end
        end
        steps = mine
    end
    -- held: finishing what is left does not finish the guide, the rest opens with levels
    return { key = "g" .. g.id, cat = cat, steps = steps, guide = g, pre = {}, whole = true, held = held }
end

-- The running event's quest route is picked quest by quest, like the Quests route, so a quest closed to this character
-- holds back no other and the level, side and zone checks apply to each.  The units are the Quests pool's own, so done,
-- skipped and ignored marks are shared; an event quest in the log is routed even out of season.
function A.EventPool()
    local EV = NS.Events
    local out, have = {}, {}
    if not EV then return out end
    for _, u in ipairs(A.AddLogQuests(A.Pool("Quests"))) do
        local q = u.q
        if q and NS.EventQuests and NS.EventQuests[q] and (U.IsOnQuest(q) or (not u.otherSide and EV.QuestLive(q))) then
            out[#out + 1], have[q] = u, true
        end
    end
    -- the running event's best repeatable quest (Core/Events.lua)
    local best = EV.Prepare()
    local g = best and G.registry[("event:forever:%s:quests"):format(EV.Active()[1])]
    if g then
        local mine = {}
        for _, s in ipairs(G.Steps(g.id) or {}) do
            if s.qid and s.qid[1] == best.qid and Cond.FactionMatch(s.faction) then mine[#mine + 1] = s end
        end
        local n = #out
        addUnits(out, have, mine, g, "Quests", false, "rep")
        if out[n + 1] then out[n + 1].eventKey = g.eventKey end
    end
    return out
end
-- Whole guides (Gold): the closest one that fits the level and is not done.  One unit per guide (never per step), priced
-- like the other categories' units; batching does not apply to whole guides.
local GUIDE_POOL = 40
-- Kinds (owner 2026-12-10): Gold, Professions and Items each split into kinds, and each kind starts its own automatic
-- route.  No route covers a whole category.  The kind is kept per character in NS.db.char.auto.
local GOLD_ORDER = { "Herbalism", "Mining", "Skinning", "Fishing", "Mob Farming", "Enchanting", "Disenchanting", "Daily Gold", "Instances" }
local GOLD_DESC = {
    Herbalism = "closest herb circuit you have not done", Mining = "closest mining circuit you have not done",
    Skinning = "closest skinning circuit you have not done", Fishing = "closest fishing route you have not done",
    ["Mob Farming"] = "closest mob farm you have not done",
    ["Daily Gold"] = "closest daily gold route you have not done", Instances = "closest instance gold route you have not done",
    Enchanting = "enchanting bands ranked by auction profit on the latest scan (pick your skill band)",
    Disenchanting = "disenchant materials ranked by their auction price on the latest scan",
}
-- Gathering is one goldKind for herbs, ore and leather: the guide's name says which profession it is for
local function goldKindOf(g)
    local k = g.goldKind
    if k ~= "Gathering" then return k end
    local n = " " .. (g.name or ""):lower() .. " "
    if n:find("herbalism", 1, true) then return "Herbalism" end
    if n:find("skinning", 1, true) then return "Skinning" end
    if n:find("mining", 1, true) or n:find("[^%a]ore[^%a]") then return "Mining" end
    return "Gathering"
end
A.GoldKindOf = goldKindOf
local KIND_FIELD = { Items = "itemKind", Professions = "profKind", Gold = "goldKind", Pets = "petKind", Events = "eventKind" }
-- Pets (owner, 2026-12-10): one top pick per mode
local PET_MODES = {
    { id = "pvp", name = "PvP" },
    { id = "solo", name = "Solo" },
    { id = "party", name = "Party" },
}
A.KIND_FIELD = KIND_FIELD
function A.KindOf(cat)
    local st = NS.db and NS.db.char and NS.db.char.auto
    local f = KIND_FIELD[cat]
    return st and f and st[f] or nil
end
-- The kinds a category is split into in this flavor, in display order: { id, name, desc }.  Only kinds that have
-- guides for this faction are listed.
function A.KindsOf(cat)
    local out = {}
    if cat == "Items" then
        for _, k in ipairs(A.ITEM_KINDS or {}) do
            if k.id then out[#out + 1] = { id = k.id, name = k.name, desc = k.desc } end
        end
        return out
    end
    if cat == "Pets" then
        -- one top pick per mode: its guide names the pet
        local top = {}
        for _, g in ipairs(G.Available("Pets")) do if g.petPick and g.petKind then top[g.petKind] = g.petFamily end end
        for _, m in ipairs(PET_MODES) do
            if top[m.id] then out[#out + 1] = { id = m.id, name = m.name, desc = "top " .. m.name .. " pet: " .. top[m.id] } end
        end
        return out
    end
    if cat == "Events" then
        -- two automatic routes for the event running now (Core/Events.lua): its quests, and the items they ask for
        out[#out + 1] = { id = "quest", name = "Quest auto", desc = "the quests of the event running now, closest first" }
        out[#out + 1] = { id = "item", name = "Item auto", desc = "the items the event's quests ask for, closest first" }
        return out
    end
    if not KIND_FIELD[cat] then return out end
    local seen, found = {}, {}
    for _, g in ipairs(G.Available(cat)) do
        local k = (cat == "Gold") and goldKindOf(g) or g.prof
        if k and k ~= "" and not seen[k] then seen[k] = true found[#found + 1] = k end
    end
    local rank = {}
    for i, k in ipairs(GOLD_ORDER) do rank[k] = i end
    table.sort(found, function(a, b)
        local ra, rb = rank[a] or 99, rank[b] or 99
        if ra ~= rb then return ra < rb end
        return a < b
    end)
    for _, k in ipairs(found) do
        local desc = (cat == "Gold") and (GOLD_DESC[k] or "closest route of this kind you have not done")
            or ("closest " .. k .. " route that fits your skill, not done")
        out[#out + 1] = { id = k, name = k, desc = desc }
    end
    return out
end
-- A kind's own route only: nil kind means no route (there is no master route over a category).
-- the kind a guide belongs to within its category: a gold kind, or a pet family and mode
local function kindOfGuide(cat, g)
    if cat == "Gold" then return goldKindOf(g) end
    if cat == "Events" then return g.eventKind end
    return g.petKind
end
local function nextGuide(cat, kind)
    if not kind then return nil end
    -- a pet route's one step names the beast to tame (Core/PetPick.lua)
    if cat == "Pets" and NS.PetPick then NS.PetPick.Prepare(kind) end
    local units = {}
    -- a pet route covers every family, and only the families with a sourced pick for its mode
    -- a pet route covers every family, and only the families with a sourced pick for its mode; an event route is only the
    -- event running now
    for _, c in ipairs(guideCands(cat, function(e)
        return kindOfGuide(cat, e.g) == kind and (cat ~= "Pets" or e.g.petPick)
            and (cat ~= "Events" or (NS.Events and NS.Events.IsActive(e.g.eventKey)) or false)
    end)) do
        if #units >= GUIDE_POOL then break end
        units[#units + 1] = guideUnit(cat, c.g)
    end
    local u, s = A.PickClosest(units)
    return u, s
end
local function nextProfession(kind)
    if not kind then return nil end
    local cands = guideCands("Professions", function(e) return e.reqRank ~= 0 and e.g.prof == kind end)
    -- learned professions first (their next band), apprentice bands of unlearned ones after
    table.sort(cands, function(a, b) return a.score > b.score end)
    local best, bestSecs
    for i = 1, math.min(#cands, A.SHORTLIST) do
        local u = guideUnit("Professions", cands[i].g)
        local st = A.UnitState(u)
        if st == "done" then doneSet("Professions")[u.key] = true
        elseif st ~= "blocked" then
            local secs = (travelTo(st) or 1e6) - (cands[i].learned and 600 or 0)
            if not bestSecs or secs < bestSecs then best, bestSecs = { u, st }, secs end
        end
    end
    if best then return best[1], best[2] end
end

-- ---------------------------------------------------------------------------
-- Items
-- ---------------------------------------------------------------------------
-- Owner spec 2026-11-28: the Items category routes ONLY items listed in the community collection database
-- (AllTheThings, MIT; Data/ATTItems_<flavor>.lua from tools/att/gen_att_items.py).  One unit per item, one point each:
-- where it drops, who sells it, the quest that rewards it.  The step names the item it is going for.
local CKIND_LABEL = { t = "toy", h = "heirloom", m = "mount", p = "pet", r = "recipe", s = "appearance" }
A.ITEM_KINDS = {
    { id = "m", name = "Mounts",                desc = "closest mount you do not own" },
    { id = "p", name = "Pets",                  desc = "closest pet you do not own" },
    { id = "t", name = "Toys",                  desc = "closest toy you do not own" },
    { id = "h", name = "Heirlooms",             desc = "closest heirloom you do not own" },
    { id = "r", name = "Recipes",               desc = "closest recipe you do not own" },
    { id = "s", name = "Appearances",           desc = "closest appearance you do not own" },
}
function A.ItemKind() local st = NS.db and NS.db.char and NS.db.char.auto return st and st.itemKind or nil end
local SRC_NOTE = { o = "Found here.", c = "Drops from or is sold by an NPC here.", g = "From an object here.",
    q = "Reward of a quest here.", z = "Obtained in this area." }
-- owned / already collected, by the kind the database lists it as
function A.ATTOwned(u)
    if U.ItemCount(u.item) > 0 then return true end
    local k, id = u.ckind, u.cid
    if k == "t" then return U.HasToy(id)
    elseif k == "h" then return (C_Heirloom and C_Heirloom.PlayerHasHeirloom and C_Heirloom.PlayerHasHeirloom(id)) and true or false
    elseif k == "m" or k == "r" then
        if C_MountJournal and k == "m" and C_MountJournal.GetMountFromSpell then
            local mid = C_MountJournal.GetMountFromSpell(id)
            if mid and C_MountJournal.GetMountInfoByID then local c = select(11, C_MountJournal.GetMountInfoByID(mid)) if c then return true end end
        end
        return (IsSpellKnown and IsSpellKnown(id)) and true or false
    elseif k == "p" then
        if C_PetJournal and C_PetJournal.GetNumCollectedInfo then local n = C_PetJournal.GetNumCollectedInfo(id) return (n or 0) > 0 end
    elseif k == "s" then
        local T = C_TransmogCollection
        if T and T.PlayerHasTransmogItemModifiedAppearance then return T.PlayerHasTransmogItemModifiedAppearance(id) and true or false end
    end
    return false
end
-- the step title: "Collect <item name> (mount)"; the client may not know the name yet, so G.StepTitle asks again
function A.ItemTitle(item, ckind)
    local n = U.ItemName(item)
    local known = not n:match("^item:")
    if not known and C_Item and C_Item.RequestLoadItemDataByID then pcall(C_Item.RequestLoadItemDataByID, item) end
    local lab = CKIND_LABEL[ckind]
    return "Collect " .. (known and n or ("item " .. item)) .. (lab and (" (" .. lab .. ")") or ""), known
end
function A.ItemUnits()
    local units = {}
    local data = NS.ATTItemsData
    if type(data) ~= "string" then return units end
    local fac = NS.player and NS.player.faction
    local mine = fac == "Horde" and 1 or fac == "Alliance" and 2 or nil
    for ln in data:gmatch("[^\n]+") do
        local item, ck, cid, f, m, x, y, src, srcid = ln:match("^(%d+),(%a),(%d+),(%d),(%d+),([%d.]+),([%d.]+),(%a),(%d+)$")
        item, f = tonumber(item), tonumber(f)
        if item and (f == 0 or not mine or f == mine) then
            local s = { key = "att:" .. item, action = "l", title = "Collect item " .. item, attItem = item, attKind = ck,
                coords = { { x = tonumber(x) / 100, y = tonumber(y) / 100 } }, zone = tonumber(m),
                loot = { { id = item, qty = 1 } }, note = SRC_NOTE[src] .. " (item list: community collection database)" }
            local u = { key = "i" .. item, cat = "Items", item = item, ckind = ck, cid = tonumber(cid), src = src, srcid = tonumber(srcid), steps = { s }, pre = {} }
            s.attUnit = { item = item, ckind = ck, cid = u.cid }
            units[#units + 1] = u
        end
    end
    return units
end

-- ---------------------------------------------------------------------------
-- Batch mode
-- ---------------------------------------------------------------------------
function A.BatchOn() return NS.db and NS.db.profile and NS.db.profile.autoBatch == true or false end
function A.SetBatch(on)
    NS.db.profile.autoBatch = on and true or false
    NS:Print("Batch mode " .. (on and "on: nearby quests in your zone are taken together." or "off: one at a time."))
    A.Reconsider()
end
local PHASE = { A = 1, a = 1, ["!"] = 1, T = 3, t = 3 }
-- the picked unit plus the other open units of the same zone (the player's, or the picked step's destination)
function A.MakeBatch(units, first, firstStep)
    local pzone = U.PlayerPos()
    local zones = { [firstStep.zone or -1] = true }
    if pzone then zones[pzone] = true end
    -- the nearest ones to the player, not the first ones in data order, and only what lies together
    local _, _, _, pinst, pwx, pwy = U.PlayerPos()
    local function spot(s)
        if not s.coords then return nil end
        lineYards(s, pinst, pwx, pwy)
        return s._aw or nil
    end
    local anchor = spot(firstStep)
    local function apart(w, x, y, i) if not w or w[3] ~= i then return math.huge end return math.sqrt((w[1] - x) ^ 2 + (w[2] - y) ^ 2) end
    local function together(u, st)
        local w = spot(st)
        if not (anchor and w) then return false end
        -- a quest already accepted has no start to walk to: only its reach counts
        if not (u.q and U.IsOnQuest(u.q))
            and apart(w, anchor[1], anchor[2], anchor[3]) > A.BATCH_START_YARDS and apart(w, pwx or 0, pwy or 0, pinst) > A.BATCH_START_YARDS then
            return false
        end
        for _, s in ipairs(u.steps) do
            local p = spot(s)
            -- only what is still to do: a finished quest is not far away because its objectives were
            if p and apart(p, anchor[1], anchor[2], anchor[3]) > A.BATCH_REACH_YARDS and not stepDone(s) then return false end
        end
        return true
    end
    local open = {}
    for n, u in ipairs(units) do
        if u ~= first and not u.dead and not u.batch then
            local st = A.UnitState(u)
            if type(st) == "table" and st.zone and zones[st.zone] and A.Offer(u) and (u.cat ~= "Quests" or A.SafeUnit(u))
                and together(u, st) then
                open[#open + 1] = { u = u, d = lineYards(st, pinst, pwx, pwy) or 1e9, n = n }
            end
        end
    end
    table.sort(open, function(a, b) if a.d ~= b.d then return a.d < b.d end return a.n < b.n end)
    local members = { first }
    for i = 1, math.min(#open, A.BATCH_MAX - 1) do members[#members + 1] = open[i].u end
    if #members == 1 then return first end
    local steps = {}
    for _, u in ipairs(members) do for _, s in ipairs(u.steps) do steps[#steps + 1] = { s = s, ph = PHASE[s.action] or 2, n = #steps } end end
    table.sort(steps, function(a, b) if a.ph ~= b.ph then return a.ph < b.ph end return a.n < b.n end)
    local flat = {}
    for i, e in ipairs(steps) do flat[i] = e.s end
    return { key = "batch:" .. first.key, cat = first.cat, steps = flat, guide = first.guide, pre = {}, batch = members }
end

-- ---------------------------------------------------------------------------
-- Quests in the log that no guide has
-- ---------------------------------------------------------------------------
-- New quests of a game version have no wiki page (owner, 2026-12-03: "it doesn't seem to know where Kyle is", Forever
-- quest 99411).  While such a quest is in the log it is routed from NS.ExtraQuests (Data/ObjSpots_<flavor>.lua): its
-- objective and its turn-in; the get-then-use halves (Core/Progress.lua P.Part) and the kill symbol apply as usual.
-- The game names it: "Quest <id>" titles show the live quest name.
local LOG_GUIDE = { id = "log", name = "Quest log", type = "Quests" }
local logSeen = setmetatable({}, { __mode = "k" })      -- pool -> { [quest] = true }
local unitIndex = setmetatable({}, { __mode = "k" })     -- pool -> { [quest] = unit }
local function logUnit(q)
    local row = NS.ExtraQuests and NS.ExtraQuests[q]
    if not row then return nil end
    local om, ox, oy, em, ex, ey = row:match("^(%d+),([%d%.]+),([%d%.]+),(%d+),([%d%.]+),([%d%.]+)$")
    if not om then return nil end
    local steps = {}
    local function add(action, map, x, y, suffix, tags, part)
        local line = ("%s Quest %d%s|QID|%d|ACTIVE|%d|%s"):format(action, q, suffix or "", q, q, tags or "")  -- only while in the log
        if tonumber(map) > 0 then line = line .. ("M|%s,%s|Z|%s|"):format(x, y, map) end
        local s = G.ParseLine(line, #steps + 1)
        if s then
            if tonumber(map) == 0 then s.coords, s.zone = nil, nil end
            s.key, s.index, s.guide = "log" .. q .. ":" .. action .. (part and (":" .. part) or ""), #steps + 1, LOG_GUIDE.id
            steps[#steps + 1] = s
        end
    end
    -- several objectives (owner, 2026-12-03: "didn't seem to find my quest objectives" for Fizsprocket's Notes): one
    -- step each.  An item objective ticks when the item is in the bags; others by the client's objective number.
    local several = NS.ExtraObjectives and NS.ExtraObjectives[q]
    if several then
        local ok, objs = pcall(C_QuestLog.GetQuestObjectives, q)
        local count = ok and type(objs) == "table" and #objs or 0
        for idx, map, x, y, item in several:gmatch("(%d+),(%d+),([%d%.]+),([%d%.]+),(%d+)") do
            idx, item = tonumber(idx), tonumber(item)
            if item > 0 then
                local name = U.ItemName(item)
                if name:match("^item:") then
                    if C_Item and C_Item.RequestLoadItemDataByID then pcall(C_Item.RequestLoadItemDataByID, item) end
                    name = nil
                end
                add("C", map, x, y, name and (" - " .. name), ("L|%d 1|"):format(item), idx)
            elseif count == 0 or idx <= count then
                add("C", map, x, y, nil, ("QO|%d|"):format(idx), idx)
            end
        end
    end
    if #steps == 0 then add("C", om, ox, oy) end
    add("T", em, ex, ey)
    if NS.Community then NS.Community.Apply(steps) end
    return { key = "q" .. q, cat = "Quests", q = q, steps = steps, guide = LOG_GUIDE, pre = {}, logOnly = true }
end
-- add units for such quests to the pool (once each); returns the pool
function A.AddLogQuests(pool)
    if not NS.ExtraQuests then return pool end
    local seen = logSeen[pool]
    if not seen then
        seen = {}
        for _, u in ipairs(pool) do if u.q then seen[u.q] = true end end
        logSeen[pool] = seen
    end
    for _, q in ipairs(U.LogQuests()) do
        if not seen[q] then
            local u = logUnit(q)
            if u then
                seen[q] = true
                pool[#pool + 1] = u
                -- the index may be built already: without this a quest taken later is not counted as work out here
                -- (owner, 2026-12-03: Ceasing Operations was passed over for the walk back to town)
                if unitIndex[pool] then unitIndex[pool][q] = u end
            end
        end
    end
    return pool
end

-- ---------------------------------------------------------------------------
-- Ready turn-ins first
-- ---------------------------------------------------------------------------
-- Owner, 2026-12-03: after one turn-in the route went on to a kill quest with more quests waiting to be handed in.
-- Every quest in the log that the client calls complete is handed in before anything else when its turn-in is at hand
-- (within TURNIN_YARDS) or no farther than the next step, whether or not it is in the loaded pick or batch.
A.TURNIN_YARDS = 250
local TURNIN = { T = true, t = true }
local handIns = {}                                        -- [quest] = { from = source step or false, step = our copy }

local function turnInStep(g, q)
    local pool = A.AddLogQuests(A.Pool("Quests"))
    local idx = unitIndex[pool]
    if not idx then
        idx = {}
        for _, u in ipairs(pool) do if u.q then idx[u.q] = u end end
        unitIndex[pool] = idx
    end
    local from
    if not idx[q] then for _, u in ipairs(pool) do if u.q == q then idx[q] = u break end end end
    for _, s in ipairs(idx[q] and idx[q].steps or {}) do
        if TURNIN[s.action] and Cond.StepApplies(s) then from = s break end
    end
    local h = handIns[q]
    if not h or h.from ~= (from or false) or h.step.guide ~= g.id then
        local c = {}
        if from then
            for k, v in pairs(from) do c[k] = v end
            c.srcGuide, c._aw = from.guide, nil
        else
            -- a quest our data does not have: the game still knows where it is handed in
            c.action, c.qid, c.key = "T", { q }, "turnin:" .. q
        end
        c.guide, c.index, c.readyTurnIn = g.id, 0, true
        h = { from = from or false, step = c }
        handIns[q] = h
    end
    local c = h.step
    if not from then c.title = U.QuestTitle(q) or ("Quest " .. q) end
    if (not from or not from.coords) and not c._finalSpot then
        local map, x, y, final = P.QuestSpot(q, from and from.zone, true)
        if map then
            if final then c._finalSpot = true end
            local old = c.coords and c.coords[1]
            if c.zone ~= map or not old or old.x ~= x or old.y ~= y then
                c.coords, c.zone, c.zoneName, c.zoneInherited = { { x = x, y = y } }, map, U.MapName(map), nil
                c._wx, c._wy, c._winst, c._zwx, c._zwy, c._zwinst, c._locSource, c._entrance, c._aw =
                    nil, nil, nil, nil, nil, nil, nil, nil, nil
            end
        end
    end
    return c
end

-- a step's world point on this continent (nil: none, or only the middle of a zone)
local function pointOf(s, inst)
    if not s or not (s.coords or s.zone) then return nil end
    local ok, wx, wy, wi = pcall(NS.Router.StepWorld, s)
    if ok and wx and wi == inst and s._locSource ~= "zone" then return { wx, wy } end
end

-- ---------------------------------------------------------------------------
-- The zone before a far city
-- ---------------------------------------------------------------------------
-- Owner, 2026-12-17: "when the user is in a town in a zone it shouldn't point them to a far away city unless they are
-- done with all the quests for the zone they are in, that are applicable to them".  While this character still has a
-- quest to take, do or hand in on this map, what is in a far city waits: hand-ins (A.TurnInsFirst) and picks
-- (A.PickClosest).
A.CITY_FAR = 800            -- yards: a city this close (its gate, its outskirts) is not "far away"

-- the zone the character is in (nil in a city); a cave or mine with its own map counts as the zone around it
local function zoneHere()
    local map = U.PlayerPos()
    for _ = 1, 4 do
        local info = map and C_Map.GetMapInfo(map)
        if not (info and info.mapType and info.mapType > 3 and (info.parentMapID or 0) > 0) then break end
        map = info.parentMapID
    end
    if map and not A.CITY_MAPS[map] then return map end
end

function A.FarCity(s)
    if not (s and s.zone and A.CITY_MAPS[s.zone]) or not zoneHere() then return false end
    local _, _, _, inst, px, py = U.PlayerPos()
    if not px then return false end
    local ok, wx, wy, wi = pcall(NS.Router.StepWorld, s)
    if not (ok and wx and wi == inst) then return true end
    return (wx - px) ^ 2 + (wy - py) ^ 2 > A.CITY_FAR ^ 2
end

local zoneUnits = setmetatable({}, { __mode = "k" })     -- pool -> { [map] = the units with a step on it }
local function unitsOn(pool, map)
    local byMap = zoneUnits[pool]
    if not byMap then byMap = {} zoneUnits[pool] = byMap end
    local list = byMap[map]
    if not list or list.size > #pool then list = { size = 0 } byMap[map] = list end
    for i = list.size + 1, #pool do
        for _, s in ipairs(pool[i].steps or {}) do
            if s.zone == map then list[#list + 1] = pool[i] break end
        end
    end
    list.size = #pool
    return list
end

-- is there anything for this character to take, do or hand in on the map they are on?
function A.ZoneWork()
    P = P or NS.Progress
    local g, map = P and P.guide, zoneHere()
    if not (map and g and g.auto == "Quests") then return false end
    local pool = A.AddLogQuests(A.Pool("Quests"))
    turnInStep(g, 0)                       -- builds the quest index
    local idx = unitIndex[pool]
    -- (an offer needs a known spot; a quest already in the log is work here even without one)
    local function here(u, inLog)
        local st = A.UnitState(u)
        return type(st) == "table" and st.zone == map and (inLog or st.coords ~= nil) and A.Offer(u)
            and A.SafeUnit(u) and A.SafeWay(st)
    end
    for _, q in ipairs(U.LogQuests()) do
        local _, complete = U.QuestLogState(q)
        if not A.IsQuestIgnored(q) and not (NS.Skip and NS.Skip.IsRemoved(q)) and not U.IsQuestComplete(q) and not otherDid({ q = q }) then
            if complete then
                local s = turnInStep(g, q)
                if s and s.zone == map and not P.IsDone(s) and A.SafeWay(s) then return true end
            else
                local u = idx and idx[q]
                if u and here(u, true) then return true end
            end
        end
    end
    for _, u in ipairs(unitsOn(pool, map)) do
        if not u.dead and not (u.q and U.IsOnQuest(u.q)) and here(u) then return true end
    end
    return false
end

-- `upcoming` with the turn-ins that should be done now in front, nearest first
function A.TurnInsFirst(upcoming, planned)
    P = P or NS.Progress
    local g = P.guide
    if not (g and g.auto == "Quests") then return upcoming end
    local _, _, _, pinst, pwx, pwy = U.PlayerPos()
    if not pwx then return upcoming end
    local function yards(s)
        if not s or not (s.coords or s.zone) then return nil end
        local ok, wx, wy, wi = pcall(NS.Router.StepWorld, s)
        if not (ok and wx) or wi ~= pinst or s._locSource == "zone" then return nil end
        return math.sqrt((wx - pwx) ^ 2 + (wy - pwy) ^ 2)
    end
    local ready = {}
    for _, q in ipairs(U.LogQuests()) do
        local _, complete = U.QuestLogState(q)
        if complete and not A.IsHandInIgnored(q) and not (NS.Skip and NS.Skip.IsRemoved(q)) and not U.IsQuestComplete(q) and not otherDid({ q = q }) then
            local s = turnInStep(g, q)
            if s and not P.IsDone(s) then
                local d = yards(s)
                if d and A.SafeWay(s) then ready[#ready + 1] = { s = s, q = q, d = d } end
            end
        end
    end
    table.sort(ready, function(a, b) if a.d ~= b.d then return a.d < b.d end return a.q < b.q end)
    -- far turn-ins and town work wait while there is work out here, unless going back saves travel (A.Plan)
    local plan = A.Plan(g)
    A.plan = plan
    local zoneFirst                        -- asked only when something here is in a far city
    local function waitsForZone(s)
        if not A.FarCity(s) then return false end
        if zoneFirst == nil then zoneFirst = A.ZoneWork() end
        return zoneFirst
    end
    local out, taken, later = {}, {}, {}      -- later: in a far city, after the zone
    for _, r in ipairs(ready) do
        -- an ignored quest is handed in in passing, never travelled back for
        if r.d <= A.TURNIN_YARDS or (plan.goBack and not A.IsQuestIgnored(r.q)) then
            -- the step on screen stays itself when it is this very turn-in
            local keep = P.current and TURNIN[P.current.action] and P.current.qid and P.current.qid[1] == r.q and P.current
            local to = waitsForZone(r.s) and later or out
            to[#to + 1], taken[r.q] = keep or r.s, true
        end
    end
    -- said once, not on every change of the estimate (owner, 2026-12-03: "it's spamming me 'heading back to town...'")
    if plan.goBack and plan.saves and #later == 0 then
        local now = (GetTime and GetTime()) or 0
        if not A.saidAt or now - A.saidAt >= A.SAY_EVERY then
            A.saidAt = now
            NS:Print(("Heading back to town: the new quests there save about %d yards of walking."):format(math.floor(plan.saves)))
        end
    end
    local rest, waiting = {}, {}
    for _, s in ipairs(upcoming) do
        local q = s.qid and s.qid[1]
        if TURNIN[s.action] and q and taken[q] then
        elseif waitsForZone(s) then later[#later + 1] = s
        elseif not planned and not plan.goBack and q and ((TURNIN[s.action] and U.IsOnQuest(q)) or A.IsTownStep(s, pointOf(s, pinst), pinst))
            and (yards(s) or math.huge) > A.TURNIN_YARDS then
            waiting[#waiting + 1] = s             -- after the work out here
        else rest[#rest + 1] = s end
    end
    for _, s in ipairs(rest) do out[#out + 1] = s end
    -- only town left in this pick while the field has work: leave it, a new pick (A.PickPool) follows
    if #out == 0 and not planned and not plan.goBack and #plan.field > 0 then return {} end
    for _, s in ipairs(waiting) do out[#out + 1] = s end
    -- only the far city is left in this pick while the zone has work: a new pick follows (kept while one is loading)
    if #out == 0 and #later > 0 and not P.inAuto then return {} end
    for _, s in ipairs(later) do out[#out + 1] = s end
    return out
end

-- ---------------------------------------------------------------------------
-- Following the player (owner, 2026-12-03: "going to town to grab a bunch more quests"; not much processing or RAM)
-- ---------------------------------------------------------------------------
-- Quests you can take right here come before leaving, and after a walk elsewhere the pick follows you.  Cheap: the
-- accept points are indexed once by 200 yd squares (only the squares around you are read), nothing happens while you
-- stand still or fight, and the pool is searched again at most every REPICK_SECONDS.
A.GRAB_YARDS = 150        -- a quest giver this close is "here"
A.GRAB_MAX = 12
A.REPICK_MOVED, A.REPICK_SECONDS, A.REPICK_KEEP = 60, 10, 150
local CELL_YARDS = 200
local grids = setmetatable({}, { __mode = "k" })          -- pool -> { [cell] = { { u, s, wx, wy }, ... } }
local grabbed = setmetatable({}, { __mode = "k" })        -- source step -> our copy
local ACCEPT = { A = true, a = true }
local function cell(inst, x, y) return inst .. ":" .. math.floor(x / CELL_YARDS) .. ":" .. math.floor(y / CELL_YARDS) end
local function grid(pool)
    local g = grids[pool]
    if g then return g end
    g = {}
    for _, u in ipairs(pool) do
        local s = u.q and u.steps[1]
        if s and ACCEPT[s.action] and s.coords and not s.zoneInherited then
            local ok, wx, wy, inst = pcall(NS.Router.StepWorld, s)
            if ok and wx then
                local k = cell(inst, wx, wy)
                local list = g[k]
                if not list then list = {} g[k] = list end
                list[#list + 1] = { u, s, wx, wy }
            end
        end
    end
    grids[pool] = g
    return g
end
-- the accept steps within GRAB_YARDS the character can take now, nearest first
function A.AcceptsHere(g)
    P = P or NS.Progress
    local _, _, _, inst, px, py = U.PlayerPos()
    if not px then return {} end
    local QA = NS.QuestAuto
    if QA and QA.QuestLog then
        local n, cap = QA.QuestLog()
        if cap and n >= cap then return {} end
    end
    local index = grid(A.AddLogQuests(A.Pool("Quests")))
    local found = {}
    local cx, cy = math.floor(px / CELL_YARDS), math.floor(py / CELL_YARDS)
    for i = cx - 1, cx + 1 do
        for j = cy - 1, cy + 1 do
            for _, e in ipairs(index[inst .. ":" .. i .. ":" .. j] or {}) do
                local d = math.sqrt((e[3] - px) ^ 2 + (e[4] - py) ^ 2)
                local u = e[1]
                if d <= A.GRAB_YARDS and not u.dead and not U.IsOnQuest(u.q) and not U.IsQuestComplete(u.q) then
                    local st = A.UnitState(u)
                    if type(st) == "table" and ACCEPT[st.action] and not P.OnOwnLog(st) and not P.IsDone(st) and A.Offer(u) then
                        local c = grabbed[st]
                        if not c or c.guide ~= g.id then
                            c = {}
                            for k, v in pairs(st) do c[k] = v end
                            c.guide, c.srcGuide, c.index, c._aw = g.id, st.guide, 0, nil
                            grabbed[st] = c
                        end
                        if not P.IsDone(c) then found[#found + 1] = { s = c, q = u.q, d = d } end
                    end
                end
            end
        end
    end
    table.sort(found, function(a, b) if a.d ~= b.d then return a.d < b.d end return a.q < b.q end)
    local out = {}
    for i = 1, math.min(#found, A.GRAB_MAX) do out[i] = found[i] end
    return out
end
-- `upcoming` with the quests to be had here, after what is at hand and before anything that leads away
function A.WithAccepts(upcoming)
    P = P or NS.Progress
    local g = P.guide
    if not (g and g.auto == "Quests") then return upcoming end
    local here = A.AcceptsHere(g)
    if #here == 0 then return upcoming end
    local _, _, _, pinst, pwx, pwy = U.PlayerPos()
    local have = {}
    for _, s in ipairs(upcoming) do if ACCEPT[s.action] and s.qid then have[s.qid[1]] = true end end
    local add = {}
    for _, e in ipairs(here) do if not have[e.q] then add[#add + 1] = e.s end end
    if #add == 0 then return upcoming end
    local out, placed = {}, false
    local function put() for _, s in ipairs(add) do out[#out + 1] = s end placed = true end
    for _, x in ipairs(upcoming) do
        if not placed then
            local ok, wx, wy, wi = pcall(NS.Router.StepWorld, x)
            if not (ok and wx and wi == pinst and math.sqrt((wx - pwx) ^ 2 + (wy - pwy) ^ 2) <= A.GRAB_YARDS) then put() end
        end
        out[#out + 1] = x
    end
    if not placed then put() end
    return out
end

local function yardsTo(s)
    local _, _, _, pinst, pwx, pwy = U.PlayerPos()
    if not (s and pwx) then return nil end
    local ok, wx, wy, wi = pcall(NS.Router.StepWorld, s)
    if ok and wx and wi == pinst then return math.sqrt((wx - pwx) ^ 2 + (wy - pwy) ^ 2) end
end
function A.NotePick()
    local map, _, _, inst, wx, wy = U.PlayerPos()
    A.pickedAt = wx and { map = map, inst = inst, x = wx, y = wy } or nil
    A.logChanged = nil
end
-- a quest just taken also wakes a route that had nothing left (A.gen is part of that memo)
if NS.RegisterEvent then NS:RegisterEvent("QUEST_ACCEPTED", function() A.logChanged, A.gen = true, A.gen + 1 end) end
local function unitForStep(u, step)
    if not step then return nil end
    if step.action == "h" or step.homeInn then return nil end
    local sq = step.qid and step.qid[1]
    if u and not u.batch then
        if (not u.q and not sq) or (u.q and sq == u.q) then return u end
        for _, s in ipairs(u.steps or {}) do if s == step or (step.key and s.key == step.key) then return u end end
    elseif u and u.batch then
        for _, b in ipairs(u.batch) do
            if sq and b.q == sq then return b end
            for _, s in ipairs(b.steps or {}) do if s == step or (step.key and s.key == step.key) then return b end end
        end
    end
    if sq then
        local cat = (u and u.cat) or (P and P.guide and P.guide.auto)
        if cat == "Quests" then
            local pool = A.AddLogQuests(A.Pool("Quests"))
            turnInStep((P and P.guide) or { id = autoId("Quests") }, 0)
            local idx = unitIndex[pool]
            if idx and idx[sq] then return idx[sq] end
        end
    end
    return nil
end
local function targetMatchesStep(name, step)
    local low = type(name) == "string" and name:match("^%s*(.-)%s*$"):lower() or ""
    if low == "" then return false end
    if step.target and tostring(step.target):lower():find(low, 1, true) then return true end
    local wanted = NS.Beacon and NS.Beacon.WantedNames and NS.Beacon.WantedNames()
    if wanted and wanted[low] then return true end
    return type(step.title) == "string" and step.title:lower():find(low, 1, true) ~= nil
end
if NS.RegisterEvent then
    NS:RegisterEvent("PLAYER_TARGET_CHANGED", function()
        P = P or NS.Progress
        local g = P and P.guide
        local step = P and P.current
        if not (g and g.auto and A.current and step and UnitExists and UnitExists("target")) then return end
        if UnitIsPlayer and UnitIsPlayer("target") then return end
        local isDead = UnitIsDead and UnitIsDead("target")
        local canAttack = UnitCanAttack and UnitCanAttack("player", "target")
        local enemy = canAttack or (isDead and UnitIsEnemy and UnitIsEnemy("player", "target"))
        if not enemy then return end
        local cls = UnitClassification and UnitClassification("target")
        local ul = UnitLevel and UnitLevel("target")
        local pl = U.PlayerLevel()
        local isElite = not isDead and (cls == "elite" or cls == "rareelite" or cls == "worldboss")
        local isRed = not isDead and (ul == -1 or (type(ul) == "number" and ul > 0 and pl > 0 and ul >= pl + 5))
        local wantEliteRed = (isElite and not A.GroupContentOn()) or (isElite and isRed)
        local isObj = step.action ~= "A" and step.action ~= "a" and step.action ~= "T" and step.action ~= "t"
        local trivialFn = _G.UnitIsTrivial
        local isGrey = isObj and A.XPOnly() and pl < levelCap()
            and ((type(trivialFn) == "function" and trivialFn("target"))
                or (type(ul) == "number" and ul > 0 and ul <= A.GreyMobLevel(pl)))
        if not (wantEliteRed or isGrey) then return end
        local name = UnitName and UnitName("target")
        if not targetMatchesStep(name, step) then return end
        local u = unitForStep(A.current, step)
        if not u then return end
        if u.q and U.IsOnQuest(u.q) then local _, complete = U.QuestLogState(u.q) if complete then return end end
        if wantEliteRed then
            if isElite then observedElite[u.key] = true end
            if isRed then observedRed[u.key] = (ul == -1 and 999 or ul) end
            local lvlTxt = (ul == -1) and "??" or tostring(ul or "?")
            NS:Print(("Skipped %s: %s is a level %s%s mob."):format(G.StepTitle(step), tostring(name), lvlTxt, isElite and " elite" or ""))
        elseif isGrey then
            observedGrey[u.key] = pl
            if u.q then observedGrey[u.q] = pl end
            NS:Print(("Skipped %s: %s is grey (level %s, XP quests only)."):format(G.StepTitle(step), tostring(name), tostring(ul or "?")))
        end
        A.Reconsider()
    end)
end
-- The player has moved: when they are away from where the pick was made, crossed into a new zone, or took quests,
-- pick again.  On a new zone (zoneChanged), bypass the repick cooldown, clear any stale loop plan from the old zone,
-- and switch immediately if the new zone has closer quests than an old-zone step.  Returns true when the pick changed.
function A.Follow(now, zoneChanged)
    P = P or NS.Progress
    local g = P.guide
    if not (g and g.auto == "Quests" and P.current) then return false end
    local map, _, _, inst, wx, wy = U.PlayerPos()
    if not wx then return false end
    local at = A.pickedAt
    local newZone = (zoneChanged == true) or (at and ((at.map and map and at.map ~= map) or at.inst ~= inst)) or false
    if not newZone and A.PlanOn() and A.look and #A.look.path > 0 then return false end
    now = now or (GetTime and GetTime()) or 0
    local away = at and (newZone or (at.x - wx) ^ 2 + (at.y - wy) ^ 2 >= A.REPICK_MOVED ^ 2)
    if not (away or A.logChanged or newZone) then
        if not at then A.NotePick() end
        return false
    end
    if not newZone and now - (A.lastRepick or -1e9) < A.REPICK_SECONDS then return false end
    -- Stay put when standing on the current step inside the same zone.
    local curStep = P.current
    local cur = yardsTo(curStep)
    local otherZone = curStep and curStep.zone and map and curStep.zone ~= map
    if cur and cur <= A.REPICK_KEEP and not (newZone and otherZone) then
        if newZone then A.NotePick() end
        return false
    end
    if newZone then
        A.look = nil
        exhausted[g.auto] = nil
    end
    A.lastRepick = now
    local all = A.AddLogQuests(A.Pool("Quests"))
    local pool = A.PickPool(all)
    local u, s = A.PickClosest(pool, pool ~= all and { keep = true } or nil)
    if not u and pool ~= all then
        pool = all
        u, s = A.PickClosest(all)
    end
    local d = u and yardsTo(s)
    local ratio = (newZone and otherZone) and 1.0 or 0.6
    if not d or (cur and d > cur * ratio) then
        if newZone and otherZone and u and s and not cur then
            -- old step had no world distance on this continent: switch to the reachable quest in the new zone
        else
            A.NotePick()
            return false
        end
    end
    if A.BatchOn() then u = A.MakeBatch(pool, u, s) end
    A.Load(u)
    A.NotePick()
    return true
end

-- Called immediately on ZONE_CHANGED_NEW_AREA (and when FollowPlayer detects a new map id).
function A.OnZoneChanged()
    P = P or NS.Progress
    local g = P and P.guide
    if not (g and g.auto == "Quests") then return false end
    local map, _, _, inst = U.PlayerPos()
    if not map then return false end
    local at = A.pickedAt
    if at and at.map == map and at.inst == inst then return false end
    A.look = nil
    exhausted[g.auto] = nil
    return A.Follow((GetTime and GetTime()) or 0, true)
end

-- ---------------------------------------------------------------------------
-- Go back to town now, or finish everything first?
-- ---------------------------------------------------------------------------
-- Owner, 2026-12-03: "mathematically advantageous to go back to town for quests vs finish all of them; most of the time
-- it is better to finish every single quest first".  Walking yards of the two plans (nearest-neighbour tour + 2-opt):
--   finish first:  here -> every open objective -> town,  plus a later round trip for the quests town has to give
--   go back now:   here -> town,  then every open objective AND the new ones in one round from town
-- Going back wins only when it saves clearly (RETURN_SAVES yards and RETURN_SHARE of the way).  With nothing new to
-- pick up it can never win (the extra leg to town is pure loss), so everything is finished first.
A.RETURN_SAVES, A.RETURN_SHARE, A.TOWN_YARDS, A.NEW_MAX = 300, 0.10, 250, 15
-- A choice to go back is kept until the saving falls below KEEP_GOING of what it took to make it, so walking does not
-- flip the arrow back and forth; and it is announced at most every SAY_EVERY seconds.
A.KEEP_GOING, A.SAY_EVERY = 0.5, 600
-- Hand-ins nearby are not passed by for work much farther off: field work this much farther than the nearest town
-- thing waits for it (owner, 2026-12-03: sent 1.2k yd away with quests to hand in close by).
A.FIELD_SLACK = 300
local function gap(a, b) return math.sqrt((a[1] - b[1]) ^ 2 + (a[2] - b[2]) ^ 2) end
-- length of a short round: start -> every point -> finish
function A.Tour(start, points, finish)
    if #points == 0 then return gap(start, finish) end
    local rest, path, cur = {}, { start }, start
    for i, p in ipairs(points) do rest[i] = p end
    while #rest > 0 do
        local bi, bd
        for i, p in ipairs(rest) do local d = gap(cur, p) if not bd or d < bd then bi, bd = i, d end end
        cur = table.remove(rest, bi)
        path[#path + 1] = cur
    end
    path[#path + 1] = finish
    local improved, passes = true, 0
    while improved and passes < 3 do
        improved, passes = false, passes + 1
        for i = 2, #path - 2 do
            for j = i + 1, #path - 1 do
                if gap(path[i - 1], path[j]) + gap(path[i], path[j + 1]) + 0.01 < gap(path[i - 1], path[i]) + gap(path[j], path[j + 1]) then
                    local a, b = i, j
                    while a < b do path[a], path[b] = path[b], path[a] a, b = a + 1, b - 1 end
                    improved = true
                end
            end
        end
    end
    local total = 0
    for i = 2, #path do total = total + gap(path[i - 1], path[i]) end
    return total
end

local followUps = setmetatable({}, { __mode = "k" })      -- pool -> { [prerequisite] = { unit, ... } }

-- Town: a capital city, or right by the home spot.  Work there is not "out here" (owner, 2026-12-03: still sent back
-- to Thunder Bluff for its quests while the ones outside were open).
A.CITY_MAPS = { [84] = true, [85] = true, [87] = true, [88] = true, [89] = true, [90] = true, [103] = true, [110] = true,
    [111] = true, [125] = true, [627] = true, [1453] = true, [1454] = true, [1455] = true, [1456] = true, [1457] = true,
    [1458] = true, [1670] = true, [1947] = true, [1954] = true, [1955] = true, [2112] = true, [2339] = true }
A.HOME_YARDS = 200
function A.IsTownStep(s, at, inst)
    if s and A.CITY_MAPS[s.zone] then return true end
    if not at then return false end
    local hx, hy, hi = NS.TravelGraph.HearthWorld()
    return hx ~= nil and hi == inst and math.sqrt((at[1] - hx) ^ 2 + (at[2] - hy) ^ 2) <= A.HOME_YARDS
end
-- while there are quests to do out here (and going back does not pay), the hearthstone is not suggested
function A.HoldHearth()
    local g = P and P.guide
    return g and g.auto == "Quests" and A.plan and not A.plan.goBack and #A.plan.field > 0 or false
end

-- { field = { unit... } (log quests with objectives open outside town), goBack, hub = {x,y}, saves = yards }
function A.TownTrips() return NS.db and NS.db.profile and NS.db.profile.townTrips == true or false end
function A.Plan(g)
    P = P or NS.Progress
    local _, _, _, inst, px, py = U.PlayerPos()
    local plan = { field = {}, goBack = true }
    if not px then A.going = nil return plan end
    local me = { px, py }
    if A.CITY_MAPS[(U.PlayerPos())] then A.going = nil return plan end      -- in town: do what is here
    local pool = A.AddLogQuests(A.Pool("Quests"))
    turnInStep(g, 0)                       -- builds the quest index
    local idx = unitIndex[pool]
    local fieldPts, ready, town = {}, {}, {}
    for _, q in ipairs(U.LogQuests()) do
        local _, complete = U.QuestLogState(q)
        if not A.IsQuestIgnored(q) and not (NS.Skip and NS.Skip.IsRemoved(q)) and not U.IsQuestComplete(q) and not otherDid({ q = q }) then
            if complete then
                local at = pointOf(turnInStep(g, q), inst)
                if at then ready[#ready + 1] = { q = q, at = at } end
            else
                local u = idx and idx[q]
                if u and A.Offer(u) and A.SafeUnit(u) then
                    local st = A.UnitState(u)
                    local at = type(st) == "table" and not TURNIN[st.action] and pointOf(st, inst)
                    if at and A.IsTownStep(st, at, inst) then town[#town + 1] = at
                    elseif at and A.SafeWay(st) then plan.field[#plan.field + 1] = u fieldPts[#fieldPts + 1] = at end
                end
            end
        end
    end
    if #fieldPts == 0 then A.going = nil return plan end          -- nothing left out here: go
    if #ready == 0 and #town == 0 then A.going, plan.goBack = nil, false return plan end
    -- town: where the nearest ready turn-in is, with the turn-ins around it
    local hub, hd
    for _, r in ipairs(ready) do local d = gap(me, r.at) if not hd or d < hd then hub, hd = r.at, d end end
    for _, at in ipairs(town) do local d = gap(me, at) if not hd or d < hd then hub, hd = at, d end end
    plan.hub = hub
    if hd <= A.TOWN_YARDS then A.going = nil return plan end      -- already there
    local fd
    for _, p in ipairs(fieldPts) do local d = gap(me, p) if not fd or d < fd then fd = d end end
    -- held once chosen until the field work is the nearer of the two again, so walking does not flip the arrow
    if fd and fd > hd + (A.nearTown and 0 or A.FIELD_SLACK) then A.nearTown, plan.goBack = true, true return plan end
    A.nearTown = nil
    -- Finish everything out here first (owner, 2026-12-03, three reports: "still telling me to go back to town when i
    -- have quests to do").  The travel comparison below runs only when town trips are switched on (/cr town on).
    if not A.TownTrips() then A.going, plan.goBack = nil, false return plan end
    -- what town has to give: quests offered around it, and the follow-ups of what is handed in there
    local after = followUps[pool]
    if not after then
        after = {}
        for _, u in ipairs(pool) do
            for _, p in ipairs(u.pre or {}) do
                local list = after[p]
                if not list then list = {} after[p] = list end
                list[#list + 1] = u
            end
        end
        followUps[pool] = after
    end
    local fresh, seen = {}, {}
    local function add(u)
        if #fresh >= A.NEW_MAX or seen[u] or not u.q or u.dead or U.IsOnQuest(u.q) or U.IsQuestComplete(u.q) then return end
        seen[u] = true
        if not (A.Offer(u) and A.SafeUnit(u)) then return end
        local giver = pointOf(u.steps[1], inst)
        if not giver or gap(giver, hub) > A.TOWN_YARDS then return end
        for _, s in ipairs(u.steps) do
            if not (ACCEPT[s.action] or TURNIN[s.action]) then
                local at = pointOf(s, inst)
                if at then fresh[#fresh + 1] = at end
                return
            end
        end
    end
    for _, r in ipairs(ready) do
        if gap(r.at, hub) <= A.TOWN_YARDS then for _, u in ipairs(after[r.q] or {}) do add(u) end end
    end
    local index = grid(pool)
    local cx, cy = math.floor(hub[1] / CELL_YARDS), math.floor(hub[2] / CELL_YARDS)
    for i = cx - 1, cx + 1 do
        for j = cy - 1, cy + 1 do
            for _, e in ipairs(index[inst .. ":" .. i .. ":" .. j] or {}) do
                local u = e[1]
                if not u.dead and not U.IsOnQuest(u.q) and not U.IsQuestComplete(u.q) then
                    local st = A.UnitState(u)
                    if type(st) == "table" and ACCEPT[st.action] then add(u) end
                end
            end
        end
    end
    if #fresh == 0 then A.going, plan.goBack = nil, false return plan end
    local both = {}
    for _, p in ipairs(fieldPts) do both[#both + 1] = p end
    for _, p in ipairs(fresh) do both[#both + 1] = p end
    local later = A.Tour(me, fieldPts, hub) + A.Tour(hub, fresh, hub)
    local now = gap(me, hub) + A.Tour(hub, both, hub)
    plan.saves = later - now
    local need = A.going and A.KEEP_GOING or 1
    plan.goBack = plan.saves >= A.RETURN_SAVES * need and plan.saves >= A.RETURN_SHARE * need * later
    A.going = plan.goBack
    return plan
end

-- ---------------------------------------------------------------------------
-- The next steps as one loop (Routing/StepOrder.lua SO.Route)
-- ---------------------------------------------------------------------------
-- Owner, 2026-12-11.  Every open step of the quests in the log within PLAN_AREA yards is on the loop, with its hand-in;
-- quests not taken yet join when they cost little extra walking.  Planned again whenever an objective, a quest or the
-- level changes, or the player heads off somewhere else; otherwise the loop is kept, so the arrow does not jump about.
-- Nothing near (a long haul): no loop, and the pick-the-closest route above handles the travel.
A.PLAN_AREA = 1500        -- yards: farther log work waits for the travel route
A.PLAN_REACH = 600        -- yards: quest givers this close may join
A.PLAN_NEW = 12           -- ...at most this many are weighed
A.PLAN_DETOUR = 300       -- extra yards a new quest may cost
A.PLAN_STRAY = 250        -- yards walked away from the first stop before planning again
function A.PlanOn() return not (NS.db and NS.db.profile and NS.db.profile.planAhead == false) end
function A.SetPlan(on)
    NS.db.profile.planAhead = on and true or false
    A.look = nil
    local Pr = NS.Progress
    if Pr and Pr.Refresh then Pr.Refresh() end
end

local copies = setmetatable({}, { __mode = "k" })         -- source step -> our copy
local function planCopy(g, s)
    if s.guide == g.id then return s end
    local c = copies[s]
    if not c or c.guide ~= g.id then
        c = {}
        for k, v in pairs(s) do c[k] = v end
        c.guide, c.srcGuide, c.index, c._aw = g.id, s.guide, 0, nil
        copies[s] = c
    end
    return c
end

local OBJ = { C = true, K = true, l = true }

-- still to do, as the game stands now
local function open(s)
    local q = s.qid and s.qid[1]
    if P.IsDone(s) then return false end
    if ACCEPT[s.action] then return not (q and (U.IsOnQuest(q) or U.IsQuestComplete(q))) end
    if q and (U.IsQuestComplete(q) or otherDid({ q = q })) then return false end
    if TURNIN[s.action] then return true end
    return not P.CheckStep(s)
end

A.StillOpen = open

local function spotFor(s, inst)
    if not (s and (s.coords or s.zone)) then return nil end
    local near = NS.Router.NearestCoord(s)
    local x, y, i
    if near then x, y, i = near.wx, near.wy, near.inst
    else
        local ok
        ok, x, y, i = pcall(NS.Router.StepWorld, s)
        if not ok or s._locSource == "zone" then return nil end
    end
    if x and i == inst then return x, y end
end

local function stop(chain, s, inst, rank, src)
    local x, y = spotFor(s, inst)
    if x then chain.stops[#chain.stops + 1] = { x = x, y = y, rank = rank, step = s, src = src } end
    return x
end

-- The objective and hand-in stops of a quest, from its route steps.  An objective with no place stays off the loop, and
-- so does the hand-in that waits for it.
local function questStops(g, u, q, inst, chain, taken)
    local hasObjective, placed, blind, turnin = false, 0, false, nil
    local seenPart = {}
    for _, s in ipairs(u and u.steps or {}) do
        if Cond.StepApplies(s) then
            if TURNIN[s.action] then turnin = turnin or s
            elseif not ACCEPT[s.action] then
                hasObjective = true
                local c = planCopy(g, s)
                if not (taken and not open(c)) then
                    local shown = P.Part(c)
                    local key = shown.partOf and shown.title or shown
                    if not seenPart[key] then
                        seenPart[key] = true
                        if stop(chain, shown, inst, OBJ[s.action] and 2 or 3, shown.partOf and c) then placed = placed + 1
                        else blind = true end
                    end
                end
            end
        end
    end
    if turnin then
        local c = planCopy(g, turnin)
        if taken and not hasObjective then
            -- the data has no objective step: the game's own marker says where the work is
            local stand = P.StandIn(c)
            if stand ~= c then
                if stop(chain, stand, inst, 2) then placed = placed + 1 else blind = true end
            end
        end
        -- an unfinished quest is handed in only after work that is on the loop (a finished one is planned as complete)
        if not blind and (not taken or placed > 0) then stop(chain, c, inst, 9) end
    end
end

local function planChains(g, inst, px, py)
    local pool = A.AddLogQuests(A.Pool("Quests"))
    turnInStep(g, 0)                       -- builds the quest index
    local idx = unitIndex[pool]
    local chains, near = {}, false
    local speed = NS.Speed and NS.Speed.Batch()      -- speed leveling: its group, wherever it lies on this continent
    local area = speed and math.huge or A.PLAN_AREA
    local function keep(chain)
        if #chain.stops == 0 then return end
        for _, st in ipairs(chain.stops) do
            if (st.x - px) ^ 2 + (st.y - py) ^ 2 <= area ^ 2 then
                chains[#chains + 1] = chain
                near = near or chain.must
                return
            end
        end
    end
    for _, q in ipairs(U.LogQuests()) do
        local _, complete = U.QuestLogState(q)
        local ignored = A.IsQuestIgnored(q) and not (complete and not A.IsHandInIgnored(q))
        if speed and not speed[q] and not complete then ignored = true end
        if not ignored and not (NS.Skip and NS.Skip.IsRemoved(q)) and not U.IsQuestComplete(q) and not otherDid({ q = q }) then
            local chain = { must = true, stops = {} }
            if complete then
                local s = turnInStep(g, q)
                if s and not P.IsDone(s) and A.SafeWay(s) then stop(chain, s, inst, 9) end
            else
                local u = idx and idx[q]
                if u and A.SafeUnit(u) then
                    questStops(g, u, q, inst, chain, true)
                    local first = chain.stops[1]
                    if first and not A.SafeWay(first.step) then chain.stops = {} end
                end
            end
            keep(chain)
        end
    end
    -- quests to be had around here
    local room, QA = 25, NS.QuestAuto
    if QA and QA.QuestLog then
        local n, cap = QA.QuestLog()
        if n and cap then room = cap - n end
    end
    if room > 0 then
        local index, found = grid(pool), {}
        local cx, cy = math.floor(px / CELL_YARDS), math.floor(py / CELL_YARDS)
        local k = speed and -1 or math.ceil(A.PLAN_REACH / CELL_YARDS)
        for q in pairs(speed or {}) do
            local u = idx and idx[q]
            if u and not u.dead and not U.IsOnQuest(q) and not U.IsQuestComplete(q) and not A.IsIgnored(u) then
                found[#found + 1] = { u = u, d = q }
            end
        end
        for i = cx - k, cx + k do
            for j = cy - k, cy + k do
                for _, e in ipairs(index[inst .. ":" .. i .. ":" .. j] or {}) do
                    local u = e[1]
                    local d = (e[3] - px) ^ 2 + (e[4] - py) ^ 2
                    if d <= A.PLAN_REACH ^ 2 and not u.dead and not U.IsOnQuest(u.q) and not U.IsQuestComplete(u.q)
                        and not A.IsIgnored(u) then
                        found[#found + 1] = { u = u, d = d }
                    end
                end
            end
        end
        table.sort(found, function(a, b) if a.d ~= b.d then return a.d < b.d end return a.u.q < b.u.q end)
        local taken = 0
        for _, e in ipairs(found) do
            local u = e.u
            local st = A.UnitState(u)
            if type(st) == "table" and ACCEPT[st.action] and not P.OnOwnLog(st) and A.Offer(u) and A.SafeUnit(u) and A.SafeWay(st) then
                local chain = { must = speed ~= nil, stops = {} }
                local accept = planCopy(g, st)
                if not P.IsDone(accept) and stop(chain, accept, inst, 1) then
                    questStops(g, u, u.q, inst, chain)
                    keep(chain)
                    taken = taken + 1
                    if taken >= (speed and room or A.PLAN_NEW) then break end
                end
            end
        end
    end
    return chains, near, room
end

-- what a change means "plan again": the log, its objectives, what is ignored or skipped, the level
local function planKey(g)
    -- memoKey: level, completed quests, account scope, the zone and every setting or ignore that changes the offer
    local parts = { g.id, memoKey(), tostring(NS.Speed and NS.Speed.Batch()) }
    for _, q in ipairs(U.LogQuests()) do
        local _, complete = U.QuestLogState(q)
        parts[#parts + 1] = q .. (complete and "+" or "") .. (A.IsQuestIgnored(q) and "i" or "") .. (A.IsHandInIgnored(q) and "h" or "")
        if not complete and C_QuestLog and C_QuestLog.GetQuestObjectives then
            local ok, objs = pcall(C_QuestLog.GetQuestObjectives, q)
            for _, o in ipairs(ok and type(objs) == "table" and objs or {}) do parts[#parts + 1] = o.finished and "1" or "0" end
        end
    end
    return table.concat(parts, ":")
end

-- the loop's open steps, first first; nil when there is none to follow
function A.LookAhead()
    P = P or NS.Progress
    local g = P.guide
    if not (A.PlanOn() and g and g.auto == "Quests" and NS.StepOrder and NS.StepOrder.Route) then A.look = nil return nil end
    local _, _, _, inst, px, py = U.PlayerPos()
    if not px then A.look = nil return nil end
    local look, key = A.look, planKey(g)
    local map = (U.PlayerPos())
    if look and (look.key ~= key or look.inst ~= inst or (map and look.map and look.map ~= map)) then look = nil end
    if look then
        local first = look.path[1]
        for _, st in ipairs(look.path) do
            -- anything on the loop got done: plan again from here.  A get-then-use quest changes what it asks for as the
            -- bags fill and empty.
            if not open(st.step) or (st.src and P.Part(st.src).title ~= st.step.title) then look = nil break end
        end
        if look and first and (px - look.x) ^ 2 + (py - look.y) ^ 2 > A.PLAN_STRAY ^ 2 then
            local was = math.sqrt((first.x - look.x) ^ 2 + (first.y - look.y) ^ 2)
            if math.sqrt((first.x - px) ^ 2 + (first.y - py) ^ 2) > was - A.PLAN_STRAY / 2 then look = nil end
        end
    end
    if not look then
        local chains, near, room = planChains(g, inst, px, py)
        local anything = near or #chains > 0
        local path = anything and NS.StepOrder.Route({ x = px, y = py }, chains, { detour = A.PLAN_DETOUR, room = room }) or {}
        local left = {}
        for _, st in ipairs(path) do if open(st.step) then left[#left + 1] = st end end
        look = { key = key, map = map, inst = inst, x = px, y = py, path = left }
        A.look = look
    end
    local out = {}
    for i, st in ipairs(look.path) do out[i] = st.step end
    if #out == 0 then return nil end
    return out
end

-- ---------------------------------------------------------------------------
-- "Set this as your home" when it pays
-- ---------------------------------------------------------------------------
-- Owner, 2026-12-03.  Offered only while standing at an inn of your faction (so it costs a few steps, no detour), when
-- at least HOME_WORK quests in the log are handed in around it, the current home is farther than HOME_FAR away, and
-- less of the log is handed in near the current home.  Done once the game says that inn is home; the forward arrow
-- declines it for this character.  The step goes after what is at hand and before leaving the inn.
A.HOME_AT, A.HOME_WORK, A.HOME_AROUND, A.HOME_FAR = 150, 3, 350, 600
local homeSteps = {}                                  -- [inn name] = step
local innSpots, innsFrom, innsFac                     -- built once per faction: { name, map, x, y, wx, wy, inst }
local function inns()
    local mine = NS.player and NS.player.faction
    if innSpots and innsFrom == NS.InnData and innsFac == mine then return innSpots end
    innSpots, innsFrom, innsFac = {}, NS.InnData, mine
    for name, d in pairs(NS.InnData or {}) do
        local f = NS.InnFaction and NS.InnFaction[name]
        local map = (not f or f == mine) and U.MapIDByName(d[1])
        if map then
            local wx, wy, inst = NS.HBD:GetWorldCoordinatesFromZone(d[2] / 100, d[3] / 100, map)
            if wx then innSpots[#innSpots + 1] = { name = name, map = map, x = d[2] / 100, y = d[3] / 100, wx = wx, wy = wy, inst = inst } end
        end
    end
    table.sort(innSpots, function(a, b) return a.name < b.name end)
    return innSpots
end
-- how many of the log's turn-ins lie within HOME_AROUND of a world point
local function turnInsAround(g, wx, wy, inst)
    local n = 0
    for _, q in ipairs(U.LogQuests()) do
        local s = turnInStep(g, q)
        if s and (s.coords or s.zone) then
            local ok, x, y, i = pcall(NS.Router.StepWorld, s)
            if ok and x and i == inst and s._locSource ~= "zone" and math.sqrt((x - wx) ^ 2 + (y - wy) ^ 2) <= A.HOME_AROUND then n = n + 1 end
        end
    end
    return n
end
function A.HomeStep()
    P = P or NS.Progress
    local g = P.guide
    if not (g and g.auto == "Quests" and GetBindLocation and NS.HBD) then return nil end
    local _, _, _, pinst, pwx, pwy = U.PlayerPos()
    if not pwx then return nil end
    local bind = GetBindLocation()
    for _, inn in ipairs(inns()) do
        if inn.inst == pinst and math.sqrt((inn.wx - pwx) ^ 2 + (inn.wy - pwy) ^ 2) <= A.HOME_AT and inn.name ~= bind then
            local hx, hy, hi = NS.TravelGraph.HearthWorld()
            if hx and hi == inn.inst and math.sqrt((hx - inn.wx) ^ 2 + (hy - inn.wy) ^ 2) <= A.HOME_FAR then return nil end
            local here = turnInsAround(g, inn.wx, inn.wy, inn.inst)
            if here < A.HOME_WORK or (hx and turnInsAround(g, hx, hy, hi) >= here) then return nil end
            local s = homeSteps[inn.name]
            if not s or s.guide ~= g.id then
                s = { action = "h", guide = g.id, index = 0, key = "home:" .. inn.name, homeInn = inn.name,
                    title = "Set " .. inn.name .. " as your home (talk to the innkeeper)",
                    coords = { { x = inn.x, y = inn.y } }, zone = inn.map, zoneName = U.MapName(inn.map) }
                homeSteps[inn.name] = s
            end
            if s.bindDone and hx and math.sqrt((hx - inn.wx) ^ 2 + (hy - inn.wy) ^ 2) > A.HOME_FAR
                and (not GetTime or GetTime() - (s.boundAt or 0) >= 5) then
                s.bindDone, s.boundAt = nil, nil
            end
            if P.IsDone(s) or s.bindDone or (A.Store().ignored[s.key] ~= nil) then return nil end
            return s
        end
    end
end
-- `upcoming` with the home step after what is at hand
function A.WithHome(upcoming)
    local s = A.HomeStep()
    if not s then return upcoming end
    local _, _, _, pinst, pwx, pwy = U.PlayerPos()
    local out, placed = {}, false
    for _, x in ipairs(upcoming) do
        if not placed then
            local ok, wx, wy, wi = pcall(NS.Router.StepWorld, x)
            local near = ok and wx and wi == pinst and math.sqrt((wx - pwx) ^ 2 + (wy - pwy) ^ 2) <= A.HOME_AT
            if not near then out[#out + 1] = s placed = true end
        end
        out[#out + 1] = x
    end
    if not placed then out[#out + 1] = s end
    return out
end

-- ---------------------------------------------------------------------------
-- The synthetic routes and the swap
-- ---------------------------------------------------------------------------
function A.Categories()
    local out = {}
    for _, cat in ipairs(A.ORDER) do
        local have = false
        if cat == "Legacy Points" then have = NS.isForever and A.HasType("Legacy Points")
        elseif cat == "Achievements" then have = A.HasType("Achievements")
        elseif cat == "Quests" or cat == "Items" then have = true
        else have = A.HasType(cat) end
        if have then out[#out + 1] = cat end
    end
    return out
end
function A.HasType(t)
    for _, id in ipairs(G.list) do local g = G.registry[id] if g and g.type == t and not g.empty then return true end end
    return false
end

local function ensureGuide(cat)
    local id = autoId(cat)
    local g = G.registry[id]
    if not g then
        g = { id = id, name = cat, type = cat, auto = cat, source = "CompletionRoute", author = "Completionist's Guide", steps = {} }
        G.registry[id] = g      -- not in G.list: the routes list never shows it
    end
    return g
end
for _, cat in ipairs(A.ORDER) do ensureGuide(cat) end

local function copySteps(u, g)
    local out = {}
    for _, s in ipairs(u.steps) do
        local c = {}
        for k, v in pairs(s) do c[k] = v end
        c.guide, c.index, c._aw = g.id, #out + 1, nil
        c.srcGuide = s.guide
        out[#out + 1] = c
    end
    return out
end

local function setUnit(g, u)
    A.current = u
    local steps = u and copySteps(u, g) or {}
    g.steps = steps
    g.unit = u
    if P.guide == g then
        P.steps, P.baseSteps = steps, steps
        P.cursor, P.prefilled, P.current, P.order = nil, nil, nil, nil
        if NS.StepOrder and NS.StepOrder.Reset then NS.StepOrder.Reset() end
    end
end

local exhausted = {}
-- "blocked" marks last one sitting; the Events route keeps its quests' marks with the Quests route's
local function clearBlocked(cat)
    for _, c in ipairs({ cat, cat == "Events" and "Quests" or nil }) do
        for k, v in pairs(doneSet(c)) do if v == "blocked" then doneSet(c)[k] = nil end end
    end
end
-- the "nothing left" message is said once per route start, not on every re-pick (it was spamming chat)
local said = {}
-- a skipped step was brought back (P.Unskip): offer its quest or unit again
function A.Unskipped()
    P = P or NS.Progress
    local g = P and P.guide
    if not (g and g.auto) then return end
    clearBlocked(g.auto)
    exhausted[g.auto] = nil
    A.gen = A.gen + 1
end

local function finishUnit(u, other)
    if not u then return end
    if u.batch then
        for _, b in ipairs(u.batch) do
            local bst, bother = A.UnitState(b)
            if bst == "done" then finishUnit(b, bother) end
        end
        A.gen = A.gen + 1
        return
    end
    -- (finished by skipping a step is not "done": Back or Start over must be able to bring it back)
    if not other then
        local marks, skipped = P.SkippedMarks and P.SkippedMarks(), false
        for _, s in ipairs(marks and u.steps or {}) do if s.key and marks[s.key] then skipped = true end end
        doneSet(u.cat)[u.key] = skipped and "blocked" or true
    end
    if u.q then A.Store().lastQuest = u.q end
    A.gen = A.gen + 1
    NS:Fire("AUTO_UNIT_DONE", u)
end

-- load a unit picked by A.Follow
function A.Load(u)
    P = P or NS.Progress
    if P.guide and P.guide.auto then setUnit(P.guide, u) end
end

-- The units a new pick chooses from: while work is open out here and going back does not pay, only the quests in the
-- log with objectives (nearby givers are still offered, A.WithAccepts)
function A.PickPool(pool)
    P = P or NS.Progress
    if not (P.guide and P.guide.auto == "Quests") then return pool end
    local plan = A.Plan(P.guide)
    A.plan = plan
    if not plan.goBack and #plan.field > 0 then return plan.field, true end
    return pool
end

-- Pick and load the next unit of the loaded category.  Called by Progress.Refresh when the loaded unit has no step.
-- Returns true when a unit with a step is loaded.
function A.Advance()
    P = P or NS.Progress
    local g = P.guide
    if not (g and g.auto) then return false end
    local cat = g.auto
    local memo = memoKey()
    if g.unit then
        local st, other = A.UnitState(g.unit)
        if st == "done" then finishUnit(g.unit, other) memo = nil end
    end
    if memo and exhausted[cat] == memo then return false end
    for _ = 1, 200 do
        local u, s, secs, counts
        if cat == "Dungeons" then u, s = nextDungeon()
        elseif cat == "Professions" then u, s = nextProfession(A.KindOf(cat))
        elseif cat == "Gold" or cat == "Pets" or (cat == "Events" and A.KindOf(cat) ~= "quest") then u, s = nextGuide(cat, A.KindOf(cat))
        else
            local pool = cat == "Events" and A.EventPool() or A.Pool(cat)
            if cat == "Quests" then pool = A.AddLogQuests(pool) end
            if cat == "Items" then u, s, secs, counts = A.PickClosestItems(pool)
            else
                local from = A.PickPool(pool)
                u, s, secs, counts = A.PickClosest(from, from ~= pool and { keep = true } or nil)
                if not u and from ~= pool then u, s, secs, counts = A.PickClosest(pool) end
                if u then pool = from end
            end
            if u and cat ~= "Items" and A.BatchOn() then u = A.MakeBatch(pool, u, s) end
        end
        A.lastCounts = counts
        if not u then
            setUnit(g, nil)
            -- speed leveling: the group is used up (or cannot be reached): the next one is on its way
            if cat == "Quests" and NS.Speed and NS.Speed.Stuck() then return false end
            exhausted[cat] = memoKey()
            local wait = counts and counts.blocked or 0
            if not said[cat] then
                said[cat] = true
                if cat == "Quests" then
                    local danger = counts and counts.danger or 0
                    NS:Print("No quests available: none at your level that you can reach without going through a zone too high for you"
                        .. (danger > 0 and (" (%d are in or past one)."):format(danger) or "."))
                else
                    local danger = counts and counts.danger or 0
                    NS:Print(("%s: nothing left you can do right now%s%s."):format(cat,
                        wait > 0 and (" (%d more open up with level or prerequisites)"):format(wait) or "",
                        danger > 0 and ("; %d are in or past a zone too high for you"):format(danger) or ""))
                end
            end
            if cat == "Quests" and A.XPOnly() and wait > 0 and not said[cat .. " xp"] then
                said[cat .. " xp"] = true
                NS:Print("Untick \"XP quests only\" in the guides window to include low level quests.")
            end
            return false
        end
        setUnit(g, u)
        P.inAuto = true
        local ok, err = pcall(P.Refresh)
        P.inAuto = nil
        if not ok then NS:Error("category guide: " .. tostring(err)) return false end
        if P.current then
            A.NotePick()
            NS:Fire("AUTO_UNIT", u, secs)
            return true
        end
        -- everything in it was already done (or not doable after all): note it and pick again
        local ust, uother = A.UnitState(u)
        if ust == "done" then finishUnit(u, uother)
        elseif u.batch then for _, b in ipairs(u.batch) do doneSet(b.cat or cat)[b.key] = "blocked" end A.gen = A.gen + 1
        else doneSet(u.cat or cat)[u.key] = "blocked" A.gen = A.gen + 1 end
    end
    return false
end

-- a setting that changes what is offered: drop the loaded pick and choose again
function A.Reconsider()
    P = P or NS.Progress
    local g = P and P.guide
    if not (g and g.auto) then return end
    A.look, P.pin = nil, nil
    for k in pairs(exhausted) do exhausted[k] = nil end
    clearBlocked(g.auto)
    A.current, g.unit = nil, nil
    A.Advance()
end

-- Start a category for this character (the routes list, /cr category, the login).
function A.IgnoreCurrent(step)
    P = P or NS.Progress
    local g = P and P.guide
    if not (g and g.auto) then return false end
    step = step or P.current
    if not step then return false end
    local cat = g.auto
    local st = A.Store()
    -- Skip on a pet route means another beast, not an empty route
    local passed = cat == "Pets" and NS.PetPick and NS.PetPick.Skip(A.KindOf(cat))
    if passed then
        exhausted[cat] = nil
        A.gen = A.gen + 1
        NS:Print(("Skipped %s: showing another. Choosing the route again brings it back."):format(passed))
        A.Reconsider()
        return true
    end
    if cat == "Dungeons" and st.dungeon then
        local dId = st.dungeon
        doneSet("Dungeons")[dId] = "ignored"
        st.dungeon = nil
        ignoreHistory[#ignoreHistory + 1] = { cat = cat, dungeon = dId, title = G.DisplayName(G.registry[dId] or { name = dId }) }
        exhausted[cat] = nil
        A.gen = A.gen + 1
        NS:Print("Ignored dungeon: " .. ignoreHistory[#ignoreHistory].title)
        A.Reconsider()
        return true
    end
    local u = unitForStep(A.current, step)
    local q = (u and u.q) or (step.qid and step.qid[1])
    local key = (u and u.key) or (q and ("q" .. q)) or (step.attItem and ("i" .. step.attItem)) or step.key
    if not key then return false end
    st.ignored[key] = cat
    if q then
        local _, complete = U.QuestLogState(q)
        st.ignoredQuests[q], st.ignoredHandIns[q] = cat, (U.IsOnQuest(q) and complete) and true or nil
    end
    local lbl = G.StepTitle(step)
    ignoreHistory[#ignoreHistory + 1] = { cat = cat, key = key, q = q, title = lbl }
    exhausted[cat] = nil
    A.gen = A.gen + 1
    NS:Print(("Ignored: %s (Next < Back restores it)"):format(lbl))
    A.Reconsider()
    return true
end
function A.UnignoreLast()
    P = P or NS.Progress
    local g = P and P.guide
    if not (g and g.auto and #ignoreHistory > 0) then return false end
    local e = ignoreHistory[#ignoreHistory]
    if e.cat ~= g.auto then return false end
    table.remove(ignoreHistory)
    local st = A.Store()
    if e.dungeon then
        doneSet("Dungeons")[e.dungeon] = nil
        st.dungeon = e.dungeon
    end
    if e.key then st.ignored[e.key] = nil end
    if e.q then st.ignoredQuests[e.q], st.ignoredHandIns[e.q] = nil, nil end
    exhausted[g.auto] = nil
    A.gen = A.gen + 1
    NS:Print(("Restored: %s"):format(tostring(e.title or e.key)))
    A.Reconsider()
    return true
end

function A.Start(cat, opts)
    P = P or NS.Progress
    cat = A.Canon(cat) or cat
    local known = false
    for _, c in ipairs(A.Categories()) do if c == cat then known = true end end
    if not known then NS:Error("No such category here: " .. tostring(cat)) return false end
    local field = KIND_FIELD[cat]
    local kind
    if field then
        kind = (type(opts) == "table" and opts[field]) or (type(opts) == "string" and opts) or nil
        local kinds, valid = A.KindsOf(cat), false
        for _, e in ipairs(kinds) do if e.id == kind then valid = true end end
        if not valid then
            local names = {}
            for _, e in ipairs(kinds) do names[#names + 1] = e.name end
            NS:Print(cat .. ": pick a kind" .. (#names > 0 and (" (" .. table.concat(names, ", ") .. ")") or "") .. " in the routes list.")
            return false
        end
    end
    local st = A.Store()
    st.cat = cat
    if field then st[field] = kind end
    -- choosing the Quests route itself ends speed leveling (NS.Speed.Start passes opts.speed)
    if NS.Speed and not (type(opts) == "table" and opts.speed) then NS.Speed.Stop() end
    -- blocked marks are only for one sitting: a new start looks at everything again
    clearBlocked(cat)
    exhausted[cat] = nil
    said[cat], said[cat .. " xp"] = nil, nil
    -- choosing a pet route again forgets what was skipped or ticked on it, so it is never empty (Core/PetPick.lua)
    if cat == "Pets" then
        st.petSkip = nil
        st.ignored["gpets:" .. kind] = nil
        doneSet(cat)["gpets:" .. kind] = nil
    end
    local g = ensureGuide(cat)
    setUnit(g, nil)
    return P.Load(g.id, { picked = true })
end

-- What the UI shows under the category name
function A.Describe(cat)
    if cat == "Events" then
        local k, name = A.KindOf(cat), nil
        for _, e in ipairs(A.KindsOf(cat)) do if e.id == k then name = e.name end end
        return (name and (name .. ": ") or "") .. (NS.Events and NS.Events.Describe() or "")
    end
    if cat == "Items" then
        local u = A.current
        local k = A.ItemKind and A.ItemKind()
        local kName
        if k then for _, e in ipairs(A.ITEM_KINDS) do if e.id == k then kName = e.name break end end end
        if u and u.item then return (kName and (kName .. ": ") or "now: ") .. A.ItemTitle(u.item, u.ckind):gsub("^Collect ", "") end
        if k then for _, e in ipairs(A.ITEM_KINDS) do if e.id == k then return e.desc end end end
        return "pick a kind below"
    end
    if cat == "Dungeons" then local d = A.Store().dungeon return d and G.registry[d] and ("now: " .. G.DisplayName(G.registry[d])) or "closest level-fitting dungeon" end
    if cat == "Professions" or cat == "Gold" or cat == "Pets" then
        local k = A.KindOf(cat)
        for _, e in ipairs(A.KindsOf(cat)) do
            if e.id == k then return e.name .. ": " .. e.desc end
        end
        return "pick a kind below"
    end
    return A.BatchOn() and "batch: nearby together" or "closest undone first"
end
function A.Active() local g = NS.Progress and NS.Progress.guide return g and g.auto or nil end
