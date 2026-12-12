-- CompletionRoute :: tools/test_plan_ahead.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Owner, 2026-12-11: "automatically plan the next 10 steps so that there's no wasted movement ... after every objective
-- it should recalculate".  The loop planner (StepOrder.Route) against exhaustive search, its choice of new quests, and
-- the Quests route on real Barrens quests: the numbered list, and the replan when an objective is done.
-- Run from the repo root:  luajit tools/test_plan_ahead.lua
arg = { [0] = "driver", "--no-route", "--level", "14", "--log", "844,871,869", "--at", "1413,52,30" }
local R = dofile("tools/replay_char.lua")
local NS, LOG = R.NS, R.LOG
local A, P, SO = NS.Auto, NS.Progress, NS.StepOrder
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end

local function d(a, b) return math.sqrt((a.x - b.x) ^ 2 + (a.y - b.y) ^ 2) end
local function walk(start, path) local t, at = 0, start for _, s in ipairs(path) do t = t + d(at, s) at = s end return t end
local function shortest(start, stops)
    local best, used = math.huge, {}
    local function go(at, len, k)
        if len >= best then return end
        if k == #stops then best = len return end
        for i, s in ipairs(stops) do
            if not used[i] then
                local ready = true
                for j, o in ipairs(stops) do if not used[j] and o.chain == s.chain and o.rank < s.rank then ready = false break end end
                if ready then used[i] = true go(s, len + d(at, s), k + 1) used[i] = false end
            end
        end
    end
    go(start, 0, 0)
    return best
end

math.randomseed(7)
local sum, broken, N = 0, 0, 60
for _ = 1, N do
    local hubs = { { math.random(0, 1500), math.random(0, 1500) }, { math.random(0, 1500), math.random(0, 1500) } }
    local chains, count = {}, 0
    while count < 8 do
        local h, k = hubs[math.random(2)], math.min(math.random(1, 3), 8 - count)
        local c = { must = true, stops = {} }
        for i = 1, k do
            local back = i == k
            c.stops[i] = { x = back and h[1] or math.random(0, 1500), y = back and h[2] or math.random(0, 1500), rank = back and 9 or 2 }
        end
        chains[#chains + 1] = c
        count = count + k
    end
    local start = { x = math.random(0, 1500), y = math.random(0, 1500) }
    local path, seen = SO.Route(start, chains), {}
    if #path ~= count then broken = broken + 1 end
    for _, s in ipairs(path) do
        if seen[s.chain] and s.rank < seen[s.chain] then broken = broken + 1 end
        seen[s.chain] = s.rank
    end
    sum = sum + walk(start, path) / shortest(start, path)
end
check(broken == 0, "every stop is visited, hand-ins after their objectives")
check(sum / N < 1.03, ("within 3%% of the shortest possible walk: %.1f%% over"):format((sum / N - 1) * 100))

local function quest(x, y, must) return { must = must, stops = { { x = x, y = y, rank = 1 } } } end
local function has(path, x) for _, s in ipairs(path) do if s.x == x then return true end end return false end
local at = { x = 0, y = 0 }
local path = SO.Route(at, { quest(1000, 0, true), quest(500, 50), quest(500, 900) }, { detour = 300 })
check(has(path, 1000) and has(path, 500) and #path == 2 and path[1].y == 50, "a new quest on the way joins; one far off the way does not")
check(#SO.Route(at, { quest(1000, 0, true), quest(500, 50) }, { detour = 300, room = 0 }) == 1, "a full quest log takes no new quest")
check(#SO.Route(at, { quest(900, 900) }, { detour = 300 }) == 1, "with nothing else to do the nearest quest is taken")

-- the Quests route
NS.db.profile.autoBatch = false
A.Start("quests")
check(P.planned and A.look and #A.look.path >= 3, "the open quests are one loop: " .. tostring(A.look and #A.look.path))
local list, numbered = P.CurrentSteps()
check(numbered and list[1].n == 1 and list[2].n == 2 and #list <= P.PLAN_STEPS and list[1].step == P.current,
    "the list is the plan, numbered, the current step first")
local first = P.current
local q = first.qid[1]
local before = A.look
P.Refresh()
check(A.look == before, "nothing done: the loop is kept")
LOG[q] = "complete"
P.Refresh()
check(A.look ~= before and P.current ~= first, "an objective done: planned again")
local handIn = false
for _, s in ipairs(P.order) do if s.action == "T" and s.qid[1] == q then handIn = true end end
check(handIn, "and its hand-in is on the new loop")
A.SetPlan(false)
local _, stillNumbered = P.CurrentSteps()
check(not P.planned and not A.look and not stillNumbered, "switched off: no plan")
A.SetPlan(true)
check(P.planned, "and on again")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
