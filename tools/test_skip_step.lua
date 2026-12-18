-- CompletionRoute :: tools/test_skip_step.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Owner, 2026-12-17: "press skip and it should strike through the next step and move on to #2.  It shouldn't skip all
-- of the next steps."  On the Quests route with real Hillsbrad quests.  Run from the repo root:
--   luajit tools/test_skip_step.lua
arg = { [0] = "driver", "--level", "22", "--race", "Scourge", "--class", "ROGUE", "--at", "1424,62,20" }
local R = dofile("tools/replay_char.lua")
local NS, LOG = R.NS, R.LOG
local A, P = NS.Auto, NS.Progress
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end

local function rows() return P.CurrentSteps() or {} end
local function line(e) return tostring(e.text) .. "|" .. tostring(e.quest or "") end
local function openRows() local o = {} for _, e in ipairs(rows()) do if not e.struck and e.n then o[#o + 1] = e end end return o end
local function struckRows() local o = {} for _, e in ipairs(rows()) do if e.struck then o[#o + 1] = e end end return o end
local function has(list, q) for _, e in ipairs(list) do if e.q == q then return true end end return false end

local before = openRows()
check(#before >= 5 and before[1].n == 1 and P.current == before[1].step, "the plan is numbered and #1 is current")
local first, second = before[1], before[2]
check(first.step.action == "A", "fixture: #1 is an accept (" .. line(first) .. ")")
local q1 = first.q

P.SkipHere()
local after = openRows()
local gone = struckRows()
check(#gone == 1 and line(gone[1]) == line(first) and gone[1].n == 1, "the skipped step stays on the list, struck through, as #1")
check(after[1] and line(after[1]) == line(second) and after[1].n == 2 and P.current == after[1].step, "#2 is now the current step")
-- every other step is still there, in the same order; only what needs the skipped quest is left out
local want = {}
for i = 2, #before do if before[i].q ~= q1 then want[#want + 1] = line(before[i]) end end
local got = {}
for i = 1, #want do got[i] = after[i] and line(after[i]) end
check(table.concat(got, "/") == table.concat(want, "/"), "the other steps keep their order")
check(not has(after, q1), "no step of a quest that was not accepted is offered")
check(not A.IsQuestIgnored(q1), "the quest is not put on the ignore list")
local took, why = NS.QuestAuto.CanAccept(q1)
check(not took and why == "step skipped", "auto accept leaves the skipped quest alone: " .. tostring(why))

P.Refresh()
check(#struckRows() == 1 and openRows()[1] and line(openRows()[1]) == line(second), "a refresh changes nothing")

P.SkipHere()
check(#struckRows() == 2 and openRows()[1].n == 3, "a second skip strikes #2 and moves on to #3")

check(P.CanUnskip() and P.Unskip(), "Back brings back the step skipped last")
check(#struckRows() == 1 and line(openRows()[1]) == line(second), "and it is current again")
P.Unskip()
check(#struckRows() == 0 and line(openRows()[1]) == line(first) and has(openRows(), q1), "a second Back restores the first list")
check(not P.CanUnskip(), "nothing left to bring back")

-- a skip is remembered when the route is loaded again, and Start over forgets it
P.SkipHere()
P.Load(P.guide.id, { picked = true })
check(line(openRows()[1]) ~= line(first) and not has(openRows(), q1), "a skipped step stays skipped after a reload")
P.Reset()
check(line(openRows()[1]) == line(first) and not P.CanUnskip(), "Start over brings skipped steps back")

-- one objective of a quest with several (Battle of Hillsbrad)
for q in pairs(LOG) do LOG[q] = nil end
LOG[527] = "log"
local names = { "Hillsbrad Farmer", "Hillsbrad Farmhand", "Farmer Ray", "Farmer Getz" }
C_QuestLog.GetQuestObjectives = function(q)
    if q ~= 527 then return {} end
    local o = {}
    for i, name in ipairs(names) do o[i] = { text = name .. " slain: 0/1", finished = false, numFulfilled = 0, numRequired = 1 } end
    return o
end
PLAYER.x, PLAYER.y = 0.35, 0.45
PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(PLAYER.x, PLAYER.y, PLAYER.map)
A.Reconsider() P.Refresh()
local function objectives() local o = {} for _, e in ipairs(openRows()) do if e.q == 527 and e.step.action == "C" then o[#o + 1] = e end end return o end
local had = objectives()
check(#had == 4 and P.current == had[1].step, "fixture: four objectives of one quest, the first current: " .. #had)
P.SkipHere()
local left = objectives()
check(#left == 3 and line(left[1]) == line(had[2]) and P.current == left[1].step, "skipping one objective keeps the other three")
check(#struckRows() == 1, "one line struck")
local turnIn = false
for _, e in ipairs(openRows()) do if e.q == 527 and e.step.action == "T" then turnIn = true end end
check(not turnIn, "no turn-in while an objective is missing")

-- real progress plans afresh: the struck line goes, the skip stays
LOG[501] = "log"
P.Refresh()
check(#struckRows() == 0, "the struck line is dropped once something else gets done")
local back = false
for _, e in ipairs(rows()) do if e.step and e.step.key == had[1].step.key then back = true end end
check(not back and #objectives() == 3, "and the skipped objective does not come back")

-- the only step of the loaded pick: its struck line stays while the next pick is loaded below it
P.Reset()
for q in pairs(LOG) do LOG[q] = nil end
PLAYER.x, PLAYER.y = 0.62, 0.20
PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(PLAYER.x, PLAYER.y, PLAYER.map)
NS.db.profile.planAhead = false
A.Reconsider() P.Refresh()
local only = P.current
check(only ~= nil, "fixture: a current step with the loop off")
P.SkipHere()
check(#struckRows() == 1 and struckRows()[1].n == 1 and openRows()[1] and openRows()[1].n == 2 and P.current == openRows()[1].step
    and P.current.qid[1] ~= only.qid[1], "the next pick is #2 under the struck line")

-- a chosen (not category) guide: the same Skip strikes the line and moves on
NS.db.profile.planAhead = true
NS.Guide.Register({ id = "t:skipstep", name = "Chosen", type = "Quests", zone = 1424, faction = "Horde", minlevel = 1, maxlevel = 60,
    text = "K Alpha|M|50,50|Z|1424; Hillsbrad Foothills|\nK Beta|M|51,50|Z|1424; Hillsbrad Foothills|\nK Gamma|M|52,50|Z|1424; Hillsbrad Foothills|" })
P.Load("t:skipstep") P.Reset()
local alpha = P.current
P.SkipHere(alpha, function() return NS.Skip.SkipStep(alpha) end)
local open, out = openRows(), struckRows()
check(#out == 1 and out[1].step == alpha and #open == 2 and open[1].n == 2 and open[1].step.title == "Beta" and P.current == open[1].step
    and open[2].step.title == "Gamma", "chosen guide: #1 struck, #2 current, #3 stays")
check(P.Unskip() and P.current == alpha, "chosen guide: and it comes back")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
