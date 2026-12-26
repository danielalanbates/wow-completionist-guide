-- CompletionRoute :: tools/test_wrong_target.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- Report button in contributor mode (Core/Contribute.lua + UI/GuideFrame.lua):
--   * hidden on the card, list rows, and detail popup when Contribute is off;
--   * visible as "Report" on individual steps when Contribute is on (never on struck or overflow rows);
--   * clicking Report records the WRONGTARGET entry AND auto-skips that step;
--   * re-opening a reported step shows "Reported", and clicking again clears the flag without skipping;
--   * records only step key, action, coordinates, and Creature/GameObject GUID id (no names, no player GUIDs);
--   * exports WRONGTARGET lines and clears cleanly with C.Clear().
-- Run from the repo root:  luajit -joff tools/test_wrong_target.lua
package.path = "./?.lua;" .. package.path
local ADDON, NS = "CompletionRoute", {}
dofile("tools/stubs.lua")
local W = dofile("tools/guide_walk.lua")
PLAYER = { map = 1438, x = 0.556, y = 0.571 }
PLAYER.wx, PLAYER.wy, PLAYER.inst = z2w(PLAYER.x, PLAYER.y, PLAYER.map)

local fails, checks = 0, 0
local function check(ok, what)
    checks = checks + 1
    if ok then print("ok   " .. what) else fails = fails + 1; print("FAIL " .. what) end
end

local FONT_PT = { GameFontNormalLarge = 17, GameFontHighlight = 13, GameFontHighlightSmall = 12, GameFontNormal = 13 }
local violations = {}
local Widget = {}
Widget.__index = function(t, k)
    local v = rawget(Widget, k)
    if v ~= nil then return v end
    if type(k) ~= "string" or not k:match("^%u") then return nil end
    local fn = function() end
    rawset(t, k, fn)
    return fn
end
local function new(kind, name, parent, font)
    return setmetatable({ kind = kind, name = name, parent = parent, font = font, points = {}, scripts = {}, shown = true, text = "" }, Widget)
end
function Widget:SetPoint(point, a, b, c, d)
    local rel, relPoint, x, y
    if type(a) == "table" then rel, relPoint, x, y = a, b, c, d
        if type(relPoint) ~= "string" then relPoint, x, y = point, b, c end
    else rel, relPoint, x, y = self.parent, point, a, b end
    self.points[#self.points + 1] = { point = point, rel = rel, relPoint = relPoint, x = x or 0, y = y or 0 }
end
function Widget:ClearAllPoints() self.points = {} end
function Widget:SetAllPoints() self.points = { { point = "ALL", rel = self.parent } } end
function Widget:SetWidth(w) self.width = w end
function Widget:SetHeight(h)
    self.height = h
    if self.kind == "FontString" then violations[#violations + 1] = "SetHeight on FontString" end
end
function Widget:SetSize(w, h) self:SetWidth(w) self.height = h end
function Widget:GetWidth() return self.width end
function Widget:GetHeight() return self.height end
function Widget:SetScale(s) self.scale = s end
function Widget:GetScale() return self.scale or 1 end
function Widget:SetText(t) self.text = t or "" end
function Widget:GetText() return self.text end
function Widget:Show() self.shown = true end
function Widget:Hide() self.shown = false if self.scripts.OnHide then self.scripts.OnHide(self) end end
function Widget:SetShown(v) if v then self:Show() else self:Hide() end end
function Widget:IsShown() return self.shown end
function Widget:SetScript(k, fn) self.scripts[k] = fn end
function Widget:GetScript(k) return self.scripts[k] end
function Widget:SetMaxLines(n) self.maxLines = n end
function Widget:SetWordWrap(v) self.wrap = v end
function Widget:SetEnabled(v) self.enabled = v and true or false end
function Widget:Enable() self.enabled = true end
function Widget:Disable() self.enabled = false end
function Widget:SetChecked(v) self.checked = v and true or false end
function Widget:GetChecked() return self.checked end
function Widget:CreateFontString(_, _, font) return new("FontString", nil, self, font) end
function Widget:CreateTexture() return new("Texture", nil, self) end
function Widget:GetStringWidth() return #W.Plain(self.text) * (FONT_PT[self.font] or 12) * 0.52 end
function Widget:SetNormalFontObject(fo) self.normalFont = fo end
function Widget:SetHighlightFontObject(fo) self.highlightFont = fo end
function Widget:SetDisabledFontObject(fo) self.disabledFont = fo end
function Widget:GetTextWidth() return #W.Plain(self.text) * (FONT_PT[self.normalFont or "GameFontNormal"] or 13) * 0.52 end
function Widget:GetStringHeight()
    local pt = FONT_PT[self.font] or 12
    if self.text == "" then return 0 end
    if self.wrap == false then return pt end
    if not self.width then
        violations[#violations + 1] = "height read before width set: " .. tostring(self.text):sub(1, 40)
        return pt
    end
    local n = W.Lines(self.text, self.width, pt)
    if self.maxLines and n > self.maxLines then n = self.maxLines end
    return n * pt + (n - 1) * 2
end
CreateFrame = function(kind, name, parent) return new(kind or "Frame", name, parent) end
UIParent = new("Frame", "UIParent"); UIParent.width, UIParent.height = 1600, 900
GameTooltip = new("GameTooltip", "GameTooltip")
UnitGUID = function() return nil end
GetBuildInfo = function() return "1.60.1", "71619", "Dec 25 2026", 16001 end

for _, f in ipairs({ "Core/Init.lua", "Core/Util.lua", "Core/Conditions.lua", "Core/Guide.lua", "Core/Progress.lua", "Core/Contribute.lua", "UI/GuideFrame.lua" }) do
    assert(loadfile("CompletionRoute/" .. f))(ADDON, NS)
end
CompletionRouteDB, CompletionRouteCharDB = nil, nil
for _, h in ipairs(NS.wowHandlers.ADDON_LOADED) do h("ADDON_LOADED", ADDON) end
NS.dataFlavor = "forever"

local s1 = { guide = "test:wt", key = "s1", action = "A", title = "Step One", qid = { 932 }, zone = 1438, coords = { { x = 0.555, y = 0.569 } } }
local s2 = { guide = "test:wt", key = "s2", action = "C", title = "Step Two", qid = { 932 }, qo = 1, zone = 1438, coords = { { x = 0.500, y = 0.500 } } }
local s3 = { guide = "test:wt", key = "s3", action = "T", title = "Step Three", qid = { 933 }, zone = 1438 }
NS.Progress.guide = { id = "test:wt", name = "Test Guide", type = "Quests" }
NS.Progress.steps = { s1, s2, s3 }
NS.Progress.current = s1

local skipped = {}
NS.Skip = { SkipStep = function(st) skipped[#skipped + 1] = st return true end }
local origSkipHere = NS.Progress.SkipHere
NS.Progress.SkipHere = function(st, fn)
    skipped[#skipped + 1] = st
    if fn then return fn() end
    return true
end

local C, GF = NS.Contribute, NS.GuideFrame
local listRows = nil
NS.Progress.CurrentSteps = function() return listRows, false end

-- 1. Contribute off: hidden everywhere, MarkWrongTarget refused
C.SetEnabled(false)
GF.Update()
check(not GF.wrong:IsShown(), "contribute off: single-step Report button is hidden")
check(C.MarkWrongTarget(s1) == false, "contribute off: MarkWrongTarget returns false")
GF.ShowDetail(s1)
check(not GF._detailWrong:IsShown(), "contribute off: detail popup Report button is hidden")

-- 2. Contribute on, single-step card: clicking Report flags step AND auto-skips it
C.SetEnabled(true)
check(GF.wrong:IsShown() and GF.wrong:GetText() == "Report", "contribute on: single-step Report button is shown")
check(GF.card.where.width and GF.card.where.width > 60, "single-step distance text width reserves room for Report and Skip")
UnitGUID = function(u) return u == "target" and "Creature-0-1-2-3-12345-00001" or nil end
GF.wrong:GetScript("OnClick")(GF.wrong)
check(C.IsWrongTarget(s1) and GF.wrong:GetText() == "Reported", "clicking Report flags step and shows Reported")
check(#skipped >= 1 and skipped[1] == s1, "clicking Report on single card auto-skips step 1")
local txt, n = C.Export()
check(n == 1 and txt:find("^WRONGTARGET|forever|1.60.1|A:932|A|1438|55.5,56.9|1438|55.6,57.1|N:12345|1$") ~= nil,
    "export line matches schema with Creature target id: " .. tostring(txt))

-- 3. Detail popup shows Reported and clicking clears without skipping again
local skipBefore = #skipped
GF.ShowDetail(s1)
check(GF._detailWrong:IsShown() and GF._detailWrong:GetText() == "Reported", "detail popup shows Reported while step is flagged")
GF._detailWrong:GetScript("OnClick")(GF._detailWrong)
check(not C.IsWrongTarget(s1) and GF._detailWrong:GetText() == "Report" and GF.wrong:GetText() == "Report",
    "clicking Reported in detail popup clears flag across detail and card")
check(#skipped == skipBefore, "clearing Reported does not skip again")

-- 4. Detail popup Report flags, hides popup, and auto-skips
GF.ShowDetail(s1)
GF._detailWrong:GetScript("OnClick")(GF._detailWrong)
check(C.IsWrongTarget(s1) and not GF.detail:IsShown() and #skipped > skipBefore and skipped[#skipped] == s1,
    "detail popup Report flags step, closes popup, and auto-skips")
C.ClearWrongTarget(s1)

-- 5. Player GUID target must not be recorded as a target id
UnitGUID = function(u) return u == "target" and "Player-0-00112233" or nil end
C.MarkWrongTarget(s3)
txt = C.Export()
check(txt:find("^WRONGTARGET|forever|1.60.1|T:933|T|1438|none|1438|55.6,57.1|0|1$") ~= nil,
    "player GUID ignored and missing coords exported as none: " .. tostring(txt))
C.ClearWrongTarget(s3)

-- 6. List mode (Batch / Next Steps): individual Report buttons per row, hidden on struck rows, auto-skips clicked row
listRows = {
    { n = 1, text = "Accept Step One", step = s1 },
    { n = 2, text = "Complete Step Two", step = s2 },
    { n = 3, text = "Turn in Step Three", step = s3, struck = true },
}
GF.Update()
check(not GF.wrong:IsShown(), "list mode: card bottom Report button is hidden")
local r1, r2, r3 = GF.card.rows[1], GF.card.rows[2], GF.card.rows[3]
check(r1.wrong:IsShown() and r2.wrong:IsShown() and not r3.wrong:IsShown(),
    "list mode: Report shown on open rows and hidden on struck row")
check(r1.text.width < r1.width, "list mode: row text width reserves room for Report button")
check(r1.height >= 18, "list mode: row height accommodates Report button")
UnitGUID = function(u) return u == "target" and "GameObject-0-1-2-3-54321-00001" or nil end
skipBefore = #skipped
r2.wrong:GetScript("OnClick")(r2.wrong)
check(not C.IsWrongTarget(s1) and C.IsWrongTarget(s2), "clicking row 2 Report flags only step 2")
check(r1.wrong:GetText() == "Report" and r2.wrong:GetText() == "Reported", "only row 2 switches to Reported")
check(#skipped > skipBefore and skipped[#skipped] == s2, "clicking row 2 Report auto-skips only step 2")
txt = C.Export()
check(txt:find("WRONGTARGET|forever|1.60.1|C:932:1|C|1438|50.0,50.0|1438|55.6,57.1|O:54321|1", 1, true) ~= nil,
    "row 2 exported GameObject target id cleanly")

-- 7. Toggle Contribute off immediately hides row buttons; C.Clear wipes wrong targets
C.SetEnabled(false)
check(not r1.wrong:IsShown() and not r2.wrong:IsShown(), "toggling Contribute off hides row buttons immediately")
C.Clear()
txt, n = C.Export()
check(n == 0 and not C.IsWrongTarget(s2), "C.Clear removes wrong target entries")
check(#violations == 0, "no GuideFrame layout violations: " .. table.concat(violations, "; "))

NS.Progress.SkipHere = origSkipHere
print(("%d checks, %d failed"):format(checks, fails))
os.exit(fails == 0 and 0 or 1)
