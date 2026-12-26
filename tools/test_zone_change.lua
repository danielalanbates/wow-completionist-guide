-- CompletionRoute :: tools/test_zone_change.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Moving into a new zone (ZONE_CHANGED_NEW_AREA or FollowPlayer seeing a new map id) must immediately re-evaluate
-- the Quests route even when planAhead is on, bypassing the 10-second repick cooldown and dropping stale picks from
-- the previous zone/continent.
-- Run from the repo root:  luajit tools/test_zone_change.lua
arg = { [0] = "driver", "--level", "12", "--race", "Skyborne", "--class", "DRUID",
        "--faction", "Alliance", "--at", "2521,66.2,76.6" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
local A, P = NS.Auto, NS.Progress
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end
local function moveTo(map, x, y)
    PLAYER.map, PLAYER.x, PLAYER.y = map, x / 100, y / 100
    PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(PLAYER.x, PLAYER.y, PLAYER.map)
end
local function fireZoneChanged()
    for _, fn in ipairs(NS.wowHandlers and NS.wowHandlers.ZONE_CHANGED_NEW_AREA or {}) do fn("ZONE_CHANGED_NEW_AREA") end
    P.Refresh()
end

NS.db.profile.planAhead = true
NS.db.profile.batchSteps = true
A.Start("quests")
check(P.current and P.current.zone == 2521, "starts on Zephras Isle (2521)")
check(A.pickedAt and A.pickedAt.map == 2521, "NotePick records current map id (2521)")

-- 1. Leave Zephras Isle -> Dalaran dock (1416): pickedAt updates immediately even with repick cooldown active,
-- and with Zephras starter quests done it leaves Zephras Isle cleanly instead of keeping the old pick.
R.DONE[93089], R.DONE[92460] = true, true
moveTo(1416, 12.5, 51.8)
A.lastRepick = (GetTime and GetTime() or 0)     -- simulate recent repick (would have blocked for 10s before)
fireZoneChanged()
check(A.pickedAt and A.pickedAt.map == 1416, "Dalaran landing (1416) updates pickedAt despite repick cooldown")
check(P.current and P.current.qid and P.current.qid[1] ~= 93089,
    "Dalaran landing (1416) drops stale Zephras Isle pick (93089): " .. tostring(P.current and P.current.qid and P.current.qid[1]))

-- 2. Move into Stormwind (1453): picks nearby Stormwind quest right away despite repick cooldown
moveTo(1453, 50.0, 50.0)
A.lastRepick = (GetTime and GetTime() or 0)
fireZoneChanged()
check(P.current and P.current.zone == 1453, "Stormwind (1453) picks local quest immediately")

-- 3. Same-continent zone change: Elwynn (1429) -> Westfall (1436)
moveTo(1429, 42.0, 65.0)
fireZoneChanged()
check(P.current and P.current.zone == 1429, "Elwynn (1429) picks Elwynn quest")
moveTo(1436, 56.5, 47.5)
A.lastRepick = (GetTime and GetTime() or 0)
fireZoneChanged()
check(P.current and P.current.zone == 1436, "Westfall (1436) picks local Westfall quest immediately")

-- 4. FollowPlayer also detects a new map id even if ZONE_CHANGED_NEW_AREA never fired
moveTo(1439, 36.6, 45.6)
check(P.FollowPlayer((GetTime and GetTime() or 0) + 1) == true, "FollowPlayer triggers on new map id bypassing FOLLOW_SECONDS")
check(P.current and P.current.zone == 1439, "Darkshore (1439) updates immediately via FollowPlayer")

-- 5. A.pickedAt nil after /reload does not prevent OnZoneChanged from updating
A.pickedAt = nil
moveTo(1438, 55.6, 56.8)
fireZoneChanged()
check(P.current and P.current.zone == 1438, "Teldrassil (1438) updates even when pickedAt was nil")

-- 6. A.LookAhead drops stale plan when map changes on the same continent
check(A.look and A.look.map == 1438, "A.look records map id (1438)")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
