-- CompletionRoute :: tools/test_breadcrumbs.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Optional lead-ins (Data/Breadcrumbs_forever.lua, Core/Conditions.lua): never waited for, closed once their quest is
-- taken, and The Ashenvale Hunt from Jorn is not offered.  Run from the repo root:  luajit tools/test_breadcrumbs.lua
arg = { [0] = "driver", "--no-route", "--level", "20", "--race", "Tauren", "--class", "HUNTER", "--faction", "Horde", "--at", "1413,45,59" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
local C, U = NS.Cond, NS.Util
local fails, n = 0, 0
local function check(ok, what) n = n + 1 if ok then print("ok   " .. what) else fails = fails + 1 print("FAIL " .. what) end end
if not NS.QuestCrumb then assert(loadfile("CompletionRoute/Data/Breadcrumbs_forever.lua"))("CompletionRoute", NS) end

local function accept(q, pre) return { action = "A", title = "q" .. q, qid = { q }, pre = pre } end
local HUNT = { 235, 742, 6382 }
check(NS.QuestCrumb[6382] == 6383 and NS.QuestCrumb[742] == 6383, "the data knows the three Ashenvale Hunt lead-ins")
check(C.StepApplies(accept(6383, HUNT)), "Senani's quest is open with no lead-in done")
check(not C.StepApplies(accept(6382)), "Jorn's version is not offered")
check(C.StepApplies(accept(742)), "the Thunder Bluff version still is")
check(not C.StepApplies(accept(6383, { 99999 })), "a real prerequisite is still waited for")
check(not C.StepApplies(accept(6383, { 6382, 99999 })), "and still is when a lead-in is listed beside it")
local done = U.IsQuestComplete
U.IsQuestComplete = function(q) return q == 6383 or done(q) end
check(not C.StepApplies(accept(742)), "once the follow-up is done the lead-ins are closed")
U.IsQuestComplete = done
local on = U.IsOnQuest
U.IsOnQuest = function(q) return q == 6382 or on(q) end
check(C.StepApplies({ action = "T", title = "t", qid = { 6382 } }), "a character who has Jorn's version can still hand it in")
U.IsOnQuest = on

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
