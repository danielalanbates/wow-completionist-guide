-- Offline test of Core/External.lua (other addons' quest history as a separate database), 2026-11-29.
-- Run from the repo root: luajit -joff tools/test_external.lua [path to a WTF/Account/<acct>/SavedVariables dir]
-- Copyright (c) 2026 Daniel Bates / Bates LLC. All rights reserved. help@batesai.org · https://batesai.org
local fails, checks = 0, 0
local function check(ok, what, d) checks = checks + 1 if not ok then fails = fails + 1 print("FAIL " .. what .. (d and ("  :: " .. tostring(d)) or "")) end end
local handlers = {}
local NS = { db = { global = { chars = {} }, profile = { scope = "account" } } }
function NS:On(ev, fn) handlers[ev] = fn end
function NS:Print(s) print("  | " .. s) end
NS.Account = { me = { realm = "R1", quests = {} }, key = "Me-R1", ClearCompletionCaches = function() end,
               Scope = function() return NS.db.profile.scope end, GameType = function() return "era" end }
date = os.date
assert(loadfile("CompletionRoute/Core/External.lua"))("CompletionRoute", NS)
local X = NS.External

-- bit mapping: DataStore stores qid in word ceil(qid/64), bit qid%64
local hist = { { Quests = { [1] = 2 ^ 1 + 2 ^ 0, [2] = 2 ^ 5 } } }   -- word1 bit1 = q1, bit0 = q64; word2 bit5 = q69
local r = X.ReadDataStore(hist, { Set = { ["Default.R1.Alt"] = 1 } })["Default.R1.Alt"]
check(r and r.quests[1] and r.quests[64] and r.quests[69] and r.count == 3, "datastore bit mapping", r and r.count)
check(r.name == "Alt" and r.realm == "R1", "datastore key parse")
-- precision guard: a word >= 2^53 drops its lowest bits instead of guessing
check(X.BitOf(2 ^ 60, 60) == true and X.BitOf(2 ^ 60, 12) == nil and X.BitOf(2 ^ 60, 13) == false and X.BitOf(5, 2) == true and X.BitOf(5, 1) == false, "bit precision guard")

local att = X.ReadATT({ ["Player-1"] = { name = "Bob", realm = "R2", Quests = { [100] = 1, [200] = 1 } }, junk = 5 })
check(att["Player-1"].count == 2 and att["Player-1"].quests[200], "att read")

-- separate store; scope filter; totals union
_G.ATTCharacterData = { ["Player-1"] = { name = "Bob", realm = "R2", Quests = { [100] = 1, [7] = 1 } } }
_G.DataStore_Quests_History, _G.DataStore_CharacterIDs = hist, { Set = { ["Default.R1.Alt"] = 1 } }
NS.db.global.chars["Me-R1"] = { quests = { [7] = true, [8] = true } }
local res = X.Import()
check(res.att == 1 and res.datastore == 1, "import counts")
check(NS.db.global.external.att["Player-1"] and NS.db.global.chars["Player-1"] == nil, "imported kept apart from own records")
check(#X.Records("account") == 2 and #X.Records("char") == 0 and #X.Records("realm") == 1, "scope filter")
local t = X.Totals()
check(t.own.quests == 2 and t.sources.att.quests == 2 and t.sources.datastore.quests == 3 and t.all == 6, "totals union", t.all)
NS.db.profile.externalQuests = false
check(#X.Records("account") == 0, "option off")
NS.db.profile.externalQuests = nil
X.Clear()
check(NS.db.global.external == nil and NS.db.global.chars["Me-R1"], "clear leaves own records")

-- real saved files, when given
local dir = arg[1]
if dir then
    _G.ATTCharacterData, _G.DataStore_Quests_History, _G.DataStore_CharacterIDs = nil, nil, nil
    for _, f in ipairs({ "AllTheThings.lua", "DataStore_Quests.lua", "DataStore.lua" }) do
        local fn = loadfile(dir .. "/" .. f) if fn then pcall(fn) end
    end
    local a, d = X.ReadATT(), X.ReadDataStore()
    local na, nd = 0, 0
    for _, v in pairs(a or {}) do na = na + 1 end
    for k, v in pairs(d or {}) do nd = nd + 1 end
    print(("real: ATT %d chars, DataStore %d chars"):format(na, nd))
    -- the two sources should agree on quests for the same character name
    local agree, total = 0, 0
    for _, ar in pairs(a or {}) do
        for _, dr in pairs(d or {}) do
            if dr.name == ar.name and (dr.realm or "") == (ar.realm or "") then
                for q in pairs(dr.quests) do total = total + 1 if ar.quests[q] then agree = agree + 1 end end
            end
        end
    end
    print(("real: DataStore quests also in ATT for the same character: %d / %d"):format(agree, total))
    check(total == 0 or agree / total > 0.9, "sources agree on real data", agree .. "/" .. total)
    X.Import() X.PrintTotals()
end
print(("%d/%d checks passed"):format(checks - fails, checks))
os.exit(fails == 0 and 0 or 1)
