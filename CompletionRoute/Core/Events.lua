-- CompletionRoute :: Core/Events.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Events (owner, 2026-12-10): which holiday is running now, so the Events category routes its quests or its items.  A
-- holiday counts when the game calendar lists it today (C_Calendar, once loaded) or one of the client's holiday windows
-- in Data/Events_forever.lua covers now.  Those windows list only the dates the client has, so a year-specific window
-- ends with that year.  Times are the client's local time.
local _, NS = ...
local EV = {}
NS.Events = EV

local CAL = NS.EventCalendar or {}
local ORDER = NS.EventOrder or {}
local byName = {}
for key, e in pairs(CAL) do byName[e.name] = key end
local rank = {}
for i, key in ipairs(ORDER) do rank[key] = i end

-- set when the game has sent the calendar's event list (CALENDAR_UPDATE_EVENT_LIST)
EV.calendarLoaded = false

local function nowEpoch()
    if type(time) == "function" then return time() end
    return os.time()
end

-- the windows of one event that cover epoch t: a window starts at 00:00 on its day and lasts its hours
local function windowOn(w, t, year)
    local y = w[3] or year
    local start = os.time({ year = y, month = w[1], day = w[2], hour = 0 })
    return t >= start and t < start + w[4] * 3600
end
local function dataActive(t)
    local year = date("*t", t).year
    local keys = {}
    for _, key in ipairs(ORDER) do
        local e = CAL[key]
        local on = false
        if e then
            for _, w in ipairs(e.windows) do
                -- a window that began last year can still run into this one
                if windowOn(w, t, year) or (w[3] == nil and windowOn({ w[1], w[2], year - 1, w[4] }, t, year - 1)) then on = true break end
            end
        end
        if on then keys[#keys + 1] = key end
    end
    return keys
end

-- the holidays on the game calendar's day t, or nil when the calendar is not available or not loaded
local function calendarActive(t)
    if not EV.calendarLoaded or not (C_Calendar and C_Calendar.GetNumDayEvents and C_Calendar.GetDayEvent) then return nil end
    local today = date("*t", t)
    -- the calendar's own month can be any month the player has browsed to: count from it to today's month
    local shown = C_Calendar.GetMonthInfo and C_Calendar.GetMonthInfo(0)
    local offset = shown and ((today.year - shown.year) * 12 + (today.month - shown.month)) or 0
    local keys, seen = {}, {}
    local n = C_Calendar.GetNumDayEvents(offset, today.day) or 0
    for i = 1, n do
        local ev = C_Calendar.GetDayEvent(offset, today.day, i)
        local key = ev and byName[ev.title]
        if key and not seen[key] then seen[key] = true keys[#keys + 1] = key end
    end
    table.sort(keys, function(a, b) return (rank[a] or 99) < (rank[b] or 99) end)
    return keys
end

-- The events running at epoch t (default now), in the data's order.  Either source counts, the game calendar or the
-- client's window: a calendar that lists no holidays must not leave the Events routes with no event.
function EV.Active(t)
    t = t or nowEpoch()
    local keys, seen = {}, {}
    for _, list in ipairs({ calendarActive(t) or {}, dataActive(t) }) do
        for _, k in ipairs(list) do if not seen[k] then seen[k] = true keys[#keys + 1] = k end end
    end
    table.sort(keys, function(a, b) return (rank[a] or 99) < (rank[b] or 99) end)
    return keys
end

-- Is q a quest of a holiday running now?  The Quests route offers those (owner, 2026-12-16: "i tried to pick up the
-- christmas quests and the guide doesn't seem to recognize it").  Either source counts, the game calendar or the client's
-- window: a calendar that lists no holidays must not hide the quests.  Asked once per unit of a pick, so kept a minute.
local live = { minute = nil }
function EV.QuestLive(q)
    local key = q and NS.EventQuests and NS.EventQuests[q]
    if not key then return false end
    local t = nowEpoch()
    local minute = math.floor(t / 60)
    if live.minute ~= minute or live.loaded ~= EV.calendarLoaded then
        live = { minute = minute, loaded = EV.calendarLoaded, on = {}, day = date("*t", t) }
        for _, k in ipairs(EV.Active(t)) do live.on[k] = true end
    end
    if not live.on[key] then return false end
    local from = NS.EventFrom and NS.EventFrom[q]
    if from then
        local m, d = live.day.month, live.day.day
        if m == from[1] then return d >= from[2] end
        return from[1] == 12 and m == 1          -- the holiday runs on into January
    end
    return true
end

function EV.IsActive(key)
    for _, k in ipairs(EV.Active()) do if k == key then return true end end
    return false
end

-- The guide id of the running event's route of a kind ("quest" or "item"), or nil when no event is running
function EV.GuideId(kind)
    local key = EV.Active()[1]
    if not key then return nil end
    return ("event:forever:%s:%s"):format(key, kind == "item" and "items" or "quests")
end

-- What the routes list shows for the category
function EV.Describe()
    local key = EV.Active()[1]
    if not key then return "no event is running now" end
    return (CAL[key] and CAL[key].name or key) .. " is running"
end

-- The quest route of the running event (owner, 2026-12-10): its non-repeatable quests, and the one repeatable quest worth
-- the most.  A repeatable quest is worth the auction price of its reward items on the latest scan (the data has no gold
-- reward); a choice reward counts as its best item.  The event's text as the data gives it is kept in BASE.
local BASE = {}
for _, key in ipairs(ORDER) do
    local id = ("event:forever:%s:quests"):format(key)
    local g = NS.Guide and NS.Guide.registry and NS.Guide.registry[id]
    if g then BASE[id] = g.text end
end

-- The repeatable quest of an event worth the most on the latest scan: { qid, value, lines }, or nil when no candidate has a price
function EV.BestRepeatable(key)
    local AP = NS.AuctionProfit
    local best
    for _, c in ipairs((NS.EventRepeatable and NS.EventRepeatable[key]) or {}) do
        local value = 0
        for _, item in ipairs(c.rewards or {}) do
            local p = AP and AP.Quote and AP.Quote(item)
            if p and p > value then value = p end
        end
        if value > 0 and (not best or value > best.value or (value == best.value and c.qid < best.qid)) then
            best = { qid = c.qid, value = value, lines = c.lines }
        end
    end
    return best
end

-- Puts the running event's best repeatable quest into its quest guide, after the data's steps.  The guide is parsed again
-- on its next use.  Returns the quest chosen, or nil.
function EV.Prepare()
    local key = EV.Active()[1]
    if not key then return nil end
    local id = ("event:forever:%s:quests"):format(key)
    local g = NS.Guide and NS.Guide.registry and NS.Guide.registry[id]
    if not (g and BASE[id]) then return nil end
    local best = EV.BestRepeatable(key)
    local text = (BASE[id]:gsub("\n+$", ""))
    if best then text = text .. "\n" .. table.concat(best.lines, "\n") end
    if g.text ~= text then g.text = text g.steps = nil end
    return best
end

NS:RegisterEvent("CALENDAR_UPDATE_EVENT_LIST", function() EV.calendarLoaded = true end)
NS:RegisterEvent("PLAYER_ENTERING_WORLD", function()
    if C_Calendar and C_Calendar.OpenCalendar then C_Calendar.OpenCalendar() end
end)
