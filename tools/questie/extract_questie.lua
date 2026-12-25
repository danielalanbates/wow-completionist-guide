-- CompletionRoute :: tools/questie/extract_questie.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE).
-- https://batesai.org  help@batesai.org
--
-- Read one expansion of the GPLv3 community quest database (github.com/Questie/QuestieDB: data/<Exp>/*DB.lua,
-- src/corrections/<Exp>/*Fixes.lua, support/Zones) and print the facts the guides need as tab-separated rows:
--   rel  <quest> <start|end> <c|g> <entry> <via item or 0>     quest givers / enders (an item-started quest: the item's
--                                                             drop sources, with the item in the last column)
--   obj  <quest> <idx> <c|g|t> <entry> <via item or 0>       objective targets in Blizzard order creature, object,
--                                                             item (its drop sources), kill credit; t = explore area
--   spawn <c|g|t> <entry> <uiMap> <x> <y>                    spawn / area points, already zone % on that uiMap
-- Only ids and coordinates (facts) are read; no text.  Needs Lua 5.4+ (the data literals exceed LuaJIT's constant
-- limit).  Usage: lua tools/questie/extract_questie.lua QUESTIEDB_DIR EXP OUT.tsv
--   EXP: Classic | TBC | Wotlk | Cata | MoP | Forever
local dir, exp, out = arg[1], arg[2], arg[3]
assert(dir and exp and out, "usage: lua extract_questie.lua QUESTIEDB_DIR EXP OUT.tsv")

-- a permissive stand-in for every module the correction files touch that is not data (Phasing, l10n, icons...)
local magic
local mt = {}
mt.__index = function() return magic end
mt.__call = function() return magic end
for _, op in ipairs({"__add", "__sub", "__mul", "__div", "__mod", "__unm", "__concat", "__band", "__bor", "__bxor",
                     "__shl", "__shr", "__bnot", "__idiv", "__pow"}) do
    mt[op] = function() return 0 end
end
mt.__newindex = function() end
magic = setmetatable({}, mt)

local Enum = {}
local modules = {}
local function module(name)
    if not modules[name] then
        modules[name] = setmetatable({}, {__index = function(t, k)
            local v = setmetatable({}, mt)      -- spellObjectiveFirst[...] = true and similar side tables
            rawset(t, k, v)
            return v
        end, __call = function() return magic end})
    end
    return modules[name]
end
local QuestieLoader = {}
function QuestieLoader:ImportModule(n) return module(n) end
function QuestieLoader:CreateModule(n) return module(n) end

local env = setmetatable({QuestieLoader = QuestieLoader, Questie = magic, UnitFactionGroup = function() return "Alliance" end,
                          bit = {band = function(a, b) return a & b end, bor = function(a, b) return a | b end}},
                         {__index = function(_, k) local g = _G[k]; if g ~= nil then return g end; return magic end})

local function run(path, ...)
    local f = io.open(path, "rb")
    if not f then return false, "missing" end
    local src = f:read("a"); f:close()
    local chunk, err = load(src, "@" .. path, "t", env)
    if not chunk then return false, err end
    return pcall(chunk, ...)
end

-- enums (zoneIDs ...) used by the correction files
local lib = {Enum = Enum}
for _, e in ipairs({"constants", "expansions", "factions", "icons", "items", "npcs", "phases", "professions", "quests",
                    "waypoints", "zones"}) do
    local ok, err = run(dir .. "/src/corrections/enum/" .. e .. ".lua", "QuestieDB", lib)
    if not ok then io.stderr:write("enum " .. e .. ": " .. tostring(err) .. "\n") end
end
Enum = lib.Enum
assert(Enum.zoneIDs, "zone enum missing")
module("ZoneDB").zoneIDs = Enum.zoneIDs
-- the correction files take profession, specialization and quest-sort ids from these modules; without them every
-- requirement they write reads as nothing
local prof = module("QuestieProfessions")
prof.professionKeys, prof.specializationKeys, prof.rankNames = Enum.professionKeys, Enum.specializationKeys, Enum.rankNames
assert(Enum.specializationKeys and Enum.specializationKeys.ENGINEERING_GOBLIN, "profession enum missing")
module("QuestieDB").sortKeys = Enum.sortKeys

-- data
local Q = module("QuestieDB")
local lower = {Classic = "classic", TBC = "tbc", Wotlk = "wotlk", Cata = "cata", MoP = "mop", Forever = "forever"}
local data = {}
for _, kind in ipairs({"Quest", "Npc", "Object", "Item"}) do
    local ok, err = run(string.format("%s/data/%s/%s%sDB.lua", dir, exp, lower[exp], kind))
    assert(ok, err)
    local key = kind:sub(1, 1):lower() .. kind:sub(2)
    data[key] = assert(load(Q[key .. "Data"]))()
    Q[key .. "Data"] = nil
    collectgarbage()
end
local qk, nk, ok_, ik = Q.questKeys, Q.npcKeys, Q.objectKeys, Q.itemKeys
-- table operations: <field>_add / <field>_remove merge into / remove from the field instead of replacing it
for _, keys in ipairs({qk, nk, ok_, ik}) do
    setmetatable(keys, {__index = function(t, k)
        local base, op = tostring(k):match("^(.-)_(%a+)$")
        if base and rawget(t, base) and (op == "add" or op == "remove") then return op .. ":" .. rawget(t, base) end
        return magic
    end})
end
module("ZoneDB").zoneIDs = Enum.zoneIDs
local function same(a, b)
    if type(a) ~= "table" or type(b) ~= "table" then return a == b end
    return a[1] == b[1] and a[2] == b[2]
end
local function merge(dst, v, add)
    dst = type(dst) == "table" and dst or {}
    if type(v) ~= "table" then return dst end
    for k, x in pairs(v) do
        if type(k) == "number" and k >= 1 and k <= #v and type(x) ~= "table" then
            -- array element (scalar): append or drop
            if add then dst[#dst + 1] = x else for i = #dst, 1, -1 do if dst[i] == x then table.remove(dst, i) end end end
        elseif type(x) == "table" and type(x[1]) == "number" and type(x[2]) == "number" and k <= #v then
            if add then dst[#dst + 1] = x else for i = #dst, 1, -1 do if same(dst[i], x) then table.remove(dst, i) end end end
        else
            dst[k] = merge(dst[k], x, add)
        end
    end
    return dst
end

-- corrections, oldest expansion first (a later one wins), whole-field replacement as the client does
local chain = {Classic = {"Era"}, TBC = {"Era", "Tbc"}, Wotlk = {"Era", "Tbc", "Wotlk"}, Cata = {"Era", "Tbc", "Wotlk", "Cata"},
               MoP = {"Era", "Tbc", "Wotlk", "Cata", "MoP"}, Forever = {"Forever/legacy", "Forever/generated", "Forever/traces", "Forever"}}
-- generated: the version's new content; traces: what players' logs show about it (quest objectives, where creatures
-- and objects are).  Same order as the database's own loader (src/config.lua).  The inferred quest relations
-- (foreverQuestRelationTraces.lua) are left out: a wrong one would hide a quest.
local prefix = {Era = "classic", Tbc = "tbc", Wotlk = "wotlk", Cata = "cata", MoP = "mop", Forever = "forever",
                ["Forever/legacy"] = "classic", ["Forever/generated"] = "forever"}
local applied, failed = 0, {}
for _, c in ipairs(chain[exp]) do
    for _, what in ipairs({{"Quest", data.quest}, {"NPC", data.npc}, {"Object", data.object}, {"Item", data.item}}) do
        local kind = what[1] == "NPC" and "Npc" or what[1]
        local path
        if c == "Forever/generated" then
            path = string.format("%s/src/corrections/%s/foreverBase%s.lua", dir, c, kind)
        elseif c == "Forever/traces" then
            path = string.format("%s/src/corrections/%s/forever%sTraces.lua", dir, c, kind)
        else
            path = string.format("%s/src/corrections/%s/%s%sFixes.lua", dir, c, prefix[c], what[1])
        end
        local before = {}
        for k in pairs(modules) do before[k] = true end
        local ok, err = run(path)
        if not ok then
            if err ~= "missing" then failed[#failed + 1] = path:match("corrections/(.*)") .. ": " .. tostring(err) end
        else
            for name, m in pairs(modules) do
                local load_ = not before[name] and rawget(m, "Load")
                if type(load_) == "function" then
                    local ok2, fixes = pcall(load_, m)
                    if ok2 and type(fixes) == "table" then
                        for id, fields in pairs(fixes) do
                            if type(id) == "number" and type(fields) == "table" then
                                local row = what[2][id]
                                if not row then row = {}; what[2][id] = row end
                                for f, v in pairs(fields) do
                                    if type(f) == "number" then
                                        row[f] = v; applied = applied + 1
                                    elseif type(f) == "string" then
                                        local op, idx = f:match("^(%a+):(%d+)$")
                                        if op then row[tonumber(idx)] = merge(row[tonumber(idx)], v, op == "add"); applied = applied + 1 end
                                    end
                                end
                            end
                        end
                    elseif not ok2 then
                        failed[#failed + 1] = path:match("corrections/(.*)") .. " Load: " .. tostring(fixes)
                    end
                end
            end
        end
    end
end

-- zones: areaId -> uiMap (base table + override, Questie's own lookup)
local zdir = exp == "Forever" and "/support/Forever/Zones/" or (exp == "MoP" and "/support/Zones/MoP/" or "/support/Zones/")
local Z = module("ZoneDB")
Z.private = {}
assert(run(dir .. zdir .. "areaIdToUiMapId.lua"))
local a2u = assert(load(Z.private.areaIdToUiMapId))()
for a, u in pairs(assert(load(Z.private.areaIdToUiMapIdOverride))()) do a2u[a] = u end

local fh = assert(io.open(out, "w"))
local function w(...) fh:write(table.concat({...}, "\t"), "\n") end
local nspawn, nskip = 0, 0
local function spawns(kind, entry, sp)
    if type(sp) ~= "table" then return end
    for area, pts in pairs(sp) do
        local u = type(area) == "number" and a2u[area]
        if u and u > 0 and type(pts) == "table" then
            for _, p in ipairs(pts) do
                if type(p) == "table" and type(p[1]) == "number" and type(p[2]) == "number" and p[1] >= 0 and p[2] >= 0 then
                    w("spawn", kind, entry, u, string.format("%.2f", p[1]), string.format("%.2f", p[2]))
                    nspawn = nspawn + 1
                end
            end
        else
            nskip = nskip + 1
        end
    end
end
for id, r in pairs(data.npc) do spawns("c", id, r[nk.spawns]) end
-- rare <npc>: creatures that are only sometimes there (rank 2 rare elite, 4 rare)
for id, r in pairs(data.npc) do if r[nk.rank] == 2 or r[nk.rank] == 4 then w("rare", id) end end
for id, r in pairs(data.object) do spawns("g", id, r[ok_.spawns]) end

local function list(t) return type(t) == "table" and t or {} end
local function isEliteNpc(id)
    local n = id and data.npc[id]
    local rk = n and tonumber(n[nk.rank]) or 0
    return rk == 1 or rk == 2 or rk == 3
end
local function npcSpawnsCount(sp)
    local c = 0
    if type(sp) == "table" then for _, pts in pairs(sp) do if type(pts) == "table" then c = c + #pts end end end
    return c
end
local function mobMaxLevel(r, ob)
    local ql = tonumber(r[qk.questLevel]) or 0
    if ql <= 0 or type(ob) ~= "table" then return nil end
    local worst = nil
    local function need(ml) worst = worst and math.max(worst, ml) or ml end
    for _, x in ipairs(list(ob[1])) do
        local n = type(x) == "table" and x[1] and data.npc[x[1]]
        local ml = n and tonumber(n[nk.maxLevel]) or 0
        if ml > 0 and ml >= ql - 8 and ml <= ql + 8 then need(ml) end
    end
    for _, x in ipairs(list(ob[3])) do
        local it = type(x) == "table" and x[1] and data.item[x[1]]
        if it and it[ik.class] == 12 and #list(it[ik.objectDrops]) == 0 and #list(it[ik.vendors]) == 0 then
            -- a dropped item: the highest of its common sources (a quarter of the most common one's spawns or more),
            -- which stand in the same camps and are fought on the way
            local found, most = {}, 0
            for _, nid in ipairs(list(it[ik.npcDrops])) do
                local n = data.npc[nid]
                local ml = n and tonumber(n[nk.maxLevel]) or 0
                local rk = n and tonumber(n[nk.rank]) or 0
                if ml > 0 and rk == 0 and ml >= ql - 6 and ml <= ql + 6 then
                    local sc = npcSpawnsCount(n[nk.spawns])
                    if sc > 0 then
                        found[#found + 1] = { ml = ml, sc = sc }
                        most = math.max(most, sc)
                    end
                end
            end
            for _, f in ipairs(found) do if f.sc * 4 >= most then need(f.ml) end end
        end
    end
    return worst
end
local function allEliteNpcs(ids)
    if type(ids) ~= "table" or #ids == 0 then return false end
    for _, nid in ipairs(ids) do if not isEliteNpc(nid) then return false end end
    return true
end
local function itemFromElites(item)
    local it = item and data.item[item]
    return it and allEliteNpcs(list(it[ik.npcDrops]))
end
local function drops(q, role, idx, item)
    local it = data.item[item]
    if not it then return end
    for _, n in ipairs(list(it[ik.npcDrops])) do
        if role then w("rel", q, role, "c", n, item) else w("obj", q, idx, "c", n, item) end
    end
    for _, o in ipairs(list(it[ik.objectDrops])) do
        if role then w("rel", q, role, "g", o, item) else w("obj", q, idx, "g", o, item) end
    end
end
local nq = 0
for q, r in pairs(data.quest) do
    nq = nq + 1
    local s, e = list(r[qk.startedBy]), list(r[qk.finishedBy])
    for _, n in ipairs(list(s[1])) do w("rel", q, "start", "c", n, 0) end
    for _, o in ipairs(list(s[2])) do w("rel", q, "start", "g", o, 0) end
    for _, i in ipairs(list(s[3])) do drops(q, "start", nil, i) end
    for _, n in ipairs(list(e[1])) do w("rel", q, "end", "c", n, 0) end
    for _, o in ipairs(list(e[2])) do w("rel", q, "end", "g", o, 0) end
    local ob, idx = list(r[qk.objectives]), 0
    for _, x in ipairs(list(ob[1])) do if type(x) == "table" and x[1] then w("obj", q, idx, "c", x[1], 0) end; idx = idx + 1 end
    for _, x in ipairs(list(ob[2])) do if type(x) == "table" and x[1] then w("obj", q, idx, "g", x[1], 0) end; idx = idx + 1 end
    for _, x in ipairs(list(ob[3])) do if type(x) == "table" and x[1] then drops(q, nil, idx, x[1]) end; idx = idx + 1 end
    for _, x in ipairs(list(ob[5])) do
        if type(x) == "table" then
            for _, n in ipairs(list(x[1])) do w("obj", q, idx, "c", n, 0) end
            if x[2] then w("obj", q, idx, "c", x[2], 0) end
        end
        idx = idx + 1
    end
    -- lead-ins and either-or quests (owner, 2026-12-03: sent to The Hunter's Path after the taming quests were done):
    -- gone <quest> <other> = once <other> is in the log or done, <quest> is no longer offered
    local closers = { r[qk.nextQuestInChain], r[qk.breadcrumbForQuestId] }
    for _, other in ipairs(list(r[qk.exclusiveTo])) do closers[#closers + 1] = other end
    for k = 1, #closers + 2 do
        local other = tonumber(closers[k])
        if other and other > 0 and other ~= q then w("gone", q, other) end
    end
    -- who may take it at all: req <quest> <skill line or 0> <skill value> <specialization spell or 0> <quest sort or 0>
    local rs, sp, so = r[qk.requiredSkill], r[qk.requiredSpecialization], r[qk.zoneOrSort]
    local skill = type(rs) == "table" and tonumber(rs[1]) or 0
    local value = type(rs) == "table" and tonumber(rs[2]) or 0
    sp = tonumber(sp) or 0
    so = (tonumber(so) or 0) < 0 and tonumber(so) or 0
    if skill > 0 or sp > 0 or so < 0 then w("req", q, skill, value, sp, so) end
    -- levels: lvl <quest> <required level> <quest level> <quest sort or 0>
    local rl, ql = tonumber(r[qk.requiredLevel]) or 0, tonumber(r[qk.questLevel]) or 0
    if rl > 0 or ql > 0 or so < 0 then w("lvl", q, rl, ql, so) end
    local ml = mobMaxLevel(r, ob)
    if ml then w("mobmax", q, ml) end
    -- repeatable / daily / weekly / monthly quests (specialFlags bit 0 or questFlags DAILY/WEEKLY/MONTHLY)
    local qf, sf = tonumber(r[qk.questFlags]) or 0, tonumber(r[qk.specialFlags]) or 0
    if (sf & 1) ~= 0 or (qf & (4096 | 32768 | 65536)) ~= 0 then w("repeat", q) end
    -- group / elite quests: Raid flag (64), or objective/source/starter NPCs whose rank is Elite (1), Rare Elite (2) or Boss (3)
    local isGroup = (qf & 64) ~= 0
    if not isGroup then
        for _, x in ipairs(list(ob[1])) do if type(x) == "table" and isEliteNpc(x[1]) then isGroup = true break end end
    end
    if not isGroup then
        for _, x in ipairs(list(ob[3])) do if type(x) == "table" and itemFromElites(x[1]) then isGroup = true break end end
    end
    if not isGroup then
        for _, x in ipairs(list(ob[5])) do if type(x) == "table" and allEliteNpcs(list(x[1])) then isGroup = true break end end
    end
    if not isGroup then
        for _, i in ipairs(list(r[qk.requiredSourceItems])) do if itemFromElites(i) then isGroup = true break end end
    end
    if not isGroup then
        for _, i in ipairs(list(s[3])) do if itemFromElites(i) then isGroup = true break end end
    end
    if isGroup then w("group", q) end
    -- two-step quests (owner, 2026-12-03: "get an item, then do something with it"): items needed but not objectives.
    -- part <quest> <item>; psrc <quest> <item> <c|g> <entry> = where that item comes from
    for _, i in ipairs(list(r[qk.requiredSourceItems])) do
        if type(i) == "number" then
            w("part", q, i)
            local it = data.item[i]
            if it then
                for _, n in ipairs(list(it[ik.npcDrops])) do w("psrc", q, i, "c", n) end
                for _, o in ipairs(list(it[ik.objectDrops])) do w("psrc", q, i, "g", o) end
                -- bought from a vendor (kind v: a creature that sells it)
                for _, n in ipairs(list(it[ik.vendors])) do w("psrc", q, i, "v", n) end
            end
        end
    end
    local te = r[qk.triggerEnd]
    if type(te) == "table" and type(te[2]) == "table" then
        w("obj", q, idx, "t", q, 0)
        spawns("t", q, te[2])
    end
end
fh:close()
io.stderr:write(string.format("%s: %d quests, %d spawn points (%d areas without a uiMap), %d correction fields, %d correction files failed\n",
    exp, nq, nspawn, nskip, applied, #failed))
for _, f in ipairs(failed) do io.stderr:write("  " .. f .. "\n") end
