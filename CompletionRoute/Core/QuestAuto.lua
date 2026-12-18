-- CompletionRoute :: Core/QuestAuto.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Auto accept and turn-in, limited to the guide's own quests (docs/QUEST_AUTO.md).  Off by default (autoAccept,
-- autoTurnin in the profile; Options > Auto quests; /cr auto).
--   * A quest is touched only when it belongs to a step of the active guide's LIVE WINDOW: Progress P.order, the next
--     routing.window + 5 pending steps that the guide frame and the arrow follow.  Never the rest of the guide.
--     Except the Quests route (it loads one step at a time): any quest the NPC has that passes its own filter (A.Offer)
--     is accepted, and any finished quest turned in (owner, 2026-12-02).
--   * Never a quest Core/Skip.lua dropped or locked, never a quest whose accept (or turn-in) step the player skipped,
--     and never while the pause key is held (autoModifier, Shift by default): holding it pauses the conversation with
--     that NPC, also for the dialogs that follow while it goes on (QA.PAUSE_GAP).
--   * Accept: not a quest that costs gold, not a daily / weekly / repeatable unless its window step is that daily (a "!"
--     step, or a Dailies or Daily Gold guide), not when the quest log is full (one chat line says so).
--   * Turn in: QUEST_PROGRESS completes only when IsQuestCompletable(); QUEST_COMPLETE takes the reward when there are
--     0 or 1 choices.  With more it stops and leaves the dialog open with one chat line, unless autoChooseReward is on
--     AND UI/ItemScore.lua finds a clear upgrade for this character.
--   * Only dialogs with a quest giver (or a quest started from an item): never a popup another addon or Blizzard opened
--     (the game's own auto-accepted and area offers, world quests, popup turn-ins without a quest giver).
--   * One action per dialog event.  A quest is picked from an NPC's list once per QA.MEMORY_S, so a quest that was
--     declined, or that the checks refused when its text came up, never loops.
-- The gossip and greeting APIs differ between clients; each call looks for the functions this client has (matrix in
-- docs/QUEST_AUTO.md).  Nothing here has run in a real client yet.
local ADDON, NS = ...
local U = NS.Util
local QA = {}
NS.QuestAuto = QA

QA.PAUSE_GAP = 10       -- seconds: a paused conversation stays paused while its dialogs keep coming at most this far apart
QA.MEMORY_S = 60        -- seconds: a quest picked or acted on at an NPC is not picked / acted on again within this time
QA.BUSY_S = 2           -- seconds: a repeated list event of the same NPC waits for the dialog to move on
QA.TURNIN_GRACE_S = 15  -- seconds: right after turning in a quest at a lone quest giver, its uncompleted offers follow
QA.LONE_MAX_OFFERS = 3  -- list offers above this mark a multi-quest hub rather than a lone quest giver
QA.RECENT = 20          -- decisions kept for /cr auto and /cr bug
QA.recent = {}
QA.KEYS = { "SHIFT", "CTRL", "ALT", "NONE" }
QA.KEY_LABEL = { SHIFT = "Shift", CTRL = "Ctrl", ALT = "Alt", NONE = "no key" }
local KEY_FN = { SHIFT = "IsShiftKeyDown", CTRL = "IsControlKeyDown", ALT = "IsAltKeyDown" }

local ACCEPT = { A = true, a = true, ["!"] = true }
local TURNIN = { T = true, t = true }

-- ---------------------------------------------------------------------------
-- Small helpers
-- ---------------------------------------------------------------------------
local function prof() return NS.db and NS.db.profile end
local function now() return GetTime and GetTime() or 0 end
-- call a client function that may not exist on this client (or may error): its results, or nothing
local function pass(ok, ...) if ok then return ... end return nil end
local function safe(fn, ...)
    if type(fn) ~= "function" then return nil end
    return pass(pcall(fn, ...))
end
local function api(name) return _G[name] end
local function posId(v) v = tonumber(v) return (v and v > 0) and v or nil end

local function note(evt, q, act, why, title)
    local r = QA.recent
    local e = { at = now(), evt = evt, q = q, act = act, why = why, title = title }
    r[#r + 1] = e
    if #r > QA.RECENT then table.remove(r, 1) end
    QA.last = e
    if NS.Debug then NS:Debug(("auto %s: %s %s%s"):format(evt, tostring(q or title or "-"), act or "left alone",
        why and (" (" .. why .. ")") or "")) end
    return act ~= nil
end

local hinted = {}
local function hint(key, text)
    local t = now()
    if hinted[key] and t - hinted[key] < QA.MEMORY_S then return end
    hinted[key] = t
    NS:Print(text)
end

-- quests picked / acted on recently: "kind:npc:quest" -> time
local acted, actedN = {}, 0
local function seen(key) local t = acted[key] return t ~= nil and now() - t < QA.MEMORY_S end
local function remember(key)
    if actedN > 200 then
        local t = now()
        for k, v in pairs(acted) do if t - v >= QA.MEMORY_S then acted[k] = nil actedN = actedN - 1 end end
    end
    if not acted[key] then actedN = actedN + 1 end
    acted[key] = now()
end

-- ---------------------------------------------------------------------------
-- Options
-- ---------------------------------------------------------------------------
-- Flight paths are guidance only (owner, 2026-12-10): the router shows the flight master with a circle and a still arrow,
-- and nothing is picked or flown for you.  The old automation stays in the code behind this switch (its tests turn it on).
QA.FLIGHT_AUTOMATION = false
function QA.Enabled(kind)
    local p = prof()
    if not p then return false end
    if kind == "accept" then return p.autoAccept and true or false end
    if kind == "turnin" then return p.autoTurnin and true or false end
    if kind == "bind" then return p.autoBind and true or false end
    if kind == "flight" then return QA.FLIGHT_AUTOMATION and p.autoFlight and true or false end
    return (p.autoAccept or p.autoTurnin or p.autoBind or p.autoFlight) and true or false
end
function QA.FlightOn()
    local p = prof()
    return (QA.FLIGHT_AUTOMATION and p and p.autoFlight) and true or false
end
function QA.SetFlight(on)
    local p = prof()
    if p then p.autoFlight = on and true or false end
end
function QA.Key()
    local k = prof() and prof().autoModifier
    if k == "NONE" or KEY_FN[k] then return k end
    return "SHIFT"
end
function QA.KeyDown()
    local fn = KEY_FN[QA.Key()]
    fn = fn and api(fn)
    return type(fn) == "function" and fn() and true or false
end

-- Holding the key on any dialog pauses the whole conversation with that quest giver: the dialogs that follow it (the
-- quest text after a gossip pick, the reward after the progress page) stay paused while they keep coming.
local pause = {}
function QA.Paused(guid)
    local t = now()
    guid = guid or "?"
    if QA.KeyDown() then pause.guid, pause.at = guid, t return true end
    if pause.guid == guid and t - pause.at <= QA.PAUSE_GAP then pause.at = t return true end
    pause.guid = nil
    return false
end

-- ---------------------------------------------------------------------------
-- The live window
-- ---------------------------------------------------------------------------
-- skip marks are stored by stable step key (Core/Guide.lua G.AssignKeys, docs/STEP_KEYS.md), not by author index
local byKeyCache = setmetatable({}, { __mode = "k" })
local function byKey(list)
    local m = byKeyCache[list]
    if not m then
        m = {}
        for _, s in ipairs(list) do if s.key then m[s.key] = s end end
        byKeyCache[list] = m
    end
    return m
end
local QUEST_GUIDE = { Quests = true, Storylines = true, Missions = true, Leveling = true, Dailies = true, Reputation = true }
local function isQuestGuide(g)
    if not g then return false end
    if g.auto then return g.auto == "Quests" end
    local G = NS.Guide
    local ty = (G and G.NormalizeType) and G.NormalizeType(g.type) or g.type
    return QUEST_GUIDE[ty] and true or false
end
local function dailyGuide(g)
    local G = NS.Guide
    local ty = (G and G.NormalizeType) and G.NormalizeType(g.type) or g.type
    return ty == "Dailies" or g.goldKind == "Daily Gold" or g.folder == "Daily Gold"
end
QA.DailyGuide = dailyGuide

-- Progress rebuilds its list a moment after a quest is accepted or turned in (its event throttle, 0.3 s).  A follow-up
-- quest the same NPC offers at once (its |PRE| is the quest just taken or handed in) must already count, so until that
-- refresh the window is read straight from Progress's pending steps: the same routing.window + 5 steps P.order holds
-- (the live reorder only permutes them), except that a step the refresh would tick (the accept of the quest just
-- taken) still holds a place.  That costs 0.06-0.34 ms; a full P.Refresh() here measured up to about 20 ms.
local stale = false

-- The quests of the live window:
--   quests[q] = { step = first window step of q, accept = its accept step, turnin = its turn-in step, daily = true when
--                 a window step of q is a daily step }
--   noAccept[q] / noTurnin[q]: the player skipped an accept / turn-in step of q in this guide (any position)
-- Quests Core/Skip.lua removed never enter it.  nil when no guide is loaded.
function QA.Window()
    local P = NS.Progress
    local g = P and P.guide
    if not g then return nil end
    local list = P.order
    if stale and P.Pending then
        local r = prof() and prof().routing
        local ok, pend = pcall(P.Pending, math.max(P.order and #P.order or 0, ((r and r.window) or 10) + 5))
        if ok and pend then list = pend end
    end
    if not list then return nil end
    local fresh = list ~= P.order       -- read straight from the pending steps, not Progress's own refresh
    local Sk = NS.Skip
    -- the Quests route is every quest worth doing, so any of them an NPC has is automated (owner, 2026-12-02); with
    -- one step loaded at a time, "the next steps" would leave the other quests of the same NPC waiting for a click.
    -- questGuide marks any questing route so turning in at a lone quest giver accepts its uncompleted offers too.
    local w = { quests = {}, noAccept = {}, noTurnin = {}, guide = g, n = 0, fresh = fresh, any = g.auto == "Quests", questGuide = isQuestGuide(g) }
    local dg = dailyGuide(g)
    -- follow-ups the NPC may already be offering: their prerequisite is taken but not yet turned in
    if P.Pending and NS.Cond then
        local r = prof() and prof().routing
        NS.Cond.preOnLog = true
        local ok, more = pcall(P.Pending, math.max(P.order and #P.order or 0, ((r and r.window) or 10) + 5))
        NS.Cond.preOnLog = nil
        if ok and more then
            local have, all = {}, {}
            for _, s in ipairs(list) do have[s] = true all[#all + 1] = s end
            for _, s in ipairs(more) do if not have[s] and ACCEPT[s.action] then all[#all + 1] = s end end
            list = all
        end
    end
    for _, s in ipairs(list) do
        s = s.standsFor or s
        if s.qid then
            for _, q in ipairs(s.qid) do
                if not (Sk and Sk.IsRemoved and Sk.IsRemoved(q)) then
                    local e = w.quests[q]
                    if not e then e = { step = s } w.quests[q] = e w.n = w.n + 1 end
                    if ACCEPT[s.action] and not e.accept then e.accept = s end
                    if TURNIN[s.action] and not e.turnin then e.turnin = s end
                    if dg or s.action == "!" then e.daily = true end
                end
            end
        end
    end
    local marks = P.SkippedMarks and P.SkippedMarks()
    if marks and next(marks) then
        local idx = byKey(P.baseSteps or P.steps or {})
        for k, on in pairs(marks) do
            local s = on and idx[k]
            if s and s.qid then
                for _, q in ipairs(s.qid) do
                    if ACCEPT[s.action] then w.noAccept[q] = true end
                    if TURNIN[s.action] then w.noTurnin[q] = true end
                end
            end
        end
    end
    return w
end

-- A dialog that gave no quest id: the window quest with exactly this title (the client's own name for it when the
-- client knows it, else the guide's).  Ambiguous or unknown -> nil.
local function norm(t) return t and (tostring(t):lower():gsub("[^%w]", "")) or "" end
function QA.QuestByTitle(w, title)
    local key = norm(title)
    if key == "" or not w then return nil end
    local found
    for q, e in pairs(w.quests) do
        local hit = norm(U.QuestTitle and U.QuestTitle(q)) == key or norm(e.step.title) == key
            or (e.accept and norm(e.accept.title) == key) or (e.turnin and norm(e.turnin.title) == key)
        if hit then
            if found and found ~= q then return nil end
            found = q
        end
    end
    return found
end

local function removedWhy(q)
    local Sk = NS.Skip
    if Sk and Sk.IsRemoved and Sk.IsRemoved(q) then return (Sk.IsRoot and Sk.IsRoot(q)) and "dropped" or "locked" end
    return nil
end

function QA.QuestLog()
    local R = NS.Router
    if R and R.QuestLog then
        local ok, n, cap = pcall(R.QuestLog)
        if ok then return n or 0, cap end
    end
    return 0, nil
end

local function isQuestRepeatable(q)
    if not q then return false end
    local CQ = type(C_QuestLog) == "table" and C_QuestLog or {}
    if safe(CQ.IsRepeatableQuest, q) then return true end
    local CI = api("C_QuestInfoSystem")
    local cls = (type(CI) == "table" and safe(CI.GetQuestClassification, q)) or safe(CQ.GetQuestClassification, q)
    local EC = type(Enum) == "table" and Enum.QuestClassification
    if cls ~= nil and type(EC) == "table" then
        if (EC.Recurring ~= nil and cls == EC.Recurring) or (EC.Calling ~= nil and cls == EC.Calling) then return true end
    end
    if NS.QuestRepeat and NS.QuestRepeat[q] then return true end
    return false
end

-- May this quest be accepted?  offer = what the dialog says about it: { daily, weekly, repeatable, money (copper), loneTurnIn }.
function QA.CanAccept(q, offer, w)
    if not QA.Enabled("accept") then return false, "off" end
    w = w or QA.Window()
    if not w then return false, "no route" end
    if not q then return false, "unknown quest" end
    local why = removedWhy(q)
    if why then return false, why end
    if U.IsQuestComplete(q) then return false, "already completed" end
    -- a skipped accept is not taken for the player, though the same quest giver is visited for the next one
    if NS.Progress and NS.Progress.SkippedAccept and NS.Progress.SkippedAccept(q) then return false, "step skipped" end
    offer = offer or {}
    local loneTurnIn = offer.loneTurnIn and w.questGuide and true or false
    local e = w.quests[q]
    if not e then
        if not (w.any or loneTurnIn) then return false, "not in window" end
        if NS.Account and NS.Account.Enabled() and NS.Account.OtherDidQuest and NS.Account.OtherDidQuest({ q }) then
            return false, "done by another character"
        end
        -- When turning in at a lone quest giver while on a quest guide, accept any uncompleted solo quests offered
        -- there (even if below xpOnly or outside +/- level), except holiday/event quests or explicitly skipped ones.
        if loneTurnIn then
            if NS.QuestEvent and NS.QuestEvent[q] and not (NS.Events and NS.Events.QuestLive and NS.Events.QuestLive(q)) then
                return false, "filtered out"
            end
        elseif not (NS.Auto and NS.Auto.Offer({ q = q, cat = "Quests" })) then
            return false, "filtered out"
        end
        e = {}
    end
    if w.noAccept[q] then return false, "step skipped" end
    if (tonumber(offer.money) or 0) > 0 then return false, "costs gold" end
    if offer.repeatable or isQuestRepeatable(q) then return false, "repeatable" end
    if (offer.daily or offer.weekly) and not e.daily then return false, "repeatable" end
    if not (NS.Auto and NS.Auto.GroupContentOn and NS.Auto.GroupContentOn())
        and (offer.group or (NS.Auto and NS.Auto.IsGroupQuest and NS.Auto.IsGroupQuest(q))) then
        return false, "group quest"
    end
    local n, cap = QA.QuestLog()
    if cap and n >= cap then return false, "log full" end
    return true
end

function QA.CanTurnIn(q, w)
    if not QA.Enabled("turnin") then return false, "off" end
    w = w or QA.Window()
    if not w then return false, "no route" end
    if not q then return false, "unknown quest" end
    local why = removedWhy(q)
    if why then return false, why end
    local e = w.quests[q]
    if not (e or w.any) then return false, "not in window" end
    if w.noTurnin[q] then return false, "step skipped" end
    if (isQuestRepeatable(q) or U.IsQuestComplete(q)) and not (e and e.daily) then return false, "repeatable" end
    return true
end

-- ---------------------------------------------------------------------------
-- Reading the quest giver
-- ---------------------------------------------------------------------------
local function npcGUID()
    local g = safe(api("UnitGUID"), "npc") or safe(api("UnitGUID"), "questnpc")
    if NS.Util.IsSecret(g) then return nil end   -- Retail hides NPC identity under combat restrictions
    return g
end

-- Daily or weekly by the client's own frequency constants (C_GossipInfo and the greeting frame use Enum.QuestFrequency
-- where it exists; the old gossip API used LE_QUEST_FREQUENCY_*).  QUEST_DETAIL's QuestIsDaily() decides in the end.
local function freqDaily(f)
    if type(f) ~= "number" then return false end
    local E = type(Enum) == "table" and Enum.QuestFrequency
    if type(E) == "table" and E.Daily ~= nil then
        return f == E.Daily or f == E.Weekly or (E.ResetByScheduler ~= nil and f == E.ResetByScheduler)
            or (E.Default ~= nil and f ~= E.Default)
    end
    if LE_QUEST_FREQUENCY_DAILY ~= nil then
        return f == LE_QUEST_FREQUENCY_DAILY or f == LE_QUEST_FREQUENCY_WEEKLY
            or (LE_QUEST_FREQUENCY_DEFAULT ~= nil and f ~= LE_QUEST_FREQUENCY_DEFAULT)
    end
    return false
end

-- Old gossip API (removed from every current client, see docs/QUEST_AUTO.md): flat values, one group per quest.
-- The group is 7 values for available quests and 6 for active ones, plus a quest id on builds that appended one.
local function groups(n, base, ...)
    local total = select("#", ...)
    if total == 0 then return {} end
    local v = { ... }
    local stride
    if n and n > 0 and total % n == 0 then stride = total / n end
    if not stride then
        for _, s in ipairs({ base + 1, base }) do
            if total % s == 0 then
                local ok = true
                for k = 1, total, s do if type(v[k]) ~= "string" then ok = false break end end
                if ok then stride = s break end
            end
        end
    end
    if not stride then return {} end
    local out = {}
    for k = 1, total, stride do
        local g = {}
        for j = 0, stride - 1 do g[j + 1] = v[k + j] end
        g.q = stride > base and posId(g[stride]) or nil
        out[#out + 1] = g
    end
    return out
end

-- The quest giver's lists, read through whichever API this client has.  { api =, active = { { q, title, complete, sel } },
-- available = { { q, title, daily, repeatable, ignored, sel } }, selectActive = fn, selectAvailable = fn } or nil.
function QA.ReadGossip()
    local C = C_GossipInfo
    if type(C) == "table" and C.GetAvailableQuests and C.GetActiveQuests and C.SelectAvailableQuest and C.SelectActiveQuest then
        local out = { api = "C_GossipInfo", active = {}, available = {}, selectActive = C.SelectActiveQuest, selectAvailable = C.SelectAvailableQuest }
        for _, i in ipairs(safe(C.GetActiveQuests) or {}) do
            out.active[#out.active + 1] = { q = posId(i.questID), title = i.title, complete = i.isComplete and true or false, sel = i.questID }
        end
        for _, i in ipairs(safe(C.GetAvailableQuests) or {}) do
            local q = posId(i.questID)
            out.available[#out.available + 1] = { q = q, title = i.title, daily = freqDaily(i.frequency),
                repeatable = (i.repeatable or i.isRepeatable or isQuestRepeatable(q)) and true or false,
                ignored = i.isIgnored and true or false, sel = i.questID }
        end
        return out
    end
    local getAv, getAc = api("GetGossipAvailableQuests"), api("GetGossipActiveQuests")
    local selAv, selAc = api("SelectGossipAvailableQuest"), api("SelectGossipActiveQuest")
    if getAv and getAc and selAv and selAc then
        local out = { api = "GetGossipAvailableQuests", active = {}, available = {}, selectActive = selAc, selectAvailable = selAv }
        for k, g in ipairs(groups(safe(api("GetNumGossipActiveQuests")), 6, safe(getAc))) do
            out.active[#out.active + 1] = { q = g.q, title = g[1], complete = (g[4] == true or g[4] == 1), sel = k }
        end
        for k, g in ipairs(groups(safe(api("GetNumGossipAvailableQuests")), 7, safe(getAv))) do
            out.available[#out.available + 1] = { q = g.q, title = g[1], daily = freqDaily(g[4]), repeatable = (g[5] == true or g[5] == 1),
                ignored = (g[7] == true or g[7] == 1), sel = k }
        end
        return out
    end
    return nil
end

-- QUEST_GREETING: a quest giver with several quests and no gossip text.  Quest ids come from GetAvailableQuestInfo's
-- 5th return and GetActiveQuestID where the client has them; otherwise the title is matched against the window.
function QA.ReadGreeting()
    local nAv, nAc = api("GetNumAvailableQuests"), api("GetNumActiveQuests")
    local selAv, selAc = api("SelectAvailableQuest"), api("SelectActiveQuest")
    if not (nAv and nAc and selAv and selAc) then return nil end
    local out = { api = "QUEST_GREETING", active = {}, available = {}, selectActive = selAc, selectAvailable = selAv }
    for i = 1, tonumber(safe(nAc)) or 0 do
        local title, complete = safe(api("GetActiveTitle"), i)
        local c = nil
        if complete ~= nil then c = (complete == true or complete == 1) end
        out.active[#out.active + 1] = { q = posId(safe(api("GetActiveQuestID"), i)), title = title, complete = c, sel = i }
    end
    for i = 1, tonumber(safe(nAv)) or 0 do
        local _, frequency, isRepeatable, _, q = safe(api("GetAvailableQuestInfo"), i)
        local qid = posId(q)
        out.available[#out.available + 1] = { q = qid, title = safe(api("GetAvailableTitle"), i), daily = freqDaily(frequency),
            repeatable = (isRepeatable == true or isRepeatable == 1 or isQuestRepeatable(qid)), sel = i }
    end
    return out
end

-- An active "set your home" step at the player's current innkeeper, or nil.
local function homeHere(s, P)
    if not (s and s.action == "h") or s.bindDone then return false end
    if P.IsDone and P.IsDone(s) then return false end
    if s.homeInn and GetBindLocation and U.SameInn(GetBindLocation(), s.homeInn) then return false end
    local map, _, _, pinst, pwx, pwy = U.PlayerPos()
    if pwx and NS.Router and NS.Router.StepWorld then
        local ok, tx, ty, ti = pcall(NS.Router.StepWorld, s)
        if ok and tx then
            return ti == pinst and math.sqrt((tx - pwx) ^ 2 + (ty - pwy) ^ 2) <= 250
        end
    end
    if s.homeInn and GetSubZoneText and U.SameInn(GetSubZoneText(), s.homeInn) then return true end
    if s == P.current and (not s.zone or map == s.zone) then return true end
    return false
end

function QA.ActiveHomeStep()
    local P = NS.Progress
    if not (P and P.guide) then return nil end
    if homeHere(P.current, P) then return P.current end
    if P.CurrentSteps then
        for _, e in ipairs(P.CurrentSteps() or {}) do
            if homeHere(e.step, P) then return e.step end
        end
    end
    for _, s in ipairs(P.order or {}) do
        if homeHere(s, P) then return s end
    end
    return nil
end

-- Find the innkeeper "Make this inn your home" gossip option: returns selectFn, label or nil.
local function isBinderOption(opt)
    if type(opt) ~= "table" then return false end
    if opt.icon == 132057 then return true end
    if type(opt.icon) == "string" and opt.icon:lower():find("bindergossipicon", 1, true) then return true end
    if type(opt.type) == "string" and opt.type:lower() == "binder" then return true end
    if type(opt.name) == "string" then
        local n = opt.name:lower()
        if n:find("make this inn your home", 1, true) or n:find("bind your hearthstone", 1, true) then return true end
    end
    return false
end

function QA.ReadBinder()
    local C = C_GossipInfo
    if type(C) == "table" and C.GetOptions and (C.SelectOption or C.SelectOptionByIndex) then
        for i, opt in ipairs(safe(C.GetOptions) or {}) do
            if isBinderOption(opt) then
                if opt.gossipOptionID and C.SelectOption then
                    local id = opt.gossipOptionID
                    return function() return C.SelectOption(id) end, opt.name
                elseif C.SelectOptionByIndex then
                    local idx = opt.orderIndex ~= nil and opt.orderIndex or i
                    return function() return C.SelectOptionByIndex(idx) end, opt.name
                end
            end
        end
    end
    local getOpts, selOpt = api("GetGossipOptions"), api("SelectGossipOption")
    if getOpts and selOpt then
        local opts = { safe(getOpts) }
        for k = 1, #opts, 2 do
            if type(opts[k + 1]) == "string" and opts[k + 1]:lower() == "binder" then
                local idx = (k + 1) / 2
                return function() return selOpt(idx) end, opts[k]
            end
        end
    end
    return nil
end

-- Find the flight master "Show me where I can fly" gossip option: returns selectFn, label or nil.
local function isTaxiOption(opt)
    if type(opt) ~= "table" then return false end
    if opt.icon == 132059 then return true end
    if type(opt.icon) == "string" and opt.icon:lower():find("taxigossipicon", 1, true) then return true end
    if type(opt.type) == "string" and opt.type:lower() == "taxi" then return true end
    if type(opt.name) == "string" then
        local n = opt.name:lower()
        if n:find("where i can fly", 1, true) or n:find("need a ride", 1, true) or n:find("need a flight", 1, true)
            or n:find("take a flight", 1, true) then
            return true
        end
    end
    return false
end

function QA.ReadTaxiGossip()
    local C = C_GossipInfo
    if type(C) == "table" and C.GetOptions and (C.SelectOption or C.SelectOptionByIndex) then
        for i, opt in ipairs(safe(C.GetOptions) or {}) do
            if isTaxiOption(opt) then
                if opt.gossipOptionID and C.SelectOption then
                    local id = opt.gossipOptionID
                    return function() return C.SelectOption(id) end, opt.name
                elseif C.SelectOptionByIndex then
                    local idx = opt.orderIndex ~= nil and opt.orderIndex or i
                    return function() return C.SelectOptionByIndex(idx) end, opt.name
                end
            end
        end
    end
    local getOpts, selOpt = api("GetGossipOptions"), api("SelectGossipOption")
    if getOpts and selOpt then
        local opts = { safe(getOpts) }
        for k = 1, #opts, 2 do
            if type(opts[k + 1]) == "string" and opts[k + 1]:lower() == "taxi" then
                local idx = (k + 1) / 2
                return function() return selOpt(idx) end, opts[k]
            end
        end
    end
    return nil
end

-- Ordered list of destination flight nodes the current route wants from right here (furthest connected hop first,
-- falling back to 1st hop when intermediate flights are not directly connected), plus `fromNode` when known.
function QA.WantedTaxiTargets()
    local P = NS.Progress
    local step = P and P.current
    if not (P and P.guide and step) then return {}, nil end
    if step.action == "f" then return {}, nil end   -- "Get the X flight path": learn only, do not fly away
    local explicit
    if step.action == "F" then
        local raw = step.target or (type(step.title) == "string" and (step.title:match("^[Ff]ly to%s+(.+)$") or step.title)) or nil
        if raw and raw ~= "" then
            local node = NS.TravelGraph and NS.TravelGraph.NodeByName and NS.TravelGraph.NodeByName(raw) or nil
            explicit = node or { name = raw }
        end
    end
    local _, _, _, pinst, pwx, pwy = U.PlayerPos()
    local path = NS.Router and NS.Router.CurrentPath and select(1, safe(NS.Router.CurrentPath, true))
    local legs = path and path.legs
    if legs and #legs > 0 then
        local startIdx
        if legs[1].mode == "taxi" then
            startIdx = 1
        elseif legs[1].mode == "walk" and (legs[1].dist or 0) <= 120 and legs[2] and legs[2].mode == "taxi" then
            startIdx = 2
        end
        if startIdx then
            local fromNode = legs[startIdx].from
            local nearHere = true
            if fromNode and pwx and fromNode.inst == pinst and fromNode.wx and fromNode.wy then
                nearHere = math.sqrt((fromNode.wx - pwx) ^ 2 + (fromNode.wy - pwy) ^ 2) <= 250
            elseif fromNode and pwx and fromNode.inst and fromNode.inst ~= pinst then
                nearHere = false
            end
            if nearHere then
                local chain = {}
                for i = startIdx, #legs do
                    if legs[i].mode ~= "taxi" or not legs[i].to then break end
                    for _, h in ipairs(legs[i].hops or {}) do chain[#chain + 1] = h end
                    chain[#chain + 1] = legs[i].to
                end
                local out = {}
                if explicit then out[#out + 1] = explicit end
                for i = #chain, 1, -1 do
                    if not explicit or chain[i] ~= explicit then out[#out + 1] = chain[i] end
                end
                if #out > 0 then return out, fromNode end
            end
        end
    end
    if explicit then return { explicit }, nil end
    return {}, nil
end

-- ---------------------------------------------------------------------------
-- Dialog handlers (each makes at most one call that changes anything)
-- ---------------------------------------------------------------------------
local offered = {}      -- q -> { daily, repeatable } as the list showed it (QUEST_DETAIL may not say "repeatable")
local busy = {}         -- the list event that last acted: { key, at }
local pendingBind       -- { guid, step, at } when GOSSIP_SHOW selected the innkeeper binder option
local listSeen = {}     -- npc guid -> { at, lone } when GOSSIP_SHOW/QUEST_GREETING showed a quest list
local completeNPC       -- { guid, at } of the quest giver on QUEST_PROGRESS / QUEST_COMPLETE
local lastTurnIn        -- { guid, at, lone } recorded on QUEST_COMPLETE turn-in or QUEST_TURNED_IN
local function clearBusy() busy.key = nil end
local function isBusy(key) return busy.key == key and now() - busy.at < QA.BUSY_S end
local function markBusy(key) busy.key, busy.at = key, now() end

local function recordList(guid, list)
    if not (guid and list) then return end
    listSeen[guid] = { at = now(), lone = #list.available <= QA.LONE_MAX_OFFERS }
end
local function recordTurnIn(guid)
    if not guid then return end
    local entry = listSeen[guid]
    local recent = entry and (now() - entry.at <= QA.TURNIN_GRACE_S) and entry or nil
    lastTurnIn = { guid = guid, at = now(), lone = (not recent) or recent.lone }
end
local function isLoneTurnIn(guid, list)
    if not (guid and lastTurnIn and lastTurnIn.guid == guid and lastTurnIn.lone and now() - lastTurnIn.at <= QA.TURNIN_GRACE_S) then
        return false
    end
    if list and #list.available > QA.LONE_MAX_OFFERS then return false end
    return true
end

-- A full quest log is said once per conversation (quest giver, or "item" for a quest started from an item), however
-- many window quests it keeps out: the list names the first and counts the rest, the quest text does not repeat it.
local function fullHint(guid, title, more)
    local n, cap = QA.QuestLog()
    hint("full:" .. tostring(guid or "item"), ("Auto accept: quest log full (%d/%d), %s%s not accepted."):format(n, cap or n,
        tostring(title), (more or 0) > 0 and (" and %d more"):format(more) or ""))
end

local function onList(evt, list, guid, w)
    -- turn-ins first: one may unlock the next accept at the same quest giver
    if QA.Enabled("turnin") then
        for _, e in ipairs(list.active) do
            local q = e.q or QA.QuestByTitle(w, e.title)
            local complete = e.complete
            if complete == nil and q then complete = select(2, U.QuestLogState(q)) and true or false end
            if complete then
                local ok, why = QA.CanTurnIn(q, w)
                local key = "pick:" .. guid .. ":" .. tostring(q or e.title)
                if ok and not seen(key) then
                    remember(key)
                    markBusy(evt .. ":" .. guid)
                    safe(list.selectActive, e.sel)
                    return note(evt, q, "pick turn-in", nil, e.title)
                end
                if not ok and why ~= "not in window" and why ~= "off" then note(evt, q, nil, why, e.title) end
            end
        end
    end
    if QA.Enabled("accept") then
        local loneTurn = isLoneTurnIn(npcGUID(), list)
        local full = {}     -- window quests a full log kept out: one chat line for all of them
        for _, e in ipairs(list.available) do
            local q = e.q or QA.QuestByTitle(w, e.title)
            if q then offered[q] = { daily = e.daily, repeatable = e.repeatable } end
            if not e.ignored then
                local ok, why = QA.CanAccept(q, { daily = e.daily, repeatable = e.repeatable, loneTurnIn = loneTurn }, w)
                local key = "pick:" .. guid .. ":" .. tostring(q or e.title)
                if ok and not seen(key) then
                    remember(key)
                    markBusy(evt .. ":" .. guid)
                    safe(list.selectAvailable, e.sel)
                    return note(evt, q, "pick accept", nil, e.title)
                end
                if why == "log full" then full[#full + 1] = e.title or tostring(q) end
                if not ok and why ~= "not in window" and why ~= "off" then note(evt, q, nil, why, e.title) end
            end
        end
        if #full > 0 then fullHint(guid, full[1], #full - 1) end
    end
    return false
end

local function tryBind(evt, guid, step)
    if not (step and QA.Enabled("bind")) then return false end
    if step.homeInn and GetBindLocation and U.SameInn(GetBindLocation(), step.homeInn) then step.bindDone = true end
    if step.bindDone then return false end
    local key = "bind:" .. guid
    if seen(key) then return false end
    local selectBind, label = QA.ReadBinder()
    if not selectBind then return false end
    remember(key)
    pendingBind = { guid = guid, step = step, at = now() }
    markBusy(evt .. ":" .. guid)
    safe(selectBind)
    return note(evt, nil, "pick bind", nil, step.homeInn or label or step.title)
end

local lastTaxiGossipAt = -1e9
local function wantsFlightLearnStep()
    local P = NS.Progress
    local step = P and P.current
    return (P and P.guide and step and step.action == "f") and true or false
end
local function tryTaxiGossip(evt, guid)
    if evt ~= "GOSSIP_SHOW" or not QA.Enabled("flight") then return false end
    if now() - lastTaxiGossipAt < 2 then return false end
    local selectTaxi, label = QA.ReadTaxiGossip()
    if not selectTaxi then return false end
    local targets = QA.WantedTaxiTargets()
    local learnOnly = (#targets == 0) and wantsFlightLearnStep()
    if #targets == 0 and not learnOnly then return false end
    lastTaxiGossipAt = now()
    markBusy(evt .. ":" .. guid)
    safe(selectTaxi)
    return note(evt, nil, "pick taxi", nil, (targets[1] and targets[1].name) or label)
end

function QA.OnList(evt)
    if not QA.Enabled() then return false end
    local guid = npcGUID() or "?"
    if QA.Paused(guid) then return note(evt, nil, nil, "paused") end
    if isBusy(evt .. ":" .. guid) then return note(evt, nil, nil, "busy") end
    local hStep = evt == "GOSSIP_SHOW" and QA.Enabled("bind") and QA.ActiveHomeStep() or nil
    if hStep and NS.Progress and NS.Progress.current == hStep and tryBind(evt, guid, hStep) then return true end
    local list
    if evt == "QUEST_GREETING" then list = QA.ReadGreeting() else list = QA.ReadGossip() end
    recordList(npcGUID(), list)
    local w = list and QA.Window() or nil
    if list and w and onList(evt, list, guid, w) then return true end
    if hStep and tryBind(evt, guid, hStep) then return true end
    if tryTaxiGossip(evt, guid) then return true end
    if not list then return note(evt, nil, nil, "no quest list API on this client") end
    if not w then return note(evt, nil, nil, "no route") end
    return note(evt, nil, nil, "nothing of the window here")
end

-- QUEST_DETAIL: the quest text of an offered quest.  Payload: questStartItemID (documented; may be nil).
function QA.OnDetail(evt, startItem)
    clearBusy()
    if not QA.Enabled("accept") then return false end
    local guid = npcGUID()
    if QA.Paused(guid) then return note(evt, nil, nil, "paused") end
    if safe(api("QuestGetAutoAccept")) then return note(evt, nil, nil, "accepted by the game") end
    if safe(api("QuestIsFromAreaTrigger")) then return note(evt, nil, nil, "area offer") end
    if not guid and not posId(startItem) then return note(evt, nil, nil, "no quest giver (popup)") end
    local w = QA.Window()
    local title = safe(api("GetTitleText"))
    local q = posId(safe(api("GetQuestID"))) or QA.QuestByTitle(w, title)
    local CQ = type(C_QuestLog) == "table" and C_QuestLog or {}
    if q and (safe(CQ.IsWorldQuest, q) or safe(CQ.IsQuestTask, q)) then return note(evt, q, nil, "world quest", title) end
    local seenOffer = q and offered[q] or {}
    local offer = { daily = safe(api("QuestIsDaily")) and true or seenOffer.daily,
                    weekly = safe(api("QuestIsWeekly")) and true or false,
                    repeatable = (safe(api("QuestIsRepeatable")) or isQuestRepeatable(q) or seenOffer.repeatable) and true or false,
                    group = (tonumber(safe(api("GetSuggestedGroupNum"))) or 0) > 1,
                    money = tonumber(safe(api("GetQuestMoneyToGet"))) or 0,
                    loneTurnIn = isLoneTurnIn(guid) }
    local ok, why = QA.CanAccept(q, offer, w)
    if not ok then
        if why == "log full" then
            fullHint(guid, title or tostring(q), 0)
        elseif why == "costs gold" then
            hint("gold:" .. tostring(q), ("Auto accept: %s costs %s; accept it yourself if you want it."):format(title or tostring(q), U.FmtMoney(offer.money)))
        end
        return note(evt, q, nil, why, title)
    end
    local key = "accept:" .. q
    if seen(key) then return note(evt, q, nil, "already accepted", title) end
    remember(key)
    safe(api("AcceptQuest"))
    return note(evt, q, "accept", nil, title)
end

local function turnInQuest(evt)
    local guid = npcGUID()
    if guid then completeNPC = { guid = guid, at = now() } end
    if QA.Paused(guid) then return nil, note(evt, nil, nil, "paused") end
    if not guid then return nil, note(evt, nil, nil, "no quest giver (popup)") end
    local w = QA.Window()
    local title = safe(api("GetTitleText"))
    local q = posId(safe(api("GetQuestID"))) or QA.QuestByTitle(w, title)
    local ok, why = QA.CanTurnIn(q, w)
    if not ok then return nil, note(evt, q, nil, why, title) end
    return q, title
end

-- QUEST_PROGRESS: the "do you have it?" page.  Complete only when the client says the quest can be completed.
function QA.OnProgress(evt)
    clearBusy()
    local g = npcGUID()
    if g then completeNPC = { guid = g, at = now() } end
    if not QA.Enabled("turnin") then return false end
    local q, title = turnInQuest(evt)
    if not q then return false end
    local money = tonumber(safe(api("GetQuestMoneyToGet"))) or 0
    if money > 0 then
        hint("pay:" .. q, ("Auto turn-in: %s costs %s; turn it in yourself."):format(title or tostring(q), U.FmtMoney(money)))
        return note(evt, q, nil, "costs gold", title)
    end
    if not safe(api("IsQuestCompletable")) then return note(evt, q, nil, "not completable", title) end
    local key = "progress:" .. q
    if seen(key) then return note(evt, q, nil, "already completed", title) end
    remember(key)
    safe(api("CompleteQuest"))
    return note(evt, q, "complete", nil, title)
end

-- QUEST_COMPLETE: the reward page.
function QA.OnComplete(evt)
    clearBusy()
    local g = npcGUID()
    if g then completeNPC = { guid = g, at = now() } end
    if not QA.Enabled("turnin") then return false end
    local q, title = turnInQuest(evt)
    if not q then return false end
    local key = "reward:" .. q
    if seen(key) then return note(evt, q, nil, "already turned in", title) end
    local n = tonumber(safe(api("GetNumQuestChoices"))) or 0
    if n > 1 then
        local why, reason = "reward choice", nil
        if prof().autoChooseReward and NS.ItemScore and NS.ItemScore.PickReward then
            local choices = {}
            for i = 1, n do
                local _, _, count, _, usable = safe(api("GetQuestItemInfo"), "choice", i)
                choices[i] = { link = safe(api("GetQuestItemLink"), "choice", i), usable = usable, count = count }
            end
            local pick, how, amount = NS.ItemScore.PickReward(choices)
            if pick then
                remember(key)
                recordTurnIn(npcGUID())
                safe(api("GetQuestReward"), pick)
                if how == "upgrade" and amount < 1 then
                    NS:Print(("Auto turn-in: took %s, an upgrade (same item level, better stats)."):format(tostring(choices[pick].link)))
                elseif how == "upgrade" then
                    NS:Print(("Auto turn-in: took %s, an upgrade (+%d item levels)."):format(tostring(choices[pick].link), amount))
                else
                    NS:Print(("Auto turn-in: no upgrade, took %s, worth the most to a vendor (%s)."):format(
                        tostring(choices[pick].link), U.FmtMoney and U.FmtMoney(amount) or tostring(amount)))
                end
                return note(evt, q, "turn in, reward " .. pick, nil, title)
            end
            reason = tostring(how)
            why = "reward choice: " .. reason
            -- the client is still loading the items: look again while this reward page is open
            QA.rewardTries = (QA.rewardTries == nil or QA.rewardTries.q ~= q) and { q = q, n = 0 } or QA.rewardTries
            if QA.rewardTries.n < 6 and NS.After then
                QA.rewardTries.n = QA.rewardTries.n + 1
                NS:After(0.5, function() if turnInQuest(evt) == q then QA.OnComplete(evt) end end)
                return note(evt, q, nil, why, title)
            end
        end
        -- the dialog stays open: one line says why nothing was clicked
        hint("choice:" .. q, ("Auto turn-in: choose your reward for %s (%d choices%s)."):format(title or tostring(q), n,
            reason and (", " .. reason) or ""))
        return note(evt, q, nil, why, title)
    end
    remember(key)
    recordTurnIn(npcGUID())
    -- the quest frame passes 0 when there is nothing to choose and 1 when the single choice is preselected
    safe(api("GetQuestReward"), n == 1 and 1 or 0)
    return note(evt, q, "turn in", nil, title)
end

-- QUEST_ACCEPT_CONFIRM: a party member started an escort quest.  Payload: name, questTitle (+ questID on newer builds).
function QA.OnConfirm(evt, _, title, q)
    if not QA.Enabled("accept") then return false end
    if QA.KeyDown() then return note(evt, nil, nil, "paused", title) end
    local w = QA.Window()
    q = posId(q) or QA.QuestByTitle(w, title)
    local ok, why = QA.CanAccept(q, nil, w)
    if not ok then return note(evt, q, nil, why, title) end
    local key = "escort:" .. q
    if seen(key) then return note(evt, q, nil, "already accepted", title) end
    remember(key)
    safe(api("ConfirmAcceptQuest"))
    safe(api("StaticPopup_Hide"), "QUEST_ACCEPT")
    return note(evt, q, "accept shared", nil, title)
end

-- Send what Blizzard's own Accept button sends (StaticPopupDialogs.CONFIRM_BINDER).  Current clients have no
-- ConfirmBinder(): calling it did nothing, and hiding the popup then left the innkeeper interaction open, so the
-- innkeeper could not be talked to again (owner, 2026-12-17).  false = nothing was sent: the popup stays for the player.
local function sendBind()
    local M = api("C_PlayerInteractionManager")
    local kind = Enum and Enum.PlayerInteractionType and Enum.PlayerInteractionType.Binder
    if type(M) == "table" and M.ConfirmationInteraction and M.ClearInteraction and kind then
        if not pcall(M.ConfirmationInteraction, kind) then return false end
        pcall(M.ClearInteraction, kind)
        return true
    end
    local old = api("ConfirmBinder")
    return type(old) == "function" and pcall(old) or false
end

-- CONFIRM_BINDER: the innkeeper confirmation popup to set your Hearthstone here.
function QA.OnConfirmBinder(evt, area)
    clearBusy()
    if not QA.Enabled("bind") then return false end
    local guid = npcGUID()
    if QA.Paused(guid) then return note(evt, nil, nil, "paused", area) end
    local step = QA.ActiveHomeStep()
    local fromUs = pendingBind and (now() - pendingBind.at <= 10)
        and (not guid or not pendingBind.guid or pendingBind.guid == "?" or pendingBind.guid == guid)
    if not (step or fromUs) then return note(evt, nil, nil, "not a home step", area) end
    local key = "confirmbind:" .. tostring(guid or area or "inn")
    if seen(key) then return note(evt, nil, nil, "already bound", area) end
    if not sendBind() then return note(evt, nil, nil, "confirm it yourself", area) end
    remember(key)
    -- we set the home point here: that step is done, so the innkeeper is not offered the bind again
    if pendingBind and pendingBind.step then pendingBind.step.bindDone = true end
    if step then step.bindDone = true end
    pendingBind = nil
    if NS.Progress and NS.Progress.Refresh then NS.Progress.Refresh() end
    safe(api("StaticPopup_Hide"), "CONFIRM_BINDER")
    if NS.After then NS:After(0, function() safe(api("StaticPopup_Hide"), "CONFIRM_BINDER") end) end
    return note(evt, nil, "confirm bind", nil, area or (step and (step.homeInn or step.title)))
end

-- TAXIMAP_OPENED: take the flight the router recommends (or an explicit F step) when Auto flight path is enabled.
local lastTaxiTakeAt = -1e9
local function taxiNameMatch(nodeName, destName)
    if type(nodeName) ~= "string" or type(destName) ~= "string" then return false end
    local a = nodeName:lower():match("^%s*(.-)%s*$")
    local b = destName:lower():match("^%s*(.-)%s*$")
    if a == "" or b == "" then return false end
    if a == b then return true end
    local aCity = a:match("^([^,]+)")
    local bCity = b:match("^([^,]+)")
    aCity = aCity and aCity:match("^%s*(.-)%s*$") or a
    bCity = bCity and bCity:match("^%s*(.-)%s*$") or b
    return aCity == bCity or a == bCity or b == aCity
end

function QA.OnTaxiMap(evt)
    clearBusy()
    if NS.TravelGraph and NS.TravelGraph.LearnTaxi then
        pcall(NS.TravelGraph.LearnTaxi, true, true)
    end
    if not QA.Enabled("flight") then return false end
    if InCombatLockdown and InCombatLockdown() then return false end
    if UnitOnTaxi and UnitOnTaxi("player") then return false end
    local guid = npcGUID()
    if QA.KeyDown() or (guid and QA.Paused(guid)) then return note(evt, nil, nil, "paused") end
    if now() - lastTaxiTakeAt < 2 then return false end
    local targets, fromNode = QA.WantedTaxiTargets()
    if #targets == 0 then return note(evt, nil, nil, "no flight needed") end
    local takeTaxi = api("TakeTaxiNode")
    if type(takeTaxi) ~= "function" then return false end
    local TG = NS.TravelGraph

    -- Retail FlightMapFrame / C_TaxiMap
    local pins
    local FMF = api("FlightMapFrame")
    if FMF and FMF.IsVisible and FMF:IsVisible() and FMF.pinPools and FMF.pinPools.FlightMap_FlightPointPinTemplate then
        pins = {}
        for pin in FMF.pinPools.FlightMap_FlightPointPinTemplate:EnumerateActive() do
            if pin.taxiNodeData then pins[#pins + 1] = pin.taxiNodeData end
        end
    end
    local CTM = api("C_TaxiMap")
    if (not pins or #pins == 0) and type(CTM) == "table" and CTM.GetAllTaxiNodes then
        local getTaxiMap = api("GetTaxiMapID")
        local taxiMapID = getTaxiMap and tonumber(safe(getTaxiMap)) or nil
        if taxiMapID and taxiMapID > 0 then
            local list = safe(CTM.GetAllTaxiNodes, taxiMapID)
            if type(list) == "table" and #list > 0 then pins = list end
        end
    end
    if pins and #pins > 0 then
        local reachable = (Enum and Enum.FlightPathState and Enum.FlightPathState.Reachable) or 1
        local current = (Enum and Enum.FlightPathState and Enum.FlightPathState.Current) or 0
        if fromNode and fromNode.taxiID then
            for _, d in ipairs(pins) do
                if d.state == current and d.nodeID and d.nodeID ~= fromNode.taxiID then
                    return note(evt, nil, nil, "wrong flight master", d.name)
                end
            end
        end
        for _, dest in ipairs(targets) do
            for _, d in ipairs(pins) do
                if d.state == reachable and d.slotIndex and ((dest.taxiID and d.nodeID == dest.taxiID) or taxiNameMatch(d.name, dest.name)) then
                    local cost = tonumber(safe(api("TaxiNodeCost"), d.slotIndex)) or 0
                    local money = tonumber(safe(api("GetMoney")))
                    if money and cost > money then
                        hint("taxicost:" .. tostring(d.name or dest.name), ("Auto flight: need %s to fly to %s."):format(U.FmtMoney(cost), tostring(d.name or dest.name)))
                        return note(evt, nil, nil, "not enough money", d.name or dest.name)
                    end
                    lastTaxiTakeAt = now()
                    safe(takeTaxi, d.slotIndex)
                    return note(evt, nil, "fly", nil, d.name or dest.name)
                end
            end
        end
    end

    -- Classic / Era / TBC / MoP / Forever TaxiFrame
    local numNodes, nodeType, nodeName = api("NumTaxiNodes"), api("TaxiNodeGetType"), api("TaxiNodeName")
    if numNodes and nodeType then
        local count = tonumber(safe(numNodes)) or 0
        if fromNode and fromNode.taxiID and TG and TG.NodeByName and nodeName then
            for i = 1, count do
                if safe(nodeType, i) == "CURRENT" then
                    local cur = TG.NodeByName(safe(nodeName, i))
                    if cur and cur.taxiID and cur.taxiID ~= fromNode.taxiID then
                        return note(evt, nil, nil, "wrong flight master", cur.name)
                    end
                end
            end
        end
        for _, dest in ipairs(targets) do
            for i = 1, count do
                if safe(nodeType, i) == "REACHABLE" then
                    local nm = nodeName and safe(nodeName, i) or nil
                    local mapped = (nm and TG and TG.NodeByName) and TG.NodeByName(nm) or nil
                    if (dest.taxiID and mapped and mapped.taxiID == dest.taxiID) or taxiNameMatch(nm, dest.name) then
                        local cost = tonumber(safe(api("TaxiNodeCost"), i)) or 0
                        local money = tonumber(safe(api("GetMoney")))
                        if money and cost > money then
                            hint("taxicost:" .. tostring(nm or dest.name), ("Auto flight: need %s to fly to %s."):format(U.FmtMoney(cost), tostring(nm or dest.name)))
                            return note(evt, nil, nil, "not enough money", nm or dest.name)
                        end
                        lastTaxiTakeAt = now()
                        safe(takeTaxi, i)
                        return note(evt, nil, "fly", nil, nm or dest.name)
                    end
                end
            end
        end
    end
    return note(evt, nil, nil, "destination not reachable", targets[1] and targets[1].name)
end

NS:RegisterEvent("GOSSIP_SHOW", function(evt) QA.OnList(evt) end)
NS:RegisterEvent("QUEST_GREETING", function(evt) QA.OnList(evt) end)
NS:RegisterEvent("QUEST_DETAIL", function(evt, item) QA.OnDetail(evt, item) end)
NS:RegisterEvent("QUEST_PROGRESS", function(evt) QA.OnProgress(evt) end)
NS:RegisterEvent("QUEST_COMPLETE", function(evt) QA.OnComplete(evt) end)
NS:RegisterEvent("QUEST_ACCEPT_CONFIRM", function(evt, who, title, q) QA.OnConfirm(evt, who, title, q) end)
NS:RegisterEvent("CONFIRM_BINDER", function(evt, area) QA.OnConfirmBinder(evt, area) end)
NS:RegisterEvent("TAXIMAP_OPENED", function(evt) QA.OnTaxiMap(evt) end)
for _, e in ipairs({ "GOSSIP_CLOSED", "QUEST_FINISHED" }) do NS:RegisterEvent(e, clearBusy) end
-- Batching (owner, 2026-12-09): a quest list with several quests offered at once.  After one is accepted or turned in,
-- the window can stay open with the rest of the list, and the client does not always send the list event again.  So
-- the open list is read once more, shortly after, for the next quest.  Capped per NPC visit, so it cannot loop: the
-- quest just taken is remembered (QA.MEMORY_S) and never picked twice.
local RECHECK_MAX = 8
local recheck = { guid = nil, n = 0, at = -1e9 }
local function recheckList()
    local QF, GF = _G.QuestFrame, _G.GossipFrame
    local evt
    if QF and QF.IsShown and QF:IsShown() then evt = "QUEST_GREETING"
    elseif GF and GF.IsShown and GF:IsShown() then evt = "GOSSIP_SHOW" end
    if not evt or not (C_Timer and C_Timer.After) then return end
    local g = npcGUID() or "?"
    if recheck.guid ~= g or now() - recheck.at > QA.MEMORY_S then recheck.guid, recheck.n = g, 0 end
    if recheck.n >= RECHECK_MAX then return end
    recheck.n, recheck.at = recheck.n + 1, now()
    C_Timer.After(0.5, function() clearBusy() QA.OnList(evt) end)
end
for _, e in ipairs({ "QUEST_ACCEPTED", "QUEST_TURNED_IN", "QUEST_REMOVED" }) do
    NS:RegisterEvent(e, function(evt)
        stale = true clearBusy()
        if evt == "QUEST_TURNED_IN" then
            local g = npcGUID() or (completeNPC and now() - completeNPC.at <= 30 and completeNPC.guid) or nil
            if g then recordTurnIn(g) end
        end
        if evt ~= "QUEST_REMOVED" then recheckList() end
    end)
end
NS:On("PROGRESS_REFRESHED", function() stale = false end)

-- ---------------------------------------------------------------------------
-- Abandon quests that no longer give XP (owner, 2026-12-03)
-- ---------------------------------------------------------------------------
-- Only with "Only quests that give XP" ticked AND this box ("Abandon no-XP quests", off by default).  "No XP" is the
-- same rule as that box: grey.  Abandoning cannot be undone, so anything that might still matter is kept.
local function logRows()
    local rows, header = {}, nil
    local C = C_QuestLog
    if C and C.GetNumQuestLogEntries and C.GetInfo then
        for i = 1, (safe(C.GetNumQuestLogEntries)) or 0 do
            local info = safe(C.GetInfo, i)
            if info and info.isHeader then header = info.title
            elseif info and not info.isHidden and info.questID then
                rows[#rows + 1] = { q = info.questID, index = i, title = info.title, header = header,
                    level = (info.level and info.level > 0) and info.level or info.difficultyLevel, group = info.suggestedGroup }
            end
        end
    elseif GetNumQuestLogEntries and GetQuestLogTitle then
        for i = 1, (GetNumQuestLogEntries()) or 0 do
            local title, level, group, isHeader, _, _, _, id = GetQuestLogTitle(i)
            if isHeader then header = title
            elseif id and id > 0 then rows[#rows + 1] = { q = id, index = i, title = title, header = header, level = level, group = group } end
        end
    end
    return rows
end

local function isGrey(playerLevel, questLevel)
    return questLevel and questLevel > 0 and playerLevel - questLevel > NS.Auto.GreenRange(playerLevel)
end

-- why a quest stays, or nil: it may be abandoned
function QA.KeepReason(row)
    local U = NS.Util
    local level, q = U.PlayerLevel(), row.q
    local cap = NS.Recommend and NS.Recommend.LevelCap and safe(NS.Recommend.LevelCap)
    if cap and level >= cap then return "at the level cap" end
    if not (row.level and row.level > 0) then return "level unknown" end
    if not isGrey(level, row.level) then return "still gives XP" end
    local _, complete = U.QuestLogState(q)
    if complete then return "ready to hand in" end
    if row.header and row.header == (safe(api("UnitClass"), "player")) then return "class quest" end
    for _, name in ipairs(NS.Professions and NS.Professions.NAMES or {}) do
        if row.header and row.header:lower() == name then return "profession quest" end
    end
    if NS.QuestReq and NS.QuestReq[q] then return "profession quest" end
    local tag = C_QuestLog and C_QuestLog.GetQuestTagInfo and safe(C_QuestLog.GetQuestTagInfo, q) or safe(api("GetQuestTagInfo"), q)
    if tag and tag ~= 0 then return "group, dungeon or special quest" end
    if row.group and row.group ~= 0 and row.group ~= 1 and row.group ~= "" then return "group quest" end
    local objs = C_QuestLog and C_QuestLog.GetQuestObjectives and safe(C_QuestLog.GetQuestObjectives, q)
    if type(objs) ~= "table" then return "objectives not loaded" end
    if NS.QuestRare and NS.QuestRare[q] then return "started by an item" end
    for _, u in ipairs(NS.Auto.Pool("Quests")) do
        if u.q == q then
            for _, s in ipairs(u.steps) do
                if s.class then return "class quest" end
                if (s.action == "A" or s.action == "a") and s.item then return "started by an item" end
            end
        end
    end
    for _, d in ipairs(NS.Skip and safe(NS.Skip.Dependents, q) or {}) do
        local data = NS.QuestLevel and NS.QuestLevel[d]
        local dl = data and ((data % 1000 > 0) and data % 1000 or math.floor(data / 1000))
        if not isGrey(level, dl) then return "leads to a quest that still gives XP" end
    end
    if C_QuestLog and C_QuestLog.CanAbandonQuest and safe(C_QuestLog.CanAbandonQuest, q) == false then return "cannot be abandoned" end
    return nil
end

function QA.GreyQuests()
    local out = {}
    for _, row in ipairs(logRows()) do
        if not QA.KeepReason(row) then out[#out + 1] = row end
    end
    return out
end

local dropping, dropRefused
function QA.AbandonOn()
    local p = prof()
    return (p and p.autoAbandonGrey and NS.Auto and NS.Auto.XPOnly()) and true or false
end
-- Abandon one; the quest log change that follows brings the next.
function QA.DropGrey()
    if dropRefused or not QA.AbandonOn() then return nil end
    if InCombatLockdown and InCombatLockdown() then return nil end
    for _, f in ipairs({ "QuestFrame", "GossipFrame" }) do
        if _G[f] and _G[f].IsShown and _G[f]:IsShown() then return nil end       -- not while talking to someone
    end
    local row = QA.GreyQuests()[1]
    if not row then return nil end
    local C = C_QuestLog
    dropping = true
    if C and C.SetSelectedQuest and C.SetAbandonQuest and C.AbandonQuest then
        local was = safe(C.GetSelectedQuest)
        pcall(C.SetSelectedQuest, row.q) pcall(C.SetAbandonQuest) pcall(C.AbandonQuest)
        if was and was > 0 and was ~= row.q then pcall(C.SetSelectedQuest, was) end
    elseif SelectQuestLogEntry and SetAbandonQuest and AbandonQuest then
        local was = GetQuestLogSelection and GetQuestLogSelection()
        pcall(SelectQuestLogEntry, row.index) pcall(SetAbandonQuest) pcall(AbandonQuest)
        if was and was > 0 then pcall(SelectQuestLogEntry, was) end
    else
        dropping = false
        return nil
    end
    dropping = false
    if dropRefused then return nil end
    note("abandon", row.q, "abandon", "no XP", row.title)
    NS:Print(("Abandoned %s (level %d): it no longer gives XP worth having. /cr abandon off stops this."):format(
        tostring(row.title or row.q), row.level))
    return row
end

local function dropSoon() if NS.Throttle then NS:Throttle("abandongrey", 3, function() QA.DropGrey() end) end end
local function turnOn()
    prof().autoAbandonGrey = true
    dropRefused = nil
    NS:Print("Abandon no-XP quests is on: grey quests you have not finished are abandoned. Class, profession, group, item and chain quests are kept.")
    dropSoon()
end
-- ticking the box with quests it would abandon at once asks first
function QA.SetAbandonGrey(on)
    if not on then prof().autoAbandonGrey = false NS:Print("Abandon no-XP quests is off.") return end
    local rows = QA.GreyQuests()
    if #rows == 0 or not (StaticPopupDialogs and StaticPopup_Show) then turnOn() return end
    local names = {}
    for i = 1, math.min(#rows, 8) do names[i] = tostring(rows[i].title or rows[i].q) end
    if #rows > 8 then names[#names + 1] = ("and %d more"):format(#rows - 8) end
    StaticPopupDialogs.COMPLETIONROUTE_ABANDON = {
        text = "These quests give no XP worth having and will be abandoned. This cannot be undone.\n\n%s",
        button1 = "Abandon them", button2 = "Cancel", OnAccept = turnOn, timeout = 0, whileDead = true, hideOnEscape = true,
        preferredIndex = 3,
        OnHide = function() if NS.GuideMenu and NS.GuideMenu.Refresh then pcall(NS.GuideMenu.Refresh) end end,
    }
    StaticPopup_Show("COMPLETIONROUTE_ABANDON", table.concat(names, "\n"))
end
for _, e in ipairs({ "PLAYER_LEVEL_UP", "QUEST_LOG_UPDATE", "QUEST_FINISHED", "PLAYER_REGEN_ENABLED" }) do
    NS:RegisterEvent(e, function() if QA.AbandonOn() then dropSoon() end end)
end
-- a client that will not let an add-on abandon says so: stop for the session
local function onRefused(_, addon)
    if dropping and not dropRefused then
        dropRefused = true
        NS:Print("This game version does not let add-ons abandon quests; that is off for this session.")
    end
end
NS:RegisterEvent("ADDON_ACTION_FORBIDDEN", onRefused)
NS:RegisterEvent("ADDON_ACTION_BLOCKED", onRefused)

-- ---------------------------------------------------------------------------
-- /cr auto, options and the bug report
-- ---------------------------------------------------------------------------
-- one switch for both (the guides window's tick box)
function QA.SetDialogue(on)
    local p = prof()
    p.autoAccept, p.autoTurnin = on and true or false, on and true or false
end
function QA.DialogueOn()
    local p = prof()
    return (p and p.autoAccept and p.autoTurnin) and true or false
end
-- asked for on 2026-12-02: turned on once for profiles that had it off; unticking it stays unticked
function QA.FirstRun()
    local p = prof()
    -- owner, 2026-12-03: reward picking built in (upgrade, else vendor value); on once, unticking it stays unticked
    if p and not p.rewardRuleAsked then p.rewardRuleAsked = true p.autoChooseReward = true end
    if p and not p.dialogueAsked then
        p.dialogueAsked = true
        QA.SetDialogue(true)
        NS:Print("Auto quest dialogue is on: quests are accepted and turned in as you talk. Hold " .. (QA.KEY_LABEL[QA.Key()] or "Shift")
            .. " to read one yourself, or untick it in the guides window.")
    end
end
NS:On("PLAYER_READY", QA.FirstRun)

local function onoff(v) return v and "|cff00ff00on|r" or "|cff888888off|r" end
function QA.PrintStatus()
    local p = prof()
    NS:Print(("Auto accept %s, auto turn in %s, choose reward %s, set home %s, flight path %s. Only quests in the guide's next steps; %s"):format(
        onoff(p.autoAccept), onoff(p.autoTurnin), onoff(p.autoChooseReward), onoff(p.autoBind), onoff(p.autoFlight),
        QA.Key() == "NONE" and "no pause key." or ("hold " .. QA.KEY_LABEL[QA.Key()] .. " to do a quest giver yourself.")))
    local e = QA.last
    if e then
        NS:Print(("Last: %s %s - %s"):format(e.evt, tostring(e.title or e.q or ""), e.act or ("left alone: " .. tostring(e.why))))
    end
end
local KEY_WORD = { shift = "SHIFT", ctrl = "CTRL", control = "CTRL", alt = "ALT", none = "NONE", off = "NONE" }
function QA.Command(rest)
    local p = prof()
    local w1, w2 = (rest or ""):lower():match("^%s*(%S*)%s*(%S*)")
    if w1 == "accept" then p.autoAccept = not p.autoAccept
    elseif w1 == "turnin" or w1 == "turn-in" then p.autoTurnin = not p.autoTurnin
    elseif w1 == "reward" then p.autoChooseReward = not p.autoChooseReward
    elseif w1 == "home" or w1 == "bind" then p.autoBind = not p.autoBind
    elseif w1 == "flight" or w1 == "taxi" then
        if QA.FLIGHT_AUTOMATION then p.autoFlight = not p.autoFlight end
        NS:Print("Flight paths are guidance only: a circle on the flight master and a still arrow. Nothing is picked for you.")
    elseif w1 == "on" then p.autoAccept, p.autoTurnin, p.autoBind, p.autoFlight = true, true, true, true
    elseif w1 == "off" then p.autoAccept, p.autoTurnin, p.autoBind, p.autoFlight = false, false, false, false
    elseif w1 == "key" then
        if not KEY_WORD[w2] then NS:Print("Usage: /cr auto key shift|ctrl|alt|none") return end
        p.autoModifier = KEY_WORD[w2]
    elseif w1 ~= "" and w1 ~= "status" then
        NS:Print("Usage: /cr auto [accept|turnin|reward|home|flight|on|off|key <shift|ctrl|alt|none>]")
        return
    end
    QA.PrintStatus()
end

-- for Core/BugReport.lua: settings and the last decisions, short
function QA.Snapshot()
    local p = prof() or {}
    local out = { accept = p.autoAccept and true or false, turnin = p.autoTurnin and true or false,
                  reward = p.autoChooseReward and true or false, bind = p.autoBind and true or false,
                  flight = p.autoFlight and true or false, key = QA.Key(), recent = {} }
    for i = math.max(1, #QA.recent - 7), #QA.recent do
        local e = QA.recent[i]
        out.recent[#out.recent + 1] = ("%s q=%s %s"):format(e.evt, tostring(e.q), e.act or ("no: " .. tostring(e.why)))
    end
    return out
end

-- for tools/test_quest_auto.lua: forget every conversation (memory, pause, busy, hints)
function QA.ResetState()
    acted, actedN, hinted, offered, listSeen = {}, 0, {}, {}, {}
    pause.guid, busy.key, pendingBind, completeNPC, lastTurnIn, stale = nil, nil, nil, nil, nil, false
    lastTaxiGossipAt, lastTaxiTakeAt = -1e9, -1e9
    QA.recent, QA.last = {}, nil
end
function QA.MarkStale() stale = true end
