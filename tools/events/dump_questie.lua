-- CompletionRoute :: tools/events/dump_questie.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Reads the Questie Forever data files (data only, loaded with a stub QuestieLoader) and writes the ids and sources the
-- event generator needs.  No quest or item text is written.
--   lua tools/events/dump_questie.lua tools/db2/questie
-- writes quests.tsv and items.tsv into that folder.
local dir = arg[1] or "tools/db2/questie"

local function load_data(path, key)
    local QuestieDB = {}
    QuestieLoader = { ImportModule = function() return QuestieDB end }
    dofile(path)
    return load(QuestieDB[key])()
end

local function list(t)
    if type(t) ~= "table" then return "" end
    local r = {}
    for _, v in ipairs(t) do
        if type(v) == "table" then v = v[1] end
        if v ~= nil then r[#r + 1] = tostring(v) end
    end
    return table.concat(r, ",")
end

local quests = load_data(dir .. "/foreverQuestDB.lua", "questData")
local out = assert(io.open(dir .. "/quests.tsv", "w"))
out:write("id\tzoneOrSort\tstartCreatures\tstartObjects\tendCreatures\tendObjects\trequiredLevel\tquestLevel\tobjectiveItems\trequiredSourceItems\tspecialFlags\tname\trequiredRaces\tpreQuest\n")
local nq = 0
for id, q in pairs(quests) do
    nq = nq + 1
    local st, en = q[2] or {}, q[3] or {}
    local obj = q[10] or {}
    out:write(table.concat({ id, q[17] or "", list(st[1]), list(st[2]), list(en[1]), list(en[2]),
        q[4] or "", q[5] or "", list(obj[3]), list(q[21]), q[24] or "",
        q[1] or "", q[6] or "", list(q[13]) }, "\t"), "\n")
end
out:close()

local items = load_data(dir .. "/foreverItemDB.lua", "itemData")
out = assert(io.open(dir .. "/items.tsv", "w"))
out:write("id\tnpcDrops\tobjectDrops\tquestRewards\tvendors\n")
local ni = 0
for id, it in pairs(items) do
    ni = ni + 1
    out:write(table.concat({ id, list(it[2]), list(it[3]), list(it[6]), list(it[14]) }, "\t"), "\n")
end
out:close()
print(("quests %d, items %d"):format(nq, ni))
