-- CompletionRoute :: UI/ItemScore.lua
-- Gear advisor: scores any item by class stat weights, compares it to what
-- you have equipped in that slot, and annotates tooltips: "CompletionRoute: 124 (+18% upgrade over Worn Axe)".
-- Weights are leveling-oriented defaults per class (TBC/Classic era); /or weights to inspect.
local ADDON, NS = ...
local U = NS.Util
local IS = {}
NS.ItemScore = IS

-- stat keys from C_Item.GetItemStats / GetItemStats
local W = {
    WARRIOR = { ITEM_MOD_STRENGTH_SHORT = 1.0, ITEM_MOD_AGILITY_SHORT = 0.5, ITEM_MOD_STAMINA_SHORT = 0.6, ITEM_MOD_CRIT_RATING_SHORT = 0.9, ITEM_MOD_HIT_RATING_SHORT = 1.0, ITEM_MOD_ATTACK_POWER_SHORT = 0.45, ITEM_MOD_DAMAGE_PER_SECOND_SHORT = 3.2 },
    PALADIN = { ITEM_MOD_STRENGTH_SHORT = 1.0, ITEM_MOD_STAMINA_SHORT = 0.55, ITEM_MOD_INTELLECT_SHORT = 0.35, ITEM_MOD_CRIT_RATING_SHORT = 0.8, ITEM_MOD_HIT_RATING_SHORT = 0.9, ITEM_MOD_ATTACK_POWER_SHORT = 0.45, ITEM_MOD_DAMAGE_PER_SECOND_SHORT = 3.0, ITEM_MOD_SPELL_POWER_SHORT = 0.25 },
    HUNTER = { ITEM_MOD_AGILITY_SHORT = 1.0, ITEM_MOD_INTELLECT_SHORT = 0.35, ITEM_MOD_STAMINA_SHORT = 0.4, ITEM_MOD_CRIT_RATING_SHORT = 0.8, ITEM_MOD_HIT_RATING_SHORT = 1.0, ITEM_MOD_ATTACK_POWER_SHORT = 0.5, ITEM_MOD_DAMAGE_PER_SECOND_SHORT = 2.6 },
    ROGUE = { ITEM_MOD_AGILITY_SHORT = 1.0, ITEM_MOD_STRENGTH_SHORT = 0.55, ITEM_MOD_STAMINA_SHORT = 0.4, ITEM_MOD_CRIT_RATING_SHORT = 0.85, ITEM_MOD_HIT_RATING_SHORT = 1.05, ITEM_MOD_ATTACK_POWER_SHORT = 0.5, ITEM_MOD_DAMAGE_PER_SECOND_SHORT = 2.8 },
    PRIEST = { ITEM_MOD_INTELLECT_SHORT = 0.8, ITEM_MOD_SPIRIT_SHORT = 0.9, ITEM_MOD_STAMINA_SHORT = 0.35, ITEM_MOD_SPELL_POWER_SHORT = 1.0, ITEM_MOD_SPELL_HEALING_DONE_SHORT = 0.9, ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = 1.0, ITEM_MOD_MANA_REGENERATION_SHORT = 1.1 },
    SHAMAN = { ITEM_MOD_INTELLECT_SHORT = 0.8, ITEM_MOD_STAMINA_SHORT = 0.4, ITEM_MOD_SPELL_POWER_SHORT = 1.0, ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = 1.0, ITEM_MOD_CRIT_RATING_SHORT = 0.7, ITEM_MOD_AGILITY_SHORT = 0.4, ITEM_MOD_STRENGTH_SHORT = 0.5, ITEM_MOD_ATTACK_POWER_SHORT = 0.3, ITEM_MOD_MANA_REGENERATION_SHORT = 1.0 },
    MAGE = { ITEM_MOD_INTELLECT_SHORT = 0.9, ITEM_MOD_SPIRIT_SHORT = 0.45, ITEM_MOD_STAMINA_SHORT = 0.35, ITEM_MOD_SPELL_POWER_SHORT = 1.0, ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = 1.0, ITEM_MOD_CRIT_RATING_SHORT = 0.75, ITEM_MOD_HIT_RATING_SHORT = 0.9 },
    WARLOCK = { ITEM_MOD_INTELLECT_SHORT = 0.75, ITEM_MOD_STAMINA_SHORT = 0.55, ITEM_MOD_SPELL_POWER_SHORT = 1.0, ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = 1.0, ITEM_MOD_CRIT_RATING_SHORT = 0.7, ITEM_MOD_HIT_RATING_SHORT = 0.9 },
    DRUID = { ITEM_MOD_STRENGTH_SHORT = 0.6, ITEM_MOD_AGILITY_SHORT = 0.7, ITEM_MOD_INTELLECT_SHORT = 0.6, ITEM_MOD_SPIRIT_SHORT = 0.5, ITEM_MOD_STAMINA_SHORT = 0.45, ITEM_MOD_SPELL_POWER_SHORT = 0.7, ITEM_MOD_ATTACK_POWER_SHORT = 0.35, ITEM_MOD_DAMAGE_PER_SECOND_SHORT = 1.8 },
}
W.DEATHKNIGHT = W.WARRIOR; W.MONK = W.ROGUE; W.DEMONHUNTER = W.ROGUE; W.EVOKER = W.MAGE
-- armor is a small bonus for everyone; hunters hold melee weapons as stat sticks (+Agility), not swing DPS
local ARMOR_W = 0.03
local MELEE_DPS_W = { HUNTER = 0.1 }
local RANGED = { INVTYPE_RANGED = true, INVTYPE_RANGEDRIGHT = true, INVTYPE_THROWN = true, INVTYPE_RELIC = true }
local function itemLoc(link)
    local fn = C_Item and C_Item.GetItemInfo or GetItemInfo
    if not (link and fn) then return nil end
    local ok, loc = pcall(function() return select(9, fn(link)) end)
    return ok and loc or nil
end

-- equip location -> inventory slot ids to compare against
local SLOTS = {
    INVTYPE_HEAD = {1}, INVTYPE_NECK = {2}, INVTYPE_SHOULDER = {3}, INVTYPE_CLOAK = {15}, INVTYPE_CHEST = {5}, INVTYPE_ROBE = {5},
    INVTYPE_WRIST = {9}, INVTYPE_HAND = {10}, INVTYPE_WAIST = {6}, INVTYPE_LEGS = {7}, INVTYPE_FEET = {8},
    INVTYPE_FINGER = {11, 12}, INVTYPE_TRINKET = {13, 14}, INVTYPE_WEAPON = {16, 17}, INVTYPE_2HWEAPON = {16},
    INVTYPE_WEAPONMAINHAND = {16}, INVTYPE_WEAPONOFFHAND = {17}, INVTYPE_SHIELD = {17}, INVTYPE_HOLDABLE = {17},
    INVTYPE_RANGED = {18}, INVTYPE_RANGEDRIGHT = {18}, INVTYPE_THROWN = {18}, INVTYPE_RELIC = {18},
}

local function getStats(link)
    local ok, stats
    if C_Item and C_Item.GetItemStats then ok, stats = pcall(C_Item.GetItemStats, link)
    elseif GetItemStats then ok, stats = pcall(GetItemStats, link) end
    return ok and stats or nil
end

function IS.Score(link)
    if not link then return nil end
    local stats = getStats(link)
    if not stats then return nil end
    local class = NS.player and NS.player.class or "WARRIOR"
    local w = W[class] or W.WARRIOR
    local s, loc = 0, nil
    for stat, val in pairs(stats) do
        local wt = w[stat]
        if wt and stat == "ITEM_MOD_DAMAGE_PER_SECOND_SHORT" and MELEE_DPS_W[class] then
            if loc == nil then loc = itemLoc(link) or false end
            if loc and not RANGED[loc] then wt = MELEE_DPS_W[class] end
        end
        if wt then s = s + val * wt
        elseif stat == "RESISTANCE0_NAME" then s = s + val * ARMOR_W end
    end
    return s > 0 and s or nil
end

-- Compare an item to what is equipped in its slot.  Returns score, equippedScore, pct, equippedName
function IS.Compare(link)
    local score = IS.Score(link)
    if not score then return nil end
    local equipLoc = itemLoc(link)
    local slots = equipLoc and SLOTS[equipLoc]
    if not slots then return score end
    local worst, worstLink
    for _, slot in ipairs(slots) do
        local el = GetInventoryItemLink("player", slot)
        if not el then worst, worstLink = 0, nil break end  -- empty slot: pure upgrade
        local es = IS.Score(el) or 0
        if not worst or es < worst then worst, worstLink = es, el end
    end
    if not worst then return score end
    local pct = worst > 0 and ((score - worst) / worst * 100) or 100
    local ename = worstLink and ((C_Item and C_Item.GetItemInfo or GetItemInfo)(worstLink)) or nil
    return score, worst, pct, ename
end

-- What wearing a quest reward would gain, for IS.ClearWinner.  Unlike IS.Compare (tooltips), it does not treat every
-- empty slot as a pure upgrade, because the hands are not independent slots:
--   * armor, rings, trinkets, cloak: weighed against the worst item of its slots; an empty slot there is a real gain;
--   * a two-hand weapon takes off the main hand AND the off hand;
--   * a one-hand weapon goes in the main hand; it is weighed against the off hand too (the weaker of the two) only when
--     CanDualWield() (all five clients have it, warcraft.wiki.gg API_CanDualWield), the main hand holds a one-hand weapon
--     and the off hand holds a weapon; a dual wielder's empty off hand cannot be weighed;
--   * a shield, off-hand weapon or held-in-off-hand item worn with a two-hand weapon takes the two-hand weapon off, so
--     it is weighed against it (an off-hand weapon needs CanDualWield(), else it is no contender);
--   * ranged items (bow, gun, crossbow, wand, thrown, relic): weighed against slot 18 only when something is worn there.
--     Patch 5.0.4 removed that slot (warcraft.wiki.gg Patch_5.0.4: ranged weapons and wands go in the main hand), so on
--     MoP Classic and Retail a ranged reward cannot be weighed.
-- When the gain cannot be told (nothing in the main hand, an empty off hand, a ranged item or a main hand that is not a
-- melee weapon, a worn item whose stats cannot be read) the answer is "unknown", and ClearWinner then picks nothing:
-- guessing low would make this choice win wrongly, guessing high would make another one win wrongly.  Titan's Grip (a
-- two-hander in each hand) is not modelled; it can only make a reward look worse than it is, so nothing is picked then.
-- Returns gain, pct;  or nil, why, unknown (true: a usable item could not be weighed; false: it is no contender).
local HAND = { INVTYPE_WEAPON = true, INVTYPE_2HWEAPON = true, INVTYPE_WEAPONMAINHAND = true, INVTYPE_WEAPONOFFHAND = true,
               INVTYPE_SHIELD = true, INVTYPE_HOLDABLE = true }
local ONE_HAND = { INVTYPE_WEAPON = true, INVTYPE_WEAPONMAINHAND = true }
local OFF_WEAPON = { INVTYPE_WEAPON = true, INVTYPE_WEAPONOFFHAND = true }
local function worn(slot)
    if not GetInventoryItemLink then return nil end
    local ok, l = pcall(GetInventoryItemLink, "player", slot)
    return ok and l or nil
end
-- a worn item's score: 0 for an empty slot or an item with nothing this class weighs; nil when its stats cannot be read
local function wornScore(l)
    if not l then return 0 end
    if not getStats(l) then return nil end
    return IS.Score(l) or 0
end
local function dualWield()
    if type(CanDualWield) ~= "function" then return false end
    local ok, v = pcall(CanDualWield)
    return ok and v and true or false
end
local MISSING = "a worn item's stats cannot be read"
-- the score of what equipping an item of this kind takes off; nil, why, unknown when that cannot be told
local function replaced(loc)
    if RANGED[loc] then
        local r = worn(18)
        if not r then return nil, "no ranged item worn to compare with", true end
        local s = wornScore(r)
        if not s then return nil, MISSING, true end
        return s
    end
    if not HAND[loc] then
        local worst
        for _, slot in ipairs(SLOTS[loc]) do
            local es = wornScore(worn(slot))
            if not es then return nil, MISSING, true end
            if not worst or es < worst then worst = es end
        end
        return worst or 0
    end
    if loc == "INVTYPE_WEAPONOFFHAND" and not dualWield() then return nil, "cannot dual wield", false end
    local mh, oh = worn(16), worn(17)
    if not mh then return nil, "nothing in the main hand", true end
    local mhLoc = itemLoc(mh)
    if not mhLoc then return nil, MISSING, true end
    local twoHand, oneHand = mhLoc == "INVTYPE_2HWEAPON", ONE_HAND[mhLoc]
    if not (twoHand or oneHand) then return nil, "main hand is not a melee weapon", true end
    local mhs, ohs = wornScore(mh), wornScore(oh)
    if not (mhs and ohs) then return nil, MISSING, true end
    if loc == "INVTYPE_2HWEAPON" then return mhs + ohs end
    if loc == "INVTYPE_WEAPONMAINHAND" then return mhs end
    if loc == "INVTYPE_WEAPON" then
        if oneHand and dualWield() then
            if not oh then return nil, "empty off hand", true end
            -- a second weapon may take the weaker hand's place; a shield or held item stays, the main hand goes
            if OFF_WEAPON[itemLoc(oh)] then return math.min(mhs, ohs) end
        end
        return mhs
    end
    -- shield, off-hand weapon, held in off hand
    if twoHand then return mhs + ohs end
    if not oh then return nil, "empty off hand", true end
    return ohs
end
function IS.ChoiceGain(link)
    local score = IS.Score(link)
    if not score then return nil, "no score", false end
    local loc = itemLoc(link)
    if not (loc and SLOTS[loc]) then return nil, "not gear", false end
    local rep, why, unknown = replaced(loc)
    if not rep then return nil, why, unknown end
    return score - rep, rep > 0 and ((score - rep) / rep * 100) or 100
end

-- Quest reward choice (Core/QuestAuto.lua, option autoChooseReward): the index of the ONE choice that is a clear upgrade
-- for this character, or nil and why.  choices[i] = { link = item link, usable = GetQuestItemInfo's isUsable }.
-- Clear means: every choice's item data has arrived; every usable choice can be weighed (IS.ChoiceGain); the best one
-- beats what it would replace by IS.CLEAR_PCT or more; and it gains at least IS.CLEAR_RATIO times as much score as any
-- other choice.  Items the class cannot use (isUsable false) and items with no equip slot never win.  The weights are per
-- class, not per spec (see the file header), which is why anything less than clear is left to the player.
IS.CLEAR_PCT = 10
IS.CLEAR_RATIO = 1.5
function IS.ClearWinner(choices)
    if type(choices) ~= "table" or #choices < 2 then return nil, "fewer than two choices" end
    for _, c in ipairs(choices) do
        if not c.link or c.usable == nil then return nil, "item data not loaded yet" end
    end
    local best, bestGain, bestPct, second = nil, nil, nil, 0
    for i, c in ipairs(choices) do
        local gain, pct
        if c.usable then
            local ok, g, p, unknown = pcall(IS.ChoiceGain, c.link)
            if not ok then return nil, ("choice %d cannot be weighed"):format(i) end
            if g then gain, pct = g, p
            elseif unknown then return nil, ("choice %d cannot be weighed: %s"):format(i, tostring(p)) end
        end
        if gain then
            if not bestGain or gain > bestGain then
                if bestGain and bestGain > second then second = bestGain end
                best, bestGain, bestPct = i, gain, pct
            elseif gain > second then second = gain end
        end
    end
    if not best or bestGain <= 0 or bestPct < IS.CLEAR_PCT then return nil, "no clear upgrade" end
    if second > 0 and bestGain < second * IS.CLEAR_RATIO then return nil, "two upgrades too close to call" end
    return best, bestPct
end

local function annotate(tooltip, link)
    if not link or not NS.db or NS.db.profile.itemScore == false then return end
    local score, eq, pct, ename = IS.Compare(link)
    if not score then return end
    local line = ("|cff3ec6ffCompletionist's Guide score:|r %.0f"):format(score)
    if pct then
        if pct >= 1 then line = line .. (" |cff00ff00(+%.0f%% upgrade%s)|r"):format(pct, ename and (" over " .. ename) or "")
        elseif pct <= -1 then line = line .. (" |cffff6060(%.0f%% vs equipped)|r"):format(pct)
        else line = line .. " |cffaaaaaa(~equal to equipped)|r" end
    end
    tooltip:AddLine(line)
end

local function hookTip(tip)
    if not tip then return end
    if tip.HookScript then
        tip:HookScript("OnTooltipSetItem", function(self)
            if not self.GetItem then return end
            local _, link = self:GetItem()
            annotate(self, link)
        end)
    end
end
-- Choose by what the tooltip itself supports, not by the global: TBC Anniversary and MoP Classic define
-- TooltipDataProcessor but their tooltips still fire OnTooltipSetItem and never run the processor.
local classicTip = GameTooltip and GameTooltip.HasScript and GameTooltip:HasScript("OnTooltipSetItem")
if not classicTip and TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum.TooltipDataType then
    TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tooltip)
        if tooltip ~= GameTooltip and tooltip ~= ItemRefTooltip and tooltip ~= ShoppingTooltip1 and tooltip ~= ShoppingTooltip2 then return end
        if not tooltip.GetItem then return end
        local _, link = tooltip:GetItem()
        annotate(tooltip, link)
    end)
else
    hookTip(GameTooltip); hookTip(ItemRefTooltip); hookTip(ShoppingTooltip1); hookTip(ShoppingTooltip2)
end

-- ---------------------------------------------------------------------------
-- Auto equip (owner, 2026-12-03): wear a bag item with a higher item level, in the class's preferred armor type
-- ---------------------------------------------------------------------------
-- Rules:
--   * head, shoulder, chest, waist, legs, feet, wrist, hands: the class's own armor type only (Classic rules: warriors
--     and paladins wear mail, hunters and shamans leather, until level 40)
--   * neck, rings, cloak: any
--   * weapons, shields, off-hands: only the same kind as the one worn (a better 2H axe for a 2H axe, never a new style)
--   * never an item that equipping would bind to you (bind on equip / use, not yet bound): that cannot be undone
--   * never over an heirloom; trinkets, shirts, tabards and relics are left alone
--   * never in combat, dead, casting, or with a vendor, bank, mail, trade or auction window open
local AE = {}
NS.AutoEquip = AE
local CLOTH, LEATHER, MAIL, PLATE = 1, 2, 3, 4
local PREFERRED = { WARRIOR = PLATE, PALADIN = PLATE, DEATHKNIGHT = PLATE, HUNTER = MAIL, SHAMAN = MAIL, EVOKER = MAIL,
    ROGUE = LEATHER, DRUID = LEATHER, MONK = LEATHER, DEMONHUNTER = LEATHER, PRIEST = CLOTH, MAGE = CLOTH, WARLOCK = CLOTH }
local ARMOR_SLOT = { INVTYPE_HEAD = 1, INVTYPE_SHOULDER = 3, INVTYPE_CHEST = 5, INVTYPE_ROBE = 5, INVTYPE_WAIST = 6,
    INVTYPE_LEGS = 7, INVTYPE_FEET = 8, INVTYPE_WRIST = 9, INVTYPE_HAND = 10 }
local ANY_SLOT = { INVTYPE_NECK = { 2 }, INVTYPE_CLOAK = { 15 }, INVTYPE_FINGER = { 11, 12 } }
local HAND_SLOT = { INVTYPE_WEAPON = { 16, 17 }, INVTYPE_2HWEAPON = { 16 }, INVTYPE_WEAPONMAINHAND = { 16 },
    INVTYPE_WEAPONOFFHAND = { 17 }, INVTYPE_SHIELD = { 17 }, INVTYPE_HOLDABLE = { 17 }, INVTYPE_RANGED = { 18, 16 },
    INVTYPE_RANGEDRIGHT = { 18, 16 }, INVTYPE_THROWN = { 18 } }
local HEIRLOOM = 7

function AE.On() return not (NS.db and NS.db.profile and NS.db.profile.autoEquip == false) end
-- Owner, 2026-12-03: an option to include bind-on-equip pieces (off by default: binding cannot be undone)
function AE.BoE() return NS.db and NS.db.profile and NS.db.profile.autoEquipBoE == true or false end
function AE.ArmorType()
    local class = NS.player and NS.player.class
    local t = PREFERRED[class]
    if NS.flavor ~= "retail" and (UnitLevel("player") or 1) < 40 then
        if class == "WARRIOR" or class == "PALADIN" then t = MAIL elseif class == "HUNTER" or class == "SHAMAN" then t = LEATHER end
    end
    return t
end

local function info(link)
    local fn = C_Item and C_Item.GetItemInfo or GetItemInfo
    if not (link and fn) then return nil end
    local name, _, quality, level, minLevel, _, _, _, loc, _, _, class, sub, bind = fn(link)
    if not name then AE.waiting = true return nil end
    local detail = C_Item and C_Item.GetDetailedItemLevelInfo or GetDetailedItemLevelInfo
    local ok, real = pcall(function() return detail and detail(link) end)
    return { link = link, quality = quality, level = (ok and tonumber(real)) or level or 0, minLevel = minLevel or 0,
        loc = loc, class = class, sub = sub, bind = bind }
end
local function slotsInBag(bag)
    local fn = C_Container and C_Container.GetContainerNumSlots or GetContainerNumSlots
    return fn and fn(bag) or 0
end
local function bagItem(bag, slot)
    if C_Container and C_Container.GetContainerItemInfo then
        local i = C_Container.GetContainerItemInfo(bag, slot)
        if not i then return nil end
        return i.hyperlink, i.isBound
    end
    if not GetContainerItemLink then return nil end
    local link = GetContainerItemLink(bag, slot)
    local bound = GetContainerItemInfo and select(11, GetContainerItemInfo(bag, slot))
    return link, bound
end

local function hasBonusStat(link)
    local stats = getStats(link)
    if not stats then return false end
    for stat, val in pairs(stats) do
        if val ~= 0 and stat ~= "RESISTANCE0_NAME" and stat ~= "ITEM_MOD_DAMAGE_PER_SECOND_SHORT" then return true end
    end
    return false
end

-- which slot `it` would improve: slot, gain, worn item level;  or nil, why not.  Never replaces Common+ gear with
-- Poor (grey) trash, and whenever class stats are present (IS.Score), requires candidate class benefit not to drop.
AE.BETTER_SCORE = 1.05
function AE.Upgrade(it, bound)
    if not it then return nil, "item data not loaded yet" end
    local level = UnitLevel("player") or 1
    if (it.minLevel or 0) > level then return nil, ("needs level %d"):format(it.minLevel) end
    -- bind on equip (2), on use (3), quest (4): only when already bound, or bind on equip with the option ticked
    if not bound and it.bind == 3 then return nil, "using it would bind it to you" end
    if not bound and it.bind == 2 and not AE.BoE() then return nil, "bind on equip (that option is off)" end
    if it.bind == 4 then return nil, "a quest item" end
    local loc = it.loc
    local targets, sameKind
    local armorType = AE.ArmorType()
    if ARMOR_SLOT[loc] then
        local slot = ARMOR_SLOT[loc]
        local worn_ = GetInventoryItemLink and GetInventoryItemLink("player", slot) or nil
        local emptyLighter = worn_ == nil and (it.quality or 1) >= 1 and it.sub and it.sub >= CLOTH and armorType and it.sub <= armorType
        if it.class ~= 4 or (it.sub ~= armorType and not emptyLighter) then return nil, "not your armor type" end
        targets = { slot }
    elseif ANY_SLOT[loc] then
        targets = ANY_SLOT[loc]
    elseif HAND_SLOT[loc] then
        targets, sameKind = HAND_SLOT[loc], true
    elseif loc == "INVTYPE_TRINKET" then
        return nil, "trinkets are left to you"
    else
        return nil, "not gear this equips"
    end
    local best, gain, fromLvl, why
    for _, slot in ipairs(targets) do
        local worn_ = GetInventoryItemLink("player", slot)
        local w = worn_ and info(worn_)
        local ok = true
        if worn_ and not w then ok, why = false, "what you wear is not loaded yet"
        elseif w and w.quality == HEIRLOOM then ok, why = false, "never over an heirloom"
        elseif w and (it.quality or 1) == 0 and (w.quality or 1) >= 1 then ok, why = false, "poor (grey) quality"
        elseif w and (it.quality or 1) <= 1 and (w.quality or 1) >= 2 and ARMOR_SLOT[loc] and hasBonusStat(w.link) and not hasBonusStat(it.link) then
            ok, why = false, "worn gear has bonus stats"
        elseif sameKind then
            ok = w ~= nil and w.class == it.class and w.sub == it.sub and w.loc == loc
            if not ok then why = why or "not the same kind of weapon as the one you hold" end
        end
        if ok then
            local ilvlDiff = it.level - (w and w.level or 0)
            local g = 0
            local newS, oldS = 0, 0
            if w then
                newS = IS.Score(it.link) or 0
                oldS = IS.Score(w.link) or 0
            end
            if not w then
                g = (it.level and it.level > 0) and it.level or 0.1
            elseif newS > 0 or oldS > 0 then
                if newS + 0.01 < oldS then
                    why = ("lower class score (%.1f vs %.1f worn)"):format(newS, oldS)
                elseif newS > oldS * AE.BETTER_SCORE + 0.01 then
                    g = ilvlDiff > 0 and ilvlDiff or 0.5
                elseif ilvlDiff > 0 then
                    g = ilvlDiff
                elseif ARMOR_SLOT[loc] and w.sub and w.sub ~= armorType and it.sub == armorType and ilvlDiff == 0 and (it.quality or 1) >= 1 then
                    g = 0.5
                end
            elseif ilvlDiff > 0 then
                g = ilvlDiff
            elseif ARMOR_SLOT[loc] and w.sub and w.sub ~= armorType and it.sub == armorType and ilvlDiff == 0 and (it.quality or 1) >= 1 then
                g = 0.5
            end
            if g > 0 and (not gain or g > gain) then best, gain, fromLvl = slot, g, w and w.level or 0
            elseif g <= 0 and (newS + 0.01 >= oldS) then
                why = ("item level %d, you wear %d%s"):format(it.level, w and w.level or 0, ilvlDiff == 0 and " with stats as good" or "")
            end
        end
    end
    if not best then return nil, why or "not better than what you wear" end
    return best, gain, fromLvl
end

-- Quest reward (owner, 2026-12-03): the choice that is an upgrade by the auto equip rules (the biggest item level
-- gain, then the gear score), else the one worth the most to a vendor.  choices = { { link, usable, count } }.
-- Returns index, "upgrade" | "value", gain or copper; nil, why when the items are not loaded yet.
function IS.PickReward(choices)
    if type(choices) ~= "table" or #choices < 2 then return nil, "fewer than two choices" end
    local fn = C_Item and C_Item.GetItemInfo or GetItemInfo
    local best, bestGain, bestScore, rich, richValue
    for i, c in ipairs(choices) do
        local it = c.link and info(c.link)
        if not it then return nil, "item data not loaded yet" end
        local price = select(11, fn(c.link))
        local value = (tonumber(price) or 0) * math.max(1, tonumber(c.count) or 1)
        if c.usable ~= false then
            local slot, gain = AE.Upgrade(it, true)
            if slot then
                local score = IS.Score(c.link) or 0
                if not bestGain or gain > bestGain or (gain == bestGain and score > bestScore) then best, bestGain, bestScore = i, gain, score end
            end
        end
        if not richValue or value > richValue then rich, richValue = i, value end
    end
    if best then return best, "upgrade", bestGain end
    return rich, "value", richValue
end

-- a failed equip (looting, casting...) is tried again after RETRY seconds, at most TRIES times a session
AE.RETRY, AE.TRIES = 20, 3
local tried = {}                          -- link -> { n, at }
local function mayTry(link)
    local t = tried[link]
    return not t or (t.n < AE.TRIES and ((GetTime and GetTime()) or 0) - t.at >= AE.RETRY)
end
local busy = {}                           -- open windows that make equipping unwelcome
local pending                             -- a bind-on-equip piece just asked for: { slot, quality, at }
local calling, refused
local function allowed()
    if refused or not AE.On() or not GetInventoryItemLink then return false end
    if InCombatLockdown and InCombatLockdown() then return false end
    if UnitIsDeadOrGhost and UnitIsDeadOrGhost("player") then return false end
    if next(busy) then return false end
    if CursorHasItem and CursorHasItem() then return false end
    if UnitCastingInfo and UnitCastingInfo("player") then return false end
    return true
end
-- Equip the single best upgrade in the bags; the bag change that follows runs it again for the next.
function AE.Run()
    if not allowed() then return nil end
    local best
    for bag = 0, (NUM_BAG_SLOTS or 4) do
        for slot = 1, slotsInBag(bag) do
            local link, bound = bagItem(bag, slot)
            if link and mayTry(link) then
                local it = info(link)
                local target, gain, from = AE.Upgrade(it, bound)
                if target and (not best or gain > best.gain) then
                    best = { link = link, slot = target, gain = gain, from = from, to = it.level, quality = it.quality,
                        empty = not GetInventoryItemLink("player", target),
                        binds = not bound and it.bind == 2 }
                end
            end
        end
    end
    if not best then AE.Report() return nil end
    local equip = C_Item and C_Item.EquipItemByName or EquipItemByName
    if not equip then return nil end
    local t = tried[best.link] or { n = 0 }
    t.n, t.at = t.n + 1, (GetTime and GetTime()) or 0
    -- a piece that would bind is asked for once: a "no" at the game's question is not asked again
    if best.binds then t.n = AE.TRIES end
    tried[best.link] = t
    pending = best.binds and { slot = best.slot, quality = best.quality, at = t.at } or nil
    calling = true
    pcall(equip, best.link, best.slot)
    calling = false
    if refused then return nil end
    local verb = "Equipped"
    if best.binds then
        verb = (best.quality or 9) <= AE.CONFIRM_QUALITY and "Equipping and binding" or "Rare or better, so the game is asking you:"
    end
    local whyText = (best.empty and best.to == 0) and "empty slot"
        or (best.from == best.to and "same item level, better stats"
            or (best.gain < 1 and ("better class stats, item level %d -> %d"):format(best.from, best.to)
                or ("item level %d -> %d"):format(best.from, best.to)))
    NS:Print(("%s %s (%s). /cr equip off stops this."):format(verb, best.link, whyText))
    return best
end
-- The game's "this will bind it to you" question, for a piece asked for here: answered yes up to uncommon (green).
-- Rare and better can be worth a lot unbound, so that question is left to the player.
AE.CONFIRM_QUALITY = 2
function AE.ConfirmBind(slot)
    local p = pending
    if not (p and AE.BoE() and slot == p.slot and ((GetTime and GetTime()) or 0) - p.at <= 5) then return false end
    pending = nil
    if (p.quality or 9) > AE.CONFIRM_QUALITY or not EquipPendingItem then return false end
    calling = true
    pcall(EquipPendingItem, slot)
    calling = false
    if refused then return false end
    if StaticPopup_Hide then StaticPopup_Hide("EQUIP_BIND") StaticPopup_Hide("AUTOEQUIP_BIND") end
    return true
end
function AE.SetBoE(on)
    NS.db.profile.autoEquipBoE = on and true or false
    NS:Print("Bind-on-equip pieces: " .. (on and "included. Green and below are bound without asking; rare and better still ask." or "left alone."))
    if on and NS.Throttle then NS:Throttle("autoequip", 1.5, function() AE.Run() end) end
end

-- every piece of gear in the bags and why it is or is not worn (/cr equip why; kept in the character's saved
-- variables so a report can be read offline)
function AE.Report()
    local lines = {}
    for bag = 0, (NUM_BAG_SLOTS or 4) do
        for slot = 1, slotsInBag(bag) do
            local link, bound = bagItem(bag, slot)
            local it = link and info(link)
            if it and it.loc and it.loc ~= "" and it.loc ~= "INVTYPE_BAG" and it.loc ~= "INVTYPE_AMMO" then
                local target, why = AE.Upgrade(it, bound)
                lines[#lines + 1] = ("%s (item level %d): %s"):format(link, it.level, target and "an upgrade" or why)
                if #lines >= 30 then break end
            end
        end
    end
    if NS.db and NS.db.char then NS.db.char.equipWhy = { on = AE.On(), blocked = refused or false, lines = lines } end
    return lines
end
function AE.Explain()
    if not AE.On() then NS:Print("Auto equip is off (/cr equip on).") end
    if refused then NS:Print("This game version refused an equip this session.") end
    local lines = AE.Report()
    if #lines == 0 then NS:Print("No gear in your bags to weigh.") end
    for _, l in ipairs(lines) do NS:Print(l) end
end

local function soon() if NS.Throttle then NS:Throttle("autoequip", 1.5, function() AE.Run() end) end end
function AE.Set(on)
    NS.db.profile.autoEquip = on and true or false
    NS:Print("Auto equip " .. (on and ("on: class stat upgrades & item level, your armor type, bind-on-equip " .. (AE.BoE() and "included." or "left alone.")) or "off."))
    if on then refused = nil soon() end
end
for _, e in ipairs({ "BAG_UPDATE_DELAYED", "PLAYER_EQUIPMENT_CHANGED", "PLAYER_LEVEL_UP", "PLAYER_REGEN_ENABLED", "PLAYER_ENTERING_WORLD" }) do
    NS:RegisterEvent(e, soon)
end
NS:RegisterEvent("GET_ITEM_INFO_RECEIVED", function() if AE.waiting then AE.waiting = nil soon() end end)
for open, close in pairs({ MERCHANT_SHOW = "MERCHANT_CLOSED", BANKFRAME_OPENED = "BANKFRAME_CLOSED", TRADE_SHOW = "TRADE_CLOSED",
    MAIL_SHOW = "MAIL_CLOSED", AUCTION_HOUSE_SHOW = "AUCTION_HOUSE_CLOSED" }) do
    NS:RegisterEvent(open, function() busy[open] = true end)
    NS:RegisterEvent(close, function() busy[open] = nil soon() end)
end
-- a client that will not let an add-on equip says so: stop for the session
local function onRefused(_, addon, fn)
    if addon == ADDON and (calling or tostring(fn):find("EquipItem") or tostring(fn):find("EquipPendingItem")) and not refused then
        refused = true
        NS:Print("This game version does not let add-ons equip items; auto equip is off for this session.")
    end
end
-- asked a moment later, so the game's own window is up before it is answered and closed
for _, e in ipairs({ "EQUIP_BIND_CONFIRM", "AUTOEQUIP_BIND_CONFIRM" }) do
    NS:RegisterEvent(e, function(_, slot) if pending then NS:After(0.1, function() AE.ConfirmBind(slot) end) end end)
end
NS:RegisterEvent("ADDON_ACTION_FORBIDDEN", onRefused)
NS:RegisterEvent("ADDON_ACTION_BLOCKED", onRefused)
