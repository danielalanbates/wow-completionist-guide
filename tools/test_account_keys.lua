-- CompletionRoute :: tools/test_account_keys.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC. All rights reserved.
-- Licensed under PolyForm Noncommercial 1.0.0 + 10% commercial-revenue rider (see LICENSE). https://batesai.org help@batesai.org
--
-- Offline test of the character key (Core/Account.lua, owner report 2026-11-29): on WoW Forever several characters
-- share a first name on one realm and the realm name can be empty, so "Name-Realm" merged them into one record.
-- With a surname the key is "Name Surname-Realm"; an old shared record stays (marked shared) and each character starts
-- its own; an old record only this character could have written moves to the new key.
-- Run: luajit -joff tools/test_account_keys.lua   (from repo root)
package.path = "./?.lua;" .. package.path
local ADDON, NS = "CompletionRoute", {}
dofile("tools/stubs.lua")
local passed, failed = 0, 0
local function t(name, cond, detail)
    if cond then passed = passed + 1 print("ok   " .. name)
    else failed = failed + 1 print("FAIL " .. name .. (detail ~= nil and (" :: " .. tostring(detail)) or "")) end
end
local SURNAME, NAME, REALM = nil, "Solcus", ""
function UnitName() return NAME end
function GetRealmName() return REALM end
function UnitNameUnmodified() return NAME, SURNAME end
local function load(path) assert(loadfile("CompletionRoute/" .. path))(ADDON, NS) end
for _, f in ipairs({ "Core/Init.lua", "Core/Util.lua", "Core/Account.lua", "Core/External.lua" }) do load(f) end
CompletionRouteDB, CompletionRouteCharDB = nil, nil
for _, h in ipairs(NS.wowHandlers.ADDON_LOADED) do h("ADDON_LOADED", "CompletionRoute") end
NS.Print, NS.Debug = function() end, function() end
local A = NS.Account
NS.player.name, NS.player.realm = NAME, REALM

-- no surname (every client but Forever): the old key
SURNAME = nil
t("no surname: key is Name-Realm", A.MakeKey() == "Solcus-", A.MakeKey())
SURNAME = "Twelve"
t("surname: key is Name Surname-Realm", A.MakeKey() == "Solcus Twelve-", A.MakeKey())

-- a shared old record (the other addons saw several "Solcus <surname>" on this realm): stays, marked shared
local db = NS.db.global
db.chars = { ["Solcus-"] = { name = "Solcus", surname = "Two", quests = { [7] = true, [788] = true, [747] = true }, stepDone = { g = { k = true } } } }
db.external = { att = {
    a = { name = "Solcus Twelve", realm = "", quests = { [747] = true } },
    b = { name = "Solcus Two", realm = "", quests = { [7] = true } },
    c = { name = "Solcus Three", realm = "CAMWOW", quests = {} } }, datastore = {} }
t("namesakes counts first-name twins on this realm only", A.Namesakes("Solcus", "") == 2, A.Namesakes("Solcus", ""))
NS.db.char.done = { g = { true } }       -- the character file holds the shared record's old marks
A.Init()
t("shared: this character gets its own record", A.key == "Solcus Twelve-" and A.me == db.chars["Solcus Twelve-"])
t("shared: the old record stays, marked shared", db.chars["Solcus-"] and db.chars["Solcus-"].shared == true)
t("shared: the new record starts with no foreign quests or ticks",
    next(A.me.quests) == nil and next(A.me.stepDone) == nil and next(A.me.done) == nil)
t("shared: the old record is labelled as shared", A.DisplayName(db.chars["Solcus-"]):find("shared") ~= nil, A.DisplayName(db.chars["Solcus-"]))
t("the new record shows its surname", A.DisplayName(A.me) == "Solcus Twelve")
-- logging in again changes nothing
A.Init()
t("second login: same record, old one untouched", A.me == db.chars["Solcus-"] and false or (A.me == db.chars["Solcus Twelve-"] and db.chars["Solcus-"].shared))

-- the only character with that first name on its realm: its old record moves to the new key (progress kept)
NAME, REALM, SURNAME = "Meln", "Realm", "Ashford"
NS.player.name, NS.player.realm = NAME, REALM
db.chars["Meln-Realm"] = { name = "Meln", quests = { [55] = true }, stepDone = { g = { k = true } }, done = {}, skipped = {} }
db.external.att.d = { name = "Meln Ashford", realm = "Realm", quests = {} }
A.Init()
t("sole owner: the old record moves to the new key", A.key == "Meln Ashford-Realm" and db.chars["Meln-Realm"] == nil
    and A.me.quests[55] and A.me.stepDone.g.k, A.key)

-- nothing imported to tell: kept apart (never merged again)
NAME, REALM, SURNAME = "Zed", "R2", "Doe"
NS.player.name, NS.player.realm = NAME, REALM
db.external = nil
db.chars["Zed-R2"] = { name = "Zed", quests = { [1] = true }, done = {}, skipped = {} }
A.Init()
t("unknown: a fresh record, old one marked shared", A.key == "Zed Doe-R2" and db.chars["Zed-R2"].shared and next(A.me.quests) == nil)

print(("\n%d passed, %d failed"):format(passed, failed))
os.exit(failed == 0 and 0 or 1)
