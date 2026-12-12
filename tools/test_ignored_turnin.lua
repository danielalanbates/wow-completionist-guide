-- CompletionRoute :: tools/test_ignored_turnin.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Owner, 2026-12-11: running through Ratchet with question marks overhead, sent to the flight master.  A quest
-- ignored while unfinished, then finished anyway, is handed in when its turn-in is at hand.
-- Run from the repo root:  luajit tools/test_ignored_turnin.lua
arg = { [0] = "driver", "--no-route", "--level", "20", "--log", "891:complete,1221:complete", "--at", "1413,62.5,37.5" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
local A, P = NS.Auto, NS.Progress
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end
local function turnIn(q) return P.current and P.current.action == "T" and P.current.qid[1] == q end
local function ordered(q)
    for _, x in ipairs(P.order or {}) do if x.action == "T" and x.qid[1] == q then return true end end
    return false
end

A.Start("quests")
check(turnIn(1221) or turnIn(891), "a turn-in at hand comes first")

-- ignored while unfinished, finished since (the saved state of the report: no hand-in record)
local st = A.Store()
st.ignored.q891, st.ignoredQuests[891] = "Quests", "Quests"
st.ignored.q1221, st.ignoredQuests[1221] = "Quests", "Quests"
R.LOG[1221] = nil
P.Refresh()
check(A.IsQuestIgnored(891) and turnIn(891), "an ignored quest, finished anyway, is handed in while passing: "
    .. tostring(P.current and (P.current.action .. " " .. P.current.title)))
R.LOG[1221] = "complete"
P.Refresh()
check(ordered(891) and ordered(1221), "both hand-ins are in the route")

-- ignoring the hand-in itself is obeyed
R.LOG[1221] = nil
P.Refresh()
assert(turnIn(891))
A.IgnoreCurrent(P.current)
check(A.IsHandInIgnored(891) and not turnIn(891), "ignoring the turn-in itself keeps it away")
A.UnignoreLast()
check(not A.IsQuestIgnored(891) and turnIn(891), "and Back restores it")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
