-- CompletionRoute :: tools/test_unlocated.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Quests with no position go last in the window (Core/Progress.lua P.DeferUnlocated): their steps, and the steps of
-- quests that need them, wait; the located steps keep their order.  Run from the repo root:  luajit tools/test_unlocated.lua
arg = { [0] = "driver", "--no-route", "--level", "20", "--race", "Human", "--class", "WARRIOR", "--faction", "Alliance", "--at", "1438,50,50" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
local P = NS.Progress
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end
local function S(action, qid, coords, pre, title)
    return { action = action, qid = qid and { qid } or nil, coords = coords, pre = pre and { pre } or nil, title = title or ("" .. action .. (qid or "")) }
end
local function names(list) local t = {} for _, s in ipairs(list) do t[#t + 1] = s.title end return table.concat(t, " ") end

local xy = { 10, 20 }
-- the crest case: an accept with no position, then a quest that has one
local a = { S("A", 95189, nil, nil, "A1"), S("A", 1000, xy, nil, "A2"), S("T", 1000, xy, nil, "T2") }
check(names(P.DeferUnlocated(a)) == "A2 T2 A1", "the quest with no position goes after the located quest: " .. names(P.DeferUnlocated(a)))

-- a quest that needs the unlocated one waits too; located steps keep their order
-- guides list a prerequisite before the quest that needs it, so the quest with no position comes before its follower
local b = { S("A", 1, xy, nil, "B1"), S("A", 95189, nil, nil, "B3"), S("A", 2, xy, 95189, "B2"), S("T", 3, xy, nil, "B4") }
check(names(P.DeferUnlocated(b)) == "B1 B4 B3 B2", "a quest that needs it waits as well, after it: " .. names(P.DeferUnlocated(b)))

-- nothing without a position: the window is unchanged
local c = { S("A", 1, xy, nil, "C1"), S("N", nil, nil, nil, "C2"), S("T", 1, xy, nil, "C3") }
check(names(P.DeferUnlocated(c)) == "C1 C2 C3", "a window with every quest located is unchanged")

-- a note with no quest stays where it is
local d = { S("N", nil, nil, nil, "D1"), S("A", 95189, nil, nil, "D2"), S("N", nil, xy, nil, "D3") }
check(names(P.DeferUnlocated(d)) == "D1 D3 D2", "a note with no quest keeps its place: " .. names(P.DeferUnlocated(d)))

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
