-- Offline smoke test for CompletionRoute's parser + routing, run with: luajit tools/test_offline.lua
-- Stubs just enough of the WoW API + HereBeDragons to exercise Guide.ParseLine, TravelGraph.FindPath, StepOrder.
package.path = "./?.lua;" .. package.path
local ADDON, NS = "CompletionRoute", {}
dofile("tools/stubs.lua")
local z2w, MAPS = z2w, MAPS
PLAYER = { map = 1429, x = 0.487, y = 0.42 } PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(PLAYER.x, PLAYER.y, PLAYER.map)
-- ---- load addon files ----
local function load(path)
    if path:match("^Guides/Imported_") and not io.open("CompletionRoute/" .. path, "r") then
        print("skip " .. path .. " (baked locally, gitignored)") return
    end
    local fn = assert(loadfile("CompletionRoute/" .. path)) fn(ADDON, NS)
end
for _, f in ipairs({ "Core/Init.lua", "Core/Util.lua", "Core/Conditions.lua", "Core/Guide.lua", "Data/Taxi_tbc.lua", "Data/Transit.lua", "Data/Access.lua", "Data/Inns.lua", "Data/ZoneAliases.lua", "Data/Roads_ek.lua", "Data/Roads_kalimdor.lua", "Routing/CostModel.lua", "Routing/TravelGraph.lua", "Routing/Roads.lua", "Routing/StepOrder.lua", "Routing/Router.lua", "Core/Account.lua", "Core/QuestCounts.lua", "Core/Professions.lua", "Core/Progress.lua", "Core/Recommend.lua", "Core/Sweep.lua" }) do load(f) end
-- fake ADDON_LOADED
CompletionRouteDB, CompletionRouteCharDB = nil, nil
for _, h in ipairs(NS.wowHandlers.ADDON_LOADED) do h("ADDON_LOADED", "CompletionRoute") end
NS.db.profile.debug = true
NS.db.profile.routing.assumeAllTaxi = true
-- 1) parser
local s = NS.Guide.ParseLine("C Wolves Across the Border|QID|33|M|46.89,39.05;51.6,40.9|Z|1429; Elwynn Forest|L|750 8|N|Diseased Young Wolves.|S|", 1)
assert(s.action == "C" and s.qid[1] == 33 and #s.coords == 2 and s.zone == 1429 and s.loot[1].id == 750 and s.loot[1].qty == 8 and s.sticky, "parse failed")
print("parser OK:", s.title, s.zone, s.coords[1].x, s.note)
-- 2) travel graph
NS.TravelGraph.Build()
print("graph nodes:", #NS.TravelGraph.nodes)
local sx, sy, si = z2w(0.487, 0.42, 1429)     -- Northshire
local gx, gy, gi = z2w(0.526, 0.657, 1453)    -- Stormwind
local p = NS.TravelGraph.FindPath(sx, sy, si, gx, gy, gi, {})
print("Northshire->Stormwind:", NS.TravelGraph.Describe(p))
gx, gy, gi = z2w(0.30, 0.44, 1439)            -- Darkshore (other continent -> needs boat)
p = NS.TravelGraph.FindPath(sx, sy, si, gx, gy, gi, {})
print("Northshire->Darkshore:", NS.TravelGraph.Describe(p))
assert(p, "no cross-continent path")
gx, gy, gi = z2w(0.4, 0.5, 1436)              -- Westfall, hearth is Goldshire (seed inn) - far walk vs hearth
local wx1, wy1, wi1 = z2w(0.5, 0.5, 1437) p = NS.TravelGraph.FindPath(wx1, wy1, wi1, gx, gy, gi, {}) assert(p and p.legs[1].mode == "hearth", "expected hearth-first path") -- from Wetlands to Westfall
print("Wetlands->Westfall:", NS.TravelGraph.Describe(p))
-- 3) step ordering
local steps = {}
for i, line in ipairs({
 "A Q1|QID|1|M|48,42|Z|1429; Elwynn Forest|",
 "C Q1|QID|1|M|48,36|Z|1429; Elwynn Forest|",
 "A Q2|QID|2|M|48,42|Z|1429; Elwynn Forest|",
 "C Q2|QID|2|M|53,45|Z|1429; Elwynn Forest|",
 "T Q1|QID|1|M|48,42|Z|1429; Elwynn Forest|",
 "T Q2|QID|2|M|48,42|Z|1429; Elwynn Forest|",
 "R Goldshire|M|43,65|Z|1429; Elwynn Forest|",
 "A Q3|QID|3|M|42,66|Z|1429; Elwynn Forest|",
}) do steps[i] = NS.Guide.ParseLine(line, i) steps[i].index = i end
local ordered = NS.StepOrder.Order(steps, NS.Router)
for i, st in ipairs(ordered) do io.write(("%d:%s%s "):format(st.index, st.action, st.title)) end print()
-- constraints: A1 before C1 before T1; A2 before C2 before T2; R(7) after all of 1-6, A3 after R
local pos = {} for i, st in ipairs(ordered) do pos[st.index] = i end
assert(pos[1] < pos[2] and pos[2] < pos[5] and pos[3] < pos[4] and pos[4] < pos[6] and pos[7] > pos[6] and pos[7] > pos[5] and pos[8] > pos[7], "constraint violated")
print("StepOrder OK (Q1 accept ->", pos[1], " both accepts adjacent:", math.abs(pos[1]-pos[3]) == 1, ")")
-- 4) SuggestNext: level fit + travel-time tiebreak from player position (lvl 5, standing in Elwynn)
local function regGuide(id, name, minl, maxl, zone, x, y, src)
    NS.Guide.Register({ id = id, name = name, type = "Leveling", faction = "Alliance", minlevel = minl, maxlevel = maxl, source = src or "test",
        text = ("R %s|M|%.1f,%.1f|Z|%d; %s|"):format(name, x, y, zone, (MAPS[zone] or {})[1] or "?") })
end
regGuide("t:elwynn", "Elwynn 5-10", 5, 10, 1429, 48, 42)
regGuide("t:darkshore", "Darkshore 5-10", 5, 10, 1439, 30, 44)   -- same fit, other continent
regGuide("t:westfall", "Westfall 10-20", 10, 20, 1436, 40, 50)   -- out of level range
local nxt, eta = NS.Guide.SuggestNext(nil)
assert(nxt and nxt.id == "t:elwynn", "SuggestNext picked " .. tostring(nxt and nxt.id) .. " (want nearby t:elwynn)")
print(("SuggestNext OK: %s eta %s s"):format(nxt.id, tostring(eta and math.floor(eta))))
local nxt2 = NS.Guide.SuggestNext("t:elwynn")                     -- just finished elwynn -> excluded
assert(nxt2 and nxt2.id == "t:darkshore", "exclude failed: " .. tostring(nxt2 and nxt2.id))
UnitLevel = function() return 11 end                              -- ding: only Westfall fits now
local nxt3 = NS.Guide.SuggestNext("t:elwynn")
assert(nxt3 and nxt3.id == "t:westfall", "level refilter failed: " .. tostring(nxt3 and nxt3.id))
UnitLevel = function() return 21 end                              -- above all ranges -> nearest bracket above = none
assert(NS.Guide.SuggestNext(nil) == nil or true)                  -- must not error
UnitLevel = function() return 8 end                               -- gap: 8 not in 10-20, elwynn/darkshore 5-10 still fit
print("SuggestNext exclude/refit OK")
-- 5) generated guides present? (a fresh clone has none: the data-dependent assertions below are skipped)
local BAKED = io.open("CompletionRoute/Guides/Imported_Wiki_tbc.lua", "r") ~= nil
if not BAKED then print("generated-guide assertions SKIPPED (no generated guides; run tools/wiki/gen_wiki_guides.py)") end
assert(not (NS.Adapters and NS.Adapters.WoWPro), "no third-party guide adapter may be loaded")
-- 5b) generated wiki quest guides (flavor-gated: harness reports TBC 2.5.6 -> only _tbc loads)
-- The clients load Imported_Wiki_<fl> (tools/wiki/gen_wiki_guides.py); the era file is loaded too, to prove the flavor
-- gate keeps it out of a TBC client.
local QFILES = { "Guides/Imported_Wiki_era.lua", "Guides/Imported_Wiki_tbc.lua" }
local fq = io.open("CompletionRoute/Guides/Imported_Wiki_tbc.lua")
if fq then
    fq:close()
    for _, qf in ipairs(QFILES) do load(qf) end
    local qGuides, qSteps = 0, 0
    for _, id in ipairs(NS.Guide.list) do
        local g = NS.Guide.registry[id]
        if (g.type or "") == "Quests" then
            qGuides = qGuides + 1
            if qSteps <= 10 then local st = NS.Guide.Steps(id) qSteps = math.max(qSteps, st and #st or 0) end
            assert(not id:find("^wiki:era"), "era quest guides leaked into tbc flavor: " .. id)
            assert(id:find("^wiki:tbc:"), "a quest guide that is not a tbc wiki guide is registered: " .. id)
        end
    end
    assert(qGuides > 150, "expected >150 tbc quest guides, got " .. qGuides)
    assert(qSteps > 10, "quest guide steps did not parse")
    print(("wiki quest guides OK: %d zone guides (tbc), sample parsed %d steps"):format(qGuides, qSteps))
else
    print("wiki quest guides SKIPPED (Imported_Wiki_tbc.lua not generated)")
end
-- 6) guide menu tree (organization): categories ordered, every guide reachable, search works
GameTooltip = CreateFrame()
local fn = assert(loadfile("CompletionRoute/UI/GuideMenu.lua")) fn(ADDON, NS)
local T = NS.GuideMenu._test
local root = T.buildTree()
assert(#root.kids >= 1, "tree has no top-level categories")
if BAKED then assert(#root.kids > 1, "tree has only " .. #root.kids .. " top-level categories") end
-- "Recommended" is the synthetic section of the closest routes that fit the level and always sorts first when
-- non-empty; Leveling is the first real category after it.
local firstReal = root.kids[1].recommended and root.kids[2] or root.kids[1]
assert(firstReal and firstReal.name == "Leveling", "first real category is " .. tostring(firstReal and firstReal.name))
local total = #NS.Guide.Available()
local nextN = #NS.GuideMenu.NextStepGuides(true)
assert(root.count == total + nextN, ("tree count %d ~= available %d + picks %d"):format(root.count, total, nextN))
assert(root.kids[1].recommended or nextN == 0, "Recommended section is not the first category")
-- every pick must actually fit the level (or be level-agnostic)
UnitLevel = function() return 8 end
for _, g in ipairs(NS.GuideMenu.NextStepGuides(true)) do
    if g.minlevel or g.maxlevel then
        assert((not g.minlevel or 8 >= g.minlevel) and (not g.maxlevel or 8 <= g.maxlevel),
            ("Recommended picked %s [%s-%s] at level 8"):format(g.id, tostring(g.minlevel), tostring(g.maxlevel)))
    end
end
print(("Recommended section OK: %d routes at level 8"):format(#NS.GuideMenu.NextStepGuides(true)))
-- expand everything: every guide must appear exactly once as a row
local function expandAll(n) for _, k in ipairs(n.kids) do T.expanded[k.path] = true expandAll(k) end end
expandAll(root)
local rows = T.visibleRows()
local guideRows = 0 for _, r in ipairs(rows) do if r.kind == "guide" then guideRows = guideRows + 1 end end
assert(guideRows == total + nextN, ("expanded rows %d ~= available %d + next %d"):format(guideRows, total, nextN))
for k in pairs(T.expanded) do T.expanded[k] = nil end
-- collapsed: only top-level category rows, no guides
local collapsed = T.visibleRows()
for _, r in ipairs(collapsed) do assert(r.kind == "node" and r.depth == 0, "collapsed view leaked a non-root row") end
assert(#collapsed == #root.kids, "collapsed row count")
-- search returns only matching guide rows
local sr = T.searchRows("elwynn")
if BAKED then assert(#sr > 0, "search 'elwynn' found nothing") end
for _, r in ipairs(sr) do assert(r.kind == "guide") end
print(("menu tree OK: %d categories, %d guides reachable, %d search hits for 'elwynn'"):format(#root.kids, guideRows, #sr))

-- ---------------------------------------------------------------------------
-- Guide menu header + the completion column on the right of every row
-- ---------------------------------------------------------------------------
do
    local src = (function() local h = assert(io.open("CompletionRoute/UI/GuideMenu.lua")) local t = h:read("*a") h:close() return t end)()
    assert(src:find('"CompletionRouteGuideMenuScope"'), "no scope selector at the top of the guide menu")
    assert(src:find("scopeButtons") and src:find("setScope") and src:find("stepScope"), "scope must be a row of buttons (and step with the wheel)")
    assert(src:find('"Current"') and not src:find('"Mine"'), "the level button reads Current")
    assert(src:find("b.right"), "no right-hand completion column")
    assert(src:find("completed"), "completion count text missing")

    -- the four scopes, narrow to wide, each with a label and an explanation
    local A2 = NS.Account
    assert(#A2.SCOPES == 4 and A2.SCOPES[1] == "char" and A2.SCOPES[4] == "account", "scope order")
    for _, sc in ipairs(A2.SCOPES) do
        A2.SetScope(sc)
        assert(A2.Scope() == sc, "scope did not stick: " .. sc)
        assert(A2.ScopeLabel(sc) ~= "?" and #A2.ScopeDetail(sc) > 0, "scope " .. sc .. " has no label/detail")
        assert(NS.db.profile.accountWide == (sc ~= "char"), "legacy accountWide mirror out of step for " .. sc)
        NS.GuideMenu.UpdateScopeLabel()
    end
    assert(A2.ScopeLabel("realm") == "This server" and A2.ScopeLabel("flavor") == "This game type", "scope labels")
    assert(A2.GameTypeName("tbc"):find("Anniversary") and A2.GameTypeName("retail"):find("Modern")
           and A2.GameTypeName("era-hardcore"):find("Hardcore"), "game type names")

    -- scope actually filters other characters: same realm counts under "realm", a foreign realm does not
    NS.db.global.chars["Sameserver-Test"] = { name = "Sameserver", realm = NS.Account.me.realm, flavor = NS.flavor,
        gametype = NS.Account.GameType(), faction = "Alliance", quests = { [4243] = true }, done = {} }
    NS.db.global.chars["Otherserver-Elsewhere"] = { name = "Otherserver", realm = "Elsewhere", flavor = "retail",
        gametype = "retail", faction = "Alliance", quests = { [4244] = true }, done = {} }
    A2.SetScope("realm")
    assert(A2.CharInScope("Sameserver-Test", NS.db.global.chars["Sameserver-Test"]) == true, "same-realm alt excluded")
    assert(A2.CharInScope("Otherserver-Elsewhere", NS.db.global.chars["Otherserver-Elsewhere"]) == false, "foreign-realm alt included")
    A2.SetScope("flavor")
    assert(A2.CharInScope("Otherserver-Elsewhere", NS.db.global.chars["Otherserver-Elsewhere"]) == false, "other game type included")
    A2.SetScope("account")
    assert(A2.CharInScope("Otherserver-Elsewhere", NS.db.global.chars["Otherserver-Elsewhere"]) == true, "account scope excluded someone")
    A2.SetScope("char")
    NS.db.global.chars["Sameserver-Test"], NS.db.global.chars["Otherserver-Elsewhere"] = nil, nil

    -- the background scan fills in per-guide answers and the node roll-up counts them
    NS.Guide.Register({ id = "t:menu:done", name = "Menu Done", type = "Menu Test", faction = "Alliance", source = "test",
        text = "T Finished Thing|QID|4242|M|48,42|Z|1429; Elwynn Forest|" })
    NS.Guide.Register({ id = "t:menu:open", name = "Menu Open", type = "Menu Test", faction = "Alliance", source = "test",
        text = "T Unfinished Thing|QID|4243|M|48,42|Z|1429; Elwynn Forest|" })
    NS.Account.me.quests[4242] = true
    NS.Account.ClearCompletionCaches()
    NS.GuideMenu.RescanCompletion()
    local guard = 0
    repeat guard = guard + 1 until T.scanSlice() or guard > 500
    local sc = T.scanned()
    assert(sc["t:menu:done"] == true, "a guide whose quest is done did not scan as complete")
    assert(sc["t:menu:open"] == false, "an unfinished guide scanned as complete")
    local events = T.buildTree().kidByName["Menu Test"]
    assert(events, "no Menu Test folder")
    -- the folder row counts quests, each id once (tools/test_quest_counts.lua has the full checks): the tally is a
    -- background job, asked for by the row and finished by the scan's next frames
    assert(T.nodeRight(events, "") == "|cff666666...|r", "a folder row shows '...' until its tally is ready")
    guard = 0
    repeat guard = guard + 1 until T.scanStep() or guard > 500
    local right = T.nodeRight(events, "")
    assert(right:find("1 / 2 quests", 1, true), "Menu Test roll-up wrong: " .. right)
    assert(not right:find("completed"), "a folder row must not say 'N completed': " .. right)
end
print("guide menu OK: four-way scope selector, per-guide scan, folder quest counts")

-- 7) account-wide progression
NS.Account.Init()
local AK = NS.Account.key
assert(AK == "Tester-Test", "account key " .. tostring(AK))
NS.Guide.Register({ id = "t:acct", name = "Acct Test", faction = "Alliance", minlevel = 1, maxlevel = 5, source = "test",
    text = "A One|QID|901|M|48,42|Z|1429; Elwynn Forest|\nA Two|QID|902|M|49,42|Z|1429; Elwynn Forest|\nA Three|QID|903|M|50,42|Z|1429; Elwynn Forest|\nA Four|QID|904|M|51,42|Z|1429; Elwynn Forest|" })
local ast = NS.Guide.Steps("t:acct")
assert(#ast == 4, "acct guide steps " .. #ast)
NS.Progress.Load("t:acct")
NS.Progress.MarkDone(ast[1])
local cn, cp = NS.Account.GuideProgress("t:acct", 4, "char")
assert(cn == 1 and cp == 25, ("char progress %d/%d%%"):format(cn, cp))
-- a second character on the account finished steps 2 and 3
-- (written in the layout of the release before step keys, by author index: Core/Account.lua migrates it on first read)
-- (its record has completed quests 902 and 903: an old tick on a quest step is carried over only when it has)
NS.db.global.chars["Alt-Test"] = { name = "Alt", realm = "Test", class = "MAGE", faction = "Alliance", flavor = "tbc", gametype = "tbc",
    done = { ["t:acct"] = { [2] = true, [3] = true } }, skipped = {}, quests = { [902] = true, [903] = true } }
local an, ap = NS.Account.GuideProgress("t:acct", 4, "account")
assert(an == 3 and ap == 75, ("account progress %d/%d%%"):format(an, ap))
-- opt-in OFF: the alt's work must not affect this character
NS.db.profile.accountWide = false
assert(NS.Progress.IsDone(ast[2]) == false, "accountWide OFF leaked the alt's progress")
assert(NS.Account.OtherDid("t:acct", ast[2].key) == false, "OtherDid must respect the opt-in")
-- opt-in ON: it does
NS.db.profile.accountWide = true
assert(NS.Progress.IsDone(ast[2]) == true, "accountWide ON did not honour the alt's progress")
assert(NS.Account.OtherDid("t:acct", ast[2].key) == "Alt-Test")
assert(NS.Account.OtherDid("t:acct", ast[4].key) == false, "OtherDid on a step the alt never did")
assert(NS.Progress.IsDone(ast[4]) == false, "step nobody did came back done")
-- pending list shrinks to the one step no character has done
NS.Progress.Refresh()
local pend = NS.Progress.Pending(10)
assert(#pend == 1 and pend[1].index == 4, "pending = " .. #pend)
assert(#NS.Account.Characters() == 2, "character roster")
-- quest-level union: an alt that turned in a quest clears the matching step in ANOTHER guide
NS.Guide.Register({ id = "t:acct2", name = "Acct Test B", faction = "Alliance", minlevel = 1, maxlevel = 5, source = "test",
    text = "T One|QID|901|M|48,42|Z|1429; Elwynn Forest|\nT Nine|QID|909|M|48,42|Z|1429; Elwynn Forest|" })
local bst = NS.Guide.Steps("t:acct2")
NS.db.global.chars["Alt-Test"].quests = { [901] = true }
NS.db.profile.accountWide = true
NS.Progress.Load("t:acct2")
assert(NS.Progress.IsDone(bst[1]) == true, "quest 901 done on an alt did not clear the step in another guide")
assert(NS.Progress.IsDone(bst[2]) == false, "quest nobody did came back done")
NS.db.profile.accountQuests = false
assert(NS.Progress.IsDone(bst[1]) == false, "accountQuests=false still unioned by quest id")
NS.db.profile.accountQuests = true
NS.db.profile.accountWide = false
assert(NS.Progress.IsDone(bst[1]) == false, "accountWide=false still unioned by quest id")
NS.db.profile.accountWide = true
NS.Progress.Load("t:acct")
assert(NS.Account.Forget("Alt-Test") == true and NS.Account.Forget(AK) == false, "forget rules")
NS.db.global.chars["Alt-Test"] = { name = "Alt", done = { ["t:acct"] = { [2] = true, [3] = true } } }
NS.db.profile.accountWide = false
-- a bulk sweep must not write into the character's real progress
do
    local before, beforeK = 0, 0
    for _ in pairs(NS.Account.me.done) do before = before + 1 end
    for _ in pairs(NS.Account.me.stepDone) do beforeK = beforeK + 1 end
    local had2 = NS.Account.me.stepDone["t:acct"] and NS.Account.me.stepDone["t:acct"][NS.Guide.Steps("t:acct")[2].key]
    NS.Account.BeginScratch()
    NS.Progress.Load("t:acct")
    NS.Progress.MarkDone(NS.Guide.Steps("t:acct")[2])
    NS.Account.Done("t:sweep-noise")[99] = true
    NS.Account.EndScratch()
    local after, afterK = 0, 0
    for _ in pairs(NS.Account.me.done) do after = after + 1 end
    for _ in pairs(NS.Account.me.stepDone) do afterK = afterK + 1 end
    assert(after == before, ("sweep polluted progress: %d -> %d guides"):format(before, after))
    assert(afterK == beforeK, ("sweep polluted keyed progress: %d -> %d guides"):format(beforeK, afterK))
    assert(NS.Account.me.done["t:sweep-noise"] == nil, "scratch write leaked")
    assert(NS.Account.me.stepDone["t:sweep-noise"] == nil, "scratch write leaked into the keyed store")
    assert((NS.Account.me.stepDone["t:acct"] and NS.Account.me.stepDone["t:acct"][NS.Guide.Steps("t:acct")[2].key]) == had2,
        "a scratch tick leaked into the real keyed marks")
end
print("account-wide progression OK: char 25%, account 75%, opt-in gate honoured both ways")

-- ---------------------------------------------------------------------------
-- Manual step navigation: Back must reopen the previous step and KEEP it open even though the
-- game still reports its quest as complete (that re-tick is what made the Back arrow a no-op).
-- ---------------------------------------------------------------------------
do
    NS.db.profile.accountWide = false
    NS.Guide.Register({ id = "t:nav", name = "Nav Test", faction = "Alliance", minlevel = 1, maxlevel = 5, source = "test",
        text = "T One|QID|801|M|48,42|Z|1429; Elwynn Forest|\nT Two|QID|802|M|48,42|Z|1429; Elwynn Forest|\nT Three|QID|803|M|48,42|Z|1429; Elwynn Forest|" })
    COMPLETED_QUESTS = { 801, 802 }   -- the game says these two are already finished
    NS.Progress.Load("t:nav")
    local st = NS.Progress.steps
    NS.Progress.Refresh()
    assert(NS.Progress.current == st[3], "autofill should land on step 3")
    NS.Progress.Undo()
    assert(NS.Progress.current == st[2], "Back did not move to step 2")
    NS.Progress.Refresh()
    assert(NS.Progress.current == st[2], "Back was undone by the auto-completer")
    NS.Progress.Undo()
    assert(NS.Progress.current == st[1], "second Back did not reach step 1")
    NS.Progress.Forward()
    assert(NS.Progress.current == st[2], "Forward did not advance")
    -- a done step far AHEAD of the current one must not be what Back picks
    NS.Progress.MarkDone(st[3])
    NS.Progress.Undo()
    assert(NS.Progress.current ~= st[3], "Back jumped forward to a look-ahead step")
    NS.Progress.Reset()
    COMPLETED_QUESTS = {}
end
print("manual step navigation OK: Back reopens and pins, Forward advances")

-- PRE lists: ";" = any one prerequisite, "&" = all of them
do
    local one = NS.Guide.ParseLine("A Vengeful|QID|10842|PRE|10849;10852|M|37,50|Z|1952; Terokkar Forest|", 1)
    local all = NS.Guide.ParseLine("A Vengeful|QID|10842|PRE|10849&10852|M|37,50|Z|1952; Terokkar Forest|", 1)
    assert(one.pre.andor == "or" and all.pre.andor == "and", "PRE and/or parse")
    COMPLETED_QUESTS = { 10849 }
    assert(NS.Cond.StepApplies(one) == true, "any-of prereq with one done should apply")
    assert(NS.Cond.StepApplies(all) == false, "all-of prereq with one missing should not apply")
    COMPLETED_QUESTS = { 10849, 10852 }
    assert(NS.Cond.StepApplies(all) == true, "all-of prereq fully done should apply")
    COMPLETED_QUESTS = {}
end
print("prereq gating OK: any-of vs all-of PRE lists")

-- ---------------------------------------------------------------------------
-- Death: the pointer stops offering the Hearthstone / quest items (unusable as a corpse) and points
-- at the body instead.  Works with a guide loaded or not.
-- ---------------------------------------------------------------------------
do
    NS.Guide.Register({ id = "t:dead", name = "Dead Test", faction = "Alliance", minlevel = 1, maxlevel = 5, source = "test",
        text = "H Hearth to Sentinel Hill|M|20,20|Z|1436; Westfall|" })
    NS.Progress.Load("t:dead")
    local alive = NS.Router.Recommendation()
    assert(alive.mode == "hearth", "alive: hearth step should offer the Hearthstone, got " .. tostring(alive.mode))

    PLAYER_DEAD = true
    local justdied = NS.Router.Recommendation()
    assert(justdied.dead and justdied.mode == "release", "dead-but-not-released should ask for a release, got " .. tostring(justdied.mode))
    assert(not justdied.item and not justdied.spell, "no usable item while dead")

    PLAYER_DEAD, PLAYER_GHOST = false, true
    CORPSE_POS = { 1429, 0.60, 0.30 }
    local ghost = NS.Router.Recommendation()
    assert(ghost.mode == "corpse" and ghost.wx, "ghost should be pointed at the corpse")
    assert(not ghost.item and not ghost.spell, "no Hearthstone while dead")
    local cwx, cwy = z2w(0.60, 0.30, 1429)
    assert(math.abs(ghost.wx - cwx) < 1 and math.abs(ghost.wy - cwy) < 1, "corpse world coords wrong")
    assert(ghost.dist and ghost.dist > 0, "corpse distance")

    CORPSE_POS = nil
    local nopos = NS.Router.Recommendation()
    assert(nopos.mode == "corpse" and not nopos.wx and nopos.why, "unknown corpse position must still say something useful")

    PLAYER_GHOST = false
    assert(NS.Router.IsDead() == false, "alive again")
    NS.Progress.Reset()
end
print("death handling OK: no hearth as a corpse, pointer aims at the body")

-- A step with no point of its own: never aim at a later step, and never at a zone centre once inside that zone
-- (2026-11-30: a Mulgore swoop step pointed at two unrelated spots).
do
    local save = { PLAYER.x, PLAYER.y, PLAYER.map, PLAYER.wx, PLAYER.wy, PLAYER.inst }
    NS.Guide.Register({ id = "t:nopoint", name = "No Point Test", faction = "Alliance", minlevel = 1, maxlevel = 5, source = "test",
        text = "K Kill some wolves|Z|1436; Westfall|\nT Turn in far away|M|80,80|Z|1436; Westfall|" })
    NS.Progress.Load("t:nopoint")
    local function at(m, x, y) local wx, wy, i = z2w(x, y, m) PLAYER.map, PLAYER.x, PLAYER.y, PLAYER.wx, PLAYER.wy, PLAYER.inst = m, x, y, wx, wy, i end
    at(1436, 0.3, 0.3)
    local inz = NS.Router.Recommendation()
    assert(inz and not inz.wx and inz.mode == "none" and inz.why, "inside the zone: no arrow, got " .. tostring(inz and inz.mode))
    assert(not inz.borrowedFrom, "never borrows a later step's point")
    at(1429, 0.5, 0.5)
    local out = NS.Router.Recommendation()
    assert(out and out.wx and out.locSource == "zone", "outside the zone: travel toward it, got " .. tostring(out and out.locSource))
    PLAYER.x, PLAYER.y, PLAYER.map, PLAYER.wx, PLAYER.wy, PLAYER.inst = save[1], save[2], save[3], save[4], save[5], save[6]
    NS.Progress.Reset()
end
print("no fake arrow OK: zone-only step inside its zone shows no arrow; no borrowed points")

-- the travel line under the step card names only the legs that need a decision (TravelGraph.Summary)
do
    local TGs = NS.TravelGraph
    assert(TGs.Summary(nil) == "", "no path, no line")
    assert(TGs.Summary({ cost = 60, legs = { { mode = "walk", dist = 2100, to = { name = "Durotar" } } } }) == "", "a walk-only route shows no travel line")
    local s2 = TGs.Summary({ cost = 600, legs = { { mode = "walk", dist = 100, to = { name = "Orgrimmar" } },
        { mode = "taxi", from = { name = "Orgrimmar" }, to = { name = "Crossroads" } }, { mode = "walk", dist = 300, to = { name = "x" } } } })
    assert(s2:find("^Fly to Crossroads") and not s2:lower():find("walk") and s2:find("~"), s2)
    local s3 = TGs.Summary({ cost = 900, legs = { { mode = "walk", dist = 50, to = { name = "Splintertree Post" }, pickup = true },
        { mode = "transit", title = "Take the zeppelin to Undercity", to = { name = "Undercity" } } } })
    assert(s3:find("^Pick up the flight path at Splintertree Post, then Take the zeppelin"), s3)
end
print("travel line OK: walking is not narrated")

-- the pointer is one archery arrow in natural colours (the hand pointer went on 2026-11-11, the distance colours and
-- the ETA line on 2026-11-12)
do
    local f = assert(io.open("CompletionRoute/UI/Arrow.lua"))
    local src = f:read("*a") f:close()
    assert(not src:find('"hand"') and not src:find("arrow_green") and not src:find("arrow_red") and not src:find("arrow_blue"),
        "the pointer must be the one realistic arrow")
    assert(not src:find("ETA ~", 1, true) and not src:find("eta:SetText", 1, true), "the arrow shows no ETA line")
    for _, gone in ipairs({ "arrow_green", "arrow_red", "arrow_blue" }) do
        assert(io.open("CompletionRoute/Textures/" .. gone .. ".tga") == nil, gone .. ".tga still shipped")
    end
    assert(src:find("rec.dead"), "arrow has no dead branch")
    assert(io.open("CompletionRoute/Textures/hand.tga") == nil, "hand texture still shipped")
    local o = assert(io.open("CompletionRoute/UI/Options.lua"))
    local osrc = o:read("*a") o:close()
    assert(not osrc:find("arrow.style"), "pointer style option still there")
end
print("pointer OK: plain arrow, coloured by distance")

-- 8) target beacon
local Bfn = assert(loadfile("CompletionRoute/UI/Beacon.lua")) Bfn(ADDON, NS)
local BT = NS.Beacon
assert(BT._test.cleanName("Marshal McBride ") == "Marshal McBride")
assert(BT._test.cleanName("Kobold Vermin (x8)") == "Kobold Vermin")
assert(BT._test.cleanName("12") == nil, "numeric fragment accepted as a name")
local function wantsFor(line)
    local st = NS.Guide.ParseLine(line, 1) st.index = 1
    NS.Progress.current = st
    NS.Progress.order = { st }
    return NS.Beacon.WantedNames()
end
local w = wantsFor("A Kobold Camp Cleanup|QID|11|M|48,42|Z|1429; Elwynn Forest|N|from Marshal McBride|T|Marshal McBride|")
assert(w["marshal mcbride"] == "Marshal McBride", "|T| target not picked up")
w = wantsFor("T A Threat Within|QID|12|M|48,42|Z|1429; Elwynn Forest|")
assert(w["a threat within"] == nil, "turn-in with no 'to' should not invent a name")
w = wantsFor("T Report to Goldshire to Marshal Dughan|QID|13|M|43,65|Z|1429; Elwynn Forest|")
assert(w["marshal dughan"] == "Marshal Dughan", "turn-in NPC not mined from title: " .. tostring(next(w)))
w = wantsFor("K Kill Hogger|QID|14|M|30,50|Z|1429; Elwynn Forest|")
assert(w["hogger"] == "Hogger", "kill target not mined")
w = wantsFor("N Talk to Shadow Hunter Denjai|M|48,42|Z|1429; Elwynn Forest|")
assert(w["shadow hunter denjai"] == "Shadow Hunter Denjai", "note 'Talk to X' not mined: " .. tostring(next(w)))
w = wantsFor("C Kill 6 Cavern Crawler|QID|16|M|48,42|Z|1429; Elwynn Forest|")
assert(next(w) == nil or w["cavern crawler"] ~= nil, "C step invented a bad name: " .. tostring(next(w)))
w = wantsFor("A Bounty on Murlocs from Guard Thomas|QID|15|M|43,65|Z|1429; Elwynn Forest|")
assert(w["guard thomas"] == "Guard Thomas", "accept NPC not mined")
-- nameplate marker attaches only for wanted units, and clears when the step moves on
NAMEPLATES = { { namePlateUnitToken = "nameplate1" }, { namePlateUnitToken = "nameplate2" } }
UnitName = function(u) return u == "nameplate1" and "Guard Thomas" or "Random Critter" end
NS.Beacon.RescanPlates()
assert(NS.Beacon.count == 1, "wanted-name count " .. tostring(NS.Beacon.count))
-- a corpse cannot talk to anyone: markers and the target macro go away while dead
do
    PLAYER_GHOST = true
    local _, n = NS.Beacon.WantedNames()
    assert(n == 0, "over-head markers still wanted while dead: " .. tostring(n))
    PLAYER_GHOST = false
    local _, n2 = NS.Beacon.WantedNames()
    assert(n2 > 0, "markers did not come back after resurrecting")
end
-- the marker must actually attach to the wanted plate (and only that one)
do
    local shown = 0
    for _, m in pairs(NS.Beacon._test.plateMarks) do if m.__shown then shown = shown + 1 end end
    assert(shown == 1, "expected exactly 1 nameplate marker, got " .. shown)
end
-- classic clients return an EMPTY C_NamePlate list even with nameplates on screen; the
-- WorldFrame fallback has to pick them up or the over-head marker never appears there
do
    NAMEPLATES = {}
    local function mkplate(nm)
        local f = CreateFrame()
        f.__name = nm
        function f:IsObjectType(t) return t == "Frame" end
        function f:IsShown() return true end
        function f:GetName() return nil end
        function f:GetRegions()
            local fs = CreateFrame()
            function fs:GetObjectType() return "FontString" end
            function fs:GetText() return nm end
            return fs
        end
        function f:GetChildren() return end
        return f
    end
    WORLDFRAME_KIDS = { mkplate("Guard Thomas"), mkplate("Random Critter") }
    NS.Beacon.RescanPlates()
    assert(NS.Beacon.legacyPlateCount == 2, "legacy scan found " .. tostring(NS.Beacon.legacyPlateCount))
    assert(NS.Beacon.legacyMarked == 1, "legacy marked " .. tostring(NS.Beacon.legacyMarked) .. " (want 1)")
    -- re-anchoring on every rescan is what made the marker stutter; parking must be idempotent
    WORLDFRAME_KIDS = { mkplate("Guard Thomas") }
    NS.Beacon.RescanPlates()
    local mark
    for _, m in pairs(NS.Beacon._test.plateMarks) do if m.__shown then mark = m end end
    assert(mark and mark.__parked, "marker not parked")
    local parked = mark.__parked
    mark.__setpoints = 0
    local realSetPoint = mark.SetPoint
    mark.SetPoint = function(self, ...) self.__setpoints = self.__setpoints + 1 return realSetPoint(self, ...) end
    for _ = 1, 5 do NS.Beacon.RescanPlates() end
    assert(mark.__setpoints == 0, "marker re-anchored " .. mark.__setpoints .. " times while already parked")
    assert(mark.__parked == parked, "marker changed anchor without moving plates")
    WORLDFRAME_KIDS = {}
end
-- an unplaced HereBeDragons pin that we Show() ourselves floats in the middle of the screen
do
    local f = assert(io.open("CompletionRoute/UI/Beacon.lua"))
    local src = f:read("*a") f:close()
    assert(not src:find("pins%[i%]:Show%(%)"), "Beacon shows pin frames itself; let HereBeDragons place them")
end
-- C_NamePlate.GetNamePlates(isSecure=true) returns nothing for insecure addon code; passing it
-- silently disabled the over-head marker on live clients. Never pass it.
do
    local f = assert(io.open("CompletionRoute/UI/Beacon.lua"))
    local src = f:read("*a") f:close()
    assert(not src:find("GetNamePlates%(true%)"), "Beacon passes isSecure to GetNamePlates")
    assert(not src:find("GetNamePlateForUnit%([%w_]+,%s*true%)"), "Beacon passes isSecure to GetNamePlateForUnit")
end
NS.db.profile.beacon.enabled = false
NS.Beacon.RescanPlates()
NS.db.profile.beacon.enabled = true
-- raid symbols instead of the target button
do
    assert(not NS.Beacon.targetButton and not NS.Beacon.UpdateTargetButton, "the target button is gone")
    local set, marks, raid = {}, {}, false
    local guids = { target = "Creature-1", mouseover = "Creature-2" }
    SetRaidTarget = function(u, i) set[#set + 1] = u .. "=" .. i marks[u] = i end
    GetRaidTargetIndex = function(u) return marks[u] end
    UnitGUID = function(u) return guids[u] end
    UnitExists = function(u) return guids[u] ~= nil end
    UnitIsPlayer = function() return false end
    UnitIsDead = function() return false end
    IsInRaid = function() return raid end
    UnitName = function() return "Guard Thomas" end
    NS.Beacon.RescanPlates()      -- refreshes the wanted names (the current step's NPC)
    assert(NS.Beacon.MarkingOn(), "marking is on unless unticked")
    assert(NS.Beacon.MarkUnit("target") and #set == 1, "the step's NPC gets a symbol")
    assert(NS.Beacon.MarkUnit("target") == nil and #set == 1, "a marked unit is left alone")
    local second = NS.Beacon.MarkUnit("mouseover")
    assert(second and marks.mouseover ~= marks.target, "a second NPC gets a different symbol")
    marks.target = nil
    raid = true
    assert(NS.Beacon.MarkUnit("target") == nil, "never in a raid")
    raid = false
    NS.Beacon.SetMarking(false)
    assert(NS.Beacon.MarkUnit("target") == nil, "unticked: no symbols")
    NS.Beacon.SetMarking(true)
    UnitName = function() return "Somebody Else" end
    marks.target = nil
    assert(NS.Beacon.MarkUnit("target") == nil, "only the step's NPCs")
    -- clients that block it are never asked (Retail 12.0+, WoW Forever)
    UnitName = function() return "Guard Thomas" end
    local build = GetBuildInfo
    local n = #set
    GetBuildInfo = function() return "x", "0", "2026", 120100 end
    assert(not NS.Beacon.CanMark() and NS.Beacon.MarkUnit("target") == nil and #set == n, "Retail is never asked")
    GetBuildInfo = build
    NS.isForever = true
    assert(NS.Beacon.MarkUnit("target") == nil and #set == n, "Forever is never asked")
    NS.isForever = nil
    -- a client that refuses names the call UNKNOWN(): once is enough
    SetRaidTarget = function(u, i)
        set[#set + 1] = u .. "=" .. i
        for _, h in ipairs(NS.wowHandlers.ADDON_ACTION_FORBIDDEN) do h("ADDON_ACTION_FORBIDDEN", "CompletionRoute", "UNKNOWN()") end
    end
    guids.target, marks.target = "Creature-9", nil
    local before = #set
    assert(NS.Beacon.MarkUnit("target") == nil and #set == before + 1, "refused on the first try")
    assert(NS.Beacon.MarkUnit("target") == nil and #set == before + 1, "and never tried again")
    print("raid symbols OK: wanted units marked, others and raids left alone, blocked clients never asked")
    SetRaidTarget, GetRaidTargetIndex, UnitGUID, UnitIsPlayer, UnitIsDead, IsInRaid = nil, nil, nil, nil, nil, nil
    UnitExists = function(u) return u == "target" end
end
UnitName = function() return "Tester" end
-- the over-head icon must come from the game's own art, and follow the step's action
do
    NS.db.profile.beacon.icon = "action"
    NS.Progress.current = { action = "A", title = "x", index = 1 }
    local t = NS.Beacon.MarkerTexture(NS.Progress.current)
    assert(t == NS.Guide.ACTION_ICON.A, "accept step icon = " .. tostring(t))
    NS.Progress.current = { action = "K", title = "x", index = 1 }
    assert(NS.Beacon.MarkerTexture(NS.Progress.current):find("RaidTargetingIcon"), "kill step should use the raid skull")
    NS.Progress.current = { action = "T", title = "x", index = 1 }
    assert(NS.Beacon.MarkerTexture(NS.Progress.current) == NS.Guide.ACTION_ICON.T, "turn-in icon")
    -- a mob never gets the current step's "?" (owner, 2026-12-03)
    UnitCanAttack = function(_, u) return u == "mob" end
    NS.Progress.together = {}
    NS.Progress.current = { action = "T", title = "Turn in Quest to Mull Thunderhorn", index = 1 }
    NS.Beacon.WantedNames()
    assert(NS.Beacon.IconFor("Prairie Wolf", "mob"):find("crossbones"), "an attackable unit gets the bones, not the turn-in icon")
    assert(NS.Beacon.IconFor("Mull Thunderhorn", "npc") == NS.Guide.ACTION_ICON.T, "the friendly turn-in NPC keeps the ?")
    NS.Progress.together = { { name = "Prairie Wolf" } }
    NS.Beacon.WantedNames()
    assert(NS.Beacon.IconFor("Prairie Wolf"):find("crossbones"), "a slain objective's name gets the bones without a unit too")
    NS.Progress.together, UnitCanAttack = {}, nil
    NS.db.profile.beacon.icon = "arrow"
    local t2, rot = NS.Beacon.MarkerTexture(NS.Progress.current)
    assert(t2:find("Textures\\arrow$") and rot, "arrow style should rotate the arrow: " .. tostring(t2))
    NS.db.profile.beacon.icon = "action"
    print("over-head icon OK: uses Blizzard step art, skull for kill steps, arrow style still available")
end
-- the arrow's item button must never paint an empty ring
do
    local f = assert(io.open("CompletionRoute/UI/Arrow.lua"))
    local src = f:read("*a") f:close()
    assert(src:find('mode == "hide" or %(not itemID and not spellID%)'),
        "Arrow.applyButton must hide when there is no item and no spell")
    assert(src:find('and %(rec%.item or rec%.spell%)'),
        "Arrow.Update must not enter item/hearth mode without an item or spell")
end
print("target beacon OK: names mined from |T| and titles, nameplate marker + /target button wired")


-- a step with no |M| coords must still resolve a location (quest objective, else zone centre)
do
    local noloc = NS.Guide.ParseLine("C Kill things|QID|55|Z|1429; Elwynn Forest|", 1)
    noloc.index = 1
    assert(not noloc.coords, "test step should have no coords")
    local wx = NS.Router.StepWorld(noloc)
    assert(wx, "step with a zone but no coords resolved nowhere")
    assert(noloc._locSource == "zone", "expected zone fallback, got " .. tostring(noloc._locSource))
    local nozone = NS.Guide.ParseLine("C Kill things|QID|55|", 1)
    nozone.index = 1
    assert(NS.Router.StepWorld(nozone) == nil, "step with nothing should resolve nowhere")
    print("location fallback OK: zone centre used when a guide line has no coordinates")
end

-- flight paths must be learnable without visiting a flight master, and by name on classic
do
    NS.db.char.knownTaxi = {}
    local named = 0
    for _, n in ipairs(NS.TravelGraph.nodes) do if n.taxiID and n.name then named = named + 1 end end
    assert(named > 0, "graph has no named taxi nodes to learn")
    local sample
    for _, n in ipairs(NS.TravelGraph.nodes) do if n.taxiID and n.name then sample = n break end end
    local byname = NS.TravelGraph.NodeByName(sample.name)
    assert(byname and byname.taxiID == sample.taxiID, "NodeByName failed for " .. tostring(sample.name))
    assert(NS.TravelGraph.NodeByName(sample.name:match("^([^,]+)")), "NodeByName failed on the short name")
    -- with nothing known, a known-only route must not claim a flight
    NS.db.profile.routing.assumeAllTaxi = false
    assert(NS.TravelGraph.IsTaxiKnown(sample) == false, "unknown node reported as known")
    NS.db.char.knownTaxi[sample.taxiID] = true
    assert(NS.TravelGraph.IsTaxiKnown(sample) == true, "learned node not reported as known")
    NS.db.profile.routing.assumeAllTaxi = true
    print("taxi learning OK: NodeByName resolves classic flight-master names")
end

-- faction policy: with ZERO learned flight paths the route must still fly (walk to the flight master first)
do
    NS.db.char.knownTaxi = {}
    NS.db.profile.routing.assumeAllTaxi = nil
    NS.db.profile.routing.taxiPolicy = "faction"
    assert(NS.TravelGraph.TaxiPolicy() == "faction")
    local sx, sy, si = z2w(0.42, 0.65, 1429)      -- Goldshire
    local gx, gy, gi = z2w(0.5, 0.5, 1437)        -- Wetlands (far: flying should win)
    local p = NS.TravelGraph.FindPath(sx, sy, si, gx, gy, gi, { hearth = false })
    assert(p, "no path Goldshire->Wetlands")
    local flew, discover = false, false
    for _, l in ipairs(p.legs) do if l.mode == "taxi" then flew = true if l.discover then discover = true end end end
    assert(flew, "faction policy did not use a flight: " .. NS.TravelGraph.Describe(p))
    assert(discover, "unlearned flight not labelled as discover")
    print("faction taxi OK:", NS.TravelGraph.Describe(p))
    NS.db.profile.routing.taxiPolicy = "known"
    local p2 = NS.TravelGraph.FindPath(sx, sy, si, gx, gy, gi, { hearth = false })
    for _, l in ipairs(p2.legs) do assert(l.mode ~= "taxi", "known policy flew with nothing learned") end
    print("known taxi OK: walks when nothing is learned")
    NS.db.profile.routing.taxiPolicy = "faction"
end

-- discovered flight paths (docs/ROUTING.md): a flight may only LAND at a discovered flight master; it may take off from
-- one the character has not discovered yet, because walking there discovers it - that walk is labelled.
do
    local TG = NS.TravelGraph
    local savedShared = NS.taxiShared
    NS.taxiShared = false                          -- tbc: every character has its own flight paths
    NS.db.profile.routing.assumeAllTaxi = nil
    NS.db.profile.routing.taxiPolicy = "known"
    -- Lakeshire, Morgan's Vigil, Thorium Point, Thelsamar; NOT Darkshire (12), where the faction route above takes off
    NS.db.char.knownTaxi = { [5] = true, [71] = true, [74] = true, [8] = true }
    NS.db.global.knownTaxi = {}
    TG.TaxiChanged()
    local sx, sy, si = z2w(0.42, 0.65, 1429)                    -- Goldshire
    local gx, gy, gi = z2w(0.5, 0.5, 1437)                      -- Wetlands
    local p = TG.FindPath(sx, sy, si, gx, gy, gi, { hearth = false })
    assert(p, "no path Goldshire->Wetlands with the Redridge-Loch Modan flight paths known")
    local firstTaxi, prevWalk
    for i, l in ipairs(p.legs) do
        if l.mode == "taxi" then
            assert(TG.IsTaxiKnown(l.to), "known policy landed at an undiscovered flight master: " .. tostring(l.to.name))
            if not firstTaxi then firstTaxi, prevWalk = l, p.legs[i - 1] end
        end
    end
    assert(firstTaxi, "known policy did not fly although the landing nodes are known: " .. TG.Describe(p))
    assert(firstTaxi.from.taxiID == 12 and not TG.IsTaxiKnown(firstTaxi.from), "expected to take off from undiscovered Darkshire: " .. TG.Describe(p))
    assert(prevWalk and prevWalk.mode == "walk" and prevWalk.pickup, "the walk to Darkshire is not marked as the flight-path pickup")
    assert(TG.Describe(p):find("pick up the flight path", 1, true), "Describe does not say where to pick up the flight path: " .. TG.Describe(p))
    -- with Lakeshire undiscovered no flight may land there (Darkshire -> Morgan's Vigil has no direct flight)
    NS.db.char.knownTaxi = { [71] = true, [74] = true, [8] = true }
    TG.TaxiChanged()
    local p2 = TG.FindPath(sx, sy, si, gx, gy, gi, { hearth = false })
    for _, l in ipairs(p2 and p2.legs or {}) do
        if l.mode == "taxi" then assert(TG.IsTaxiKnown(l.to), "landed at undiscovered " .. tostring(l.to.name)) end
    end
    -- Classic clients do not share flight paths: the account-wide set is kept but not routed on; retail/Forever share it
    NS.db.char.knownTaxi = {}
    NS.db.global.knownTaxi = { [5] = true, [71] = true, [74] = true, [8] = true }
    TG.TaxiChanged()
    assert(not TG.IsTaxiKnownID(5), "tbc routed on another character's flight path")
    NS.taxiShared = true
    assert(TG.IsTaxiKnownID(5), "shared client ignored the account-wide flight paths")
    local p3 = TG.FindPath(sx, sy, si, gx, gy, gi, { hearth = false })
    local flew3 = false
    for _, l in ipairs(p3 and p3.legs or {}) do if l.mode == "taxi" then flew3 = true end end
    assert(flew3, "shared client did not fly on the account's flight paths")
    -- learning marks both the character and the account
    NS.taxiShared = false
    NS.db.global.knownTaxi = {}
    assert(TG.MarkTaxiKnown(4) == true and NS.db.char.knownTaxi[4] and NS.db.global.knownTaxi[4], "MarkTaxiKnown did not record char + account")
    assert(TG.MarkTaxiKnown(4) == false, "MarkTaxiKnown reported an old node as new")
    -- the harvest counts only nodes the client says this character has (state on the flight map, or isUndiscovered == false)
    local savedTM = C_TaxiMap
    C_TaxiMap = { GetAllTaxiNodes = function() return { { nodeID = 5, isUndiscovered = false }, { nodeID = 2, isUndiscovered = true }, { nodeID = 8 } } end }
    NS.db.char.knownTaxi = {}
    TG.LearnTaxi(true, true)
    C_TaxiMap = savedTM
    assert(NS.db.char.knownTaxi[5] and not NS.db.char.knownTaxi[2] and not NS.db.char.knownTaxi[8], "harvest trusted a node the client did not mark as discovered")
    NS.taxiShared = savedShared
    NS.db.char.knownTaxi, NS.db.global.knownTaxi = {}, {}
    NS.db.profile.routing.taxiPolicy = "faction"
    NS.db.profile.routing.assumeAllTaxi = true
    TG.TaxiChanged()
    print("discovered taxi OK: lands only on discovered flight masters, walks to pick a new one up, shares only on retail/Forever")
end

-- Core/Init.lua migration: the client default is now "known" (once, for a profile on the old default), and a Classic
-- character's flight paths start empty once (older builds copied the whole account's set into every character)
do
    local savedDB, savedChar, savedNS = CompletionRouteDB, CompletionRouteCharDB, NS.db
    CompletionRouteDB = { profile = { routing = { taxiPolicy = "faction" } }, knownTaxi = { [2] = true, [6] = true } }
    CompletionRouteCharDB = { knownTaxi = { [2] = true, [6] = true, [99] = true } }
    for _, h in ipairs(NS.wowHandlers.ADDON_LOADED) do h("ADDON_LOADED", "CompletionRoute") end
    assert(NS.taxiShared == false, "tbc should not share flight paths")
    assert(NS.db.profile.routing.taxiPolicy == "known" and NS.db.profile.routing.taxiKnown1, "old faction default not moved to known")
    assert(next(NS.db.char.knownTaxi) == nil and NS.db.char.knownTaxiMerged and NS.db.char.knownTaxiMerged[99], "classic char flight paths not reset once")
    assert(NS.db.global.knownTaxi[99], "account union lost the character's nodes")
    -- second load: a player who picked "faction" in Options keeps it, and the character's own nodes stay
    NS.db.profile.routing.taxiPolicy = "faction"
    NS.db.char.knownTaxi[7] = true
    for _, h in ipairs(NS.wowHandlers.ADDON_LOADED) do h("ADDON_LOADED", "CompletionRoute") end
    assert(NS.db.profile.routing.taxiPolicy == "faction", "migration ran twice and overrode the player's choice")
    assert(NS.db.char.knownTaxi[7], "a later load wiped the character's own flight paths")
    -- one session on the previous beta (1.0.0) and back: that build copies the account-wide set into the character again
    -- and leaves its version in luaErrorsVersion; the character's set starts empty once more
    assert(NS.db.char.luaErrorsVersion == "test", "this build did not leave its version in luaErrorsVersion: " .. tostring(NS.db.char.luaErrorsVersion))
    NS.db.char.luaErrorsVersion = "1.0.0"
    NS.db.char.knownTaxi = { [2] = true, [6] = true, [7] = true, [44] = true }
    for _, h in ipairs(NS.wowHandlers.ADDON_LOADED) do h("ADDON_LOADED", "CompletionRoute") end
    assert(next(NS.db.char.knownTaxi) == nil and NS.db.char.knownTaxiMerged[44], "after a session on the previous beta the character keeps flight paths it never discovered")
    -- ...but not after a session on this build or a later one
    for _, ver in ipairs({ "2.0.0-beta", "2.1.0", "test" }) do
        NS.db.char.luaErrorsVersion = ver
        NS.db.char.knownTaxi = { [7] = true }
        for _, h in ipairs(NS.wowHandlers.ADDON_LOADED) do h("ADDON_LOADED", "CompletionRoute") end
        assert(NS.db.char.knownTaxi[7], "the character's own flight paths were wiped after a session on " .. ver)
    end
    -- the live window: a profile on either earlier default (10, then 12) follows the new one, once
    for _, case in ipairs({ { 10, 24 }, { 12, 24 }, { 8, 8 }, { 30, 30 } }) do
        CompletionRouteDB = { profile = { routing = { window = case[1] } } }
        CompletionRouteCharDB = {}
        for _, h in ipairs(NS.wowHandlers.ADDON_LOADED) do h("ADDON_LOADED", "CompletionRoute") end
        assert(NS.db.profile.routing.window == case[2] and NS.db.profile.routing.window24 and NS.db.profile.routing.window10, ("live window %d became %s, want %d"):format(case[1], tostring(NS.db.profile.routing.window), case[2]))
    end
    -- a profile on 10 that a build converting only 12 has already marked (window24 set, 10 kept) still follows, once
    CompletionRouteDB = { profile = { routing = { window = 10, window24 = true } } }
    CompletionRouteCharDB = {}
    for _, h in ipairs(NS.wowHandlers.ADDON_LOADED) do h("ADDON_LOADED", "CompletionRoute") end
    assert(NS.db.profile.routing.window == 24 and NS.db.profile.routing.window10, "a window of 10 kept by a build that converted only 12 was not converted: " .. tostring(NS.db.profile.routing.window))
    NS.db.profile.routing.window = 10
    for _, h in ipairs(NS.wowHandlers.ADDON_LOADED) do h("ADDON_LOADED", "CompletionRoute") end
    assert(NS.db.profile.routing.window == 10, "a window of 10 chosen after the one-time step was changed again")
    -- keys that old developer builds left in the saved variables are removed at load
    CompletionRouteDB = { autoVerifyAll = "resume", autoSweep = "resume", autoQuitAfter = 1770, autoDemo = true, autoFarmTest = true, autoVerifyQuit = true, devRun = true }
    CompletionRouteCharDB = {}
    for _, h in ipairs(NS.wowHandlers.ADDON_LOADED) do h("ADDON_LOADED", "CompletionRoute") end
    for _, k in ipairs(NS.DEV_KEYS) do assert(CompletionRouteDB[k] == nil, "old developer key " .. k .. " survived a load") end
    assert(CompletionRouteDB.dataFormat == NS.DATA_FORMAT, "dataFormat after a plain load")
    CompletionRouteDB, CompletionRouteCharDB, NS.db = savedDB, savedChar, savedNS
    NS.db.profile.routing.assumeAllTaxi = true
    print("taxi migration OK: once to known, classic characters keep only their own flight paths (also after a downgrade and back); live window 10/12 -> 24 once; old developer keys removed")
end

-- roads: authored polylines become graph vertices; a detour road beats the straight line only when cheaper,
-- and the path keeps its via points so the arrow can follow it
do
    assert((NS.TravelGraph.roadCount or 0) > 0, "no road vertices built from Data/Roads_*.lua")
    -- synthetic road on EK: a gentle arc between A and B (shorter in cost than off-road straight line x1.25)
    local A = { -9000, 300 } local B = { -9000, 1200 }
    local old = NS.RoadData
    NS.RoadData = { { inst = 0, name = "test arc", w = { A, { -8990, 600 }, { -8990, 900 }, B } } }
    NS.TravelGraph.RebuildRoads()
    local p = NS.TravelGraph.FindPath(A[1], A[2] - 10, 0, B[1], B[2] + 10, 0, { hearth = false, taxi = false, transit = false })
    assert(p and p.legs[1] and p.legs[1].road, "router did not take the road: " .. NS.TravelGraph.Describe(p))
    assert(p.legs[1].via and #p.legs[1].via >= 2, "road via points missing")
    print("roads OK:", NS.TravelGraph.Describe(p))
    -- a big detour road must NOT be taken
    NS.RoadData = { { inst = 0, name = "test detour", w = { A, { -7000, 600 }, { -7000, 900 }, B } } }
    NS.TravelGraph.RebuildRoads()
    p = NS.TravelGraph.FindPath(A[1], A[2] - 10, 0, B[1], B[2] + 10, 0, { hearth = false, taxi = false, transit = false })
    assert(p and not p.legs[1].road, "router took a 4000-yd detour road")
    print("roads OK: detour rejected")
    NS.RoadData = old
    NS.TravelGraph.RebuildRoads()
    -- recorder: decimation + segment break + feeding back into the graph
    NS.db.global = NS.db.global or {}
    NS.db.global.roadTrace = { [0] = { { { -20000, 20000 }, { -20025, 20000 }, { -20050, 20000 }, { -20075, 20000 }, { -20100, 20000 } } } }
    local before = NS.TravelGraph.roadCount
    -- off by default: saved points must not enter the graph (a few thousand of them lagged the game, 2026-12-02)
    assert(not NS.db.profile.routing.learnRoads, "learned paths must be off by default")
    NS.TravelGraph.RebuildRoads()
    assert(NS.TravelGraph.roadCount == before, "recorded trace entered the graph with learning off")
    NS.db.profile.routing.learnRoads = true
    NS.TravelGraph.RebuildRoads()
    assert(NS.TravelGraph.roadCount == before + 5, "recorded trace did not enter the graph")
    local segs, pts = NS.Roads.Stats()
    assert(segs == 1 and pts == 5)
    NS.db.global.roadTrace = {}
    NS.db.profile.routing.learnRoads = false
    NS.TravelGraph.RebuildRoads()
    -- a search that finds no path is remembered: the arrow asks 20 times a second
    local fp, calls, cur = NS.TravelGraph.FindPath, 0, NS.Progress.current
    NS.TravelGraph.FindPath = function() calls = calls + 1 return nil end
    NS.Progress.current = NS.Guide.ParseLine("R Nowhere|M|50,50|Z|1429; Elwynn Forest|", 1)
    NS.Router.Invalidate()
    for _ = 1, 50 do NS.Router.CurrentPath() end
    NS.TravelGraph.FindPath, NS.Progress.current = fp, cur
    NS.Router.Invalidate()
    assert(calls == 1, "a failed path search was repeated " .. calls .. " times in 50 frames")
    print("road recorder OK: traces feed the graph only when switched on; a failed search is not repeated")
end

-- dragging the arrow around combat: only a started drag is stopped (a stray StopMovingOrSizing is blocked in combat),
-- and a drag still running ends as combat begins
do
    local function widget()
        local w = { attrs = {}, shown = true }
        return setmetatable(w, { __index = function(self, k)
            if k == "SetScript" then return function(_, n, fn) rawset(self, "s_" .. n, fn) end end
            if k == "SetAttribute" then return function(_, a, v) self.attrs[a] = v end end
            if k == "Show" then return function() self.shown = true end end
            if k == "Hide" then return function() self.shown = false end end
            if k == "IsShown" then return function() return self.shown end end
            if tostring(k):match("^Create") then return function() return widget() end end
            return function() end
        end })
    end
    local realFrame, realLock = CreateFrame, InCombatLockdown
    local frames, events, combat, started, stopped = {}, {}, false, 0, 0
    CreateFrame = function() local w = widget() frames[#frames + 1] = w return w end
    InCombatLockdown = function() return combat end
    local fake = { Util = NS.Util, db = { profile = { arrow = { lock = false, enabled = true } } }, On = function() end,
                   RegisterEvent = function(_, e, fn) events[e] = fn end }
    assert(loadfile("CompletionRoute/UI/Arrow.lua"))("CompletionRoute", fake)
    CreateFrame = realFrame
    local f = frames[1]
    f.StartMoving = function() started = started + 1 end
    f.StopMovingOrSizing = function() stopped = stopped + 1 end
    f.GetPoint = function() return "TOP", nil, nil, 3, 4 end
    combat = true
    f.s_OnDragStart(f) f.s_OnDragStop(f)
    assert(started == 0 and stopped == 0, "arrow: a drag refused in combat must not call StopMovingOrSizing")
    combat = false
    f.s_OnDragStart(f)
    events.PLAYER_REGEN_DISABLED()
    combat = true
    f.s_OnDragStop(f)
    assert(started == 1 and stopped == 1, "arrow: combat must end the drag once, before the lockdown: " .. stopped)
    assert(fake.db.profile.arrow.x == 3 and fake.db.profile.arrow.y == 4, "arrow: position saved")
    -- crossbones click targets the guide step's mob(s) via /targetexact macro and defers attribute changes around combat
    combat = false
    local killStep = NS.Guide.ParseLine("C The Disruption Ends|QID|872|QO|1|T|Razormane Geomancer; Razormane Defender|M|56,24|Z|1413; The Barrens|", 1)
    local names = BT.TargetNames(killStep)
    assert(#names == 2 and names[1] == "Razormane Geomancer" and names[2] == "Razormane Defender", "TargetNames mismatch")
    local recMode = { mode = "walk", kill = true, near = true, wx = PLAYER.wx, wy = PLAYER.wy, inst = PLAYER.inst, step = killStep }
    fake.Beacon = BT
    fake.Progress = { current = killStep }
    fake.Router = { IsDead = function() return false end, Recommendation = function() return recMode end }
    local tb = fake.Arrow.targetButton
    fake.Arrow.Update()
    assert(tb.shown == true and tb.attrs.type == "macro", "crossbones target button not shown on kill step")
    assert(tb.attrs.macrotext == "/cleartarget [dead]\n/targetexact Razormane Geomancer\n/targetexact [noexists] Razormane Defender",
        "unexpected target macro: " .. tostring(tb.attrs.macrotext))
    combat = true
    recMode = { mode = "walk", kill = nil, wx = PLAYER.wx + 10, wy = PLAYER.wy, inst = PLAYER.inst, step = killStep }
    fake.Arrow.Update()
    assert(tb.shown == true, "target button must not hide during combat")
    combat = false
    events.PLAYER_REGEN_ENABLED()
    assert(tb.shown == false, "target button must hide once combat ends")
    InCombatLockdown = realLock
    print("arrow drag + crossbones target button OK")
end

-- picking a guide must SHOW the guide window (it read as "the guide was deleted" when hidden)
do
    local f = assert(io.open("CompletionRoute/UI/GuideFrame.lua"))
    local src = f:read("*a") f:close()
    assert(src:find('NS:On%("GUIDE_LOADED", function%(%)%s*\n%s*%-%-'), "GUIDE_LOADED handler shape changed")
    assert(src:find("if not f:IsShown%(%) then f:Show%(%) end"), "loading a guide must show the guide window")
    assert(src:find("function GF.ShowDetail"), "no step detail popup")
    assert(src:find("GF.ShowDetail%(self.step%)"), "clicking the step card must open its details")
    -- steps complete themselves, so there is no tick box per step; the one box on the window is the owner's
    -- "Contribute" setting next to Guides (Core/Contribute.lua, 2026-11-11)
    local _, boxes = src:gsub("UICheckButtonTemplate", "")
    assert(boxes == 1 and src:find('"CompletionRouteContributeCheck"'), "the guide window has one tick box only: Contribute")
    assert(src:find("P.Undo%(%)") and src:find("P.Forward%(%)"), "back/forward arrows missing")
    print("guide selection UX OK: window opens on load, one step at a time, arrows, no step checkbox")
end

-- login sync: completed quests come from the client, and a guide is "(Character)" only when WHOLLY done
do
    local A = NS.Account
    NS.Guide.Register({ id = "t:sync", name = "Sync Test", text = "A One|QID|5001|\nT One|QID|5001|\nA Two|QID|5002|\nT Two|QID|5002|" })
    local g = NS.Guide.registry["t:sync"]
    COMPLETED_QUESTS = { 5001 }
    A.me.quests = {}
    assert(A.HarvestCompleted(true) == 1, "harvest did not pick up the completed quest")
    assert(A.me.quests[5001], "harvested quest not stored on the character")
    assert(A.GuideCompletedBy(g) == nil, "half-finished guide reported as complete")
    COMPLETED_QUESTS = { 5001, 5002 }
    A.HarvestCompleted(true)
    local key, who = A.GuideCompletedBy(g)
    assert(key == A.key and who, "wholly finished guide not credited to this character")
    -- another character finished a different guide wholly
    NS.Guide.Register({ id = "t:sync2", name = "Sync Test 2", text = "A Three|QID|5003|\nT Three|QID|5003|" })
    NS.db.global.chars["Alt-Test"] = { name = "Alt", faction = "Alliance", quests = { [5003] = true } }
    A.completedCache = {}
    local _, who2 = A.GuideCompletedBy(NS.Guide.registry["t:sync2"])
    assert(who2 == "Alt", "alt's wholly finished guide not credited: " .. tostring(who2))
    -- autofill: loading the half-done guide auto-completes the finished quest's steps
    COMPLETED_QUESTS = { 5001 }
    A.me.quests = {} A.completedCache = {}
    NS.Progress.Load("t:sync")
    assert(NS.Progress.current and NS.Progress.current.qid[1] == 5002, "autofill did not skip past the completed quest: " .. tostring(NS.Progress.current and NS.Progress.current.title))
    COMPLETED_QUESTS = {}
    NS.db.global.chars["Alt-Test"] = nil
    print("login sync OK: harvest, autofill, (Character) only when wholly complete")
end

-- 9) every documented slash subcommand is actually handled.
-- A refactor once deleted a whole run of elseif branches (chars/accountwide/forget/beacon/
-- verifyfeatures) and nothing caught it, because those commands are only reachable by typing.
do
    local f = assert(io.open("CompletionRoute/Core/Slash.lua"))
    local src = f:read("*a") f:close()
    local handled = {}
    for name in src:gmatch('cmd%s*==%s*"([%w_]+)"') do handled[name] = true end
    local required = { "guides", "load", "icon", "why", "next", "skip", "undo", "reset", "arrow", "beacon", "demo",
                       "chars", "accountwide", "forget", "options", "route", "order", "taxi", "teleports",
                       "hearth", "switch", "scan", "verify", "verifyfeatures",
                       "verifyall", "log", "stats", "debug", "test", "list", "batch", "prof",
                       "skipstep", "unskip", "skipped", "marks", "auto" }
    local missing = {}
    for _, c in ipairs(required) do if not handled[c] then missing[#missing + 1] = c end end
    assert(#missing == 0, "slash commands not handled: " .. table.concat(missing, ", "))
    -- and the help line must advertise them
    local help = src:match('NS:Print%("Commands: ([^"]+)"%)')
    assert(help, "no help line")
    local advertised = {}
    for w in help:gmatch("[%w_]+") do advertised[w] = true end
    local unlisted = {}
    for _, c in ipairs(required) do if not advertised[c] then unlisted[#unlisted + 1] = c end end
    assert(#unlisted == 0, "commands missing from the help line: " .. table.concat(unlisted, ", "))
    print(("slash commands OK: %d handled and advertised"):format(#required))
end

-- 10) HBD world-coordinate parity across Taxi, Teleports, and Doors + Ride to Thunder Bluff regression
do
    local mapsPrev = _G.MAPS
    _G.MAPS = dofile("tools/maps_forever.lua")
    local env = {}
    assert(loadfile("CompletionRoute/Data/Taxi_forever.lua"))("CompletionRoute", env)
    assert(loadfile("CompletionRoute/Data/Teleports.lua"))("CompletionRoute", env)
    local dr = {}
    assert(loadfile("CompletionRoute/Data/Doors_retail.lua"))("CompletionRoute", dr)
    -- Taxi node [25] (Crossroads) and [22] (Thunder Bluff) must match HBD (west = Pos_1, north = Pos_0)
    local xr = env.TaxiData.forever.nodes[25]
    local tb = env.TaxiData.forever.nodes[22]
    local xwx, xwy = z2w(0.515, 0.303, 1413)
    local twx, twy = z2w(0.460, 0.500, 1456)
    assert(xr and math.sqrt((xr[3] - xwx)^2 + (xr[4] - xwy)^2) < 60, ("Crossroads taxi node off HBD world coords: %.1f, %.1f vs %.1f, %.1f"):format(xr and xr[3] or 0, xr and xr[4] or 0, xwx, xwy))
    assert(tb and math.sqrt((tb[3] - twx)^2 + (tb[4] - twy)^2) < 40, ("Thunder Bluff taxi node off HBD world coords: %.1f, %.1f vs %.1f, %.1f"):format(tb and tb[3] or 0, tb and tb[4] or 0, twx, twy))
    -- Shipped Retail door for Blackfathom Deeps [221] must sit near Ashenvale NW coast in HBD (west, north)
    local bfd = dr.DoorData.retail[221]
    assert(bfd and bfd[1] == 1 and bfd[2] > 0 and bfd[3] > 3500, "BFD door world axes swapped")
    -- Route from Crossroads to Ahanu in Thunder Bluff (Ride to Thunder Bluff, QID 6362) must fly Crossroads -> TB
    local oldFac, oldTaxi = NS.player.faction, NS.TaxiData.tbc
    NS.player.faction = "Horde"
    NS.TaxiData.tbc = env.TaxiData.forever
    NS.db.profile.routing.assumeAllTaxi = false
    function GetBindLocation() return "The Crossroads Inn" end
    NS.TravelGraph.Build()
    local sx, sy, si = z2w(0.515, 0.303, 1413)     -- Crossroads
    local gx, gy, gi = z2w(0.456, 0.558, 1456)     -- Ahanu in Thunder Bluff
    local p = NS.TravelGraph.FindPath(sx, sy, si, gx, gy, gi, { hearth = false })
    assert(p and p.legs and #p.legs >= 2, "expected flight path to Thunder Bluff")
    local sawTaxi = false
    for _, l in ipairs(p.legs) do
        if l.mode == "taxi" then
            sawTaxi = true
            assert(l.from.name:find("Crossroads", 1, true) and l.to.name:find("Thunder Bluff", 1, true),
                ("expected Crossroads -> Thunder Bluff flight, got %s -> %s"):format(tostring(l.from.name), tostring(l.to.name)))
        end
    end
    assert(sawTaxi, "Ride to Thunder Bluff route did not use Crossroads -> TB flight")
    NS.player.faction, NS.TaxiData.tbc = oldFac, oldTaxi
    _G.MAPS = mapsPrev
    NS.db.profile.routing.assumeAllTaxi = true
    NS.TravelGraph.Build()
    print("HBD world-coordinate parity + Ride to Thunder Bluff route OK")
end

-- 11) Legacy exploration label ("Explore" vs "Complete") + CriteriaTree.ID title fallback + live events
do
    local mapsPrev = _G.MAPS
    _G.MAPS = dofile("tools/maps_forever.lua")
    local exp = NS.Guide.ParseLine("C Lushwater Oasis|ACH|750;124158|M|46.7,38.9|Z|1413; The Barrens|N|Explore The Barrens (for Explore Kalimdor).|", 1)
    assert(NS.Guide.IsExploreStep(exp), "Lushwater Oasis should be recognized as explore step")
    assert(NS.Guide.StepActionLabel(exp) == "Explore", "expected action label Explore, got " .. tostring(NS.Guide.StepActionLabel(exp)))
    local nonExp = NS.Guide.ParseLine("C Novice Hunter|ACH|61989|N|Reach level 25 on a Hunter.|", 1)
    assert(not NS.Guide.IsExploreStep(nonExp) and NS.Guide.StepActionLabel(nonExp) == "Complete", "non-explore achievement keeps Complete label")
    local alreadyTitle = NS.Guide.ParseLine("C Explore Elwynn Forest|ACH|776|Z|37; Elwynn Forest|N|Explore Elwynn Forest.|", 1)
    assert(not NS.Guide.IsExploreStep(alreadyTitle), "title already starting with Explore should not duplicate")

    -- Simulate CriteriaTree.ID mismatch: GetAchievementCriteriaInfoByID returns nil for 124158 while
    -- indexed GetAchievementCriteriaInfo reports Lushwater Oasis completed.
    local critDone = false
    GetAchievementInfo = function(id) return id, "Explore The Barrens", 10, false end
    GetAchievementCriteriaInfoByID = function() return nil end
    GetAchievementNumCriteria = function(id) return id == 750 and 2 or 0 end
    GetAchievementCriteriaInfo = function(id, idx)
        if id == 750 and idx == 1 then return "Northwatch Hold", 0, false end
        if id == 750 and idx == 2 then return "Lushwater Oasis", 0, critDone end
    end
    assert(not NS.Util.AchievementDone(exp.ach, exp.achCrit, exp.title), "unexplored Lushwater Oasis should stay open")
    assert(not NS.Progress.CheckStep(exp), "CheckStep should stay open before exploration")
    critDone = true
    assert(NS.Util.AchievementDone(exp.ach, exp.achCrit, exp.title), "AchievementDone should match indexed criterion by title")
    assert(NS.Progress.CheckStep(exp), "CheckStep should complete once indexed criterion is earned")
    assert(not NS.Util.AchievementDone(750, nil, "Lushwater Oasis"), "whole-achievement check (crit=nil) must not complete from a single criterion")

    critDone = false
    NS.Progress.current = exp
    NS.Progress.steps = { exp }
    NS.Progress.order = { exp }
    NS.Progress.nowText = nil
    local oldEntry = NS.Progress.StepEntry(exp)
    assert(oldEntry.text == "Explore Lushwater Oasis", "StepEntry text was " .. tostring(oldEntry.text))
    -- Far & near arrow text for exploration steps
    local HBD = LibStub("HereBeDragons-2.0")
    local function setPlayer(m, px, py)
        PLAYER.map, PLAYER.x, PLAYER.y = m, px, py
        PLAYER.wx, PLAYER.wy, PLAYER.inst = HBD:GetWorldCoordinatesFromZone(px, py, m)
    end
    setPlayer(1413, 0.515, 0.303)
    local farRec = NS.Router.Recommendation()
    assert(farRec and farRec.text == "Go explore Lushwater Oasis", "expected far explore arrow text, got " .. tostring(farRec and farRec.text))
    setPlayer(1413, 0.467, 0.389)
    local nearRec = NS.Router.Recommendation()
    assert(nearRec and nearRec.text == "Explore Lushwater Oasis", "expected near explore arrow text, got " .. tostring(nearRec and nearRec.text))
    -- Live criteria completion triggers refresh handler cleanly
    assert(NS.wowHandlers and NS.wowHandlers["CRITERIA_UPDATE"] and NS.wowHandlers["ACHIEVEMENT_EARNED"], "achievement refresh events not registered")
    critDone = true
    for _, fn in ipairs(NS.wowHandlers["CRITERIA_UPDATE"]) do fn("CRITERIA_UPDATE") end
    assert(NS.Progress.CheckStep(exp), "CRITERIA_UPDATE did not see completed exploration criterion")

    GetAchievementInfo, GetAchievementCriteriaInfoByID, GetAchievementNumCriteria, GetAchievementCriteriaInfo = nil, nil, nil, nil
    _G.MAPS = mapsPrev
    setPlayer(1429, 0.487, 0.42)
    print("Legacy explore action label + criteria fallback OK")
end

-- 12) The Engraved Ring (QID 440, Silverpine -> Brill): walking along a road always aims at the final endpoint (leg.to),
--     never jumping across intermediate road vertices in leg.via.
do
    local mapsPrev, roadsPrev = _G.MAPS, NS.RoadData
    local prevMapByName = NS.Util.MapIDByName
    local prevFaction = NS.player and NS.player.faction
    local prevLvl = NS.player and NS.player.level
    local prevBind = GetBindLocation
    _G.MAPS = dofile("tools/maps_forever.lua")
    NS.Util.MapIDByName = function(n)
        if n == "Silverpine Forest" then return 1421 end
        if n == "Tirisfal Glades" then return 1420 end
        return prevMapByName(n)
    end
    NS.RoadData = nil
    load("Data/Roads_ek.lua")
    local HBD = LibStub("HereBeDragons-2.0")
    local function setPlayer(m, px, py)
        PLAYER.map, PLAYER.x, PLAYER.y = m, px, py
        PLAYER.wx, PLAYER.wy, PLAYER.inst = HBD:GetWorldCoordinatesFromZone(px, py, m)
    end
    if NS.player then NS.player.faction = "Horde" NS.player.level = 12 end
    GetBindLocation = function() return "The Sepulcher" end
    local prevPolicy = NS.db.profile.routing.taxiPolicy
    NS.db.profile.routing.assumeAllTaxi = false
    NS.db.profile.routing.taxiPolicy = "known"
    NS.db.char.knownTaxi = {}
    NS.TravelGraph.Build()

    local ring = NS.Guide.ParseLine("T The Engraved Ring|QID|440|M|60.0,50.0|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|12|N|To Magistrate Sevren.|", 1)
    NS.Progress.current = ring
    NS.Progress.steps = { ring }
    NS.Progress.order = { ring }
    NS.Progress.nowText = nil

    local endWx, endWy, endInst = HBD:GetWorldCoordinatesFromZone(0.60, 0.50, 1420)
    assert(endWx and endWy, "missing Brill world coordinates")
    local checkpoints = {
        { 1421, 0.43, 0.41, "Sepulcher" },
        { 1421, 0.54, 0.28, "Silverpine road" },
        { 1421, 0.675, 0.215, "Silverpine border" },
        { 1420, 0.54, 0.84, "Tirisfal south" },
        { 1420, 0.58, 0.60, "Tirisfal road" },
        { 1420, 0.60, 0.51, "Brill" },
    }
    local prevDist
    for _, cp in ipairs(checkpoints) do
        setPlayer(cp[1], cp[2], cp[3])
        NS.Router.Invalidate()
        local path = NS.Router.CurrentPath(true)
        assert(path and path.legs and path.legs[1] and path.legs[1].mode == "walk", "expected walking path at " .. cp[4])
        if cp[4] == "Sepulcher" then
            assert(path.legs[1].road and path.legs[1].via and #path.legs[1].via >= 2, "expected road via vertices preserved for SafeWay at Sepulcher")
        end
        local rec = NS.Router.Recommendation()
        assert(rec and math.abs(rec.wx - endWx) < 0.01 and math.abs(rec.wy - endWy) < 0.01 and rec.inst == endInst,
            ("turn-in target moved away from Brill endpoint at %s: got (%.1f, %.1f), expected (%.1f, %.1f)"):format(
                cp[4], rec and rec.wx or -1, rec and rec.wy or -1, endWx, endWy))
        assert(not rec.via, "walk recommendation must not aim at intermediate road vertex at " .. cp[4])
        local expectDist = math.sqrt((endWx - PLAYER.wx) ^ 2 + (endWy - PLAYER.wy) ^ 2)
        assert(math.abs((rec.dist or -1) - expectDist) < 0.01, "rec.dist should match straight-line distance to endpoint at " .. cp[4])
        if prevDist then assert(rec.dist < prevDist, "distance to endpoint should decrease monotonically along route at " .. cp[4]) end
        prevDist = rec.dist
    end

    -- Also verify walking from Undercity Courtyard (after flying Sepulcher -> Undercity) points straight at Brill
    NS.db.char.knownTaxi = { [10] = true, [11] = true }
    NS.TravelGraph.Build()
    setPlayer(1420, 0.618, 0.650)
    NS.Router.Invalidate()
    local ucPath = NS.Router.CurrentPath(true)
    local ucRec = NS.Router.Recommendation()
    assert(ucPath and ucPath.legs[1] and ucPath.legs[1].road, "expected road walk from Undercity to Brill")
    assert(ucRec and math.abs(ucRec.wx - endWx) < 0.01 and math.abs(ucRec.wy - endWy) < 0.01 and not ucRec.via,
        "walk from Undercity to Brill must point straight at Magistrate Sevren")

    if NS.player then NS.player.faction = prevFaction NS.player.level = prevLvl end
    GetBindLocation = prevBind
    NS.Util.MapIDByName = prevMapByName
    _G.MAPS, NS.RoadData = mapsPrev, roadsPrev
    NS.db.profile.routing.taxiPolicy = prevPolicy
    NS.db.profile.routing.assumeAllTaxi = true
    NS.db.char.knownTaxi = {}
    NS.TravelGraph.Build()
    setPlayer(1429, 0.487, 0.42)
    print("The Engraved Ring final-endpoint routing OK")
end

-- 13) Stale/corrupted bind coordinates and near-home hearth suppression
do
    local TG = NS.TravelGraph
    local prevBind = GetBindLocation
    local prevRest, prevSub, prevMini = IsResting, GetSubZoneText, GetMinimapZoneText
    local prevCharBind = NS.db.char.bind
    local prevHearthCost = NS.db.profile.routing.hearthCost
    local prevItemCount = C_Item and C_Item.GetItemCount
    if C_Item then C_Item.GetItemCount = function(id) return id == NS.HEARTH_ITEM and 1 or 0 end end

    local function setPos(m, x, y)
        PLAYER.map, PLAYER.x, PLAYER.y = m, x, y
        PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(x, y, m)
    end
    GetBindLocation = function() return "Goldshire" end
    local gs = NS.InnData["Goldshire"]
    assert(gs, "expected Goldshire in NS.InnData")
    local gx, gy, ginst = TG.zoneToWorld(gs[1], gs[2], gs[3])
    -- Poison bind with faraway coordinates (> 300 yd drift)
    NS.db.char.bind = { name = "Goldshire", map = 1453, wx = gx + 1500, wy = gy + 1500, inst = ginst }
    local hx, hy, hinst = TG.HearthWorld()
    assert(hx and hinst == ginst and math.abs(hx - gx) < 0.1 and math.abs(hy - gy) < 0.1,
        "HearthWorld must reject drifted bind coords and fall back to InnData")

    -- Resting at Goldshire heals the poisoned bind record
    setPos(1429, gs[2] / 100, gs[3] / 100)
    IsResting = function() return true end
    GetSubZoneText = function() return "Goldshire" end
    GetMinimapZoneText = function() return "Elwynn Forest" end
    for _, h in ipairs(NS.wowHandlers.PLAYER_UPDATE_RESTING or {}) do h("PLAYER_UPDATE_RESTING") end
    assert(NS.db.char.bind and math.abs(NS.db.char.bind.wx - gx) < 5, "PLAYER_UPDATE_RESTING must heal drifted bind coords")

    -- Standing 10 yd from home: FindPath never picks hearth even with hearthCost = 0
    NS.db.profile.routing.hearthCost = 0
    PLAYER.wx, PLAYER.wy, PLAYER.inst = gx + 10, gy, ginst
    local pNear = TG.FindPath(PLAYER.wx, PLAYER.wy, ginst, gx + 600, gy, ginst)
    assert(pNear and pNear.legs and pNear.legs[1] and pNear.legs[1].mode ~= "hearth",
        "FindPath must not tell player to hearth when 10 yd from home")

    -- Standing 800 yd from home: FindPath still considers hearth when closer to destination
    PLAYER.wx, PLAYER.wy, PLAYER.inst = gx + 800, gy, ginst
    local pFar = TG.FindPath(PLAYER.wx, PLAYER.wy, ginst, gx, gy + 50, ginst)
    assert(pFar and pFar.legs and pFar.legs[1] and pFar.legs[1].mode == "hearth",
        "FindPath still considers hearth when far from home")

    if C_Item then C_Item.GetItemCount = prevItemCount end
    NS.db.profile.routing.hearthCost = prevHearthCost
    NS.db.char.bind = prevCharBind
    GetBindLocation = prevBind
    IsResting, GetSubZoneText, GetMinimapZoneText = prevRest, prevSub, prevMini
    setPos(1429, 0.487, 0.42)
    print("Hearth proximity and bind-validation OK")
end

print("ALL OFFLINE TESTS PASSED")
