-- CompletionRoute :: Core/Progress.lua
-- Tracks the active guide: which steps are done/skipped, auto-completion from game events,
-- and exposes the ordered list of upcoming steps (after the route optimizer has its say).
local ADDON, NS = ...
local U, Cond, G = NS.Util, NS.Cond, NS.Guide
local Sig = NS.StepSignal       -- Core/Guide.lua: what a step names (NPC, items) and which rule finishes it
local P = {}
NS.Progress = P

P.guide = nil        -- guide record
P.steps = nil        -- parsed steps (original order)
P.order = nil        -- array of step indices in display order (optimizer output)
P.current = nil      -- current step table
local dirty = true

-- Marks are sets keyed by the step's stable key, step.key (Core/Guide.lua "Stable step keys"; stored by
-- Core/Account.lua, which also migrates the author-index tables of earlier releases).  Without the account store (a
-- harness that does not load it) they live in the character file under the same names.
local function localSet(field, id)
    local c = NS.db.char
    c[field] = c[field] or {}
    c[field][id] = c[field][id] or {}
    return c[field][id]
end
local function charDone()
    if NS.Account and NS.Account.me then return NS.Account.Done(P.guide.id) end
    return localSet("stepDone", P.guide.id)
end
-- Steps the player manually stepped BACK to. Auto-completion must not immediately re-tick them,
-- otherwise the Back arrow looks like it does nothing (the quest is still complete in the game).
local function charReopened()
    if NS.Account and NS.Account.Reopened then return NS.Account.Reopened(P.guide.id) end
    return localSet("stepReopened", P.guide.id)
end
local function charSkipped()
    if NS.Account and NS.Account.me then return NS.Account.Skipped(P.guide.id) end
    return localSet("stepSkipped", P.guide.id)
end
-- The loaded guide's mark sets (read them, or write a step's key into them): done, skipped, reopened
function P.MarkSets()
    if not P.guide then return {}, {}, {} end
    return charDone(), charSkipped(), charReopened()
end
-- Open these steps of the loaded guide again, whatever was ticked or skipped, here or by another character
function P.Reopen(steps)
    if not P.guide then return end
    local d, s, r = P.MarkSets()
    for _, st in ipairs(steps or {}) do
        if st.key then d[st.key], s[st.key], r[st.key] = nil, nil, true end
    end
    P.cursor = nil
end
-- /cr marks: how the loaded guide's progress is stored, in words (for a beta report after a data update)
function P.MarksReport()
    if not (P.guide and P.steps) then return { "No guide loaded." } end
    local d, s, r = P.MarkSets()
    local have = {}
    for _, st in ipairs(P.baseSteps or P.steps) do if st.key then have[st.key] = true end end
    local function split(set)
        local n, gone = 0, 0
        for k in pairs(set) do if have[k] then n = n + 1 else gone = gone + 1 end end
        return n, gone
    end
    local nd, gd = split(d)
    local ns, gs = split(s)
    local nr = split(r)
    local out = { ("%s: %d done, %d skipped, %d stepped back to, stored by step key (version %d)."):format(P.guide.name or P.guide.id, nd, ns, nr,
        G.KEY_VERSION) }
    if gd + gs > 0 then
        out[#out + 1] = ("%d mark%s to steps this version of the guide no longer has; %s nowhere."):format(gd + gs,
            gd + gs == 1 and " belongs" or "s belong", gd + gs == 1 and "it counts" or "they count")
    end
    local meta = NS.Account and NS.Account.me and NS.Account.me.stepMeta and NS.Account.me.stepMeta[P.guide.id]
    if meta and meta.stale then
        out[#out + 1] = ("Not carried over from the previous release: %d mark%s. The guide has changed since they were made (it is shorter than they reach)."):format(
            meta.lost or 0, (meta.lost or 0) == 1 and "" or "s")
    elseif meta and (meta.mig or 0) > 0 then
        out[#out + 1] = ("Carried over from the previous release (by step position): %d mark%s%s."):format(meta.mig, meta.mig == 1 and "" or "s",
            (meta.lost or 0) > 0 and (", %d not carried (no matching step, or on a quest this character has not completed)"):format(meta.lost) or "")
    elseif meta and (meta.lost or 0) > 0 then
        out[#out + 1] = ("Not carried over from the previous release: %d mark%s (no matching step, or on a quest this character has not completed)."):format(
            meta.lost, meta.lost == 1 and "" or "s")
    elseif meta then
        out[#out + 1] = "No marks from the previous release for this guide."
    end
    out[#out + 1] = "Guide version (step key checksum): " .. tostring(G.GuideSum(P.guide.id))
    return out
end

-- ---------------------------------------------------------------------------
-- Recently used routes (the "Recent" section on top of the routes list, UI/GuideMenu.lua)
-- ---------------------------------------------------------------------------
-- CompletionRouteCharDB.recent[guide id] = { s = sequence number (larger = more recent), t = wall time, n = steps in
-- the route when it was last loaded }.  Written when the player picks a route and whenever a step of the loaded route
-- is finished; never by the chain walking through finished routes at login, and never by a bulk sweep.  The list is
-- built from this table alone (no guide is parsed for it), and it is in the character's saved variables, so it
-- survives /reload.  At most RECENT_KEEP records are kept; the list shows RECENT_SHOWN.
local RECENT_KEEP, RECENT_SHOWN = 30, 12
P.RECENT_SHOWN = RECENT_SHOWN
local function wallTime() if time then return time() end if os and os.time then return os.time() end return 0 end
local function recentStore()
    local c = NS.db.char
    if c.recent then return c.recent end
    local A = NS.Account
    -- the character's record is not open yet, or a bulk sweep has swapped it for an empty one: nothing to seed from,
    -- try again later
    if A and (not A.me or A.scratch) then return {} end
    c.recent, c.recentSeq = {}, 0
    -- First run of this feature: the routes this character already has finished steps in start the list, the ones
    -- with the most finished steps on top (when they were played is not known).
    local sets = A and A.me and A.me.stepDone
    if sets then
        local ids = {}
        for gid, set in pairs(sets) do
            local n = 0
            for _ in pairs(set) do n = n + 1 end
            if n > 0 and type(gid) == "string" then ids[#ids + 1] = { gid, n } end
        end
        table.sort(ids, function(a, b) if a[2] ~= b[2] then return a[2] < b[2] end return a[1] > b[1] end)
        for i = math.max(1, #ids - RECENT_KEEP + 1), #ids do
            c.recentSeq = c.recentSeq + 1
            c.recent[ids[i][1]] = { s = c.recentSeq, t = 0 }
        end
        -- the route that is loaded right now is the one in use: on top
        local cur = c.guide and c.recent[c.guide]
        if cur then c.recentSeq = c.recentSeq + 1 cur.s = c.recentSeq end
    end
    return c.recent
end
function P.TouchRecent(id, total)
    if not (NS.db and NS.db.char and id) then return end
    if NS.Account and NS.Account.scratch then return end
    local store = recentStore()
    local c = NS.db.char
    if store ~= c.recent then return end
    local r = store[id]
    -- already the newest record: nothing to write (every finished step of the route being played lands here)
    if r and r.s == c.recentSeq and (not total or total <= 0 or r.n == total) then return end
    if not r then r = {} store[id] = r end
    c.recentSeq = (c.recentSeq or 0) + 1
    r.s, r.t = c.recentSeq, wallTime()
    if total and total > 0 then r.n = total end
    -- keep the table small: drop the oldest records beyond RECENT_KEEP
    local count = 0
    for _ in pairs(store) do count = count + 1 end
    while count > RECENT_KEEP do
        local oldest, at
        for gid, rec in pairs(store) do if not at or (rec.s or 0) < at then oldest, at = gid, rec.s or 0 end end
        if not oldest then break end
        store[oldest] = nil
        count = count - 1
    end
end
-- Finished-step count of a route for this character without parsing it: its done and skipped marks (a circuit's
-- marks are wiped every lap, so its laps count as progress too)
local function markCount(id)
    local A = NS.Account
    local n = 0
    if A and A.me then
        for _, set in ipairs({ A.me.stepDone[id] or false, A.me.stepSkipped[id] or false }) do
            if set then for _ in pairs(set) do n = n + 1 end end
        end
    else
        local c = NS.db.char
        for _, f in ipairs({ "stepDone", "stepSkipped" }) do
            if c[f] and c[f][id] then for _ in pairs(c[f][id]) do n = n + 1 end end
        end
    end
    return n
end
P.MarkCount = markCount
-- Does this character have any mark in the route?  One table read, nothing counted (the list asks for every record).
local function hasMarks(id)
    local A = NS.Account
    if A and A.me then
        local d, s = A.me.stepDone[id], A.me.stepSkipped[id]
        return (d ~= nil and next(d) ~= nil) or (s ~= nil and next(s) ~= nil)
    end
    local c = NS.db.char
    for _, f in ipairs({ "stepDone", "stepSkipped" }) do
        if c[f] and c[f][id] and next(c[f][id]) ~= nil then return true end
    end
    return false
end
-- The routes this character has finished at least one step in, most recently used first: { { g = guide, total = } }.
-- Costs one pass over the saved records (at most RECENT_KEEP) and a sort of them: no guide is parsed and no mark is
-- counted, so the list opens as fast as it did without the section.  A record whose route is gone from this version
-- of the data is passed over (and ages out of the table).
function P.RecentList(limit)
    local out = {}
    if not (NS.db and NS.db.char) then return out end
    local store = recentStore()
    local rows = {}
    for id, rec in pairs(store) do
        local g = type(rec) == "table" and G.registry[id]
        if g and not g.empty and (hasMarks(id) or P.Lap(id) > 0) then rows[#rows + 1] = { g = g, total = rec.n, s = rec.s or 0 } end
    end
    table.sort(rows, function(a, b) if a.s ~= b.s then return a.s > b.s end return a.g.id < b.g.id end)
    for i = 1, math.min(limit or RECENT_SHOWN, #rows) do out[i] = rows[i] end
    return out
end
-- The saved record of one route (its step total when last loaded), for the list's progress column
function P.RecentRecord(id) local c = NS.db and NS.db.char return c and c.recent and c.recent[id] or nil end

-- The steps of guide g as a load reads them, before the access-chain prefix: a gold guide is folded into a circuit
-- first (Core/Farm.lua Circuitize; off with /cr farm circuit, or per guide with /cr farm uncircuit), then parsed.
-- P.Load and the import of old marks after login (Core/Account.lua A.StartImport) both read steps here, so the import
-- maps old marks onto the same list a load would.  quiet: no chat line about the fold.
function P.ReadSteps(g, quiet)
    if g.type == "Gold" and not g.loop and not g.noCircuit and NS.db.profile.farm and NS.db.profile.farm.circuitizeGold then
        local ok, res, n = pcall(NS.Farm and NS.Farm.Circuitize, g)
        if ok and res then
            if not quiet then NS:Print(("Gold guide folded into a %d-stop circuit - just follow it, nothing to click."):format(n)) end
        else g.noCircuit = true NS:Debug("circuitize " .. tostring(g.id) .. ": " .. tostring(res or n)) end
    end
    return G.Steps(g.id)
end

-- Load a route.  opts (optional):
--   picked  true = the player chose it (the routes list, Recent, /cr load, /cr switch), false = the chain walked into it.
--           Default: picked unless P.chainLoading is set (the chain and the login set it; every player-facing caller
--           calls P.Load(id) plain, so none of them has to pass anything).
-- A picked route goes to the top of Recent, ends a detour back to a parked route, and is HELD: if it has nothing left
-- to do when it loads, it stays loaded and the step window shows its end screen with Start over, instead of the chain
-- jumping at once to another route.  A route that runs out DURING play still chains on (the hold ends the moment the
-- route shows a step).  A held route is remembered (CompletionRouteCharDB.held), so the login holds it again.
function P.Load(id, opts)
    local g = G.registry[id]
    if not g then NS:Error("Unknown guide: " .. tostring(id)) return false end
    local picked
    if opts and opts.picked ~= nil then picked = opts.picked and true or false else picked = not P.chainLoading end
    -- the player picked this route: any detour back to a parked route is over
    if picked then NS.db.char.parkReturn = nil end
    P.guide = g
    P.pin = nil
    P.hold = (picked or NS.db.char.held == id) and id or nil
    -- which Load this is: a load nested in this one (the chain, from the refresh below) changes it
    P.loadSeq = (P.loadSeq or 0) + 1
    local seq = P.loadSeq
    -- a pet guide's step is written for the character as it is now, and an old tick does not close it (Core/PetPick.lua)
    local petKind = (g.petPick and g.petKind) or (g.auto == "Pets" and NS.Auto and NS.Auto.KindOf("Pets"))
    if petKind and NS.PetPick then
        if picked then NS.PetPick.Reset(petKind) end
        NS.PetPick.Prepare(petKind)
        if picked then P.Reopen(G.Steps("pets:" .. petKind)) end
    end
    P.steps = P.ReadSteps(g)
    P.finishedNotice = nil
    P.altInst = nil
    P.ResolveAlts()
    -- Behind a locked access chain (Siren Isle, Argus, Zereth Mortis...)? Put the unlock steps first, the way
    -- comprehensive zone guides open with the zone intro. Negative indices and "@chain/" step keys keep the guide's own apart.
    local prefix = NS.Access and NS.Access.PrefixFor(P.steps, id)
    if prefix and #prefix > 0 then
        local merged = {}
        for _, s in ipairs(prefix) do merged[#merged + 1] = s end
        for _, s in ipairs(P.steps) do merged[#merged + 1] = s end
        P.steps = merged
        NS:Print(("Access: %d steps to unlock %s first"):format(#prefix, prefix[1].accessTitle or "the area"))
    end
    -- progress of earlier releases is keyed by author index: carry it over to step keys, once per guide (Core/Account.lua)
    if NS.Account and NS.Account.me and NS.Account.Migrate then NS.Account.Migrate(id, P.steps, true) end
    -- Quests this character dropped (/cr skip, Core/Skip.lua) leave every guide: show the guide rebuilt without them.
    -- P.baseSteps keeps the guide's own list; progress stays keyed by step key either way.
    if NS.Replan then NS.Replan.Cancel() end
    P.baseSteps = P.steps
    P.xpCandidates = P.XPCandidates(P.steps)
    -- once per session: quest locks saved under other prerequisite data are worked out again (Core/Skip.lua)
    if NS.Skip and NS.Skip.CheckData then NS.Skip.CheckData() end
    local cut, key
    P.steps, cut, key = P.Rebuilt(P.baseSteps)
    NS.db.char.guide = id
    dirty = true
    P.cursor = nil
    P.prefilled = nil   -- the refresh below ticks every step the client already reports as done (P.Prefill)
    if NS.StepOrder and NS.StepOrder.Reset then NS.StepOrder.Reset() end
    NS:Print("Guide: " .. G.DisplayName(g) .. " (" .. #P.steps .. " steps, from " .. (g.source or "?") .. ")"
        .. ((cut or 0) > 0 and (", %d left out for skipped quests"):format(cut) or ""))
    -- Recent: a route the player picked goes to the top; one the chain walked into only keeps its step total current
    if picked then P.TouchRecent(id, #P.steps)
    else local rec = P.RecentRecord(id) if rec then rec.n = #P.steps end end
    P.fresh = true      -- the refresh below is the catch-up of a fresh load, not progress (see P.Refresh)
    P.Refresh()
    -- The refresh found this route finished and the chain loaded another one: that load fired GUIDE_LOADED for the
    -- route that is loaded now, and nothing below belongs to this one any more (so GUIDE_LOADED fires once, for the
    -- route that ends up loaded, not again for this one on the way out).
    if P.loadSeq ~= seq then return true end
    -- opened for the first time since quests were dropped from it: re-plan it once (the decision is saved)
    if (cut or 0) > 0 and P.guide == g and NS.Skip and not NS.Skip.HasPlan(g.id, key) then P.StartReplan(key) end
    if g.loop then
        if NS.Farm and NS.Farm.OnLoad then pcall(NS.Farm.OnLoad, g) end
        P.StartAtNearest()
    end
    NS:Fire("GUIDE_LOADED", g)
    return true
end

-- ---------------------------------------------------------------------------
-- Rebuilt guides (quest-level skips, Core/Skip.lua)
-- ---------------------------------------------------------------------------
-- The guide as this character sees it: its own steps minus every dropped or locked quest, in the re-planned order
-- saved for exactly that set (if any).  Returns list, steps left out, rebuild key.
function P.Rebuilt(base)
    local Sk = NS.Skip
    if not (Sk and base) or (P.guide and P.guide.loop) then return base, 0, nil end
    return Sk.Rebuild(base, P.guide and P.guide.id)
end

-- Rebuild the loaded guide after quests were dropped or brought back: same steps minus the removed quests, the current
-- step re-chosen by the route at once (the arrow follows), then a whole-guide re-plan in the background.
function P.Rebuild(noReplan)
    if not (P.guide and P.baseSteps) then return end
    local g, old = P.guide, P.steps
    if NS.Replan then NS.Replan.Cancel() end
    local list, cut, key = P.Rebuilt(P.baseSteps)
    P.steps = list
    P.cursor = nil
    P.prefilled = nil   -- steps a brought-back quest returns are ticked if the quest is already done
    dirty = true
    if NS.StepOrder and NS.StepOrder.Reset then NS.StepOrder.Reset() end
    if NS.Router and NS.Router.Invalidate then NS.Router.Invalidate() end
    -- the step set changed (a drop, or an unskip giving steps back): re-plan, unless this exact rebuild was decided before
    local changed = #old ~= #list
    if not changed then
        local was = {}
        for _, s in ipairs(old) do was[s] = true end
        for _, s in ipairs(list) do if not was[s] then changed = true break end end
    end
    NS:Fire("GUIDE_REBUILT", g, cut)
    P.Refresh()
    if not noReplan and changed and P.guide == g and P.steps == list and not (g.loop or (NS.Skip and NS.Skip.HasPlan(g.id, key))) then
        P.StartReplan(key or (NS.Skip and NS.Skip.PlanKey(P.baseSteps, nil, g.id)))
    end
end

-- Whole-guide travel-time re-plan (Routing/Replan.lua), time-sliced; the result is saved under the rebuild key so a
-- /reload shows the same order without re-planning.
function P.StartReplan(key)
    local RPn = NS.Replan
    if not (RPn and P.guide and P.steps and NS.Router) or P.guide.loop then return end
    -- a bulk sweep (/cr verifyall) loads every guide in a row: nothing to plan for
    if NS.Account and NS.Account.scratch then return end
    local g, list = P.guide, P.steps
    return RPn.Start({ guide = g.id, list = list, key = key, onDone = function(res)
        if not res then return end
        local Sk = NS.Skip
        local t = Sk and Sk.Store(true)
        if t and key then t.plans[g.id] = { k = key, o = res.accepted and Sk.EncodeOrder(res.list) or false } end
        if res.accepted and P.guide == g and P.steps == list then
            P.steps = res.list
            P.cursor = nil
            dirty = true
            -- the live window starts over from the new order; its kept travel costs (same steps) stay valid
            if NS.StepOrder then NS.StepOrder.plan = nil end
            NS:Debug(("re-plan: %s %.0fs -> %.0fs"):format(g.id, res.baseCost, res.newCost))
            P.Refresh()
        end
    end })
end

-- How many steps of the list on screen are ticked done (ticks of steps left out for skipped quests do not count)
function P.VisibleDone()
    if not (P.guide and P.steps) then return 0 end
    local d = charDone()
    local n = 0
    for _, s in ipairs(P.steps) do if d[s.key] then n = n + 1 end end
    return n
end

function P.OnOwnLog(step)
    for _, q in ipairs(step.qid or {}) do if U.IsOnQuest(q) then return true end end
    return false
end
function P.IsDone(step)
    local k = step.key
    if k == nil then return false end   -- not a parsed guide step
    if charReopened()[k] then return false end
    if charSkipped()[k] then return true end
    -- a stored tick on the turn-in of a quest still in the log is stale: nothing was handed in
    if charDone()[k] and not ((step.action == "T" or step.action == "t") and P.OnOwnLog(step)) then return true end
    -- opt-in: a step or quest another character already finished counts as done for this one, even if picked up
    if NS.Account and NS.Account.Enabled() and P.guide then
        if NS.Account.OtherDid(P.guide.id, k) then return true end
        -- quest IDs line up across guides; step keys only line up inside one guide
        if step.qid and NS.Account.OtherDidQuest(step.qid) then return true end
    end
    return false
end
function P.MarkDone(step, manual)
    if not (step and step.key) then return end
    charReopened()[step.key] = nil
    local turnin = step.action == "T" or step.action == "t"
    -- Complete / forward on a turn-in you have not handed in moves past it (a skip, so it does not come straight back)
    if manual and turnin and P.OnOwnLog(step) then charSkipped()[step.key] = true else charDone()[step.key] = true end
    if turnin and step.qid and NS.Account then
        -- never a quest still in the log: Complete / forward on its turn-in does not hand it in
        for _, q in ipairs(step.qid) do if not U.IsOnQuest(q) then NS.Account.RecordQuest(q) end end
    end
    dirty = true
    NS:Debug("done: " .. step.action .. " " .. step.title)
    -- manual = the forward arrow (or a menu click); wasCurrent = it was the step on screen (Core/Contribute.lua)
    NS:Fire("STEP_DONE", step, manual and true or false, step == P.current)
    if P.guide then P.TouchRecent(P.guide.id, P.steps and #P.steps) end
    P.Refresh()
end
function P.Skip(step) if step and step.key then charReopened()[step.key] = nil charSkipped()[step.key] = true dirty = true P.Refresh() end end
-- The loaded guide's per-step skip marks ([step key] = true, Core/Guide.lua G.AssignKeys), in the store the progress
-- scope reads (Core/QuestAuto.lua: a quest whose accept or turn-in step the player skipped is never done for them).
function P.SkippedMarks() if not P.guide then return nil end return charSkipped() end

-- ---------------------------------------------------------------------------
-- Skip one step
-- ---------------------------------------------------------------------------
-- Owner, 2026-12-17: "press skip and it should strike through the next step and move on to #2.  It shouldn't skip all
-- of the next steps."  Only the step itself is marked skipped.  The list on screen is held (P.pin) in the order it had,
-- the skipped line stays in it struck through, and the next number becomes current.  The hold ends, and the route is
-- planned afresh, as soon as something really gets done.  Dropping a whole quest is "Skip this quest" (Core/Skip.lua).
local ACCEPTS, TURNINS = { A = true, a = true, ["!"] = true }, { T = true, t = true }
P.STRUCK_SHOWN = 3
-- what was skipped in the loaded guide, oldest first: { key =, q =, kind = "accept" | "objective" | "turnin" }
local function skipList(create)
    local c, id = NS.db.char, P.guide and P.guide.id
    if not id then return nil end
    if create then
        c.skips = c.skips or {}
        c.skips[id] = c.skips[id] or {}
    end
    return c.skips and c.skips[id]
end
-- is there a live skip of this kind on quest q?  (a mark cleared by Start over or Back makes its record dead)
function P.SkippedKind(q, kind)
    local list = q and skipList()
    if not list then return false end
    local marks = charSkipped()
    for _, r in ipairs(list) do
        if r.q == q and r.kind == kind and marks[r.key] then return true end
    end
    return false
end
-- a quest whose accept was skipped and is not in the log: none of its other steps can be done
function P.SkippedAccept(q)
    return (P.SkippedKind(q, "accept") and not U.IsOnQuest(q) and not U.IsQuestComplete(q)) and true or false
end
-- A step that cannot be done because of a skipped one.  It is left out, not marked: accepting the quest, or finishing
-- the objective after all, brings it back.
function P.SkipBlocked(s)
    local q = s and s.qid and s.qid[1]
    if not q or not skipList() then return false end
    if P.SkippedAccept(q) then return true end
    if (TURNINS[s.action] or s.standsFor) and U.IsOnQuest(q) and P.SkippedKind(q, "objective") then
        local _, complete = U.QuestLogState(q)
        return not complete
    end
    return false
end
local function struck(s, marks)
    return ((s.key and marks[s.key]) or (s.partOf and s.partOf.key and marks[s.partOf.key])) and true or false
end
-- one line per step, whatever table carries it
local function sameStep(s) return tostring(s.qid and s.qid[1]) .. ":" .. tostring(s.action) .. ":" .. tostring(s.key or s.title) end
-- what counts as "something got done": the level, finished quests, the log and its finished objectives
local function doneState()
    local parts = { tostring(U.PlayerLevel()), tostring(NS.Account and NS.Account.questGen or 0) }
    for _, q in ipairs(U.LogQuests()) do
        local _, complete = U.QuestLogState(q)
        parts[#parts + 1] = q .. (complete and "+" or "")
        if not complete and C_QuestLog and C_QuestLog.GetQuestObjectives then
            local ok, objs = pcall(C_QuestLog.GetQuestObjectives, q)
            for _, o in ipairs(ok and type(objs) == "table" and objs or {}) do parts[#parts + 1] = o.finished and "1" or "0" end
        end
    end
    return table.concat(parts, ":")
end
local function stillOpen(s)
    if P.guide.auto and NS.Auto and NS.Auto.StillOpen then return NS.Auto.StillOpen(s) end
    return not P.IsDone(s)
end
local function pinned()
    local pin = P.pin
    return (pin and P.guide and pin.guide == P.guide.id) and pin or nil
end
-- `upcoming` (what P.Refresh worked out) without the skipped steps and what hangs on them, in the held order
function P.HoldList(upcoming, planned)
    if not skipList() then return upcoming, planned end
    local marks = charSkipped()
    local free = {}
    for _, s in ipairs(upcoming) do
        if not struck(s, marks) and not P.SkipBlocked(s) then free[#free + 1] = s end
    end
    local pin = pinned()
    if not pin or pin.state ~= doneState() then P.pin = nil return free, planned end
    local open, have = {}, {}
    for _, s in ipairs(pin.rows) do
        have[sameStep(s)] = true
        if not struck(s, marks) then
            if not stillOpen(s) then P.pin = nil return free, planned end     -- something got done: plan afresh
            if not P.SkipBlocked(s) then open[#open + 1] = s end
        end
    end
    -- what the new order adds follows the held steps
    for _, s in ipairs(free) do
        if not have[sameStep(s)] then
            have[sameStep(s)] = true
            if #open < P.PLAN_STEPS then pin.rows[#pin.rows + 1] = s end
            open[#open + 1] = s
        end
    end
    -- (nothing open here yet: the struck lines stay, and the next pick's steps follow them)
    return open, pin.planned
end
-- Skip `step` (the current one by default).  `how`, for a chosen guide, does the marking itself (Core/Skip.lua, which
-- may ask first or drop the whole quest instead: then nothing is held).
function P.SkipHere(step, how)
    step = step or P.current
    if not (P.guide and step and step.key) then return false end
    local before = pinned()
    local rows = before and before.rows
    if not rows then
        rows = {}
        for _, s in ipairs(P.order or {}) do
            if #rows >= P.PLAN_STEPS then break end
            if stillOpen(s) then rows[#rows + 1] = s end
        end
    end
    local listed = false
    for _, s in ipairs(rows) do if sameStep(s) == sameStep(step) then listed = true end end
    if not listed then rows[#rows + 1] = step end       -- a "can also be done here" line: struck at the end of the list
    P.pin = { guide = P.guide.id, rows = rows, state = doneState(), planned = (before and before.planned) or P.planned }
    local marked = (how and step.partOf) or step
    local list = skipList(true)
    list[#list + 1] = { key = marked.key, q = step.qid and step.qid[1],
        kind = ACCEPTS[step.action] and "accept" or TURNINS[step.action] and "turnin" or "objective" }
    if how then
        local record = list[#list]
        if how() ~= "step" then
            for i = #list, 1, -1 do if list[i] == record then table.remove(list, i) end end
            P.pin = nil
            P.Refresh()
        end
        return true
    end
    charReopened()[marked.key] = nil
    charSkipped()[marked.key] = true
    dirty = true
    P.cursor = nil
    P.Refresh()
    return true
end
function P.CanUnskip()
    local list = skipList()
    if not list then return false end
    local marks = charSkipped()
    for _, r in ipairs(list) do if marks[r.key] then return true end end
    return false
end
-- Bring back `step`, or the step skipped last
function P.Unskip(step)
    local list = skipList()
    if not list then return false end
    local marks = charSkipped()
    for i = #list, 1, -1 do
        local r = list[i]
        if not marks[r.key] then table.remove(list, i)
        elseif not step or r.key == step.key or (step.partOf and r.key == step.partOf.key) then
            table.remove(list, i)
            marks[r.key] = nil
            dirty = true
            P.cursor = nil
            if NS.Auto and NS.Auto.Unskipped then NS.Auto.Unskipped(r.q) end
            P.Refresh()
            return true
        end
    end
    return false
end
-- Back one step: reopen the newest done/skipped step that sits BEFORE the current one.  The look-ahead
-- auto-completer ticks steps up to 40 ahead, so "the highest done index" is often a future step; using it
-- made Back appear to do nothing.  Reopened steps are pinned (see charReopened) until ticked forward again.
function P.Undo()
    local d, s = charDone(), charSkipped()
    -- "before" = earlier in the displayed step list, which is not author order once a baked route order
    -- (Data/RouteOrder_<flavor>.lua) has permuted the guide; keys only identify the step.  A mark whose step is not on
    -- screen (left out of a guide rebuilt without skipped quests, Core/Skip.lua, or gone from the guide in a data
    -- update) is never reopened.
    local pos = {}
    for k, st in ipairs(P.steps or {}) do if st.key then pos[st.key] = k end end
    local cur = P.current and (P.current.partOf or P.current)
    cur = cur and (cur.standsFor or cur)
    local limit = cur and pos[cur.key] or math.huge
    local best, bestAt
    local function consider(key, below)
        local at = pos[key]
        if at and (not below or at < limit) and (not bestAt or at > bestAt) then best, bestAt = key, at end
    end
    for key in pairs(d) do consider(key, true) end
    for key in pairs(s) do consider(key, true) end
    if not best then   -- nothing before the current step: fall back to the newest done step anywhere
        for key in pairs(d) do consider(key, false) end
        for key in pairs(s) do consider(key, false) end
    end
    if not best then return end
    charReopened()[best] = true
    P.cursor = nil
    P.pin = nil
    -- the live plan does not know the reopened step: back to the baked order, where it is the earliest pending step
    if NS.StepOrder and NS.StepOrder.Reset then NS.StepOrder.Reset() end
    d[best] = nil s[best] = nil
    dirty = true
    P.Refresh()
end
-- Forward one step by hand (same as the arrow): tick the current step done.
function P.Forward() if P.current then P.MarkDone(P.current, true) end end
-- Quests a guide may leave out under "Only goals that give exp" (Core/AutoRoute.lua A.XPSkipped).  A quest that another
-- step of this guide needs first (a PRE) is kept, or the chain behind it would stop.
function P.XPCandidates(steps)
    local need, out = {}, {}
    for _, s in ipairs(steps or {}) do
        for _, q in ipairs(s.pre or {}) do need[q] = true end
    end
    for _, s in ipairs(steps or {}) do
        local q = s.qid and s.qid[1]
        if q and not need[q] then out[q] = true end
    end
    return out
end
-- Forget one guide's marks, the old index-keyed tables included (a reset must not come back after a downgrade)
local function clearMarks(id)
    if NS.Account and NS.Account.me then NS.Account.ClearMarks(id, true)
    else
        local c = NS.db.char
        for _, f in ipairs({ "stepDone", "stepSkipped", "stepReopened" }) do if c[f] then c[f][id] = nil end end
        if c.done then c.done[id] = {} end
        if c.skipped then c.skipped[id] = {} end
        if c.reopened then c.reopened[id] = {} end
    end
end
P.ClearMarks = clearMarks
-- /cr reset and Start over: forget the loaded route's marks for this character and go back to its first step.  What
-- the game itself reports as done (a finished quest, a reached skill, items in the bags) ticks again at once.
function P.Reset()
    if not P.guide then return end
    clearMarks(P.guide.id)
    if NS.db.char.skips then NS.db.char.skips[P.guide.id] = nil end
    P.pin = nil
    if P.guide.auto and NS.Auto and NS.Auto.ClearIgnored then NS.Auto.ClearIgnored(P.guide.auto) end
    if NS.db.char.parked then NS.db.char.parked[P.guide.id] = nil end
    -- what events left on the step tables (hearth bound, flight map seen, item held) is progress too: without this a
    -- "set hearth" step finished itself again the moment the route started over
    for _, st in ipairs(P.baseSteps or P.steps or {}) do
        st.bindDone, st.taxiDone, st.hadItem = nil, nil, nil
    end
    P.finishedNotice = nil
    dirty = true
    P.cursor = nil
    P.prefilled = nil
    if NS.StepOrder and NS.StepOrder.Reset then NS.StepOrder.Reset() end
    if NS.Router and NS.Router.Invalidate then NS.Router.Invalidate() end
    P.Refresh()
end
-- The Start over button (step window, its menus): P.Reset plus a line of chat.  Returns true when a route was reset.
function P.StartOver()
    if not P.guide then return false end
    local g = P.guide
    P.Reset()
    if P.guide == g then
        P.TouchRecent(g.id, P.steps and #P.steps)
        NS:Print(("Started over: %s. Steps the game reports as done tick again by themselves."):format(G.DisplayName(g)))
    end
    return true
end

-- ---------------------------------------------------------------------------
-- Auto-completion logic per action
-- ---------------------------------------------------------------------------
local function anyQuestDone(qids, fn)
    if not qids then return false end
    if qids.andor == "and" then for _, q in ipairs(qids) do if not fn(q) then return false end end return true end
    for _, q in ipairs(qids) do if fn(q) then return true end end
    return false
end
P.anyQuestDone = anyQuestDone

local function nearCoords(step, radius)
    if not step.coords or not step.zone then return false end
    local map, x, y = U.PlayerPos()
    if not map then return false end
    for _, c in ipairs(step.coords) do
        local d = U.ZoneDistance(map, x, y, step.zone, c.x, c.y)
        if d and d < (radius or 40) then return true end
    end
    return false
end
-- R step with alternatives ("Visit the bank": six banks): standing at ANY of them is having arrived, not only at the
-- one the engine chose as cheapest
local function nearAnyAlt(step, radius)
    local map, x, y = U.PlayerPos()
    if not map then return false end
    for _, a in ipairs(step.alts) do
        local d = U.ZoneDistance(map, x, y, a.map, a.x, a.y)
        if d and d < (radius or 30) then return true end
    end
    return false
end
local function inZone(step)
    if not step.zone then return false end
    local map = U.PlayerPos()
    if map == step.zone then return true end
    -- allow parent (e.g. city inside continent) equality
    local info = map and C_Map.GetMapInfo(map)
    return info and info.parentMapID == step.zone
end

-- SKILL|Cooking;75| reached?  An unknown skill (Core/Professions.lua returns nil) is never "reached".
function P.SkillMet(sk)
    local Prof = NS.Professions
    if not Prof then return false end
    local rank = Prof.Skill(sk.name, sk.tier)
    return rank ~= nil and rank >= sk.target
end

-- returns true if step is (now) complete or obsolete
-- The guide's objective numbers do not always follow the game's order, which sent the arrow to objectives already done
-- (owner, 2026-12-02).  So the objective is found by what the step names (target, "X slain", the looted item) first.
-- true: every objective naming it is finished; false: one is not; nil: none names it.
local function namedObjectives(q, step)
    local names = {}
    local function add(n) if n then n = n:lower():gsub("^%s+", ""):gsub("%s+$", "") if #n > 2 then names[#names + 1] = n end end end
    if step.target then for n in step.target:gmatch("[^;]+") do add(n) end end
    if step.note then add(step.note:match("^([^%.%(\n]-) slain")) end
    add(step.objName)
    for _, l in ipairs(step.loot or {}) do add(C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(l.id)) end
    local found = {}
    if not (C_QuestLog and C_QuestLog.GetQuestObjectives) then return found end
    local ok, objs = pcall(C_QuestLog.GetQuestObjectives, q)
    if not ok or type(objs) ~= "table" then return found end
    for _, o in ipairs(objs) do
        local text = tostring(o.text or ""):lower()
        for _, n in ipairs(names) do
            if text:find(n, 1, true) then found[#found + 1] = o break end
        end
    end
    return found, objs
end
local function objectiveByName(q, step)
    local found = namedObjectives(q, step)
    if #found == 0 then return nil end
    for _, o in ipairs(found) do if not o.finished then return false end end
    return true
end
-- The objective line a step stands for: named (the first unfinished one), else by number, else the only one.
function P.StepObjective(q, step)
    local found, objs = namedObjectives(q, step)
    for _, o in ipairs(found) do if not o.finished then return o end end
    if found[1] then return found[1] end
    return objs and (objs[tonumber(step.qo) or 0] or (#objs == 1 and objs[1])) or nil
end

-- Is the step something to kill?  A kill step; or an objective the game types as a creature ("monster"); or loot that
-- comes off a creature (NS.ObjKill from Data/ObjSpots_<flavor>.lua, or the step's own note).  UI/Beacon.lua shows
-- crossed bones over enemy nameplates when such a step is active.
function P.IsKillStep(s)
    if not s then return false end
    local a = s.action
    if a == "K" or s.partKill then return true end
    if s.partOf then return false end
    if not (a == "C" or a == "l") then return false end
    local note = s.note or ""
    if note:find("spawn of object", 1, true) then return false end
    local q = s.qid and s.qid[1]
    if q and U.IsOnQuest(q) then
        local ok, objs = pcall(C_QuestLog.GetQuestObjectives, q)
        local mine = P.StepObjective(q, s)
        local off = NS.ObjKill and NS.ObjKill[q]
        local matched = false
        for i, o in ipairs(ok and type(objs) == "table" and objs or {}) do
            if not o.finished and (not mine or o.text == mine.text) then
                matched = true
                if o.type == "monster" then return true end
                if o.type == "object" then return false end
                if o.type == "item" then
                    if (off and ("," .. off .. ","):find("," .. i .. ",", 1, true))
                        or note:find("spawn of npc", 1, true) or note:find("slain", 1, true) then
                        return true
                    end
                    return false
                end
            end
        end
        if matched then return false end
    end
    return note:find("slain", 1, true) ~= nil or (s.title or ""):find("^Kill ") ~= nil
end

-- Is this kill step for one specific NPC / unique target (count == 1) rather than hunting multiple quest mobs?
-- Specific NPC kills keep the directional guide arrow pointing at the spawn instead of switching to crossbones.
function P.IsSpecificKill(s)
    if not P.IsKillStep(s) then return false end
    if s.partOf then return false end
    local q = s.qid and s.qid[1]
    if q and U.IsOnQuest(q) then
        local ok, objs = pcall(C_QuestLog.GetQuestObjectives, q)
        local mine = P.StepObjective(q, s)
        for _, o in ipairs(ok and type(objs) == "table" and objs or {}) do
            if not o.finished and (not mine or o.text == mine.text) then
                if type(o.numRequired) == "number" and o.numRequired > 0 then
                    return o.numRequired == 1
                end
                local _, req = (o.text or ""):match("(%d+)%s*/%s*(%d+)")
                if req then return tonumber(req) == 1 end
            end
        end
    end
    local note = s.note or ""
    local title = s.title or ""
    local maxCount = 0
    for n in note:gmatch("%((%d+)%)") do
        local v = tonumber(n)
        if v and v > maxCount then maxCount = v end
    end
    if maxCount > 0 then return maxCount == 1 end
    if s.loot and #s.loot > 0 then
        local total = 0
        for _, l in ipairs(s.loot) do
            if (l.qty or 1) > 1 then return false end
            total = total + (l.qty or 1)
        end
        if total == 1 then return true end
    end
    local tNum = tonumber(title:match("^[Kk]ill%s+(%d+)%s+"))
    if tNum then return tNum == 1 end
    if s.action == "K" and title:find("^[Kk]ill%s+") then return true end
    return false
end

function P.CheckStep(step)
    -- Profession steps finish on what the character can do, whatever their action letter (either tag is enough)
    if step.skill and P.SkillMet(step.skill) then return true end
    if step.recipe and NS.Professions and NS.Professions.KnowsSpell(step.recipe) then return true end
    -- Items category: an AllTheThings item already collected (appearance learned, mount/pet/toy owned) is done
    if step.attUnit and NS.Auto and NS.Auto.ATTOwned and NS.Auto.ATTOwned(step.attUnit) then return true end
    local a = step.action
    if a == "A" or a == "a" or a == "!" then
        if step.qid and anyQuestDone(step.qid, function(q) return U.IsOnQuest(q) or U.IsQuestComplete(q) end) then return true end
    elseif a == "T" or a == "t" then
        if step.qid and anyQuestDone(step.qid, U.IsQuestComplete) then return true end
    elseif a == "C" or a == "K" or a == "l" then
        if step.qid then
            if anyQuestDone(step.qid, U.IsQuestComplete) then return true end
            -- on quest & objectives done
            local allon = true
            for _, q in ipairs(step.qid) do
                if U.IsOnQuest(q) then
                    local idx, complete = U.QuestLogState(q)
                    if complete then return true end
                    local named = objectiveByName(q, step)
                    if named ~= nil then
                        if named then return true end
                    elseif step.qo then
                        -- specific objective index e.g. "1" or "Kill x"
                        local oi = tonumber(step.qo)
                        if oi then local f, r, fin = U.QuestObjective(q, oi) if fin or (r and r > 0 and f >= r) then return true end end
                    else
                        if U.AllObjectivesDone(q) then return true end
                    end
                else allon = false end
            end
        end
        if step.loot and not step.qid then
            local ok = true
            for _, l in ipairs(step.loot) do if U.ItemCount(l.id) < l.qty then ok = false end end
            if ok then return true end
        end
    elseif a == "G" then
        -- farm waypoint: nothing to click, you complete it by standing there
        if step.coords then if nearCoords(step, step.radius or (NS.db.profile.farm and NS.db.profile.farm.radius) or 40) then return true end
        elseif inZone(step) then return true end
    elseif a == "R" then
        -- "R Stormwind City" means reach the zone, not the author's sample coordinate inside it
        local dest = step.title and U.MapIDByName(step.title)
        if dest and inZone({ zone = dest }) then return true end
        if step.coords then if nearCoords(step, 30) then return true end
        elseif inZone(step) then return true end
        -- only for the step on screen: a list of twenty banks is not worth pricing for every step of the look-ahead
        if step.alts and step == P.current and nearAnyAlt(step, 30) then return true end
    elseif a == "P" then
        -- Portal step: completed if the player has entered the destination zone, OR is within portal range
        local map = U.PlayerPos()
        if step.zone and map and map ~= step.zone then
            local targetMap = step.title and U.MapIDByName(step.title)
            if not targetMap or map == targetMap or inZone({ zone = targetMap }) then
                return true
            end
        end
        if step.coords and nearCoords(step, 30) then return true end
    elseif a == "F" or a == "b" or a == "J" or a == "H" or a == "D" then
        if step.coords then if nearCoords(step, 60) then return true end
        elseif step.zone and inZone(step) then return true end
        if a == "D" and IsInInstance and IsInInstance() == true then return true end
    elseif a == "L" then
        if step.minlevel and U.PlayerLevel() >= step.minlevel then return true end
    elseif a == "U" then
        if step.item and step.hadItem and U.ItemCount(step.item) == 0 then return true end
        if step.item and U.ItemCount(step.item) > 0 then step.hadItem = true end
        if step.qid then
            if anyQuestDone(step.qid, U.IsQuestComplete) then return true end
            -- Imported "use" lines complete on quest objective progress (their |q qid/obj goal),
            -- not on turn-in: mirror the C branch
            for _, q in ipairs(step.qid) do
                if U.IsOnQuest(q) then
                    local _, complete = U.QuestLogState(q)
                    if complete then return true end
                    local oi = tonumber(step.qo)
                    if oi then
                        local f, r, fin = U.QuestObjective(q, oi)
                        if fin or (r and r > 0 and f >= r) then return true end
                    elseif U.AllObjectivesDone(q) then return true end
                end
            end
        end
        if step.loot then
            local ok = true
            for _, l in ipairs(step.loot) do if U.ItemCount(l.id) < l.qty then ok = false end end
            if ok then return true end
        end
    elseif a == "B" then
        if step.loot then local ok = true for _, l in ipairs(step.loot) do if U.ItemCount(l.id) < l.qty then ok = false end end if ok then return true end end
        -- a buy step that names its item with U / ITEM instead of L: the item is in the bags (COUNT of them)
        if Sig.BuyHeld(step, U.ItemCount) then return true end
    elseif a == "h" then
        if step.bindDone then return true end
        if step.homeInn and GetBindLocation and U.SameInn(GetBindLocation(), step.homeInn) then return true end
    elseif a == "f" then
        if step.taxiDone then return true end
    end
    -- achievement steps (tools/gen_completion_guides.py): done when the client says the achievement,
    -- or the named criteria-tree node, is earned.  Clients without achievements answer nil -> manual.
    if step.ach and U.AchievementDone(step.ach, step.achCrit, step.title) then return true end
    -- generic: quest already complete => step obsolete
    if step.qid and (a ~= "A" and a ~= "a") and anyQuestDone(step.qid, U.IsQuestComplete) then return true end
    -- Items (2026-11-12): any step but an accept or a turn-in that carries L counts is done when the bags hold them
    -- (C / K / l without a quest, U and B had this already).  With a quest id the count only speaks while the
    -- character is on that quest: before that the quest log has nothing to say and the accept comes first anyway.
    if step.loot and not Sig.ACCEPT[a] and not Sig.TURNIN[a] and Sig.BagsHold(step, U.ItemCount)
        and (not step.qid or anyQuestDone(step.qid, U.IsOnQuest)) then return true end
    -- (talking to the step's NPC, a merchant on a repair/sell step, loot at a treasure's spot and a mission's
    -- success are events, not states: their handlers are under "Events that can complete steps")
    return false
end

-- ---------------------------------------------------------------------------
-- Prefill: everything the client already reports as done, ticked at once
-- ---------------------------------------------------------------------------
-- P.Refresh auto-completes a window of the next 40 open steps, which is enough while a route is being played.  It is
-- not enough for a route picked up part-way: a character who did the quests of its second half has those steps far
-- beyond the window, so they stayed open (and counted as "held back by a level gate" or "not finished") until the
-- window crawled up to them.  P.Prefill walks the WHOLE list once and ticks every step whose state is permanent and
-- does not depend on where the player stands:
--   * a step with a quest id whose quest is completed (accept, objective, turn-in and any other step alike; "1&2"
--     needs both quests, "1^2" either: the list's own and/or rule)
--   * a profession step whose skill is reached or whose recipe is known, an achievement step that is earned
-- Travel, bag and position rules stay with the window (they are about now, not about the past).  A step the player
-- stepped back to (Back arrow) is left alone, and so is a farm circuit.  It costs one pass of table reads, no parse.
-- It runs on the first refresh after a load, a rebuild or Start over, and again (quests only: an achievement list
-- has thousands of steps to ask the client about) whenever the character's completed quests change (Core/Account.lua
-- A.questGen: a turn-in, or the client's completed list arriving after the route was loaded, which is what happens on
-- a first login on Classic clients).
local function stateDone(step, questsOnly)
    local q = step.qid
    if q and #q > 0 and anyQuestDone(q, U.IsQuestComplete) then return true end
    if questsOnly then return false end
    if step.skill and P.SkillMet(step.skill) then return true end
    if step.recipe and NS.Professions and NS.Professions.KnowsSpell(step.recipe) then return true end
    if step.ach and U.AchievementDone(step.ach, step.achCrit, step.title) then return true end
    return false
end
P.StateDone = stateDone
-- Returns how many steps it ticked.
function P.Prefill(questsOnly)
    if not (P.guide and P.steps) or P.guide.loop then return 0 end
    local done, skipped, reopened = charDone(), charSkipped(), charReopened()
    local n = 0
    for i = 1, #P.steps do
        local s = P.steps[i]
        local k = s.key
        if k and not done[k] and not skipped[k] and not reopened[k] and stateDone(s, questsOnly) then
            done[k] = true
            n = n + 1
        end
    end
    -- a dungeon "D Enter <instance>" step whose pass has every quest step already done is done too, so a route whose
    -- quests are all completed opens as finished (not stranded on its Enter step)
    for i = 1, #P.steps do
        local s = P.steps[i]
        local k = s.key
        if k and s.action == "D" and not done[k] and not skipped[k] and not reopened[k] then
            local hasQ, allDone = false, true
            for j = i + 1, #P.steps do
                local s2 = P.steps[j]
                if s2.action == "D" then break end
                if s2.qid and #s2.qid > 0 and (not s2.faction or Cond.FactionMatch(s2.faction))
                    and (not s2.class or Cond.ClassMatch(s2.class)) and (not s2.race or Cond.RaceMatch(s2.race)) then
                    hasQ = true
                    if not P.IsDone(s2) then allDone = false break end
                end
            end
            if hasQ and allDone then
                done[k] = true
                n = n + 1
            end
        end
    end
    if n > 0 then dirty = true end
    return n
end
local function questGen() return (NS.Account and NS.Account.questGen) or 0 end

-- ---------------------------------------------------------------------------
-- ALT steps (every usable trainer...): keep the step pointing at the cheapest alternative for this character
-- ---------------------------------------------------------------------------
-- Runs when a guide loads and whenever the player's continent changes.  The same place often appears in many steps
-- (one trainer per rank), so each location is priced once per pass.  A place the graph cannot reach is left out; when
-- nothing can be priced at all (no position yet) the step keeps its current choice.
function P.ResolveAlts()
    P.hasAlts = false
    if not (P.steps and NS.Router) then return end
    local _, _, _, inst = U.PlayerPos()
    local price, changed = {}, false
    for _, s in ipairs(P.steps) do
        if s.alts then
            P.hasAlts = true
            local best, bestCost
            for _, a in ipairs(s.alts) do
                local key = a.map .. ":" .. a.x .. ":" .. a.y
                local cost = price[key]
                if cost == nil then
                    local ok, secs = pcall(NS.Router.TravelSecondsFromPlayer, { coords = { { x = a.x, y = a.y } }, zone = a.map })
                    cost = (ok and secs) or false
                    price[key] = cost
                end
                if cost and (not bestCost or cost < bestCost) then best, bestCost = a, cost end
            end
            if best and best ~= s.altChosen then
                s.altChosen, s.altName = best, best.name
                s.coords = { { x = best.x, y = best.y } }
                s.zone, s.zoneName, s.zoneInherited = best.map, U.MapName(best.map), nil
                s._wx, s._wy, s._winst, s._zwx, s._zwy, s._zwinst, s._locSource, s._entrance = nil
                if NS.StepOrder and NS.StepOrder.Reset then NS.StepOrder.Reset() end   -- kept travel costs moved with it
                if s == P.current then changed = true end
            end
        end
    end
    if inst then P.altInst = inst end
    if changed then
        if NS.Router.Invalidate then NS.Router.Invalidate() end
        NS:Fire("STEP_CHANGED", P.current)
    end
end

-- ---------------------------------------------------------------------------
-- A turn-in is only a turn-in once the game says the quest is ready (owner, 2026-12-03: "it should be checking if my
-- quest objectives are done").  About four quests in ten have no objective step in the data (accept and turn-in only),
-- so with such a quest unfinished in the log the route sent the player to hand it in.  Until the client reports it
-- complete, an objectives step stands in for the turn-in: the client's objective text and counts, and its own map
-- marker, else the shipped spawn point (Data/ObjSpots), else no point at all.  It is never saved as done by itself; only Complete / the
-- forward arrow mark it, which then shows the turn-in.
-- ---------------------------------------------------------------------------
local standIns = setmetatable({}, { __mode = "k" })
-- the quest id of a turn-in step whose quest is in the log and not complete, else nil
function P.NotReady(s)
    local a = s.action
    if not ((a == "T" or a == "t") and s.qid) then return nil end
    local held
    for _, q in ipairs(s.qid) do
        if U.IsQuestComplete(q) then return nil end
        if U.IsOnQuest(q) then
            local idx, complete = U.QuestLogState(q)
            if not idx or complete then return nil end
            held = held or q
        end
    end
    return held
end
-- where the game itself marks the quest: mapID, x, y, isFinalEndpoint (nil when it has no marker)
-- When `home` (destination zone) is known it is checked before `here` so cross-zone quests resolve directly to their
-- real endpoint instead of a zone-border transition indicator on `here`.  When `finalOnly` is true (turn-ins), sibling
-- zone maps on the current continent are also checked for a non-indicator pin before falling back to transition arrows.
local function questSpot(q, home, finalOnly)
    if not C_QuestLog then return nil end
    local fallback
    if C_QuestLog.GetQuestsOnMap then
        local here = U.PlayerPos()
        local maps, seen = {}, {}
        local function addMap(m)
            if m and m > 0 and not seen[m] then seen[m] = true maps[#maps + 1] = m end
        end
        addMap(home)
        addMap(here)
        if finalOnly and here and C_Map and C_Map.GetMapInfo then
            local okp, info = pcall(C_Map.GetMapInfo, here)
            local parent = okp and info and info.parentMapID
            if parent and parent > 0 then
                if C_Map.GetMapChildrenInfo then
                    local zoneType = Enum and Enum.UIMapType and Enum.UIMapType.Zone or 3
                    local okc, kids = pcall(C_Map.GetMapChildrenInfo, parent, zoneType, true)
                    for _, k in ipairs(okc and type(kids) == "table" and kids or {}) do
                        addMap(k and k.mapID)
                    end
                end
                addMap(parent)
            end
        end
        for _, map in ipairs(maps) do
            local ok, list = pcall(C_QuestLog.GetQuestsOnMap, map)
            for _, e in ipairs(ok and type(list) == "table" and list or {}) do
                if e.questID == q and e.x and e.y and (e.x ~= 0 or e.y ~= 0) then
                    if not e.isMapIndicatorQuest then return map, e.x, e.y, true end
                    fallback = fallback or { map, e.x, e.y }
                end
            end
        end
    end
    if fallback then return fallback[1], fallback[2], fallback[3], false end
    if C_QuestLog.GetNextWaypoint then
        local ok, map, x, y = pcall(C_QuestLog.GetNextWaypoint, q)
        if ok and map and x and y and (x ~= 0 or y ~= 0) then return map, x, y, false end
    end
    return nil
end
-- the shipped spot of the first open objective (Data/ObjSpots_<flavor>.lua: "objective:uiMap:x:y;..." in map %)
local function dataSpot(q)
    local row = NS.ObjSpots and NS.ObjSpots[q]
    if not row then return nil end
    local ok, objs = pcall(C_QuestLog.GetQuestObjectives, q)
    local want
    for i, o in ipairs(ok and type(objs) == "table" and objs or {}) do if not o.finished then want = i break end end
    local first
    for i, m, x, y in row:gmatch("(%d+):(%d+):([%d.]+):([%d.]+)") do
        local map, px, py = tonumber(m), tonumber(x) / 100, tonumber(y) / 100
        if tonumber(i) == want then return map, px, py end
        first = first or { map, px, py }
    end
    if first then return first[1], first[2], first[3] end
end
P.QuestSpot = questSpot
local function openObjectives(q)
    local out = {}
    local ok, objs = pcall(C_QuestLog.GetQuestObjectives, q)
    for _, o in ipairs(ok and type(objs) == "table" and objs or {}) do
        if not o.finished then
            local text = P.ObjectiveText(o)
            if text then out[#out + 1] = text end
        end
    end
    return table.concat(out, ", ")
end
-- `s` itself, or the objectives step that stands in for it while it is not ready
function P.StandIn(s)
    local q = P.NotReady(s)
    if not q then return s end
    local p = standIns[s]
    if not p then
        p = { action = "C", qid = { q }, standsFor = s, key = s.key and (s.key .. "#obj") or nil, guide = s.guide,
            srcGuide = s.srcGuide, index = s.index, faction = s.faction, class = s.class, race = s.race }
        standIns[s] = p
    end
    if p.key and P.IsDone(p) then return s end      -- the player pressed past it
    local quest = U.QuestTitle(q) or G.StepTitle(s)
    local todo = openObjectives(q)
    p.title = todo ~= "" and todo or ("Finish " .. quest)
    p.note = "Finish " .. quest .. " before turning it in."
    local map, x, y = questSpot(q, s.zone)
    if not map and NS.Community and NS.Community.On() then map, x, y = NS.Community.Spot("C:" .. q .. ":0", "C") end
    if not map then map, x, y = dataSpot(q) end
    local c = p.coords and p.coords[1]
    if p.zone ~= map or (map and (not c or c.x ~= x or c.y ~= y)) then
        p.coords = map and { { x = x, y = y } } or nil
        p.zone, p.zoneName = map, map and U.MapName(map) or nil
        p._wx, p._wy, p._winst, p._zwx, p._zwy, p._zwinst, p._locSource, p._entrance, p._aw = nil
        if NS.StepOrder and NS.StepOrder.Reset then NS.StepOrder.Reset() end   -- kept travel costs moved with it
    end
    return p
end

-- ---------------------------------------------------------------------------
-- Two-step quests: get an item, then do something with it (owner, 2026-12-03: Dwarven Digging said "Broken Tools",
-- not "smash the picks at a forge"; "the guide needs to help with the 2nd half too").  While the item is short, the
-- objective step is "get it" (at what drops it); once the bags hold enough it is "use it" (at the objective's place,
-- with the item on the arrow's button).  NS.QuestParts (Data/ObjSpots_<flavor>.lua) names the items; how many are
-- wanted, and the wording, come from the game's own quest text.
-- ---------------------------------------------------------------------------
-- the quest log's summary of what to do ("At a forge, smash the Prospector's Picks...")
function P.QuestHow(q)
    if not (q and GetQuestLogQuestText) then return nil end
    local idx = U.QuestLogState(q)
    if not idx then return nil end
    local ok, _, text = pcall(GetQuestLogQuestText, idx)
    if not ok or type(text) ~= "string" then return nil end
    text = text:gsub("%s+", " "):gsub("^ ", ""):gsub(" $", "")
    if text == "" then return nil end
    return text
end
-- how many of the item the quest still wants: the number its text gives, less what is already done; else one
local function wanted(q, name)
    local text = P.QuestHow(q)
    if not (text and name) then return 1 end
    local plain = name:gsub("%p", "%%%0")
    local n = tonumber(text:match("(%d+)%s+" .. plain)) or tonumber(text:match(plain .. "s?%s*[%(:x]%s*(%d+)"))
    if not n or n <= 1 then return 1 end
    local ok, objs = pcall(C_QuestLog.GetQuestObjectives, q)
    local o = ok and type(objs) == "table" and objs[1]
    local done = o and tonumber(o.numRequired) == n and tonumber(o.numFulfilled) or 0
    return math.max(1, n - done)
end
local halves = setmetatable({}, { __mode = "k" })     -- source step -> { [tag] = the half standing in for it }
local function half(s, tag, fields)
    local t = halves[s]
    if not t then t = {} halves[s] = t end
    local p = t[tag]
    if not p then
        p = { qid = s.qid, partOf = s, key = s.key and (s.key .. "#" .. tag) or nil, guide = s.guide, srcGuide = s.srcGuide,
            index = s.index, faction = s.faction, class = s.class, race = s.race }
        t[tag] = p
    end
    local c, x = p.coords and p.coords[1], fields.coords and fields.coords[1]
    if p.zone ~= fields.zone or (x and (not c or c.x ~= x.x or c.y ~= x.y)) then
        p._wx, p._wy, p._winst, p._zwx, p._zwy, p._zwinst, p._locSource, p._entrance, p._aw = nil
        if NS.StepOrder and NS.StepOrder.Reset then NS.StepOrder.Reset() end
    end
    p.action, p.title, p.note, p.item, p.partKill = fields.action, fields.title, fields.note, fields.item, fields.partKill
    p.coords, p.zone = fields.coords, fields.zone
    p.zoneName = fields.zone and U.MapName(fields.zone) or nil
    p.partTitle = fields.title
    return p
end
local function spotFields(map, x, y)
    map, x, y = tonumber(map), tonumber(x), tonumber(y)
    if map and map > 0 and x and y then return { { x = x / 100, y = y / 100 } }, map end
end
-- the items of a two-step quest still to get, nearest first, then the first item and the number of items.  nil once an
-- objective is finished: the items have been used (combined, handed over) and are not to be got again.
function P.MissingParts(q, row)
    local ok, objs = pcall(C_QuestLog.GetQuestObjectives, q)
    for _, o in ipairs(ok and type(objs) == "table" and objs or {}) do if o.finished then return nil end end
    local missing, first, count = {}, nil, 0
    local _, _, _, pinst, pwx, pwy = U.PlayerPos()
    for item, how, gm, gx, gy, um, ux, uy in row:gmatch("(%d+),(%d),(%d+),([%d%.]+),([%d%.]+),(%d+),([%d%.]+),([%d%.]+)") do
        item, how = tonumber(item), tonumber(how)
        local name = U.ItemName(item)
        if name:match("^item:") then
            -- the client has not loaded the item yet: ask, and look again when it answers
            if C_Item and C_Item.RequestLoadItemDataByID then pcall(C_Item.RequestLoadItemDataByID, item) end
            P.awaitingName, name = true, "the quest item"
        end
        count = count + 1
        first = first or { item = item, name = name, um = um, ux = ux, uy = uy }
        local want, have = wanted(q, name), U.ItemCount(item)
        if have < want then
            local d = 1e9
            local coords, zone = spotFields(gm, gx, gy)
            if coords and pwx then
                local wx, wy, wi = NS.HBD:GetWorldCoordinatesFromZone(coords[1].x, coords[1].y, zone)
                if wx and wi == pinst then d = math.sqrt((wx - pwx) ^ 2 + (wy - pwy) ^ 2) end
            end
            missing[#missing + 1] = { item = item, how = how, gm = gm, gx = gx, gy = gy, d = d,
                title = ("%s %s: %d/%d"):format(how == 2 and "Buy" or "Get", name, have, want) }
        end
    end
    table.sort(missing, function(a, b) if a.d ~= b.d then return a.d < b.d end return a.item < b.item end)
    return missing, first, count
end
-- A quest an item starts: get the item first, then use it (owner, 2026-12-03: "the demon scarred cloak step just has a
-- location and says to use the item").  Held, it can be used anywhere, so the step is where the player stands.
function P.Starter(s)
    local q = s.qid and s.qid[1]
    if not (q and s.item) or U.IsOnQuest(q) or U.IsQuestComplete(q) then return s end
    local name = U.ItemName(s.item)
    if name:match("^item:") then
        if C_Item and C_Item.RequestLoadItemDataByID then pcall(C_Item.RequestLoadItemDataByID, s.item) end
        P.awaitingName, name = true, "the starting item"
    end
    if not U.HasItem(s.item) then
        return half(s, "find" .. s.item, { action = "l", title = ("Get %s (it starts %s)"):format(name, s.title or "a quest"),
            note = "Kill or loot around this point until it drops, then use it from your bags.", coords = s.coords,
            zone = s.zone, partKill = true })
    end
    local map, x, y = U.PlayerPos()
    return half(s, "start" .. s.item, { action = "A", title = ("%s: use %s"):format(s.title or "Quest", name),
        note = "Use it from your bags to start the quest.", item = s.item, coords = x and { { x = x, y = y } } or s.coords,
        zone = x and map or s.zone })
end

-- A quest whose items come out of a bag it hands over (NS.QuestContainers): every objective is "open the bag" until it
-- is open, and its own step after that.
local function openFirst(s, q, box)
    if not (U.IsOnQuest(q) and U.HasItem(box.item) and not U.HasItem(box.gives)) then return s end
    local _, complete = U.QuestLogState(q)
    if complete then return s end
    local name = U.ItemName(box.item)
    if name:match("^item:") then
        if C_Item and C_Item.RequestLoadItemDataByID then pcall(C_Item.RequestLoadItemDataByID, box.item) end
        P.awaitingName, name = true, "the quest item"
    end
    local map, x, y = U.PlayerPos()
    return half(s, "open" .. box.item, { action = "C", title = "Open " .. name, note = P.QuestHow(q), item = box.item,
        coords = x and { { x = x, y = y } } or s.coords, zone = x and map or s.zone })
end

-- `s` itself, or the half of a two-step objective that is to be done now
function P.Part(s)
    if not s or s.partOf then return s end
    local a = s.action
    if a == "A" and s.item then return P.Starter(s) end
    if not (a == "C" or a == "K" or a == "l" or a == "U") then return s end
    local q = s.qid and s.qid[1]
    local box = q and NS.QuestContainers and NS.QuestContainers[q]
    if box then return openFirst(s, q, box) end
    local row = q and NS.QuestParts and NS.QuestParts[q]
    if not (row and U.IsOnQuest(q)) then return s end
    local _, complete = U.QuestLogState(q)
    if complete then return s end
    local missing, first, count = P.MissingParts(q, row)
    if not missing then return s end
    if missing[1] then
        local m = missing[1]
        local coords, zone = spotFields(m.gm, m.gx, m.gy)
        return half(s, "get" .. m.item, { action = "l", title = m.title, note = P.QuestHow(q), coords = coords, zone = zone,
            partKill = m.how == 1 })
    end
    if not first then return s end
    local coords, zone = spotFields(first.um, first.ux, first.uy)
    if s.coords and s.zone then coords, zone = s.coords, s.zone end
    local ok, objs = pcall(C_QuestLog.GetQuestObjectives, q)
    local line
    for _, o in ipairs(ok and type(objs) == "table" and objs or {}) do
        if not o.finished then line = P.ObjectiveText(o) break end
    end
    local what = count == 1 and ("Use " .. first.name) or "Take your items here"
    return half(s, "use" .. first.item, { action = "C", title = what .. (line and (" - " .. line) or ""),
        note = P.QuestHow(q), item = count == 1 and first.item or nil, coords = coords, zone = zone })
end
-- the step to show for a not-yet-done step: the objectives stand-in of a turn-in, then the half of a two-step one
function P.Shown(s) return P.Part(P.StandIn(s)) end

-- ---------------------------------------------------------------------------
-- Ordering / current step
-- ---------------------------------------------------------------------------
-- pending = applicable, not done steps in guide order
-- The leading run of finished steps is skipped with a cursor.  Refresh calls this up to 25 times per
-- pass, and a retail zone guide is ~1,800 steps: without the cursor every call re-walks the whole
-- completed prefix, which is quadratic in the guide and hitches the client late in a long guide.
-- Only DONE steps advance the cursor - a step can be inapplicable now (level gate, PRE quest) and
-- applicable later, so those must stay in front of it.  Anything that un-completes a step resets it.
function P.Pending(limit)
    local out = {}
    if not P.steps then return out end
    local i = P.cursor or 1
    while i <= #P.steps and P.IsDone(P.steps[i]) do i = i + 1 end
    P.cursor = i
    local working = {}      -- quests with an objective step already in the list
    for k = i, #P.steps do
        local s = P.steps[k]
        if not P.IsDone(s) and Cond.StepApplies(s) then
            local a = s.action
            if a == "T" or a == "t" then
                local q = P.NotReady(s)
                if q and not working[q] then s = P.StandIn(s) end
            elseif s.qid and a ~= "A" and a ~= "a" and a ~= "!" then
                for _, q in ipairs(s.qid) do working[q] = true end
            end
            if NS.QuestParts or (a == "A" and s.item) then
                s = P.Part(s)
                -- several objective steps of one two-step quest are one "get" / "use" line
                if s.partOf then
                    local k = tostring(s.qid[1]) .. ":" .. s.title
                    if working[k] then s = nil else working[k] = true end
                end
            end
            out[#out + 1] = s
            if limit and #out >= limit then break end
        end
    end
    return out
end

-- ---------------------------------------------------------------------------
-- Parked guides: steps held back by a level gate
-- ---------------------------------------------------------------------------
-- A wide-band guide (the spine's "Darnassus Quests 1-50") holds quests from level 10 to 54.  Early on, most of them
-- are behind their |LVL| gate, the pending list runs dry and the chain moves on, and nothing ever came back for the
-- rest.  Now such a guide is PARKED with the lowest level that opens one of its remaining steps.  It comes back only
-- at a natural transition: when the guide in progress has finished (or a level-up finds the player with nothing to
-- do).  It never pulls the player off a guide being played, so two guides cannot bounce.  When the detour ends, the
-- chain continues from where it was going (char.parkReturn), not from the parked guide's own `next`.
-- A step that needs a level above the client's cap can never open and does not park anything.
local function levelCap()
    local Rec = NS.Recommend
    if Rec and Rec.LevelCap then
        local ok, v = pcall(Rec.LevelCap)
        if ok and v then return v end
    end
    return math.huge
end
local function parkedSet()
    NS.db.char.parked = NS.db.char.parked or {}
    return NS.db.char.parked
end
-- The lowest level above the character's at which a not-done step of the loaded guide would open, and how many open there.
function P.NextGate()
    if not P.steps then return nil end
    local lvl, cap, best, count = U.PlayerLevel(), levelCap(), nil, 0
    for _, s in ipairs(P.steps) do
        local gate = s.minlevel
        if gate and s.action ~= "L" and gate > lvl and gate <= cap and not P.IsDone(s) and Cond.StepApplies(s, gate) then
            if not best or gate < best then best, count = gate, 1
            elseif gate == best then count = count + 1 end
        end
    end
    return best, count
end
-- Parked and the gate is still above us: nothing in it is doable yet.
function P.ParkedWaiting(id)
    local rec = NS.db.char.parked and NS.db.char.parked[id]
    return rec ~= nil and U.PlayerLevel() < rec.level
end
function P.ParkedRecord(id) return NS.db.char.parked and NS.db.char.parked[id] end
-- The parked guide to go back to now, if any: lowest gate first, then guide id, so the choice is stable.
local function parkedReady(exceptId)
    local set = NS.db.char.parked
    if not set then return nil end
    local lvl, best, bestRec = U.PlayerLevel(), nil, nil
    local keys = {}
    for id in pairs(set) do keys[#keys + 1] = id end
    table.sort(keys)
    for _, id in ipairs(keys) do
        -- a guide not registered yet keeps its record: live guides (Adapters/DynamicQuests.lua) register seconds after this can first be asked
        local rec, g = set[id], G.registry[id]
        if g and id ~= exceptId and lvl >= rec.level and (not bestRec or rec.level < bestRec.level) then
            best, bestRec = g, rec
        end
    end
    return best, bestRec
end
-- Load a guide because the chain says so (as opposed to the player picking it).
local function chainLoad(id)
    P.chainDepth = (P.chainDepth or 0) + 1
    P.chainLoading = true
    local ok, err = pcall(P.Load, id)
    P.chainLoading = nil
    P.chainDepth = P.chainDepth - 1     -- counts nesting only, so a pass that hit the limit resumes on the next refresh
    if not ok then error(err, 0) end
end
-- Bring a parked guide back now (used by the end-of-guide path below and by tools/vplayer.lua).
function P.ResumeParked(id)
    local rec = NS.db.char.parked and NS.db.char.parked[id]
    if not (rec and G.registry[id]) then return false end
    chainLoad(id)
    return true
end
-- A guide ran dry: park it if a level gate still holds steps back, otherwise forget it.  Returns the gate and how many
-- steps it holds.  quiet: no chat line (the caller says it its own way).
local function parkGuide(g, quiet)
    local gate, n = P.NextGate()
    if not gate then
        if NS.db.char.parked then NS.db.char.parked[g.id] = nil end
        return nil
    end
    local set = parkedSet()
    if not quiet and not (set[g.id] and set[g.id].level == gate) then
        NS:Print(("%s parked: %d more step%s at level %d. It comes back when you get there."):format(G.DisplayName(g), n, n == 1 and "" or "s", gate))
    end
    set[g.id] = { level = gate }
    return gate, n
end
local function fitsLevel(g) return not (g.maxlevel and U.PlayerLevel() > g.maxlevel + 0.9) end

-- Quests with no position go last (owner, 2026-12-10).  A quest whose accept step has no coordinates (its position is not
-- in the guide or the data) is never the next step: its steps, and the steps of any quest that needs it (PRE), move to the
-- end of the window.  The located steps keep their order and come first.
local function quests(s, field)
    local out = {}
    for _, q in ipairs(s[field] or {}) do out[#out + 1] = q end
    return out
end
function P.DeferUnlocated(list)
    local unlocated = {}
    for _, s in ipairs(list) do
        if (s.action == "A" or s.action == "a") and not s.coords then for _, q in ipairs(quests(s, "qid")) do unlocated[q] = true end end
    end
    if next(unlocated) == nil then return list end
    local deferred, changed = {}, true
    while changed do
        changed = false
        for i, s in ipairs(list) do
            if not deferred[i] then
                local hit = false
                for _, q in ipairs(quests(s, "qid")) do if unlocated[q] then hit = true end end
                for _, q in ipairs(quests(s, "pre")) do if unlocated[q] then hit = true end end
                if hit then
                    deferred[i], changed = true, true
                    for _, q in ipairs(quests(s, "qid")) do unlocated[q] = true end
                end
            end
        end
    end
    local out, late = {}, {}
    for i, s in ipairs(list) do if deferred[i] then late[#late + 1] = s else out[#out + 1] = s end end
    for _, s in ipairs(late) do out[#out + 1] = s end
    return out
end

function P.Refresh(force)
    if not P.guide then return end
    -- Pending's cursor assumes a step never un-completes without one of the paths below clearing it.
    -- Changing the completion scope (Options: character/realm/flavor/account) can un-complete steps
    -- anywhere in the guide, so notice that here rather than trust every caller to remember.
    local scope, acc = NS.db.profile.scope, NS.db.profile.accountWide
    if P.scopeSeen ~= scope or P.accSeen ~= acc then
        P.scopeSeen, P.accSeen, P.cursor = scope, acc, nil
    end
    local fresh = P.fresh       -- first refresh after a load: what it ticks was done before, it is not progress made now
    P.fresh = nil
    if P.hasAlts then
        local _, _, _, inst = U.PlayerPos()
        if inst and inst ~= P.altInst then P.ResolveAlts() end
    end
    -- 0) after a load, and when the completed quests changed: tick every step that is already done, anywhere in the
    --    route (P.Prefill).  That is catching up, not progress, so it does not move the route up in Recent.
    local prefilled = false
    if P.prefilled ~= questGen() then
        local again = P.prefilled ~= nil
        P.prefilled = questGen()
        prefilled = P.Prefill(again) > 0
    end
    -- 1) auto-complete anything already satisfied (scan a window ahead so obsolete steps vanish)
    local oneAtATime = P.guide.auto and P.guide.auto ~= "Dungeons" and NS.StepOrder and NS.StepOrder.Nearest
    local look = oneAtATime and 200 or 40     -- never fewer than what the next step is chosen from
    local changed, passes, wp = false, 0, 0
    repeat
        local any = false
        local reopened = charReopened()
        for i, s in ipairs(P.Pending(look)) do
            -- Farm waypoints only tick when they are the step you are actually walking to, and only ONE
            -- per refresh: a circuit loops back on itself, so waypoints inside the radius would otherwise
            -- cascade and swallow the whole lap (leaving the player with no current step at all).
            local skip = (s.action == "G") and (i > 1 or wp > 0)
            if not reopened[s.key] and not skip and P.CheckStep(s) then
                charDone()[s.key] = true any = true
                if s.action == "G" then wp = wp + 1 end
            end
        end
        changed = changed or any
        passes = passes + 1
    until not any or passes >= 25   -- a guide picked up mid-way can have hundreds of already-done steps
    if changed or prefilled then
        NS:Fire("STEPS_AUTOCOMPLETED")
        if changed and not fresh and P.guide then P.TouchRecent(P.guide.id, #P.steps) end
    end
    -- speed leveling (Core/Speed.lua): a finished group or a new level asks for the next one
    if NS.Speed and P.guide.auto == "Quests" then NS.Speed.Tick() end
    -- 2) let optimizer order the upcoming window
    -- Category routes (all but Dungeons, whose order is part of the run) take one step at a time: the nearest one that
    -- may be done now.  Chosen routes keep the planned window.
    local window = NS.db.profile.routing.window or 10
    local upcoming = P.Pending(oneAtATime and 200 or window + 5)
    if NS.Router and NS.db.profile.routing.enabled and NS.db.profile.routing.reorder then
        if oneAtATime then upcoming = NS.StepOrder.Nearest(upcoming, NS.Router, P.current) or upcoming
        else upcoming = NS.Router.OrderSteps(upcoming) or upcoming end
    end
    -- the Quests route: the next steps as one loop (Core/AutoRoute.lua A.LookAhead), ahead of the loaded pick's own
    local planned
    -- (with nothing at hand the pick is finished: leave it, the next one is loaded below)
    local atHand = upcoming[1] ~= nil
    if not atHand and NS.Auto and NS.Auto.TurnInsFirst then
        local okH, ready = pcall(NS.Auto.TurnInsFirst, {})
        atHand = okH and ready and ready[1] ~= nil
    end
    if NS.Auto and NS.Auto.LookAhead and atHand then
        local okL, loop = pcall(NS.Auto.LookAhead)
        if okL and loop then
            local have = {}
            local function id(s) return (s.qid and s.qid[1] or s.key or s.title) .. ":" .. s.action end
            for _, s in ipairs(loop) do have[id(s)] = true end
            for _, s in ipairs(upcoming) do if not have[id(s)] then loop[#loop + 1] = s end end
            upcoming, planned = loop, true
        elseif not okL then NS:Debug("loop: " .. tostring(loop)) end
    end
    P.planned = planned
    if NS.Auto and NS.Auto.TurnInsFirst then
        local okT, ordered = pcall(NS.Auto.TurnInsFirst, upcoming, planned)
        if okT and ordered then upcoming = ordered elseif not okT then NS:Debug("turn-ins: " .. tostring(ordered)) end
    end
    -- only beside a loaded pick: an empty one must still move on to the next (below)
    if NS.Auto and NS.Auto.WithAccepts and upcoming[1] then
        local okA, ordered = pcall(NS.Auto.WithAccepts, upcoming)
        if okA and ordered then upcoming = ordered elseif not okA then NS:Debug("accepts: " .. tostring(ordered)) end
    end
    if NS.Auto and NS.Auto.WithHome and upcoming[1] then
        local okH, ordered = pcall(NS.Auto.WithHome, upcoming)
        if okH and ordered then upcoming = ordered elseif not okH then NS:Debug("home: " .. tostring(ordered)) end
    end
    upcoming = P.DeferUnlocated(upcoming)
    upcoming, planned = P.HoldList(upcoming, planned)
    P.planned = planned
    P.order = upcoming
    local newcur = upcoming[1]
    local moved = newcur ~= P.current
    P.current = newcur
    local ok, list = pcall(P.FindTogether, newcur)
    if not ok and NS.Debug then NS:Debug("batch steps: " .. tostring(list)) end
    P.together = ok and list or {}
    local ok2, now = pcall(function() return newcur and P.StepEntry(newcur).text end)
    P.nowText = ok2 and now or nil
    if moved then NS:Fire("STEP_CHANGED", newcur) end
    -- a route with a step to show is being played: when it runs out from here on, the chain moves on (P.Load: held routes)
    if newcur then
        P.hold = nil
        if NS.db.char.held ~= nil then NS.db.char.held = nil end
    end
    NS:Fire("PROGRESS_REFRESHED")
    if not newcur and P.guide and P.guide.loop then
        -- Farm circuits never "finish": wipe the lap and start the loop again from the nearest waypoint.
        if not P.inLap then
            P.inLap = true
            local ok, err = pcall(P.NewLap)
            P.inLap = nil
            if not ok then NS:Error("lap restart failed: " .. tostring(err)) end
        end
        return
    end
    -- category routes (Core/AutoRoute.lua): the unit is finished, pick the next closest one.  A unit whose quest another
    -- character in scope already finished moves on too, even with a step left (a walk or hearth step has no quest id)
    local autoOther = newcur and P.guide and P.guide.auto and P.guide.unit and NS.Auto and NS.Auto.OtherDid
        and NS.Auto.OtherDid(P.guide.unit)
    if (not newcur or autoOther) and P.guide and P.guide.auto then
        if not P.inAuto and NS.Auto then
            P.inAuto = true
            local ok, err = pcall(NS.Auto.Advance)
            P.inAuto = nil
            if not ok then NS:Error("category guide: " .. tostring(err)) end
        end
        return
    end
    if not newcur and P.guide then
        -- Gold and profession guides are chosen on purpose: never drop into one automatically, and never pull
        -- the player out of one into a leveling guide when it ends
        if G.IsSideGuide(P.guide) then
            if P.finishedNotice ~= P.guide.id then
                P.finishedNotice = P.guide.id
                NS:Print("Guide finished: " .. G.DisplayName(P.guide) .. ". Start over runs it again; Guides has the next one.")
            end
            return
        end
        -- A route the player picked that has nothing left (P.Load): it stays loaded, and the step window shows its end
        -- screen with Start over.  If level gates hold steps back it is parked as well, so it still comes back by
        -- itself after the player moves on to another route.
        if P.hold == P.guide.id then
            if P.finishedNotice ~= P.guide.id then
                local g = P.guide
                P.finishedNotice = g.id
                NS.db.char.held = g.id
                local gate, n = parkGuide(g, true)
                local name = g.name or g.id
                if gate then
                    NS:Print(("%s: nothing to do at your level; %d more step%s at level %d. Guides has others."):format(name, n, n == 1 and "" or "s", gate))
                elseif P.VisibleDone() >= #P.steps then
                    NS:Print("Guide finished: " .. name .. ". Start over runs it again; Guides has the next one.")
                else
                    NS:Print("Nothing left in " .. name .. " applies to you now. Guides has others.")
                end
            end
            return
        end
        -- a chain of guides that are all finished must not recurse forever (each Load refreshes)
        if (P.chainDepth or 0) > 40 then return end
        local me = P.guide
        parkGuide(me)
        -- pick what to run next: the authored chain if it still fits our level,
        -- else the most optimal leveling guide for our level + position
        local nxt = me.next and G.registry[me.next]
        if nxt and G.IsSideGuide(nxt) then nxt = nil end
        -- a chain guide we have outleveled is passed over; the chain goes on from the next one that fits
        local hops = 0
        while nxt and (not fitsLevel(nxt) or G.WrongStarter(nxt)) and hops < 1000 do
            hops = hops + 1
            nxt = nxt.next and G.registry[nxt.next] or nil
            if nxt and G.IsSideGuide(nxt) then nxt = nil end
        end
        -- A detour back to a parked guide returns to where the chain was going, never to that guide's own `next`.
        local ret = NS.db.char.parkReturn
        local retGuide = ret and ret ~= me.id and G.registry[ret]
        -- a parked guide whose level has come goes first; the chain target waits for it
        local back, rec = parkedReady(me.id)
        if back and back.id ~= (nxt and nxt.id) then
            if not ret and nxt then NS.db.char.parkReturn = nxt.id end
            NS:Print(("Back to %s: level %d reached."):format(back.name or back.id, rec.level))
            chainLoad(back.id)
            return
        end
        if ret then
            NS.db.char.parkReturn = nil
            if retGuide and not G.IsSideGuide(retGuide) and fitsLevel(retGuide) then nxt = retGuide end
        end
        local eta
        if not nxt then nxt, eta = G.SuggestNext(me.id) end
        if nxt and nxt.id ~= me.id then
            local where = eta and (" (~%dm away)"):format(math.max(1, math.floor(eta / 60 + 0.5))) or ""
            NS:Print("Guide finished. Loading next: " .. nxt.name .. where)
            chainLoad(nxt.id)
        end
    end
end

-- ---------------------------------------------------------------------------
-- Farm circuits (guide.loop): the route repeats forever, no clicking, no completion screen
-- ---------------------------------------------------------------------------
-- Clear the lap and hand the lap to Farm for its stats, then start again at the nearest waypoint.
function P.NewLap()
    if not P.guide then return end
    local id = P.guide.id
    NS.db.char.laps = NS.db.char.laps or {}
    NS.db.char.laps[id] = (NS.db.char.laps[id] or 0) + 1
    if NS.Farm and NS.Farm.OnLapComplete then pcall(NS.Farm.OnLapComplete, P.guide) end
    clearMarks(id)
    dirty = true
    P.cursor = nil
    P.TouchRecent(id, P.steps and #P.steps)
    NS:Fire("LAP_COMPLETE", P.guide, NS.db.char.laps[id])
    P.Refresh()
    P.StartAtNearest()
end

-- A circuit is a closed loop, so any waypoint is a legal start: tick off the ones behind us so the
-- player walks the shortest way onto the ring instead of back to the author's first node.
function P.StartAtNearest()
    if not (P.guide and P.guide.loop and P.steps and #P.steps > 0 and NS.Router) then return end
    local _, _, _, pinst, pwx, pwy = U.PlayerPos()
    if not pwx then return end
    local best, bestd
    for i, s in ipairs(P.steps) do
        local tx, ty, ti = NS.Router.StepWorld(s)
        if tx and ti == pinst then
            local d = math.sqrt((tx - pwx) ^ 2 + (ty - pwy) ^ 2)
            if not bestd or d < bestd then best, bestd = i, d end
        end
    end
    if not best then return end
    -- Standing on the nearest waypoint (which is what happens the instant a lap closes) would tick it,
    -- then the next, and the ring would eat itself: aim at the one AFTER it instead.
    local radius = (P.steps[best].radius) or (NS.db.profile.farm and NS.db.profile.farm.radius) or 40
    if bestd <= radius then best = best % #P.steps + 1 end
    local done = charDone()
    for i = 1, #P.steps do done[P.steps[i].key] = (i < best) or nil end
    dirty = true
    P.cursor = nil
    P.Refresh()
end

function P.Lap(id) return (NS.db.char.laps or {})[id or (P.guide and P.guide.id)] or 0 end

-- ---------------------------------------------------------------------------
-- "Batch steps" (owner, 2026-12-02: five quest areas on top of each other): everything that can be worked on in the
-- same spot as the current step, listed under it.  P.together = { { q, text, step, name, yards }, ... }
-- ---------------------------------------------------------------------------
P.TOGETHER_YARDS = 350      -- an objective area this close to the current step's point is in reach
P.HUB_YARDS = 60            -- another accept or turn-in: the same camp
P.TOGETHER_MAX = 10         -- lines shown
local OBJECTIVE = { C = true, K = true, l = true }
local indexes = setmetatable({}, { __mode = "k" })    -- category pool -> { [quest] = unit }
function P.BatchStepsOn() return not (NS.db and NS.db.profile and NS.db.profile.batchSteps == false) end
function P.SetBatchSteps(on)
    NS.db.profile.batchSteps = on and true or false
    P.Refresh()
end
local function world(x, y, map)
    local wx, wy, wi = NS.HBD:GetWorldCoordinatesFromZone(x, y, map)
    if wx then return { wx, wy, wi } end
end
-- yards from `at` to the closest of a step's points
local function stepYards(step, at)
    if not (step.coords and step.zone) then return nil end
    local best
    for _, c in ipairs(step.coords) do
        local w = world(c.x, c.y, step.zone)
        if w and w[3] == at[3] then
            local d = math.sqrt((w[1] - at[1]) ^ 2 + (w[2] - at[2]) ^ 2)
            if not best or d < best then best = d end
        end
    end
    return best
end
local function anchorOf(cur)
    local near = cur and NS.Router and NS.Router.NearestCoord(cur)
    if near then return { near.wx, near.wy, near.inst } end
    local _, _, _, inst, wx, wy = U.PlayerPos()
    if wx then return { wx, wy, inst } end
end
-- where the game draws its own quest markers on this map (the circles): { [quest] = yards from `at` }
local function clientYards(at)
    local out = {}
    local map = U.PlayerPos()
    if not (map and C_QuestLog and C_QuestLog.GetQuestsOnMap) then return out end
    local ok, list = pcall(C_QuestLog.GetQuestsOnMap, map)
    for _, e in ipairs(ok and type(list) == "table" and list or {}) do
        local w = e.questID and e.x and world(e.x, e.y, map)
        if w and w[3] == at[3] then out[e.questID] = math.sqrt((w[1] - at[1]) ^ 2 + (w[2] - at[2]) ^ 2) end
    end
    return out
end
-- the quest-route's own steps for every quest, so quests other than the loaded one are listed too
local function categoryIndex()
    if not (P.guide and P.guide.auto == "Quests" and NS.Auto) then return nil end
    local units = NS.Auto.Pool("Quests")
    local idx = indexes[units]
    if not idx then
        idx = {}
        for _, u in ipairs(units) do if u.q then idx[u.q] = u end end
        indexes[units] = idx
    end
    return idx
end

-- ---------------------------------------------------------------------------
-- One line of the "Current Steps" list (and what the arrow says once there): every step in the same shape, with its
-- live count (owner, 2026-12-02: "Palemane Poacher slain (5)" does not say how many are done).
-- ---------------------------------------------------------------------------
local function questName(q, step)
    local name = q and U.QuestTitle(q)
    if name then return name .. G.EscortTag(step) end        -- G.StepTitle adds the tag itself
    return (step and G.StepTitle(step)) or ("Quest " .. tostring(q))
end
-- the game's objective line, its own count (first or last, by client) replaced by one "done/needed"
function P.ObjectiveText(o)
    local text = tostring(o.text or ""):gsub("^%s*%d+%s*/%s*%d+%s*", ""):gsub("%s*:?%s*%d+%s*/%s*%d+%s*$", "")
    if text == "" then return nil end
    local name = text:match("^(.-) slain")
    local need = tonumber(o.numRequired) or 0
    if need > 0 then text = ("%s: %d/%d"):format(text, tonumber(o.numFulfilled) or 0, need) end
    return text, name
end
local function plain(s) return (tostring(s or ""):lower():gsub("%b()", ""):gsub("slain", ""):gsub("[%p%d%s]+", "")) end
P.NOTE_CHARS = 160
-- the guide's note only where it says more than the line already does
local function extraNote(step, text)
    local note = G.CardNote(step) or ""
    note = note:gsub("No exact spot on the wiki%.?", ""):gsub("No coordinates on the wiki;[^%.]*%.", "")
    local first, rest = note:match("^%s*(.-%.)%s+(.*)$")
    if first and plain(text):find(plain(first), 1, true) then note = rest end
    note = U.trim(note)
    if note == "" or plain(note) == "" or plain(text):find(plain(note), 1, true) then return nil end
    if #note > P.NOTE_CHARS then note = note:sub(1, P.NOTE_CHARS):gsub("%s+%S*$", "") .. "..." end
    return note
end
local TURNING_IN, ACCEPTING = { T = true, t = true }, { A = true, a = true, ["!"] = true }
local COUNTED = { C = true, K = true, l = true }
function P.StepEntry(step, q, o)
    q = q or (step.qid and step.qid[1])
    local a = step.action
    local e = { q = q, step = step, rank = COUNTED[a] and 1 or TURNING_IN[a] and 2 or ACCEPTING[a] and 3 or 0 }
    local counted
    if step.partTitle then
        e.text = step.partTitle
        if q then e.quest = questName(q, step) end
        e.note = step.note
        return e
    end
    if G.IsExploreStep(step) then
        e.text = G.StepActionLabel(step) .. " " .. G.StepTitle(step)
    elseif COUNTED[a] then
        o = o or (q and P.StepObjective(q, step))
        if o then e.text, e.name = P.ObjectiveText(o) end
        counted = e.text ~= nil
        e.text = e.text or step.target or G.StepTitle(step)
        if q then e.quest = questName(q, step) end
        if e.quest == e.text then e.quest = nil end
    elseif TURNING_IN[a] then e.text = "Turn in " .. questName(q, step)
    elseif ACCEPTING[a] then e.text = "Accept " .. questName(q, step)
    elseif step.homeInn then e.text = step.title
    else e.text = G.StepActionLabel(step) .. " " .. G.StepTitle(step) end
    -- an objective with its live count says it all, and every line stays alike (the wiki's remarks are a click away);
    -- the step on screen also shows the game's own instructions, which may name a second half ("smash them at a forge")
    if not counted then e.note = extraNote(step, e.text)
    elseif step == P.current then e.note = P.QuestHow(q) end
    local why = ACCEPTING[a] and G.EscortWhy(step)
    if why then e.note = e.note and (why .. " " .. e.note) or why end
    return e
end
-- The current step and everything doable beside it, none of them first among them: grouped by kind, then quest.
-- nil = show the single-step card (Batch steps off, or a step that belongs to no quest and has no company).
P.PLAN_STEPS = 10
function P.CurrentSteps()
    local cur = P.current
    local pin = pinned()
    if not (cur and (P.BatchStepsOn() or pin)) then return nil end
    local together = P.together or {}
    if pin or (P.planned and #(P.order or {}) > 1) then
        -- the plan, numbered, in the order to do it; only the current step carries its note
        local list, marks = {}, pin and charSkipped() or {}
        local most, open, n = P.BatchStepsOn() and P.PLAN_STEPS or 1, 0, 0
        for _, s in ipairs(pin and pin.rows or P.order) do
            if open >= most then break end
            local out = pin ~= nil and struck(s, marks)
            if out or not (pin and P.SkipBlocked(s)) then
                local e = P.StepEntry(s)
                n = n + 1
                e.n, e.struck = n, out or nil
                if not out then open = open + 1 end
                if out or open > 1 then e.note = nil end
                list[#list + 1] = e
            end
        end
        -- only the last few struck lines stay on screen
        local seen = 0
        for i = #list, 1, -1 do
            if list[i].struck then
                seen = seen + 1
                if seen > P.STRUCK_SHOWN then table.remove(list, i) end
            end
        end
        -- and what can be done here that the loop has no place for (the game's own marker knows it)
        if P.BatchStepsOn() then
            local onLoop = {}
            for _, x in ipairs(P.order) do if x.qid then onLoop[x.qid[1]] = true end end
            for _, e in ipairs(together) do if e.q and not onLoop[e.q] then list[#list + 1] = e end end
        end
        return list, true
    end
    if not cur.qid and #together == 0 then return nil end
    local list = { P.StepEntry(cur) }
    for _, e in ipairs(together) do list[#list + 1] = e end
    table.sort(list, function(a, b)
        if (a.rank or 0) ~= (b.rank or 0) then return (a.rank or 0) < (b.rank or 0) end
        if (a.quest or "") ~= (b.quest or "") then return (a.quest or "") < (b.quest or "") end
        return tostring(a.text) < tostring(b.text)
    end)
    return list
end

function P.FindTogether(cur)
    local out = {}
    if not (P.BatchStepsOn() and P.guide and cur) then return out end
    local at = anchorOf(cur)
    if not at then return out end
    local idx = categoryIndex()
    local loaded, byQ = P.Pending(200), {}
    for _, s in ipairs(loaded) do
        local q = s.qid and s.qid[1]
        if q then byQ[q] = byQ[q] or {} byQ[q][#byQ[q] + 1] = s end
    end
    local seen = {}
    local marks = charSkipped()
    local function add(key, e)
        if seen[key] or (e.step and (struck(e.step, marks) or P.SkipBlocked(e.step))) then return end
        seen[key] = true
        out[#out + 1] = e
    end
    -- what the current step already says is not repeated below it
    local curQ = cur.qid and cur.qid[1]
    if curQ then
        local o = OBJECTIVE[cur.action] and P.StepObjective(curQ, cur)
        -- a stand-in with several objectives: the line on screen takes the first open one, the rest are listed below
        if cur.standsFor and not o and OBJECTIVE[cur.action] then
            local ok, objs = pcall(C_QuestLog.GetQuestObjectives, curQ)
            for _, x in ipairs(ok and type(objs) == "table" and objs or {}) do if not x.finished then o = x break end end
        end
        seen[curQ .. ":" .. (o and tostring(o.text) or (OBJECTIVE[cur.action] and tostring(cur.target or cur.qo) or cur.action))] = true
    end
    if cur.partOf and curQ then seen[curQ .. ":part:" .. tostring(cur.title)] = true end
    if cur.partOf and curQ and NS.QuestParts and NS.QuestParts[curQ] then
        local missing = P.MissingParts(curQ, NS.QuestParts[curQ])
        for i = 2, #(missing or {}) do
            add(curQ .. ":part" .. missing[i].item, { q = curQ, text = missing[i].title, quest = questName(curQ), rank = 1,
                yards = missing[i].d < 1e9 and missing[i].d or nil })
        end
    end
    local accDone = NS.Account and NS.Account.Enabled() and NS.Account.OtherDidQuest
    local circles = clientYards(at)
    for _, q in ipairs(U.LogQuests()) do
        local u = idx and idx[q]
        local steps = (u and u.steps) or byQ[q]
        local _, complete = U.QuestLogState(q)
        local ignored = NS.Auto and NS.Auto.IsQuestIgnored and NS.Auto.IsQuestIgnored(q)
        local handIn = ignored and complete and not NS.Auto.IsHandInIgnored(q)   -- finished anyway: list its turn-in
        if not (NS.Skip and NS.Skip.IsRemoved(q)) and (not ignored or handIn)
            and not U.IsQuestComplete(q) and not (accDone and NS.Account.OtherDidQuest({ q })) and (not u or handIn or NS.Auto.Offer(u)) then
            local listed, circle = false, circles[q]
            for _, s in ipairs(steps or {}) do
                if s ~= cur and not P.IsDone(s) and Cond.StepApplies(s) then
                    local d = stepYards(s, at)
                    if OBJECTIVE[s.action] and not complete then
                        local near = (d and d <= P.TOGETHER_YARDS) or (circle and circle <= P.TOGETHER_YARDS)
                        if near and not P.CheckStep(s) then
                            local o = P.StepObjective(q, s)
                            if not (o and o.finished) then
                                local shown = P.Part(s)
                                local e = P.StepEntry(shown, q, shown == s and o or nil)
                                e.yards = d or circle
                                add(shown.partOf and (q .. ":part:" .. tostring(shown.title))
                                    or (q .. ":" .. (o and tostring(o.text) or tostring(s.target or s.qo))), e)
                                listed = true
                            end
                        end
                    elseif s.action == "T" and complete and d and d <= P.HUB_YARDS then
                        local e = P.StepEntry(s, q)
                        e.yards = d
                        add(q .. ":T", e)
                    end
                end
            end
            -- a quest the guide has no area for: the game's own marker says it is here
            local standing = q == curQ and cur.standsFor ~= nil
            if (standing or (not listed and not complete and circle and circle <= P.TOGETHER_YARDS and q ~= curQ))
                and not P.SkippedKind(q, "objective") then
                local ok, objs = pcall(C_QuestLog.GetQuestObjectives, q)
                for _, o in ipairs(ok and type(objs) == "table" and objs or {}) do
                    local text, name = P.ObjectiveText(o)
                    if text and not o.finished then
                        add(q .. ":" .. tostring(o.text), { q = q, text = text, quest = questName(q), name = name, rank = 1, yards = circle })
                    end
                end
            end
        end
    end
    -- quests not taken yet, at the same camp
    for _, s in ipairs(loaded) do
        local q = s.qid and s.qid[1]
        if s ~= cur and q and s.action == "A" and not P.OnOwnLog(s) and not U.IsQuestComplete(q)
            and not (accDone and NS.Account.OtherDidQuest({ q })) then
            local d = stepYards(s, at)
            if d and d <= P.HUB_YARDS then
                local e = P.StepEntry(s, q)
                e.yards = d
                add(q .. ":A", e)
            end
        end
    end
    table.sort(out, function(a, b)
        if a.yards ~= b.yards then return (a.yards or 1e9) < (b.yards or 1e9) end
        return tostring(a.text) < tostring(b.text)
    end)
    return out
end

function P.Upcoming(n) local out = {} for i = 1, math.min(n or 6, P.order and #P.order or 0) do out[i] = P.order[i] end return out end

-- ---------------------------------------------------------------------------
-- Events that can complete steps
-- ---------------------------------------------------------------------------
local function refreshSoon() NS:Throttle("progress", 0.3, function() P.Refresh() end) end
for _, e in ipairs({ "QUEST_LOG_UPDATE", "QUEST_ACCEPTED", "QUEST_TURNED_IN", "QUEST_REMOVED", "UNIT_QUEST_LOG_CHANGED", "BAG_UPDATE_DELAYED",
    "ZONE_CHANGED", "ZONE_CHANGED_INDOORS", "PLAYER_LEVEL_UP", "PLAYER_ENTERING_WORLD", "PLAYER_CONTROL_GAINED", "MERCHANT_SHOW", "PLAYER_REGEN_ENABLED", "ACHIEVEMENT_EARNED", "CRITERIA_UPDATE", "CRITERIA_COMPLETE" }) do
    NS:RegisterEvent(e, refreshSoon)
end
NS:RegisterEvent("ZONE_CHANGED_NEW_AREA", function()
    if NS.Auto and NS.Auto.OnZoneChanged then pcall(NS.Auto.OnZoneChanged) end
    refreshSoon()
end)
-- a two-step quest waiting for its item's name (P.Part)
NS:RegisterEvent("GET_ITEM_INFO_RECEIVED", function() if P.awaitingName then P.awaitingName = nil refreshSoon() end end)
NS:On("PROFESSIONS_CHANGED", refreshSoon)   -- Core/Professions.lua: a skill went up, or a recipe or rank was learned
NS:RegisterEvent("HEARTHSTONE_BOUND", function()
    local touched, now = {}, GetTime and GetTime() or 0
    local function mark(s)
        if s and s.action == "h" and not touched[s] then
            touched[s] = true
            s.bindDone, s.boundAt = true, now
        end
    end
    mark(P.current)
    for _, s in ipairs(P.order or {}) do mark(s) end
    for _, s in ipairs(P.Pending(15)) do mark(s) end
    refreshSoon()
end)
NS:RegisterEvent("CONFIRM_BINDER", function() end)
NS:RegisterEvent("TAXIMAP_OPENED", function()
    for _, s in ipairs(P.Pending(15)) do if s.action == "f" then s.taxiDone = true break end end
    refreshSoon()
end)
NS:RegisterEvent("UNIT_SPELLCAST_SUCCEEDED", function(_, unit, _, spellID)
    if unit ~= "player" then return end
    if spellID == NS.HEARTH_SPELL or spellID == NS.ASTRAL_RECALL or (NS.Teleports and NS.Teleports.IsHearthSpell(spellID)) then
        for _, s in ipairs(P.Pending(15)) do if s.action == "H" then charDone()[s.key] = true break end end
        refreshSoon()
    end
end)
-- ---------------------------------------------------------------------------
-- Talking, vendors, treasure, missions: completion straight from a client event (2026-11-12)
-- ---------------------------------------------------------------------------
-- Every handler looks at the step on screen only (never a later one), does a table read or two, and leaves when the
-- step has nothing for it, so it costs nothing on the common events it listens to.
--
-- An NPC's window opened.  UnitName("npc") is the NPC being talked to (the gossip and merchant frames of all four
-- Blizzard UI sources title themselves with it); the quest panes use "questnpc", read when "npc" answers nothing.
-- Retail hands out a secret value for the name under combat restrictions, which must not be compared (U.IsSecret).
local QUEST_WINDOW = { QUEST_GREETING = true, QUEST_DETAIL = true, QUEST_PROGRESS = true, QUEST_COMPLETE = true }
local function npcName(evt)
    if not UnitName then return nil end
    local name = UnitName("npc")
    if U.IsSecret(name) then return nil end
    if name == nil and QUEST_WINDOW[evt] then
        name = UnitName("questnpc")
        if U.IsSecret(name) then return nil end
    end
    return type(name) == "string" and name or nil
end
-- One conversation finishes one step.  A single click on an NPC fires several of these events (GOSSIP_SHOW and
-- PLAYER_INTERACTION_MANAGER_FRAME_SHOW for the same window; then MERCHANT_SHOW or QUEST_DETAIL as the player goes
-- from the gossip pane to the vendor or a quest), and two steps in a row can name the same NPC ("Talk to Bob", then
-- "Talk to Bob" again after an errand): without this the second step went with the first.  After a step is finished
-- here, the same NPC (any NPC, when the name could not be read) finishes nothing more until its windows have been
-- closed for TALK_GAP seconds; a pane-to-pane change closes and opens in the same moment.
local TALK_GAP = 2
local talk = {}     -- who: lower-case name of the NPC that finished a step (true = unreadable); closed: when its window closed
local function clock() return GetTime and GetTime() or 0 end
local function sameConversation(name)
    if talk.who == nil then return false end
    if talk.who ~= true and name and talk.who ~= name:lower() then return false end
    if talk.closed and clock() - talk.closed >= TALK_GAP then return false end
    talk.closed = nil       -- a window of that NPC is open again: it has to close again before anything counts
    return true
end
local function talked(name) talk.who, talk.closed = name and name:lower() or true, nil end
P._talk = talk          -- tools/test_flow.lua
local function npcWindow(evt)
    local s = P.current
    if not s then return end
    local merchant = evt == "MERCHANT_SHOW" and Sig.MerchantCompletes(s)
    if not merchant and not Sig.TalkNames(s) then return end
    local name = npcName(evt)
    if merchant then
        -- a step that is only about repairing needs a merchant who repairs
        if Sig.NeedsRepairer(s) and not (CanMerchantRepair and CanMerchantRepair()) then return end
        if sameConversation(name) then return end
        talked(name)
        P.MarkDone(s)
        return
    end
    if not Sig.TalkMatches(s, name) or sameConversation(name) then return end
    talked(name)
    P.MarkDone(s)
end
P.OnNpcWindow = npcWindow
-- The windows an NPC opens: gossip, the quest greeting and the three quest panes (a giver with one quest opens
-- straight into it), merchant, trainer, flight master, bank, auctioneer.  PLAYER_INTERACTION_MANAGER_FRAME_SHOW is the
-- one event for all of them and the older names still fire beside it.  All of these are in the generated API
-- documentation of the four Blizzard UI sources (live 12.1.5, 1.15.9, 2.5.6, 5.5.4); NS:RegisterEvent is
-- pcall-guarded, so a name a client does not have is simply not listened to.
for _, e in ipairs({ "GOSSIP_SHOW", "QUEST_GREETING", "QUEST_DETAIL", "QUEST_PROGRESS", "QUEST_COMPLETE", "MERCHANT_SHOW", "TRAINER_SHOW",
    "TAXIMAP_OPENED", "BANKFRAME_OPENED", "AUCTION_HOUSE_SHOW", "PLAYER_INTERACTION_MANAGER_FRAME_SHOW" }) do
    NS:RegisterEvent(e, npcWindow)
end
local function npcClosed() if talk.who ~= nil then talk.closed = clock() end end
for _, e in ipairs({ "GOSSIP_CLOSED", "QUEST_FINISHED", "MERCHANT_CLOSED", "TRAINER_CLOSED", "TAXIMAP_CLOSED", "BANKFRAME_CLOSED",
    "AUCTION_HOUSE_CLOSED", "PLAYER_INTERACTION_MANAGER_FRAME_HIDE" }) do
    NS:RegisterEvent(e, npcClosed)
end
-- A treasure step with a spot: a chest was looted while standing there.  The loot has to come from a game object
-- (GetLootSourceInfo's GUID starts with "GameObject-"): a corpse looted beside the chest, or a fish, is not the
-- treasure.  A client that cannot say where the loot came from leaves the step manual.
local function lootFromObject()
    if IsFishingLoot and IsFishingLoot() then return false end
    if not (GetNumLootItems and GetLootSourceInfo) then return false end
    for slot = 1, GetNumLootItems() or 0 do
        local guid = GetLootSourceInfo(slot)
        if U.IsSecret(guid) then return false end
        if type(guid) == "string" and guid:sub(1, 11) == "GameObject-" then return true end
    end
    return false
end
local function lootWindow()
    local s = P.current
    if not (s and Sig.LootAtSpot(s)) then return end
    if nearCoords(s, s.radius or 25) and lootFromObject() then P.MarkDone(s) end
end
P.OnLootWindow = lootWindow
NS:RegisterEvent("LOOT_OPENED", lootWindow)
NS:RegisterEvent("LOOT_READY", lootWindow)
-- A mission table mission came back a success (Retail): the step that names that mission id is done, wherever it is
-- in the list (the id is exact, and missions are done in whatever order the table offers them)
NS:RegisterEvent("GARRISON_MISSION_COMPLETE_RESPONSE", function(_, missionID, canComplete, success)
    if not (P.steps and type(missionID) == "number" and canComplete and success) then return end
    for _, s in ipairs(P.steps) do
        if s.mission == missionID and not P.IsDone(s) then P.MarkDone(s) return end
    end
end)

-- The route follows the player (owner, 2026-12-03): once they have moved FOLLOW_YARDS, and at most every
-- FOLLOW_SECONDS, the steps are looked at again.  Standing still or fighting costs one position read a second.
P.FOLLOW_YARDS, P.FOLLOW_SECONDS = 40, 3
local at = {}
function P.FollowPlayer(now)
    if not (P.guide and P.guide.auto) then return false end
    if InCombatLockdown and InCombatLockdown() then return false end
    now = now or (GetTime and GetTime()) or 0
    local map, _, _, inst, wx, wy = U.PlayerPos()
    if not wx then return false end
    local newZone = (at.map and map and at.map ~= map) or (at.inst and at.inst ~= inst) or false
    if not newZone and at.x and (at.x - wx) ^ 2 + (at.y - wy) ^ 2 < P.FOLLOW_YARDS ^ 2 then return false end
    if not newZone and now - (at.t or -1e9) < P.FOLLOW_SECONDS then return false end
    at.map, at.inst, at.x, at.y, at.t = map, inst, wx, wy, now
    if NS.Auto and NS.Auto.Follow then pcall(NS.Auto.Follow, now, newZone) end
    P.Refresh()
    return true
end

-- position-based checks (R steps) — light poll
local acc = 0
NS.eventFrame:SetScript("OnUpdate", function(_, el)
    acc = acc + el
    if acc < 1.0 then return end
    acc = 0
    local okF, err = pcall(P.FollowPlayer)
    if not okF then NS:Debug("follow: " .. tostring(err)) end
    if not P.current then return end
    local a = P.current.action
    if a == "G" or a == "R" or a == "F" or a == "b" or a == "J" or a == "H" or a == "D" then if P.CheckStep(P.current) then P.MarkDone(P.current) end end
    NS:Fire("TICK")
end)

local function autoload(attempt)
    local ok, err = pcall(function()
        local id = NS.db.char.guide
        if id and G.registry[id] and G.WrongStarter(G.registry[id]) then
            -- saved before the race check: another race's starting zone is not this character's route
            NS:Print("Saved route " .. tostring(G.DisplayName(G.registry[id])) .. " is another race's start: pick this character's route.")
            NS.db.char.guide = nil
            id = nil
        end
        if id and G.registry[id] then
            P.chainLoading = true
            P.Load(id)
            P.chainLoading = nil
            return
        end
        -- A character that has never loaded a route (none saved): no route is picked and opened unasked.  The routes
        -- list opens instead, its "Recommended" section open on the closest routes for the level, at EVERY login until
        -- the player loads a route (the owner, 2026-11-12: "it should bring up the main window"; until then it opened
        -- once, and a character that closed it unpicked got a route loaded at the next login).  P.Load saves the route,
        -- so from the first load on the login loads the saved route as before.
        -- Each character's route is hand-picked (owner, 2026-11-27): no saved route, or a saved route missing from this
        -- version of the data, opens the routes list for THIS character instead of loading a guess.
        if id == nil or not G.registry[id] then
            if id ~= nil then NS:Print("Your saved guide is not in this version of the add-on; pick a guide for this character.") NS.db.char.guide = nil end
            if NS.GuideMenu and NS.GuideMenu.Show then
                NS.GuideMenu.Show()
                NS:Print("Pick a guide to start: the list is open (/cr guides opens it again).")
            else
                NS:Print("Pick a guide to start: /cr guides")
            end
            return
        end
        -- the saved route is gone from this version of the data: the closest fitting one takes its place
        local s = G.SuggestNext(nil) or G.Suggest()  -- location-aware pick at login too
        if s then P.Load(s.id)
        elseif attempt < 3 then NS:After(6, function() autoload(attempt + 1) end)  -- adapters may still be importing
        else NS:Print("No guide matched your level/faction. /cr guides") end
    end)
    if not ok then
        P.chainLoading = nil     -- the failed Load never reached the line that clears it
        NS.db.char.lastAutoloadError = tostring(err)
        NS:Error("autoload failed: " .. tostring(err))
        if attempt < 3 then NS:After(6, function() autoload(attempt + 1) end) end
    end
end
NS:On("PLAYER_READY", function()
    NS:After(2, function() autoload(1) end)
    NS:After(25, function() if NS.RunVerify then pcall(NS.RunVerify, true) end end)
    -- feature matrix for the SQL chart; silent, results live in CompletionRouteDB.featureVerify
    NS:After(30, function() if NS.RunFeatureVerify then pcall(NS.RunFeatureVerify, true) end end)
    -- Probe: the client's truth about map instances and which transit edges resolved, written to
    -- CompletionRouteDB.probe so an offline reader can compare with tools/maps_<flavor>.lua (no typing needed).
    NS:After(42, function()
        if not (CompletionRouteDB and NS.TravelGraph and NS.TravelGraph.Build) then return end
        local ok, err = pcall(function()
            local HBD = LibStub("HereBeDragons-2.0")
            local TG = NS.TravelGraph
            if not TG.built then TG.Build() end
            local probe = { at = date("%Y-%m-%d %H:%M:%S"), flavor = NS.flavor, nodes = #TG.nodes, unresolved = {}, maps = {} }
            for _, u in ipairs(TG.unresolved or {}) do probe.unresolved[#probe.unresolved + 1] = u end
            local ids = { 85, 84, 1, 18, 590, 582, 588, 622, 624, 1533, 1536, 1565, 1525, 1670, 2248, 2339, 2022, 2112, 862, 895, 1161, 1409,
                          627, 125, 630, 371, 390, 114, 117, 198, 201, 207, 249, 241, 245, 71, 81, 2354, 2432, 2424, 122, 1270, 14, 1244, 2257 }
            for _, id in ipairs(ids) do
                local info = C_Map.GetMapInfo(id)
                local wx, wy, inst = HBD:GetWorldCoordinatesFromZone(0.5, 0.5, id)
                probe.maps[#probe.maps + 1] = ("%d|%s|type %s|inst %s|%s"):format(id, info and info.name or "?", tostring(info and info.mapType), tostring(inst), wx and "ok" or "NO WORLD COORDS")
            end
            for _, t in ipairs(NS.TransitData or {}) do
                for _, side in ipairs({ t.from, t.to }) do
                    local m = NS.Util.MapIDByName(side[1])
                    if not m then probe.unresolved[#probe.unresolved + 1] = "zone name unknown: " .. tostring(side[1]) end
                end
            end
            CompletionRouteDB.probe = probe
        end)
        if not ok then CompletionRouteDB.probe = { error = tostring(err) } end
    end)
end)


-- ---------------------------------------------------------------------------
-- Access chains (Data/Access.lua): steps that unlock a place, injected before a guide that starts there
-- ---------------------------------------------------------------------------
NS.Access = {}
local Access = NS.Access
-- Which locked chain (if any) does the route from the player to `step` go through?
function Access.LockedChainTo(step)
    local R, TG = NS.Router, NS.TravelGraph
    if not (R and TG and step) then return nil end
    local tx, ty, ti = R.StepWorld(step)
    if not tx then return nil end
    local _, _, _, inst, wx, wy = NS.Util.PlayerPos()
    if not wx then return nil end
    if inst == ti then return nil end   -- already on that continent: nothing to unlock
    local ok, path = pcall(TG.FindPath, wx, wy, inst, tx, ty, ti, {})
    if not ok or not path then return nil end
    local chains = {}
    for _, leg in ipairs(path.legs or {}) do   -- chains stack (Midnight intro -> Silvermoon -> Eversong -> Harandar): keep route order
        if leg.mode == "access" and leg.data and leg.data.locked then chains[#chains + 1] = leg.data.access end
    end
    return chains[1], chains
end
function Access.ParseSteps(a, guideId)
    local out, n = {}, 0
    for line in ((a.steps or "") .. "\n"):gmatch("([^\r\n]*)\r?\n") do
        n = n + 1
        local s = NS.Guide.ParseLine(line, n, nil)
        if s then out[#out + 1] = s end
    end
    for i, s in ipairs(out) do
        s.index = i - #out - 1          -- -k .. -1
        s.guide, s.access, s.accessTitle = guideId, a.key, a.title
    end
    -- progress keys (Core/Guide.lua "Stable step keys"): the chain's own, so they do not depend on what else is in front
    NS.Guide.AssignKeys(out, "@" .. tostring(a.key) .. "/")
    if NS.CostModel then NS.CostModel.Locate(out) end
    return out
end
function Access.PrefixFor(steps, guideId)
    if not steps or #steps == 0 or not NS.AccessData then return nil end
    local first
    for _, s in ipairs(steps) do if NS.Router.StepWorld(s) then first = s break end end
    local _, chains = Access.LockedChainTo(first)
    if not chains or #chains == 0 then return nil end
    local out = {}
    for _, a in ipairs(chains) do for _, st in ipairs(Access.ParseSteps(a, guideId)) do out[#out + 1] = st end end
    local seen = {}
    for i, st in ipairs(out) do
        st.index = i - #out - 1     -- renumber the whole prefix -k .. -1
        -- a chain named twice on one route would repeat its keys: number the repeats
        local n = (seen[st.key] or 0) + 1
        seen[st.key] = n
        if n > 1 then st.key = st.key .. "#r" .. n end
    end
    return out
end
