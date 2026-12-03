-- Validates every CompletionRoute *.toc: listed files exist, Interface directive present,
-- no duplicate entries, SavedVariables consistent across flavors, and only files that ship are listed
-- (there is one build: what a TOC lists is what tools/install.sh installs and tools/package_release.py packages).
-- Run: luajit tools/validate_toc.lua   (from repo root)
local tocs = { "CompletionRoute.toc", "CompletionRoute_Mists.toc", "CompletionRoute_TBC.toc", "CompletionRoute_Vanilla.toc",
               "CompletionRoute_Forever.toc", "CompletionRoute_Camelot.toc" }
-- per-TOC must-haves: the Interface number the client reports, and data files the flavor depends on
local REQUIRE = {
    ["CompletionRoute_Vanilla.toc"] = { iface = "11508", files = { "Guides/Imported_Wiki_era.lua" } },
    ["CompletionRoute_Forever.toc"] = { iface = "16001", files = { "Data/Taxi_forever.lua", "Data/MapFix_forever.lua",
        "Guides/Imported_Wiki_forever.lua" },
        forbid = { "Guides/Imported_Wiki_era.lua" } },
}
REQUIRE["CompletionRoute.toc"] = { iface = "120100", files = { "Data/Taxi_retail.lua", "Data/Doors_retail.lua" } }
REQUIRE["CompletionRoute_Camelot.toc"] = REQUIRE["CompletionRoute_Forever.toc"]
-- every flavor loads its own baked route order (tools/optimize_routes.py; generated, gitignored) and no other
local ROUTE_ORDER = { ["CompletionRoute.toc"] = "retail", ["CompletionRoute_Mists.toc"] = "mop", ["CompletionRoute_TBC.toc"] = "tbc",
    ["CompletionRoute_Vanilla.toc"] = "era", ["CompletionRoute_Forever.toc"] = "forever", ["CompletionRoute_Camelot.toc"] = "forever" }
-- The generated guide files that ship (Warcraft Wiki and Blizzard client data; tools/package_release.py RULES), each
-- for the TOC's own flavor only.  Any other Guides/Imported_* line, and every Data/Imported_* line, names a file that
-- never ships (data derived from another addon, generator input, a retired file): a TOC must not list it.
local SHIPPED_GUIDES = { Wiki = true, Spine = true, Gold = true, Professions = true, Achievements = true, QuestLines = true,
    Missions = true, Dungeons = true, Legacy = true }
local function neverShips(rel, flavor)
    if rel:match("^Data/Imported_") then return "no Data/Imported_* file ships" end
    local kind, rest = rel:match("^Guides/Imported_(%a+)_(.+)%.lua$")
    if not kind then
        if rel:match("^Guides/Imported_") then return "not a generated guide file that ships" end
        return nil
    end
    if not SHIPPED_GUIDES[kind] then return "Imported_" .. kind .. "_* never ships" end
    if rest ~= flavor then return "a " .. flavor .. " TOC loads only Imported_" .. kind .. "_" .. flavor .. ".lua" end
    return nil
end
local bodies = {}
local fail = 0
local savedvars = {}
for _, toc in ipairs(tocs) do
    local path = "CompletionRoute/" .. toc
    local fh = io.open(path, "r")
    if not fh then print("FAIL " .. toc .. ": missing"); fail = fail + 1 else
        local seen, hasInterface, n = {}, false, 0
        local body, iface = {}, ""
        for line in fh:lines() do
            line = line:gsub("\r$", "")
            body[#body + 1] = line
            if line:match("^## Interface:") then hasInterface = true iface = line end
            local sv = line:match("^## SavedVariables: (.+)")
            if sv then savedvars[toc] = sv end
            if line ~= "" and not line:match("^##") and not line:match("^#") then
                local rel = line:gsub("\\", "/")
                n = n + 1
                if seen[rel] then print("FAIL " .. toc .. ": duplicate " .. rel); fail = fail + 1 end
                seen[rel] = true
                local why = neverShips(rel, ROUTE_ORDER[toc])
                if why then print("FAIL " .. toc .. ": lists " .. rel .. " (" .. why .. ")"); fail = fail + 1 end
                local f = io.open("CompletionRoute/" .. rel, "r")
                if f then f:close()
                elseif rel:match("^Guides/Imported_") or rel:match("^Data/RouteOrder_") or rel:match("^Data/QuestDeps_")
                    or rel:match("^Data/QuestIndex_") or rel:match("^Data/ObjSpots_") then
                    print("skip " .. toc .. ": " .. rel .. " (baked locally, gitignored)")
                else print("FAIL " .. toc .. ": missing file " .. rel); fail = fail + 1 end
            end
        end
        fh:close()
        bodies[toc] = table.concat(body, "\n")
        if not hasInterface then print("FAIL " .. toc .. ": no ## Interface"); fail = fail + 1 end
        local req = REQUIRE[toc]
        if req then
            local list = {}
            for v in iface:gmatch("%d+") do list[v] = true end
            if not list[req.iface] then print("FAIL " .. toc .. ": ## Interface lacks " .. req.iface); fail = fail + 1 end
            for _, f in ipairs(req.files or {}) do
                if not seen[f] then print("FAIL " .. toc .. ": does not load " .. f); fail = fail + 1 end
            end
            for _, f in ipairs(req.forbid or {}) do
                if seen[f] then print("FAIL " .. toc .. ": must not load " .. f); fail = fail + 1 end
            end
        end
        -- same rule for the quest prerequisite index (tools/gen_quest_deps.py; generated, gitignored) and the quest
        -- index of the routes list's quest counts (tools/gen_quest_index.lua; generated, gitignored)
        local ro = ROUTE_ORDER[toc]
        for _, fl in ipairs({ "era", "tbc", "mop", "retail", "forever" }) do
            for _, kind in ipairs({ "RouteOrder", "QuestDeps", "QuestIndex" }) do
                local f = "Data/" .. kind .. "_" .. fl .. ".lua"
                if fl == ro and not seen[f] then print("FAIL " .. toc .. ": does not load " .. f); fail = fail + 1 end
                if fl ~= ro and seen[f] then print("FAIL " .. toc .. ": must not load " .. f); fail = fail + 1 end
            end
            -- objective locations (tools/gen_obj_spots.py): the client's own flavor only; retail marks quests itself
            local spots = "Data/ObjSpots_" .. fl .. ".lua"
            if fl == ro and fl ~= "retail" and not seen[spots] then print("FAIL " .. toc .. ": does not load " .. spots); fail = fail + 1 end
            if (fl ~= ro or fl == "retail") and seen[spots] then print("FAIL " .. toc .. ": must not load " .. spots); fail = fail + 1 end
            -- the dungeon and raid routes (tools/wiki/gen_dungeons.py; generated, gitignored): every client its own
            local f = "Guides/Imported_Dungeons_" .. fl .. ".lua"
            if fl == ro and not seen[f] then print("FAIL " .. toc .. ": does not load " .. f); fail = fail + 1 end
        end
        -- quest-level skipping: the module comes after Progress (it rebuilds P.steps), the re-planner after the Router;
        -- auto accept / turn-in (Core/QuestAuto.lua) after Util (read at load) and after Skip, whose drops it obeys
        -- the cost model (Routing/CostModel.lua) before the travel graph, the live window, the re-planner and the router that read it
        -- the minimap button (UI/Minimap.lua) on every client, after the options page whose check box drives it
        local order = {}
        local k = 0
        for line in bodies[toc]:gmatch("[^\n]+") do k = k + 1 order[line:gsub("\\", "/")] = k end
        -- the quest counts (Core/QuestCounts.lua) after the guide registry and the account store, before the routes list
        for _, pair in ipairs({ { "Core/Progress.lua", "Core/Skip.lua" }, { "Routing/Router.lua", "Routing/Replan.lua" },
                                { "Core/Guide.lua", "Core/QuestCounts.lua" }, { "Core/Account.lua", "Core/QuestCounts.lua" },
                                { "Core/QuestCounts.lua", "UI/GuideMenu.lua" },
                                -- the dungeon routes register after the guide registry (Core/Guide.lua) like every route file
                                { "Core/Guide.lua", "Guides/Imported_Dungeons_" .. ro .. ".lua" },
                                { "Core/Util.lua", "Core/QuestAuto.lua" }, { "Core/Skip.lua", "Core/QuestAuto.lua" },
                                { "Routing/CostModel.lua", "Routing/TravelGraph.lua" }, { "Routing/CostModel.lua", "Routing/StepOrder.lua" },
                                { "Routing/CostModel.lua", "Routing/Replan.lua" }, { "Routing/CostModel.lua", "Routing/Router.lua" },
                                { "UI/Options.lua", "UI/Minimap.lua" } }) do
            if not (order[pair[1]] and order[pair[2]] and order[pair[1]] < order[pair[2]]) then
                print("FAIL " .. toc .. ": " .. pair[2] .. " must load after " .. pair[1]); fail = fail + 1
            end
        end
        print(("OK   %-24s %d files"):format(toc, n))
    end
end
local ref = savedvars[tocs[1]]
for t, sv in pairs(savedvars) do
    if sv ~= ref then print("FAIL " .. t .. ": SavedVariables differ: " .. sv .. " vs " .. tostring(ref)); fail = fail + 1 end
end
if bodies["CompletionRoute_Forever.toc"] ~= bodies["CompletionRoute_Camelot.toc"] then
    print("FAIL CompletionRoute_Camelot.toc differs from CompletionRoute_Forever.toc (they must be identical)"); fail = fail + 1
end
if fail > 0 then print(fail .. " TOC problem(s)"); os.exit(1) end
print("All TOCs valid.")
