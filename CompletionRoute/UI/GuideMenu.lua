-- CompletionRoute :: UI/GuideMenu.lua
-- Guide browser: collapsible tree of Category (type) -> area/sub-folder -> guide.
-- Guides whose title carries a folder path use it; the rest group by zone.
-- Typing in the filter box switches to a flat search across all guides.
-- On top of the tree sits "Recent": the routes this character has finished steps in, most recently used first
-- (Core/Progress.lua P.RecentList, a small saved table: no guide is parsed for it).
-- The level box under the search field drives Core/Recommend.lua: the "Recommended" section, the "Only routes for this
-- level" filter and the "Group by level" tree all read the same cached per-level ranking, which never parses guide steps.
-- The numbers on the right are QUESTS (Core/QuestCounts.lua, docs/QUEST_COUNTS.md): a route shows how many of its
-- quests are done out of how many it has, a folder the same with each quest id counted once, and the line under the
-- scope buttons the total for this client.  Inside a folder the routes are in a natural order (M.RouteLess).
local ADDON, NS = ...
local U, G, P, Rec, QC = NS.Util, NS.Guide, NS.Progress, NS.Recommend, NS.QuestCounts
local M = {}
NS.GuideMenu = M

local f = CreateFrame("Frame", "CompletionRouteGuideMenu", UIParent, "BackdropTemplate")
f:SetSize(480, 560)
f:SetPoint("CENTER")
f:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", tile = true, tileSize = 16, edgeSize = 12, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
f:SetBackdropColor(0.05, 0.05, 0.08, 0.95)
f:SetBackdropBorderColor(0.3, 0.6, 0.9, 0.9)
f:SetMovable(true); f:EnableMouse(true); f:RegisterForDrag("LeftButton"); f:SetClampedToScreen(true)
f:SetScript("OnDragStart", f.StartMoving); f:SetScript("OnDragStop", f.StopMovingOrSizing)
f:SetFrameStrata("DIALOG")
f:Hide()
tinsert(UISpecialFrames, "CompletionRouteGuideMenu")

local title = f:CreateFontString(nil, "OVERLAY", U.Font("Large"))
title:SetPoint("TOPLEFT", 14, -10); title:SetText("Guides")
-- left aligned and cut short of the tick boxes (owner, 2026-12-02: centred, it covered "Batch quests")
title:SetWidth(180); title:SetJustifyH("LEFT"); title:SetWordWrap(false)
local close = CreateFrame("Button", nil, f, "UIPanelCloseButton"); close:SetPoint("TOPRIGHT", -2, -2)

-- Scope selector: whose progress the numbers below are about.  Four settings, narrow to wide (this character, this
-- server, this game type, all characters), as a row of four buttons with the chosen one lit and one line under it
-- that says in words whose progress counts.  (Until 2026-11-11 this was a coloured label with two small arrows and a
-- grey 10 pt hint; in play it read as a title, not as a setting.)
local scope = CreateFrame("Frame", "CompletionRouteGuideMenuScope", f)
scope:SetSize(452, 42); scope:SetPoint("TOPLEFT", 14, -34)
scope:EnableMouse(true)
local SCOPE_SHORT = { char = "Character", realm = "Server", flavor = "Game type", account = "Account" }
local SCOPE_RGB = { char = { 1, 0.82, 0 }, realm = { 0.49, 0.87, 0.56 }, flavor = { 1, 0.62, 0.24 }, account = { 0.24, 0.78, 1 } }
local scopeHint = f:CreateFontString(nil, "OVERLAY", U.Font("Small"))
scopeHint:SetPoint("TOPLEFT", scope, "TOPLEFT", 2, -27); scopeHint:SetPoint("RIGHT", scope, "RIGHT", -2, 0)
scopeHint:SetJustifyH("LEFT"); scopeHint:SetWordWrap(false); scopeHint:SetTextColor(0.8, 0.8, 0.8)

local function scopeIndex()
    local cur = NS.Account and NS.Account.Scope() or "char"
    for i, sc in ipairs(NS.Account.SCOPES) do if sc == cur then return i end end
    return 1
end
local function setScope(sc)
    if NS.Account.Scope() == sc then return end
    NS.Account.SetScope(sc)
    M.UpdateScopeLabel()
    M.RescanCompletion()
    if NS.Progress and NS.Progress.guide then NS.Progress.Refresh(true) end
    M.Refresh()
end
local function stepScope(delta)
    local list = NS.Account.SCOPES
    setScope(list[math.min(#list, math.max(1, scopeIndex() + delta))])
end
local function scopeTip(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText("Whose progress counts?")
    for _, sc in ipairs(NS.Account.SCOPES) do
        local cur = sc == NS.Account.Scope()
        GameTooltip:AddLine(("%s%s|r - %s"):format(cur and "|cff00ff00" or "|cffaaaaaa", NS.Account.ScopeLabel(sc), NS.Account.ScopeDetail(sc)), 1, 1, 1, true)
    end
    GameTooltip:AddLine("Widens or narrows the quest counts (the total, the folders, the guides) and which steps are skipped as already done.", 0.6, 0.6, 0.6, true)
    if not QC.OthersCount() then
        GameTooltip:AddLine("The option \"also match by quest ID across different guides\" is off: other characters' quests do not tick steps, so they are not counted here either.", 1, 0.6, 0, true)
    end
    GameTooltip:Show()
end

local scopeButtons = {}
local SCOPE_ORDER = { "char", "realm", "flavor", "account" }
for i, sc in ipairs(SCOPE_ORDER) do
    local b = CreateFrame("Button", nil, scope)
    b:SetSize(110, 22); b:SetPoint("TOPLEFT", scope, "TOPLEFT", (i - 1) * 114, 0)
    b.bg = b:CreateTexture(nil, "BACKGROUND"); b.bg:SetAllPoints()
    b.line = b:CreateTexture(nil, "BORDER"); b.line:SetPoint("BOTTOMLEFT"); b.line:SetPoint("BOTTOMRIGHT"); b.line:SetHeight(2)
    b.label = b:CreateFontString(nil, "OVERLAY", U.Font("Title"))
    b.label:SetPoint("CENTER", 0, 1); b.label:SetText(SCOPE_SHORT[sc])
    local hl = b:CreateTexture(nil, "HIGHLIGHT"); hl:SetAllPoints(); hl:SetColorTexture(1, 1, 1, 0.08)
    b.scope = sc
    b:SetScript("OnClick", function(self) setScope(self.scope) end)
    b:SetScript("OnEnter", scopeTip)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    scopeButtons[sc] = b
end

function M.UpdateScopeLabel()
    if not (NS.Account and NS.Account.SCOPES) then return end
    local cur = NS.Account.Scope()
    for sc, b in pairs(scopeButtons) do
        local c = SCOPE_RGB[sc]
        if sc == cur then
            b.bg:SetColorTexture(c[1], c[2], c[3], 0.28); b.line:SetColorTexture(c[1], c[2], c[3], 1)
            b.label:SetTextColor(1, 1, 1)
        else
            b.bg:SetColorTexture(1, 1, 1, 0.05); b.line:SetColorTexture(1, 1, 1, 0.12)
            b.label:SetTextColor(0.62, 0.62, 0.62)
        end
    end
    -- owner's wording (2026-11-12): "Includes all progress from ..." rather than "Progress counts for ..."
    local who = (cur == "char") and ((NS.Account.me and NS.Account.DisplayName(NS.Account.me)) or "this character") or NS.Account.ScopeDetail(cur)
    scopeHint:SetText("Includes all progress from " .. who .. ".")
end
scope:SetScript("OnEnter", scopeTip)
scope:SetScript("OnLeave", function() GameTooltip:Hide() end)
scope:SetScript("OnMouseWheel", function(_, delta) stepScope(delta) end)
scope:EnableMouseWheel(true)

-- The total for this client, under the scope line: "Quests done: 312 of 4,268" for the characters the scope covers
-- (owner's request, 2026-11-13: "0 completed" on a folder meant routes, and read as "you have done no quests").
-- Everything below it sits TOTAL_H lower than it did.
local TOTAL_H = 20
local totalLine = f:CreateFontString(nil, "OVERLAY", U.Font("Title"))
totalLine:SetPoint("TOPLEFT", 16, -80); totalLine:SetPoint("RIGHT", f, "RIGHT", -16, 0)
totalLine:SetJustifyH("LEFT"); totalLine:SetWordWrap(false)

local search = CreateFrame("EditBox", nil, f, "InputBoxTemplate")
search:SetSize(220, 20); search:SetPoint("TOPLEFT", 18, -84 - TOTAL_H); search:SetAutoFocus(false)
search:SetScript("OnTextChanged", function() M.Refresh() end)
local searchLabel = f:CreateFontString(nil, "OVERLAY", U.Font("Small"))
searchLabel:SetPoint("LEFT", search, "RIGHT", 6, 0); searchLabel:SetText("search")

-- ---------------------------------------------------------------------------
-- Level control: the level the whole list is about.  Follows your own level until you pick another; profile.guideList.
-- ---------------------------------------------------------------------------
local function listPrefs()
    local p = NS.db.profile
    p.guideList = p.guideList or { onlyLevel = false, groupByLevel = false }
    return p.guideList
end
local function myLevel() return math.floor(UnitLevel("player") or 1) end
-- the level being viewed: the typed/stepped one, or your own
function M.ViewLevel()
    local v = tonumber(listPrefs().level)
    return Rec.ClampLevel(v or myLevel())
end
-- nil (or your own level) = follow the character as it levels up
function M.SetViewLevel(v)
    local p = listPrefs()
    v = tonumber(v)
    if v then v = Rec.ClampLevel(v) end
    p.level = (v and v ~= myLevel()) and v or nil
    M.UpdateLevelControls()
    M.Refresh()
end

local levelLabel = f:CreateFontString(nil, "OVERLAY", U.Font("Small"))
levelLabel:SetPoint("TOPLEFT", 18, -113 - TOTAL_H); levelLabel:SetText("Level")
local function levelStep(delta) M.SetViewLevel(M.ViewLevel() + delta) end
-- the button labels are in the addon's fonts (UI/GuideFrame.lua GF.ButtonFonts), so they follow the Text size option
local levelButtons = {}
local function smallButton(text, width, x, onClick, tip)
    local b = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    b:SetSize(width, 22); b:SetPoint("TOPLEFT", x, -108 - TOTAL_H); b:SetText(text)
    b.minW = width
    if NS.GuideFrame and NS.GuideFrame.ButtonFonts then NS.GuideFrame.ButtonFonts(b) end
    levelButtons[#levelButtons + 1] = b
    b:SetScript("OnClick", onClick)
    if tip then
        b:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT") GameTooltip:SetText(tip, 1, 1, 1, 1, true) GameTooltip:Show()
        end)
        b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    end
    return b
end
smallButton("-", 24, 62, function() levelStep(-1) end, "One level lower")
local levelBox = CreateFrame("EditBox", nil, f, "InputBoxTemplate")
levelBox:SetSize(36, 22); levelBox:SetPoint("TOPLEFT", 92, -108 - TOTAL_H); levelBox:SetAutoFocus(false)
levelBox:SetMaxLetters(3)
if levelBox.SetNumeric then levelBox:SetNumeric(true) end
levelBox:SetScript("OnTextChanged", function(self, userInput)
    if not userInput then return end
    local n = tonumber(self:GetText())
    if n and n >= 1 then M.SetViewLevel(n) end
end)
levelBox:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
levelBox:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
levelBox:SetScript("OnEditFocusLost", function() M.UpdateLevelControls() end)
smallButton("+", 24, 134, function() levelStep(1) end, "One level higher")
local current = smallButton("Current", 70, 162, function() M.SetViewLevel(nil) end, "Back to your character's current level")
-- hung from the Current button (8 px right of it, where it always sat), so a wider label pushes it along
local levelHint = f:CreateFontString(nil, "OVERLAY", U.Font("Small"))
levelHint:SetPoint("LEFT", current, "RIGHT", 8, 0); levelHint:SetTextColor(0.75, 0.75, 0.75)

-- The option boxes scroll with the list (owner, 2026-12-10): they sit in the scroll content, under a heading bar.
-- Offsets inside that content run from the heading's top; the list starts under the level filter row.
local HEAD_H = 26                   -- the heading bar, in content coordinates
local SCROLL_Y = 133 + TOTAL_H      -- window y where the scrollable area starts: the first option box's row
local LIST_TOP = (248 - 133) + HEAD_H + 24 + 10   -- below the level filter row (its row is 248 in window terms)
local scroll = CreateFrame("ScrollFrame", "CompletionRouteGuideMenuScroll", f, "UIPanelScrollFrameTemplate")
scroll:SetPoint("TOPLEFT", 12, -SCROLL_Y); scroll:SetPoint("BOTTOMRIGHT", -30, 12)
M.scroll = scroll
local content = CreateFrame("Frame", nil, scroll)
content:SetSize(420, 10)
scroll:SetScrollChild(content)
local heading = CreateFrame("Frame", nil, content)
heading:SetPoint("TOPLEFT", 0, 0); heading:SetPoint("TOPRIGHT", 0, 0); heading:SetHeight(HEAD_H)
local headBg = heading:CreateTexture(nil, "BACKGROUND")
headBg:SetAllPoints(); headBg:SetColorTexture(0.42, 0.32, 0.08, 0.95)
local headText = heading:CreateFontString(nil, "OVERLAY", U.Font("Small"))
headText:SetPoint("LEFT", 8, 0); headText:SetText("Options"); headText:SetTextColor(1, 0.82, 0.3)

local function viewCheck(name, x, label, tip, getKey)
    local cb = CreateFrame("CheckButton", name, content, "UICheckButtonTemplate")
    cb:SetSize(24, 24); cb:SetPoint("TOPLEFT", x, -(248 - 133 + HEAD_H))
    local fs = f:CreateFontString(nil, "OVERLAY", U.Font("Small"))
    fs:SetPoint("LEFT", cb, "RIGHT", 2, 0); fs:SetText(label)
    cb.label = fs
    cb:SetScript("OnClick", function(self)
        listPrefs()[getKey] = self:GetChecked() and true or false
        M.Refresh()
    end)
    cb:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT") GameTooltip:SetText(tip, 1, 1, 1, 1, true) GameTooltip:Show()
    end)
    cb:SetScript("OnLeave", function() GameTooltip:Hide() end)
    return cb
end
local onlyLevel = viewCheck("CompletionRouteGuideMenuOnlyLevel", 14, "Only guides for this level",
    "Hide every guide that does not fit the level in the box: its bracket contains that level, or (professions) its skill band contains your skill. Guides with no level data are hidden too.", "onlyLevel")
local GROUP_X = 262
local groupLevel = viewCheck("CompletionRouteGuideMenuGroupLevel", GROUP_X, "Sort into level brackets",
    "Split each category's routes into level brackets, each holding its routes. Routes with no level go under Any level.", "groupByLevel")

-- Owner spec 2026-12-09: no Advanced toggle.  The list shows the route CATEGORIES (Core/AutoRoute.lua).  Expanding a
-- category shows "Auto: closest" first (routes to the closest thing not done), then that category's own routes, so a
-- player can choose a goal.  The level filter boxes apply to those routes.
-- Owner spec 2026-11-28: "Batch" ticks several nearby quests together (Core/AutoRoute.lua A.BatchOn).
local batch = CreateFrame("CheckButton", "CompletionRouteGuideMenuBatch", f, "UICheckButtonTemplate")
batch:SetSize(20, 20); batch:SetPoint("RIGHT", advLabel, "LEFT", -10, 0)
local batchLabel = f:CreateFontString(nil, "OVERLAY", U.Font("Small"))
batchLabel:SetPoint("RIGHT", batch, "LEFT", -2, 0); batchLabel:SetText("Batch quests")
batch:SetScript("OnClick", function(self) if NS.Auto then NS.Auto.SetBatch(self:GetChecked() and true or false) end M.Refresh() end)
batch:SetScript("OnEnter", function(self)
    if not GameTooltip then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText("Batch quests")
    GameTooltip:AddLine("Take every open quest in your zone (or the quest's destination zone) at once instead of one at a time. Dungeons always gather all their quests first.", 1, 1, 1, true)
    GameTooltip:Show()
end)
batch:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)

-- Owner, 2026-12-02: only goals that still give experience (Core/AutoRoute.lua A.Offer, A.XPSkipped)
local xpOnly = CreateFrame("CheckButton", "CompletionRouteGuideMenuXPOnly", content, "UICheckButtonTemplate")
xpOnly:SetSize(24, 24); xpOnly:SetPoint("TOPLEFT", 14, -(133 - 133 + HEAD_H))
local xpLabel = content:CreateFontString(nil, "OVERLAY", U.Font("Small"))
xpLabel:SetPoint("LEFT", xpOnly, "RIGHT", 2, 0); xpLabel:SetText("Only goals that give exp")
xpOnly:SetScript("OnClick", function(self) if NS.Auto then NS.Auto.SetXPOnly(self:GetChecked() and true or false) end M.Refresh() end)
xpOnly:SetScript("OnEnter", function(self)
    if not GameTooltip then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText("Only goals that give exp")
    GameTooltip:AddLine("The Quests route leaves out grey (low level) quests. Untick it to go back and finish everything.", 1, 1, 1, true)
    GameTooltip:Show()
end)
xpOnly:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)

-- Owner, 2026-12-02: raid symbols on the step's NPCs (UI/Beacon.lua), beside the XP box
local mark = CreateFrame("CheckButton", "CompletionRouteGuideMenuMark", content, "UICheckButtonTemplate")
mark:SetSize(24, 24); mark:SetPoint("TOPLEFT", GROUP_X, -(133 - 133 + HEAD_H))
local markLabel = content:CreateFontString(nil, "OVERLAY", U.Font("Small"))
markLabel:SetPoint("LEFT", mark, "RIGHT", 2, 0); markLabel:SetText("Mark target NPCs")
mark:SetScript("OnClick", function(self) if NS.Beacon then NS.Beacon.SetMarking(self:GetChecked() and true or false) end end)
mark:SetScript("OnEnter", function(self)
    if not GameTooltip then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText("Mark target NPCs")
    GameTooltip:AddLine("Puts a raid symbol on the NPCs and creatures your step names, when their nameplate shows or you mouse over or target them.", 1, 1, 1, true)
    GameTooltip:Show()
end)
mark:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)

-- Owner, 2026-12-02: list everything doable in the same spot (Core/Progress.lua P.FindTogether); its own row
local steps = CreateFrame("CheckButton", "CompletionRouteGuideMenuBatchSteps", content, "UICheckButtonTemplate")
steps:SetSize(24, 24); steps:SetPoint("TOPLEFT", 14, -(156 - 133 + HEAD_H))
local stepsLabel = content:CreateFontString(nil, "OVERLAY", U.Font("Small"))
stepsLabel:SetPoint("LEFT", steps, "RIGHT", 2, 0); stepsLabel:SetText("Batch steps")
steps:SetScript("OnClick", function(self) NS.Progress.SetBatchSteps(self:GetChecked() and true or false) end)
steps:SetScript("OnEnter", function(self)
    if not GameTooltip then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText("Batch steps")
    GameTooltip:AddLine("Lists everything you can work on in the same spot under the current step.", 1, 1, 1, true)
    GameTooltip:Show()
end)
steps:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)

-- Owner, 2026-12-02: click through quest dialogue (Core/QuestAuto.lua), beside Batch steps
local talk = CreateFrame("CheckButton", "CompletionRouteGuideMenuDialogue", content, "UICheckButtonTemplate")
talk:SetSize(24, 24); talk:SetPoint("TOPLEFT", GROUP_X, -(156 - 133 + HEAD_H))
local talkLabel = content:CreateFontString(nil, "OVERLAY", U.Font("Small"))
talkLabel:SetPoint("LEFT", talk, "RIGHT", 2, 0); talkLabel:SetText("Auto quest dialogue")
talk:SetScript("OnClick", function(self) NS.QuestAuto.SetDialogue(self:GetChecked() and true or false) end)
talk:SetScript("OnEnter", function(self)
    if not GameTooltip then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText("Auto quest dialogue")
    GameTooltip:AddLine("Accepts and turns in quests as you talk to NPCs. A choice of rewards is left to you. Hold Shift to read a quest yourself.", 1, 1, 1, true)
    GameTooltip:Show()
end)
talk:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)

-- Owner, 2026-12-03: wear better pieces automatically (UI/ItemScore.lua); its own row
local equip = CreateFrame("CheckButton", "CompletionRouteGuideMenuAutoEquip", content, "UICheckButtonTemplate")
equip:SetSize(24, 24); equip:SetPoint("TOPLEFT", 14, -(179 - 133 + HEAD_H))
local equipLabel = content:CreateFontString(nil, "OVERLAY", U.Font("Small"))
equipLabel:SetPoint("LEFT", equip, "RIGHT", 2, 0); equipLabel:SetText("Auto equip upgrades")
equip:SetScript("OnClick", function(self) if NS.AutoEquip then NS.AutoEquip.Set(self:GetChecked() and true or false) end end)
equip:SetScript("OnEnter", function(self)
    if not GameTooltip then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText("Auto equip upgrades")
    GameTooltip:AddLine("Wears bag items with a higher item level in your class's armor type (and better neck, rings, cloak, or a weapon of the same kind). Bind-on-equip pieces only with the box below; not in combat.", 1, 1, 1, true)
    GameTooltip:Show()
end)
equip:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)

-- Owner, 2026-12-03: bind-on-equip pieces are an option under Auto equip
local boe = CreateFrame("CheckButton", "CompletionRouteGuideMenuAutoEquipBoE", content, "UICheckButtonTemplate")
boe:SetSize(24, 24); boe:SetPoint("TOPLEFT", 34, -(202 - 133 + HEAD_H))
local boeLabel = content:CreateFontString(nil, "OVERLAY", U.Font("Small"))
boeLabel:SetPoint("LEFT", boe, "RIGHT", 2, 0); boeLabel:SetText("Include bind on equip")
boe:SetScript("OnClick", function(self) if NS.AutoEquip then NS.AutoEquip.SetBoE(self:GetChecked() and true or false) end end)
boe:SetScript("OnEnter", function(self)
    if not GameTooltip then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText("Include bind on equip")
    GameTooltip:AddLine("Auto equip may wear pieces that become bound to you. This cannot be undone. Green and below are bound without asking; rare and better still ask you.", 1, 1, 1, true)
    GameTooltip:Show()
end)
boe:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)

-- Owner, 2026-12-03: abandon quests that give no XP, while "Only goals that give exp" is ticked
local drop = CreateFrame("CheckButton", "CompletionRouteGuideMenuAbandon", content, "UICheckButtonTemplate")
drop:SetSize(24, 24); drop:SetPoint("TOPLEFT", GROUP_X, -(202 - 133 + HEAD_H))
local dropLabel = content:CreateFontString(nil, "OVERLAY", U.Font("Small"))
dropLabel:SetPoint("LEFT", drop, "RIGHT", 2, 0); dropLabel:SetText("Abandon no-XP quests")
drop:SetScript("OnClick", function(self) if NS.QuestAuto then NS.QuestAuto.SetAbandonGrey(self:GetChecked() and true or false) end end)
drop:SetScript("OnEnter", function(self)
    if not GameTooltip then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText("Abandon no-XP quests")
    GameTooltip:AddLine("With \"Only goals that give exp\" ticked, abandons grey quests you have not finished. Keeps class, profession, group and item quests and ones leading to quests that still give XP. Cannot be undone.", 1, 1, 1, true)
    GameTooltip:Show()
end)
drop:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)

-- Owner, 2026-12-03: pick the quest reward (UI/ItemScore.lua PickReward), beside Auto equip
local reward = CreateFrame("CheckButton", "CompletionRouteGuideMenuReward", content, "UICheckButtonTemplate")
reward:SetSize(24, 24); reward:SetPoint("TOPLEFT", GROUP_X, -(179 - 133 + HEAD_H))
local rewardLabel = content:CreateFontString(nil, "OVERLAY", U.Font("Small"))
rewardLabel:SetPoint("LEFT", reward, "RIGHT", 2, 0); rewardLabel:SetText("Auto pick rewards")
reward:SetScript("OnClick", function(self) if NS.db then NS.db.profile.autoChooseReward = self:GetChecked() and true or false end end)
reward:SetScript("OnEnter", function(self)
    if not GameTooltip then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText("Auto pick rewards")
    GameTooltip:AddLine("At a turn-in, takes the reward that is an upgrade; if none is, the one worth the most to a vendor. Works with Auto quest dialogue; hold Shift to choose yourself.", 1, 1, 1, true)
    GameTooltip:Show()
end)
reward:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)

-- Group quests / elite mobs: off by default for solo leveling
local groupContent = CreateFrame("CheckButton", "CompletionRouteGuideMenuGroupContent", content, "UICheckButtonTemplate")
groupContent:SetSize(24, 24); groupContent:SetPoint("TOPLEFT", 14, -(225 - 133 + HEAD_H))
local groupContentLabel = content:CreateFontString(nil, "OVERLAY", U.Font("Small"))
groupContentLabel:SetPoint("LEFT", groupContent, "RIGHT", 2, 0); groupContentLabel:SetText("Group content")
groupContent:SetScript("OnClick", function(self) if NS.Auto and NS.Auto.SetGroupContent then NS.Auto.SetGroupContent(self:GetChecked() and true or false) end M.Refresh() end)
groupContent:SetScript("OnEnter", function(self)
    if not GameTooltip then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText("Group content")
    GameTooltip:AddLine("Includes elite, group, and dungeon quest or instance items in Quests, Items, and auto quest dialogue. Leave unticked for solo leveling.", 1, 1, 1, true)
    GameTooltip:Show()
end)
groupContent:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)


local function setShown(w, show) if show then w:Show() else w:Hide() end end
function M.UpdateLevelControls()
    if not NS.db then return end
    local v = M.ViewLevel()
    if not (levelBox.HasFocus and levelBox:HasFocus()) then levelBox:SetText(tostring(v)) end
    levelHint:SetText(v == myLevel() and "your level" or ("your level: " .. myLevel()))
    local prefs = listPrefs()
    batch:SetChecked(NS.Auto and NS.Auto.BatchOn() or false)
    xpOnly:SetChecked((NS.Auto and NS.Auto.XPOnly()) and true or false)
    local canMark = NS.Beacon and NS.Beacon.CanMark() and true or false
    mark:SetChecked(canMark and NS.Beacon.MarkingOn() or false)
    if mark.SetEnabled then mark:SetEnabled(canMark) end
    markLabel:SetText("Mark target NPCs")
    setShown(mark, canMark); setShown(markLabel, canMark)
    steps:SetChecked((NS.Progress and NS.Progress.BatchStepsOn and NS.Progress.BatchStepsOn()) and true or false)
    talk:SetChecked((NS.QuestAuto and NS.QuestAuto.DialogueOn and NS.QuestAuto.DialogueOn()) and true or false)
    equip:SetChecked((NS.AutoEquip and NS.AutoEquip.On()) and true or false)
    reward:SetChecked((NS.db.profile.autoChooseReward) and true or false)
    boe:SetChecked((NS.AutoEquip and NS.AutoEquip.BoE()) and true or false)
    drop:SetChecked(NS.db.profile.autoAbandonGrey and true or false)
    groupContent:SetChecked((NS.Auto and NS.Auto.GroupContentOn and NS.Auto.GroupContentOn()) and true or false)
    if f.SetHeight then f:SetHeight(590) end
    -- Keep every checkbox row visible and never overlap it with the level-filter row
    for _, w in ipairs({ steps, stepsLabel, talk, talkLabel, xpOnly, xpLabel, equip, equipLabel, reward, rewardLabel, boe, boeLabel, drop, dropLabel, groupContent, groupContentLabel }) do
        setShown(w, true)
    end
    onlyLevel:SetChecked(prefs.onlyLevel and true or false)
    groupLevel:SetChecked(prefs.groupByLevel and true or false)
    for _, cb in ipairs({ onlyLevel, groupLevel }) do
        setShown(cb, true); setShown(cb.label, true)
    end
    -- the labels grow with the text size: the buttons fit their labels, and the second tick box moves right of the
    -- first one's label when that runs past where it sits
    if NS.GuideFrame and NS.GuideFrame.FitButton then for _, b in ipairs(levelButtons) do NS.GuideFrame.FitButton(b) end end
    local lw = onlyLevel.label.GetStringWidth and onlyLevel.label:GetStringWidth()
    if type(lw) == "number" then
        groupLevel:ClearAllPoints()
        groupLevel:SetPoint("TOPLEFT", math.max(GROUP_X, math.ceil(14 + 24 + 2 + lw + 16)), -(248 - 133 + HEAD_H))
    end
end


local buttons = {}
local ROW_H = 22      -- 20 px until the list text grew from 10 pt to 12 pt
local expanded = {}   -- [nodePath] = true
-- "Recommended" starts open: one leveling, one nearest-quests and one gold pick for your level
local REC_PATH = "\\Recommended"
expanded[REC_PATH] = true
-- "Recent" starts open too: it is what the player came back for
local RECENT_PATH = "\\Recent"
expanded[RECENT_PATH] = true

local function srcColor(src)
    if src == "CompletionRoute" then return "|cff3ec6ff" end
    return "|cffaaaaaa"
end

-- Normalize a category segment: "LEVELING" / "Leveling Guides" -> "Leveling"; merge singular/plural
local CAT_ALIAS = { Quest = "Quests", Dungeon = "Dungeons", Reputations = "Reputation", Daily = "Dailies",
    Profession = "Professions", Title = "Titles", Event = "Events", Achievement = "Achievements" }
local function normCat(s)
    s = (s or "Other"):gsub("%s+Guides$", "")
    s = s:lower():gsub("^%l", string.upper):gsub("%s%l", string.upper)
    return CAT_ALIAS[s] or s
end

-- Category display order; anything else lands after, alphabetical
local REC_CAT = "Recommended"     -- style key; the row reads "Recommended" (or "Recommended for level N")
local RECENT_CAT = "Recent"
local CAT_ORDER = { [RECENT_CAT] = -2, [REC_CAT] = 0, Leveling = 1, Quests = 2, Dungeons = 3, Dailies = 4, Daily = 4, Items = 5, Professions = 6, Profession = 6,
    Reputation = 7, Reputations = 7, Achievements = 8, Achievement = 8, Titles = 9, ["Pets & Mounts"] = 10, Events = 11, ["Legacy Points"] = 12 }

-- Per-category icon + tint (TBC-era icons only). Rendered inline via |T escapes.
local CAT_STYLE = {
    [RECENT_CAT] = { icon = "Interface\\Icons\\INV_Misc_PocketWatch_01", color = "9fd0ff" },
    [REC_CAT]  = { icon = "Interface\\Icons\\Ability_Tracking",           color = "7ddf8f" },
    Leveling   = { icon = "Interface\\Icons\\INV_Misc_Map_01",           color = "ffd200" },
    Quests     = { icon = "Interface\\GossipFrame\\AvailableQuestIcon",   color = "ffee66" },
    Dungeons   = { icon = "Interface\\Icons\\INV_Misc_Head_Dragon_01",   color = "ff6a5a" },
    Dailies    = { icon = "Interface\\Icons\\INV_Misc_Note_01",          color = "6ac9ff" },
    Items      = { icon = "Interface\\Icons\\INV_Misc_Bag_10",           color = "a335ee" },
    Professions = { icon = "Interface\\Icons\\Trade_BlackSmithing",       color = "ff9e3d" },
    Reputation = { icon = "Interface\\Icons\\INV_BannerPVP_02",          color = "b48cff" },
    Achievements = { icon = "Interface\\Icons\\INV_Crown_02",            color = "ffc94d" },
    Titles     = { icon = "Interface\\Icons\\INV_Crown_02",              color = "ffc94d" },
    ["Pets & Mounts"] = { icon = "Interface\\Icons\\Ability_Mount_RidingHorse", color = "7ddf8f" },
    Events     = { icon = "Interface\\Icons\\INV_Misc_Gift_01",          color = "5ad9c9" },
    ["Legacy Points"] = { icon = "Interface\\Icons\\INV_Misc_Map_01",  color = "c9a0ff" },   -- WoW Forever only
    Band       = { icon = "Interface\\Icons\\INV_Misc_Map_01",           color = "cfe3ff" },
}
local DEFAULT_STYLE = { icon = "Interface\\Icons\\INV_Misc_QuestionMark", color = "cccccc" }
local FOLDER_ICON = "Interface\\Icons\\INV_Misc_Bag_08"
local function catStyle(name) return CAT_STYLE[name] or DEFAULT_STYLE end
local function tex(path, size) return ("|T%s:%d:%d:0:-1|t"):format(path, size or 16, size or 16) end

-- Path of a guide inside the tree: { "Leveling", "Starter Guides (1-12)" } (leaf shown separately)
local function guidePath(g)
    local cat = normCat(g.type)
    -- a class guide (Hunter pets) sits in its class folder, above the type folder; an event guide sits under Events
    if g.classFolder then return { g.classFolder, cat } end
    if g.eventKey then return { cat } end
    -- g.folder overrides the zone folder (the generated leveling spine lists its guides under "Leveling (generated)")
    local area = g.folder or g.goldKind or g.prof or g.zone
    if type(area) == "number" then local mi = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(area) area = mi and mi.name end
    return { cat, tostring(area or (g.source == "CompletionRoute" and "CompletionRoute" or "Other")) }
end

-- ---------------------------------------------------------------------------
-- "Recommended" (owner's request, 2026-11-12; it replaced the "For level N" section of per-category picks): the quest
-- routes that fit the level in the box and that this character has not finished, CLOSEST FIRST.  Closeness is the
-- travel time from where you stand to the route's zone, all of them priced by one graph search (Router.TravelRow); a
-- route in the zone you are in, or in a zone that contains it, counts as 0, and the first REC_PRICED are priced again
-- to their first step (that parses those guides).  A spine part and the zone guide it is made from are one entry (the
-- spine one: it chains on to the next route).  Gold, profession, dungeon and other routes stay in their own folders.
-- Cached for 30 s and until the level, your zone or the guide list changes.
-- ---------------------------------------------------------------------------
local REC_SHOWN, REC_PRICED = 10, 6
local REC_TYPES = { Leveling = true, Quests = true }
local REC_WIDE = 20       -- a zone route the leveling chain does not place, wider than this many levels, is not a pick
local recCache = { key = nil, at = -1e9, list = {} }

-- [zone guide id] = { spine guide, ... } of the leveling chain(s) this character can follow.  The chain places every
-- zone part in a level band.  A zone route's own range can be misleading: a "both factions" zone route spans every
-- level its neutral quests have ("Winterspring Quests 1-60", which the chain puts at 54-60), so Recommended asks the
-- chain (owner's report, 2026-11-12: a new character was offered Winterspring and Duskwood).
local spineOf, spineN = {}, -1
local function spineParts()
    if spineN == #G.list then return spineOf end
    spineOf, spineN = {}, #G.list
    local Cond = NS.Cond
    for _, id in ipairs(G.list) do
        local g = G.registry[id]
        if g and g.part and (not Cond or not Cond.FactionMatch or Cond.FactionMatch(g.faction)) then
            local l = spineOf[g.part]
            if not l then l = {} spineOf[g.part] = l end
            l[#l + 1] = g
        end
    end
    return spineOf
end
local function placedFor(g, level)
    local sp = spineParts()[g.id]
    if sp then
        for _, s in ipairs(sp) do
            if (s.minlevel or 0) <= level and level <= (s.maxlevel or 999) then return true end
        end
        return false
    end
    return ((g.maxlevel or level) - (g.minlevel or level)) <= REC_WIDE
end

-- the name a Recommended row shows: no level range and no chain number ("002. Zephras Isle Quests 1-5" ->
-- "Zephras Isle Quests"); the tooltip still has the full name
local function recName(g)
    return G.DisplayName(g)
end
M.RecName = recName

local function zoneWorld(mid)
    local HBD = NS.HBD
    if not (mid and HBD) then return nil end
    local x, y = 0.5, 0.5
    if U.EraToForever then x, y = U.EraToForever(mid, 0.5, 0.5) end
    local ok, wx, wy, inst = pcall(HBD.GetWorldCoordinatesFromZone, HBD, x, y, mid)
    if ok and wx then return { wx = wx, wy = wy, inst = inst } end
end

-- the player's map and every map that contains it: a route in any of them is "here"
local function hereMaps(map)
    local out, guard = {}, 0
    while map and map ~= 0 and guard < 6 do
        out[map] = true
        local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(map)
        map = info and info.parentMapID
        guard = guard + 1
    end
    return out
end

-- where a route stands in the leveling chain (spine ids end in its number), else after every chain route
local function chainIndex(g) return tonumber(tostring(g.id):match("^spine:.-:(%d+)$")) or math.huge end
local function byCloseness(x, y)
    local ex, ey = x.eta or math.huge, y.eta or math.huge
    if ex ~= ey then return ex < ey end
    local cx, cy = chainIndex(x.g), chainIndex(y.g)
    if cx ~= cy then return cx < cy end
    if x.score ~= y.score then return x.score > y.score end
    return (x.g.name or x.g.id) < (y.g.name or y.g.id)
end

-- ---------------------------------------------------------------------------
-- The order of routes inside a folder, and of the flat search results (owner's request, 2026-11-13)
-- ---------------------------------------------------------------------------
-- Until now a folder was sorted by lowest level, then by the raw name as text, so "Part 10/12" came before "Part 2/12"
-- and, once the shown names had lost their chain number, the Leveling list looked shuffled.  Now:
--   1. routes of the leveling chain come first, in chain order (the number their id ends in)
--   2. everything else by the name the row shows, with every number compared as a number: a zone's parts are next to
--      each other and run Part 1, 2, 3 ... 10, 11, 12, and "Cooking 1-75" comes before "Cooking 75-150".  Two series of
--      parts with the same shown name (a zone's both-factions route and its faction route) are not interleaved: the
--      both-factions series first, each in part order.  Gold routes keep their level range in the name they sort by
--      ("Mob Farming 10-15" before "Mob Farming 20-25"); the row does not show it.
--   3. ties: lowest level, then the full name, then the id (so the order never depends on the registration order)
-- The key is made once per route and kept (weak table), so a sort is plain string comparisons as before.
local function natural(str)
    return (str:lower():gsub("%d+", function(d) return #d < 8 and (("00000000"):sub(#d + 1) .. d) or d end))
end
local sortRecs = setmetatable({}, { __mode = "k" })
local function sortRec(g)
    local r = sortRecs[g]
    if r and r.name == g.name then return r end
    local name = tostring(g.name or g.id or "")
    local shown
    if g.type == "Gold" then shown = (name:gsub("%s*%(%s*[Aa]lliance%s*%)", "")):gsub("%s*%(%s*[Hh]orde%s*%)", "")
    else shown = G.DisplayName(g) end
    local key
    local base, k, n, rest = shown:match("^(.-)%s*%-%s*Part%s+(%d+)%s*/%s*(%d+)(.*)$")
    if base then
        -- which series of parts: the both-factions one or the faction one, how many parts it has, and whose parts
        -- they are (the route id without its part number: two zones can share a name, as the two Silvermoon Cities do)
        local own = (name:find("%(%s*[Aa]lliance%s*%)") or name:find("%(%s*[Hh]orde%s*%)")) and 1 or 0
        local series = tostring(g.id):match("^(.*):%d+$") or tostring(g.zone or "")
        key = natural(base) .. " #" .. own .. natural(n) .. " " .. natural(series) .. " /" .. natural(k) .. natural(rest)
    else
        key = natural(shown)
    end
    -- dungeon and raid routes by the instance's level, lowest first (owner, 2026-11-16: "a dungeons section"); the
    -- name only breaks a tie
    if g.type == "Dungeons" then key = natural(("%03d %03d "):format(tonumber(g.minlevel) or 999, tonumber(g.maxlevel) or 999)) .. key end
    r = { name = g.name, chain = chainIndex(g), key = key, min = tonumber(g.minlevel) or 999, full = natural(name), id = tostring(g.id) }
    sortRecs[g] = r
    return r
end
local function routeLess(a, b)
    local x, y = sortRec(a), sortRec(b)
    if x.chain ~= y.chain then return x.chain < y.chain end
    if x.key ~= y.key then return x.key < y.key end
    if x.min ~= y.min then return x.min < y.min end
    if x.full ~= y.full then return x.full < y.full end
    return x.id < y.id
end
M.RouteLess = routeLess

-- { guide, ... }, closest first (each guide's g.__nextETA = its travel seconds, nil when unknown)
function M.ClosestQuests(level, force)
    level = level or M.ViewLevel()
    local map = U.PlayerPos()
    local now = GetTime and GetTime() or 0
    local key = table.concat({ level, tostring(map), #G.list, (NS.Account and NS.Account.Scope and NS.Account.Scope()) or "" }, "|")
    if not force and recCache.key == key and (now - recCache.at) < 30 then return recCache.list end
    local cands, seen = {}, {}
    local parked = P and P.ParkedWaiting
    for _, e in ipairs(Rec.ForLevel(level)) do
        local g = e.g
        if e.fit and not e.finished and REC_TYPES[e.cat] and not (parked and parked(g.id))
            and (e.cat ~= "Quests" or placedFor(g, level)) then
            local k = g.part or g.id
            local at = seen[k]
            if not at then
                seen[k] = #cands + 1
                cands[#cands + 1] = { g = g, score = e.score }
            elseif e.cat == "Leveling" and cands[at].g.type ~= "Leveling" then
                cands[at].g = g
            end
        end
    end
    -- closeness by zone, one search for all
    local here = hereMaps(map)
    local R = NS.Router
    local a = R and R.PlayerPoint and R.PlayerPoint()
    local goals, goalOf, byZone = {}, {}, {}
    for i, c in ipairs(cands) do
        local z = tonumber(c.g.zone)
        if z and here[z] then
            c.eta = 0
        elseif z then
            local gi = byZone[z]
            if gi == nil then
                local w = zoneWorld(z)
                if w then goals[#goals + 1] = w gi = #goals else gi = false end
                byZone[z] = gi
            end
            if gi then goalOf[i] = gi end
        end
    end
    if a and #goals > 0 and R.TravelRow then
        local ok, res = pcall(R.TravelRow, a, goals)
        if ok and res then for i, gi in pairs(goalOf) do cands[i].eta = res[gi] end end
    end
    table.sort(cands, byCloseness)
    -- the first few, priced again to their first step (one more search for all of them): inside one zone that decides
    -- which part is nearest
    if a and R.TravelRow and R.StepWorld and G.GuideStart then
        local pts, at = {}, {}
        for i = 1, math.min(REC_PRICED, #cands) do
            local ok, s0 = pcall(G.GuideStart, cands[i].g)
            if ok and s0 then
                local wx, wy, inst = R.StepWorld(s0)
                if wx then pts[#pts + 1] = { wx = wx, wy = wy, inst = inst } at[#at + 1] = i end
            end
        end
        if #pts > 0 then
            local ok, res = pcall(R.TravelRow, a, pts)
            if ok and res then for j, i in ipairs(at) do if res[j] then cands[i].eta = res[j] end end end
        end
    end
    table.sort(cands, byCloseness)
    -- one row per shown name: without its range and faction tag, a zone's neutral part and its faction part read the
    -- same ("Zephras Isle Quests"); the one the chain does first stays, the other follows when it is done
    local list, shown = {}, {}
    for _, c in ipairs(cands) do
        if #list >= REC_SHOWN then break end
        local nm = recName(c.g)
        if not shown[nm] then
            shown[nm] = true
            list[#list + 1] = c.g
            c.g.__nextETA = c.eta
        end
    end
    recCache.key, recCache.at, recCache.list = key, now, list
    return list
end

-- The "Recommended" section is three picks (owner's request, 2026-11-12: "replace the recommended section with a
-- leveling guide and a gold guide and a location quest guide. location guide should be whatever is closest"):
--   Leveling        the next unfinished route of the leveling chain that fits the level
--   Nearest quests  the closest quest route that fits the level (M.ClosestQuests), not the leveling pick again
-- M.recKind[route id] is the word its row starts with.
M.REC_KINDS = { "Leveling", "Nearest quests" }
M.recKind = {}
function M.Recommended(level, force)
    level = level or M.ViewLevel()
    local closest = M.ClosestQuests(level, force)
    local list, kind = {}, {}
    local parked = P and P.ParkedWaiting
    local lev, levAt
    for _, e in ipairs(Rec.ForLevel(level)) do
        if e.fit and not e.finished and e.cat == "Leveling" and not (parked and parked(e.g.id)) then
            local ci = chainIndex(e.g)
            if not lev or ci < levAt then lev, levAt = e.g, ci end
        end
    end
    if lev then list[#list + 1] = lev kind[lev.id] = M.REC_KINDS[1] end
    for _, g in ipairs(closest) do
        if not lev or (g.id ~= lev.id and (g.part or g.id) ~= (lev.part or lev.id) and recName(g) ~= recName(lev)) then
            list[#list + 1] = g kind[g.id] = M.REC_KINDS[2]
            break
        end
    end
    M.recKind = kind
    return list
end
-- the old name (tools and tests): the recommended routes for the level in the box
function M.NextStepGuides(force) return M.Recommended(M.ViewLevel(), force) end

-- Build tree: node = { name, path, kids = {ordered}, kidByName = {}, guides = {}, count }
-- sortAll (tools and tests): sort the routes of every folder.  The list itself sorts only the folders whose routes it
-- shows (the open ones): a route's sort key is made the first time it is sorted, and making all 3,500 of Retail's at
-- once was most of a 39 ms first frame.
local function buildTree(sortAll)
    local root = { kids = {}, kidByName = {}, guides = {}, count = 0 }
    local level, prefs = M.ViewLevel(), listPrefs()
    local fit = prefs.onlyLevel and Rec.FitSet(level) or nil
    -- synthetic top section: the routes this character has finished steps in, most recently used first.  Hidden when
    -- there are none; never filtered by level (it is a way back, not a recommendation).
    do
        local recent = P.RecentList and P.RecentList() or {}
        if #recent > 0 then
            local node = { name = RECENT_CAT, path = RECENT_PATH, kids = {}, kidByName = {}, guides = {}, count = #recent,
                           synthetic = true, recent = true, styleKey = RECENT_CAT, order = -2 }
            for i, r in ipairs(recent) do node.guides[i] = r.g end
            root.kidByName[RECENT_CAT] = node
            root.kids[#root.kids + 1] = node
            root.count = root.count + node.count
        end
    end
    -- synthetic second category: the closest routes that fit the level in the box
    do
        local recs = M.Recommended(level)
        if #recs > 0 then
            local label = (level == myLevel()) and REC_CAT or (REC_CAT .. " for level " .. level)
            local node = { name = label, path = REC_PATH, kids = {}, kidByName = {}, guides = recs, count = #recs,
                           synthetic = true, recommended = true, styleKey = REC_CAT, order = -1 }
            root.kidByName[label] = node
            root.kids[#root.kids + 1] = node
            root.count = root.count + node.count
        end
    end
    local grouped = prefs.groupByLevel
    for _, g in ipairs(G.Available()) do
        if not fit or fit[g.id] then
            local segs, order
            if grouped then
                -- band, then category, then the guide itself (no zone folder: the band is what you came for)
                local low, _, label = Rec.BandFor(g, level)
                segs, order = { label or "Any level", normCat(g.type) }, { low or 100000 }
            else
                segs = guidePath(g)
            end
            local node = root
            local path = grouped and "\\Bands" or ""
            for i, seg in ipairs(segs) do
                path = path .. "\\" .. seg
                local kid = node.kidByName[seg]
                if not kid then
                    -- a route may say where its folder goes among its category's folders (the Dungeons section: by
                    -- expansion, dungeons before raids; tools/wiki/gen_dungeons.py folderOrder)
                    local ord = order and order[i]
                    if not ord and not grouped and i == #segs and tonumber(g.folderOrder) then ord = tonumber(g.folderOrder) end
                    kid = { name = seg, path = path, kids = {}, kidByName = {}, guides = {}, count = 0,
                            order = ord, styleKey = grouped and (i == 1 and "Band" or seg) or nil }
                    node.kidByName[seg] = kid
                    node.kids[#node.kids + 1] = kid
                end
                node = kid
                node.count = node.count + 1
            end
            node.guides[#node.guides + 1] = g
            root.count = root.count + 1
        end
    end
    local function sortNode(n, shown)
        table.sort(n.kids, function(a, b)
            local oa, ob = a.order or CAT_ORDER[a.name], b.order or CAT_ORDER[b.name]
            if oa or ob then return (oa or 99) < (ob or 99) end
            -- sort "X (10-20)" style folders by their level, else by name (numbers as numbers)
            local la = tonumber(a.name:match("%((%d+)%-")) local lb = tonumber(b.name:match("%((%d+)%-"))
            if la and lb and la ~= lb then return la < lb end
            local na, nb = natural(a.name), natural(b.name)
            if na ~= nb then return na < nb end
            return a.name < b.name
        end)
        if not n.synthetic and shown and #n.guides > 1 then table.sort(n.guides, routeLess) end
        for _, k in ipairs(n.kids) do sortNode(k, sortAll or (shown and expanded[k.path]) and true or false) end
    end
    sortNode(root, true)
    return root
end

-- ---------------------------------------------------------------------------
-- The numbers on the right of every row.
-- A route row shows its quests ("12 / 40 quests", or "completed"), a folder row the quests under it with each quest
-- id counted once, and the line at the top the total.  The ids come from the generated quest index
-- (Core/QuestCounts.lua), so no quest route is parsed for them.  Routes the index does not hold (gold, professions,
-- achievements, hand-written and live routes) are still parsed once to learn whether they are finished, as before.
-- All of it runs in the background, a slice per frame, while the menu is open:
--   1. the route scan: every route's count and "finished" answer (rows show "..." until theirs is known)
--   2. the tallies: one job per folder row on screen and one for the total; each adds up its routes' quests
-- A slice stops after SCAN_MS, so neither phase can stutter however long the list is.
-- ---------------------------------------------------------------------------
local scanned = {}          -- [guideid] = true|false (complete for the CURRENT scope)
local scanQueue, scanPos = nil, 1
local scanDone = false      -- phase 1 has been through the whole list
local scanGen = -1          -- QC.Gen() when the answers below were started; another value means they are out of date
local scanFrame = CreateFrame("Frame")
local PER_FRAME = 400       -- most guides per frame (a quest route read from the index costs microseconds)
-- ...and a time budget: under the client's plain Lua 5.1 forty parsed guides cost 30-60 ms a frame (measured
-- 2026-11-11, p95 127 ms on MoP and 211 ms on Retail), a visible stutter for as long as the list scans.  A slice stops
-- after SCAN_MS; one guide is always done, so a single huge guide can still overrun it.
local SCAN_MS = 4
local clock = debugprofilestop or function() return os.clock() * 1000 end
local scanDirty = false
local tallies = {}          -- [key] = { done, total, routes = quest routes, finished = routes finished, all = routes }
local tallyJobs, tallyQueued = {}, {}

local function scopeKey() return (NS.Account and NS.Account.Scope()) or "char" end

function M.RescanCompletion()
    scanned = {}
    scanQueue, scanPos, scanDone = nil, 1, false
    tallies, tallyJobs, tallyQueued = {}, {}, {}
    scanGen = QC.Gen()
    scanFrame:Show()
end

local function scanSlice()
    if not (NS.Account and NS.Account.me) then return true end
    if not scanQueue then scanQueue, scanPos = G.Available(), 1 end
    local sk = scopeKey()
    local active = P.guide and P.guide.id
    local dc = NS.Account.doneCache and NS.Account.doneCache[sk]
    local t0 = clock()
    for _ = 1, PER_FRAME do
        local g = scanQueue[scanPos]
        if not g then scanQueue = nil return true end
        scanPos = scanPos + 1
        if scanned[g.id] == nil then
            local hadSteps = g.steps ~= nil
            -- an answer kept from before the last turn-in (Core/Account.lua A.QuestsChanged) is asked again
            if dc then dc[g.id] = nil end
            local ok, res = pcall(NS.Account.GuideIsComplete, g, sk)
            scanned[g.id] = ok and res or false
            -- do not hold on to step tables we only parsed to answer this question
            if not hadSteps and g.id ~= active and g.steps then g.steps = nil end
            scanDirty = true
            if clock() - t0 >= SCAN_MS then break end
        end
    end
    return false
end

-- A tally for one list of routes, asked for by a row: the stored answer, or nil while its job is waiting or running.
-- listFn() gives the routes (called once, when the job is made).
local function wantTally(key, listFn)
    local t = tallies[key]
    if t then return t end
    if not tallyQueued[key] then
        tallyQueued[key] = true
        tallyJobs[#tallyJobs + 1] = { key = key, list = listFn(), pos = 1, finished = 0 }
        scanFrame:Show()
    end
    return nil
end
-- Work on the waiting tallies until SCAN_MS are spent.  Returns true when none is left.
local function tallySlice()
    local t0 = clock()
    while true do
        local job = tallyJobs[1]
        if not job then return true end
        job.tally = job.tally or QC.Tally(scopeKey())
        local list, tally = job.list, job.tally
        while true do
            local g = list[job.pos]
            if not g then break end
            job.pos = job.pos + 1
            QC.TallyAdd(tally, g)
            if scanned[g.id] then job.finished = job.finished + 1 end
            if clock() - t0 >= SCAN_MS then return false end
        end
        tallies[job.key] = { done = tally.done, total = tally.total, routes = tally.routes, finished = job.finished, all = #list }
        table.remove(tallyJobs, 1)
        tallyQueued[job.key] = nil
        scanDirty = true
    end
end

-- One frame of background work.  Returns true when nothing is left to do.
local function scanStep()
    if not scanDone then
        if scanSlice() then
            scanDone = true
            scanDirty = true
            Rec.Invalidate()   -- finished guides rank last, and the ranking reads the answers this scan just produced
        end
        return false
    end
    return tallySlice()
end

scanFrame:SetScript("OnUpdate", function(self)
    if not f:IsShown() then self:Hide() return end
    local finished = scanStep()
    if scanDirty then
        scanDirty = false
        NS:Throttle("guidemenu-scan", 0.25, function() if f:IsShown() then M.Refresh() end end)
    end
    if finished then self:Hide() end
end)
scanFrame:Hide()

-- every route under a node, sub-folders included
local function nodeRoutes(node)
    local out = {}
    local function walk(n)
        for _, g in ipairs(n.guides) do out[#out + 1] = g end
        for _, k in ipairs(n.kids) do walk(k) end
    end
    walk(node)
    return out
end
-- What names a node's tally: its path and size, the level filter when one shapes the tree, and for the two made-up
-- sections on top (Recent, Recommended) the routes themselves, since those lists change while the path does not.
local function nodeKey(node, cfg)
    if node.synthetic then
        local ids = {}
        for i, g in ipairs(node.guides) do ids[i] = g.id end
        return node.path .. "|" .. table.concat(ids, ",")
    end
    return node.path .. "|" .. node.count .. "|" .. cfg
end
-- The right-hand text of a folder row: its quests, each id once.  A folder with no quest routes (gold, professions)
-- says how many of its routes are finished, or nothing: never "0 completed".
local function nodeRight(node, cfg)
    local t = wantTally(nodeKey(node, cfg), function() return nodeRoutes(node) end)
    if not t then return "|cff666666...|r" end
    if t.total > 0 then
        local color = (t.done >= t.total and "00ff00") or (t.done > 0 and "ffd200") or "999999"
        return ("|cff%s%s / %s quests|r"):format(color, QC.Fmt(t.done), QC.Fmt(t.total))
    end
    if t.finished > 0 then
        return ("|cff%s%d guide%s done|r"):format(t.finished >= t.all and "00ff00" or "ffd200", t.finished, t.finished == 1 and "" or "s")
    end
    return ""
end
-- The line at the top: every quest of every route this character can see, each id once
local function totalText()
    local list = G.Available()
    local t = wantTally("\\ALL|" .. #list, function() return list end)
    if not t then return "Quests done: |cff888888counting...|r" end
    if t.total == 0 then return "|cff888888No quest guides for this character.|r" end
    return ("Quests done: |cffffd200%s|r of %s"):format(QC.Fmt(t.done), QC.Fmt(t.total))
end

-- steps of a parsed guide as this character sees it (rebuilt without skipped quests, Core/Skip.lua), and the author
-- indices it keeps (nil = all of them)
local function viewOf(g)
    if NS.Skip then return NS.Skip.ViewOf(g) end
    return g.steps and #g.steps or nil, nil
end

-- completion badge, but only for guides whose steps are already parsed (never force a parse here:
-- the quest DB has thousands of guides and the list refreshes on every keystroke)
local function pctBadge(g)
    -- a circuit is never "83% complete": show the laps you have walked and what they were worth
    if g.loop then
        local laps = (NS.Progress and NS.Progress.Lap and NS.Progress.Lap(g.id)) or 0
        local st = NS.Farm and NS.Farm.Stats and NS.Farm.Stats(g.id)
        if st then return ("  |cffffd200%d lap%s, %s/hr|r"):format(laps, laps == 1 and "" or "s", NS.Util.FmtMoney(st.perHour)) end
        return laps > 0 and ("  |cffffd200%d lap%s|r"):format(laps, laps == 1 and "" or "s") or "  |cff6ac9ffcircuit|r"
    end
    if not (NS.Account and NS.Account.me) then return "" end
    -- who finished it: asked only when that costs no parse (the route is parsed already, or the scan has read its quests)
    -- A route without quests is asked only when the scan found it finished: otherwise the answer could need a parse,
    -- in the redraw, for every row of the folder.
    local _, qt = QC.Peek(g, scopeKey())
    if g.steps or (qt and qt > 0) or scanned[g.id] == true then
        local _, who = NS.Account.GuideCompletedBy(g)
        if who then return ("  |cff00ff00(%s)|r"):format(who) end
    end
    if not g.steps then return "" end
    -- a guide rebuilt without skipped quests (Core/Skip.lua) counts only the steps it still has
    local total, keep = viewOf(g)
    local _, pct = NS.Account.GuideProgress(g.id, total, NS.Account.Scope(), keep)
    if not pct or pct <= 0 then return "" end
    local color = pct >= 100 and "00ff00" or "ffd200"
    return ("  |cff%s%d%%|r"):format(color, pct)
end

-- Percent done of a route that is not parsed, from what was saved when it was last loaded (P.RecentRecord: its step
-- total) and this character's marks.  nil when the route was never loaded on this character.
local function savedPct(g)
    local rec = P.RecentRecord and P.RecentRecord(g.id)
    if not (rec and rec.n and rec.n > 0) then return nil end
    local done = math.min(P.MarkCount(g.id), rec.n)
    return math.floor(done / rec.n * 100 + 0.5)
end

local function guideLabel(g, inNext)
    local eta = ""
    if inNext and g.__nextETA then
        eta = g.__nextETA < 45 and "  |cff6ac9ffnearby|r" or ("  |cff6ac9ff~%dm|r"):format(math.max(1, math.floor(g.__nextETA / 60 + 0.5)))
    end
    -- Recommended rows (inNext) show no level range: the owner asked for that (2026-11-12)
    local band = inNext and "" or Rec.GuideLabel(g)
    local entry = Rec.EntryFor(M.ViewLevel(), g.id)
    local needs = (entry and entry.missing) and ("  |cffff9900needs %s|r"):format(entry.missing) or ""
    local kind = inNext and M.recKind[g.id]
    -- the dungeon for the level in the box (Core/Recommend.lua R.NextDungeon: registration fields only, cached per level)
    local nd = (not inNext and g.type == "Dungeons" and Rec.NextDungeon) and Rec.NextDungeon(M.ViewLevel()) or nil
    local nextTag = (nd and nd.id == g.id) and "  |cff7ddf8fnext for your level|r" or ""
    return ("%s%s%s|r%s%s%s%s%s"):format(kind and ("|cffffd200%s:|r "):format(kind) or "", srcColor(g.source), inNext and recName(g) or G.DisplayName(g),
        band ~= "" and ("  |cff888888%s|r"):format(band) or "", needs, nextTag, pctBadge(g), eta)
end

local ITEMS_PATH = "\\AutoItems"
-- Kind rows (Items, Professions, Gold): each kind starts its own automatic route (owner 2026-12-10).  The kinds come
-- from the category (Core/AutoRoute.lua A.KindsOf); no row covers the whole category.
local function appendKinds(rows, cat, depth)
    local Auto = NS.Auto
    if not (Auto and Auto.KindsOf) then return end
    for _, k in ipairs(Auto.KindsOf(cat)) do
        rows[#rows + 1] = { kind = "cat", depth = depth, cat = cat, kindId = k.id, label = k.name, desc = k.desc }
    end
end
-- The routes under a tree folder, one row per folder and route (the same rows the full tree had).
local function walkTree(n, depth, rows)
    for _, k in ipairs(n.kids) do
        rows[#rows + 1] = { kind = "node", depth = depth, node = k }
        if expanded[k.path] then walkTree(k, depth + 1, rows) end
    end
    for _, g in ipairs(n.guides) do
        rows[#rows + 1] = { kind = "guide", depth = depth, guide = g, inNext = n.synthetic and not n.recent }
    end
end
local function catPath(cat) return "\\Category\\" .. cat end

-- One section open at a time (owner, 2026-12-10): opening a folder closes the folders beside it, and what is under them.
-- Siblings are the folders with the same parent; the category rows (and Items) are one group.  A folder on the path to the
-- one opened stays open.
local CAT_PREFIX = "\\Category\\"
local function groupOf(p)
    if p == ITEMS_PATH or p:sub(1, #CAT_PREFIX) == CAT_PREFIX then return "\\Category" end
    return p:match("^(.*)\\[^\\]*$") or ""
end
local function underPath(p, q) return p:sub(1, #q + 1) == q .. "\\" end
local function openOne(p)
    local g, close = groupOf(p), {}
    for q in pairs(expanded) do
        if q ~= p and not underPath(p, q) and groupOf(q) == g then close[#close + 1] = q end
    end
    for _, q in ipairs(close) do
        for r in pairs(expanded) do if r == q or underPath(r, q) then expanded[r] = nil end end
    end
    expanded[p] = true
end
local function toggleOpen(p)
    if expanded[p] then expanded[p] = nil else openOne(p) end
end
-- Flatten the category list into rows.  A category with kinds (Items, Professions, Gold) expands to its kinds, and
-- each kind starts its own route; Professions and Gold also list their routes under the kinds.  Other categories
-- expand to "Auto: closest" first, which starts the automatic route, then their routes.
local function categoryRows()
    local rows = {}
    local Auto = NS.Auto
    if not Auto then return rows end
    local tree
    local function routesUnder(cat, depth)
        tree = tree or buildTree()
        local srcs = (Auto.SOURCES and Auto.SOURCES[cat]) or { [cat] = true }
        for _, k in ipairs(tree.kids) do
            if srcs[k.name] then
                if k.name == cat then
                    walkTree(k, depth, rows)
                else
                    rows[#rows + 1] = { kind = "node", depth = depth, node = k }
                    if expanded[k.path] then walkTree(k, depth + 1, rows) end
                end
            end
        end
    end
    if NS.Speed and NS.Speed.Supported() then
        rows[#rows + 1] = { kind = "speed", depth = 0, action = "start", label = "Speed leveling", desc = "the fastest quests from your level" }
        rows[#rows + 1] = { kind = "speed", depth = 1, action = "plan", label = "Speed leveling plan", desc = "the whole way to the level cap" }
    end
    for _, cat in ipairs(Auto.Categories()) do
        if Auto.KIND_FIELD and Auto.KIND_FIELD[cat] then
            local togglePath = (cat == "Items") and ITEMS_PATH or catPath(cat)
            if #Auto.KindsOf(cat) > 0 then
                rows[#rows + 1] = { kind = "cat", depth = 0, cat = cat, togglePath = togglePath }
                if expanded[togglePath] then
                    appendKinds(rows, cat, 1)
                    if cat ~= "Items" and cat ~= "Events" then routesUnder(cat, 1) end
                end
            end
        else
            local togglePath = catPath(cat)
            rows[#rows + 1] = { kind = "cat", depth = 0, cat = cat, togglePath = togglePath }
            if expanded[togglePath] then
                rows[#rows + 1] = { kind = "cat", depth = 1, cat = cat, autoRow = true, label = "Auto: closest",
                    desc = "routes to the closest one you have not done" }
                routesUnder(cat, 1)
            end
        end
    end
    return rows
end
local function visibleRows()
    if NS.Auto then return categoryRows() end
    local rows = {}
    walkTree(buildTree(), 0, rows)
    return rows
end

local function searchRows(filter)
    local rows = {}
    local fit = listPrefs().onlyLevel and Rec.FitSet(M.ViewLevel()) or nil
    for _, g in ipairs(G.Available()) do
        if not fit or fit[g.id] then
            local hay = ((g.name or g.id) .. " " .. (g.type or "") .. " " .. tostring(g.zone or "") .. " " .. (g.source or "")):lower()
            if hay:find(filter, 1, true) then rows[#rows + 1] = { kind = "guide", depth = 0, guide = g } end
        end
    end
    table.sort(rows, function(a, b) return routeLess(a.guide, b.guide) end)
    return rows
end

function M.Refresh()
    -- the stored answers were cleared since the numbers on screen were made: count again (rows show "..." meanwhile)
    if scanGen ~= QC.Gen() and f:IsShown() then M.RescanCompletion() end
    local filter = (search:GetText() or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
    local rows = filter ~= "" and searchRows(filter) or visibleRows()
    local y, n = LIST_TOP, 0
    local sk = scopeKey()
    -- part of a folder tally's name: the level, when the level filter or the level bands shape the tree
    local prefs = listPrefs()
    local cfg = (prefs.onlyLevel or prefs.groupByLevel) and tostring(M.ViewLevel()) or ""
    totalLine:SetText(totalText())
    for _, row in ipairs(rows) do
        n = n + 1
        local b = buttons[n]
        if not b then
            b = CreateFrame("Button", nil, content)
            b:SetHeight(ROW_H); b:SetPoint("LEFT", 0, 0); b:SetPoint("RIGHT", 0, 0)
            b.text = b:CreateFontString(nil, "OVERLAY", U.Font("Small"))
            b.text:SetPoint("LEFT", 4, 0); b.text:SetJustifyH("LEFT")
            b.text:SetWordWrap(false)   -- a long name plus its band and "needs" tags must not wrap onto the next 20 px row
            -- right-hand column: "312 / 1,040 quests" on a folder, "12 / 40 quests" or "completed" on a route
            b.right = b:CreateFontString(nil, "OVERLAY", U.Font("Small"))
            b.right:SetPoint("RIGHT", -6, 0); b.right:SetJustifyH("RIGHT")
            b.hl = b:CreateTexture(nil, "HIGHLIGHT"); b.hl:SetAllPoints(); b.hl:SetColorTexture(1, 1, 1, 0.1)
            b.opt = CreateFrame("Button", nil, b)
            b.opt:SetSize(74, ROW_H); b.opt:SetPoint("RIGHT", -4, 0)
            b.opt:SetScript("OnClick", function()
                local p = b.togglePath
                if p then toggleOpen(p) M.Refresh() end
            end)
            b.opt:Hide()
            b:SetScript("OnClick", function(self)
                -- a category row opens its routes; its "Auto: closest" row, and each Items kind, starts the route
                if self.speed == "start" then NS.Speed.Start() f:Hide()
                elseif self.speed == "plan" then NS.SpeedPlan.Toggle() f:Hide()
                elseif self.togglePath then
                    toggleOpen(self.togglePath)
                    M.Refresh()
                elseif self.cat then NS.Auto.Start(self.cat, self.kindId) f:Hide()
                elseif self.nodePath then
                    toggleOpen(self.nodePath)
                    M.Refresh()
                elseif self.gid then P.Load(self.gid) f:Hide() end
            end)
            b:SetScript("OnEnter", function(self)
                if not self.gid then return end
                local gg = G.registry[self.gid]
                if not gg then return end
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                GameTooltip:SetText(G.DisplayName(gg))
                GameTooltip:AddLine("Source: " .. (gg.source or "?") .. "   Author: " .. (gg.author or "?"), 1, 1, 1)
                for _, line in ipairs(Rec.Describe(gg, M.ViewLevel())) do GameTooltip:AddLine(line, 1, 0.82, 0, true) end
                if gg.zone then GameTooltip:AddLine("Zone: " .. tostring(gg.zone), 1, 1, 1) end
                if gg.faction then GameTooltip:AddLine("Faction: " .. gg.faction, 1, 1, 1) end
                if gg.next then GameTooltip:AddLine("Next: " .. (G.registry[gg.next] and G.DisplayName(G.registry[gg.next]) or tostring(gg.next)), 0.7, 0.7, 0.7) end
                if NS.Account and NS.Account.me then
                    local okS, st = pcall(G.Steps, gg.id)
                    local total = okS and st and #st or 0
                    local keep
                    if total > 0 then total, keep = viewOf(gg) end
                    -- quests first (what the row shows), then the steps ticked in the route itself
                    local qd, qt = QC.Count(gg, scopeKey(), true)
                    if qt and qt > 0 then
                        GameTooltip:AddLine(("Quests done: %s of %s"):format(QC.Fmt(qd), QC.Fmt(qt)), 1, 0.82, 0)
                    end
                    if total > 0 then
                        local cn, cp = NS.Account.GuideProgress(gg.id, total, "char", keep)
                        local an, ap = NS.Account.GuideProgress(gg.id, total, "account", keep)
                        GameTooltip:AddLine(("Steps ticked, this character: %d/%d (%d%%)"):format(cn, total, cp), 1, 0.82, 0)
                        GameTooltip:AddLine(("Steps ticked, whole account: %d/%d (%d%%)"):format(an, total, ap), 0.25, 0.78, 1)
                    end
                    if total > 0 or (qt and qt > 0) then
                        GameTooltip:AddLine("Counting: " .. NS.Account.ScopeLabel() .. " (" .. NS.Account.ScopeDetail() .. ")", 0.6, 0.6, 0.6, true)
                    end
                end
                GameTooltip:Show()
            end)
            b:SetScript("OnLeave", function() GameTooltip:Hide() end)
            buttons[n] = b
        end
        local indent = 4 + row.depth * 14
        -- re-anchor from scratch: SetPoint stacks, and the label has to end where the count begins
        b.text:ClearAllPoints()
        b.text:SetPoint("LEFT", indent, 0)
        b.text:SetPoint("RIGHT", b.right, "LEFT", -8, 0)
        b.cat, b.kindId, b.togglePath, b.autoRow, b.speed = nil, nil, nil, nil, nil
        if b.opt then b.opt:Hide() end
        if row.kind == "speed" then
            b.nodePath, b.gid, b.speed = nil, nil, row.action
            b.text:SetText(("%s |cffff9933%s|r  |cff999999%s|r%s"):format(tex("Interface\\Icons\\Ability_Rogue_Sprint", row.depth == 0 and 16 or 14),
                row.label, row.desc, (row.action == "start" and NS.Speed.Active()) and "  |cff00ff00(active)|r" or ""))
            b.right:SetText("")
        elseif row.kind == "cat" then
            b.nodePath, b.gid, b.cat, b.kindId, b.togglePath = nil, nil, row.cat, row.kindId, row.togglePath
            b.autoRow = row.autoRow and true or nil
            local st = catStyle(row.cat)
            local on = NS.Auto.Active() == row.cat
            if row.label then
                local kMatch = on and (row.autoRow or (row.kindId ~= nil and NS.Auto.KindOf(row.cat) == row.kindId))
                b.text:SetText(("%s |cff%s%s|r  |cff999999%s|r%s"):format(tex(st.icon, 14), st.color, row.label, row.desc or "",
                    kMatch and "  |cff00ff00(active)|r" or ""))
                b.right:SetText("")
            else
                b.text:SetText(("%s |cff%s%s|r  |cff999999%s|r%s"):format(tex(st.icon, 16), st.color, row.cat, NS.Auto.Describe(row.cat),
                    on and "  |cff00ff00(active)|r" or ""))
                if row.togglePath then
                    b.right:SetText(expanded[row.togglePath] and "|cffaaaaaa[-]|r" or "|cffaaaaaa[+]|r")
                else
                    b.right:SetText("")
                end
            end
        elseif row.kind == "node" then
            b.nodePath, b.gid = row.node.path, nil
            local mark = expanded[row.node.path] and "|cffaaaaaa[-]|r " or "|cffaaaaaa[+]|r "
            if row.depth == 0 or row.node.styleKey then
                local st = catStyle(row.node.styleKey or row.node.name)
                b.text:SetText(("%s%s |cff%s%s|r  |cff666666(%d)|r"):format(mark, tex(st.icon, 16), st.color, row.node.name, row.node.count))
            else
                b.text:SetText(("%s%s |cffffffff%s|r  |cff666666(%d)|r"):format(mark, tex(FOLDER_ICON, 14), row.node.name, row.node.count))
            end
            b.right:SetText(nodeRight(row.node, cfg))
        else
            local g = row.guide
            b.nodePath, b.gid = nil, g.id
            -- every guide has its own icon (Core/Guide.lua G.AssignIcon); the category icon is the fallback
            local prefix = tex(g.icon or catStyle(normCat(g.type)).icon, 14) .. " "
            b.text:SetText(prefix .. guideLabel(g, row.inNext) .. (P.guide and P.guide.id == g.id and "  |cff00ff00(active)|r" or ""))
            local v = scanned[g.id]
            -- quests done out of the route's quests; nil until the scan has read them, 0 of 0 for a route without quests
            local qd, qt = QC.Peek(g, sk)
            if g.loop then b.right:SetText((g.farm and g.farm.nodes) and ("|cff6ac9ff%d stops|r"):format(g.farm.nodes) or "|cff6ac9ffloop|r")
            elseif qt and qt > 0 then
                if qd >= qt then b.right:SetText("|cff00ff00completed|r")
                else b.right:SetText(("|cff%s%s / %s quests|r"):format(qd > 0 and "ffd200" or "999999", QC.Fmt(qd), QC.Fmt(qt))) end
            elseif v == nil then b.right:SetText("|cff666666...|r")
            elseif v then b.right:SetText("|cff00ff00completed|r")
            else
                local total, keep = viewOf(g)
                local pct = 0
                if total and total > 0 and NS.Account and NS.Account.me then
                    _, pct = NS.Account.GuideProgress(g.id, total, scopeKey(), keep)
                elseif not total then
                    -- not parsed (the scan lets go of the steps it read): a route this character has played still
                    -- shows how far it got, from its saved step total
                    pct = savedPct(g) or 0
                end
                b.right:SetText(pct > 0 and ("|cffffd200%d%%|r"):format(pct) or "")
            end
        end
        b:ClearAllPoints(); b:SetPoint("TOPLEFT", 0, -y); b:SetPoint("RIGHT", 0, 0)
        b:Show()
        y = y + ROW_H
    end
    for i = n + 1, #buttons do buttons[i]:Hide() end
    content:SetHeight(math.max(y, 10))
    local total = #G.Available()
    title:SetText(total == 0 and "Guides (none registered)" or ("Guides (%d)"):format(total))
end
local lastHarvest = -1e9
local function openMenu()
    M.UpdateScopeLabel()
    M.UpdateLevelControls()
    -- Ask the client for its completed quests again, at most every 30 s: on Classic clients the list can arrive some
    -- time after login with no event to announce it, and the numbers below must not be older than what the client knows.
    local now = GetTime and GetTime() or 0
    -- Not once the client has handed over a list this session: QUEST_TURNED_IN keeps it current from then on.
    if NS.Account and NS.Account.me and not NS.Account.clientListSeen and now - lastHarvest >= 30 then
        lastHarvest = now
        pcall(NS.Account.HarvestCompleted, true)
    end
    -- quests were completed (or the client's completed list arrived) since the numbers were made: count again
    if scanGen ~= QC.Gen() then M.RescanCompletion() end
    scanDone = false   -- routes registered since the last pass get their answer; the others are skipped at once
    M.Refresh()
    f:Show()
    scanFrame:Show()   -- fills in the right-hand column in the background
end
-- a route registered after the scan went through the list (a live route, an import): the next frames give it its answer
NS:On("GUIDE_REGISTERED", function()
    scanDone = false
    if f:IsShown() then scanFrame:Show() end
end)
-- The completed quests changed while the list is open (a turn-in; on Classic clients the completed list arriving late
-- after login): the numbers are counted again.  Closed, the list counts again when it is next opened.
NS:On("QUESTS_KNOWN_CHANGED", function()
    if not f:IsShown() then return end
    NS:Throttle("guidemenu-quests", 1, function()
        if f:IsShown() and scanGen ~= QC.Gen() then M.RescanCompletion() M.Refresh() end
    end)
end)
-- The stored answers were cleared with no quest changing (Core/Account.lua A.ClearCompletionCaches: the old-marks
-- import ending, an options check box): the open list counts again.
NS:On("COMPLETION_CACHES_CLEARED", function()
    if not f:IsShown() then return end
    NS:Throttle("guidemenu-cleared", 0.5, function()
        if f:IsShown() and scanGen ~= QC.Gen() then M.RescanCompletion() M.Refresh() end
    end)
end)
function M.Toggle() if f:IsShown() then f:Hide() else openMenu() end end
function M.Show() openMenu() end
-- exposed for tools/test_offline.lua (headless tree checks); not used in-game
M._test = { openOne = openOne, expanded = expanded, buildTree = function() return buildTree(true) end, buildTreeLazy = buildTree, guidePath = guidePath, visibleRows = visibleRows, categoryRows = categoryRows, searchRows = searchRows, expanded = expanded,
            scanSlice = scanSlice, scanStep = scanStep, scanned = function() return scanned end,
            tallies = function() return tallies end, nodeRight = nodeRight, totalText = totalText, totalLine = totalLine,
            sortRec = sortRec, natural = natural, sortKeys = function() local n = 0 for _ in pairs(sortRecs) do n = n + 1 end return n end,
            prefs = listPrefs, levelBox = levelBox, onlyLevel = onlyLevel, groupLevel = groupLevel, REC_PATH = REC_PATH,
            RECENT_PATH = RECENT_PATH, savedPct = savedPct, title = title, buttons = buttons, frame = f, guideLabel = guideLabel }
