-- Completionist's Guide :: Data/Community.lua
-- Places other players agree on, per game: NS.CommunityData[flavor][key] = "uiMap,x,y,players" (x / y in map %).
-- Empty today: places players send in are merged into the guide data when a release is built.  Read by
-- Core/Community.lua.
local _, NS = ...
NS.CommunityData = NS.CommunityData or {}
