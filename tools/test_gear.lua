-- CompletionRoute :: tools/test_gear.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
-- Auto equip and quest reward choice (UI/ItemScore.lua, owner 2026-12-03).  Run: luajit tools/test_gear.lua
package.path = "./?.lua;" .. package.path
local ADDON, NS = "CompletionRoute", {}
dofile("tools/stubs.lua")
local LEVEL, CLASS = 20, "HUNTER"
function UnitLevel() return LEVEL end
function UnitClass() return CLASS, CLASS end
local function load(path) assert(loadfile("CompletionRoute/" .. path))(ADDON, NS) end
for _, f in ipairs({ "Core/Init.lua", "Core/Util.lua", "UI/ItemScore.lua" }) do load(f) end
CompletionRouteDB, CompletionRouteCharDB = nil, nil
for _, h in ipairs(NS.wowHandlers.ADDON_LOADED) do h("ADDON_LOADED", "CompletionRoute") end
local said = {}
NS.Print = function(_, m) said[#said + 1] = tostring(m) end
NS.player = NS.player or {}
NS.player.class = CLASS

-- link = { loc, class, sub, ilvl, minLevel, bind, price, quality }
local ITEMS = {
    worn_leather = { "INVTYPE_CHEST", 4, 2, 10 }, leather_up = { "INVTYPE_CHEST", 4, 2, 15, 1, 1, 30 },
    mail_up = { "INVTYPE_CHEST", 4, 3, 25, 1, 1, 90 }, cloth_up = { "INVTYPE_CHEST", 4, 1, 30, 1, 1, 80 },
    leather_boe = { "INVTYPE_CHEST", 4, 2, 40, 1, 2 }, leather_high = { "INVTYPE_CHEST", 4, 2, 50, 35, 1 },
    worn_cloak = { "INVTYPE_CLOAK", 4, 1, 5 }, cloak_up = { "INVTYPE_CLOAK", 4, 1, 12, 1, 1, 10 },
    worn_ring_a = { "INVTYPE_FINGER", 4, 0, 20 }, worn_ring_b = { "INVTYPE_FINGER", 4, 0, 8 }, ring = { "INVTYPE_FINGER", 4, 0, 12, 1, 1, 5 },
    worn_bow = { "INVTYPE_RANGED", 2, 2, 10 }, bow_up = { "INVTYPE_RANGED", 2, 2, 14, 1, 1, 40 }, gun = { "INVTYPE_RANGEDRIGHT", 2, 3, 30, 1, 1, 50 },
    trinket = { "INVTYPE_TRINKET", 4, 0, 60, 1, 1, 70 }, potion = { "", 0, 0, 5, 1, 0, 500 },
    heirloom = { "INVTYPE_SHOULDER", 4, 2, 5, 1, 1, 0, 7 }, shoulder = { "INVTYPE_SHOULDER", 4, 2, 30, 1, 1 },
}
C_Item.GetItemInfo = function(link)
    local i = ITEMS[link]
    if not i then return nil end
    return link, link, i[8] or 2, i[4], i[5] or 1, "x", "y", 1, i[1], 0, i[7] or 0, i[2], i[3], i[6] or 1
end
C_Item.GetItemStats = function() return {} end
local WORN, BAG, BOUND, equipped = {}, {}, {}, {}
GetInventoryItemLink = function(_, slot) return WORN[slot] end
C_Container.GetContainerNumSlots = function(bag) return bag == 0 and #BAG or 0 end
C_Container.GetContainerItemInfo = function(_, slot) local l = BAG[slot] return l and { hyperlink = l, isBound = BOUND[l] or false } end
C_Item.EquipItemByName = function(link, slot) equipped[#equipped + 1] = link .. "@" .. slot end

local passed, failed = 0, 0
local function t(name, cond, detail)
    if cond then passed = passed + 1 print("ok   " .. name)
    else failed = failed + 1 print("FAIL " .. name .. (detail and (" :: " .. tostring(detail)) or "")) end
end
local AE, IS = NS.AutoEquip, NS.ItemScore

t("armor type: a hunter below 40 wears leather", AE.ArmorType() == 2, AE.ArmorType())
LEVEL = 40 t("armor type: a hunter at 40 wears mail", AE.ArmorType() == 3) LEVEL = 20

WORN = { [5] = "worn_leather", [15] = "worn_cloak", [11] = "worn_ring_a", [12] = "worn_ring_b", [18] = "worn_bow", [3] = "heirloom" }
local function up(l, bound) local slot, gain = AE.Upgrade({ link = l, loc = ITEMS[l][1], class = ITEMS[l][2], sub = ITEMS[l][3],
    level = ITEMS[l][4], minLevel = ITEMS[l][5] or 1, bind = ITEMS[l][6] or 1 }, bound ~= false) return slot, gain end
t("upgrade: higher item level of the class's armor", up("leather_up") == 5)
t("upgrade: never another armor type, even with a higher level", up("mail_up") == nil and up("cloth_up") == nil)
t("upgrade: never something that would bind on equip", up("leather_boe", false) == nil and up("leather_boe", true) == 5)
t("upgrade: not above the character's level", up("leather_high") == nil)
t("upgrade: a cloak whatever its cloth", up("cloak_up") == 15)
t("upgrade: a ring replaces the weaker ring", up("ring") == 12)
t("upgrade: a weapon of the same kind only", up("bow_up") == 18 and up("gun") == nil)
t("upgrade: trinkets are left alone", up("trinket") == nil)
t("upgrade: never over an heirloom", up("shoulder") == nil)

BAG = { "mail_up", "leather_up", "potion", "cloak_up", "leather_boe" }
AE.Run()
t("auto equip: the biggest gain first, one at a time", #equipped == 1 and equipped[1] == "cloak_up@15", table.concat(equipped, " "))
AE.Run()
t("auto equip: then the next", equipped[2] == "leather_up@5", table.concat(equipped, " "))
AE.Run()
t("auto equip: nothing else qualifies (mail, bind-on-equip)", #equipped == 2, table.concat(equipped, " "))
t("auto equip: says what it did", said[1] and said[1]:find("Equipped cloak_up", 1, true) ~= nil, said[1])
equipped = {} BAG = { "bow_up" }
NS.db.profile.autoEquip = false
AE.Run() t("auto equip: off means off", #equipped == 0)
NS.db.profile.autoEquip = true
InCombatLockdown = function() return true end
AE.Run() t("auto equip: never in combat", #equipped == 0)
InCombatLockdown = function() return false end
for _, h in ipairs(NS.wowHandlers.MERCHANT_SHOW) do h("MERCHANT_SHOW") end
AE.Run() t("auto equip: not while a vendor is open", #equipped == 0)
for _, h in ipairs(NS.wowHandlers.MERCHANT_CLOSED) do h("MERCHANT_CLOSED") end
AE.Run() t("auto equip: again after it closes", equipped[1] == "bow_up@18", equipped[1])

local function pick(...) local c = {} for _, l in ipairs({ ... }) do c[#c + 1] = { link = l, usable = true } end return IS.PickReward(c) end
local i, how = pick("potion", "leather_up")
t("reward: an upgrade beats a more valuable item", i == 2 and how == "upgrade", tostring(i) .. " " .. tostring(how))
i, how = pick("leather_up", "cloak_up")
t("reward: the bigger item level gain", i == 2 and how == "upgrade", i)
local v
i, how, v = pick("cloth_up", "mail_up", "trinket")
t("reward: no upgrade -> worth the most to a vendor", i == 2 and how == "value" and v == 90, tostring(i) .. " " .. tostring(v))
i, how, v = IS.PickReward({ { link = "mail_up", usable = true, count = 1 }, { link = "ring", usable = false, count = 30 } })
t("reward: vendor value counts the stack, and an unusable item can be the valuable one", i == 2 and v == 150, v)
t("reward: unknown item -> wait", pick("leather_up", "nosuch") == nil)

-- WoW Forever: equal item levels are common; the better stats win, equal stats do not (owner, 2026-12-03: "still not
-- auto equipping")
ITEMS.worn_gun = { "INVTYPE_RANGEDRIGHT", 2, 3, 4 }
ITEMS.better_gun = { "INVTYPE_RANGEDRIGHT", 2, 3, 4, 1, 1 }
ITEMS.same_gun = { "INVTYPE_RANGEDRIGHT", 2, 3, 4, 1, 1 }
C_Item.GetItemStats = function(link) return ({ worn_gun = { ITEM_MOD_DAMAGE_PER_SECOND_SHORT = 3 }, better_gun = { ITEM_MOD_DAMAGE_PER_SECOND_SHORT = 4 }, same_gun = { ITEM_MOD_DAMAGE_PER_SECOND_SHORT = 3 } })[link] or {} end
WORN = { [18] = "worn_gun" }
local slot, gain = AE.Upgrade({ link = "better_gun", loc = "INVTYPE_RANGEDRIGHT", class = 2, sub = 3, level = 4, bind = 1 }, true)
t("tie: same item level, better damage -> an upgrade", slot == 18 and gain < 1, tostring(slot) .. " " .. tostring(gain))
local no, why = AE.Upgrade({ link = "same_gun", loc = "INVTYPE_RANGEDRIGHT", class = 2, sub = 3, level = 4, bind = 1 }, true)
t("tie: equal stats stay", no == nil and why:find("stats as good", 1, true) ~= nil, why)
BAG, equipped, said = { "better_gun" }, {}, {}
AE.Run() t("tie: auto equip does it and says why", equipped[1] == "better_gun@18" and said[1]:find("better stats", 1, true) ~= nil, said[1])
AE.Run() t("tie: not asked again right away", #equipped == 1)
local gt = GetTime
GetTime = function() return 1000 end
AE.Run() t("a failed equip is tried again later", #equipped == 2)
GetTime = gt
BAG = { "mail_up", "leather_boe" }
local lines = AE.Report()
t("why: says why each piece is not worn", lines[1]:find("not your armor type", 1, true) and lines[2]:find("bind", 1, true), table.concat(lines, " | "))
t("why: kept for reading offline", NS.db.char.equipWhy and #NS.db.char.equipWhy.lines == 2)

-- bind on equip: an option, off by default; green bound without asking, rare left to the player
local function piece(q, bind) return { link = "better_gun", loc = "INVTYPE_RANGEDRIGHT", class = 2, sub = 3, level = 9, bind = bind or 2, quality = q } end
WORN = { [18] = "worn_gun" }
NS.db.profile.autoEquipBoE = nil
local off, offWhy = AE.Upgrade(piece(2), false)
t("boe: off by default", off == nil and offWhy:find("bind on equip", 1, true) ~= nil, offWhy)
NS.db.profile.autoEquipBoE = true
t("boe: included when ticked", AE.Upgrade(piece(2), false) == 18)
t("boe: bind on use is still left alone", AE.Upgrade(piece(2, 3), false) == nil)
local confirmed = {}
EquipPendingItem = function(slot) confirmed[#confirmed + 1] = slot end
t("boe: nothing is confirmed that was not asked for here", AE.ConfirmBind(18) == false and #confirmed == 0)
ITEMS.green_boe = { "INVTYPE_CLOAK", 4, 1, 40, 1, 2 }
ITEMS.rare_boe = { "INVTYPE_CLOAK", 4, 1, 40, 1, 2 }
local gi = C_Item.GetItemInfo
C_Item.GetItemInfo = function(link)
    local r = { gi(link) }
    if link == "green_boe" then r[3] = 2 elseif link == "rare_boe" then r[3] = 3 end
    return unpack(r, 1, 14)
end
WORN, BAG, equipped, said, confirmed = {}, { "green_boe" }, {}, {}, {}
AE.Run()
t("boe: a green one is equipped and says it binds", equipped[1] == "green_boe@15" and said[1]:find("binding", 1, true) ~= nil, said[1])
t("boe: its question is answered", AE.ConfirmBind(15) == true and confirmed[1] == 15)
t("boe: only once", AE.ConfirmBind(15) == false)
AE.Run() t("boe: a binding piece is not asked for again", #equipped == 1)
BAG, said, confirmed = { "rare_boe" }, {}, {}
AE.Run()
t("boe: a rare one is left to the player to confirm", AE.ConfirmBind(15) == false and #confirmed == 0 and said[1]:find("asking you", 1, true) ~= nil, said[1])
C_Item.GetItemInfo, NS.db.profile.autoEquipBoE = gi, nil

-- class benefits & grey (poor) quality: hunter keeps +Agility knife over higher-ilvl/DPS grey or no-stat knife
ITEMS.agi_knife = { "INVTYPE_WEAPON", 2, 15, 12, 1, 1, 20, 2 }     -- green ilvl 12, +2 Agi, 3.0 DPS
ITEMS.grey_knife = { "INVTYPE_WEAPON", 2, 15, 16, 1, 1, 5, 0 }     -- grey ilvl 16, 4.5 DPS, 0 stats
ITEMS.white_knife = { "INVTYPE_WEAPON", 2, 15, 16, 1, 1, 15, 1 }   -- white ilvl 16, 4.5 DPS, 0 stats
ITEMS.agi_chest = { "INVTYPE_CHEST", 4, 2, 12, 1, 1, 20, 2 }       -- green ilvl 12, +2 Agi, 30 Armor
ITEMS.white_chest = { "INVTYPE_CHEST", 4, 2, 18, 1, 1, 15, 1 }     -- white ilvl 18, 75 Armor, 0 bonus stats
local STATS = {
    agi_knife = { ITEM_MOD_AGILITY_SHORT = 2, ITEM_MOD_DAMAGE_PER_SECOND_SHORT = 3.0 },
    grey_knife = { ITEM_MOD_DAMAGE_PER_SECOND_SHORT = 4.5 },
    white_knife = { ITEM_MOD_DAMAGE_PER_SECOND_SHORT = 4.5 },
    agi_chest = { ITEM_MOD_AGILITY_SHORT = 2, RESISTANCE0_NAME = 30 },
    white_chest = { RESISTANCE0_NAME = 75 },
    bow_up = { ITEM_MOD_DAMAGE_PER_SECOND_SHORT = 10.0 },
}
local prevStats = C_Item.GetItemStats
C_Item.GetItemStats = function(link) return STATS[link] or {} end
NS.player.class = "HUNTER"
t("hunter melee: +Agility knife beats higher-DPS no-stat knife in IS.Score", (IS.Score("agi_knife") or 0) > (IS.Score("grey_knife") or 0))
t("hunter ranged: bow still receives full ranged DPS weight", (IS.Score("bow_up") or 0) >= 25)
WORN = { [16] = "agi_knife", [5] = "agi_chest" }
BAG, equipped, said = { "grey_knife", "white_knife", "white_chest" }, {}, {}
AE.Run()
t("hunter: higher-ilvl/DPS grey knife is NOT equipped over +Agility knife", #equipped == 0)
local _, whyGrey = AE.Upgrade({ link = "grey_knife", loc = "INVTYPE_WEAPON", class = 2, sub = 15, level = 16, minLevel = 1, bind = 1, quality = 0 }, true)
t("hunter: grey knife explains why (poor quality)", whyGrey and whyGrey:find("grey", 1, true) ~= nil, whyGrey)
local _, whyWhite = AE.Upgrade({ link = "white_knife", loc = "INVTYPE_WEAPON", class = 2, sub = 15, level = 16, minLevel = 1, bind = 1, quality = 1 }, true)
t("hunter: white higher-DPS no-stat knife rejected for lower class score", whyWhite and whyWhite:find("class score", 1, true) ~= nil, whyWhite)
local _, whyChest = AE.Upgrade({ link = "white_chest", loc = "INVTYPE_CHEST", class = 4, sub = 2, level = 18, minLevel = 1, bind = 1, quality = 1 }, true)
t("armor: white high-armor piece rejected when worn green has bonus stats", whyChest and whyChest:find("bonus stats", 1, true) ~= nil, whyChest)
-- If somehow holding the grey knife, a lower-ilvl +Agility knife replaces it
WORN = { [16] = "grey_knife" }
BAG, equipped, said = { "agi_knife" }, {}, {}
AE.Run()
t("hunter: +Agility green knife replaces already-worn higher-ilvl grey knife", #equipped == 1 and equipped[1] == "agi_knife@16", table.concat(equipped, " "))
NS.player.class = "WARRIOR"
WORN = { [16] = "agi_knife" }
local wGrey = AE.Upgrade({ link = "grey_knife", loc = "INVTYPE_WEAPON", class = 2, sub = 15, level = 16, minLevel = 1, bind = 1, quality = 0 }, true)
t("warrior: grey trash still never replaces green weapon", wGrey == nil)
NS.player.class = CLASS
C_Item.GetItemStats = prevStats

-- empty slot lighter wearable armor: hunter/warrior equips a white cloth headpiece when Head is empty, upgrades back
-- into own armor type when a leather headpiece arrives, and refuses grey or heavier off-armor pieces
ITEMS.white_cloth_helm = { "INVTYPE_HEAD", 4, 1, 10, 1, 0, 5, 1 }
ITEMS.white_cloth_zero = { "INVTYPE_HEAD", 4, 1, 0, 1, 0, 1, 1 }
ITEMS.grey_cloth_helm = { "INVTYPE_HEAD", 4, 1, 10, 1, 0, 1, 0 }
ITEMS.mail_helm = { "INVTYPE_HEAD", 4, 3, 10, 1, 0, 5, 1 }
ITEMS.leather_helm = { "INVTYPE_HEAD", 4, 2, 10, 1, 0, 8, 1 }
NS.player.class = "HUNTER"
WORN, BAG, equipped, said = {}, { "white_cloth_helm" }, {}, {}
AE.Run()
t("empty head: hunter auto-equips white cloth headpiece when nothing is equipped",
    #equipped == 1 and equipped[1] == "white_cloth_helm@1", table.concat(equipped, " "))
WORN, BAG, equipped, said = {}, { "white_cloth_zero" }, {}, {}
AE.Run()
t("empty head: even ilvl-0 white cloth headpiece equips into empty slot",
    #equipped == 1 and equipped[1] == "white_cloth_zero@1" and said[1] and said[1]:find("empty slot", 1, true) ~= nil,
    table.concat(equipped, " ") .. " " .. tostring(said[1]))
WORN, BAG, equipped = {}, { "grey_cloth_helm", "mail_helm" }, {}
AE.Run()
t("empty head: refuses grey off-armor and heavier (mail) armor on hunter", #equipped == 0, table.concat(equipped, " "))
WORN, BAG, equipped = { [1] = "white_cloth_helm" }, { "leather_helm" }, {}
AE.Run()
t("head: hunter wearing white cloth upgrades back to same-ilvl leather headpiece",
    #equipped == 1 and equipped[1] == "leather_helm@1", table.concat(equipped, " "))
NS.player.class = "MAGE"
WORN, BAG, equipped = {}, { "white_cloth_helm" }, {}
local gtEmpty = GetTime
GetTime = function() return 2000 end
AE.Run()
GetTime = gtEmpty
t("empty head: mage also auto-equips white cloth headpiece", #equipped == 1 and equipped[1] == "white_cloth_helm@1")
NS.player.class = CLASS

print(("\n%d passed, %d failed"):format(passed, failed))
os.exit(failed == 0 and 0 or 1)
