-- CompletionRoute :: UI/Beacon.lua
-- "Where is it?" overlay.  Puts a bouncing marker over the head of the NPC / mob / object the
-- current step wants (via nameplates), puts the game's raid symbols on
-- the wanted NPCs and creatures (a tick box in the guides window), and pins the step location on the minimap and
-- world map.
local ADDON, NS = ...
local U = NS.Util
local B = {}
NS.Beacon = B

local TEX = "Interface\\AddOns\\" .. ADDON .. "\\Textures\\"
local HBDPins = LibStub("HereBeDragons-Pins-2.0", true)

-- ---------------------------------------------------------------------------
-- Which unit names does the current step care about?
-- ---------------------------------------------------------------------------
-- Guide lines carry |T|Name| when the author supplied one; otherwise we mine the step title,
-- which follows the community convention "Accept <Quest> from <NPC>" / "Turn in <Quest> to <NPC>"
-- / "Kill <Mob>".
local TALK = { ".*%f[%a][Tt]alk to%s+(.+)$", "^[Tt]alk to%s+(.+)$", ".*%f[%a][Ss]peak to%s+(.+)$", ".*%f[%a][Ss]peak with%s+(.+)$" }
local TITLE_PATTERNS = {
    A = { ".*%f[%a]from%s+(.+)$", ".*%f[%a][Tt]alk to%s+(.+)$" },
    a = { ".*%f[%a]from%s+(.+)$" },
    T = { ".*%f[%a][Tt]urn in .* to%s+(.+)$", ".*%f[%a]to%s+(.+)$" },
    t = { ".*%f[%a]to%s+(.+)$" },
    K = { "^[Kk]ill%s+(.+)$", "^(.+)$" },
    l = { ".*%f[%a]from%s+(.+)$" },
    C = { ".*%f[%a]from%s+(.+)$", ".*%f[%a][Tt]alk to%s+(.+)$", ".*%f[%a][Ss]peak to%s+(.+)$" },
    -- Note/misc steps are very often "Talk to <NPC>" (common imported note shape)
    N = TALK, M = TALK, ["="] = TALK, U = TALK, ["$"] = TALK,
    B = { ".*%f[%a]from%s+(.+)$" },
    f = { ".*%f[%a]from%s+(.+)$" },
    r = { ".*%f[%a]from%s+(.+)$" },
}
local STRIP = { "%s*%b()%s*$", "%s*<.->%s*", "%s*[%.,;:]%s*$" }

local function cleanName(n)
    if not n then return nil end
    n = U.trim(n)
    for _, p in ipairs(STRIP) do n = n:gsub(p, "") end
    n = U.trim(n)
    -- "x2", counts and objective fragments are not names
    if n == "" or #n > 48 or n:find("^%d") then return nil end
    return n
end

-- each raw name one step gives: the pieces of its T tag, then the first title pattern of its action that matches
local function eachStepName(s, fn)
    if s.target then for piece in tostring(s.target):gmatch("[^;]+") do fn(piece) end end
    local pats = TITLE_PATTERNS[s.action]
    if pats then
        for _, p in ipairs(pats) do
            local m = s.title and s.title:match(p)
            if m then fn(m) break end
        end
    end
end

-- what each wanted name is wanted for: "kill", or the action of the step that named it (B.IconFor)
local kinds = {}
local function kindOf(s)
    if not s then return nil end
    if s.action == "K" or (NS.Progress.IsKillStep and NS.Progress.IsKillStep(s)) then return "kill" end
    return s.action
end

-- returns { [lowercased name] = displayName }
function B.WantedNames()
    local out, n = {}, 0
    for k in pairs(kinds) do kinds[k] = nil end
    -- a corpse cannot talk to quest givers: no over-head markers or target macro while dead
    if NS.Router and NS.Router.IsDead() then return out, 0 end
    local kind
    local function add(name)
        name = cleanName(name)
        if not name then return end
        local low = name:lower()
        if not out[low] then out[low] = name n = n + 1 end
        if kind == "kill" or not kinds[low] then kinds[low] = kind end
    end
    local steps = { NS.Progress.current }
    -- sticky steps that are still open also count (keep those active)
    for _, s in ipairs(NS.Progress.Upcoming(4)) do steps[#steps + 1] = s end
    for _, s in ipairs(steps) do
        if s then kind = kindOf(s) eachStepName(s, add) end
    end
    -- everything listed under the current step ("Batch steps")
    for _, e in ipairs(NS.Progress.together or {}) do
        if e.step then kind = kindOf(e.step) eachStepName(e.step, add) end
        if e.name then kind = "kill" add(e.name) end      -- the game's "X slain" objective
    end
    B.count = n
    return out, n
end

-- The lower-cased names of the NPC or creature one step is about (the same names the markers look for), as a list.
-- Core/Contribute.lua matches a killed or looted creature's name against them, and draws that creature's learned
-- areas for the step.
function B.StepNames(step)
    local out = {}
    if not step then return out end
    eachStepName(step, function(name)
        name = cleanName(name)
        if name then
            name = name:lower()
            for i = 1, #out do if out[i] == name then return end end
            out[#out + 1] = name
        end
    end)
    return out
end

-- Proper-cased target names the step (and active batched kill objectives) sees, in priority order for /targetexact.
function B.TargetNames(step)
    local out, seen = {}, {}
    local function add(name)
        name = cleanName(name)
        if not name then return end
        local low = name:lower()
        if not seen[low] then seen[low] = true out[#out + 1] = name end
    end
    if step then eachStepName(step, add) end
    local q = step and step.qid and step.qid[1]
    if q and NS.Progress and NS.Progress.StepObjective then
        local obj = NS.Progress.StepObjective(q, step)
        local txt = obj and obj.text
        if txt then
            local mob = txt:match("^(.-)%s+slain") or txt:match("^Kill%s+([^:%(]+)")
            if mob then add(mob) end
        end
    end
    if step and step.note then
        local mob = step.note:match("^([^%.%(\n]-)%s+slain")
        if mob then add(mob) end
    end
    for _, e in ipairs((NS.Progress and NS.Progress.together) or {}) do
        if e.name then add(e.name) end
    end
    return out
end

-- ---------------------------------------------------------------------------
-- Nameplate markers
-- ---------------------------------------------------------------------------
local plateMarks = {}      -- nameplate frame -> marker frame
local wanted = {}

-- The over-head icon uses the game's OWN artwork, so it reads instantly the way a quest giver's
-- "!" does. Which icon depends on what the step wants: Guide.ACTION_ICON already maps every step
-- action to a Blizzard texture (gossip "!"/"?", coin, bag, boot...), and kill steps get the
-- familiar raid-target skull. profile.beacon.icon = "arrow" restores the plain arrow.
local RAID_SKULL = "Interface\\TargetingFrame\\UI-RaidTargetingIcon_8"
local DEFAULT_ICON = "Interface\\GossipFrame\\AvailableQuestIcon"

-- The icon over one unit (owner, 2026-12-03: mobs to kill had a giant "?" because every marker took the current
-- step's icon): anything you can attack gets the crossed bones, as does a name wanted for killing; a friendly NPC gets
-- the icon of the step that named it.
local KILL_ICON = TEX .. "crossbones"
function B.IconFor(name, unit)
    if unit and UnitCanAttack and UnitCanAttack("player", unit) then return KILL_ICON, false end
    local kind = name and kinds[name:lower()]
    if kind == "kill" then return KILL_ICON, false end
    return B.MarkerTexture(kind and { action = kind } or NS.Progress.current)
end

-- A flight leg is guidance only (owner, 2026-12-10): the marker over the flight master stays still.
function B.FlightLeg()
    local step = NS.Progress and NS.Progress.current
    if step and step.action == "f" then return true end
    local ok, rec = pcall(function() return NS.Router and NS.Router.Recommendation and NS.Router.Recommendation() end)
    return (ok and rec and rec.mode == "taxi") and true or false
end
function B.MarkerTexture(step)
    local style = (NS.db and NS.db.profile.beacon and NS.db.profile.beacon.icon) or "action"
    if style == "arrow" then return TEX .. "arrow", true end
    local a = step and step.action
    if a == "K" then return RAID_SKULL, false end
    local icon = a and NS.Guide and NS.Guide.ACTION_ICON and NS.Guide.ACTION_ICON[a]
    return icon or DEFAULT_ICON, false
end

local function applyIcon(m)
    if not m or not m.tex then return end
    local tex, rotate = B.IconFor(m.__name, m.__unit)
    if m.__tex ~= tex then
        m.tex:SetTexture(tex)
        m.tex:SetRotation(rotate and math.pi or 0)
        m.__tex = tex
    end
    if m.glow then m.glow:SetShown(rotate and true or false) end
end
function B.RefreshIcons()
    for _, m in pairs(plateMarks) do applyIcon(m) end
end

local function newMarker(parent)
    local m = CreateFrame("Frame", nil, parent)
    m:SetSize(30, 30)
    m:SetFrameStrata("HIGH")
    local t = m:CreateTexture(nil, "OVERLAY")
    t:SetAllPoints()
    local tex, rotate = B.MarkerTexture(NS.Progress.current)
    t:SetTexture(tex)
    if rotate then t:SetRotation(math.pi) end
    m.tex = t
    m.__tex = tex
    local glow = m:CreateTexture(nil, "ARTWORK")
    glow:SetTexture(TEX .. "ring")
    glow:SetPoint("CENTER", 0, -6)
    glow:SetSize(38, 38)
    glow:SetBlendMode("ADD")
    glow:SetAlpha(0.32)
    glow:SetShown(select(2, B.MarkerTexture(NS.Progress.current)) and true or false)
    m.glow = glow
    -- bob up and down so it reads at a glance in a crowd
    -- Motion is a gentle bob on the ARROW TEXTURE only. Animating the frame itself fought with
    -- re-anchoring on every rescan and made the marker stutter across the screen.
    local ag = m:CreateAnimationGroup()
    ag:SetLooping("BOUNCE")
    local tr = ag:CreateAnimation("Translation")
    tr:SetOffset(0, 5); tr:SetDuration(0.9); tr:SetSmoothing("IN_OUT")
    m.anim = ag
    m.bob = tr
    return m
end

-- ---------------------------------------------------------------------------
-- Raid symbols on the step's NPCs and creatures (owner, 2026-12-02: a tick box instead of the old target button)
-- ---------------------------------------------------------------------------
-- A symbol can sit on one unit at a time, so each is held by the unit it was put on until that unit's nameplate goes,
-- it dies, or B.MARK_HOLD passes.  Never over a symbol someone else set, and never in a raid.
B.MARK_HOLD = 60
local KILL_ORDER = { 8, 7, 6, 5, 4, 3, 2, 1 }     -- skull first
local TALK_ORDER = { 1, 2, 3, 4, 5, 6, 7, 8 }     -- star first
local KILL = { C = true, K = true, l = true }
local holders = {}                                -- [symbol] = { guid, at }
local refused                                     -- the client would not let an add-on set symbols
local calling                                     -- inside our own SetRaidTarget call
-- Retail 12.0 made SetRaidTarget protected, and WoW Forever refuses it too (owner's client, 2026-12-02: the "blocked
-- from an action" error).  Those clients are never asked; the marker over the nameplate still shows the NPC.
function B.CanMark()
    if not SetRaidTarget or refused then return false end
    if NS.isForever then return false end
    local ok, _, _, _, toc = pcall(GetBuildInfo)
    return not (ok and tonumber(toc) and tonumber(toc) >= 120000)
end
function B.MarkingOn()
    local p = NS.db and NS.db.profile.beacon
    return (p and p.enabled and p.markSymbols ~= false) and true or false
end
function B.SetMarking(on)
    NS.db.profile.beacon.markSymbols = on and true or false
    if on then refused = nil B.RescanPlates() B.MarkUnit("target") end
end
function B.MarkUnit(unit)
    if not B.CanMark() or not B.MarkingOn() then return nil end
    if not UnitExists(unit) or (UnitIsPlayer and UnitIsPlayer(unit)) or (UnitIsDead and UnitIsDead(unit)) then return nil end
    if IsInRaid and IsInRaid() then return nil end
    local name = UnitName(unit)
    if U.IsSecret(name) or not name or not wanted[name:lower()] then return nil end
    if GetRaidTargetIndex and GetRaidTargetIndex(unit) then return nil end
    local guid = UnitGUID and UnitGUID(unit)
    if not guid or U.IsSecret(guid) then return nil end
    local step = NS.Progress.current
    local now = (GetTime and GetTime()) or 0
    for _, symbol in ipairs((step and KILL[step.action]) and KILL_ORDER or TALK_ORDER) do
        local h = holders[symbol]
        if not h or h.guid == guid or now - h.at > B.MARK_HOLD then
            holders[symbol] = { guid = guid, at = now }
            calling = true
            pcall(SetRaidTarget, unit, symbol)
            calling = false
            if refused then holders[symbol] = nil return nil end
            return symbol
        end
    end
    return nil
end
function B.ReleaseMark(unit)
    local guid = UnitGUID and unit and UnitGUID(unit)
    if not guid or U.IsSecret(guid) then return end
    for symbol, h in pairs(holders) do if h.guid == guid then holders[symbol] = nil end end
end
local function onRefused(_, addon, fn)
    if addon == ADDON and (calling or tostring(fn):find("SetRaidTarget")) and not refused then
        refused = true
        NS:Print("This game version does not let add-ons place raid symbols; marking is off for this session.")
    end
end
NS:RegisterEvent("ADDON_ACTION_FORBIDDEN", onRefused)
NS:RegisterEvent("ADDON_ACTION_BLOCKED", onRefused)

local function markPlate(plate, unit)
    local name = UnitName(unit)
    if U.IsSecret(name) then return end   -- Retail hides NPC names in combat: leave the mark as it is
    if not name or not wanted[name:lower()] then
        local m = plateMarks[plate]
        if m then m:Hide() m.anim:Stop() m.__parked = nil end
        return
    end
    local m = plateMarks[plate]
    if not m then m = newMarker(plate) plateMarks[plate] = m end
    m.__name, m.__unit = name, unit
    applyIcon(m)
    B.Park(m, plate)
    B.MarkUnit(unit)
end

-- Anchor once and leave it alone. Re-applying SetPoint every rescan while the bob animation is
-- mid-flight is what made the marker jitter.
function B.Park(m, parent)
    local scale = (NS.db and NS.db.profile.beacon and NS.db.profile.beacon.scale) or 1
    if m.__parked ~= parent or m.__scale ~= scale then
        m:ClearAllPoints()
        m:SetPoint("BOTTOM", parent, "TOP", 0, 6)
        m:SetScale(scale)
        m.__parked, m.__scale = parent, scale
    end
    if not m:IsShown() then m:Show() end
    local bob = NS.db and NS.db.profile.beacon and NS.db.profile.beacon.bounce
    if bob == nil then bob = true end
    if B.FlightLeg() then bob = false end
    if bob then
        if not m.anim:IsPlaying() then m.anim:Play() end
    elseif m.anim:IsPlaying() then
        m.anim:Stop()
    end
end

-- ---------------------------------------------------------------------------
-- Legacy nameplates (Era / TBC / MoP Classic).
-- Those clients render nameplates as anonymous WorldFrame children and C_NamePlate.GetNamePlates()
-- comes back EMPTY, so the modern path silently does nothing there. Scan WorldFrame instead and
-- read the unit name out of the plate's FontString, the way classic nameplate addons do.
-- ---------------------------------------------------------------------------
local function plateName(f)
    local function fromRegions(frame)
        if not frame.GetRegions then return nil end
        for _, r in ipairs({ frame:GetRegions() }) do
            if r.GetObjectType and r:GetObjectType() == "FontString" then
                local t = r:GetText()
                if t and t ~= "" then return t end
            end
        end
    end
    local n = fromRegions(f)
    if n then return n end
    if f.GetChildren then
        for _, kid in ipairs({ f:GetChildren() }) do
            n = fromRegions(kid)
            if n then return n end
        end
    end
end

local function legacyPlates()
    local out = {}
    if not WorldFrame or not WorldFrame.GetChildren then return out end
    for _, f in ipairs({ WorldFrame:GetChildren() }) do
        -- Depending on the client generation a nameplate is either an anonymous WorldFrame child
        -- or a named "NamePlate<N>" frame. Accept both; anything else must have no name.
        local fname = f.GetName and f:GetName()
        local looksLikePlate = (not fname) or fname:find("^NamePlate%d*$") ~= nil
        if f.IsObjectType and f:IsObjectType("Frame") and f:IsShown() and looksLikePlate then
            local n = plateName(f)
            if n then out[#out + 1] = { frame = f, name = n } end
        end
    end
    return out
end
B._legacyPlates = legacyPlates

local function markLegacy(entry)
    local f, name = entry.frame, entry.name
    if not wanted[name:lower()] then
        local m = plateMarks[f]
        if m then m:Hide() m.anim:Stop() m.__parked = nil end
        return false
    end
    local m = plateMarks[f]
    if not m then m = newMarker(f) plateMarks[f] = m end
    m.__name, m.__unit = name, nil
    applyIcon(m)
    B.Park(m, f)
    return true
end

function B.RescanPlates()
    if not NS.db or not NS.db.profile.beacon.enabled then
        for _, m in pairs(plateMarks) do m:Hide() m.anim:Stop() m.__parked = nil end
        return
    end
    wanted = B.WantedNames()
    local modern = 0
    if C_NamePlate and C_NamePlate.GetNamePlates then
        for _, plate in ipairs(C_NamePlate.GetNamePlates() or {}) do
            local unit = plate.namePlateUnitToken or (plate.UnitFrame and plate.UnitFrame.unit)
            if unit then markPlate(plate, unit) modern = modern + 1 end
        end
    end
    B.modernPlates = modern
    -- classic clients expose nothing through C_NamePlate; fall back to the WorldFrame scan
    if modern == 0 then
        local n, marked = 0, 0
        for _, e in ipairs(legacyPlates()) do
            n = n + 1
            if markLegacy(e) then marked = marked + 1 end
        end
        B.legacyPlateCount, B.legacyMarked = n, marked
    else
        B.legacyPlateCount, B.legacyMarked = 0, 0
    end
end

NS:RegisterEvent("NAME_PLATE_UNIT_ADDED", function(_, unit)
    if not NS.db or not NS.db.profile.beacon.enabled then return end
    local plate = C_NamePlate and C_NamePlate.GetNamePlateForUnit(unit)
    if plate then wanted = next(wanted) and wanted or B.WantedNames() markPlate(plate, unit) end
end)
NS:RegisterEvent("NAME_PLATE_UNIT_REMOVED", function(_, unit)
    B.ReleaseMark(unit)
    local plate = C_NamePlate and C_NamePlate.GetNamePlateForUnit(unit)
    local m = plate and plateMarks[plate]
    if m then m:Hide() m.anim:Stop() end
end)
NS:On("STEP_CHANGED", function() B.RescanPlates() B.RefreshIcons() B.UpdatePins() B.MarkUnit("target") end)
NS:On("PROGRESS_REFRESHED", function() NS:Throttle("beacon", 0.5, function() B.RescanPlates() B.UpdatePins() end) end)

-- Targeting or mousing over a wanted unit gives it its raid symbol.  The add-on draws nothing on the unit frames: the
-- icon that used to sit beside the target frame landed over the player's own frame (owner, 2026-12-02).
NS:RegisterEvent("PLAYER_TARGET_CHANGED", function() B.MarkUnit("target") end)
NS:RegisterEvent("UPDATE_MOUSEOVER_UNIT", function() B.MarkUnit("mouseover") end)

-- ---------------------------------------------------------------------------
-- Location beacon: minimap + world map pins on the step's coordinates
-- ---------------------------------------------------------------------------
local pins = {}
local function releasePins()
    if not HBDPins then return end
    HBDPins:RemoveAllMinimapIcons(B)
    HBDPins:RemoveAllWorldMapIcons(B)
    for _, p in ipairs(pins) do p:Hide() end
end
-- Pin frames are created HIDDEN and are never shown by us: HereBeDragons reparents and shows
-- them once it has placed them. Showing one ourselves left an unplaced icon floating in the
-- middle of the screen whenever HBD declined the placement.
-- Numbered pins: "1" = the current step (gold), "2" = the next step (blue, smaller).  Hovering one says which it is
-- (owner, 2026-12-10: "a giant number 2 on my map and it doesn't say what it is").
local function pinTooltip(self)
    if not (GameTooltip and self.step) then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:AddLine(self.n == 1 and "1: your current step" or "2: the step after this one")
    GameTooltip:AddLine(NS.Guide.StepTitle(self.step), 1, 1, 1, true)
    GameTooltip:AddLine("Completionist's Guide", 0.6, 0.6, 0.6)
    GameTooltip:Show()
end
local function pin(i, n)
    pins[i] = pins[i] or (function()
        local p = CreateFrame("Frame", nil, UIParent)
        p:SetPoint("CENTER")
        local t = p:CreateTexture(nil, "ARTWORK")
        t:SetAllPoints()
        -- a plain light disc (owner, 2026-12-02: no dark circles; Textures/ring.tga has a dark middle)
        t:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask")
        local fs = p:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        fs:SetPoint("CENTER", 0, 0)
        p.tex, p.label = t, fs
        -- hover only: clicks go through to the map
        if p.EnableMouse then p:EnableMouse(true) end
        if p.SetMouseClickEnabled then p:SetMouseClickEnabled(false) end
        p:SetScript("OnEnter", pinTooltip)
        p:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)
        p:Hide()
        return p
    end)()
    local p = pins[i]
    local big = (n == 1)
    p:SetSize(big and 18 or 12, big and 18 or 12)
    if big then p.tex:SetVertexColor(1, 0.93, 0.55, 0.92) else p.tex:SetVertexColor(0.72, 0.88, 1, 0.85) end
    p.label:SetText(tostring(n))
    p.label:SetTextColor(0, 0, 0)
    return p
end

B.PIN_STEPS = 2   -- current + next
function B.UpdatePins()
    B.pinState = "no lib"
    if not HBDPins then return end
    releasePins()
    B.pinCount, B.pinError = 0, nil
    if not NS.db or not NS.db.profile.beacon.enabled or not NS.db.profile.beacon.pins then
        B.pinState = "disabled" return
    end
    local cur = NS.Progress.current
    if not cur then B.pinState = "no step" return end
    local list = { cur }
    for _, s in ipairs(NS.Progress.Pending(B.PIN_STEPS + 1) or {}) do
        if #list >= B.PIN_STEPS then break end
        if s ~= cur then list[#list + 1] = s end
    end
    local slot = 0
    for n, s in ipairs(list) do
        -- a "2" with no "1" on the same map says nothing: leave it off
        if s.zone and s.coords and (n == 1 or (cur.coords and s.zone == cur.zone)) then
            for j, c in ipairs(s.coords) do
                if j > (n == 1 and 4 or 1) then break end
                slot = slot + 1
                local p = pin(slot, n)
                p.step, p.n = s, n
                local ok, err = pcall(HBDPins.AddMinimapIconMap, HBDPins, B, p, s.zone, c.x, c.y, true, true)
                if not ok then B.pinError = "minimap: " .. tostring(err) end
                local p2 = pin(slot + 20, n)
                p2.step, p2.n = s, n
                -- SHOW_PARENT (1) keeps the pin visible on the parent zone map too
                local ok2, err2 = pcall(HBDPins.AddWorldMapIconMap, HBDPins, B, p2, s.zone, c.x, c.y, 1)
                if not ok2 then B.pinError = (B.pinError and (B.pinError .. " | ") or "") .. "worldmap: " .. tostring(err2) end
                if ok or ok2 then B.pinCount = B.pinCount + 1 end
            end
        end
    end
    if B.pinCount == 0 then B.pinState = "step has no map coords" return end
    B.pinState = ("%d pin(s), current on map %s"):format(B.pinCount, tostring(cur.zone))
end

function B.ApplySettings()
    B.RescanPlates(); B.RefreshIcons(); B.UpdatePins()
end
NS:On("PLAYER_READY", function() NS:After(3, B.ApplySettings) end)

-- ---------------------------------------------------------------------------
-- Flight Map Destination Highlight: marks where to fly when talking to a flight master
-- ---------------------------------------------------------------------------
local taxiMarker
local function getTaxiMarker()
    if taxiMarker then return taxiMarker end
    local m = CreateFrame("Frame", "CompletionRouteTaxiMarker", UIParent)
    m:SetSize(40, 40)
    m:SetFrameStrata("TOOLTIP")

    local arrow = m:CreateTexture(nil, "OVERLAY")
    arrow:SetSize(32, 32)
    arrow:SetPoint("BOTTOM", m, "CENTER", 0, 10)
    arrow:SetTexture(TEX .. "arrow")
    arrow:SetRotation(math.pi) -- pointing downward towards the flight node
    m.arrow = arrow

    local ring = m:CreateTexture(nil, "ARTWORK")
    ring:SetSize(46, 46)
    ring:SetPoint("CENTER", m, "CENTER", 0, 0)
    ring:SetTexture(TEX .. "ring")
    ring:SetBlendMode("ADD")
    ring:SetVertexColor(0.2, 1.0, 0.4, 0.85)
    m.ring = ring

    local label = m:CreateFontString(nil, "OVERLAY", "GameFontHighlightMedium")
    label:SetPoint("BOTTOM", arrow, "TOP", 0, 4)
    if label.SetShadowOffset then label:SetShadowOffset(1, -1) end
    if label.SetTextColor then label:SetTextColor(1, 0.95, 0.2, 1) end
    m.label = label

    if m.CreateAnimationGroup then
        local ag = m:CreateAnimationGroup()
        if ag.SetLooping then ag:SetLooping("REPEAT") end
        local t1 = ag:CreateAnimation("Translation")
        if t1 then
            t1:SetOffset(0, 10); t1:SetDuration(0.35); t1:SetSmoothing("OUT")
            if t1.SetOrder then t1:SetOrder(1) end
        end
        local t2 = ag:CreateAnimation("Translation")
        if t2 then
            t2:SetOffset(0, -10); t2:SetDuration(0.35); t2:SetSmoothing("IN")
            if t2.SetOrder then t2:SetOrder(2) end
        end
        m.anim = ag
    end

    taxiMarker = m
    B.taxiMarker = m
    return m
end

function B.HideTaxiMarker()
    if taxiMarker then
        taxiMarker:Hide()
        if taxiMarker.anim and taxiMarker.anim.Stop then taxiMarker.anim:Stop() end
    end
end

function B.HighlightTaxiDestination(destNode)
    if not destNode then B.HideTaxiMarker() return end
    if NS.db and NS.db.profile.beacon and NS.db.profile.beacon.highlightTaxi == false then return end
    local m = getTaxiMarker()
    local destName = destNode.name or ""
    local destID = destNode.taxiID

    -- Retail: FlightMapFrame
    if FlightMapFrame and FlightMapFrame:IsVisible() then
        local function attachFlightMapPin()
            if not (FlightMapFrame and FlightMapFrame:IsVisible()) then return end
            local destPin
            if FlightMapFrame.pinPools and FlightMapFrame.pinPools.FlightMap_FlightPointPinTemplate then
                for pin in FlightMapFrame.pinPools.FlightMap_FlightPointPinTemplate:EnumerateActive() do
                    local d = pin.taxiNodeData
                    if d and (d.nodeID == destID or (destName ~= "" and d.name and (d.name:lower():find(destName:lower(), 1, true) or destName:lower():find(d.name:lower(), 1, true)))) then
                        destPin = pin
                        break
                    end
                end
            end
            if destPin then
                m:SetParent(destPin)
                m:ClearAllPoints()
                m:SetPoint("CENTER", destPin, "CENTER", 0, 0)
                m.label:SetText("Fly here: " .. (destPin.taxiNodeData and destPin.taxiNodeData.name or destName))
                m:Show()
                if m.anim and m.anim.Play and not m.anim:IsPlaying() then m.anim:Play() end
            else
                NS:After(0.15, function()
                    if FlightMapFrame and FlightMapFrame:IsVisible() and not m:IsShown() then
                        attachFlightMapPin()
                    end
                end)
            end
        end
        attachFlightMapPin()
        return
    end

    -- Classic: TaxiFrame
    if TaxiFrame and TaxiFrame:IsVisible() and NumTaxiNodes then
        for i = 1, NumTaxiNodes() do
            local name = TaxiNodeName and TaxiNodeName(i)
            if name and (name:lower():find(destName:lower(), 1, true) or destName:lower():find(name:lower(), 1, true)) then
                local btn = _G["TaxiButton" .. i]
                if btn then
                    m:SetParent(btn)
                    m:ClearAllPoints()
                    m:SetPoint("CENTER", btn, "CENTER", 0, 0)
                    m.label:SetText("Fly here: " .. name)
                    m:Show()
                    if m.anim and m.anim.Play and not m.anim:IsPlaying() then m.anim:Play() end
                    return
                end
            end
        end
    end
end

local function onTaxiMapOpened()
    if NS.TravelGraph and NS.TravelGraph.LearnTaxi then
        pcall(NS.TravelGraph.LearnTaxi, true)
    end
    local path = NS.Router and NS.Router.CurrentPath and NS.Router.CurrentPath()
    if path and path.legs then
        for _, leg in ipairs(path.legs) do
            if leg.mode == "taxi" and leg.to then
                B.HighlightTaxiDestination(leg.to)
                return
            end
        end
    end
end

NS:RegisterEvent("TAXIMAP_OPENED", onTaxiMapOpened)
NS:RegisterEvent("TAXIMAP_CLOSED", B.HideTaxiMarker)

-- offline test hook
B._test = { cleanName = cleanName, patterns = TITLE_PATTERNS, plateMarks = plateMarks }

-- ---------------------------------------------------------------------------
-- /cr demo — deterministic proof that the beacon works, on any client, anywhere.
-- Turns on nameplates, picks a real unit standing near you (your target, else the closest
-- nameplate), builds a one-step guide that wants exactly that unit, and loads it. The marker
-- should appear over that unit's head, and the unit gets a raid symbol.
-- ---------------------------------------------------------------------------
function B.Demo()
    if InCombatLockdown() then NS:Error("demo: not in combat, please") return end
    -- nameplate CVars differ by client generation; set every spelling we know and report what stuck
    for _, cv in ipairs({ "nameplateShowAll", "nameplateShowSelf", "nameplateShowFriends",
                          "nameplateShowEnemies", "nameplateShowFriendlyNPCs", "nameplateShowEnemyMinions",
                          "nameplateShowFriendlyMinions", "ShowClassColorInNameplate" }) do
        pcall(SetCVar, cv, "1")
    end
    local name, unit
    if UnitExists("target") then name, unit = UnitName("target"), "target" end
    if not name and C_NamePlate and C_NamePlate.GetNamePlates then
        for _, plate in ipairs(C_NamePlate.GetNamePlates() or {}) do
            local u = plate.namePlateUnitToken or (plate.UnitFrame and plate.UnitFrame.unit)
            if u and UnitExists(u) then name, unit = UnitName(u), u break end
        end
    end
    if not name then
        NS:Error("demo: no unit nearby. Target an NPC (or stand near one) and run /cr demo again.")
        NS.db.char.lastDemo = "no unit nearby"
        return
    end
    local map, x, y = NS.Util.PlayerPos()
    local zone = map and (C_Map.GetMapInfo(map) or {}).name or "?"
    -- an Accept step so the demo shows the icon players already know: the yellow quest "!"
    local line = ("A Talk to %s|M|%.2f,%.2f|Z|%d; %s|T|%s|N|Beacon demo: the marker should be over %s's head.|")
        :format(name, (x or 0.5) * 100, (y or 0.5) * 100, map or 0, zone, name, name)
    NS.Guide.registry["cr:demo"] = nil
    for i, id in ipairs(NS.Guide.list) do if id == "cr:demo" then table.remove(NS.Guide.list, i) break end end
    NS.Guide.Register({ id = "cr:demo", name = "Beacon demo", type = "Leveling", source = "CompletionRoute",
                        zone = map, minlevel = 1, maxlevel = 999, text = line })
    NS.Progress.Load("cr:demo")
    B.ApplySettings()
    B.RescanPlates()
    local tracked = 0
    for _ in pairs(B.WantedNames()) do tracked = tracked + 1 end
    local marked = 0
    for _, m in pairs(plateMarks) do if m:IsShown() then marked = marked + 1 end end
    B.RescanPlates()
    local plates = (C_NamePlate and C_NamePlate.GetNamePlates and #(C_NamePlate.GetNamePlates() or {})) or 0
    marked = 0
    for _, m in pairs(plateMarks) do if m:IsShown() then marked = marked + 1 end end
    local msg = ("demo: unit=%q tracked=%d modernPlates=%d legacyPlates=%d overHeadMarkers=%d marking=%s pins=%s")
        :format(name, tracked, plates, B.legacyPlateCount or 0, marked,
                tostring(B.MarkingOn()), tostring(NS.db.profile.beacon.pins))
    NS:Print(msg)
    NS.db.char.lastDemo = msg
    -- plates can spawn a beat after the guide loads; report again once they have settled
    NS:After(1.5, function()
        B.RescanPlates()
        local n = 0
        for _, m in pairs(plateMarks) do if m:IsShown() then n = n + 1 end end
        B.UpdatePins()
        local m2 = ("demo (settled): modernPlates=%d legacyPlates=%d overHeadMarkers=%d pins=%s%s")
            :format(B.modernPlates or 0, B.legacyPlateCount or 0, n, tostring(B.pinState),
                    B.pinError and (" ERR " .. B.pinError) or "")
        NS:Print(m2)
        NS.db.char.lastDemo = msg .. " | " .. m2
    end)
    return msg
end
