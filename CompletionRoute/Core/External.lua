-- CompletionRoute :: Core/External.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC.  All rights reserved.
-- Licensed under PolyForm Noncommercial 1.0.0 + 10% commercial-revenue rider (see LICENSE). https://batesai.org help@batesai.org
--
-- Other addons' quest history, kept as a SEPARATE database (owner's request, 2026-11-29).
--
-- Our own per-character records stay in NS.db.global.chars (Core/Account.lua), written only by this addon.  Characters
-- another addon has seen are copied into NS.db.global.external[source][id], never into chars, so the two can always
-- be told apart, counted apart, and the imported copy can be dropped (/cr import clear) without touching our own.
--
-- Sources (read only from their saved-variable globals, which the client loads before us: ## OptionalDeps in the TOCs):
--   att        AllTheThings  ATTCharacterData[guid] = { name, realm, class, race, level, Quests = { [qid] = 1 } }
--              Exact lists.  ATT has run on more of the account's characters than this addon has.
--   datastore  DataStore     DataStore_Quests_History[id].Quests = 64 quests per number (bit qid%64 of word ceil(qid/64)),
--              with names from DataStore_CharacterIDs.Set ["Default.<realm>.<name>"] = id.  Saved variables keep a
--              number to ~15 significant digits, so in a word at or above 2^53 the lowest bits did not survive the
--              save; those bits are skipped (a quest there reads "not done" rather than a guess).
--
-- What the imported characters do: in the wider scopes (Server / Game type / Account), while profile.externalQuests is
-- on (default), their quests tick steps and count as done exactly like our own other characters' (Account.lua
-- A.OtherDidQuest, QuestCounts.lua).  They are never used in the "This character" scope.  Imported data is a snapshot:
-- it is refreshed at every login and by /cr import, and kept when the other addon is later disabled.

local ADDON, NS = ...
local X = {}
NS.External = X

X.SOURCES = { "att", "datastore" }
X.SOURCE_LABEL = { att = "AllTheThings", datastore = "DataStore / Altoholic" }

local function store()
    local g = NS.db and NS.db.global
    if not g then return nil end
    g.external = g.external or {}
    for _, s in ipairs(X.SOURCES) do g.external[s] = g.external[s] or {} end
    return g.external
end
X.Store = store

local function now() return (date and date("%Y-%m-%d %H:%M:%S")) or "" end
local function count(set) local n = 0 for _ in pairs(set) do n = n + 1 end return n end

-- ---------------------------------------------------------------------------
-- Readers.  Each returns { [id] = record } or nil when the addon's data is not loaded.
-- record = { name, realm, class, race, level, quests = { [qid] = true }, count, source, seen }
-- ---------------------------------------------------------------------------
function X.ReadATT(src)
    src = src or _G.ATTCharacterData
    if type(src) ~= "table" then return nil end
    local out = {}
    for guid, c in pairs(src) do
        if type(c) == "table" and type(c.Quests) == "table" then
            local q = {}
            for id, v in pairs(c.Quests) do
                local n = tonumber(id)
                if n and n > 0 and v and v ~= 0 then q[n] = true end
            end
            out[tostring(guid)] = { name = c.name, realm = c.realm or "", class = c.class, race = c.race,
                                    level = c.lvl or c.level, quests = q, count = count(q), source = "att" }
        end
    end
    return out
end

-- Bit b (0..63) of a saved DataStore word, or nil when the save could not have kept that bit.
local TWO53 = 2 ^ 53
local function bitOf(v, b)
    if v >= TWO53 then
        local e = math.floor(math.log(v) / math.log(2))   -- the word's top bit
        if b < e - 47 then return nil end                -- saved with ~16 digits: the low bits are rounding noise
    end
    return math.floor(v / 2 ^ b) % 2 == 1
end
X.BitOf = bitOf

function X.ReadDataStore(hist, ids)
    hist = hist or _G.DataStore_Quests_History
    ids = ids or _G.DataStore_CharacterIDs
    if type(hist) ~= "table" or type(ids) ~= "table" or type(ids.Set) ~= "table" then return nil end
    local out = {}
    for key, idx in pairs(ids.Set) do
        local h = hist[idx]
        if type(h) == "table" and type(h.Quests) == "table" then
            local realm, name = tostring(key):match("^[^.]*%.(.-)%.([^.]+)$")
            local q = {}
            for word, v in pairs(h.Quests) do
                word = tonumber(word) v = tonumber(v)
                if word and v and v > 0 then
                    for b = 0, 63 do
                        if bitOf(v, b) then
                            local qid = (word - 1) * 64 + b
                            if b == 0 then qid = word * 64 end      -- qid % 64 == 0 lives in word qid/64, bit 0
                            if qid > 0 then q[qid] = true end
                        end
                    end
                end
            end
            out[tostring(key)] = { name = name or tostring(key), realm = realm or "", quests = q, count = count(q), source = "datastore" }
        end
    end
    return out
end

-- ---------------------------------------------------------------------------
-- Import: replace each source's snapshot with what is loaded now.  A source whose addon is not loaded keeps its old
-- snapshot.  Returns { [source] = characters imported } (nil for a source not loaded).
-- ---------------------------------------------------------------------------
X.gen = 0
function X.Import()
    local s = store()
    if not s then return {} end
    local got = { att = X.ReadATT(), datastore = X.ReadDataStore() }
    local res, changed = {}, false
    for _, src in ipairs(X.SOURCES) do
        local recs = got[src]
        if recs then
            local stamp = now()
            for _, r in pairs(recs) do r.seen = stamp end
            s[src] = recs
            res[src] = count(recs)
            changed = true
        end
    end
    if changed then
        X.gen = X.gen + 1
        if NS.Account and NS.Account.ClearCompletionCaches then NS.Account.ClearCompletionCaches() end
        if NS.Progress and NS.Progress.guide and NS.Progress.Refresh then NS.Progress.Refresh(true) end
    end
    return res
end

function X.Clear()
    local g = NS.db and NS.db.global
    if g then g.external = nil end
    X.gen = X.gen + 1
    if NS.Account and NS.Account.ClearCompletionCaches then NS.Account.ClearCompletionCaches() end
end

-- Is the imported data used?  (Options check box; on by default.)
function X.Enabled()
    local p = NS.db and NS.db.profile
    return not p or p.externalQuests ~= false
end

-- The imported records that count in a scope.  The "realm" scope matches the realm text; "flavor" and "account" take
-- every one (the other addon's file is this client's, so it is this game type already).
function X.InScope(r, sc)
    if sc == "char" then return false end
    if sc == "realm" then
        local me = NS.Account and NS.Account.me
        return (r.realm or "") == ((me and me.realm) or "")
    end
    return true
end
-- One record per character: when both addons have the same character (name and realm), AllTheThings' exact list is
-- used and DataStore's packed one is left out (its low bits can be rounding noise, see the header).
local function twinKey(r) return tostring(r.name) .. "\0" .. tostring(r.realm or "") end
local function deduped(s)
    local out, seen = {}, {}
    for _, src in ipairs(X.SOURCES) do
        for _, r in pairs(s[src] or {}) do
            if type(r) == "table" and type(r.quests) == "table" and not seen[twinKey(r)] then
                seen[twinKey(r)] = true
                out[#out + 1] = r
            end
        end
    end
    return out
end
function X.Records(sc)
    local out = {}
    if not X.Enabled() then return out end
    local s = NS.db and NS.db.global and NS.db.global.external
    if not s then return out end
    for _, r in ipairs(deduped(s)) do
        if X.InScope(r, sc) then out[#out + 1] = r end
    end
    return out
end

-- ---------------------------------------------------------------------------
-- Totals across the account: unique quests completed by any character, by database.
--   own       our records (NS.db.global.chars)
--   imported  every imported record, per source
--   all       the union (each quest id once)
-- ---------------------------------------------------------------------------
function X.Totals()
    local union, own, per = {}, {}, {}
    local nOwn = 0
    for _, c in pairs((NS.db and NS.db.global and NS.db.global.chars) or {}) do
        if type(c) == "table" and type(c.quests) == "table" then
            nOwn = nOwn + 1
            for q in pairs(c.quests) do own[q] = true union[q] = true end
        end
    end
    local s = (NS.db and NS.db.global and NS.db.global.external) or {}
    for _, src in ipairs(X.SOURCES) do per[src] = { chars = 0, quests = 0, set = {} } end
    for _, r in ipairs(deduped(s)) do
        local p = per[r.source]
        if p then
            p.chars = p.chars + 1
            for q in pairs(r.quests) do p.set[q] = true union[q] = true end
        end
    end
    for _, p in pairs(per) do p.quests = count(p.set) p.set = nil end
    return { own = { chars = nOwn, quests = count(own) }, sources = per, all = count(union) }
end

function X.PrintTotals()
    local t = X.Totals()
    NS:Print(("Quests completed across your characters (each quest once): |cffffd200%d|r"):format(t.all))
    NS:Print(("  Completionist's Guide: %d quests from %d characters"):format(t.own.quests, t.own.chars))
    for _, src in ipairs(X.SOURCES) do
        local p = t.sources[src]
        if p.chars > 0 then NS:Print(("  %s: %d quests from %d %scharacters"):format(X.SOURCE_LABEL[src], p.quests, p.chars, src == "datastore" and "more " or "")) end
    end
    if not X.Enabled() then NS:Print("  Imported data is OFF for routing (Options), so only the first line ticks steps.") end
    if NS.Account and NS.Account.GameType and NS.Account.GameType() == "forever" then
        NS:Print("  WoW Forever reports completed quests account-wide, so characters share most of these.")
    end
end

-- At login the other addons' globals are loaded; DataStore refreshes its own history 5 s after login, so read again later.
NS:On("ADDON_READY", function() pcall(X.Import) end)
NS:On("PLAYER_READY", function()
    if C_Timer and C_Timer.After then C_Timer.After(15, function() pcall(X.Import) end) end
end)
