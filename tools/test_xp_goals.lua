-- CompletionRoute :: tools/test_xp_goals.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- "Only goals that give exp" (owner, 2026-12-10) applies to every guide's quest steps, not only the auto routes: a grey
-- quest's steps are left out while the option is on; a grey quest that another step needs first stays.  Run from the
-- repo root:  luajit tools/test_xp_goals.lua
arg = { [0] = "driver", "--no-route", "--level", "7", "--race", "NightElf", "--class", "WARRIOR",
        "--faction", "Alliance", "--at", "1438,50,50" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
local A, P, Cond = NS.Auto, NS.Progress, NS.Cond
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end

check(P.Load("wiki:forever:1438:Alliance", { quiet = true }) ~= false, "the Teldrassil guide is loaded")
local grey = (A.GreenRange and A.GreenRange(7) or 0)
local greyLevel = 7 - grey - 1                       -- a quest level that is grey at level 7
check(greyLevel >= 1, "a grey quest level exists at level 7 (" .. tostring(greyLevel) .. ")")
NS.QuestLevel = NS.QuestLevel or {}
local function stepFor(q, action)
    for _, st in ipairs(P.steps or {}) do
        if st.qid and st.qid[1] == q and (not action or st.action == action) then return st end
    end
end
-- one quest no step needs first, and one that a later step needs first (its PRE), both made grey for level 7
local free, needed
for _, st in ipairs(P.steps or {}) do
    local q = st.qid and st.qid[1]
    if q and st.action == "A" and not free and P.xpCandidates[q] and Cond.StepApplies(st) then free = q end
    if not needed then for _, pq in ipairs(st.pre or {}) do if P.xpCandidates[pq] == nil and stepFor(pq) then needed = pq break end end end
end
check(free ~= nil and needed ~= nil, "the guide has a quest no step needs (" .. tostring(free) .. ") and one that is needed (" .. tostring(needed) .. ")")
NS.QuestLevel[free] = greyLevel
NS.QuestLevel[needed] = greyLevel
A.SetXPOnly(true)
check(A.XPOnly() and A.QuestGrey(free) and A.QuestGrey(needed), "both quests are grey and the option is on")

local sFree, sNeeded = stepFor(free, "A"), stepFor(needed)
check(sFree ~= nil and sNeeded ~= nil, "the steps of both quests are in the guide")
check(P.xpCandidates[free] == true, "the free quest is a candidate")
check(P.xpCandidates[needed] == nil, "the needed quest is not a candidate: a later step needs it first")

check(sFree and Cond.StepApplies(sFree) == false, "option on: the grey free quest's step is left out")
check(sNeeded and Cond.StepApplies(sNeeded) == true, "option on: a grey quest that a later step needs stays")

A.SetXPOnly(false)
check(sFree and Cond.StepApplies(sFree) == true, "option off: the grey free quest's step is back")
A.SetXPOnly(true)

-- the label the owner asked for, in the routes list and its tooltip
local gms = assert(io.open("CompletionRoute/UI/GuideMenu.lua")):read("*a")
check(gms:find('"Only goals that give exp"', 1, true) ~= nil, "the routes list label is 'Only goals that give exp'")
check(gms:find("Only quests that give XP", 1, true) == nil, "the old label is gone")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
