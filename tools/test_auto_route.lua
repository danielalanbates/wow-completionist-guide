-- CompletionRoute :: tools/test_auto_route.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Offline tests of Core/AutoRoute.lua (category routing, owner spec 2026-11-27) on synthetic routes:
--   categories offered; Quests loads ONE quest at a time and picks the closest; a quest never comes before its
--   prerequisite; the next quest loads by itself after a turn-in; level gates; Dungeons collects the dungeon's quests
--   before the entrance; Items routes to the closest unowned item; Batch takes the zone's open quests together;
--   the choice is per character.
-- Run: luajit tools/test_auto_route.lua   (from repo root)
package.path = "./?.lua;" .. package.path
local ADDON, NS = "CompletionRoute", {}
dofile("tools/stubs.lua")
PLAYER = { map = 1429, x = 0.40, y = 0.60 }
PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(PLAYER.x, PLAYER.y, PLAYER.map)
local passed, failed = 0, 0
local function t(name, cond, detail)
    if cond then passed = passed + 1 print("ok   " .. name)
    else failed = failed + 1 print("FAIL " .. name .. (detail and (" :: " .. tostring(detail)) or "")) end
end
local DONE, LOG, LEVEL = {}, {}, 5
function UnitLevel() return LEVEL end
C_QuestLog.IsQuestFlaggedCompleted = function(q) return DONE[q] == true end
C_QuestLog.GetAllCompletedQuestIDs = function() local o = {} for q in pairs(DONE) do o[#o + 1] = q end return o end
C_QuestLog.IsOnQuest = function(q) return LOG[q] ~= nil end
C_QuestLog.GetLogIndexForQuestID = function(q) return LOG[q] and 1 or nil end
C_QuestLog.IsComplete = function(q) return LOG[q] == "complete" end
C_QuestLog.GetQuestObjectives = function(q) return LOG[q] == "complete" and { { finished = true, numFulfilled = 1, numRequired = 1 } } or { { finished = false, numFulfilled = 0, numRequired = 1 } } end
local function load(path) assert(loadfile("CompletionRoute/" .. path))(ADDON, NS) end
for _, f in ipairs({ "Core/Init.lua", "Core/Util.lua", "Core/Conditions.lua", "Core/Guide.lua", "Data/Taxi_tbc.lua", "Data/Transit.lua", "Data/Access.lua",
    "Data/Inns.lua", "Data/ZoneAliases.lua", "Routing/CostModel.lua", "Routing/TravelGraph.lua", "Routing/Roads.lua", "Routing/StepOrder.lua", "Routing/Router.lua",
    "Core/Account.lua", "Core/External.lua", "Core/Professions.lua", "Core/Progress.lua", "Core/Recommend.lua", "Core/AutoRoute.lua", "Core/Farm.lua" }) do load(f) end
CompletionRouteDB, CompletionRouteCharDB = nil, nil
for _, h in ipairs(NS.wowHandlers.ADDON_LOADED) do h("ADDON_LOADED", "CompletionRoute") end
NS.db.profile.routing.assumeAllTaxi = true
local printed = {}
NS.Print, NS.Debug = function(_, m) printed[#printed + 1] = tostring(m) end, function() end
local errs = {}
NS.Error = function(_, m) errs[#errs + 1] = tostring(m) end
local G, P, A, U = NS.Guide, NS.Progress, NS.Auto, NS.Util
NS.TravelGraph.Build()

-- Elwynn (1429): quest 101 near the player, 102 far, 103 needs 102, 104 needs level 10
G.Register({ id = "t:quests", name = "Test Quests", type = "Quests", zone = 1429, minlevel = 1, maxlevel = 10, text = table.concat({
    "A Far One|QID|102|M|80.0,80.0|Z|1429; Elwynn Forest|",
    "C Far One|QID|102|M|81.0,80.0|Z|1429; Elwynn Forest|",
    "T Far One|QID|102|M|80.0,80.0|Z|1429; Elwynn Forest|",
    "A Near One|QID|101|M|41.0,60.0|Z|1429; Elwynn Forest|",
    "C Near One|QID|101|M|42.0,61.0|Z|1429; Elwynn Forest|",
    "T Near One|QID|101|M|41.0,60.0|Z|1429; Elwynn Forest|",
    "A Follow-up|QID|103|PRE|102|M|40.5,60.5|Z|1429; Elwynn Forest|",
    "T Follow-up|QID|103|M|40.5,60.5|Z|1429; Elwynn Forest|",
    "A Later|QID|104|LVL|10|M|40.2,60.1|Z|1429; Elwynn Forest|",
    "T Later|QID|104|M|40.2,60.1|Z|1429; Elwynn Forest|",
}, "\n") })
G.Register({ id = "t:dungeon", name = "Test Dungeon", type = "Dungeons", instance = "Dungeon", zone = 1429, minlevel = 1, maxlevel = 20, text = table.concat({
    "A Dungeon Quest|QID|201|M|45.0,60.0|Z|1429; Elwynn Forest|",
    "A Dungeon Quest Two|QID|202|M|60.0,60.0|Z|1429; Elwynn Forest|",
    "D Enter The Test Dungeon|M|70.0,70.0|Z|1429; Elwynn Forest|",
    "C Dungeon Quest|QID|201|M|70.0,70.0|Z|1429; Elwynn Forest|",
    "C Dungeon Quest Two|QID|202|M|70.0,70.0|Z|1429; Elwynn Forest|",
    "T Dungeon Quest|QID|201|M|45.0,60.0|Z|1429; Elwynn Forest|",
    "T Dungeon Quest Two|QID|202|M|60.0,60.0|Z|1429; Elwynn Forest|",
}, "\n") })
G.Register({ id = "t:items", name = "Test Items", type = "Pets", zone = 1429, minlevel = 1, maxlevel = 20, text = table.concat({
    "$ Far Chest|L|9002 1|M|85.0,85.0|Z|1429; Elwynn Forest|",
    "B Near Bread|ITEM|9001|M|40.1,60.1|Z|1429; Elwynn Forest|",
}, "\n") })
-- Items come ONLY from the AllTheThings list (Data/ATTItems_<flavor>.lua); the route items above must NOT appear
NS.ATTItemsData = table.concat({
    "9101,i,9101,0,1429,85.0,85.0,g,1",      -- far chest
    "9102,s,555,0,1429,40.1,60.1,c,2",       -- near: an appearance (transmog source 555)
    "9103,m,777,1,1429,40.0,60.0,c,3",       -- Horde-only mount: hidden for an Alliance character
}, "\n")
BAGS = {}
C_Item = C_Item or {}
C_Item.GetItemCount = function(id) return BAGS[id] or 0 end

local function cats() local s = {} for _, c in ipairs(A.Categories()) do s[c] = true end return s end
local c = cats()
t("categories: Quests, Dungeons, Items offered; no Gold", c.Quests and c.Dungeons and c.Items and not c.Gold)
t("categories: no Achievements / Legacy without routes", not c.Achievements and not c["Legacy Points"])

local function quests()
    local s = {}
    for _, st in ipairs(P.steps or {}) do for _, q in ipairs(st.qid or {}) do s[q] = true end end
    local n = 0 for _ in pairs(s) do n = n + 1 end
    return s, n
end
t("start Quests", A.Start("quests"))
local qs, n = quests()
t("one quest at a time", n == 1, n)
t("the closest quest first (101)", qs[101], next(qs))
t("route is the category route", P.guide and P.guide.auto == "Quests")
t("choice is per character", NS.db.char.auto and NS.db.char.auto.cat == "Quests")
-- play quest 101
LOG[101] = "log" P.Refresh()
LOG[101] = "complete" P.Refresh()
LOG[101] = nil DONE[101] = true P.Refresh()
qs = quests()
t("next quest loads by itself after the turn-in (102, not 103 before its prerequisite)", qs[102] and not qs[103], next(qs))
LOG[102] = "complete" P.Refresh()
LOG[102] = nil DONE[102] = true P.Refresh()
qs = quests()
t("the follow-up opens once its prerequisite is done", qs[103], next(qs))
LOG[103] = "complete" P.Refresh() LOG[103] = nil DONE[103] = true P.Refresh()
t("level gate: 104 (level 10) not offered at level 5", P.current == nil, P.current and P.current.title)
LEVEL = 10 P.Refresh()
qs = quests()
t("level gate opens at level 10", qs[104], next(qs))
t("no errors in Quests", #errs == 0, errs[1])

-- Dungeons: both quests before the entrance
LEVEL = 10
t("start Dungeons", A.Start("dungeons"))
local seen = {}
for _ = 1, 12 do
    local s = P.current
    if not s then break end
    seen[#seen + 1] = s.action .. (s.qid and s.qid[1] or "")
    if s.action == "A" then LOG[s.qid[1]] = "log"
    elseif s.action == "C" then LOG[s.qid[1]] = "complete"
    elseif s.action == "T" then LOG[s.qid[1]] = nil DONE[s.qid[1]] = true
    else P.MarkDone(s) end
    P.Refresh()
end
local order = table.concat(seen, ",")
local enter = order:find("D")
t("dungeon: every quest accepted before the entrance", enter and order:find("A201") < enter and order:find("A202") < enter, order)
t("dungeon: turn-ins after the run", order:find("T201") and order:find("T201") > enter, order)
t("dungeon finished and recorded", NS.db.char.auto.done.Dungeons["t:dungeon"] == true)

-- Dungeons: a dungeon whose run is level-gated is skipped for now, never recorded as done
G.Register({ id = "t:dungeon2", name = "Gated Dungeon", type = "Dungeons", instance = "Dungeon", zone = 1429, minlevel = 1, maxlevel = 20, text = table.concat({
    "A Gated Quest|QID|301|M|44.0,60.0|Z|1429; Elwynn Forest|",
    "D Enter Gated|LVL|30|M|72.0,72.0|Z|1429; Elwynn Forest|",
    "T Gated Quest|QID|301|LVL|30|M|44.0,60.0|Z|1429; Elwynn Forest|",
}, "\n") })
A.Invalidate()
t("start Dungeons (gated)", A.Start("dungeons") ~= nil)
for _ = 1, 6 do
    local s = P.current
    if not s then break end
    if s.action == "A" then LOG[s.qid[1]] = "log" else P.MarkDone(s) end
    P.Refresh()
end
t("gated dungeon: quest collected", LOG[301] ~= nil)
t("gated dungeon: not recorded as done", NS.db.char.auto.done.Dungeons["t:dungeon2"] ~= true, tostring(NS.db.char.auto.done.Dungeons["t:dungeon2"]))
A.Start("dungeons")
t("gated dungeon: re-checked on a new start, still not done", NS.db.char.auto.done.Dungeons["t:dungeon2"] ~= true)
-- per character: a second character starts with no progress
local saved = NS.db.char
NS.db.char = {}
t("per character: fresh character has no category / progress", A.Store().cat == nil and next(A.Store().done) == nil)
NS.db.char = saved
t("per character: first character keeps its progress", A.Store().done.Dungeons["t:dungeon"] == true)

-- Items
NS.db.char = {}
A.Invalidate()
t("start Items (appearances)", A.Start("items", "s"))
local function curItem() return A.current and A.current.item end
t("items: closest unowned AllTheThings item first (appearance)", curItem() == 9102, curItem())
t("items: the step names the item", (G.StepTitle(A.current.steps[1]) or ""):find("^Collect ") ~= nil, A.current and A.current.steps[1].title)
OWNED_SOURCES = { [555] = true }
C_TransmogCollection = { PlayerHasTransmogItemModifiedAppearance = function(id) return OWNED_SOURCES[id] or false end }
P.Refresh()
t("items: collected appearance -> no other appearance is left (the chest is not an appearance)", curItem() == nil, curItem())
local ids = {} for _, u in ipairs(A.ItemUnits()) do ids[#ids + 1] = u.item end
table.sort(ids)
t("items: only AllTheThings items, faction-filtered", #ids == 2 and ids[1] == 9101 and ids[2] == 9102, table.concat(ids, ","))

-- Batch (fresh quests: 301/302 open in Elwynn, 303 needs 302, 304 in another zone)
G.Register({ id = "t:batch", name = "Batch Quests", type = "Quests", zone = 1429, minlevel = 1, maxlevel = 10, text = table.concat({
    "A B1|QID|301|M|43.0,60.0|Z|1429; Elwynn Forest|", "T B1|QID|301|M|43.0,60.0|Z|1429; Elwynn Forest|",
    "A B2|QID|302|M|45.0,60.0|Z|1429; Elwynn Forest|", "T B2|QID|302|M|45.0,61.0|Z|1429; Elwynn Forest|",
    "A B3|QID|303|PRE|302|M|44.0,60.0|Z|1429; Elwynn Forest|", "T B3|QID|303|M|44.0,60.0|Z|1429; Elwynn Forest|",
    "A B4|QID|304|M|50.0,50.0|Z|1436; Westfall|", "T B4|QID|304|M|50.0,50.0|Z|1436; Westfall|",
}, "\n") })
DONE[101], DONE[102], DONE[103], DONE[104] = true, true, true, true
LOG[301] = nil        -- left in the log by the gated dungeon above
NS.db.char = {}
A.Invalidate()
A.SetBatch(true)
t("batch: on", A.BatchOn())
t("start Quests batched", A.Start("quests"))
local qs = {}
for _, u in ipairs(A.current and A.current.batch or {}) do qs[u.q] = true end
t("batch: open quests of the zone together (301, 302)", qs[301] and qs[302], A.current and A.current.key)
t("batch: prerequisite / other-zone quests left out", not qs[303] and not qs[304])
local st = P.guide and P.guide.steps or {}
t("batch: accepts come first", st[1] and st[1].action == "A" and st[2] and st[2].action == "A", st[1] and st[1].action)
DONE[301], DONE[302] = true, true
P.Refresh()
t("batch: done batch moves on (303 now open)", A.current and (A.current.q == 303 or (A.current.batch and A.current.batch[1].q == 303)), A.current and A.current.key)
A.SetBatch(false)
t("batch: off", not A.BatchOn())

-- Account scope (owner, 2026-11-29): a quest another character finished - our own record or one another addon saved
-- (Core/External.lua) - is skipped by the Quests route in the wider scopes, even with a walk step left, and is never
-- written into this character's done list, so "This character" brings it back.
for _, q in ipairs({ 101, 102, 103, 104, 301, 302, 303, 304 }) do DONE[q] = true end
G.Register({ id = "t:acct", name = "Test Account", type = "Quests", zone = 1429, minlevel = 1, maxlevel = 10, text = table.concat({
    "A Alt Did This|QID|901|M|40.3,60.2|Z|1429; Elwynn Forest|",
    "R Walk to the camp|QID|901|M|40.1,60.0|Z|1429; Elwynn Forest|",
    "T Alt Did This|QID|901|M|40.3,60.2|Z|1429; Elwynn Forest|",
    "A Imported Alt Did This|QID|902|M|50.0,60.0|Z|1429; Elwynn Forest|",
    "T Imported Alt Did This|QID|902|M|50.0,60.0|Z|1429; Elwynn Forest|",
    "A Nobody Did This|QID|903|M|70.0,60.0|Z|1429; Elwynn Forest|",
    "T Nobody Did This|QID|903|M|70.0,60.0|Z|1429; Elwynn Forest|",
}, "\n") })
NS.db.global.chars["Alt-Elsewhere"] = { name = "Alt", realm = "Elsewhere", quests = { [901] = true }, done = {}, skipped = {} }
NS.db.global.external = { att = { ["Player-9"] = { name = "Imported", realm = "Other", source = "att", quests = { [902] = true }, count = 1 } }, datastore = {} }
NS.External.gen = NS.External.gen + 1
A.SetBatch(false)
NS.Account.SetScope("char")
A.Start("quests")
qs = quests()
t("account: 'This character' still offers the alt's quest (901)", qs[901], next(qs))
NS.Account.SetScope("account") P.Refresh(true)
qs = quests()
t("account: the route moves past quests other characters did, own and imported (903 next)", qs[903] and not qs[901] and not qs[902], next(qs))
local dq = A.Store().done.Quests or {}
local recorded = false
for k in pairs(dq) do if k == "q901" or k == "q902" or k == 901 or k == 902 then recorded = true end end
t("account: nothing an alt did is recorded done for this character", not recorded)
NS.db.profile.externalQuests = false NS.Account.ClearCompletionCaches()
A.Start("quests")
qs = quests()
t("account: imported data switched off brings the imported alt's quest back (902)", qs[902], next(qs))
NS.db.profile.externalQuests = nil
NS.Account.SetScope("char") A.Start("quests")
qs = quests()
t("account: back on 'This character' the alt's quest comes back (901)", qs[901], next(qs))
A.SetBatch(true) NS.Account.SetScope("account") A.Start("quests")
qs = quests()
t("account + batch: the batch leaves out quests other characters did", not qs[901] and not qs[902] and qs[903], next(qs))
A.SetBatch(false) NS.Account.SetScope("char")
t("no errors in Account scope", #errs == 0, errs[1])

-- One step at a time (owner, 2026-12-02): the nearest step that may be done now, with no travel-graph searches.
local function steps(lines)
    local out = {}
    for i, l in ipairs(lines) do out[i] = G.ParseLine(l, i) out[i].index = i out[i].guide = { id = "t:near" } end
    return out
end
local near = steps({
    "A Far|QID|801|M|70.0,60.0|Z|1429; Elwynn Forest|",
    "A Near|QID|802|M|41.0,60.0|Z|1429; Elwynn Forest|",
    "C Far|QID|801|M|40.0,60.0|Z|1429; Elwynn Forest|",       -- at the player's feet, but its quest is not taken yet
    "T Near|QID|802|M|41.0,60.0|Z|1429; Elwynn Forest|",
})
local fp, searches = NS.TravelGraph.FindPath, 0
NS.TravelGraph.FindPath = function(...) searches = searches + 1 return fp(...) end
local o = NS.StepOrder.Nearest(near, NS.Router)
t("nearest: the closest step that may be done now comes first", o[1] == near[2], o[1].action .. " " .. o[1].title)
t("nearest: an objective never comes before its accept, however close", o[1] ~= near[3])
t("nearest: every step stays in the list", #o == #near)
local two = steps({ "A One|QID|811|M|41.0,60.0|Z|1429; Elwynn Forest|", "A Two|QID|812|M|41.2,60.0|Z|1429; Elwynn Forest|" })
t("nearest: the step on screen is kept when another is barely closer", NS.StepOrder.Nearest(two, NS.Router, two[2])[1] == two[2])
t("nearest: a clearly closer step replaces it", NS.StepOrder.Nearest(near, NS.Router, near[1])[1] == near[2])
t("nearest: no path searches", searches == 0, searches)
NS.TravelGraph.FindPath = fp

-- a batch takes the nearest quests of the zone, not the first ones in data order
local lines = {}
for i = 1, 20 do          -- 821..840: data order runs from the far end towards the player
    local x = 44 - i * 0.2
    lines[#lines + 1] = ("A Q%d|QID|%d|M|%.1f,60.0|Z|1429; Elwynn Forest|"):format(i, 820 + i, x)
    lines[#lines + 1] = ("T Q%d|QID|%d|M|%.1f,60.0|Z|1429; Elwynn Forest|"):format(i, 820 + i, x)
end
local pool = {}
for i = 1, 20 do
    local u = { key = "q" .. i, cat = "Quests", q = 820 + i, pre = {}, steps = steps({ lines[2 * i - 1], lines[2 * i] }) }
    pool[#pool + 1] = u
end
local batch = A.MakeBatch(pool, pool[20], pool[20].steps[1])
local got = {}
for _, u in ipairs(batch.batch or {}) do got[u.q] = true end
t("batch: capped", #(batch.batch or {}) == A.BATCH_MAX, #(batch.batch or {}))
t("batch: the nearest quests are in, the farthest out", got[840] and got[839] and not got[821] and not got[822])
local function unit(q, lines) return { key = "q" .. q, cat = "Quests", q = q, pre = {}, steps = steps(lines) } end
local hub = unit(861, { "A Hub|QID|861|M|40.0,60.0|Z|1429; Elwynn Forest|", "T Hub|QID|861|M|40.0,60.0|Z|1429; Elwynn Forest|" })
local beside = unit(862, { "A Beside|QID|862|M|41.0,60.0|Z|1429; Elwynn Forest|", "T Beside|QID|862|M|42.0,60.0|Z|1429; Elwynn Forest|" })
local farStart = unit(863, { "A Far start|QID|863|M|60.0,60.0|Z|1429; Elwynn Forest|" })
local farGoal = unit(864, { "A Far goal|QID|864|M|40.5,60.0|Z|1429; Elwynn Forest|", "C Far goal|QID|864|M|90.0,60.0|Z|1429; Elwynn Forest|" })
local b = A.MakeBatch({ hub, beside, farStart, farGoal }, hub, hub.steps[1])
got = {}
for _, u in ipairs(b.batch or {}) do got[u.q] = true end
t("batch: a quest that starts far away stays out", got[861] and got[862] and not got[863])
t("batch: a quest whose objective is far away stays out", not got[864])
local taken = unit(865, { "C Taken|QID|865|M|52.0,60.0|Z|1429; Elwynn Forest|", "T Taken|QID|865|M|40.0,60.0|Z|1429; Elwynn Forest|" })
LOG[865] = "log"
b = A.MakeBatch({ hub, taken }, hub, hub.steps[1])
t("batch: an accepted quest within reach joins, though its objective is past the start range", b.batch and b.batch[2] == taken)
LOG[865] = nil

-- Trade quests (owner, 2026-12-02): hidden without the profession, the skill or the specialization
local Prof, SPELLS = NS.Professions, {}
local rankNow, realSkill, realKnows, realHas = 0, Prof.Skill, Prof.KnowsSpell, Prof.HasRank
Prof.Skill = function(name) if name == "Engineering" then return rankNow end return 0 end
Prof.KnowsSpell = function(id) return SPELLS[id] or false end
Prof.HasRank = function() return false end
NS.QuestReq = { [951] = "202:200:0", [952] = "202:200:20222" }
local plain = { action = "A", qid = { 950 } }
local eng = { action = "A", qid = { 951 } }
local goblin = { action = "A", qid = { 952 } }
local C = NS.Cond
t("trade: a quest with no requirement is offered", C.StepApplies(plain))
t("trade: hidden without the profession", not C.StepApplies(eng) and not C.StepApplies(goblin))
rankNow = 150
t("trade: hidden below the skill needed", not C.StepApplies(eng))
rankNow = 210
t("trade: offered at the skill needed", C.StepApplies(eng))
t("trade: a specialization quest stays hidden without the specialization", not C.StepApplies(goblin))
SPELLS[20222] = true
t("trade: offered with the specialization", C.StepApplies(goblin))
rankNow, SPELLS[20222] = 0, nil
LOG[951] = "log"
t("trade: a quest already taken is never hidden", C.StepApplies(eng))
LOG[951] = nil
rankNow = nil
t("trade: skill unreadable and no rank spell: hidden", not C.StepApplies(eng))
Prof.Skill, Prof.KnowsSpell, Prof.HasRank, NS.QuestReq = realSkill, realKnows, realHas, nil

-- XP quests only, level range, holiday quests (owner, 2026-12-02)
NS.QuestLevel = { [871] = 1000 + 6, [872] = 1000 + 1, [873] = 1000 + 20, [874] = 12000 + 12, [875] = 1000 + 6 }
NS.QuestEvent = { [875] = true }
local function q(id) return { q = id, cat = "Quests" } end
local was = UnitLevel
UnitLevel = function() return 12 end
NS.db.profile.xpOnly = nil
t("xp: on unless unticked", A.XPOnly())
t("xp: a grey quest is left out", not A.Offer(q(872)))
t("xp: a quest far above is left out", not A.Offer(q(873)))
t("xp: a quest in range is offered", A.Offer(q(874)))
t("xp: no data, offered", A.Offer(q(999)))
t("xp: a holiday quest is left out", not A.Offer(q(875)))
NS.db.profile.xpOnly = false
t("xp: unticked, grey quests return", A.Offer(q(872)))
t("xp: unticked, too high and holiday stay out", not A.Offer(q(873)) and not A.Offer(q(875)))
NS.db.profile.xpOnly = nil
LOG[872] = "log"
t("xp: an unfinished grey quest in the log is left out", not A.Offer(q(872)))
LOG[872] = "complete"
t("xp: a finished one is still turned in", A.Offer(q(872)))
LOG[872] = nil
UnitLevel, NS.QuestLevel, NS.QuestEvent = was, nil, nil

-- objectives are found by name: the guide numbers them 1, 2 but the game lists them the other way round
local realObj = C_QuestLog.GetQuestObjectives
C_QuestLog.GetQuestObjectives = function() return {
    { text = "Palemane Skinner slain: 8/8", finished = true, numFulfilled = 8, numRequired = 8 },
    { text = "Palemane Tanner slain: 0/10", finished = false, numFulfilled = 0, numRequired = 10 } } end
LOG[881] = "log"
local tanner = steps({ "C Sharing|QID|881|QO|1|T|Palemane Tanner|M|36.0,66.0|Z|1429; Elwynn Forest|" })[1]
local skinner = steps({ "C Sharing|QID|881|QO|2|T|Palemane Skinner|M|32.0,63.0|Z|1429; Elwynn Forest|" })[1]
t("objective by name: the finished one is done, whatever its number", P.CheckStep(skinner) == true)
t("objective by name: the unfinished one is not", not P.CheckStep(tanner))
local unnamed = steps({ "C Sharing|QID|881|QO|1|M|36.0,66.0|Z|1429; Elwynn Forest|" })[1]
t("objective without a name: the number decides", P.CheckStep(unnamed) == true)
LOG[881] = nil
C_QuestLog.GetQuestObjectives = realObj

-- every step one-step mode can choose is checked, not only the first 40
local many = {}
for i = 1, 30 do
    many[#many + 1] = ("A M%d|QID|%d|M|%.1f,70.0|Z|1429; Elwynn Forest|"):format(i, 1000 + i, 30 + i * 0.1)
    many[#many + 1] = ("T M%d|QID|%d|M|%.1f,70.0|Z|1429; Elwynn Forest|"):format(i, 1000 + i, 30 + i * 0.1)
end
local long = steps(many)
local g = { id = "auto:quests", auto = "Quests", type = "Quests", name = "Quests", steps = long }
for i, s in ipairs(long) do s.guide, s.key = g.id, "m" .. i end
local had = G.registry[g.id]
G.registry[g.id] = g
P.guide, P.steps, P.baseSteps, P.cursor, P.prefilled, P.current = g, long, long, nil, nil, nil
LOG[1030] = "log"            -- the 59th step's accept is already in the log
g.unit = nil
P.Refresh()
t("a step past the 40th that is already done is ticked, not offered", P.IsDone(long[59]))
LOG[1030] = nil
G.registry[g.id] = had

-- Batch steps (owner, 2026-12-02): everything doable in the same spot is listed
do
    local lines = {
        "C Here|QID|1101|QO|1|T|Gnoll|M|40.0,60.0|Z|1429; Elwynn Forest|",
        "C Overlap|QID|1102|QO|1|T|Boar|M|40.8,60.5|Z|1429; Elwynn Forest|",
        "C Far away|QID|1103|QO|1|T|Murloc|M|70.0,60.0|Z|1429; Elwynn Forest|",
        "C Finished|QID|1104|QO|1|T|Wolf|M|40.2,60.2|Z|1429; Elwynn Forest|",
        "T Done quest|QID|1105|M|40.1,60.0|Z|1429; Elwynn Forest|",
        "A New one|QID|1106|M|40.1,60.1|Z|1429; Elwynn Forest|",
    }
    local list = steps(lines)
    local g = { id = "t:together", type = "Quests", name = "Together", steps = list }
    for i, s in ipairs(list) do s.guide, s.key = g.id, "g" .. i end
    G.registry[g.id] = g
    P.guide, P.steps, P.baseSteps, P.cursor = g, list, list, nil
    local names = { [1101] = "Gnoll", [1102] = "Boar", [1103] = "Murloc", [1104] = "Wolf", [1107] = "Kobold" }
    local realObj, realLog = C_QuestLog.GetQuestObjectives, U.LogQuests
    C_QuestLog.GetQuestObjectives = function(q)
        local done = q == 1104
        return names[q] and { { text = names[q] .. " slain: " .. (done and "5/5" or "1/5"), finished = done, numFulfilled = done and 5 or 1, numRequired = 5 } } or {}
    end
    U.LogQuests = function() return { 1101, 1102, 1103, 1104, 1105, 1107 } end
    for _, q in ipairs({ 1101, 1102, 1103, 1104, 1107 }) do LOG[q] = "log" end
    LOG[1105] = "complete"
    local function texts()
        local got = {}
        for _, e in ipairs(P.FindTogether(list[1])) do got[#got + 1] = e.text end
        return table.concat(got, " | ")
    end
    local got = texts()
    t("batch steps: an overlapping objective is listed with its count", got:find("Boar slain: 1/5", 1, true), got)
    t("batch steps: the current step is not repeated", not got:find("Gnoll", 1, true), got)
    t("batch steps: a far area is left out", not got:find("Murloc", 1, true), got)
    t("batch steps: a finished objective is left out", not got:find("Wolf", 1, true), got)
    t("batch steps: a turn-in and an accept at the same camp", got:find("Turn in", 1, true) and got:find("Accept", 1, true), got)
    -- a quest the guide has no area for, shown by the game's own marker
    t("batch steps: no marker, not listed", not got:find("Kobold", 1, true), got)
    C_QuestLog.GetQuestsOnMap = function() return { { questID = 1107, x = 0.401, y = 0.601 } } end
    got = texts()
    t("batch steps: the game's quest marker brings in a quest without guide points", got:find("Kobold slain", 1, true), got)
    C_QuestLog.GetQuestsOnMap = nil
    NS.db.profile.batchSteps = false
    t("batch steps: unticked, nothing is listed", #P.FindTogether(list[1]) == 0)
    NS.db.profile.batchSteps = nil
    t("batch steps: on unless unticked", P.BatchStepsOn())
    C_QuestLog.GetQuestObjectives, U.LogQuests = realObj, realLog
    for q = 1101, 1107 do LOG[q] = nil end
    G.registry[g.id] = nil
end

-- counts on every line, the arrow's text when there, and quest dialogue (owner, 2026-12-02)
do
    local function obj(text, got, need) return { text = text, numFulfilled = got, numRequired = need, finished = got >= need } end
    local text, name = P.ObjectiveText(obj("Palemane Poacher slain: 2/5", 2, 5))
    t("count: trailing form", text == "Palemane Poacher slain: 2/5" and name == "Palemane Poacher", text)
    text, name = P.ObjectiveText(obj("2/5 Palemane Poacher slain", 2, 5))
    t("count: leading form reads the same", text == "Palemane Poacher slain: 2/5" and name == "Palemane Poacher", text)
    text, name = P.ObjectiveText(obj("0/8 Windfury Talon", 0, 8))
    t("count: an item is counted, not named as a target", text == "Windfury Talon: 0/8" and name == nil, text)

    local one = steps({ "C Sharing|QID|1201|QO|1|M|40.0,60.0|Z|1429; Elwynn Forest|N|Poacher slain (5)|" })[1]
    one.guide, one.key = "t:near", "n1"
    local realObj = C_QuestLog.GetQuestObjectives
    C_QuestLog.GetQuestObjectives = function() return { obj("Poacher slain: 2/5", 2, 5) } end
    local e = P.StepEntry(one)
    t("entry: the live count, and the note that only repeats it is left out", e.text == "Poacher slain: 2/5" and e.note == nil, tostring(e.text) .. " / " .. tostring(e.note))
    local long = steps({ "C Dig|QID|1202|M|40.0,60.0|Z|1429; Elwynn Forest|N|Look under the third wagon behind the camp.|" })[1]
    t("entry: a counted objective stays one line", P.StepEntry(long).note == nil)
    C_QuestLog.GetQuestObjectives = function() return {} end
    t("entry: with no count from the game, the guide's note is kept", (P.StepEntry(long).note or ""):find("third wagon", 1, true) ~= nil)
    C_QuestLog.GetQuestObjectives = function() return { obj("Poacher slain: 2/5", 2, 5) } end

    P.current, P.nowText = one, P.StepEntry(one).text
    NS.Router.Invalidate()
    local rec = NS.Router.Recommendation()
    t("arrow: at the spot it names the objective with its count", rec and rec.text == "Poacher slain: 2/5", rec and rec.text)
    local far = steps({ "C Sharing|QID|1201|QO|1|M|75.0,60.0|Z|1429; Elwynn Forest|" })[1]
    far.title = "Sharing"
    P.current = far
    NS.Router.Invalidate()
    rec = NS.Router.Recommendation()
    t("arrow: farther off it still says where to go", rec and rec.text ~= "Poacher slain: 2/5", rec and rec.text)
    C_QuestLog.GetQuestObjectives = realObj

    load("Core/QuestAuto.lua")
    local QA = NS.QuestAuto
    NS.db.profile.autoAccept, NS.db.profile.autoTurnin, NS.db.profile.dialogueAsked = false, false, nil
    QA.FirstRun()
    t("dialogue: switched on once for a profile that had it off", QA.DialogueOn())
    QA.SetDialogue(false)
    QA.FirstRun()
    t("dialogue: unticked stays unticked", not QA.DialogueOn())
    QA.SetDialogue(true)
    local w = { quests = {}, noAccept = {}, noTurnin = {}, any = true }
    NS.QuestLevel, NS.QuestEvent = { [1301] = 1000 + 5, [1302] = 20000 + 22 }, { [1303] = true }
    t("dialogue: Quests route takes any quest the NPC has that suits you", QA.CanAccept(1301, {}, w))
    t("dialogue: not one too high, nor a holiday quest", not QA.CanAccept(1302, {}, w) and not QA.CanAccept(1303, {}, w))
    t("dialogue: not one that costs gold or repeats", not QA.CanAccept(1301, { money = 100 }, w) and not QA.CanAccept(1301, { repeatable = true }, w))
    t("dialogue: any finished quest is turned in", QA.CanTurnIn(1399, w))
    w.noTurnin[1399] = true
    t("dialogue: but not a turn-in you skipped", not QA.CanTurnIn(1399, w))
    w.any = false
    t("dialogue: other guides keep to their next steps", not QA.CanAccept(1301, {}, w))
    NS.QuestLevel, NS.QuestEvent = nil, nil
end

-- Owner, 2026-12-03 (Mira Stone): sent to accept Thunderhorn Totem while Winterhoof Cleansing was still unfinished in
-- the log, and quests with no objective step in the data were offered for turn-in with their objectives open.
do
    for k in pairs(LOG) do LOG[k] = nil end
    LEVEL = 10
    NS.db.char = {}
    NS.db.profile.externalQuests = nil
    G.Register({ id = "t:chain", name = "Chain", type = "Quests", zone = 1429, minlevel = 1, maxlevel = 20, text = table.concat({
        "A First|QID|1001|M|40.1,60.0|Z|1429; Elwynn Forest|",
        "C First|QID|1001|M|60.0,60.0|Z|1429; Elwynn Forest|",
        "T First|QID|1001|M|40.1,60.0|Z|1429; Elwynn Forest|",
        "A Second|QID|1002|PRE|1001|M|40.0,60.0|Z|1429; Elwynn Forest|",
        "T Second|QID|1002|M|40.0,60.0|Z|1429; Elwynn Forest|",
    }, "\n") })
    G.Register({ id = "t:noobj", name = "No objective data", type = "Quests", zone = 1429, minlevel = 1, maxlevel = 20, text = table.concat({
        "A Harpies|QID|1003|M|90.0,90.0|Z|1429; Elwynn Forest|",
        "T Harpies|QID|1003|M|90.0,90.0|Z|1429; Elwynn Forest|",
    }, "\n") })
    local keep = {}
    for _, id in ipairs(G.list) do keep[#keep + 1] = id end
    for i = #G.list, 1, -1 do local id = G.list[i] if id ~= "t:chain" and id ~= "t:noobj" then table.remove(G.list, i) end end
    A.Invalidate()
    LOG[1001] = "log"
    A.Start("quests")
    t("chain: a follow-up is not offered while its prerequisite is only in the log",
        P.current and P.current.qid[1] == 1001 and P.current.action == "C", P.current and (P.current.action .. " " .. P.current.title))
    t("chain: PRE needs the turn-in", not NS.Cond.StepApplies(G.Steps("t:chain")[4]))
    LOG[1001] = "complete" P.Refresh()
    t("chain: objectives done -> turn in first", P.current and P.current.action == "T" and P.current.qid[1] == 1001, P.current and P.current.title)
    LOG[1001] = nil DONE[1001] = true P.Refresh()
    t("chain: then the follow-up is offered", P.current and P.current.action == "A" and P.current.qid[1] == 1002, P.current and P.current.title)
    DONE[1002] = true LOG[1003] = "log"
    A.Start("quests")
    local s = P.current
    t("no objective data: an unfinished quest is not offered for turn-in", s and s.action == "C" and s.standsFor and s.qid[1] == 1003,
        s and (s.action .. " " .. s.title))
    t("no objective data: no made-up point", s and not s.coords)
    t("no objective data: nothing saved as done", s and not NS.db.char.stepDone or not (NS.Account.me.stepDone["auto:quests"] or {})[s.key])
    C_QuestLog.GetQuestsOnMap = function() return { { questID = 1003, x = 0.55, y = 0.61 } } end
    P.Refresh()
    s = P.current
    t("no objective data: the game's own marker is used", s and s.coords and s.coords[1].x == 0.55 and s.zone == 1429)
    C_QuestLog.GetQuestsOnMap = nil
    NS.ObjSpots = { [1003] = "1:1429:62.5:44.0" }
    P.Refresh()
    s = P.current
    t("no objective data: else the shipped spawn point", s and s.coords and math.abs(s.coords[1].x - 0.625) < 1e-9 and s.zone == 1429,
        s and s.coords and s.coords[1].x)
    NS.ObjSpots = nil
    LOG[1003] = "complete" P.Refresh()
    t("no objective data: complete -> the turn-in itself", P.current and P.current.action == "T" and not P.current.standsFor, P.current and P.current.title)
    -- another character finished it: skipped in wider scopes even if picked up; kept in "This character"
    NS.db.global.chars["Alt-Elsewhere"] = { name = "Alt", realm = "Elsewhere", quests = { [1003] = true }, done = {}, skipped = {} }
    NS.External.gen = NS.External.gen + 1 NS.Account.ClearCompletionCaches()
    LOG[1003] = "log"
    NS.Account.SetScope("account") A.Start("quests")
    t("account: a quest picked up in this character's log is skipped when an alt already did it",
        not (P.current and P.current.qid and P.current.qid[1] == 1003), P.current and P.current.title)
    NS.Account.SetScope("char") A.Start("quests")
    t("account: switching back to This character brings the log quest back",
        P.current and P.current.qid and P.current.qid[1] == 1003, P.current and P.current.title)
    DONE[1003] = true A.Start("quests")
    t("done: a quest picked up in the log that this character already completed is skipped",
        not (P.current and P.current.qid and P.current.qid[1] == 1003), P.current and P.current.title)
    DONE[1003] = nil LOG[1003] = nil
    NS.db.global.chars["Alt-Elsewhere"] = nil
    for i = #G.list, 1, -1 do table.remove(G.list, i) end
    for i, id in ipairs(keep) do G.list[i] = id end
    t("no errors in today's cases", #errs == 0, errs[1])
end

-- Dungeons: a lead-up quest the dungeon's guide misses is collected from the quest data, chain and all
do
    for k in pairs(LOG) do LOG[k] = nil end
    G.Register({ id = "t:leadq", name = "Lead-up quests", type = "Quests", zone = 1429, minlevel = 1, maxlevel = 20, text = table.concat({
        "A Root|QID|2001|M|41.0,60.0|Z|1429; Elwynn Forest|", "T Root|QID|2001|M|41.0,60.0|Z|1429; Elwynn Forest|",
        "A Middle|QID|2002|PRE|2001|M|42.0,60.0|Z|1429; Elwynn Forest|", "T Middle|QID|2002|M|42.0,60.0|Z|1429; Elwynn Forest|",
    }, "\n") })
    G.Register({ id = "t:leaddungeon", name = "Lead-up Dungeon", type = "Dungeons", instance = "Dungeon", zone = 1429, minlevel = 1, maxlevel = 20, text = table.concat({
        "A Needs Lead|QID|2003|PRE|2002|M|45.0,60.0|Z|1429; Elwynn Forest|",
        "D Enter Lead|M|70.0,70.0|Z|1429; Elwynn Forest|",
        "T Needs Lead|QID|2003|M|45.0,60.0|Z|1429; Elwynn Forest|",
    }, "\n") })
    A.Invalidate()
    local du = A.DungeonUnits(G.registry["t:leaddungeon"])
    local got = {}
    for _, u in ipairs(du.gather) do got[u.q] = u.cat end
    t("dungeon: missing lead-up quests are collected, whole chain", got[2001] == "Dungeons" and got[2002] == "Dungeons" and got[2003] == "Dungeons",
        tostring(got[2001]) .. " " .. tostring(got[2002]))
    local u = A.PickClosest(du.gather)
    t("dungeon: the chain is taken from its start", u and u.q == 2001, u and u.q)
end

-- a quest in the log is never "done": not by clicking past its turn-in, not by an old wrong record
do
    for k in pairs(LOG) do LOG[k] = nil end
    LOG[3001] = "log"
    NS.Progress.MarkDone({ action = "T", title = "Still open", qid = { 3001 }, key = "k3001" }, true)
    t("a quest in the log is not recorded done by passing its turn-in", not NS.Account.me.quests[3001])
    NS.Account.me.quests[3001] = true
    t("a quest in the log does not read as complete", not U.IsQuestComplete(3001))
    local logq = U.LogQuests
    U.LogQuests = function() return { 3001 } end
    NS.Account.HarvestCompleted(true)
    U.LogQuests = logq
    t("the wrong record is healed at harvest", not NS.Account.me.quests[3001])
    LOG[3001] = nil
end

-- the kill symbol: what counts as a kill, and only when close
do
    for k in pairs(LOG) do LOG[k] = nil end
    local real = C_QuestLog.GetQuestObjectives
    local objs
    C_QuestLog.GetQuestObjectives = function() return objs end
    LOG[4001] = "log"
    objs = { { type = "monster", text = "Boar slain: 0/5", finished = false } }
    t("kill: a creature objective", P.IsKillStep({ action = "C", qid = { 4001 } }))
    t("kill: a kill step", P.IsKillStep({ action = "K" }))
    t("kill: not a turn-in or an accept", not P.IsKillStep({ action = "T", qid = { 4001 } }) and not P.IsKillStep({ action = "A", qid = { 4001 } }))
    objs = { { type = "item", text = "Stalker Claws: 0/6", finished = false } }
    t("kill: not loot of unknown origin", not P.IsKillStep({ action = "C", qid = { 4001 } }))
    NS.ObjKill = { [4001] = "1" }
    t("kill: loot that comes off a creature", P.IsKillStep({ action = "C", qid = { 4001 } }))
    t("kill: never a thing picked up from an object", not P.IsKillStep({ action = "C", qid = { 4001 }, note = "(location: community quest database spawn of object 1)" }))
    objs = { { type = "item", text = "Stalker Claws: 6/6", finished = true } }
    t("kill: not once the objective is done", not P.IsKillStep({ action = "C", qid = { 4001 } }))
    NS.ObjKill = nil
    objs = { { type = "monster", text = "Boar slain: 0/5", finished = false } }
    local function rec(x)
        P.current = { action = "C", title = "Boars", qid = { 4001 }, coords = { { x = x, y = 0.60 } }, zone = 1429 }
        NS.Router.Invalidate()
        return NS.Router.Recommendation()
    end
    t("kill: bones when close", rec(0.401).kill == true)
    t("kill: the arrow while still far", not rec(0.80).kill)
    C_QuestLog.GetQuestObjectives = real
    P.current = nil
end

-- Owner, 2026-12-03: one turn-in done, more waiting, and the route went to a kill quest instead
do
    for k in pairs(LOG) do LOG[k] = nil end
    LEVEL = 10
    NS.db.char = {}
    NS.Account.me.stepDone, NS.Account.me.stepSkipped, NS.Account.me.stepMeta = {}, {}, {}
    NS.db.char.done, NS.db.char.skipped = NS.Account.me.done, NS.Account.me.skipped
    local lines = {}
    for i = 1, 3 do          -- three quests handed in at one camp; their objectives lie far off
        local q = 5000 + i
        lines[#lines + 1] = ("A Camp %d|QID|%d|M|40.0,60.0|Z|1429; Elwynn Forest|"):format(i, q)
        lines[#lines + 1] = ("C Camp %d|QID|%d|M|90.0,90.0|Z|1429; Elwynn Forest|"):format(i, q)
        lines[#lines + 1] = ("T Camp %d|QID|%d|M|40.%d,60.0|Z|1429; Elwynn Forest|"):format(i, q, i)
    end
    lines[#lines + 1] = "A Kill Things|QID|5009|M|40.0,60.0|Z|1429; Elwynn Forest|"
    lines[#lines + 1] = "C Kill Things|QID|5009|M|47.0,60.0|Z|1429; Elwynn Forest|"
    lines[#lines + 1] = "T Kill Things|QID|5009|M|40.0,60.0|Z|1429; Elwynn Forest|"
    local keep = {}
    for _, id in ipairs(G.list) do keep[#keep + 1] = id end
    G.Register({ id = "t:turnins", name = "Turn-ins", type = "Quests", zone = 1429, minlevel = 1, maxlevel = 20, text = table.concat(lines, "\n") })
    for i = #G.list, 1, -1 do if G.list[i] ~= "t:turnins" then table.remove(G.list, i) end end
    A.Invalidate()
    for i = 1, 3 do LOG[5000 + i] = "complete" end
    LOG[5009] = "log"
    local logq = U.LogQuests
    U.LogQuests = function() local o = {} for q in pairs(LOG) do o[#o + 1] = q end table.sort(o) return o end
    A.SetBatch(true)
    A.Start("quests")
    local seen = {}
    for _ = 1, 3 do
        local s = P.current
        seen[#seen + 1] = s and (s.action .. s.qid[1]) or "none"
        if s and s.action == "T" then LOG[s.qid[1]] = nil DONE[s.qid[1]] = true P.Refresh() end
    end
    t("turn-ins: every ready quest is handed in before the kill quest",
        table.concat(seen, ","):find("^T500[123],T500[123],T500[123]$") ~= nil, table.concat(seen, ","))
    t("turn-ins: then the kill objective", P.current and P.current.action == "C" and P.current.qid[1] == 5009, P.current and P.current.title)
    -- a quest our data does not have, ready to hand in, with the game's own marker
    LOG[5555] = "complete"
    C_QuestLog.GetQuestsOnMap = function() return { { questID = 5555, x = 0.401, y = 0.60 } } end
    P.Refresh()
    t("turn-ins: also a quest the data does not know, at the game's marker",
        P.current and P.current.action == "T" and P.current.qid[1] == 5555 and P.current.coords ~= nil, P.current and P.current.title)
    C_QuestLog.GetQuestsOnMap = nil LOG[5555] = nil
    -- a stale tick on a turn-in still in the log does not hide it; forward moves past it
    LOG[5009] = "complete"
    P.Refresh()
    local s = P.current
    NS.Account.me.stepDone[P.guide.id] = NS.Account.me.stepDone[P.guide.id] or {}
    NS.Account.me.stepDone[P.guide.id][s.key] = true
    P.Refresh()
    t("turn-ins: a stored tick does not hide a quest still in the log", P.current and P.current.qid[1] == 5009 and P.current.action == "T", P.current and P.current.title)
    P.Forward()
    t("turn-ins: forward moves past it", not (P.current and P.current.qid and P.current.qid[1] == 5009 and P.current.action == "T"), P.current and P.current.title)
    A.SetBatch(false)
    U.LogQuests = logq
    for i = #G.list, 1, -1 do table.remove(G.list, i) end
    for i, id in ipairs(keep) do G.list[i] = id end
    t("turn-ins: no errors", #errs == 0, errs[1])
end

-- Owner, 2026-12-03 (Dwarven Digging): get the picks, then smash them at the forge - help with both halves
do
    for k in pairs(LOG) do LOG[k] = nil end
    BAGS = {}
    local realObjs, realName = C_QuestLog.GetQuestObjectives, C_Item.GetItemNameByID
    local done = 0
    C_QuestLog.GetQuestObjectives = function() return { { type = "item", text = "Broken Tools: " .. done .. "/5", numFulfilled = done, numRequired = 5, finished = done >= 5 } } end
    C_Item.GetItemNameByID = function(id) return id == 4702 and "Prospector's Pick" or ("item " .. id) end
    function GetQuestLogQuestText() return "", "Collect 5 Prospector's Picks.\n\nAt a forge, smash the Prospector's Picks to create Broken Tools." end
    NS.QuestParts = { [746] = "4702,1,1429,30.0,30.0,1429,33.1,54.8" }
    local step = { action = "C", qid = { 746 }, title = "Dwarven Digging", key = "k746", coords = { { x = 0.331, y = 0.548 } }, zone = 1429, qo = "1", index = 1 }
    LOG[746] = "log"
    local s = P.Shown(step)
    t("two-step: first half is getting the item, at what drops it", s.title == "Get Prospector's Pick: 0/5" and s.coords[1].x == 0.30, s.title)
    t("two-step: a creature drops it, so the kill symbol applies", P.IsKillStep(s))
    t("two-step: the game's instructions go with it", (s.note or ""):find("At a forge, smash", 1, true) ~= nil, s.note)
    BAGS[4702] = 3
    t("two-step: still collecting at 3 of 5", P.Shown(step).title == "Get Prospector's Pick: 3/5", P.Shown(step).title)
    BAGS[4702] = 5
    s = P.Shown(step)
    t("two-step: second half is using it, at the objective's place", s.title:find("^Use Prospector's Pick") ~= nil and s.item == 4702 and s.coords[1].x == 0.331, s.title)
    t("two-step: not a kill", not P.IsKillStep(s))
    done, BAGS[4702] = 3, 2
    t("two-step: two left to smash and two in the bags -> use them", P.Shown(step).title:find("^Use ") ~= nil, P.Shown(step).title)
    BAGS[4702] = 0
    t("two-step: none left in the bags -> back for the rest", P.Shown(step).title == "Get Prospector's Pick: 0/2", P.Shown(step).title)
    P.current = P.Shown(step)
    t("two-step: the line says what to do", P.StepEntry(P.current).text == "Get Prospector's Pick: 0/2")
    P.current = nil
    NS.QuestParts, C_QuestLog.GetQuestObjectives, C_Item.GetItemNameByID, GetQuestLogQuestText = nil, realObjs, realName, nil
    LOG[746] = nil
end

-- Owner, 2026-12-03: "it doesn't seem to know where Kyle is" - a quest no guide has, in the log
do
    for k in pairs(LOG) do LOG[k] = nil end
    LEVEL = 10 BAGS = {}
    NS.db.char = {}
    NS.Account.me.stepDone, NS.Account.me.stepSkipped, NS.Account.me.stepMeta = {}, {}, {}
    NS.db.char.done, NS.db.char.skipped = NS.Account.me.done, NS.Account.me.skipped
    local keep = {}
    for _, id in ipairs(G.list) do keep[#keep + 1] = id end
    for i = #G.list, 1, -1 do table.remove(G.list, i) end
    A.Invalidate()
    local logq, realName = U.LogQuests, C_Item.GetItemNameByID
    U.LogQuests = function() local o = {} for q in pairs(LOG) do o[#o + 1] = q end return o end
    C_Item.GetItemNameByID = function(id) return id == 287505 and "Tender Strider Meat" or ("item " .. id) end
    NS.ExtraQuests = { [99411] = "1429,46.3,62.3,1429,47.3,57.6" }
    NS.QuestParts = { [99411] = "287505,1,1429,30.0,40.0,1429,46.3,62.3" }
    LOG[99411] = "log"
    A.Start("quests")
    local s = P.current
    t("log quest: a quest no guide has is routed", s and s.qid and s.qid[1] == 99411, s and s.title)
    t("log quest: first get the meat", s and s.title:find("^Get Tender Strider Meat") ~= nil and math.abs(s.coords[1].x - 0.30) < 1e-9, s and s.title)
    BAGS[287505] = 1 P.Refresh()
    s = P.current
    t("log quest: then use it where Kyle is", s and s.title:find("^Use Tender Strider Meat") ~= nil and math.abs(s.coords[1].x - 0.463) < 1e-9 and s.item == 287505, s and s.title)
    LOG[99411] = "complete" BAGS[287505] = 0 P.Refresh()
    s = P.current
    t("log quest: then hand it in", s and s.action == "T" and math.abs(s.coords[1].x - 0.473) < 1e-9, s and (s.action .. " " .. s.title))
    LOG[99411] = nil P.Refresh()
    t("log quest: gone from the log, it is not offered as new", not (P.current and P.current.qid and P.current.qid[1] == 99411), P.current and P.current.title)
    NS.ExtraQuests, NS.QuestParts, U.LogQuests, C_Item.GetItemNameByID = nil, nil, logq, realName
    for i, id in ipairs(keep) do G.list[i] = id end
    A.Invalidate()
    t("log quest: no errors", #errs == 0, errs[1])
end

-- Owner, 2026-12-03: "set X to be your home location" when it makes sense
do
    for k in pairs(LOG) do LOG[k] = nil end
    LEVEL = 10
    NS.db.char = {}
    NS.Account.me.stepDone, NS.Account.me.stepSkipped, NS.Account.me.stepMeta = {}, {}, {}
    NS.db.char.done, NS.db.char.skipped = NS.Account.me.done, NS.Account.me.skipped
    local keep = {}
    for _, id in ipairs(G.list) do keep[#keep + 1] = id end
    local lines = {}
    for i = 1, 3 do
        lines[#lines + 1] = ("A Inn Work %d|QID|%d|M|40.0,60.0|Z|1429; Elwynn Forest|"):format(i, 6000 + i)
        lines[#lines + 1] = ("C Inn Work %d|QID|%d|M|70.0,30.0|Z|1429; Elwynn Forest|"):format(i, 6000 + i)
        lines[#lines + 1] = ("T Inn Work %d|QID|%d|M|40.0,60.0|Z|1429; Elwynn Forest|"):format(i, 6000 + i)
    end
    G.Register({ id = "t:inn", name = "Inn", type = "Quests", zone = 1429, minlevel = 1, maxlevel = 20, text = table.concat(lines, "\n") })
    for i = #G.list, 1, -1 do if G.list[i] ~= "t:inn" then table.remove(G.list, i) end end
    A.Invalidate()
    for i = 1, 3 do LOG[6000 + i] = "log" end
    local logq, bind = U.LogQuests, "Far Away"
    U.LogQuests = function() local o = {} for q in pairs(LOG) do o[#o + 1] = q end table.sort(o) return o end
    local realBind = GetBindLocation
    function GetBindLocation() return bind end
    NS.InnData = { ["Test Inn"] = { "Elwynn Forest", 40.0, 60.0 }, ["Other Side"] = { "Elwynn Forest", 40.0, 60.0 } }
    NS.InnFaction = { ["Other Side"] = "Horde" }
    A.Start("quests")
    t("home: offered at an inn with the turn-ins around it, before leaving", P.current and P.current.action == "h" and P.current.homeInn == "Test Inn", P.current and P.current.title)
    LOG[6003] = nil
    NS.db.char.bind = nil P.Refresh()
    t("home: not for just two turn-ins here", not (P.current and P.current.action == "h"), P.current and P.current.title)
    LOG[6003] = "log" P.Refresh()
    bind = "Test Inn" P.Refresh()
    t("home: done once it is your home", not (P.current and P.current.action == "h"), P.current and P.current.title)
    bind = "Far Away" NS.Account.me.stepDone, NS.Account.me.stepSkipped = {}, {}
    A.Start("quests")
    if P.current and P.current.action == "h" then P.Forward() end
    P.Refresh()
    t("home: the forward arrow declines it for good", not (P.current and P.current.action == "h"), P.current and P.current.title)
    GetBindLocation, U.LogQuests, NS.InnData, NS.InnFaction = realBind, logq, nil, nil
    for i = #G.list, 1, -1 do table.remove(G.list, i) end
    for i, id in ipairs(keep) do G.list[i] = id end
    A.Invalidate()
    t("home: no errors", #errs == 0, errs[1])
end

-- Owner, 2026-12-03: the current step follows the player; in town, the quests to be had come first
do
    for k in pairs(LOG) do LOG[k] = nil end
    LEVEL = 10
    NS.db.char = {}
    NS.Account.me.stepDone, NS.Account.me.stepSkipped, NS.Account.me.stepMeta = {}, {}, {}
    NS.db.char.done, NS.db.char.skipped = NS.Account.me.done, NS.Account.me.skipped
    local keep = {}
    for _, id in ipairs(G.list) do keep[#keep + 1] = id end
    local lines = { "A Field|QID|7001|M|80.0,20.0|Z|1429; Elwynn Forest|", "C Field|QID|7001|M|82.0,20.0|Z|1429; Elwynn Forest|",
        "T Field|QID|7001|M|80.0,20.0|Z|1429; Elwynn Forest|" }
    for i = 1, 3 do
        lines[#lines + 1] = ("A Town %d|QID|%d|M|20.%d,80.0|Z|1429; Elwynn Forest|"):format(i, 7010 + i, i)
        lines[#lines + 1] = ("T Town %d|QID|%d|M|20.%d,80.0|Z|1429; Elwynn Forest|"):format(i, 7010 + i, i)
    end
    G.Register({ id = "t:follow", name = "Follow", type = "Quests", zone = 1429, minlevel = 1, maxlevel = 20, text = table.concat(lines, "\n") })
    for i = #G.list, 1, -1 do if G.list[i] ~= "t:follow" then table.remove(G.list, i) end end
    A.Invalidate()
    local home = { PLAYER.x, PLAYER.y, PLAYER.wx, PLAYER.wy }
    local function stand(x, y) PLAYER.x, PLAYER.y = x, y PLAYER.wx, PLAYER.wy = z2w(x, y, 1429) NS.Router.Invalidate() end
    stand(0.80, 0.22)
    A.Start("quests")
    t("follow: out in the field, the field quest", P.current and P.current.qid[1] == 7001, P.current and P.current.title)
    LOG[7001] = "log" P.Refresh()
    stand(0.202, 0.80)
    P.Refresh()
    local s = P.current
    t("follow: walking into town, the quests there come first", s and s.action == "A" and s.qid[1] >= 7011, s and s.title)
    local taken = 0
    for _ = 1, 3 do
        s = P.current
        if s and s.action == "A" and s.qid[1] >= 7011 then LOG[s.qid[1]] = "log" taken = taken + 1 P.Refresh() end
    end
    t("follow: all three offered, one after another", taken == 3, taken)
    t("follow: the position poll refreshes only after a real move", P.FollowPlayer(100) == true and P.FollowPlayer(200) == false)
    stand(0.21, 0.80)
    t("follow: and not more often than every few seconds", P.FollowPlayer(100.5) == false)
    InCombatLockdown = function() return true end
    stand(0.5, 0.5)
    t("follow: never in combat", P.FollowPlayer(300) == false)
    InCombatLockdown = function() return false end
    PLAYER.x, PLAYER.y, PLAYER.wx, PLAYER.wy = home[1], home[2], home[3], home[4]
    for i = #G.list, 1, -1 do table.remove(G.list, i) end
    for i, id in ipairs(keep) do G.list[i] = id end
    A.Invalidate()
    t("follow: no errors", #errs == 0, errs[1])
end

-- Owner, 2026-12-03 (Thunderhorn Cleansing): standing on one quest's spot while sent to a far one - with the home
-- (hearthstone) near the far one
do
    for k in pairs(LOG) do LOG[k] = nil end
    LEVEL = 10 BAGS = {}
    NS.db.char = {}
    NS.Account.me.stepDone, NS.Account.me.stepSkipped, NS.Account.me.stepMeta = {}, {}, {}
    NS.db.char.done, NS.db.char.skipped = NS.Account.me.done, NS.Account.me.skipped
    local keep = {}
    for _, id in ipairs(G.list) do keep[#keep + 1] = id end
    G.Register({ id = "t:hearthpick", name = "Hearth pick", type = "Quests", zone = 1429, minlevel = 1, maxlevel = 20, text = table.concat({
        "A Town|QID|8001|M|20.0,80.0|Z|1429; Elwynn Forest|", "C Town|QID|8001|M|20.0,80.0|Z|1429; Elwynn Forest|", "T Town|QID|8001|M|20.0,80.0|Z|1429; Elwynn Forest|",
        "A Well|QID|8002|M|80.0,20.0|Z|1429; Elwynn Forest|", "C Well|QID|8002|M|80.0,20.0|Z|1429; Elwynn Forest|", "T Well|QID|8002|M|80.0,20.0|Z|1429; Elwynn Forest|",
    }, "\n") })
    for i = #G.list, 1, -1 do if G.list[i] ~= "t:hearthpick" then table.remove(G.list, i) end end
    A.Invalidate()
    LOG[8001], LOG[8002] = "log", "log"
    local home = { PLAYER.x, PLAYER.y, PLAYER.wx, PLAYER.wy }
    local function stand(x, y) PLAYER.x, PLAYER.y = x, y PLAYER.wx, PLAYER.wy = z2w(x, y, 1429) NS.Router.Invalidate() end
    local wx, wy, inst = z2w(0.20, 0.80, 1429)
    NS.db.char.bind = { wx = wx, wy = wy, inst = inst, map = 1429, name = "Town Inn" }
    stand(0.20, 0.80)
    A.Start("quests")
    t("hearth: starts with the town quest", P.current and P.current.qid[1] == 8001, P.current and P.current.title)
    stand(0.80, 0.21)
    A.lastRepick = nil
    P.FollowPlayer(1000)
    t("hearth: standing on the other quest's spot switches to it, home in town or not", P.current and P.current.qid[1] == 8002, P.current and (P.current.action .. " " .. P.current.title))
    NS.db.char.bind = nil
    PLAYER.x, PLAYER.y, PLAYER.wx, PLAYER.wy = home[1], home[2], home[3], home[4]
    for i = #G.list, 1, -1 do table.remove(G.list, i) end
    for i, id in ipairs(keep) do G.list[i] = id end
    A.Invalidate()
    t("hearth: no errors", #errs == 0, errs[1])
end

-- Owner, 2026-12-03 (Traditions of the Bluff): four things to buy from vendors, nearest first, then take them to the spot
do
    for k in pairs(LOG) do LOG[k] = nil end
    BAGS = {}
    local realObjs, realName = C_QuestLog.GetQuestObjectives, C_Item.GetItemNameByID
    local done1 = false
    C_QuestLog.GetQuestObjectives = function() return { { type = "item", text = "Prepared Incense: 0/1", numFulfilled = 0, numRequired = 1, finished = done1 }, { type = "object", text = "Spread incense: 0/1", finished = false } } end
    C_Item.GetItemNameByID = function(id) return ({ [1] = "Herbs", [2] = "Cedar" })[id] or ("item " .. id) end
    NS.QuestParts = { [97485] = "1,2,1429,90.0,90.0,1429,53.0,87.8;2,2,1429,41.0,60.0,1429,53.0,87.8" }
    LOG[97485] = "log"
    local step = { action = "C", qid = { 97485 }, title = "Traditions", key = "k97485", coords = { { x = 0.53, y = 0.878 } }, zone = 1429, qo = "1", index = 1 }
    local s = P.Shown(step)
    t("vendors: buy from the nearest vendor first", s.title == "Buy Cedar: 0/1" and math.abs(s.coords[1].x - 0.41) < 1e-9, s.title)
    t("vendors: no kill symbol", not P.IsKillStep(s))
    BAGS[2] = 1
    t("vendors: then the next one", P.Shown(step).title == "Buy Herbs: 0/1", P.Shown(step).title)
    BAGS[1] = 1
    s = P.Shown(step)
    t("vendors: then take them to the spot", s.title == "Take your items here - Prepared Incense: 0/1" and not s.item and math.abs(s.coords[1].x - 0.53) < 1e-9, s.title)
    done1, BAGS = true, {}
    t("vendors: used up -> not sent shopping again", P.Shown(step) == step, P.Shown(step).title)
    NS.QuestParts, C_QuestLog.GetQuestObjectives, C_Item.GetItemNameByID = nil, realObjs, realName
    LOG[97485] = nil
end

-- Owner, 2026-12-03: go back to town only when it saves walking; otherwise finish everything out here first
do
    for k in pairs(LOG) do LOG[k] = nil end
    LEVEL = 10 BAGS = {}
    NS.db.char = {}
    NS.Account.me.stepDone, NS.Account.me.stepSkipped, NS.Account.me.stepMeta = {}, {}, {}
    NS.db.char.done, NS.db.char.skipped = NS.Account.me.done, NS.Account.me.skipped
    local keep = {}
    for _, id in ipairs(G.list) do keep[#keep + 1] = id end
    local home = { PLAYER.x, PLAYER.y, PLAYER.wx, PLAYER.wy }
    local function stand(x, y) PLAYER.x, PLAYER.y = x, y PLAYER.wx, PLAYER.wy = z2w(x, y, 1429) NS.Router.Invalidate() end
    local logq = U.LogQuests
    U.LogQuests = function() local o = {} for q in pairs(LOG) do o[#o + 1] = q end table.sort(o) return o end
    local function quest(q, name, giver, spot)
        return { ("A %s|QID|%d|M|%s|Z|1429; Elwynn Forest|"):format(name, q, giver), ("C %s|QID|%d|M|%s|Z|1429; Elwynn Forest|"):format(name, q, spot),
            ("T %s|QID|%d|M|%s|Z|1429; Elwynn Forest|"):format(name, q, giver) }
    end
    local function setup(extra, tag)
        local lines = {}
        local function put(l) for _, x in ipairs(l) do lines[#lines + 1] = x end end
        put(quest(9001, "Done One", "20.0,50.0", "50.0,50.0"))
        put(quest(9002, "Field One", "20.0,50.0", "75.0,50.0"))
        put(quest(9003, "Field Two", "20.0,50.0", "78.0,52.0"))
        for i = 1, extra and 4 or 0 do put(quest(9010 + i, "New " .. i, "20.0,50.0", ("%d.0,50.0"):format(70 + i * 2))) end
        for i = #G.list, 1, -1 do table.remove(G.list, i) end
        local id = "t:plan" .. (tag or tostring(extra))
        G.Register({ id = id, name = "Plan", type = "Quests", zone = 1429, minlevel = 1, maxlevel = 20, text = table.concat(lines, "\n") })
        for i = #G.list, 1, -1 do if G.list[i] ~= id then table.remove(G.list, i) end end
        A.Invalidate()
        for k in pairs(LOG) do LOG[k] = nil end
        LOG[9001], LOG[9002], LOG[9003] = "complete", "log", "log"
        NS.db.char.auto = nil
        stand(0.60, 0.50)          -- out in the field; the turn-in is back in town (west), the work further east
        A.Start("quests")
    end
    setup(false)
    t("plan: nothing new in town -> finish the field first", A.plan and not A.plan.goBack and P.current and P.current.qid[1] ~= 9001, P.current and (P.current.action .. " " .. P.current.title))
    t("plan: the turn-in waits after the work", P.current and P.current.action == "C", P.current and P.current.action)
    setup(true, "off")
    t("plan: by default quests out here are finished first, whatever is waiting in town", A.plan and not A.plan.goBack and P.current and P.current.qid[1] ~= 9001)
    NS.db.profile.townTrips = true                       -- /cr town on: the travel comparison
    setup(true)
    t("plan: much new work in town, out beyond the field -> go back now", A.plan and A.plan.goBack and P.current and P.current.qid[1] == 9001,
        P.current and (P.current.action .. " " .. P.current.title) .. " saves " .. tostring(A.plan and A.plan.saves))
    -- walking changes the estimate: the choice holds and is not announced again (owner: it spammed the message)
    local said, realPrint, gt, clock = 0, NS.Print, GetTime, 1000
    NS.Print = function(_, m) if tostring(m):find("Heading back", 1, true) then said = said + 1 end end
    GetTime = function() return clock end
    A.saidAt, A.going = nil, nil
    for i = 0, 12 do stand(0.60 + i * 0.005, 0.50) A.TurnInsFirst({}) clock = clock + 5 end
    t("plan: heading back is said once while walking", said == 1, said)
    local saves = A.RETURN_SAVES
    A.RETURN_SAVES = A.plan.saves * 1.5                  -- the saving is now under the bar that started the trip
    t("plan: a choice to go back is held", A.going and A.Plan(P.guide).goBack, tostring(A.plan.saves))
    A.going = nil
    t("plan: the same saving would not start a trip", not A.Plan(P.guide).goBack)
    A.RETURN_SAVES, NS.Print, GetTime = saves, realPrint, gt
    stand(0.60, 0.50)
    NS.db.profile.townTrips = nil
    -- the hand-in right behind, the work far ahead: hand in first; with the work close, finish it first
    A.nearTown, A.going = nil, nil
    setup(false, "near")
    stand(0.30, 0.50)                                    -- 350 yd from the hand-in, 1560 yd from the work
    t("plan: a hand-in close by is not passed over for work far off", A.Plan(P.guide).goBack, tostring(A.nearTown))
    stand(0.45, 0.50)
    t("plan: ...and the choice holds while walking to it", A.Plan(P.guide).goBack)
    A.nearTown = nil
    stand(0.62, 0.50)
    t("plan: with the work nearer, it comes first", not A.Plan(P.guide).goBack)
    stand(0.60, 0.50)
    t("plan: the tour is a round trip", math.abs(A.Tour({ 0, 0 }, { { 10, 0 }, { 5, 0 } }, { 0, 0 }) - 20) < 1e-9)
    PLAYER.x, PLAYER.y, PLAYER.wx, PLAYER.wy = home[1], home[2], home[3], home[4]
    U.LogQuests = logq
    for i = #G.list, 1, -1 do table.remove(G.list, i) end
    for i, id in ipairs(keep) do G.list[i] = id end
    A.Invalidate()
    -- town work (by the home spot) waits too, and the hearthstone is not suggested while field work is open
    local saveLog = U.LogQuests
    U.LogQuests = function() local o = {} for q in pairs(LOG) do o[#o + 1] = q end table.sort(o) return o end
    setup(false, "town")
    local wx, wy, inst = z2w(0.20, 0.50, 1429)
    NS.db.char.bind = { wx = wx, wy = wy, inst = inst, map = 1429, name = "Home Town" }
    LOG[9001] = "log"                                   -- its objective is made to lie in town
    local pool = A.Pool("Quests")
    for _, u in ipairs(pool) do
        if u.q == 9001 then u.steps[2].coords = { { x = 0.205, y = 0.50 } } u.steps[2]._aw = nil u.steps[2]._wx = nil end
    end
    stand(0.60, 0.50) A.Start("quests")
    t("plan: town work waits while the field has work", P.current and P.current.qid[1] ~= 9001, P.current and (P.current.action .. " " .. P.current.title))
    t("plan: no hearthstone suggested then", A.HoldHearth() == true)
    NS.db.char.bind = nil
    U.LogQuests = saveLog
    PLAYER.x, PLAYER.y, PLAYER.wx, PLAYER.wy = home[1], home[2], home[3], home[4]
    for i = #G.list, 1, -1 do table.remove(G.list, i) end
    for i, id in ipairs(keep) do G.list[i] = id end
    A.Invalidate()
    -- (owner, 2026-12-03: "ceasing operations didn't pop up ... before returning to town") a quest only the database
    -- has, taken after the route was already running, is work out here too
    U.LogQuests = function() local o = {} for q in pairs(LOG) do o[#o + 1] = q end table.sort(o) return o end
    local extra = NS.ExtraQuests
    NS.ExtraQuests = { [9500] = "1429,74.0,51.0,1429,20.0,50.0" }
    setup(false, "late")
    LOG[9002], LOG[9003] = "complete", "complete"      -- the guide's own field work is finished
    LOG[9500] = "log"                                  -- and a new quest was just taken
    stand(0.60, 0.50)
    local late = A.Plan(P.guide)
    t("late quest: counts as work out here", not late.goBack and #late.field == 1 and late.field[1].q == 9500,
        #late.field .. " field, goBack " .. tostring(late.goBack))
    P.Refresh()
    t("late quest: shown before the hand-ins in town", P.current and P.current.qid and P.current.qid[1] == 9500,
        P.current and (P.current.action .. " " .. P.current.title))
    NS.ExtraQuests = extra
    U.LogQuests = saveLog
    PLAYER.x, PLAYER.y, PLAYER.wx, PLAYER.wy = home[1], home[2], home[3], home[4]
    for i = #G.list, 1, -1 do table.remove(G.list, i) end
    for i, id in ipairs(keep) do G.list[i] = id end
    A.Invalidate()
    t("plan: no errors", #errs == 0, errs[1])
end

-- a quest the giver no longer offers (optional lead-in taken the other way, either-or quests)
do
    local C, U = NS.Cond, NS.Util
    local on, done, gone = U.IsOnQuest, U.IsQuestComplete, NS.QuestGone
    local LOG, DONE = {}, {}
    U.IsOnQuest = function(q) return LOG[q] or false end
    U.IsQuestComplete = function(q) return DONE[q] or false end
    NS.QuestGone = { [6065] = "6061,6066" }
    local step = { action = "A", qid = { 6065 } }
    t("gone: a lead-in is offered while the quest it leads to is untouched", C.StepApplies(step))
    DONE[6061] = true
    t("gone: not offered once that quest is done", not C.StepApplies(step))
    DONE[6061], LOG[6066] = nil, true
    t("gone: not offered while the other version is in the log", not C.StepApplies(step))
    LOG[6065] = true
    t("gone: a quest already in the log is never hidden", C.StepApplies(step))
    LOG, DONE = {}, { [6061] = true }
    t("gone: a line naming several versions stays while one is open", C.StepApplies({ action = "A", qid = { 6065, 7000 } }))
    U.IsOnQuest, U.IsQuestComplete, NS.QuestGone = on, done, gone
end

-- dangerous zones (owner, 2026-12-03): too high a zone, or a walk through one -> "No quests available"
do
    for k in pairs(LOG) do LOG[k] = nil end
    LEVEL = 5
    NS.db.char = {}
    NS.Account.me.stepDone, NS.Account.me.stepSkipped, NS.Account.me.stepMeta = {}, {}, {}
    NS.db.char.done, NS.db.char.skipped = NS.Account.me.done, NS.Account.me.skipped
    local keep = {}
    for _, id in ipairs(G.list) do keep[#keep + 1] = id end
    local home = { PLAYER.x, PLAYER.y, PLAYER.wx, PLAYER.wy }
    PLAYER.x, PLAYER.y = 0.30, 0.50
    PLAYER.wx, PLAYER.wy = z2w(0.30, 0.50, 1429)
    local function register(id, lines)
        for i = #G.list, 1, -1 do table.remove(G.list, i) end
        G.Register({ id = id, name = "Danger", type = "Quests", zone = 1429, minlevel = 1, maxlevel = 20, text = table.concat(lines, "\n") })
        for i = #G.list, 1, -1 do if G.list[i] ~= id then table.remove(G.list, i) end end
        A.Invalidate()
        NS.db.char.auto = nil
        NS.Router.Invalidate()
    end
    local function accept(q, name, x, zone) return ("A %s|QID|%d|M|%s,50.0|Z|%d; Zone|"):format(name, q, x, zone or 1429) end
    local zl, at = NS.ZoneLevel, C_Map.GetMapInfoAtPosition
    -- these fake maps have no continent: give Elwynn one (name, instance, top, left, width, height, parent, map type)
    local elwynn, continent = MAPS[1429], MAPS[1415]
    MAPS[1429] = { elwynn[1], elwynn[2], elwynn[3], elwynn[4], elwynn[5], elwynn[6], 1415, 3 }
    MAPS[1415] = { "Eastern Kingdoms", 0, 0, 10000, 30000, 30000, 947, 2 }
    NS.ZoneLevel = { [1436] = 15, [1433] = 18 }
    -- the strip between x = 50% and 60% of Elwynn belongs to a dangerous zone
    C_Map.GetMapInfoAtPosition = function(continent, x, y)
        local wx = z2w(x, y, continent)
        local a, b = z2w(0.50, 0.50, 1429), z2w(0.60, 0.50, 1429)
        return { mapID = (wx <= math.max(a, b) and wx >= math.min(a, b)) and 1433 or 1429 }
    end
    t("danger: a zone far above the level is dangerous, the one you stand in never", A.DangerZone(1436) and not A.DangerZone(1429))
    t("danger: the walk to the near side is safe", A.SafeWay({ coords = { { x = 0.40, y = 0.50 } }, zone = 1429 }))
    t("danger: a walk through the dangerous strip is not", not A.SafeWay({ coords = { { x = 0.75, y = 0.50 } }, zone = 1429 }))
    LEVEL = 20
    t("danger: the same walk is fine for a higher level", A.SafeWay({ coords = { { x = 0.75, y = 0.50 } }, zone = 1429 }))
    LEVEL = 5

    register("t:danger1", { accept(9101, "Behind The Strip", "75.0"), accept(9102, "In Westfall", "50.0", 1436), accept(9103, "Near Side", "40.0") })
    A.Start("quests")
    t("danger: the reachable quest is picked", P.current and P.current.qid[1] == 9103, P.current and P.current.title)

    local said, rp = {}, NS.Print
    NS.Print = function(_, m) said[#said + 1] = tostring(m) end
    register("t:danger2", { accept(9101, "Behind The Strip", "75.0"), accept(9102, "In Westfall", "50.0", 1436) })
    A.Start("quests")
    local told = false
    for _, m in ipairs(said) do if m:find("No quests available", 1, true) then told = true end end
    t("danger: nothing reachable -> no step, and it says no quests available", P.current == nil and told, P.current and P.current.title or table.concat(said, " | "))
    NS.Print = rp

    -- a quest in the log far above the level is not routed either; a finished one still is
    local ql = NS.QuestLevel
    NS.QuestLevel = { [9104] = 1000 + 12 }
    LOG[9104] = "log"
    t("danger: a log quest far above the level is left", not A.Offer({ q = 9104, cat = "Quests" }))
    LOG[9104] = "complete"
    t("danger: ...unless it only needs handing in", A.Offer({ q = 9104, cat = "Quests" }))
    NS.QuestLevel, LOG[9104] = ql, nil

    NS.ZoneLevel, C_Map.GetMapInfoAtPosition = zl, at
    MAPS[1429], MAPS[1415] = elwynn, continent
    PLAYER.x, PLAYER.y, PLAYER.wx, PLAYER.wy = home[1], home[2], home[3], home[4]
    for i = #G.list, 1, -1 do table.remove(G.list, i) end
    for i, id in ipairs(keep) do G.list[i] = id end
    A.Invalidate()
end

-- a new quest with several objectives (owner, 2026-12-03: Fizsprocket's Notes): one step each, ticking off by item
do
    local eq, eo, count, objs = NS.ExtraQuests, NS.ExtraObjectives, U.ItemCount, C_QuestLog.GetQuestObjectives
    local have = {}
    U.ItemCount = function(id) return have[id] or 0 end
    NS.ExtraQuests = { [98424] = "1429,58.6,47.3,1429,54.8,64.3" }
    NS.ExtraObjectives = { [98424] = "1,1429,58.6,47.3,281035;2,1429,61.7,47.3,281036;3,1429,59.0,46.4,0;9,1429,10.0,10.0,0" }
    C_QuestLog.GetQuestObjectives = function() return { { finished = false }, { finished = false }, { finished = false } } end
    LOG[98424] = "log"
    local logq = U.LogQuests
    U.LogQuests = function() return { 98424 } end
    local pool = A.AddLogQuests({})
    local u = pool[1]
    t("several objectives: a step for each, none past the client's count", u and #u.steps == 4 and u.steps[4].action == "T",
        u and #u.steps)
    t("several objectives: separate keys and places", u and u.steps[1].key ~= u.steps[2].key and u.steps[1].coords[1].x ~= u.steps[2].coords[1].x)
    t("several objectives: item ones carry the item", u and u.steps[1].loot and u.steps[1].loot[1].id == 281035 and u.steps[3].qo == "3")
    local first = A.UnitState(u)
    have[281035] = 1
    t("several objectives: with the first item held its step is done", NS.Progress.CheckStep(u.steps[1]) and not NS.Progress.CheckStep(u.steps[2]),
        type(first) == "table" and first.key)
    NS.ExtraQuests, NS.ExtraObjectives, U.ItemCount, C_QuestLog.GetQuestObjectives, U.LogQuests = eq, eo, count, objs, logq
    LOG[98424] = nil
end

-- an objective number the quest does not have; and hand-ins close by before work far off
do
    local objs, on = C_QuestLog.GetQuestObjectives, U.IsOnQuest
    C_QuestLog.GetQuestObjectives = function() return { { finished = false } } end
    U.IsOnQuest = function(q) return q == 760 end
    local one = { action = "C", qid = { 760 }, qo = "1" }
    local two = { action = "C", qid = { 760 }, qo = "2" }
    t("objectives: a step numbered past the quest's objectives is dropped", NS.Cond.StepApplies(one) and not NS.Cond.StepApplies(two))
    U.IsOnQuest = function() return false end
    t("objectives: kept while the quest is not in the log", NS.Cond.StepApplies(two))
    C_QuestLog.GetQuestObjectives, U.IsOnQuest = objs, on
end

-- close spots of one quest: the one on screen stays (owner: "darting between them")
do
    local home = { PLAYER.x, PLAYER.y, PLAYER.wx, PLAYER.wy }
    local function stand(x) PLAYER.x, PLAYER.y = x, 0.50 PLAYER.wx, PLAYER.wy = z2w(x, 0.50, 1429) end
    local function spot(q, x) return { action = "C", route = true, qid = { q }, coords = { { x = x, y = 0.50 } }, zone = 1429, key = q .. ":" .. x } end
    local a, b, other = spot(5, 0.50), spot(5, 0.52), spot(6, 0.52)
    stand(0.515)                                          -- 52 yd from a, 17 yd from b
    local out = NS.StepOrder.Nearest({ a, b }, NS.Router, a)
    t("close spots: the one on screen stays while another of the quest is a little nearer", out[1] == a, out[1].key)
    stand(0.5199)
    t("close spots: standing on another switches to it", NS.StepOrder.Nearest({ a, b }, NS.Router, a)[1] == b)
    stand(0.515)
    t("close spots: a much nearer spot of a different quest still wins", NS.StepOrder.Nearest({ a, other }, NS.Router, a)[1] == other)
    PLAYER.x, PLAYER.y, PLAYER.wx, PLAYER.wy = home[1], home[2], home[3], home[4]
end

-- quests an item starts: a rare's drop waits until held; otherwise "get it", then "use it" where you stand
do
    local C, U = NS.Cond, NS.Util
    local has, rare, name = U.HasItem, NS.QuestRare, U.ItemName
    local held = false
    U.HasItem = function() return held end
    U.ItemName = function() return "Demon Scarred Cloak" end
    NS.QuestRare = { [770] = 4854 }
    local step = { action = "A", qid = { 770 }, item = 4854, title = "The Demon Scarred Cloak", coords = { { x = 0.39, y = 0.469 } }, zone = 1412 }
    t("rare drop: not offered without the item", not C.StepApplies(step) and not A.Offer({ q = 770, cat = "Quests" }))
    held = true
    t("rare drop: offered once the item is held", C.StepApplies(step))
    local use = P.Shown(step)
    t("starter held: says to use it, with the item button, where you stand", use.title:find("use Demon Scarred Cloak", 1, true) and use.item == 4854
        and use.coords[1].x == PLAYER.x, use.title)
    held, NS.QuestRare = false, nil
    local get = P.Shown(step)
    t("starter not held: says to get it first", get.action == "l" and get.title == "Get Demon Scarred Cloak (it starts The Demon Scarred Cloak)" and get.partKill, get.title)
    U.HasItem, NS.QuestRare, U.ItemName = has, rare, name
end

-- far-distance arrow wording tells Accept / Turn in / counted objectives apart, and multi-QID Accept steps in the log are skipped
do
    local acc = steps({ "A Fungal Spores|QID|848|M|75.0,60.0|Z|1429; Elwynn Forest|" })[1]
    local obj = steps({ "C Fungal Spores|QID|848|QO|1|M|75.0,60.0|Z|1429; Elwynn Forest|" })[1]
    local ti  = steps({ "T Fungal Spores|QID|848|M|75.0,60.0|Z|1429; Elwynn Forest|" })[1]
    P.current, P.nowText = acc, "Accept Fungal Spores"
    NS.Router.Invalidate()
    local ra = NS.Router.Recommendation()
    t("arrow far accept: says Go accept", ra and ra.text == "Go accept Fungal Spores", ra and ra.text)

    P.current, P.nowText = obj, "Fungal Spores: 0/4"
    NS.Router.Invalidate()
    local rc = NS.Router.Recommendation()
    t("arrow far objective: includes objective progress", rc and rc.text == "Go to Fungal Spores: 0/4", rc and rc.text)

    P.current, P.nowText = ti, "Turn in Fungal Spores"
    NS.Router.Invalidate()
    local rt = NS.Router.Recommendation()
    t("arrow far turnin: says Go turn in", rt and rt.text == "Go turn in Fungal Spores", rt and rt.text)

    local prevCur = P.current
    local multiA = steps({ "A Both Quests|QID|1951^1952|M|40.2,60.1|Z|1429; Elwynn Forest|" })[1]
    multiA.key = "A1951+1952"
    LOG[1952] = "incomplete"
    local ft = P.FindTogether and (function()
        P.steps = { acc, multiA }
        P.cursor = 1
        return P.FindTogether(acc)
    end)()
    local foundMulti = false
    for _, e in ipairs(ft or {}) do if e.q == 1951 then foundMulti = true end end
    t("findTogether: skips multi-QID accept when second QID is in log", not foundMulti)
    LOG[1952] = nil
    P.current = prevCur
end

-- Multi-mob hunt areas (The Disruption Ends): arrow sends the player to the best location (<= KILL_ARRIVE_YARDS)
-- before turning into crossbones (with hunt-area hysteresis); specific NPC kills (1/1) and ground pickup items
-- stay an arrow and point straight at their spawn.
do
    local home = { PLAYER.map, PLAYER.x, PLAYER.y, PLAYER.wx, PLAYER.wy, PLAYER.inst }
    local realObjs = C_QuestLog.GetQuestObjectives
    C_QuestLog.GetQuestObjectives = function(q)
        if q == 872 then return { { type = "monster", text = "Razormane Geomancer slain: 3/8", numRequired = 8, finished = false } } end
        if q == 176 then return { { type = "monster", text = "Hogger slain: 0/1", numRequired = 1, finished = false } } end
        if q == 3601 then return { { type = "object", text = "Kim'Jael's Scope: 0/1", numRequired = 1, finished = false } } end
        if q == 6462 then return { { type = "item", text = "Troll Charm: 2/8", numRequired = 8, finished = false } } end
        return {}
    end
    LOG[872] = "log"
    -- Elwynn stub: 4000 yd wide, 3000 yd tall -> x delta 0.045 = 180 yd from (0.50, 0.50); sibling obj at (0.54, 0.54) -> ~200 yd spread
    local qo1 = steps({ "C The Disruption Ends|QID|872|QO|1|T|Razormane Geomancer|M|50.0,50.0|Z|1429; Elwynn Forest|N|Razormane Geomancer slain (8)|" })[1]
    local qo2 = steps({ "C The Disruption Ends|QID|872|QO|2|T|Razormane Defender|M|54.0,54.0|Z|1429; Elwynn Forest|N|Razormane Defender slain (8)|" })[1]
    local prevSteps, prevCur, prevNow = P.steps, P.current, P.nowText
    P.steps = { qo1, qo2 }
    P.current, P.nowText = qo1, "Razormane Geomancer slain: 3/8"

    -- 1) Approaching at 180 yd BEFORE reaching the best location: must remain a directional Go-to arrow
    PLAYER.map, PLAYER.x, PLAYER.y = 1429, 0.455, 0.50
    PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(PLAYER.x, PLAYER.y, 1429)
    NS.Router.Invalidate()
    local rMid = NS.Router.Recommendation()
    t("hunt area: 180 yd before reaching best location stays directional arrow (not crossbones)",
        rMid and not rMid.near and not rMid.kill and rMid.text:find("^Go to ") ~= nil,
        rMid and (tostring(rMid.near) .. " " .. tostring(rMid.kill) .. " " .. tostring(rMid.text)))

    -- 2) Arriving at the best location (<= 60 yd): switches to crossbones
    PLAYER.x = 0.490   -- 40 yd from (0.50, 0.50)
    PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(PLAYER.x, PLAYER.y, 1429)
    local rAt = NS.Router.Recommendation()
    t("hunt area: arriving at best location (40 yd) turns arrow into crossbones",
        rAt and rAt.near == true and rAt.kill == true and rAt.area == true and rAt.text == "Razormane Geomancer slain: 3/8",
        rAt and (tostring(rAt.near) .. " " .. tostring(rAt.kill) .. " " .. tostring(rAt.text)))

    -- 3) Stepping back out to 180 yd while fighting inside the camp keeps crossbones (hysteresis)
    PLAYER.x = 0.455
    PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(PLAYER.x, PLAYER.y, 1429)
    local rCamp = NS.Router.Recommendation()
    t("hunt area: hysteresis keeps crossbones at 180 yd after arriving at camp",
        rCamp and rCamp.near == true and rCamp.kill == true and rCamp.area == true,
        rCamp and (tostring(rCamp.near) .. " " .. tostring(rCamp.kill)))

    -- 4) Leaving the hunt area completely (800 yd) resets back to a directional arrow
    PLAYER.x = 0.30
    PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(PLAYER.x, PLAYER.y, 1429)
    local rFar = NS.Router.Recommendation()
    t("hunt area: leaving camp (800 yd) resets back to directional Go-to arrow",
        rFar and not rFar.near and not rFar.kill and rFar.text:find("^Go to ") ~= nil,
        rFar and rFar.text)

    -- 5) Specific NPC to kill (numRequired == 1): stays an arrow pointing to its spawn even at 20 yd
    LOG[176] = "log"
    local npcStep = steps({ "C Wanted: \"Hogger\"|QID|176|QO|1|T|Hogger|M|27.0,86.0|Z|1429; Elwynn Forest|N|Hogger slain (1)|" })[1]
    P.steps = { npcStep }
    P.current, P.nowText = npcStep, "Hogger slain: 0/1"
    PLAYER.x, PLAYER.y = 0.275, 0.860 -- 20 yd away
    PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(PLAYER.x, PLAYER.y, 1429)
    NS.Router.Invalidate()
    local rNpc = NS.Router.Recommendation()
    t("specific NPC kill: stays a directional arrow pointing to spawn even at 20 yd (not crossbones)",
        P.IsKillStep(npcStep) and P.IsSpecificKill(npcStep) and rNpc and rNpc.near == true and not rNpc.kill,
        rNpc and (tostring(rNpc.near) .. " " .. tostring(rNpc.kill)))

    -- 6) Ground pickup object / non-creature item (o.type == 'object' or chest/ground item): stays an arrow pointing to spawn even at 20 yd
    LOG[3601], LOG[6462] = "log", "log"
    local objStep = steps({ "C Kim'jael Indeed!|QID|3601|QO|1|M|58.9,28.4|Z|1429; Elwynn Forest|N|Kim'Jael's Scope. Comes from Kim'jael's Equipment, slain bodies nearby.|" })[1]
    local chestStep = steps({ "C Troll Charm|QID|6462|QO|1|L|16602 8|M|40.9,33.6|Z|1429; Elwynn Forest|N|Troll Charm (8). Comes from Troll Chest.|" })[1]
    P.steps = { objStep }
    P.current, P.nowText = objStep, "Kim'Jael's Scope: 0/1"
    PLAYER.x, PLAYER.y = 0.594, 0.284
    PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(PLAYER.x, PLAYER.y, 1429)
    NS.Router.Invalidate()
    local rObj = NS.Router.Recommendation()
    t("ground object pickup: stays an arrow even when note mentions 'slain' (not crossbones)",
        not P.IsKillStep(objStep) and rObj and rObj.near == true and not rObj.kill,
        rObj and (tostring(rObj.near) .. " " .. tostring(rObj.kill)))

    P.steps = { chestStep }
    P.current, P.nowText = chestStep, "Troll Charm: 2/8"
    PLAYER.x, PLAYER.y = 0.414, 0.336
    PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(PLAYER.x, PLAYER.y, 1429)
    NS.Router.Invalidate()
    local rChest = NS.Router.Recommendation()
    t("ground chest item pickup: stays an arrow pointing to spawn (not crossbones)",
        not P.IsKillStep(chestStep) and rChest and rChest.near == true and not rChest.kill,
        rChest and (tostring(rChest.near) .. " " .. tostring(rChest.kill)))

    P.steps, P.current, P.nowText = prevSteps, prevCur, prevNow
    LOG[872], LOG[176], LOG[3601], LOG[6462] = nil, nil, nil, nil
    C_QuestLog.GetQuestObjectives = realObjs
    PLAYER.map, PLAYER.x, PLAYER.y, PLAYER.wx, PLAYER.wy, PLAYER.inst = home[1], home[2], home[3], home[4], home[5], home[6]
end

-- Yellow-only quest level gating (waits past red +5 and orange +3/+4 until yellow <= player+2) and Group content toggle
do
    local qlvl, qgrp, prevGroup = NS.QuestLevel, NS.QuestGroup, NS.db.profile.groupContent
    local was = UnitLevel
    local realTag = C_QuestLog.GetQuestTagInfo
    local function q(id) return { q = id, cat = "Quests" } end
    UnitLevel = function() return 12 end
    NS.QuestLevel = { [9601] = 1000 + 17, [9602] = 1000 + 15, [9603] = 1000 + 14, [9604] = 1000 + 12, [9605] = 1000 + 12 }
    NS.QuestGroup = { [9604] = true }
    NS.db.profile.groupContent = false
    C_QuestLog.GetQuestTagInfo = function(id) return id == 9605 and { tagID = 1 } or nil end
    t("yellow gate: red (+5) quest is held back", not A.Offer(q(9601)))
    t("yellow gate: orange (+3) quest waits until yellow", not A.Offer(q(9602)))
    t("yellow gate: yellow (+2) quest is offered", A.Offer(q(9603)))
    -- the mobs a quest needs count like its level (a yellow quest in a camp of red ones waits)
    local qmob = NS.QuestMobLevel
    NS.QuestMobLevel = { [9603] = 15 }
    t("mob gate: a yellow quest with mobs 3 levels up waits", not A.Offer(q(9603)))
    LOG[9603] = "log"
    t("mob gate: ...also when it is already in the log", not A.Offer(q(9603)))
    LOG[9603] = "complete"
    t("mob gate: ...but a finished one is handed in", A.Offer(q(9603)))
    LOG[9603] = nil
    NS.QuestMobLevel = { [9603] = 14 }
    t("mob gate: mobs 2 levels up are fine", A.Offer(q(9603)))
    NS.QuestMobLevel = qmob
    t("group content: off by default hides NS.QuestGroup elite quest", not A.Offer(q(9604)))
    t("group content: off by default hides live QuestTag group quest", not A.Offer(q(9605)))
    LOG[9604] = "complete"
    t("group content: already-finished group quest can still be turned in", A.Offer(q(9604)))
    LOG[9604] = nil
    A.SetGroupContent(true)
    t("group content: clicking checkbox includes elite and live group quests", A.GroupContentOn() and A.Offer(q(9604)) and A.Offer(q(9605)))
    -- Non-Quests categories (e.g. Dungeons) are unaffected when groupContent is off
    A.SetGroupContent(false)
    t("group content: Dungeons category still offers its quests when unticked", A.Offer({ q = 9604, cat = "Dungeons" }))
    -- Items category also skips instance maps and dungeon/group/too-high quest reward items unless Group content is ticked
    local origData = NS.ATTItemsData
    local prevMap221 = MAPS[221]
    MAPS[221] = { "Blackfathom Deeps", 48, 0, 0, 1000, 1000, 1440, 4 }
    NS.ATTItemsData = table.concat({
        "9201,i,9201,0,221,50.0,50.0,c,100",    -- instance map item
        "9202,i,9202,0,1429,50.0,50.0,q,201",   -- dungeon guide quest item (t:dungeon has qid 201)
        "9203,i,9203,0,1429,50.0,50.0,q,9604",  -- NS.QuestGroup quest item
        "9204,i,9204,0,1429,50.0,50.0,q,9601",  -- red quest reward item (lvl 17 vs player 12)
        "9205,i,9205,0,1429,50.0,50.0,o,0",     -- normal outdoor world item
    }, "\n")
    A.Invalidate()
    local items = A.ItemUnits()
    local byId = {} for _, iu in ipairs(items) do byId[iu.item] = iu end
    t("items group: skips instance-map item when unticked", not A.Offer(byId[9201]))
    t("items group: skips dungeon-quest reward item when unticked", not A.Offer(byId[9202]))
    t("items group: skips QuestGroup elite-quest item when unticked", not A.Offer(byId[9203]))
    t("items group: skips red/orange quest reward item", not A.Offer(byId[9204]))
    t("items group: keeps outdoor non-group item", A.Offer(byId[9205]))
    A.SetGroupContent(true)
    t("items group: ticking Group content includes instance and dungeon/elite items",
        A.Offer(byId[9201]) and A.Offer(byId[9202]) and A.Offer(byId[9203]))
    A.SetGroupContent(false)
    NS.ATTItemsData, MAPS[221] = origData, prevMap221
    A.Invalidate()
    NS.QuestLevel, NS.QuestGroup, UnitLevel, C_QuestLog.GetQuestTagInfo, NS.db.profile.groupContent = qlvl, qgrp, was, realTag, prevGroup
end

-- Legacy Points at lvl 15: hide dungeons/raids/Valthalak unless Group content is checked, block high-level challenges
-- (Razorfen Downs, Raids, Valthalak, Novice Hunter 25), and enforce DangerZone on high-level explore zones.
do
    local wasLvl, zLvl, prevGroup, prevCls = UnitLevel, NS.ZoneLevel, NS.db.profile.groupContent, NS.player.class
    local prevMap1413, prevMap1447 = MAPS[1413], MAPS[1447]
    MAPS[1413] = { "The Barrens", 12, 0, 0, 1000, 1000, 1, 3 }
    MAPS[1447] = { "Azshara", 48, 0, 0, 1000, 1000, 1, 3 }
    NS.ZoneLevel = { [1413] = 15, [1447] = 52 }
    UnitLevel = function() return 15 end
    NS.player.class = "HUNTER"
    NS.db.profile.groupContent = false

    G.Register({ id = "legacy:forever:novice-spelunker", name = "Novice Spelunker", type = "Legacy Points",
        text = "C Wailing Caverns|ACH|62031;230763|M|47.7,35.0|Z|1413; The Barrens|N|Complete Wailing Caverns.|" })
    G.Register({ id = "legacy:forever:master-spelunker", name = "Master Spelunker", type = "Legacy Points",
        text = "C Razorfen Downs|ACH|62033;230780|M|50.9,92.9|Z|1413; The Barrens|N|Complete Razorfen Downs.|" })
    G.Register({ id = "legacy:forever:raids", name = "Raids", type = "Legacy Points",
        text = "C Onyxia|ACH|684;230798|M|52.9,77.7|Z|1445; Dustwallow Marsh|N|Defeat Onyxia.|" })
    G.Register({ id = "legacy:forever:valthalak", name = "Lord Valthalak Laid to Rest", type = "Legacy Points",
        text = "C Lord Valthalak Laid to Rest|ACH|62054|FIXED|M|34.9,38.3|Z|1454; Orgrimmar|N|Complete questline.|" })
    G.Register({ id = "legacy:forever:classes", name = "Classes", type = "Legacy Points",
        text = "C Novice Hunter|ACH|61989|C|Hunter|NOGEO|counter|N|Reach level 25 for the first time on a Hunter.|" })
    G.Register({ id = "legacy:forever:explore-kalimdor", name = "Explorer: Kalimdor", type = "Legacy Points",
        text = table.concat({
            "C Lushwater Oasis|ACH|750;124158|M|46.7,38.9|Z|1413; The Barrens|N|Explore The Barrens.|",
            "C Ravencrest Monument|ACH|852;127911|M|70.6,85.0|Z|1447; Azshara|N|Explore Azshara.|",
        }, "\n") })

    A.Invalidate()
    local pool = A.Pool("Legacy Points")
    local byKey = {} for _, lu in ipairs(pool) do byKey[lu.key] = lu end

    -- Solo lvl 15 standing in Barrens sees Lushwater Oasis, NOT Wailing Caverns, Razorfen Downs, Onyxia, Valthalak, Hunter 25, or Azshara
    local stOasis = byKey["a750/124158"]
    local stWC = byKey["a62031/230763"]
    local stRFD = byKey["a62033/230780"]
    local stOny = byKey["a684/230798"]
    local stVal = byKey["a62054/0"]
    local stH25 = byKey["a61989/0"]
    local stAzs = byKey["a852/127911"]
    t("legacy solo: Lushwater Oasis in Barrens is offered and safe at lvl 15",
        A.Offer(stOasis) and A.SafeUnit(stOasis) and type(A.UnitState(stOasis)) == "table")
    t("legacy solo: Wailing Caverns hidden when Group content is unchecked", not A.Offer(stWC))
    t("legacy solo: Razorfen Downs hidden and level-blocked (36 > 15)",
        not A.Offer(stRFD) and A.UnitState(stRFD) == "blocked")
    t("legacy solo: Onyxia raid hidden and level-blocked (60 > 15)",
        not A.Offer(stOny) and A.UnitState(stOny) == "blocked")
    t("legacy solo: Valthalak summary hidden and level-blocked (58 > 15)",
        not A.Offer(stVal) and A.UnitState(stVal) == "blocked")
    t("legacy lvl: Novice Hunter (lvl 25) blocked at lvl 15", A.UnitState(stH25) == "blocked")
    t("legacy danger: Azshara (lvl 52) blocked by DangerZone at lvl 15", not A.SafeUnit(stAzs))

    A.SetGroupContent(true)
    t("legacy group: Wailing Caverns (lvl 10) becomes available at lvl 15, while Razorfen Downs stays level-blocked",
        A.Offer(stWC) and type(A.UnitState(stWC)) == "table" and A.UnitState(stRFD) == "blocked")

    UnitLevel = function() return 25 end
    t("legacy lvl: Novice Hunter unblocked at lvl 25", type(A.UnitState(stH25)) == "table")

    A.SetGroupContent(false)
    NS.ZoneLevel, UnitLevel, NS.db.profile.groupContent, NS.player.class = zLvl, wasLvl, prevGroup, prevCls
    MAPS[1413], MAPS[1447] = prevMap1413, prevMap1447
    A.Invalidate()
end

-- Classic/Forever string group tag, numeric GetQuestTagInfo, dungeon-interior quest gating (e.g. Deviate Hides),
-- live log level override, and PLAYER_TARGET_CHANGED live red-elite observation
do
    local realTag, realCQLTag = GetQuestTagInfo, C_QuestLog.GetQuestTagInfo
    local realGetInfo, realGetLogTitle, realNumLog = C_QuestLog.GetInfo, GetQuestLogTitle, GetNumQuestLogEntries
    local realCls, realLvl, realExists, realDead, realPlayer, realAttack, realName =
        UnitClassification, UnitLevel, UnitExists, UnitIsDead, UnitIsPlayer, UnitCanAttack, UnitName
    local prevQl = NS.QuestLevel
    NS.QuestLevel = NS.QuestLevel or {}
    local prevGroup = NS.db.profile.groupContent
    NS.db.profile.groupContent = false

    -- 1) Quests with objectives inside a dungeon guide (like 201 after "D Enter ...") are hidden from Quests while Group content is off
    t("dungeon interior: 201 inside t:dungeon is hidden from Quests when Group content is off",
        not A.Offer({ q = 201, cat = "Quests" }) and A.IsGroupQuest(201))

    -- 2) Numeric GetQuestTagInfo + Classic string group tag on GetQuestLogTitle + live level override
    C_QuestLog.GetQuestTagInfo = function(id) return id == 9701 and 1 or nil end
    t("live group: numeric GetQuestTagInfo(1) hides group quest", not A.Offer({ q = 9701, cat = "Quests" }))
    C_QuestLog.GetQuestTagInfo = nil
    C_QuestLog.GetInfo = nil
    LOG[9702] = "log"
    GetNumQuestLogEntries = function() return 1 end
    GetQuestLogTitle = function(i) return i == 1 and "Elite Hunt", 15, "Elite", false, false, false, 0, 9702 end
    t("live group: GetQuestLogTitle string 'Elite' hides quest when Group content is off",
        not A.Offer({ q = 9702, cat = "Quests" }))
    LOG[9703] = "log"
    NS.QuestLevel[9703] = 10014
    UnitLevel = function() return 15 end
    GetQuestLogTitle = function(i) return i == 1 and "Scaled Boss", 21, 0, false, false, false, 0, 9703 end
    t("live level: in-log level 21 overrides stale static level 14 at player 15",
        not A.Offer({ q = 9703, cat = "Quests" }))
    LOG[9702], LOG[9703] = nil, nil

    -- 3) Targeting a red elite matching the current step records observedElite/observedRed and skips the unit
    local redUnit = { key = "q9704", cat = "Quests", q = 9704, steps = {
        { action = "K", title = "Kill Krom'zar", target = "Warlord Krom'zar", qid = { 9704 }, guide = "auto:quests", index = 1 }
    } }
    NS.QuestLevel[9704] = 10015
    NS.Progress.guide = { id = "auto:quests", auto = "Quests" }
    A.current = redUnit
    NS.Progress.current = redUnit.steps[1]
    UnitExists = function() return true end
    UnitIsDead = function() return false end
    UnitIsPlayer = function() return false end
    UnitCanAttack = function() return true end
    UnitClassification = function() return "elite" end
    UnitLevel = function() return 20 end
    UnitName = function() return "Warlord Krom'zar" end
    t("target safeguard: quest 9704 initially offered before targeting red elite", A.Offer(redUnit))
    for _, fn in ipairs(NS.wowHandlers and NS.wowHandlers.PLAYER_TARGET_CHANGED or {}) do fn("PLAYER_TARGET_CHANGED") end
    t("target safeguard: targeting red elite Warlord Krom'zar blocks quest 9704 for session", not A.Offer(redUnit))

    -- 4) Achievements pool on an instance map checks isInstanceMap cleanly (no global nil lookup)
    local prev221 = MAPS[221]
    MAPS[221] = { "Blackfathom Deeps", 48, 0, 0, 1000, 1000, 1440, 4 }
    G.Register({ id = "ach:test:inst", name = "Test Inst Ach", type = "Achievements",
        text = "C Defeat Aku'mai|ACH|9901;1|M|50.0,50.0|Z|221; Blackfathom Deeps|N|Inside instance.|" })
    A.Invalidate()
    local apool = A.Pool("Achievements")
    local instAch
    for _, au in ipairs(apool) do if au.key == "a9901/1" then instAch = au break end end
    t("achievements: instance-map achievement marked groupContent and skipped while unticked",
        instAch and instAch.groupContent == true and not A.Offer(instAch))
    MAPS[221] = prev221

    -- 5) PickClosestItems respects A.Offer (instance map skipped) and optional itemKind filter (Mounts vs Appearances)
    local realATT, realMap221 = NS.ATTItemsData, MAPS[221]
    MAPS[221] = { "Blackfathom Deeps", 48, 0, 0, 1000, 1000, 1440, 4 }
    NS.ATTItemsData = table.concat({
        "9801,s,501,0,221,50.0,50.0,c,100",    -- closest (inside instance -> skipped when solo!)
        "9802,s,502,0,1429,40.2,60.2,o,0",     -- outdoor appearance
        "9803,m,503,0,1429,42.0,62.0,c,101",   -- outdoor mount
    }, "\n")
    A.Invalidate()
    -- owner 2026-12-10: no master route over Items; each kind starts its own
    t("Items: a start with no kind is refused", A.Start("Items") == false)
    A.Start("Items", "s")
    local iuAll = A.current
    t("PickClosestItems: skips instance-map item and picks outdoor appearance", iuAll and iuAll.item == 9802, iuAll and iuAll.item)
    A.Start("Items", "m")
    local iuMount = A.current
    t("Items filter: Start('Items', 'm') picks only Mounts", iuMount and iuMount.item == 9803, iuMount and iuMount.item)
    A.Start("Items", "s")
    NS.ATTItemsData, MAPS[221] = realATT, realMap221
    A.Invalidate()

    -- 6) Pressing Next Arrow (IgnoreCurrent) on an auto category ignores the entire quest/objective and moves to next closest;
    --    UnignoreLast restores it cleanly.
    A.Start("Quests")
    local firstQ = P.current and P.current.qid and P.current.qid[1]
    t("ignore: Quests starts with a current step", firstQ ~= nil and P.current ~= nil)
    if firstQ then
        A.IgnoreCurrent()
        local secondQ = P.current and P.current.qid and P.current.qid[1]
        t("ignore: IgnoreCurrent marks quest ignored and advances to next closest (not step 2 of same quest)",
            A.IsQuestIgnored(firstQ) and secondQ ~= firstQ and not A.Offer({ q = firstQ, cat = "Quests" }))
        t("ignore: UnignoreLast restores the ignored quest", A.UnignoreLast() and not A.IsQuestIgnored(firstQ))
        A.ClearIgnored("Quests")
    end

    -- 7) Cross-zone turn-in endpoint resolution: P.QuestSpot(..., true) skips zone-border transition indicators
    --    (isMapIndicatorQuest = true) on the current map in favor of the actual final endpoint on sibling zone maps,
    --    and turnInStep locks _finalSpot so the turn-in never shifts across intermediate waypoints.
    local realQOM, realGetMapInfo, realGetChildren = C_QuestLog.GetQuestsOnMap, C_Map.GetMapInfo, C_Map.GetMapChildrenInfo
    local prevMap1420, prevMap1421 = MAPS[1420], MAPS[1421]
    local prevPMap, prevPX, prevPY = PLAYER.map, PLAYER.x, PLAYER.y
    local function setPos(m, px, py)
        PLAYER.map, PLAYER.x, PLAYER.y = m, px, py
        PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(px, py, m)
    end
    MAPS[1420] = { "Tirisfal Glades", 0, 3837.50, 3033.33, 4518.75, 3012.50, 1415, 3 }
    MAPS[1421] = { "Silverpine Forest", 0, 1666.67, 3450.00, 4200.00, 2800.00, 1415, 3 }
    setPos(1421, 0.43, 0.41)
    C_Map.GetMapInfo = function(m)
        if m == 1421 or m == 1420 then return { mapID = m, name = MAPS[m][1], parentMapID = 1415 } end
        return realGetMapInfo and realGetMapInfo(m) or nil
    end
    C_Map.GetMapChildrenInfo = function(parent)
        if parent == 1415 then return { { mapID = 1420 }, { mapID = 1421 } } end
        return {}
    end
    local qomCalls = 0
    C_QuestLog.GetQuestsOnMap = function(m)
        qomCalls = qomCalls + 1
        if m == 1421 then return { { questID = 99440, x = 0.675, y = 0.215, isMapIndicatorQuest = true } } end
        if m == 1420 then return { { questID = 99440, x = 0.60, y = 0.50, isMapIndicatorQuest = false } } end
        return {}
    end
    local qm, qx, qy, qfinal = P.QuestSpot(99440, nil, true)
    t("QuestSpot finalOnly: skips zone-border indicator on current map and resolves final Tirisfal endpoint",
        qm == 1420 and math.abs(qx - 0.60) < 1e-6 and math.abs(qy - 0.50) < 1e-6 and qfinal == true, tostring(qm))
    local realLogQ = U.LogQuests
    LOG[99440] = "complete"
    U.LogQuests = function() return { 99440 } end
    A.Start("Quests")
    local ts1 = P.current
    t("turnInStep: custom cross-zone quest points directly at final Tirisfal endpoint",
        ts1 and ts1.qid and ts1.qid[1] == 99440 and ts1.zone == 1420 and ts1._finalSpot == true, ts1 and ts1.zone)
    C_QuestLog.GetQuestsOnMap = function() return { { questID = 99440, x = 0.11, y = 0.22, isMapIndicatorQuest = true } } end
    P.Refresh()
    t("turnInStep: _finalSpot locks final endpoint and ignores subsequent moving transition indicators",
        P.current and P.current.zone == 1420 and math.abs(P.current.coords[1].x - 0.60) < 1e-6)
    LOG[99440] = nil
    U.LogQuests = realLogQ
    C_QuestLog.GetQuestsOnMap, C_Map.GetMapInfo, C_Map.GetMapChildrenInfo = realQOM, realGetMapInfo, realGetChildren
    MAPS[1420], MAPS[1421] = prevMap1420, prevMap1421
    setPos(prevPMap, prevPX, prevPY)

    -- 8) Batch mode IgnoreCurrent / UnignoreLast (quest member + HomeStep "Set your home" + elite target skip + stale batch:* scrub)
    do
        local prevBatch = A.BatchOn()
        local realBind = GetBindLocation
        local realLogQ2 = U.LogQuests
        -- Stale "batch:*" keys from older builds are scrubbed automatically by A.Store()
        NS.db.char.auto.ignored["batch:q527"] = "Quests"
        NS.db.char.auto.ignored["batch:q501"] = "Quests"
        local st = A.Store()
        t("batch ignore: stale batch:* keys scrubbed on Store()", st.ignored["batch:q527"] == nil and st.ignored["batch:q501"] == nil)

        A.SetBatch(true)
        A.ClearIgnored("Quests")
        local prevFac8 = NS.player and NS.player.faction
        if NS.player then NS.player.faction = "Alliance" end
        UnitFactionGroup = function() return "Alliance" end
        UnitLevel = function() return 15 end
        setPos(1429, 0.437, 0.658) -- Goldshire Inn (43.7, 65.8)
        local prevInnData, prevInnFac = NS.InnData, NS.InnFaction
        NS.InnData = { ["Goldshire"] = { "Elwynn Forest", 43.7, 65.8 }, ["Lakeshire"] = { "Redridge Mountains", 26.7, 44.4 } }
        NS.InnFaction = { ["Goldshire"] = "Alliance", ["Lakeshire"] = "Alliance" }
        GetBindLocation = function() return "Lakeshire" end
        NS.db.char.bind = nil
        -- Put 3 quests in log that hand in near Goldshire so HomeStep offers "Set Goldshire as your home"
        local qIds = { 98001, 98002, 98003 }
        local bLines = {}
        for idx, qid in ipairs(qIds) do
            bLines[#bLines + 1] = ("A BatchQ %d|QID|%d|M|43.7,65.8|Z|1429; Elwynn Forest|LVL|15|"):format(idx, qid)
            bLines[#bLines + 1] = ("C BatchQ %d|QID|%d|T|BatchHog %d|M|%d.0,74.0|Z|1429; Elwynn Forest|LVL|15|"):format(idx, qid, idx, 50 + idx * 2)
            bLines[#bLines + 1] = ("T BatchQ %d|QID|%d|M|43.7,65.8|Z|1429; Elwynn Forest|LVL|15|"):format(idx, qid)
            LOG[qid] = "log"
        end
        G.Register({ id = "t:batch_ignore", name = "Batch Ignore", type = "Quests", zone = 1429, minlevel = 1, maxlevel = 20, text = table.concat(bLines, "\n") })
        local savedList = {}
        for _, id in ipairs(G.list) do savedList[#savedList + 1] = id end
        for i = #G.list, 1, -1 do if G.list[i] ~= "t:batch_ignore" then table.remove(G.list, i) end end
        U.LogQuests = function() return { 98001, 98002, 98003 } end
        A.Invalidate()
        A.Start("Quests")
        t("batch home ignore: HomeStep offered first at Goldshire while in Batch mode",
            A.current and A.current.batch ~= nil and P.current and P.current.action == "h",
            P.current and P.current.title)
        t("batch home ignore: IgnoreCurrent dismisses HomeStep via home:* key without writing batch:*",
            A.IgnoreCurrent() and st.ignored["home:Goldshire"] == "Quests"
            and not (P.current and P.current.action == "h"),
            P.current and P.current.title)
        local hasBatchKey = false
        for k in pairs(st.ignored) do if tostring(k):sub(1, 6) == "batch:" then hasBatchKey = true end end
        t("batch home ignore: zero batch:* keys written and batch quests remain active",
            not hasBatchKey and P.current and P.current.qid ~= nil)

        -- Restoring via Back (UnignoreLast) brings HomeStep back
        t("batch home ignore: UnignoreLast restores HomeStep",
            A.UnignoreLast() and st.ignored["home:Goldshire"] == nil and P.current and P.current.action == "h")
        A.IgnoreCurrent() -- dismiss HomeStep again so a batch quest objective is current

        -- Ignoring a quest objective inside a batch ignores only that quest (q<id>), advancing to the remaining batch quests
        local curQ = P.current and P.current.qid and P.current.qid[1]
        t("batch quest ignore: current step is a batch member quest", curQ ~= nil)
        A.IgnoreCurrent()
        local nextQ = P.current and P.current.qid and P.current.qid[1]
        t("batch quest ignore: marks member quest ignored (not batch:*) and routes to next batch member",
            A.IsQuestIgnored(curQ) and st.ignored["q" .. tostring(curQ)] == "Quests" and nextQ ~= nil and nextQ ~= curQ,
            tostring(curQ) .. " -> " .. tostring(nextQ))

        -- Targeting an elite mob on a batch member quest marks that member quest observedElite and skips it without looping
        NS.db.profile.groupContent = false
        local eliteQ = P.current and P.current.qid and P.current.qid[1]
        local eliteMob = P.current and P.current.target
        UnitExists = function(u) return u == "target" end
        UnitIsDead = function() return false end
        UnitIsPlayer = function() return false end
        UnitCanAttack = function() return true end
        UnitClassification = function() return "elite" end
        UnitLevel = function(u) return u == "target" and 10 or 10 end
        UnitName = function(u) return u == "target" and eliteMob or "Player" end
        for _, h in ipairs(NS.wowHandlers.PLAYER_TARGET_CHANGED or {}) do h("PLAYER_TARGET_CHANGED") end
        local afterEliteQ = P.current and P.current.qid and P.current.qid[1]
        t("batch elite skip: targeting elite mob skips that member quest instead of looping on batch:*",
            eliteQ ~= nil and afterEliteQ ~= eliteQ, tostring(eliteQ) .. " -> " .. tostring(afterEliteQ))

        for _, qid in ipairs(qIds) do LOG[qid] = nil end
        A.ClearIgnored("Quests")
        A.SetBatch(prevBatch)
        if NS.player then NS.player.faction = prevFac8 end
        UnitFactionGroup = function() return (NS.player and NS.player.faction) or "Alliance" end
        NS.InnData, NS.InnFaction = prevInnData, prevInnFac
        GetBindLocation = realBind
        U.LogQuests = realLogQ2
        for i = #G.list, 1, -1 do table.remove(G.list, i) end
        for _, id in ipairs(savedList) do G.list[#G.list + 1] = id end
        G.registry["t:batch_ignore"] = nil
        setPos(prevPMap, prevPX, prevPY)
    end

    GetQuestTagInfo, C_QuestLog.GetQuestTagInfo = realTag, realCQLTag
    C_QuestLog.GetInfo, GetQuestLogTitle, GetNumQuestLogEntries = realGetInfo, realGetLogTitle, realNumLog
    UnitClassification, UnitLevel, UnitExists, UnitIsDead, UnitIsPlayer, UnitCanAttack, UnitName =
        realCls, realLvl, realExists, realDead, realPlayer, realAttack, realName
    NS.QuestLevel, NS.db.profile.groupContent = prevQl, prevGroup
    A.current, NS.Progress.current, NS.Progress.guide = nil, nil, nil
    A.Invalidate()
end

-- Grey mobs on a still-green quest (e.g. Souvenirs of Death QID 546): too old for xpOnly when needed mobs are grey
do
    local prevLvl = LEVEL
    local prevXP = NS.db.profile.xpOnly
    local prevQl, prevMl = NS.QuestLevel, NS.QuestMobLevel
    local prevUnitExists, prevDead, prevPlayer, prevAttack, prevTrivial, prevEnemy, prevUnitLvl, prevName, prevCls =
        UnitExists, UnitIsDead, UnitIsPlayer, UnitCanAttack, UnitIsTrivial, UnitIsEnemy, UnitLevel, UnitName, UnitClassification

    t("grey mob threshold: Classic formula at levels 5, 25, 29, 30, 40, 60",
        A.GreyMobLevel(5) == 0 and A.GreyMobLevel(25) == 18 and A.GreyMobLevel(29) == 22
        and A.GreyMobLevel(30) == 22 and A.GreyMobLevel(40) == 31 and A.GreyMobLevel(60) == 51)

    NS.db.profile.xpOnly = true
    NS.QuestLevel = { [546] = 20025, [5999] = 25029 }
    NS.QuestMobLevel = { [546] = 21 }
    local u546 = { key = "q546", q = 546, cat = "Quests" }

    -- Level 27: lvl 21 mobs still give XP (grey threshold = 20)
    LEVEL = 27
    t("grey mobs (lvl 27): Souvenirs of Death (lvl 25, mobs 21) is still offered", A.Offer(u546) == true)

    -- Level 29: quest 546 (25) is STILL green (29-25 = 4 <= GreenRange 6), yet lvl 21 mobs are grey (<= 22)
    LEVEL = 29
    LOG[546] = "log"
    t("grey mobs (lvl 29): green quest with grey mobs is refused when xpOnly is on (even in log)",
        A.Offer(u546) == false)
    NS.db.profile.xpOnly = false
    t("grey mobs (lvl 29): offered again when xpOnly is unchecked", A.Offer(u546) == true)
    NS.db.profile.xpOnly = true
    LOG[546] = "complete"
    t("grey mobs (lvl 29): already-completed quest stays offered for turn-in XP", A.Offer(u546) == true)
    LOG[546] = nil

    -- Live PLAYER_TARGET_CHANGED grey-mob observation skips an unmapped green quest with grey target mobs
    local savedList = {}
    for _, id in ipairs(G.list) do savedList[#savedList + 1] = id end
    local elwynn = NS.Util.MapIDByName("Elwynn Forest") or 1429
    G.Register({
        id = "t:grey_mob_live", name = "Hillsbrad Test", type = "Quests", zone = elwynn, minlevel = 20, maxlevel = 32,
        text = table.concat({
            ("A Live Grey Hunt|QID|5999|M|40,40|Z|%d; Elwynn Forest|"):format(elwynn),
            ("C Live Grey Hunt|QID|5999|T|Syndicate Watchman|M|41,41|Z|%d; Elwynn Forest|"):format(elwynn),
            ("T Live Grey Hunt|QID|5999|M|40,40|Z|%d; Elwynn Forest|"):format(elwynn),
        }, "\n"),
    })
    for i = #G.list, 1, -1 do if G.list[i] ~= "t:grey_mob_live" then table.remove(G.list, i) end end
    A.Invalidate()
    LEVEL = 29
    LOG[5999] = "log"
    PLAYER.map, PLAYER.x, PLAYER.y = elwynn, 0.41, 0.41
    PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(0.41, 0.41, elwynn)
    A.Start("quests")
    local liveU = A.current
    t("grey mobs live: unmapped green quest starts offered before targeting mob",
        liveU and liveU.q == 5999 and A.Offer(liveU) == true)
    UnitExists = function(u) return u == "target" end
    UnitIsDead = function() return false end
    UnitIsPlayer = function() return false end
    UnitCanAttack = function() return true end
    UnitIsEnemy = function() return true end
    UnitClassification = function() return "normal" end
    UnitTrivialCount = nil
    UnitIsTrivial = function() return true end
    UnitLevel = function(u) return u == "target" and 21 or LEVEL end
    UnitName = function(u) return u == "target" and "Syndicate Watchman" or "Player" end
    for _, h in ipairs(NS.wowHandlers.PLAYER_TARGET_CHANGED or {}) do h("PLAYER_TARGET_CHANGED") end
    t("grey mobs live: targeting grey required mob skips quest while xpOnly is on",
        A.Offer(liveU) == false)
    NS.db.profile.xpOnly = false
    t("grey mobs live: unchecking xpOnly restores the quest", A.Offer(liveU) == true)

    LOG[5999] = nil
    for i = #G.list, 1, -1 do table.remove(G.list, i) end
    for _, id in ipairs(savedList) do G.list[#G.list + 1] = id end
    G.registry["t:grey_mob_live"] = nil
    UnitExists, UnitIsDead, UnitIsPlayer, UnitCanAttack, UnitIsTrivial, UnitIsEnemy, UnitLevel, UnitName, UnitClassification =
        prevUnitExists, prevDead, prevPlayer, prevAttack, prevTrivial, prevEnemy, prevUnitLvl, prevName, prevCls
    NS.QuestLevel, NS.QuestMobLevel = prevQl, prevMl
    NS.db.profile.xpOnly, LEVEL = prevXP, prevLvl
    A.current, NS.Progress.current, NS.Progress.guide = nil, nil, nil
    A.Invalidate()
end

print(("\n%d passed, %d failed"):format(passed, failed))
os.exit(failed == 0 and 0 or 1)
