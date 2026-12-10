-- CompletionRoute :: tools/pets/dump_spiders.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Lists the creatures named Spider in Questie's Forever NPC data (data only; no text is copied beyond the names the
-- generator reads): id, name, minimum level, maximum level, rank.  Run from the repo root:
--   lua tools/pets/dump_spiders.lua tools/db2/questie/foreverNpcDB.lua tools/db2/questie/spiders.tsv
local QuestieDB = {}
QuestieLoader = { ImportModule = function() return QuestieDB end }
dofile(arg[1])
local data = load(QuestieDB.npcData)()
local out = assert(io.open(arg[2], "w"))
out:write("id\tname\tminLevel\tmaxLevel\trank\n")
for id, n in pairs(data) do
    local name = n[1] or ""
    if name:lower():find("spider", 1, true) then
        out:write(table.concat({ id, name, n[4] or "", n[5] or "", n[6] or "" }, "\t"), "\n")
    end
end
out:close()
