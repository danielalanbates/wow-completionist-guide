-- Completionist's Guide :: tools/replay_char.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Offline replay of ONE character's login on the Quests category route, with the real WoW Forever data: what the
-- add-on shows first, given a quest log and completed quests.  No client is started.
--   luajit tools/replay_char.lua --log 754,761:complete --done 748,750 [--level 7.3] [--at 1412,47.5,62.7]
--        [--race Tauren] [--class HUNTER] [--faction Horde] [--batch] [--spec file.lua]
--        [--sv CompletionRoute.lua] [--charsv char/CompletionRoute.lua] [--name Mira --surname Stone]
-- --sv / --charsv: copies of the account and character SavedVariables (never commit them: they hold names).
-- --spec: a Lua file returning { log = { [qid] = "log"|"complete" }, done = { qid, ... }, level =, map =, x =, y = }
-- Run from the repo root; the generated data (Guides/Imported_*, Data/*) must be present.
local function arglist(s) local out = {} for p in (s or ""):gmatch("[^,]+") do out[#out + 1] = p end return out end
local O = { log = {}, done = {}, level = 7.3, map = 1412, x = 47.5, y = 62.7, race = "Tauren", class = "HUNTER", faction = "Horde" }
local i = 1
while i <= #arg do
    local a, v = arg[i], arg[i + 1]
    if a == "--log" then for _, p in ipairs(arglist(v)) do local q, st = p:match("^(%d+):?(%a*)$") O.log[tonumber(q)] = st ~= "" and st or "log" end i = i + 1
    elseif a == "--done" then for _, p in ipairs(arglist(v)) do O.done[#O.done + 1] = tonumber(p) end i = i + 1
    elseif a == "--level" then O.level = tonumber(v) i = i + 1
    elseif a == "--at" then local p = arglist(v) O.map, O.x, O.y = tonumber(p[1]), tonumber(p[2]), tonumber(p[3]) i = i + 1
    elseif a == "--race" then O.race = v i = i + 1
    elseif a == "--class" then O.class = v i = i + 1
    elseif a == "--faction" then O.faction = v i = i + 1
    elseif a == "--batch" then O.batch = true
    elseif a == "--no-route" then O.noRoute = true
    elseif a == "--home" then O.home = v i = i + 1
    elseif a == "--sv" then O.sv = v i = i + 1
    elseif a == "--charsv" then O.charsv = v i = i + 1
    elseif a == "--name" then O.name = v i = i + 1
    elseif a == "--surname" then O.surname = v i = i + 1
    elseif a == "--have" then O.have = {} for id in v:gmatch("%d+") do O.have[tonumber(id)] = true end i = i + 1
    elseif a == "--spec" then for k, x in pairs(dofile(v)) do O[k] = x end i = i + 1
    else error("replay_char: unknown argument " .. a) end
    i = i + 1
end
local DONE = {} for _, q in ipairs(O.done) do DONE[q] = true end
local LOG = O.log

STUB_MAPS = dofile("tools/maps_forever.lua")
dofile("tools/stubs.lua")
function GetBuildInfo() return "1.60.1", "0", "2026", 16001 end
function UnitFactionGroup() return O.faction end
function UnitClass() return O.class, O.class end
function UnitRace() return O.race, O.race end
function UnitLevel() return math.floor(O.level) end
function UnitXP() return math.floor((O.level % 1) * 1000) end
function UnitXPMax() return 1000 end
function GetBindLocation() return O.home or "Bloodhoof Village" end
if O.name then function UnitName() return O.name end function GetRealmName() return "" end end
if O.surname then function UnitNameUnmodified() return O.name, O.surname end end
C_QuestLog.IsQuestFlaggedCompleted = function(q) return DONE[q] == true end
C_QuestLog.GetAllCompletedQuestIDs = function() local o = {} for q in pairs(DONE) do o[#o + 1] = q end return o end
C_QuestLog.IsOnQuest = function(q) return LOG[q] ~= nil end
C_QuestLog.GetLogIndexForQuestID = function(q) return LOG[q] and 1 or nil end
C_QuestLog.IsComplete = function(q) return LOG[q] == "complete" end
C_QuestLog.GetQuestObjectives = function(q)
    if not LOG[q] then return {} end
    local done = LOG[q] == "complete"
    return { { finished = done, numFulfilled = done and 1 or 0, numRequired = 1 } }
end
C_QuestLog.GetTitleForQuestID = function() return nil end
local function logList() local o = {} for q in pairs(LOG) do o[#o + 1] = q end table.sort(o) return o end
C_QuestLog.GetNumQuestLogEntries = function() return #logList() end
C_QuestLog.GetInfo = function(i) local q = logList()[i] return q and { questID = q, isHeader = false, isHidden = false } end

PLAYER = { map = O.map, x = O.x / 100, y = O.y / 100 }
PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(PLAYER.x, PLAYER.y, PLAYER.map)

if O.have then
    local count = C_Item.GetItemCount
    C_Item.GetItemCount = function(id) return O.have[id] and 1 or count(id) end
end

local ADDON, NS = "CompletionRoute", {}
local toc = assert(io.open("CompletionRoute/CompletionRoute_Forever.toc"))
for line in toc:lines() do
    local path = line:gsub("\r", ""):gsub("\\", "/")
    local skip = path == "" or path:match("^#") or path:match("%.xml$") or path:match("^Libs/") or path:match("^UI/")
        or path:match("^Core/BugReport") or path:match("^Core/Sweep") or path:match("^Core/Slash") or path:match("^Adapters/")
    if not skip then assert(loadfile("CompletionRoute/" .. path))(ADDON, NS) end
end
toc:close()
CompletionRouteDB, CompletionRouteCharDB = nil, nil
if O.sv then dofile(O.sv) end
if O.charsv then dofile(O.charsv) end
for _, h in ipairs(NS.wowHandlers.ADDON_LOADED) do h("ADDON_LOADED", "CompletionRoute") end
NS.Print = function(_, m) print("  [addon] " .. tostring(m)) end
NS.Debug = function() end
NS.Error = function(_, m) print("  [error] " .. tostring(m)) end
if O.batch ~= nil or not O.sv then NS.db.profile.autoBatch = O.batch and true or false end
if NS.Account and NS.Account.Init and not NS.Account.me then NS.Account.Init() end
NS.TravelGraph.Build()

local A, P, G = NS.Auto, NS.Progress, NS.Guide
local function show(label)
    print(label)
    if not P.current then print("  (nothing to do)") return end
    for i, s in ipairs(P.Upcoming(6)) do
        local c = s.coords and s.coords[1]
        print(("  %d. %s %s [quest %s]%s%s"):format(i, s.action, s.title or "?", s.qid and s.qid[1] or "-",
            c and (" at %.1f,%.1f map %s"):format(c.x * 100, c.y * 100, tostring(s.zone)) or " (no point)",
            s.pre and (" needs " .. table.concat(s.pre, ",")) or ""))
    end
end
local R = { NS = NS, LOG = LOG, DONE = DONE, show = show }
if not O.noRoute then
    A.Start("quests")
    show("FIRST STEP on login:")
end
return R
