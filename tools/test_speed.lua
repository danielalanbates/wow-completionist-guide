-- CompletionRoute :: tools/test_speed.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Owner, 2026-12-11: "a speed leveling auto quest guide ... route the player from 1 to last level".  The experience
-- numbers (Data/QuestXP_*.lua), the choice of the next group of quests, the Quests route walking it, what happens when
-- it is finished, and the whole plan to the level cap.
-- Run from the repo root:  luajit tools/test_speed.lua
arg = { [0] = "driver", "--no-route", "--level", "1", "--at", "1412,44.9,77.1" }
local R = dofile("tools/replay_char.lua")
local NS, LOG, DONE = R.NS, R.LOG, R.DONE
local A, P, SP, U = NS.Auto, NS.Progress, NS.Speed, NS.Util
UnitXPMax = function() return NS.XPToLevel[UnitLevel("player")] end
UnitXP = function() return 0 end
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end

check(SP.Supported(), "this client has quest experience numbers")
check(SP.Info(7).xp == 170 and SP.Info(783).xp == 40, "Kobold Camp Cleanup pays 170, A Threat Within 40")
check(SP.Info(7).kills == 10 and not SP.Info(7).group, "and asks ten kills, solo")
check(SP.Factor(10, 10) == 1 and SP.Factor(16, 10) == 0.8 and SP.Factor(25, 10) == 0.1, "a quest pays less far above it")
check(SP.MobXP(10, 10, 1) == 95 and SP.MobXP(20, 8, 1) == 0, "a kill pays 45 + 5 a level; a grey one nothing")
check(math.abs(SP.Advance(1, 400 + 300) - (2 + 300 / 900)) < 1e-9, "experience adds up over the level curve")

NS.db.profile.autoBatch = false
check(SP.Start(), "speed leveling starts")
SP.Pump()
local batch = SP.Store().batch
check(SP.Active() and batch and #batch >= 3, "a first group of quests is chosen: " .. tostring(batch and #batch))
local m = SP.Model()
local starters = true
for _, q in ipairs(batch or {}) do
    local e = m.byQ[q]
    if not e or e.req > 1 or e.lvl > 3 then starters = false end
end
check(starters, "all of them open to a level 1 character")
check(SP.Title() == "Speed leveling" or SP.Title():find("kill to level") ~= nil, "the window says so: " .. SP.Title())

local set = SP.Batch()
P.Refresh()
local only = true
for _, s in ipairs(P.order or {}) do
    local q = s.qid and s.qid[1]
    if q and (s.action == "A" or s.action == "C") and not set[q] then only = false end
end
check(P.order and #P.order > 0 and only, "the route shows the group and no other quest")
check(P.planned and P.CurrentSteps()[1].n == 1, "as a numbered loop")

-- the group is finished: the next one is chosen, and the route does not give up
for _, q in ipairs(batch) do DONE[#DONE + 1] = q LOG[q] = nil end
local done = {}
for _, q in ipairs(batch) do done[q] = true end
local was = U.IsQuestComplete
U.IsQuestComplete = function(q) return done[q] or was(q) end
A.Invalidate()
A.Reconsider()
P.Refresh()
SP.Pump()
local next = SP.Store().batch
local fresh = next ~= nil and next ~= batch
for _, q in ipairs(next or {}) do if done[q] then fresh = false end end
check(fresh and SP.Active(), "after the group: a new one, speed leveling still on")
check(P.current ~= nil, "with a step to walk to")

-- choosing the plain Quests route ends it
A.Start("quests")
check(not SP.Active() and SP.Batch() == nil, "choosing the Quests route ends speed leveling")

-- the whole way up
local plan
local t0 = os.clock()
check(SP.Project(function(p) plan = p end), "the plan is started")
SP.Pump()
check(plan and #plan.legs > 20, "it reaches far: " .. tostring(plan and #plan.legs) .. " legs")
local ordered, repeated, seen, at = true, false, {}, plan.from
for _, l in ipairs(plan.legs) do
    if l.to < at - 1e-9 then ordered = false end
    at = l.to
    for _, q in ipairs(l.quests or {}) do if seen[q] or done[q] then repeated = true end seen[q] = true end
end
check(ordered and at >= SP.Cap() - 0.01, ("level by level to %d"):format(SP.Cap()))
check(not repeated, "no quest twice, none already done")
-- a follow-up never before what opens it
local order, k = {}, 0
for _, l in ipairs(plan.legs) do for _, q in ipairs(l.quests or {}) do k = k + 1 order[q] = k end end
local early = 0
for q, i in pairs(order) do
    local e = SP.Model().byQ[q]
    if e and e.pre and #e.pre > 0 then
        local met = e.all
        for _, p in ipairs(e.pre) do
            local before = done[p] or (order[p] and order[p] <= i + SP.MAX_BATCH)
            if e.all then met = met and before else met = met or before end
        end
        if not met then early = early + 1 end
    end
end
check(early == 0, "every follow-up after its quest")
check(plan.secs > 60 * 3600 and plan.secs < 200 * 3600, ("a believable total: %.0f hours"):format(plan.secs / 3600))
check(os.clock() - t0 < 60, ("worked out in %.1f s"):format(os.clock() - t0))
local text = SP.Store().plan
check(text and #text > 10 and text[1]:find("hours of play") ~= nil, "kept as lines for the plan window")
assert(loadfile("CompletionRoute/UI/SpeedPlan.lua"))("CompletionRoute", NS)
check(pcall(NS.SpeedPlan.Toggle), "the plan window opens")

print(("\n%d passed, %d failed"):format(n - fails, fails))
os.exit(fails == 0 and 0 or 1)
