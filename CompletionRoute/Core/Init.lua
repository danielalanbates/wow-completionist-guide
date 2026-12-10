-- CompletionRoute :: Core/Init.lua
-- Addon namespace, flavor detection, saved variables, event bus.
local ADDON, NS = ...
_G.CompletionRoute = NS
NS.name = ADDON
NS.version = C_AddOns and C_AddOns.GetAddOnMetadata and C_AddOns.GetAddOnMetadata(ADDON, "Version") or (GetAddOnMetadata and GetAddOnMetadata(ADDON, "Version")) or "dev"

-- ---------------------------------------------------------------------------
-- Flavor detection
-- ---------------------------------------------------------------------------
local toc = select(4, GetBuildInfo())
NS.tocversion = toc
if toc >= 100000 then NS.flavor = "retail"
elseif toc >= 50000 then NS.flavor = "mop"
elseif toc >= 40000 then NS.flavor = "cata"
elseif toc >= 30000 then NS.flavor = "wrath"
elseif toc >= 20000 then NS.flavor = "tbc"
else NS.flavor = "era" end
NS.isClassic = toc < 100000
-- WoW Forever (product wowf, client 1.60.x, Interface 16001): Era content on the modern client.  It runs the era
-- code path (NS.flavor == "era": era guides, no flying, Classic speeds) with its own data where Forever differs:
-- QuestV2 (+1,811 quest ids), taxi nodes (Mount Hyjal, Riverglades, Zephras Isle) and four reshaped zone maps
-- (Data/MapFix_forever.lua).  NS.dataFlavor names the data set ("forever"); NS.flavor stays "era".
-- WOW_PROJECT_ID alone cannot tell (Forever reports its own WOW_PROJECT_CAMELOT on newer builds, and some
-- builds share Retail's id), so the interface range decides, with the constant as a second signal.
NS.isForever = (toc >= 16000 and toc < 17000) or (WOW_PROJECT_CAMELOT ~= nil and WOW_PROJECT_ID == WOW_PROJECT_CAMELOT)
if NS.isForever then NS.flavor = "era" end
NS.dataFlavor = NS.isForever and "forever" or NS.flavor

-- ---------------------------------------------------------------------------
-- Defaults
-- ---------------------------------------------------------------------------
NS.defaults = {
    profile = {
        arrow = { enabled = true, scale = 1.0, alpha = 1.0, lock = false, x = 0, y = -180, point = "TOP" },
        frame = { scale = 1.0, alpha = 0.95, width = 320, height = 300, showSteps = 6, lock = false, x = 0, y = 0, point = "CENTER" },
        routing = { enabled = true, reorder = true, baked = true, hearth = true, taxi = true, transit = true, window = 24,
                    teleports = true,         -- class teleports, hearth toys, engineering transporters (Data/Teleports.lua)
                    mountSpeed = nil, taxiSpeed = 32,   -- runSpeed, terrainFactor: Routing/CostModel.lua sets them
                    -- "known": fly only INTO flight paths this character has discovered (account-wide on retail, where the
                    -- client shares them; per character on WoW Forever); walking to a new flight master to pick it up is fine.
                    -- "faction": every flight master your faction can use, discovered or not (the old default).
                    taxiPolicy = "known",
                    preferTaxi = false,       -- comfort mode: favors flight paths when available
                    roads = true, roadFactor = 1.0, learnRoads = false },
        beacon = { enabled = true, scale = 1.0, pins = true, markSymbols = true, bounce = true, icon = "action",
                   highlightTaxi = true },   -- mark where to fly on the flight map / taxi frame
        accountWide = false,     -- legacy mirror of scope ~= "char"; kept so old saved variables still read
        scope = "char",          -- "char" | "realm" | "flavor" | "account" (see Core/Account.lua)
        externalQuests = true,   -- in the wider scopes, also count quests other addons saw (Core/External.lua)
        accountQuests = true,    -- when accountWide is on, also union by quest ID across guides
        farm = { record = true,          -- remember every world-object node you loot (account-wide)
                 recordUnknown = false,  -- also remember loots whose source the client will not name
                 radius = 40,            -- yards: how close counts as "reached this waypoint"
                 seeds = true,           -- register the shipped coarse circuits (Data/Farm_routes.lua)
                 circuitizeGold = true }, -- fold imported gold guides into a loop instead of a click-through list
        -- guide list (UI/GuideMenu.lua): level is nil while the list follows your own level
        guideList = { onlyLevel = false, groupByLevel = false },
        batchSteps = true,      -- Core/Progress.lua: list everything doable in the same spot under the current step
        autoEquip = true,       -- UI/ItemScore.lua: wear higher item level pieces of the class's armor type
        autoEquipBoE = false,   -- ...including bind-on-equip pieces (binding cannot be undone)
        townTrips = false,      -- Core/AutoRoute.lua A.Plan: go back to town while quests are open out here
        autoAbandonGrey = false, -- Core/QuestAuto.lua: with xpOnly, abandon unfinished grey quests (cannot be undone)
        xpOnly = true,          -- Core/AutoRoute.lua: the Quests route offers only quests that still give experience
        groupContent = false,   -- Core/AutoRoute.lua: include elite and group quests in the Quests route (off for solo)
        contribute = false,     -- Core/Contribute.lua: note where steps are done (the box on the guide window)
        textSize = 2,           -- points added to the addon's small text (Core/Util.lua U.Font); half of it to the rest
        -- Core/QuestAuto.lua: accept / turn in only the quests of the guide's live window; autoChooseReward takes the
        -- reward UI/ItemScore.lua PickReward names (an upgrade, else vendor value); autoBind sets your home at an inn
        -- when a guide step asks for it; autoFlight takes the flight path the router recommends; autoModifier pauses all
        autoAccept = true, autoTurnin = true, autoChooseReward = true, autoBind = true, autoFlight = true, autoModifier = "SHIFT",
        -- UI/Minimap.lua: the round button on the minimap's edge, and where on the edge it sits (degrees, 0 = east,
        -- counter-clockwise; dragging it saves the angle)
        minimapButton = true, minimapAngle = 200,
        debug = false,
    },
    char = {
        guide = nil,          -- currently selected guide id
        step = 1,             -- current step index (in original guide order)
        done = {},            -- [guideid] = { [stepindex] = true }
        skipped = {},         -- [guideid] = { [stepindex] = true }
        knownTaxi = {},       -- [taxiNodeID] = true: flight masters THIS character has discovered (CompletionRouteDB.knownTaxi
                              -- is the account-wide union, used for routing only where the client shares flight paths)
        bind = nil,           -- { map=, x=, y=, name= } learned hearth location
        laps = {},            -- [guideid] = laps walked on this character
    },
}

local function deepcopy(t) local n = {} for k, v in pairs(t) do n[k] = type(v) == "table" and deepcopy(v) or v end return n end
local function fill(dst, src) for k, v in pairs(src) do
    if type(v) == "table" then if type(dst[k]) ~= "table" then dst[k] = {} end fill(dst[k], v)
    elseif dst[k] == nil then dst[k] = v end end end
NS.deepcopy, NS.filldefaults = deepcopy, fill
-- the saved-variable layout (2: marks by step key, questSkip)
NS.DATA_FORMAT = 2
-- saved-variable keys only a developer run may act on (see ADDON_LOADED below)
NS.DEV_KEYS = { "autoVerifyAll", "autoSweep", "autoQuitAfter", "autoVerifyQuit", "autoDemo", "autoFarmTest", "devRun", "verifyRunDone" }

-- ---------------------------------------------------------------------------
-- Tiny event bus + WoW event frame
-- ---------------------------------------------------------------------------
NS.callbacks = {}
function NS:On(evt, fn) self.callbacks[evt] = self.callbacks[evt] or {}; tinsert(self.callbacks[evt], fn) end
function NS:Fire(evt, ...) local l = self.callbacks[evt]; if not l then return end for _, fn in ipairs(l) do fn(...) end end

local f = CreateFrame("Frame")
NS.eventFrame = f
NS.wowHandlers = {}
function NS:RegisterEvent(evt, fn)
    if not self.wowHandlers[evt] then self.wowHandlers[evt] = {}; pcall(f.RegisterEvent, f, evt) end
    tinsert(self.wowHandlers[evt], fn)
end
f:SetScript("OnEvent", function(_, evt, ...)
    local l = NS.wowHandlers[evt]; if not l then return end
    for _, fn in ipairs(l) do local ok, err = pcall(fn, evt, ...) if not ok then NS:Debug("event " .. evt .. ": " .. tostring(err)) end end
end)

-- ---------------------------------------------------------------------------
-- Output helpers
-- ---------------------------------------------------------------------------
local PREFIX = "|cff7ddf8fCompletionist's|r |cffffd200Guide|r: "
function NS:Print(...) print(PREFIX .. strjoin(" ", tostringall(...))) end
function NS:Debug(...) if self.db and self.db.profile.debug then print(PREFIX .. "|cff888888" .. strjoin(" ", tostringall(...)) .. "|r") end end
function NS:Error(...) print(PREFIX .. "|cffff4040" .. strjoin(" ", tostringall(...)) .. "|r") end

-- ---------------------------------------------------------------------------
-- Timers
-- ---------------------------------------------------------------------------
function NS:After(sec, fn) C_Timer.After(sec, fn) end
NS.throttles = {}
-- Coalesce many calls into one within `sec`
function NS:Throttle(key, sec, fn)
    if self.throttles[key] then return end
    self.throttles[key] = true
    C_Timer.After(sec, function() self.throttles[key] = nil; fn() end)
end

-- ---------------------------------------------------------------------------
-- Load
-- ---------------------------------------------------------------------------
NS:RegisterEvent("ADDON_LOADED", function(_, name)
    if name ~= ADDON then return end
    -- migrate from the addon's former name (OpenRoute) on first load after the rename
    if not CompletionRouteDB and _G.OpenRouteDB then CompletionRouteDB = _G.OpenRouteDB end
    if not CompletionRouteCharDB and _G.OpenRouteCharDB then CompletionRouteCharDB = _G.OpenRouteCharDB end
    CompletionRouteDB = CompletionRouteDB or {}
    CompletionRouteCharDB = CompletionRouteCharDB or {}
    fill(CompletionRouteDB, { profile = deepcopy(NS.defaults.profile) })
    -- the layout of this file
    CompletionRouteDB.dataFormat = NS.DATA_FORMAT
    -- autoAdvance: a setting of the first builds that nothing reads any more (steps complete themselves); dropped
    -- from the saved profile so it does not look like it does something
    CompletionRouteDB.profile.autoAdvance = nil
    -- keys that earlier developer builds read at login; nothing reads them now, so they are removed
    for _, k in ipairs(NS.DEV_KEYS) do CompletionRouteDB[k] = nil end
    -- the live window grew from 12 to 24 steps (routing tier B); a saved profile still on the old default follows it,
    -- once, so a player who later sets 12 on the Options slider keeps it
    local routing = CompletionRouteDB.profile.routing
    if routing and not routing.window24 then
        if routing.window == 12 then routing.window = 24 end
        routing.window24 = true
    end
    -- 10 was the default before 12, and every profile saved by the first builds still holds it.  Its own one-time
    -- step, with its own marker: a build that converted only 12 has already set window24 on such a profile.
    if routing and not routing.window10 then
        if routing.window == 10 then routing.window = 24 end
        routing.window10 = true
    end
    -- Flight paths: the route now flies only into flight paths this character has discovered (docs/ROUTING.md). A profile
    -- saved under the old "faction" default moves to "known" once; Options still offers the old rule.
    if routing and not routing.taxiKnown1 then
        if routing.taxiPolicy == "faction" or routing.taxiPolicy == nil then routing.taxiPolicy = "known" end
        routing.assumeAllTaxi = nil
        routing.taxiKnown1 = true
    end
    -- Only retail shares discovered flight paths between characters (Forever's are per character). Older builds copied the account-wide
    -- set into every character on every client, so a Classic character's own set is not known: it starts empty once (the
    -- merged set is kept as knownTaxiMerged, unused) and the next login harvest or flight-master visit fills it.
    NS.taxiShared = (NS.flavor == "retail") or false
    -- WoW Forever flight paths belong to each character (owner, 2026-12-10: a new character was sent to a flight path other
    -- characters had found).  The old harvest read undiscovered flight masters as discovered, both factions alike, so the
    -- sets saved on Forever are cleared once; each character's own flight map refills its set.
    if NS.isForever and not CompletionRouteCharDB.taxiCleared2 then CompletionRouteCharDB.knownTaxi = {} CompletionRouteCharDB.taxiCleared2 = true end
    if NS.isForever and not CompletionRouteDB.taxiCleared2 then CompletionRouteDB.knownTaxi = {} CompletionRouteDB.taxiCleared2 = true end
    CompletionRouteDB.knownTaxi = CompletionRouteDB.knownTaxi or {}
    CompletionRouteCharDB.knownTaxi = CompletionRouteCharDB.knownTaxi or {}
    for id in pairs(CompletionRouteCharDB.knownTaxi) do CompletionRouteDB.knownTaxi[id] = true end
    -- The same again after a session on such an older build (a downgrade and back): it copies the account-wide set into
    -- the character once more.  Those builds (0.x, 1.x) leave their version in luaErrorsVersion, which this build
    -- overwrites only after this point (the ADDON_READY handler below), so it still names the build that ran last.
    local lastMajor = tonumber(tostring(CompletionRouteCharDB.luaErrorsVersion or ""):match("^(%d+)%."))
    local olderRanLast = CompletionRouteCharDB.taxiOwn and lastMajor ~= nil and lastMajor < 2
    if not NS.taxiShared and (not CompletionRouteCharDB.taxiOwn or olderRanLast) then
        if next(CompletionRouteCharDB.knownTaxi) then CompletionRouteCharDB.knownTaxiMerged = CompletionRouteCharDB.knownTaxi end
        CompletionRouteCharDB.knownTaxi = {}
    end
    CompletionRouteCharDB.taxiOwn = true
    NS.db = { profile = CompletionRouteDB.profile, char = CompletionRouteCharDB, global = CompletionRouteDB }
    NS.player = {
        faction = UnitFactionGroup("player"),
        class = select(2, UnitClass("player")),
        race = select(2, UnitRace("player")),
        name = UnitName("player"),
        realm = GetRealmName(),
    }
    NS.loaded = true
    NS:Fire("ADDON_READY")
end)

-- capture our own Lua errors for offline diagnosis (kept in SavedVariables, max 20)
do
    local orig = geterrorhandler and geterrorhandler()
    local pending = {}
    local function record(err)
        local entry = err .. "\n" .. (debugstack and debugstack(3, 5, 5) or "")
        if NS.db then
            NS.db.char.luaErrors = NS.db.char.luaErrors or {}
            if #NS.db.char.luaErrors < 20 then tinsert(NS.db.char.luaErrors, entry) end
        elseif #pending < 20 then tinsert(pending, entry) end
    end
    if seterrorhandler then
        seterrorhandler(function(err)
            if type(err) == "string" and err:find("CompletionRoute") then pcall(record, err) end
            if orig then return orig(err) end
        end)
    end
    NS:On("ADDON_READY", function()
        -- errors recorded by an older build are stale once the addon is updated: keep the log per version
        local ver = tostring(NS.version or (C_AddOns and C_AddOns.GetAddOnMetadata and C_AddOns.GetAddOnMetadata(ADDON, "Version")) or (GetAddOnMetadata and GetAddOnMetadata(ADDON, "Version")) or "?")
        if NS.db.char.luaErrorsVersion ~= ver then NS.db.char.luaErrors, NS.db.char.luaErrorsVersion = {}, ver end
        if #pending > 0 then
            NS.db.char.luaErrors = NS.db.char.luaErrors or {}
            for _, e in ipairs(pending) do if #NS.db.char.luaErrors < 20 then tinsert(NS.db.char.luaErrors, e) end end
        end
        NS.db.char.luaErrors = NS.db.char.luaErrors or {}
    end)
end

NS:RegisterEvent("PLAYER_LOGIN", function()
    NS:Fire("PLAYER_READY")
    NS:Print("v" .. NS.version .. " loaded (" .. (NS.isForever and "forever" or NS.flavor) .. "). Type /cr for help (/or still works).")
end)
