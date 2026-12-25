-- CompletionRoute :: tools/test_events.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Events (Core/Events.lua, Data/Events_forever.lua): the holiday running now, from the game calendar when it is loaded
-- and from the client's holiday windows otherwise; the Events category routes that event's quests or items.  The game
-- calendar is stubbed.  Run from the repo root:  luajit tools/test_events.lua
arg = { [0] = "driver", "--no-route", "--level", "20", "--race", "Orc", "--class", "HUNTER", "--faction", "Horde", "--at", "1438,50,50" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
local A, G, EV = NS.Auto, NS.Guide, NS.Events
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end

-- the clock: time() is the test's clock
local NOW
local realTime = os.time
time = function(t) if t then return realTime(t) end return NOW or realTime() end
local function at(y, m, d, h) return realTime({ year = y, month = m, day = d, hour = h or 12 }) end
local function has(list, key) for _, k in ipairs(list) do if k == key then return true end end return false end

-- the data
check(NS.EventCalendar and NS.EventCalendar["hallows-end"] and NS.EventCalendar["hallows-end"].name == "Hallow's End", "the calendar names Hallow's End")
check(#NS.EventOrder == 7, "seven events in the calendar")
local hw = NS.EventCalendar["hallows-end"].windows[1]
check(hw[1] == 10 and hw[2] == 17 and hw[3] == nil and hw[4] == 360, "Hallow's End: October 17, every year, 360 hours")

-- the client's windows, with no game calendar
EV.calendarLoaded = false
C_Calendar = nil
check(has(EV.Active(at(2026, 10, 20)), "hallows-end"), "Hallow's End is running on October 20 (client window)")
check(not has(EV.Active(at(2026, 10, 5)), "hallows-end"), "Hallow's End is not running on October 5")
check(has(EV.Active(at(2026, 12, 31)), "feast-of-winter-veil"), "Winter Veil runs across the year end (December 31)")
check(not has(EV.Active(at(2027, 1, 2)), "feast-of-winter-veil"), "Winter Veil is over by January 2")
check(has(EV.Active(at(2026, 2, 12)), "love-is-in-the-air"), "Love is in the Air runs February 10 to 15")
check(#EV.Active(at(2026, 6, 1)) == 0, "no event on June 1 (no client window covers it)")

-- the game calendar decides once it is loaded: it knows the holiday on the day, and the client's window does not override it
local shown = { year = 2026, month = 10 }
C_Calendar = {
    OpenCalendar = function() end,
    GetMonthInfo = function(off) return { month = shown.month, year = shown.year } end,
    GetNumDayEvents = function(off, day) return (off == 0 and day == 20) and 1 or 0 end,
    GetDayEvent = function(off, day, i) return { title = "Hallow's End" } end,
}
EV.calendarLoaded = true
local on = EV.Active(at(2026, 10, 20))
check(#on == 1 and on[1] == "hallows-end", "the game calendar's holiday on October 20 is Hallow's End")
check(has(EV.Active(at(2026, 10, 21)), "hallows-end"), "a calendar that lists no holiday does not hide the client window's")
C_Calendar.GetDayEvent = function() return { title = "Some other event" } end
check(#EV.Active(at(2026, 6, 1)) == 0, "a calendar event with no route is not an event here")
C_Calendar.GetDayEvent = function() return { title = "Hallow's End" } end

-- with no game calendar loaded, the client's windows again
EV.calendarLoaded = false
check(has(EV.Active(at(2026, 10, 21)), "hallows-end"), "not loaded: the client window decides again")
C_Calendar = nil
EV.calendarLoaded = true
check(has(EV.Active(at(2026, 10, 21)), "hallows-end"), "no calendar API: the client window decides")

-- the guides
EV.calendarLoaded = false
local qg = G.registry["event:forever:hallows-end:quests"]
local ig = G.registry["event:forever:hallows-end:items"]
check(qg and qg.type == "Events" and qg.eventKind == "quest" and qg.eventKey == "hallows-end", "the Hallow's End quest guide is an Events guide of kind quest")
check(ig and ig.eventKind == "item", "the Hallow's End item guide is an Events guide of kind item")
check(G.IsSideGuide(qg), "event guides are side guides: never the next guide in a leveling chain")
local lines = 0
local badStart = 0
for line in (qg.text .. "\n"):gmatch("(.-)\n") do
    if line ~= "" then
        lines = lines + 1
        if not line:match("^[ATN] ") then badStart = badStart + 1 end
    end
end
check(lines == 20 and badStart == 0, "the Hallow's End quest guide is ten quests, each an accept and a turn-in line (" .. lines .. ")")
check(qg.text:find("QID|8311|", 1, true) ~= nil, "the guide names the quest ids in QID tags")
check(not qg.text:find("|;", 1, true), "no step is cut by a stray separator")

-- the Events category: two automatic routes
check(A.HasType("Events"), "the Events category is offered")
local kinds = A.KindsOf("Events")
check(#kinds == 2 and kinds[1].id == "quest" and kinds[2].id == "item", "two routes: quest and item")
check(kinds[1] and kinds[1].name == "Quest auto" and kinds[2] and kinds[2].name == "Item auto", "the routes are named Quest auto and Item auto")

NOW = at(2026, 10, 20)
check(A.Start("Events") == false, "a start with no route is refused")
check(A.Start("Events", "quest") ~= false and A.KindOf("Events") == "quest", "the quest route starts while Hallow's End runs")
A.Advance()
local g = A.current and A.current.guide
check(g and g.eventKey == "hallows-end" and g.eventKind == "quest", "the quest route picks Hallow's End's quests")
check(A.Describe("Events"):find("Hallow's End is running", 1, true) ~= nil, "the category says which event is running")
check(A.Start("Events", "item") ~= false and A.KindOf("Events") == "item", "the item route starts")
A.Advance()
g = A.current and A.current.guide
check(g and g.eventKey == "hallows-end" and g.eventKind == "item", "the item route picks Hallow's End's items")

NOW = at(2026, 6, 1)
A.Start("Events", "quest")
A.Advance()
g = A.current and A.current.guide
check(not (g and g.eventKey), "with no event running, the quest route offers no event guide")
check(A.Describe("Events"):find("no event is running", 1, true) ~= nil, "the category says no event is running")

-- repeatable quests: the event's quest guide lists only the non-repeatable ones; the running event's route adds the one
-- worth the most on the latest scan
local dark = NS.EventRepeatable["darkmoon-faire"] or {}
check(#dark > 0, "the Darkmoon Faire repeatable quests are listed (" .. #dark .. ")")
local repIds = {}
for _, c in ipairs(dark) do repIds[c.qid] = true end
local dg = G.registry["event:forever:darkmoon-faire:quests"]
local repListed = false
for qid in dg.text:gmatch("QID|(%d+)|") do if repIds[tonumber(qid)] then repListed = true end end
check(not repListed, "the Darkmoon quest guide lists no repeatable quest")

C_Calendar = {
    OpenCalendar = function() end,
    GetMonthInfo = function() return { month = 12, year = 2026 } end,
    GetNumDayEvents = function(off, day) return (off == 0 and day == 6) and 1 or 0 end,
    GetDayEvent = function() return { title = "Darkmoon Faire" } end,
}
EV.calendarLoaded = true
NOW = at(2026, 12, 6)
check(EV.Active()[1] == "darkmoon-faire", "Darkmoon Faire is the running event on December 6")

-- a candidate whose reward item no other candidate gives
local pick
for _, c in ipairs(dark) do
    local unique = c.rewards[1] ~= nil
    for _, o in ipairs(dark) do
        if o ~= c then for _, r in ipairs(o.rewards) do if r == c.rewards[1] then unique = false end end end
    end
    if unique then pick = c break end
end
check(pick ~= nil, "a Darkmoon repeatable quest with a reward no other candidate gives")
local realQuote = NS.AuctionProfit.Quote
NS.AuctionProfit.Quote = function(id) if pick and id == pick.rewards[1] then return 500000 end return nil end
local best = EV.Prepare()
check(best and pick and best.qid == pick.qid, "the repeatable quest worth the most is chosen: " .. tostring(best and best.qid))
check(dg.text:find("QID|" .. pick.qid .. "|", 1, true) ~= nil and dg.text:find("Repeatable.", 1, true) ~= nil, "its steps are in the Darkmoon quest guide, marked repeatable")
NS.AuctionProfit.Quote = function() return nil end
check(EV.Prepare() == nil and not dg.text:find("QID|" .. pick.qid .. "|", 1, true), "with no prices, no repeatable quest is added")
NS.AuctionProfit.Quote = realQuote

-- Winter Veil: the quest route picks quest by quest, so a closed quest listed before an open one (6983 needs 6963,
-- listed after it) does not hide it
C_Calendar, EV.calendarLoaded = nil, false
NOW = at(2026, 12, 25)
local realLevel = UnitLevel
UnitLevel = function() return 30 end
for _, q in ipairs({ 8744, 8767, 8788, 8828, 8803, 6961, 6962, 6964, 7021, 7024, 7061, 8768 }) do R.DONE[q] = true end
A.Invalidate()
A.Start("Events", "quest")
A.Advance()
check(A.current and A.current.q == 6963, "a quest waiting on its prerequisite does not hide the open one: " .. tostring(A.current and A.current.q))
local high = {}
for _, u in ipairs(A.EventPool()) do
    -- what can be picked: the next step is open to this character and the quest is on offer
    local st = A.UnitState(u)
    if type(st) == "table" and A.Offer(u) and (st.minlevel or 0) > 30 then high[#high + 1] = u.q end
end
check(#high == 0, "no offered event quest needs a higher level (" .. table.concat(high, ",") .. ")")
-- a finished winter quest in the log is handed in
R.LOG[7061] = "complete"
R.DONE[7061] = nil
A.Invalidate()
A.Start("Events", "quest")
A.Advance()
local listed = false
for _, u in ipairs(A.EventPool()) do if u.q == 7061 and A.Offer(u) then listed = true end end
check(listed and A.current ~= nil, "a winter quest in the log is on the route")
-- a route that ran out wakes when a quest is taken
R.LOG[7061] = nil
for q, key in pairs(NS.EventQuests) do if key == "feast-of-winter-veil" then R.DONE[q] = true end end
A.Invalidate()
A.Start("Events", "quest")
check(A.current == nil, "every winter quest done: the route is empty")
R.DONE[7061] = nil
R.LOG[7061] = "complete"
A.Invalidate()          -- the test took a quest back from "done", which no client does: read the pool afresh
for _, h in ipairs(NS.wowHandlers.QUEST_ACCEPTED or {}) do h("QUEST_ACCEPTED", 7061) end
A.Advance()
check(A.current and A.current.q == 7061, "a quest taken afterwards is routed: " .. tostring(A.current and A.current.q))
R.LOG[7061] = nil
UnitLevel = realLevel

-- neither side is sent into the other side's cities or starter zones for the holiday
local mine = { Alliance = { [1454] = true, [1456] = true, [1458] = true, [1411] = true }, Horde = { [1453] = true, [1455] = true, [1457] = true, [1426] = true } }
local wrong = {}
local veil = G.registry["event:forever:feast-of-winter-veil:quests"]
for line in (veil.text .. "\n"):gmatch("(.-)\n") do
    local map, qid = tonumber(line:match("|Z|(%d+);")), tonumber(line:match("|QID|(%d+)|"))
    local side = line:match("|FACTION|(%a+)|")
    for who, other in pairs(mine) do
        if map and (side == nil or side == who) and other[map] then wrong[#wrong + 1] = who .. " " .. tostring(qid) .. " " .. map end
    end
end
check(#wrong == 0, "no Winter Veil step leads into the other side's land (" .. table.concat(wrong, "; ") .. ")")

NOW = nil
time = realTime
print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
