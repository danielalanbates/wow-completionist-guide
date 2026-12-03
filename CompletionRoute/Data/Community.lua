-- Completionist's Guide :: Data/Community.lua
-- Places other players agree on, per game: NS.CommunityData[flavor][key] = "uiMap,x,y,players" (x / y in map %).
-- The companion app overwrites this file with what the contribution server holds (CC BY-SA 4.0); as shipped it is
-- empty.  Read by Core/Community.lua.
local _, NS = ...
NS.CommunityData = NS.CommunityData or {}
