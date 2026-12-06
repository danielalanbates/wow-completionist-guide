-- CompletionRoute :: UI/Arrow.lua
-- The waypoint arrow.  Points at the router's recommended next target (walk / flight master / boat).
-- When the recommendation is "use an item", "hearth" or "teleport", the arrow is replaced by a clickable secure
-- button — quest items when you're at the spot, the Hearthstone (or a hearth toy) when hearthing is faster, a class
-- teleport, transporter or hub hearthstone (Data/Teleports.lua) when that leg is the fastest start.
local ADDON, NS = ...
local U = NS.Util
local A = {}
NS.Arrow = A

local TEX = "Interface\\AddOns\\" .. ADDON .. "\\Textures\\"

local f = CreateFrame("Frame", "CompletionRouteArrow", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
A.frame = f
f:SetSize(160, 110)
f:SetPoint("TOP", UIParent, "TOP", 0, -180)
f:SetMovable(true); f:EnableMouse(true); f:SetClampedToScreen(true)
f:RegisterForDrag("LeftButton")
-- The two secure buttons (the item/spell button below, the target button in UI/Beacon.lua) are children of this frame
-- and anchored to it, which makes the frame itself protected: in combat the client blocks Show, Hide, SetPoint,
-- SetScale and StartMoving on it ("Interface action failed because of an AddOn").  So none of those run in combat;
-- what was wanted is remembered and applied when combat ends.
-- OnDragStop also fires for a drag that never started (refused in combat), and StopMovingOrSizing is blocked then
-- (ADDON_ACTION_BLOCKED in play, 2026-11-30): only a started drag is stopped, and combat ends it while it still may.
local dragging
local function stopDrag()
    if not dragging then return end
    dragging = nil
    f:StopMovingOrSizing()
    local p, _, _, x, y = f:GetPoint()
    NS.db.profile.arrow.point, NS.db.profile.arrow.x, NS.db.profile.arrow.y = p, x, y
end
f:SetScript("OnDragStart", function(self)
    if not NS.db.profile.arrow.lock and not InCombatLockdown() then dragging = true self:StartMoving() end
end)
f:SetScript("OnDragStop", stopDrag)
NS:RegisterEvent("PLAYER_REGEN_DISABLED", stopDrag)   -- fires before the lockdown starts
f:SetFrameStrata("MEDIUM")

local arrow = f:CreateTexture(nil, "ARTWORK")
arrow:SetTexture(TEX .. "arrow")
arrow:SetSize(56, 56)
arrow:SetPoint("TOP", f, "TOP", 0, -4)
A.tex = arrow

local title = f:CreateFontString(nil, "OVERLAY", U.Font("Title"))
title:SetPoint("TOP", arrow, "BOTTOM", 0, -2)
title:SetWidth(220); title:SetJustifyH("CENTER"); title:SetWordWrap(true); title:SetMaxLines(2)
title:SetTextColor(1, 0.82, 0)
local sub = f:CreateFontString(nil, "OVERLAY", U.Font("Small"))
sub:SetPoint("TOP", title, "BOTTOM", 0, -1)
sub:SetWidth(220); sub:SetJustifyH("CENTER")

-- Secure item/spell button that takes the arrow's place
local btn = CreateFrame("Button", "CompletionRouteArrowItemButton", f, "SecureActionButtonTemplate")
btn:SetSize(48, 48)
btn:SetPoint("CENTER", f, "TOP", 0, -32)  -- NOTE: protected frames cannot anchor to regions (textures)
btn:RegisterForClicks("AnyUp", "AnyDown")
btn:SetAttribute("type", "item")
local ring = btn:CreateTexture(nil, "BACKGROUND")
ring:SetTexture(TEX .. "ring"); ring:SetAllPoints(); ring:SetSize(56, 56)
local icon = btn:CreateTexture(nil, "ARTWORK")
icon:SetPoint("TOPLEFT", 5, -5); icon:SetPoint("BOTTOMRIGHT", -5, 5)
icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
btn.icon = icon
local cd = CreateFrame("Cooldown", nil, btn, "CooldownFrameTemplate")
cd:SetAllPoints(icon)
btn.cd = cd
btn:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
btn:Hide()
A.button = btn
btn:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
    if self.itemID then GameTooltip:SetItemByID(self.itemID) elseif self.spellID then GameTooltip:SetSpellByID(self.spellID) end
    GameTooltip:AddLine("|cff3ec6ffCompletionist's Guide:|r " .. (self.reason or ""), 1, 1, 1, true)
    GameTooltip:Show()
end)
btn:SetScript("OnLeave", function() GameTooltip:Hide() end)

-- Secure button over the crossbones icon: clicking it runs /targetexact for the current step's mob(s)
local targetBtn = CreateFrame("Button", "CompletionRouteArrowTargetButton", f, "SecureActionButtonTemplate")
targetBtn:SetSize(56, 56)
targetBtn:SetPoint("TOP", f, "TOP", 0, -4)
targetBtn:RegisterForClicks("AnyUp")
targetBtn:SetAttribute("type", "macro")
targetBtn:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
targetBtn:Hide()
A.targetButton = targetBtn
targetBtn:RegisterForDrag("LeftButton")
targetBtn:SetScript("OnDragStart", function()
    if not NS.db.profile.arrow.lock and not InCombatLockdown() then dragging = true f:StartMoving() end
end)
targetBtn:SetScript("OnDragStop", stopDrag)
targetBtn:SetScript("OnEnter", function(self)
    if not self.names or #self.names == 0 then return end
    GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
    GameTooltip:AddLine("|cff3ec6ffCompletionist's Guide:|r Click to target", 1, 1, 1)
    GameTooltip:AddLine(table.concat(self.names, ", "), 1, 0.82, 0, true)
    GameTooltip:Show()
end)
targetBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)

-- Show or hide the arrow frame.  Never touches a protected frame in combat: the wish is kept in wantShown and applied
-- on PLAYER_REGEN_ENABLED (below).  Showing a frame that is already shown is blocked too, so it is only called on change.
local wantShown
local function setShown(want)
    wantShown = want
    if f:IsShown() == want or InCombatLockdown() then return end
    if want then f:Show() else f:Hide() end
end

-- pending secure changes while in combat
local pending
-- isToy: the item is used from the toy box (retail and MoP Classic hearth toys, transporters): the secure "toy" action
local function applyButton(mode, itemID, spellID, reason, isToy)
    if InCombatLockdown() then pending = { mode, itemID, spellID, reason, isToy } return end
    pending = nil
    -- "show" with neither an item nor a spell used to leave the empty ring painted on screen
    if mode == "hide" or (not itemID and not spellID) then
        btn:Hide(); btn.itemID, btn.spellID = nil, nil
        return
    end
    if itemID and isToy then
        btn:SetAttribute("type", "toy"); btn:SetAttribute("toy", itemID)
        icon:SetTexture(U.ItemIcon(itemID))
        btn.itemID, btn.spellID = itemID, nil
    elseif itemID then
        btn:SetAttribute("type", "item"); btn:SetAttribute("item", "item:" .. itemID)
        icon:SetTexture(U.ItemIcon(itemID))
        btn.itemID, btn.spellID = itemID, nil
    elseif spellID then
        btn:SetAttribute("type", "spell"); btn:SetAttribute("spell", spellID)
        local tex = (C_Spell and C_Spell.GetSpellTexture and C_Spell.GetSpellTexture(spellID)) or (GetSpellTexture and GetSpellTexture(spellID))
        icon:SetTexture(tex)
        btn.itemID, btn.spellID = nil, spellID
    end
    btn.reason = reason
    btn:Show()
end
local settingsPending
local targetPending, lastTargetMacro
local function buildTargetMacro(names)
    if not names or #names == 0 then return nil end
    local lines = { "/cleartarget [dead]" }
    local len = #lines[1]
    for i, name in ipairs(names) do
        local clean = tostring(name):gsub("[\r\n]", " ")
        local cmd = (i == 1 and "/targetexact " or "/targetexact [noexists] ") .. clean
        if len + 1 + #cmd > 250 then break end
        lines[#lines + 1] = cmd
        len = len + 1 + #cmd
    end
    return #lines > 1 and table.concat(lines, "\n") or nil
end
local function applyTarget(macro, names)
    if InCombatLockdown() then targetPending = macro and { macro, names } or false return end
    targetPending = nil
    if not macro then
        if targetBtn:IsShown() then targetBtn:Hide() end
        targetBtn.names, lastTargetMacro = nil, nil
        return
    end
    if lastTargetMacro ~= macro then
        targetBtn:SetAttribute("macrotext", macro)
        lastTargetMacro = macro
    end
    targetBtn.names = names
    if not targetBtn:IsShown() then targetBtn:Show() end
end
NS:RegisterEvent("PLAYER_REGEN_ENABLED", function()
    if settingsPending then settingsPending = nil A.ApplySettings() end
    if wantShown ~= nil and f:IsShown() ~= wantShown then if wantShown then f:Show() else f:Hide() end end
    if pending then applyButton(unpack(pending, 1, 5)) end
    if targetPending ~= nil then
        local tp = targetPending
        targetPending = nil
        if tp == false then applyTarget(nil) else applyTarget(tp[1], tp[2]) end
    end
    -- a hidden frame runs no OnUpdate: draw once so an arrow wanted during the fight appears with content
    if f:IsShown() then pcall(A.Update) end
end)

local function updateCooldown()
    if not btn:IsShown() then return end
    if btn.itemID then
        local start, dur
        if C_Container and C_Container.GetItemCooldown then start, dur = C_Container.GetItemCooldown(btn.itemID)
        elseif C_Item and C_Item.GetItemCooldown then start, dur = C_Item.GetItemCooldown(btn.itemID)
        elseif GetItemCooldown then start, dur = GetItemCooldown(btn.itemID) end
        if start and dur and not U.IsSecret(start) and not U.IsSecret(dur) then cd:SetCooldown(start, dur) end
    elseif btn.spellID then
        local start, dur
        if C_Spell and C_Spell.GetSpellCooldown then local c = C_Spell.GetSpellCooldown(btn.spellID) start, dur = c and c.startTime, c and c.duration
        elseif GetSpellCooldown then start, dur = GetSpellCooldown(btn.spellID) end
        if start and dur and not U.IsSecret(start) and not U.IsSecret(dur) then cd:SetCooldown(start, dur) end
    end
end

-- ---------------------------------------------------------------------------
-- Update loop
-- ---------------------------------------------------------------------------
local lastMode
local acc, slow = 0, 0
-- The pointer is an archery arrow in natural colours (steel head, wooden shaft, feathers; tools/gen_pointer.py), the
-- same at every distance: the distance is the text under it.  History: a pointing hand in the class colour until
-- 2026-11-11, then a flat arrow coloured by distance; the owner asked for a realistic arrow and no ETA line on 2026-11-12.
local function setPointer()
    arrow:SetTexture(TEX .. "arrow")
    arrow:SetVertexColor(1, 1, 1)
end
A.SetPointer = setPointer
-- close to something to kill (Router.NEAR_YARDS): crossed bones, upright, in place of the pointer (owner, 2026-12-03)
local function setKill()
    arrow:SetTexture(TEX .. "crossbones")
    arrow:SetVertexColor(1, 1, 1)
    arrow:SetRotation(0)
end

function A.Update()
    if not NS.db or not NS.db.profile.arrow.enabled then setShown(false) return end
    -- while dead the pointer still has a job (get back to the body) even with no step loaded
    local dead = NS.Router and NS.Router.IsDead()
    if not NS.Progress.current and not dead then
        setShown(false)
        applyTarget(nil)
        if f:IsShown() then arrow:Hide() title:SetText("") sub:SetText("") end   -- in combat: stays up, empty
        return
    end
    setShown(true)
    local rec = NS.Router and NS.Router.Recommendation()
    if not rec then arrow:Hide() applyButton("hide") applyTarget(nil) title:SetText("") sub:SetText("") return end
    title:SetText(rec.text or "")
    if rec.dead then
        -- no Hearthstone, no quest item, no turn-in: hide the secure button outright
        applyTarget(nil)
        if btn:IsShown() or pending then applyButton("hide") end
        title:SetTextColor(1, 0.55, 0.55)
        if rec.mode == "release" or not rec.wx then
            arrow:Hide()
            sub:SetText(rec.why and ("|cffff9900" .. rec.why .. "|r") or "")
            lastMode = rec.mode
            return
        end
        local map, x, y, inst, pwx, pwy = U.PlayerPos()
        if not pwx or inst ~= rec.inst then
            arrow:Hide() sub:SetText("|cffff9900corpse is on another continent|r")
            return
        end
        arrow:Show()
        setPointer()
        arrow:SetRotation(math.atan2(rec.wx - pwx, rec.wy - pwy) - (GetPlayerFacing() or 0))
        sub:SetText(U.FmtDist(rec.dist) .. "  |cffff9900(your corpse)|r")
        lastMode = rec.mode
        return
    end
    title:SetTextColor(1, 0.82, 0)
    if (rec.mode == "item" or rec.mode == "hearth" or rec.mode == "teleport") and (rec.item or rec.spell) then
        arrow:Hide()
        applyTarget(nil)
        applyButton("show", rec.item, rec.spell, rec.text, rec.toy)
        updateCooldown()
        -- in combat the secure button cannot be changed: it still holds its earlier action (or none), so do not offer it
        sub:SetText(pending and "|cffff9900button updates after combat|r"
            or (rec.mode == "item" and "Click to use" or (rec.mode == "teleport" and "Click to teleport" or "Click to hearth")))
        lastMode = rec.mode
        return
    end
    if btn:IsShown() or pending then applyButton("hide") end
    if not rec.wx then
        arrow:Hide()
        applyTarget(nil)
        sub:SetText("|cffff9900no exact location - check quest log (/cr why)|r")
        return
    end
    -- rotate arrow
    local map, x, y, inst, pwx, pwy = U.PlayerPos()
    if not pwx or inst ~= rec.inst then
        arrow:Show()
        applyTarget(nil)
        setPointer()
        arrow:SetRotation(0)
        sub:SetText("Different continent - take the transport shown")
        return
    end
    local dx, dy = rec.wx - pwx, rec.wy - pwy
    local dist = math.sqrt(dx * dx + dy * dy)
    -- HereBeDragons world axes: x grows WEST, y grows NORTH (GetXY() returns top, left). Bearing measured like
    -- GetPlayerFacing(): 0 = north, counter-clockwise positive -> atan2(west, north). With the arguments the
    -- other way round the arrow was a compass rose (rotated/mirrored), not "up = you are facing the target".
    local bearing = math.atan2(dx, dy)
    local facing = GetPlayerFacing() or 0
    -- the pointer never turns into an "arrived" ring: it keeps aiming at the spot down to 0 yd
    arrow:Show()
    if rec.kill then
        setKill()
        local names = NS.Beacon and NS.Beacon.TargetNames and NS.Beacon.TargetNames(rec.step)
        applyTarget(buildTargetMacro(names), names)
    else
        applyTarget(nil)
        setPointer()
        arrow:SetRotation(bearing - facing)
    end
    local tag = ""
    if rec.locSource == "quest" then tag = "  |cff6ac9ff(quest objective)|r"
    elseif rec.locSource == "learned" then tag = "  |cff7ddf8f(learned spot)|r"
    elseif rec.locSource == "zone" then tag = "  |cffff9900(zone only)|r"
    elseif rec.locSource == "borrowed" then tag = "  |cffff9900(next known step)|r" end
    local distText = U.FmtDist(dist)
    if rec.kill then distText = "In hunt area (" .. distText .. ")"
    elseif rec.area then distText = "In objective area (" .. distText .. ")" end
    sub:SetText(distText .. tag)
    lastMode = rec.mode
end

f:SetScript("OnUpdate", function(_, el)
    acc = acc + el
    if acc < 0.05 then return end
    acc = 0
    local ok, err = pcall(A.Update)
    if not ok then NS:Debug("Arrow: " .. tostring(err)) end
end)

function A.ApplySettings()
    if InCombatLockdown() then settingsPending = true return end   -- protected frame: applied when combat ends
    local p = NS.db.profile.arrow
    f:ClearAllPoints(); f:SetPoint(p.point or "TOP", UIParent, p.point or "TOP", p.x or 0, p.y or -180)
    f:SetScale(p.scale or 1); f:SetAlpha(p.alpha or 1)
    setShown(p.enabled and true or false)
end
NS:On("PLAYER_READY", A.ApplySettings)
-- a hidden frame runs no OnUpdate, so a step that arrives while the arrow is hidden (a guide loaded with none open
-- before, the next guide after one ends) has to draw it from here
NS:On("STEP_CHANGED", function() acc = 1 if not f:IsShown() then pcall(A.Update) end end)
