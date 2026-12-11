-- CompletionRoute :: tools/test_map_pins.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- The map marker (UI/Beacon.lua): only the current step, and it says what it is on hover.
-- Run from the repo root:  luajit tools/test_map_pins.lua
arg = { [0] = "driver", "--no-route", "--level", "19", "--race", "Tauren", "--class", "HUNTER", "--faction", "Horde", "--at", "1413,52,30" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
local fails, n = 0, 0
local function check(ok, what) n = n + 1 if ok then print("ok   " .. what) else fails = fails + 1 print("FAIL " .. what) end end

local placed = {}
local lib = {
    AddMinimapIconMap = function() end,
    AddWorldMapIconMap = function(_, ref, p, zone) if ref == NS.Beacon then placed[#placed + 1] = { p = p, zone = zone } end end,
    RemoveAllMinimapIcons = function() end, RemoveAllWorldMapIcons = function() end,
}
-- the replay loads no UI: load the Beacon here, with a pin library that records and frames that keep their scripts
local realStub, realCreate = LibStub, CreateFrame
LibStub = function(name, ...) if name == "HereBeDragons-Pins-2.0" then return lib end return realStub(name, ...) end
CreateFrame = function(...)
    local f = realCreate(...)
    local scripts = {}
    f.SetScript = function(_, k, v) scripts[k] = v end
    f.GetScript = function(_, k) return scripts[k] end
    return f
end
assert(loadfile("CompletionRoute/UI/Beacon.lua"))("CompletionRoute", NS)
NS.db.profile.beacon = NS.db.profile.beacon or {}
NS.db.profile.beacon.enabled, NS.db.profile.beacon.pins = true, true
local function step(zone, title) return { action = "N", title = title, zone = zone, coords = zone and { { x = 0.5, y = 0.5 } } or nil } end
local function draw(cur, nxt)
    placed = {}
    NS.Progress.current = cur
    NS.Progress.Pending = function() return { cur, nxt } end
    NS.Beacon.UpdatePins()
    local nums = {}
    for _, e in ipairs(placed) do nums[#nums + 1] = (e.p.step == cur) and "current" or "other" end
    return table.concat(nums, ",")
end
check(draw(step(1413, "Here"), step(1413, "There")) == "current", "only the current step is marked, never a second one")
local one = placed[1].p
local lines = {}
GameTooltip = { SetOwner = function() lines = {} end, AddLine = function(_, t) lines[#lines + 1] = t end, Show = function() end, Hide = function() end }
local enter = one.GetScript and one:GetScript("OnEnter")
if enter then enter(one) end
check(lines[1] == "Your current step" and lines[2] == "Here", "hovering the marker says what it is and names the step")
check(draw(step(nil, "No place"), step(1413, "There")) == "", "a current step with no place draws nothing")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
