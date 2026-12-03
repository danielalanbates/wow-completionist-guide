-- CompletionRoute :: tools/att/extract_att_items.lua
-- Copyright (c) 2026 Daniel Bates / Bates LLC. All rights reserved.
-- Licensed under PolyForm Noncommercial 1.0.0 + 10% commercial-revenue rider (see LICENSE).
-- https://batesai.org  help@batesai.org
--
-- The Items category's ONLY item list (owner spec 2026-11-28: "only items that are in All The Things").
-- One version folder of the MIT community collection database's compiled db/ -> TSV of facts (ids + uiMap coords):
--   lua tools/att/extract_att_items.lua <clone>/db/<Version> OUT.tsv
-- Rows:  item  itemID  ckind  cid  faction  src  srcid  map  x  y
--   ckind: i item (bags) | t toy | h heirloom | m mount (cid = spell) | p pet (cid = species) | r recipe (cid = spell)
--          | s appearance (cid = sourceID)
--   faction: 0 both, 1 Horde, 2 Alliance (ATT r=)
--   src: where the point comes from - o own coords | c npc | g object | q quest | z nearest coords above it
--   srcid: npc/object/quest id (0 for o/z)
-- An item with no point anywhere above it is written once with map 0 (counted, never routed).
-- Unobtainable things (any u= on the item or above it) and never-shipped categories are skipped.  No text is read.
local dir, out = arg[1], arg[2]
local SKIP = { NeverImplemented = true, HiddenQuestTriggers = true, HiddenAchievementTriggers = true,
               HiddenCurrencyTriggers = true, InGameShop = true, TradingPost = true, Promotions = true,
               BlackMarket = true }
local KIND = { CreateItem = "i", CreateToy = "t", CreateHeirloom = "h", CreateMount = "m", CreateSpecies = "p",
               CreateRecipe = "r", CreateItemSource = "s", CreateNPC = "n", CreateObject = "o", CreateQuest = "q" }

local roots = {}
local DUMMY
local function no() return false end
DUMMY = setmetatable({}, { __index = function() return DUMMY end, __newindex = function() end, __lt = no, __le = no,
  __call = function(_, ...)
    for i = 1, select("#", ...) do local a = select(i, ...); if type(a) == "table" and a ~= DUMMY then return a end end
    return DUMMY
  end })
local function ctor(name)
  return function(...)
    local args, t, ids = { ... }, nil, {}
    for i = 1, select("#", ...) do
      local v = args[i]
      if type(v) == "table" then t = v else ids[#ids + 1] = v end
    end
    t = t or {}
    t.__k, t.__ids = KIND[name] or name, ids
    return t
  end
end
local ns = setmetatable({}, { __index = function(self, k)
  if type(k) == "string" and k:match("^Create") then local f = ctor(k); rawset(self, k, f); return f end
  if k == "AddEventHandler" then
    return function(_, fn) local cats = {}; fn(cats); for _, v in pairs(cats) do roots[#roots + 1] = v end end
  end
  return DUMMY
end })
local env = setmetatable({}, { __index = function(_, k) local v = _G[k]; if v == nil then return DUMMY end; return v end })

local files = {}
local xml = io.open(dir .. "/Database.xml"):read("a")
for f in xml:gmatch('file="Categories/([^"]+)%.lua"') do
  if not SKIP[f] then files[#files + 1] = dir .. "/Categories/" .. f .. ".lua" end
end
for _, f in ipairs(files) do
  local src = io.open(f):read("a"):gsub("^\239\187\191", "")
  local chunk = assert(load(src, "@" .. f, "t", env))
  local ok, err = pcall(chunk, "AllTheThings", ns)
  if not ok then error(f .. ": " .. tostring(err)) end
end

local fmt = string.format
local rows, seen = {}, {}
local function emit(s) if not seen[s] then seen[s] = true; rows[#rows + 1] = s end end
local function firstCoords(t)
  if type(t.coords) ~= "table" then return nil end
  local list = {}
  for map, l in pairs(t.coords) do
    if type(map) == "number" and type(l) == "table" then
      for _, p in ipairs(l) do
        if type(p[1]) == "number" and type(p[2]) == "number" then list[#list + 1] = { map, p[1], p[2] } end
      end
    end
  end
  return #list > 0 and list or nil
end
local function num(v) return type(v) == "number" and v or nil end

-- which item a collectible is, and how the client tells it is owned
local function collectible(t)
  local k, ids = t.__k, t.__ids or {}
  if k == "i" then return num(ids[1]), "i", num(ids[1])
  elseif k == "t" then return num(ids[1]), "t", num(ids[1])
  elseif k == "h" then return num(ids[1]), "h", num(ids[1])
  elseif k == "s" then return num(ids[2]) or num(t.itemID), "s", num(ids[1])
  elseif k == "m" then return num(t.itemID), "m", num(ids[1])
  elseif k == "p" then return num(t.itemID), "p", num(ids[1])
  elseif k == "r" then return num(t.itemID), "r", num(ids[1])
  end
end

local nItems = 0
-- ctx: { fac, src, srcid, pts }  (the nearest npc/object/quest above, and the nearest coordinates above)
local function walk(t, ctx)
  if type(t) ~= "table" or t == DUMMY then return end
  if t.u ~= nil then return end                                   -- unobtainable / removed: never route to it
  local fac = num(t.r) or ctx.fac
  local k = t.__k
  local own = firstCoords(t)
  local item, ckind, cid = collectible(t)
  if item and item > 0 and cid then
    nItems = nItems + 1
    local src, srcid, pts
    if own then src, srcid, pts = "o", 0, own
    elseif ctx.src then src, srcid, pts = ctx.src, ctx.srcid, ctx.pts
    elseif ctx.pts then src, srcid, pts = "z", 0, ctx.pts end
    if pts then
      for _, p in ipairs(pts) do
        emit(fmt("item\t%d\t%s\t%d\t%d\t%s\t%d\t%d\t%.2f\t%.2f", item, ckind, cid, fac or 0, src, srcid, p[1], p[2], p[3]))
      end
    else
      emit(fmt("item\t%d\t%s\t%d\t%d\t-\t0\t0\t0\t0", item, ckind, cid, fac or 0))
    end
  end
  local nctx = ctx
  if (k == "n" or k == "o" or k == "q") and num((t.__ids or {})[1]) and t.__ids[1] > 0 then
    local pts = own or (k ~= "q" and nil) or nil
    if own then
      nctx = { fac = fac, src = (k == "n" and "c") or (k == "o" and "g") or "q", srcid = t.__ids[1], pts = own }
    else
      -- no coordinates on the npc/quest itself: keep the nearer coordinates above, still name the source
      nctx = { fac = fac, src = ctx.pts and ((k == "n" and "c") or (k == "o" and "g") or "q") or nil,
               srcid = t.__ids[1], pts = ctx.pts }
      if not nctx.src then nctx.srcid = nil end
    end
    local _ = pts
  elseif own or fac ~= ctx.fac then
    nctx = { fac = fac, src = ctx.src, srcid = ctx.srcid, pts = own or ctx.pts }
    if own then nctx.src, nctx.srcid = nil, nil end
  end
  if type(t.g) == "table" then for _, c in ipairs(t.g) do walk(c, nctx) end end
  for _, c in ipairs(t) do walk(c, nctx) end
end
local root = { fac = nil }
for _, r in ipairs(roots) do
  if type(r) == "table" and r.__k then walk(r, root)
  elseif type(r) == "table" then for _, c in ipairs(r) do walk(c, root) end end
end
local f = assert(io.open(out, "w"))
for _, s in ipairs(rows) do f:write(s, "\n") end
f:close()
io.stderr:write(fmt("%s: %d item rows, %d collectible entries, %d files\n", dir, #rows, nItems, #files))
