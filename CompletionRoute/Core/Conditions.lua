-- CompletionRoute :: Core/Conditions.lua
-- Evaluates step applicability: class, race, faction, level, profession, quest state.
local ADDON, NS = ...
local U = NS.Util
local C = {}
NS.Cond = C

local classAliases = { warrior="WARRIOR", paladin="PALADIN", hunter="HUNTER", rogue="ROGUE", priest="PRIEST", shaman="SHAMAN",
    mage="MAGE", warlock="WARLOCK", druid="DRUID", deathknight="DEATHKNIGHT", ["death knight"]="DEATHKNIGHT", monk="MONK",
    demonhunter="DEMONHUNTER", ["demon hunter"]="DEMONHUNTER", evoker="EVOKER" }
local raceAliases = { human="Human", dwarf="Dwarf", gnome="Gnome", nightelf="NightElf", ["night elf"]="NightElf", draenei="Draenei",
    worgen="Worgen", orc="Orc", troll="Troll", tauren="Tauren", undead="Scourge", scourge="Scourge", forsaken="Scourge",
    bloodelf="BloodElf", ["blood elf"]="BloodElf", goblin="Goblin", pandaren="Pandaren", ["void elf"]="VoidElf", voidelf="VoidElf",
    ["lightforged draenei"]="LightforgedDraenei", ["dark iron dwarf"]="DarkIronDwarf", kultiran="KulTiran", ["kul tiran"]="KulTiran",
    mechagnome="Mechagnome", nightborne="Nightborne", ["highmountain tauren"]="HighmountainTauren", ["mag'har orc"]="MagharOrc",
    ["zandalari troll"]="ZandalariTroll", vulpera="Vulpera", dracthyr="Dracthyr", earthen="EarthenDwarf" }

local function norm(s) return (s or ""):lower():gsub("^%s+", ""):gsub("%s+$", "") end

-- the UnitClass / UnitRace token a guide's class or race name stands for ("Death knight" -> DEATHKNIGHT, "Night elf" ->
-- NightElf).  Routing/CostModel.lua's planning character names its class and race the same way.
function C.ClassToken(name) return classAliases[norm(name)] or (norm(name):upper()) end
function C.RaceToken(name) return raceAliases[norm(name)] or name end

-- list may be "Warrior;Paladin" or "Warrior,Paladin"; leading '-' means NOT
function C.ClassMatch(list)
    if not list or list == "" then return true end
    local mine = NS.player.class
    local neg = list:sub(1, 1) == "-"
    if neg then list = list:sub(2) end
    for _, c in ipairs(U.split(list, ";,/")) do
        if C.ClassToken(c) == mine then return not neg end
    end
    return neg
end
function C.RaceMatch(list)
    if not list or list == "" then return true end
    local mine = NS.player.race
    local neg = list:sub(1, 1) == "-"
    if neg then list = list:sub(2) end
    for _, r in ipairs(U.split(list, ";,/")) do
        if C.RaceToken(r) == mine or norm(r) == norm(mine) then return not neg end
    end
    return neg
end
function C.FactionMatch(f)
    if not f or f == "" or f == "Neutral" then return true end
    return norm(f):sub(1, 1) == norm(NS.player.faction):sub(1, 1)
end
function C.LevelMatch(minl, maxl)
    local l = U.PlayerLevel()
    if minl and l < minl then return false end
    if maxl and l > maxl then return false end
    return true
end
-- Profession check (Core/Professions.lua): "Herbalism;75" means skill >= 75.  When the client cannot say, the step
-- stays visible; hiding it on a guess would drop real steps.
function C.ProfMatch(spec)
    if not spec or spec == "" then return true end
    local Prof = NS.Professions
    if not Prof then return true end
    local name, need = Prof.ParseSpec(spec)
    local rank = Prof.Skill(name)
    if rank == nil then return true end
    return rank >= need
end

-- Quests that need a trade (Data/QuestReq_<flavor>.lua, "skill line:skill value:specialization spell"): not offered to
-- a character without the profession, the skill or the specialization (owner, 2026-12-02: Goblin Engineering and other
-- profession quests were offered to everyone).  A quest already taken or done is never hidden.
function C.TradeMatch(qid)
    local req = NS.QuestReq and qid and NS.QuestReq[qid]
    local Prof = NS.Professions
    if not (req and Prof) then return true end
    if U.IsOnQuest(qid) or U.IsQuestComplete(qid) then return true end
    local line, need, spec = req:match("^(%d+):(%d+):(%d+)$")
    line, need, spec = tonumber(line), tonumber(need), tonumber(spec)
    local name = line and Prof.SKILL_LINE[line]
    if not name then return true end
    local rank = Prof.Skill(name)
    if rank == nil then
        -- a collapsed skill header hides the number: the profession's own rank spells still tell whether it is learned
        if not Prof.HasRank(name) then return false end
    elseif rank < need then
        return false
    end
    return spec == 0 or Prof.KnowsSpell(spec)
end

-- A prerequisite counts only once it is TURNED IN: the giver does not offer the follow-up while the first quest is
-- still in the log (owner, 2026-12-03: sent to accept Thunderhorn Totem with Winterhoof Cleansing unfinished).
-- C.preOnLog is set only while Core/QuestAuto.lua looks at what an open NPC window may be accepted: an NPC that offers a
-- follow-up has decided it is open.
local function pre_ok(q) return U.IsQuestComplete(q) or (C.preOnLog and U.IsOnQuest(q)) or false end
-- a quest the character already has (or did) needs no prerequisite check: having it is the proof
local function hasOwnQuest(qids)
    for _, q in ipairs(qids or {}) do if U.IsOnQuest(q) or U.IsQuestComplete(q) then return true end end
    return false
end

-- Optional lead-ins and either-or quests (Data/QuestReq_<flavor>.lua NS.QuestGone, "id,id"): the giver stops offering
-- a quest once one of these is in the log or done (owner, 2026-12-03: sent to The Hunter's Path after Taming the Beast).
-- The prerequisites a step really waits for: a lead-in that only points at this quest is optional, never waited for
function C.HardPre(step)
    local crumb = NS.QuestCrumb
    if not (crumb and step.qid) then return step.pre end
    local out, dropped = {}, false
    for _, p in ipairs(step.pre) do
        local to, soft = crumb[p], false
        for _, q in ipairs(step.qid) do if to == q then soft = true end end
        if soft then dropped = true else out[#out + 1] = p end
    end
    return dropped and out or step.pre
end

-- Never offered.  The three pickups of The Ashenvale Hunt (owner, 2026-12-10: go straight to Senani Thunderheart): Jorn
-- Skyseer's (6382) was missing in game at level 20; Orgrimmar's (235) and Thunder Bluff's (742) are the same optional
-- pointer to her, not checked in game.  One already in the log is still handed in.
C.NOT_OFFERED = { forever = { [235] = true, [742] = true, [6382] = true } }

function C.Gone(qid)
    if not qid or U.IsOnQuest(qid) or U.IsQuestComplete(qid) then return false end
    local no = C.NOT_OFFERED[NS.dataFlavor or NS.flavor or ""]
    if no and no[qid] then return true end
    -- an optional lead-in (Data/Breadcrumbs_<flavor>.lua) is closed once the quest it leads to is taken
    local to = NS.QuestCrumb and NS.QuestCrumb[qid]
    if to and (U.IsOnQuest(to) or U.IsQuestComplete(to)) then return true end
    local list = NS.QuestGone and NS.QuestGone[qid]
    if not list then return false end
    for other in list:gmatch("%d+") do
        other = tonumber(other)
        if U.IsOnQuest(other) or U.IsQuestComplete(other) then return true end
    end
    return false
end

-- A quest that only a rare creature's drop starts (NS.QuestRare[q] = item) waits until the item is held: a rare may
-- not be there for hours (owner, 2026-12-03: sent to a place and told to use an item they did not have).
function C.NeedsRareItem(qid)
    local item = NS.QuestRare and qid and NS.QuestRare[qid]
    if not item or U.IsOnQuest(qid) or U.IsQuestComplete(qid) then return false end
    return not U.HasItem(item)
end

-- A guide may list an "objective" the quest does not have (the wiki lists a provided item too): once the quest is in
-- the log and the client says how many objectives it has, a step numbered past them can never tick and is dropped
-- (owner, 2026-12-03: the arrow darted between two places for the Wildmane Cleansing's one objective).
function C.NoSuchObjective(step)
    if step.action ~= "C" or not (step.qid and tonumber(step.qo)) then return false end
    local q = step.qid[1]
    if not (U.IsOnQuest(q) and C_QuestLog and C_QuestLog.GetQuestObjectives) then return false end
    local ok, objs = pcall(C_QuestLog.GetQuestObjectives, q)
    local count = ok and type(objs) == "table" and #objs or 0
    return count > 0 and tonumber(step.qo) > count
end

-- Whether a step should be shown at all for this character
-- `atLevel` asks the question for another level (Core/Progress.lua: would this step open at its level gate?)
function C.StepApplies(step, atLevel)
    -- "Only goals that give exp": a grey quest's steps are left out of the guide being followed (Core/AutoRoute.lua XPSkipped)
    local cand = NS.Progress and NS.Progress.xpCandidates
    if cand and step.qid and cand[step.qid[1]] and NS.Auto and NS.Auto.XPSkipped and NS.Auto.XPSkipped(step.qid[1]) then return false end
    if step.class and not C.ClassMatch(step.class) then return false end
    if step.race and not C.RaceMatch(step.race) then return false end
    if step.faction and not C.FactionMatch(step.faction) then return false end
    if step.prof and not C.ProfMatch(step.prof) then return false end
    if NS.QuestReq and step.qid and not C.TradeMatch(step.qid[1]) then return false end
    if NS.QuestRare and step.qid and C.NeedsRareItem(step.qid[1]) then return false end
    if C.NoSuchObjective(step) then return false end
    -- one guide line may name several versions of a quest: it goes only when all of them are closed
    if NS.QuestGone and step.qid and step.action ~= "L" then
        local open = false
        for _, q in ipairs(step.qid) do if not C.Gone(q) then open = true break end end
        if not open then return false end
    end
    if step.minlevel and (atLevel or U.PlayerLevel()) < step.minlevel and step.action ~= "L" then return false end
    -- PRE: prerequisite quest(s) must be turned in.  A ";" list is an OR set (any one of them opens the quest, the wiki's `previous`
    -- links); a "&" list needs all of them.  Requiring all of an OR set hid steps the player could actually take.
    -- A prerequisite the player skipped (/cr skip, Core/Skip.lua) is never done: the step then opens only if that
    -- one was a soft lead-in (breadcrumb, optional), which no longer counts.
    local skipped
    local need = step.pre and C.HardPre(step)
    local pre = need and #need > 0 and not hasOwnQuest(step.qid)
    if pre and NS.Skip then skipped = NS.Skip.PreOpen(step, pre_ok) end
    if skipped == false then return false end
    if skipped == nil and pre then
        if step.pre.andor == "and" then
            for _, q in ipairs(need) do if not pre_ok(q) then return false end end
        else
            local any = false
            for _, q in ipairs(need) do if pre_ok(q) then any = true break end end
            if not any then return false end
        end
    end
    -- ACTIVE: only while on quest
    if step.active then
        local neg = step.active < 0
        local q = math.abs(step.active)
        local on = U.IsOnQuest(q)
        if neg and on then return false end
        if not neg and not on then return false end
    end
    -- AVAILABLE: hide once quest done
    if step.available and U.IsQuestComplete(step.available) then return false end
    -- QO / other tags ignored for applicability
    return true
end
