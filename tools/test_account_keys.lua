-- CompletionRoute :: tools/test_account_keys.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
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
local SURNAME, NAME, REALM = nil, "Mira", ""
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
t("no surname: key is Name-Realm", A.MakeKey() == "Mira-", A.MakeKey())
SURNAME = "Stone"
t("surname: key is Name Surname-Realm", A.MakeKey() == "Mira Stone-", A.MakeKey())

-- a shared old record (the other addons saw several "Mira <surname>" on this realm): stays, marked shared
local db = NS.db.global
db.chars = { ["Mira-"] = { name = "Mira", surname = "Two", quests = { [7] = true, [788] = true, [747] = true }, stepDone = { g = { k = true } } } }
db.external = { att = {
    a = { name = "Mira Stone", realm = "", quests = { [747] = true } },
    b = { name = "Mira Two", realm = "", quests = { [7] = true } },
    c = { name = "Mira Three", realm = "CAMWOW", quests = {} } }, datastore = {} }
t("namesakes counts first-name twins on this realm only", A.Namesakes("Mira", "") == 2, A.Namesakes("Mira", ""))
NS.db.char.done = { g = { true } }       -- the character file holds the shared record's old marks
A.Init()
t("shared: this character gets its own record", A.key == "Mira Stone-" and A.me == db.chars["Mira Stone-"])
t("shared: the old record stays, marked shared", db.chars["Mira-"] and db.chars["Mira-"].shared == true)
t("shared: the new record starts with no foreign quests or ticks",
    next(A.me.quests) == nil and next(A.me.stepDone) == nil and next(A.me.done) == nil)
t("shared: the old record is labelled as shared", A.DisplayName(db.chars["Mira-"]):find("shared") ~= nil, A.DisplayName(db.chars["Mira-"]))
t("the new record shows its surname", A.DisplayName(A.me) == "Mira Stone")
-- logging in again changes nothing
A.Init()
t("second login: same record, old one untouched", A.me == db.chars["Mira-"] and false or (A.me == db.chars["Mira Stone-"] and db.chars["Mira-"].shared))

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
