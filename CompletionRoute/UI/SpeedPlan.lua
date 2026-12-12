-- CompletionRoute :: UI/SpeedPlan.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.
-- SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
--
-- The speed leveling plan window (Core/Speed.lua SP.Project): the whole way from here to the level cap, leg by leg.
-- Working it out takes a while, so it runs only when Calculate is pressed, a few milliseconds a frame.
local _, NS = ...
local U = NS.Util
local W = {}
NS.SpeedPlan = W

local frame

local function button(parent, label, width, onClick)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    b:SetSize(width, 22)
    b:SetText(label)
    b:SetScript("OnClick", onClick)
    return b
end

local function build()
    local f = CreateFrame("Frame", "CompletionRouteSpeedPlan", UIParent, "BackdropTemplate")
    f:SetSize(440, 420)
    f:SetPoint("CENTER")
    f:SetFrameStrata("DIALOG")
    f:SetClampedToScreen(true)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    if f.SetBackdrop then
        f:SetBackdrop({ bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background-Dark",
            edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 14, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
    end
    local title = f:CreateFontString(nil, "OVERLAY", U.Font("Body"))
    title:SetPoint("TOPLEFT", 14, -12)
    title:SetText("|cffff9933Speed leveling plan|r")
    local close = button(f, "x", 22, function() f:Hide() end)
    close:SetPoint("TOPRIGHT", -8, -8)

    local scroll = CreateFrame("ScrollFrame", "CompletionRouteSpeedPlanScroll", f, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", 14, -38)
    scroll:SetPoint("BOTTOMRIGHT", -32, 44)
    local content = CreateFrame("Frame", nil, scroll)
    content:SetSize(380, 10)
    scroll:SetScrollChild(content)
    local text = content:CreateFontString(nil, "OVERLAY", U.Font("Small"))
    text:SetPoint("TOPLEFT", 0, 0)
    text:SetWidth(380)
    text:SetJustifyH("LEFT")
    text:SetWordWrap(true)
    f.text, f.content = text, content

    f.calc = button(f, "Calculate", 110, function() W.Calculate() end)
    f.calc:SetPoint("BOTTOMLEFT", 14, 12)
    f.start = button(f, "Start speed leveling", 160, function() NS.Speed.Start() f:Hide() end)
    f.start:SetPoint("BOTTOMRIGHT", -14, 12)

    local acc = 0
    f:SetScript("OnUpdate", function(_, elapsed)
        acc = acc + (elapsed or 0)
        if acc < 0.3 then return end
        acc = 0
        if W.working then W.Update() end
    end)
    f:Hide()
    return f
end

function W.Update()
    if not frame then return end
    local body
    if W.working then
        body = ("Working out the plan... level %s. You can keep playing."):format(tostring(NS.Speed.projected or "?"))
    else
        local plan = NS.Speed.Store().plan
        if plan then body = table.concat(plan, "\n")
        else
            body = "Calculate works out the whole way from your level, your finished quests and where you stand. "
                .. "It takes a while and runs while you play.\n\nStart speed leveling follows the first leg now; no need to calculate first."
        end
    end
    frame.text:SetText(body)
    local h = frame.text.GetStringHeight and frame.text:GetStringHeight()
    frame.content:SetHeight(math.max(10, type(h) == "number" and h or 10))
    if W.working then frame.calc:Disable() else frame.calc:Enable() end
end

function W.Calculate()
    if W.working then return end
    W.working = true
    local ok = NS.Speed.Project(function()
        W.working = nil
        W.Update()
    end)
    if not ok then W.working = nil end
    W.Update()
end

function W.Toggle()
    frame = frame or build()
    if frame:IsShown() then frame:Hide() return end
    frame:Show()
    W.Update()
end
