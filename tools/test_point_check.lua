-- CompletionRoute :: tools/test_point_check.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Contribute's point check (Core/Contribute.lua C.CheckPoint): a quest accepted or turned in while the quest dialog is
-- open records a CONFLICT line when the player stands more than C.POINT_YD yards from the guide's point (owner
-- 2026-12-10: 5 yards, so a click beyond 5 yards is recorded too).  Run from the repo root:
--   luajit tools/test_point_check.lua
arg = { [0] = "driver", "--no-route", "--level", "7", "--race", "NightElf", "--class", "WARRIOR",
        "--faction", "Alliance", "--at", "1438,55.5,56.9" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
local C = NS.Contribute
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end
local function setPlayer(x, y)
    PLAYER.x, PLAYER.y, PLAYER.map = x, y, 1438
    PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(x, y, 1438)
end
-- conflict lines for the key: CONFLICT|flavor|build|key|zone|sx|sy|px|py|yd|n
local KEY = "A:932"
local function conflicts()
    local out = {}
    for line in C.Export():gmatch("[^\n]+") do
        if line:find("^CONFLICT|") and line:find("|" .. KEY .. "|", 1, true) then out[#out + 1] = line end
    end
    return out
end
local function yardsOf(line) return tonumber(line:match("|(%d+)|%d+$")) or tonumber(select(2, line:gsub("|", ""))) end

check(NS.Progress.Load("wiki:forever:1438:Alliance", { quiet = true }) ~= false, "the Teldrassil guide is loaded (the accept of quest 932 has a point)")
C.SetEnabled(true)
QuestFrame = { IsShown = function() return true end }
local POINT_X, POINT_Y = 0.555, 0.569      -- Twisted Hatred, from Tallonkai Swiftroot (guide point 55.5, 56.9)

-- about 2.5 yards: inside the limit, nothing recorded
setPlayer(POINT_X + 0.0005, POINT_Y)
C.CheckPoint(KEY, "accepted")
check(#conflicts() == 0, "2.5 yards from the point: no conflict recorded")

-- about 12.7 yards: beyond 5 yards, so it is recorded
setPlayer(POINT_X + 0.0025, POINT_Y)
C.CheckPoint(KEY, "accepted")
local c = conflicts()
check(#c == 1, "12.7 yards from the point: one conflict recorded (beyond 5 yards)")
check(c[1] and math.abs((yardsOf(c[1]) or 0) - 13) <= 1, "the recorded distance is about 13 yards: " .. tostring(c[1] and yardsOf(c[1])))

-- about 68 yards: still recorded (the check has always covered far misses)
setPlayer(POINT_X, POINT_Y + 0.02)
C.CheckPoint(KEY, "turned in")
check(#conflicts() >= 1, "68 yards from the point: recorded")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
