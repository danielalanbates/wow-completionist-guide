-- CompletionRoute :: tools/test_guide_icons.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Every guide in the routes list has its own icon, taken from the client's icon list (Data/GuideIcons.lua), and no
-- two guides share one in a session.  Run from the repo root:  luajit tools/test_guide_icons.lua
arg = { [0] = "driver", "--no-route", "--level", "20", "--race", "NightElf", "--class", "WARRIOR", "--faction", "Alliance", "--at", "1438,50,50" }
local R = dofile("tools/replay_char.lua")
local NS = R.NS
local G = NS.Guide
local fails, n = 0, 0
local function check(ok, what)
    n = n + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end

check(type(NS.GuideIcons) == "table" and #NS.GuideIcons == 4000, "the icon list is loaded (4000 icons)")
local listed = {}
for _, p in ipairs(NS.GuideIcons) do listed[p] = true end
local listedCount = 0 for _ in pairs(listed) do listedCount = listedCount + 1 end
check(listedCount == #NS.GuideIcons, "the icon list has no repeats")

local shown, withIcon, dup, inList, seen = 0, 0, 0, 0, {}
for _, id in ipairs(G.list) do
    local g = G.registry[id]
    if g and not g.empty then
        shown = shown + 1
        if g.icon then
            withIcon = withIcon + 1
            if listed[g.icon] then inList = inList + 1 end
            if seen[g.icon] then dup = dup + 1 end
            seen[g.icon] = true
        end
    end
end
check(shown > 0 and withIcon == shown, ("every guide in the routes list has an icon (%d of %d)"):format(withIcon, shown))
check(dup == 0, "no two guides in the routes list share an icon")
check(inList == withIcon, "every icon is one from the client's list")
check(G.AssignIcon("some:id") ~= nil, "the assignment answers for a new id")

print(("%d checks, %d failed"):format(n, fails))
os.exit(fails == 0 and 0 or 1)
