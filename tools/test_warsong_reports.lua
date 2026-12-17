-- CompletionRoute :: tools/test_warsong_reports.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- The owner's report of 2026-12-16, level 22 Tauren at Splintertree Post: "i have 3 collect warson reports quest in my
-- current steps pane" and "ashenvale outrunners quest is MIA".  The Warsong Reports (6543) has three objectives fed by
-- one bag of reports; Kuray'bin was drawn at the Cataclysm position.  Real Forever data.
-- Run from the repo root:  luajit tools/test_warsong_reports.lua
arg = { [0] = "driver", "--no-route", "--level", "22", "--race", "Tauren", "--class", "HUNTER", "--faction", "Horde", "--at", "1440,73.6,60.9" }
local R = dofile("tools/replay_char.lua")
local NS, LOG = R.NS, R.LOG
local A, P, G = NS.Auto, NS.Progress, NS.Guide
local fails = 0
local function check(ok, what)
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end

local BUNDLE, REPORT = 16783, 16746
local bag = {}
C_Item.GetItemCount = function(id) return bag[id] or 0 end
C_Item.GetItemNameByID = function(id) return ({ [BUNDLE] = "Bundle of Reports", [REPORT] = "Warsong Report" })[id] end
-- the client's order, which is not the wiki's (Outrider, Runner, Scout)
local NAMES = { "Warsong Scout Update", "Warsong Runner Update", "Warsong Outrider Update" }
local got = { 0, 0, 0 }
local objectives = C_QuestLog.GetQuestObjectives
C_QuestLog.GetQuestObjectives = function(q)
    if q ~= 6543 or not LOG[q] then return objectives(q) end
    local out = {}
    for i, n in ipairs(NAMES) do
        out[i] = { text = ("%s: %d/1"):format(n, got[i]), finished = got[i] == 1, numFulfilled = got[i], numRequired = 1 }
    end
    return out
end
C_QuestLog.GetQuestsOnMap = function() return { { questID = 6543, x = 0.736, y = 0.609 } } end

A.Start("quests")
LOG[6543] = "log"
local function unit(q) for _, u in ipairs(A.Pool("Quests")) do if u.q == q then return u end end end
local work = {}
for _, s in ipairs(unit(6543) and unit(6543).steps or {}) do if s.action == "C" then work[#work + 1] = s end end
check(#work == 3, "The Warsong Reports has its three objective steps")

local here = { action = "A", qid = { 999999 }, coords = { { x = 0.736, y = 0.609 } }, zone = 1440 }
local function listed()
    local n, texts = 0, {}
    for _, e in ipairs(P.FindTogether(here)) do
        if e.q == 6543 then n = n + 1 texts[#texts + 1] = e.text end
    end
    return n, texts
end

-- the bundle is still shut
bag = { [BUNDLE] = 1 }
local n, texts = listed()
check(n == 1, "with the bundle shut the steps pane lists the quest once (got " .. n .. ")")
check(texts[1] == "Open Bundle of Reports", "and says to open the bundle (got " .. tostring(texts[1]) .. ")")
for i, s in ipairs(work) do
    local shown = P.Part(s)
    check(shown.title == "Open Bundle of Reports" and shown.item == BUNDLE and shown.coords and shown.zone == 1440,
        "objective " .. i .. " is opening the bundle, here, with the bundle on the button")
end

-- opened: three deliveries, each to its own NPC
bag = { [REPORT] = 3 }
local want = {
    ["Warsong Scout Update: 0/1"] = { 71.1, 68.4 },
    ["Warsong Runner Update: 0/1"] = { 12.2, 34.2 },
    ["Warsong Outrider Update: 0/1"] = { 81.8, 53.5 },
}
local byName, seen = {}, {}
for i, s in ipairs(work) do
    local shown = P.Part(s)
    local text = P.StepEntry(shown).text
    local c = shown.coords and shown.coords[1]
    local w = want[text]
    check(shown == s and w and not seen[text], "opened: objective " .. i .. " is its own line (" .. tostring(text) .. ")")
    check(w and c and shown.zone == 1440 and math.abs(c.x * 100 - w[1]) < 0.05 and math.abs(c.y * 100 - w[2]) < 0.05,
        "opened: " .. tostring(text) .. " points at its NPC in Ashenvale")
    seen[text] = true
    local who = text and text:match("^Warsong (%a+)")
    if who then byName[who] = s end
end

-- the game's first objective is the Scout
got = { 1, 0, 0 }
check(byName.Scout and P.CheckStep(byName.Scout), "delivering to the Scout finishes the Scout's step")
check(byName.Outrider and not P.CheckStep(byName.Outrider), "and not the Outrider's")
check(byName.Runner and not P.CheckStep(byName.Runner), "nor the Runner's")

-- quest givers that moved in Cataclysm
local function spot(q, action, x, y, who)
    local f = io.open("CompletionRoute/Guides/Imported_Wiki_forever.lua")
    local found
    for line in f:lines() do
        if not found and line:sub(1, 2) == action .. " " and line:find("|QID|" .. q .. "|", 1, true) then
            local s = G.ParseLine(line, 1)
            G.ApplyCoordFix(s)
            found = s
        end
    end
    f:close()
    local c = found and found.coords and found.coords[1]
    check(c and found.zone == 1440 and math.abs(c.x * 100 - x) < 0.05 and math.abs(c.y * 100 - y) < 0.05,
        ("%s %d is at %s, %.1f, %.1f"):format(action, q, who, x, y))
end
spot(6503, "A", 71.1, 68.1, "Kuray'bin")
spot(6503, "T", 71.1, 68.1, "Kuray'bin")
spot(6571, "A", 71.4, 67.6, "Locke Okarr")
spot(6571, "T", 71.4, 67.6, "Locke Okarr")
spot(6482, "A", 41.5, 34.5, "Ruul Snowhoof")
spot(991, "T", 20.3, 42.3, "Teronis' Corpse")
spot(1023, "A", 20.3, 42.3, "Teronis' Corpse")

os.exit(fails == 0 and 0 or 1)
