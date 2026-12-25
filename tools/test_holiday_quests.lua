-- CompletionRoute :: tools/test_holiday_quests.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- A running holiday's quests belong to the Quests route (owner, 2026-12-16: "i tried to pick up the christmas quests and
-- the guide doesn't seem to recognize it").  The report: a level 21 Tauren in Thunder Bluff during Winter Veil.  Real
-- Forever data.  Run from the repo root:  luajit tools/test_holiday_quests.lua
arg = { [0] = "driver", "--no-route", "--level", "21", "--race", "Tauren", "--class", "HUNTER", "--faction", "Horde", "--at", "1456,42.5,55.3" }
local R = dofile("tools/replay_char.lua")
local NS, LOG, DONE = R.NS, R.LOG, R.DONE
local A, P, EV, QA = NS.Auto, NS.Progress, NS.Events, NS.QuestAuto
local fails = 0
local function check(ok, what)
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end
local NOW
time = function(t) if t then return os.time(t) end return NOW end
local function at(m, d) NOW = os.time({ year = 2026, month = m, day = d, hour = 12 }) end
EV.calendarLoaded = false
C_Calendar = nil
at(12, 16)
A.Start("quests")

local function unit(q) for _, u in ipairs(A.Pool("Quests")) do if u.q == q then return u end end end
local function step(q, action) for _, s in ipairs(unit(q) and unit(q).steps or {}) do if s.action == action then return s end end end
local function offered(q) local u = unit(q) return u ~= nil and A.Offer(u) end
local function open(q) local u = unit(q) if not u then return false end local st = A.UnitState(u) return type(st) == "table" and A.Offer(u) end

-- the Thunder Bluff quest
check(unit(7021), "Great-father Winter is Here! (Thunder Bluff, 7021) is in the Quests data")
check(step(7021, "A") and step(7021, "A").zone == 1456, "it is picked up in Thunder Bluff")
check(step(7021, "T") and step(7021, "T").zone == 1454, "it is handed in to Great-father Winter in Orgrimmar, not Ironforge")
check(step(7024, "T") and step(7024, "T").zone == 1454, "so is the Undercity version (7024)")
check(open(7021), "during Winter Veil a level 21 is offered it")

-- accepted quests whose data level is 60 but which open at 10
LOG[6962] = "log"
check(offered(6962), "Treats for Great-father Winter stays on the route at 21 once accepted")
LOG[6962] = nil
check(open(6961), "the Orgrimmar version is offered at 21 too")
LOG[7021] = "log"
check(not open(7024), "with one city's version taken, another city's is not offered")
LOG[7021] = nil

-- faction and chain
check(not unit(8762), "an Alliance-only holiday quest is not in a Horde character's data")
check(step(6963, "A") and step(6963, "A").zone == 1454, "Stolen Winter Veil Treats 6963 is the Horde one, from Orgrimmar")
check(not open(6963), "it opens at 30: not offered at 21")
local pre = unit(6983) and unit(6983).pre or {}
check(#pre == 1 and pre[1] == 6963, "You're a Mean One... (Horde) follows 6963")

-- auto accept
NS.db.profile.autoAccept = true
local w = { any = true, quests = {}, noAccept = {}, noTurnin = {} }
check(QA.CanAccept(7021, {}, w), "auto accept takes a running holiday's quest")

-- the route itself, standing next to the quest giver
A.Start("quests")
local pickup = false
for _, s in ipairs(P.Upcoming(6)) do if s.action == "A" and s.qid and s.qid[1] == 7021 then pickup = true end end
check(pickup, "standing in Thunder Bluff, the pickup is in the next steps")

-- the Events route: this side's quests, and none that are not out yet
A.Start("Events", "quest")
A.Advance()
local ev = A.current
check(ev and ev.guide and ev.guide.eventKey == "feast-of-winter-veil", "the Events route starts on Winter Veil for a Horde character")
local wrong = 0
for _, s in ipairs(ev and ev.steps or {}) do
    local q = s.qid and s.qid[1]
    if (s.faction and s.faction ~= "Horde") or (q and NS.EventFrom[q]) then wrong = wrong + 1 end
end
check(ev and #ev.steps > 0 and wrong == 0, "it holds no Alliance quest and no present before December 25")

-- presents appear under the tree on December 25
check(A.XPOnly(), "(XP quests only is on)")
check(not open(8803), "A Festive Gift is not offered before December 25")
at(12, 26)
check(open(8803), "it is offered on December 26")

-- out of season nothing changes
at(11, 10)
check(not offered(7021), "in November the Thunder Bluff quest is not offered")
check(not offered(6961), "nor the Orgrimmar one")
check(not QA.CanAccept(7021, {}, w), "nor auto accepted")

os.exit(fails == 0 and 0 or 1)
