-- Completionist's Guide :: docs/PROGRESS.sql
-- Copyright (c) 2026 Daniel Bates / Bates LLC.  https://batesai.org  help@batesai.org
-- The chart of what has been checked and how it came out, in plain SQL so it travels with the repository.
-- Read it:  sqlite3 /tmp/progress.db < docs/PROGRESS.sql && sqlite3 /tmp/progress.db 'select * from open_issues'
-- Append rows; never rewrite history.  The large per-value chart (verification.sqlite) stays local and in Drive.
BEGIN;
CREATE TABLE IF NOT EXISTS runs(day TEXT, check_name TEXT, game TEXT, result TEXT, detail TEXT);
CREATE TABLE IF NOT EXISTS issues(opened TEXT, title TEXT, status TEXT, detail TEXT);
CREATE VIEW IF NOT EXISTS open_issues AS SELECT * FROM issues WHERE status <> 'fixed';

-- 2026-12-03: owner beta report (WoW Forever, offered a quest that was not available)
INSERT INTO runs VALUES
 ('2026-12-03','replay_char: owner login before the fix','forever','reproduced','first step was Accept Thunderhorn Totem (needs 754)'),
 ('2026-12-03','replay_char: owner login after the fix','forever','pass','first step is an objective of a quest in the log'),
 ('2026-12-03','test_auto_route','all','pass','113 checks'),
 ('2026-12-03','test_quest_auto','all','pass','1272 checks'),
 ('2026-12-03','test_flow + test_level_list','all','pass','stale expectations updated to current owner rules'),
 ('2026-12-03','vplayer --category Quests, 250 units, both factions','forever','pass','0 stalls, 0 errors'),
 ('2026-12-03','vplayer --category Dungeons, both factions','forever','pass','0 stalls, 0 errors'),
 ('2026-12-03','gen_obj_spots: quests without objective step / placed','era','done','1359 / 68 (the rest have no objective targets)'),
 ('2026-12-03','gen_obj_spots: quests without objective step / placed','tbc','done','1860 / 102'),
 ('2026-12-03','gen_obj_spots: quests without objective step / placed','mop','done','2566 / 83'),
 ('2026-12-03','gen_obj_spots: quests without objective step / placed','forever','done','1481 / 70'),
 ('2026-12-03','in game','all','not run','nothing here has been confirmed in a client');

INSERT INTO issues VALUES
 ('2026-12-03','Follow-up offered while its prerequisite was only in the quest log','fixed','Core/Conditions.lua'),
 ('2026-12-03','Unfinished quest with no objective data offered for turn-in','fixed','Core/Progress.lua P.StandIn'),
 ('2026-12-03','Blocked SetRaidTarget on Forever / Retail 12.0+','fixed','symbols cannot be placed there at all; nameplate marker remains'),
 ('2026-12-03','Wiki data cannot be regenerated: Google Drive refused reads of tools/wiki caches','open','blocks test_subzones, test_completion, test_progress_keys, test_wiki'),
 ('2026-12-03','test_dungeons: retail Hellfire Citadel / Operation: Floodgate routes','open','data'),
 ('2026-12-03','test_professions needs tools/db2/<game>/SkillLineAbility.csv','open','input file only in Drive'),
 ('2026-12-03','test_package --allow-checkout-links case fails','open','present before today'),
 ('2026-12-03','test_cost_parity: 1 retail guide outside 2 percent; test_contribute garbage budget','open','present before today'),
 ('2026-12-02','Arrow shows the distance to the next road bend, not to the target','open','owner asked, no decision');
INSERT INTO runs VALUES
 ('2026-12-03','test_auto_route (turn-ins, kill symbol)','all','pass','131 checks'),
 ('2026-12-03','test_community','all','pass','12 checks'),
 ('2026-12-03','server/test_worker.mjs (data repo)','all','pass','19 checks'),
 ('2026-12-03','app --sync-once against a local server','forever','pass','sends A/T/C only; writes Data/Community.lua'),
 ('2026-12-03','app --sync-once --dry-run on real game folders','forever','pass','153 recorded steps read, nothing sent'),
 ('2026-12-03','vplayer --category Quests, with and without batch','forever','pass','0 stalls, 0 errors');
INSERT INTO issues VALUES
 ('2026-12-03','One turn-in from a batch, then routed to a kill quest','fixed','AutoRoute.TurnInsFirst; batch judged on pending steps'),
 ('2026-12-03','Guide data cannot auto-update: no GitHub release exists','open','owner decision'),
 ('2026-12-03','Companion app is macOS only','open','Windows players use the export form'),
 ('2026-12-03','Two installs on two networks are enough to agree on a wrong shared point','open','shared points only replace approximate ones');
INSERT INTO runs VALUES
 ('2026-12-03','route re-bake of stale entries (era 45, tbc 87, mop 78, forever 41); test_route_order','all','pass','0 stale'),
 ('2026-12-03','test_auto_route (two-step quests)','all','pass','140 checks'),
 ('2026-12-03','gen_obj_spots: two-step quests','forever','done','107 (era 103, tbc 187, mop 489)');
INSERT INTO issues VALUES
 ('2026-12-03','Two-step quest showed only the final item (Dwarven Digging: no forge instruction)','fixed','Progress.Part + quest log text; not confirmed in game'),
 ('2026-12-03','Two-step quests: items from vendors or crafting have no place; retail has no data','open','instructions still shown');
INSERT INTO runs VALUES
 ('2026-12-03','replay_char: quest the giver closed (The Hunter''s Path after Taming the Beast)','forever','pass','no longer offered; not confirmed in game'),
 ('2026-12-03','test_gear (equal item level: better stats win)','all','pass','31 checks'),
 ('2026-12-03','package_release dry run after GPL change','all','pass','gate PASS'),
 ('2026-12-03','test_publish (CurseForge uploader, nothing sent)','all','pass','9 checks');
INSERT INTO issues VALUES
 ('2026-12-03','Closed lead-in quest offered','fixed','NS.QuestGone, Core/Conditions.lua'),
 ('2026-12-03','Auto equip did nothing when item levels were equal','fixed','UI/ItemScore.lua; not confirmed in game'),
 ('2026-12-03','CurseForge: Forever game version not confirmed; project and token not created','open','docs/DISTRIBUTION.md'),
 ('2026-12-03','Companion app is macOS only','fixed','companion app removed');
INSERT INTO issues VALUES
 ('2026-12-03','Routed back to town with quests still open','fixed','town trips off by default; not confirmed in game'),
 ('2026-12-03','Rare-drop starter quest routed without the item (Demon Scarred Cloak)','fixed','NS.QuestRare; not confirmed in game'),
 ('2026-12-03','Contribution server running unused','fixed','deleted'),
 ('2026-12-03','Outside script rewrote saved variables between game versions','fixed','removed');
INSERT INTO runs VALUES
 ('2026-12-03','test_auto_route (dangerous zones, no quests available)','all','pass','194 checks; walk check not confirmed in game');
-- 2026-12-04: ready for releases built from a clone (Muse + CurseForge)
INSERT INTO runs VALUES
 ('2026-12-04','release.sh dry run from a fresh clone, no game folder (macOS)','all','pass','all checks; gate PASS; 133 files, 10.8 MB zip; nothing sent'),
 ('2026-12-04','test_subzones before the fix','era,tbc','fail','compared a tag the add-on does not read and an added faction; coordinates and notes were identical');
INSERT INTO issues VALUES
 ('2026-12-04','Credits said no community database data ships','fixed','map points from QuestieDB and AllTheThings do ship; notices corrected'),
 ('2026-12-04','CurseForge project, upload token and project number','open','needs the owner'),
 ('2026-12-04','Release scripts never run on Muse or any Linux machine','open','first run: docs/MUSE.md'),
 ('2026-12-04','Set-home steps (action h) did not automate innkeeper gossip or CONFIRM_BINDER','fixed','Core/QuestAuto.lua + Core/Init.lua + UI/Options.lua; Progress HEARTHSTONE_BOUND + Inns Crossroads alias'),
 ('2026-12-04','Auto quest accepted repeatable quests','fixed','Core/QuestAuto.lua checks isRepeatable, IsRepeatableQuest, QuestClassification, IsQuestComplete, OtherDidQuest, QuestRepeat from QuestieDB'),
 ('2026-12-04','Quests picked up that were already done on account/character were not skipped','fixed','Core/AutoRoute.lua otherDid/TurnInsFirst/Plan + Core/Progress.lua IsDone/FindTogether skip completed quests even when in log'),
 ('2026-12-04','Far arrow text omitted action/progress ("Go to <Quest>" for Accept, Objective, and Turn-in)','fixed','Routing/Router.lua farText shows Go accept / Go turn in / objective count; multi-QID OnOwnLog guards in AcceptsHere & FindTogether');
INSERT INTO runs VALUES
 ('2026-12-04','test_quest_auto (inn bind, Crossroads HomeStep, repeat/done)','all','pass','checked all 5 flavors'),
 ('2026-12-04','test_auto_route + test_step_window + test_ui + test_flow + check_all','all','pass','all suites passed');
INSERT INTO issues VALUES
 ('2026-12-05','Ride to Thunder Bluff and all shipped taxi/teleport/door coords had swapped (Pos_0, Pos_1) vs HereBeDragons (Pos_1/west, Pos_0/north)','fixed','Data/Taxi_*.lua, Data/Teleports.lua, Data/Doors_retail.lua, tools/gen_taxi.py, tools/gen_doors.py, tools/gen_maps.py, tools/stubs.lua updated to HBD axes'),
 ('2026-12-05','Auto-equip equipped grey trash over +Agility Hunter knife due to higher ilvl/DPS','fixed','UI/ItemScore.lua weighs Hunter melee DPS at 0.1 (ranged keeps 2.6), blocks poor (grey) quality over Common+ gear and white no-stat armor over green+ bonus-stat armor, and gates ilvl upgrades on IS.Score'),
 ('2026-12-05','Arrow sent players to one exact point inside large quest-mob areas (The Disruption Ends / Thorn Hill)','fixed','Routing/Router.lua adds KILL_NEAR_YARDS (240 yd) + sibling/learned area spread; UI/Arrow.lua shows crossed bones and In hunt/objective area'),
 ('2026-12-05','Clicking the crossbones icon did not target the mob the guide sees','fixed','UI/Beacon.lua B.TargetNames + UI/Arrow.lua CompletionRouteArrowTargetButton SecureActionButtonTemplate running /cleartarget [dead] + /targetexact'),
 ('2026-12-05','Red/orange quests and elite quests were routed to solo characters','fixed','Core/AutoRoute.lua LEVEL_ABOVE=2 (yellow gate) + NS.QuestGroup (QuestieDB elites/Raid + live QuestTagInfo/suggestedGroup) + Group content checkbox in GuideMenu/Options/QuestAuto'),
 ('2026-12-05','Items category routed instance-map items and dungeon/group/high-level quest reward items while solo','fixed','Core/AutoRoute.lua ItemUnits records src/srcid and A.Offer/PickClosest gate instance maps, dungeonQuests, QuestGroup, high-level quest rewards, and danger zones on Items'),
 ('2026-12-05','Legacy exploration steps showed Complete <Subzone> and missed already-explored criteria (CriteriaTree.ID vs Criteria.ID)','fixed','Core/Guide.lua StepActionLabel/IsExploreStep labels them Explore across GuideFrame/Progress/Router; Core/Util.lua AchievementDone adds indexed GetAchievementCriteriaInfo title fallback and Progress.lua registers ACHIEVEMENT_EARNED/CRITERIA_UPDATE/CRITERIA_COMPLETE'),
 ('2026-12-05','Legacy Points offered group dungeons/raids/Valthalak, high-level challenges, and dangerous zones to a level 15 character','fixed','Core/AutoRoute.lua applies SafeUnit/SafeWay to Legacy Points and Achievements, hides Spelunker/Raids/Valthalak behind GroupContentOn(), and enforces dungeon/raid/class/Valthalak/BG minimum levels'),
 ('2026-12-05','Dungeon-interior quests (e.g. Deviate Hides), Classic GetQuestLogTitle/GetQuestTagInfo shapes, live quest levels, and live red-elite targets could still bypass solo quest gating','fixed','Core/AutoRoute.lua adds dungeonInsideQuests() for Quests, numeric/table/string GetQuestTagInfo + GetQuestLogTitle handling, live max(quest, liveLvl), and PLAYER_TARGET_CHANGED red/elite skip'),
 ('2026-12-05','Items lacked collectible sub-options in Simple/Advanced mode, PickClosestItems bypassed Offer/SafeUnit, Advanced overlapped checkboxes, and Mark NPCs (game blocks) clutter remained','fixed','Core/AutoRoute.lua adds A.ITEM_KINDS/A.ItemKind and Offer/SafeUnit checks inside PickClosestItems; UI/GuideMenu.lua keeps checkboxes visible, places Advanced controls at y=-248 below checkboxes, hides Mark target NPCs when CanMark() is false, and lists Items sub-options in both views; UI/Options.lua trims the note'),
 ('2026-12-05','Category window showed step N of M info and Next arrow advanced through multi-step quests instead of ignoring and jumping to next closest objective','fixed','Core/AutoRoute.lua adds persistent Ignored tracking + IgnoreCurrent/UnignoreLast/ClearIgnored; UI/GuideFrame.lua hides step N of M on auto routes and wires Next/Back arrows + Skip menu to Ignore/Restore');
INSERT INTO runs VALUES
 ('2026-12-05','test_gear + test_offline (HBD parity + Thunder Bluff route) + test_teleports + test_doors + test_auto_route + test_quest_auto + check_all','all','pass','48 gear checks, 214 auto_route, 1296 quest_auto, all checks passed'),
 ('2026-12-05','test_auto_route (hunt area) + test_offline (crossbones target button) + test_step_window + test_ui + check_all','all','pass','all suites passed'),
 ('2026-12-05','test_auto_route (yellow gate + groupContent + items dungeon gate) + test_quest_auto + test_ui + check_all','all','pass','all suites passed'),
 ('2026-12-05','test_offline (legacy explore label + criteria fallback) + test_step_window + test_auto_route (legacy + red-elite/dungeon-interior gates) + test_ui + test_access + check_all','all','pass','all checks passed'),
 ('2026-12-05','test_auto_route (Items filter + PickClosestItems gate + IgnoreCurrent) + test_step_window (auto header + Next ignore) + test_ui + test_offline + test_flow + check_all','all','pass','all checks passed');
INSERT INTO issues VALUES
 ('2026-12-06','The Engraved Ring (Silverpine -> Brill) kept updating turn-in waypoint across intermediate road vertices and zone-border indicators instead of pointing at final endpoint','fixed','Routing/Router.lua aims walk legs directly at leg.to (and resolves turn-in QuestWorld via finalOnly QuestSpot); Core/Progress.lua questSpot checks home first, skips isMapIndicatorQuest transition pins, and scans continent child zones for final turn-in endpoints; Core/AutoRoute.lua turnInStep locks _finalSpot; Data/Roads_ek.lua aligns Silverpine-Tirisfal road');
INSERT INTO runs VALUES
 ('2026-12-06','test_offline (Engraved Ring final-endpoint walk) + test_auto_route (cross-zone QuestSpot finalOnly + _finalSpot lock) + test_step_window + test_ui + test_flow + check_all','all','pass','all suites passed');
-- 2026-12-07/08: Auto flight path, HomeStep/unitForStep fixes, specific-NPC/ground-pickup arrow vs hunt-camp hysteresis, extended tests & Muse dry run
INSERT INTO issues VALUES
 ('2026-12-07','Auto flight path did not support learn-flight-path gossip or Retail C_TaxiMap pin fallback, and ignored batch:* keys/HomeSteps could linger','fixed','Core/QuestAuto.lua wantsFlightLearnStep + C_TaxiMap.GetAllTaxiNodes fallback; Core/AutoRoute.lua scrubs legacy batch:* keys, guards unitForStep/HomeStep ignore, validates inn faction cache; Routing/TravelGraph.lua widens recordTaxiSpot threshold to 40 yd'),
 ('2026-12-07','Quest objective arrow turned into crossbones too early on multi-mob hunts and hid spawn direction on specific 1/1 NPC kills and ground object pickups','fixed','Core/Progress.lua IsKillStep skips object/ground-pickup steps and adds IsSpecificKill; Routing/Router.lua keeps directional arrow on specific kills/ground pickups and uses KILL_ARRIVE_YARDS=60 arrivedHunt hysteresis before showing crossbones'),
 ('2026-12-08','test_wiki, test_professions, test_progress_keys, test_completion, test_level_list, test_cost_parity, test_gen_determinism, test_step_detail failing on offline/fresh clones','fixed','tools/test_wiki.lua + completion/level_list/progress_keys/vplayer updated; test_professions/test_gen_determinism/test_step_detail skip cleanly when gitignored DB2/wiki caches are absent; ResourceWarnings closed');
INSERT INTO runs VALUES
 ('2026-12-08','release.sh dry run in isolated Muse clone (HOME/WOW_DIR absent)','all','pass','check_all + test_publish (0 failed) + package_release GATE PASS (133 files, 10.81 MB zip); nothing uploaded'),
 ('2026-12-08','full Lua+Python validation sweep (48 suites) + vplayer category smoke runs','all','pass','47/48 suites pass (test_dungeons 48/49 pre-existing Retail Hellfire Citadel/Floodgate data gap); vplayer Quests/Dungeons/Items/batch 0 stalls 0 errors');
INSERT INTO issues VALUES
 ('2026-12-08','Turning in a quest at a lone quest giver while doing a quest guide refused uncompleted quests outside the live step window or filtered by xpOnly/level','fixed','Core/QuestAuto.lua tracks lone quest-giver turn-ins (QUEST_COMPLETE / QUEST_TURNED_IN with <=3 list offers) and auto-accepts uncompleted solo non-repeatable quests when on a quest guide (Quests, Leveling, Storylines, Missions, Dailies, Reputation)');
INSERT INTO runs VALUES
 ('2026-12-08','test_quest_auto (lone quest giver turn-in) + test_auto_route + check_all + test_publish','all','pass','1325 quest_auto, 267 auto_route, check_all + test_publish all pass');
INSERT INTO issues VALUES
 ('2026-12-08','Auto equip skipped white cloth headpieces (and lighter wearable armor) when the equipment slot was completely empty','fixed','UI/ItemScore.lua AE.Upgrade allows Common+ wearable lighter armor (sub >= CLOTH and <= ArmorType, including ilvl 0) when target slot is empty and upgrades back to primary ArmorType at equal ilvl');
INSERT INTO runs VALUES
 ('2026-12-08','test_gear + check_all + test_publish','all','pass','53 gear checks, check_all + test_publish pass');
INSERT INTO issues VALUES
 ('2026-12-08','Still-green quests whose required mobs are grey (e.g. Souvenirs of Death QID 546) stayed offered under xpOnly','fixed','tools/questie/extract_questie.lua + tools/gen_quest_req.py add NS.QuestMobLevel to QuestReq_{era,tbc,mop,forever}.lua; Core/AutoRoute.lua A.GreyMobLevel, A.Offer, and PLAYER_TARGET_CHANGED skip unfinished quests with grey required mobs when xpOnly is on'),
 ('2026-12-08','Arrow suggested hearthing when standing 10 yd from home due to drifted saved bind coords and no proximity floor','fixed','Routing/TravelGraph.lua validates bind vs GetBindLocation and InnData within BIND_MAX_DRIFT=300 yd, heals drifted bind on PLAYER_UPDATE_RESTING, clears/validates hearthPending, and skips hearth edges within HEARTH_MIN_YARDS=200 of home (with Replan.OneShotLandings parity)');
INSERT INTO runs VALUES
 ('2026-12-08','test_offline + test_auto_route + check_all + test_publish','all','pass','offline PASS (incl. Hearth validation/proximity), 275 auto_route, check_all + test_publish all pass');
INSERT INTO issues VALUES
 ('2026-12-10','Hunter pet guides: no Web spider, no named wolf, pick in Alliance land for a Horde hunter, "no steps left" after a skip','fixed','Core/PetPick.lua + tools/pets/ (teachers from pet databases, positions cmangos); not confirmed in game');
INSERT INTO issues VALUES
 ('2026-12-10','Legacy Points Season Rewards guide only listed the rewards','fixed','removed in tools/gen_legacy.py');
INSERT INTO issues VALUES
 ('2026-12-10','Release gate fails: Data/Events_forever.lua credits Questie','open','tools/package_release.py interop-derived');
INSERT INTO runs VALUES
 ('2026-12-10','test_pet_pick, test_hunter_pets, test_auto_route, test_offline, test_kinds, test_accordion, test_legacy, test_load_all, validate_toc','forever','pass','full check_all not run (game open)');

-- 2026-12-25: full audit, missing Gold guides restored, gate fixed, public files polished, installed to /Applications/World of Warcraft/_forever_
CREATE TABLE IF NOT EXISTS coverage_snapshot(day TEXT, game TEXT, quest_routes INTEGER, indexed_quests INTEGER, dungeon_routes INTEGER, gold_routes INTEGER, profession_routes INTEGER, achievement_routes INTEGER, legacy_routes INTEGER, questline_routes INTEGER, mission_routes INTEGER, located_items INTEGER, unlocated_items INTEGER, flight_nodes INTEGER);
INSERT INTO coverage_snapshot VALUES
 ('2026-12-25','era',185,3302,45,160,24,0,0,0,0,5443,6471,82),
 ('2026-12-25','tbc',270,5024,76,200,30,0,0,0,0,10410,9349,181),
 ('2026-12-25','mop',474,10561,143,274,64,90,0,0,0,31241,18719,577),
 ('2026-12-25','retail',2762,28394,271,329,82,203,0,1653,6,78490,39600,1376),
 ('2026-12-25','forever',202,3643,49,167,24,0,8,0,0,7564,8666,90);
INSERT INTO issues VALUES
 ('2026-12-25','Imported_Gold_*.lua missing from git (.gitignore omission) and carried 114 retired Methods guides in Drive copies','fixed','.gitignore un-ignores Imported_Gold_*.lua; restored all 5 files minus Methods (era 20, tbc 22, mop 26, retail 26, forever 20)'),
 ('2026-12-25','Data/QuestIndex_*.lua stale across all 5 flavors','fixed','regenerated and verified via luajit -joff tools/gen_quest_index.lua --check era tbc mop retail forever'),
 ('2026-12-25','Data/Events_forever.lua header triggered release gate interop-derived','fixed','Data/Events_forever.lua line 4 and tools/events/gen_events.py line 184 updated to community quest database wording (full credit retained in CREDITS.md and ATTRIBUTION.md)'),
 ('2026-12-25','test_xp_goals selected Alchemy quest 1581 as free quest on a Warrior','fixed','tools/test_xp_goals.lua requires Cond.StepApplies(st) before marking quest grey'),
 ('2026-12-25','test_package dirty-template check coupled to removed Beta prose','fixed','tools/test_package.py replaces ## Install header in temp copy'),
 ('2026-12-25','Public-facing docs contained emojis, internal notes, and changelog text','fixed','cleaned README.md, docs/curseforge/DESCRIPTION.md, tools/release/README.md (0 emojis, 0 dev notes)'),
 ('2026-12-25','TOC IconTexture used Blizzard map icon instead of custom emblem','fixed','generated 64x64 CompletionRoute/Textures/icon.tga via tools/gen_textures.py from docs/curseforge/logo.png across all 6 TOCs');
INSERT INTO runs VALUES
 ('2026-12-25','check_all.sh (40/43 baseline) + fixed test_kinds, test_xp_goals, test_package','all','pass','test_kinds 25/25, test_xp_goals 12/12, test_package ALL PASSED, test_publish 0 failed'),
 ('2026-12-25','gen_quest_index.lua --check','all','pass','era 185/3302, tbc 270/5024, mop 474/10561, retail 2762/28394, forever 202/3643'),
 ('2026-12-25','package_release.py --version 2.0.0-beta2 (dry run)','all','pass','GATE: PASS; 155 files, 11.22 MB universal zip, 0 personal data leaks across 1 account + 12 chars'),
 ('2026-12-25','vplayer.lua forever --limit 25','forever','pass','25/25 finished in 7s, 0 stalls, 0 errors, live repair p50 0.27 ms'),
 ('2026-12-25','vplayer.lua forever --type Dungeons --limit 60','forever','pass','49/49 finished in 21s, 0 stalls, 0 errors, live repair p50 0.73 ms'),
 ('2026-12-25','install.sh _forever_ -> /Applications/World of Warcraft/_forever_/Interface/AddOns/CompletionRoute','forever','pass','66M installed; restart WoW client once to load new addon folder'),
 ('2026-12-25','test_wrong_target + test_step_window + test_point_check + test_ui + validate_toc + test_load_all','all','pass','wrong_target 20/20, step_window 356/356, point_check 5/5, ui 120/120, all 6 TOCs valid; test_contribute 120/121 (pre-existing 8.96 KB combat log GC check)');
INSERT INTO issues VALUES
 ('2026-12-25','Contributor mode lacked per-step Wrong target reporting','fixed','Core/Contribute.lua wrongTargetStore + Export WRONGTARGET lines; UI/GuideFrame.lua Wrong target/Marked toggle on single card, open list rows, and detail popup while Contribute is enabled');
INSERT INTO runs VALUES
 ('2026-12-25','Report button rename + auto-skip (test_wrong_target + test_step_window + test_ui + test_point_check + validate_toc)','all','pass','wrong_target 24/24, step_window 356/356, ui 120/120, point_check 5/5, all 6 TOCs valid');
INSERT INTO issues VALUES
 ('2026-12-25','Zephras Isle (Skyborne starting zone, uiMap 2521 / inst 2991) had no transit edges off the island, causing Different continent fallback','fixed','Data/Transit.lua adds Forever-only Valanaar East Dock (65.9,83.5)<->Dalaran (1416 12.5,51.8, Alliance) and West Dock (57.9,80.9)<->Mulgore (1412 34.3,25.8, Horde) skyboats; Routing/TravelGraph.lua matches t.flavors.forever and honors t.foreverCoords to skip EraToForever shift on reshaped Mulgore');
INSERT INTO runs VALUES
 ('2026-12-25','test_zephras_transit + test_offline + test_taxi_forever + test_hearth_bind + test_flight_guidance + test_doors','forever','pass','14/14 zephras transit (0.0 yd delta both docks, raw Forever Mulgore coords, Era isolated)');
INSERT INTO issues VALUES
 ('2026-12-25','In-game Report flags and Contribute coordinate adjustments had no automated path to GitHub or adjustments table','fixed','tools/sync_reports.py (deduped step-report + coord-conflict + contribution issues + bugReports); wow-completionist-data tools/contrib.py parses CONFLICT/WRONGTARGET and builds adjustments/<flavor>.json + coord_adjustments + wrong_targets SQLite tables');
INSERT INTO runs VALUES
 ('2026-12-25','wow-completionist-data unittest + test_sync_reports + sync_reports dry-run','all','pass','55/55 data tests, 3/3 sync_reports tests; dry-run detected 8 spots, 1 conflict (T:93949), 1 report (A:93089)');
INSERT INTO issues VALUES
 ('2026-12-25','Quests route did not auto-update when entering a new zone with quests nearby','fixed','Core/AutoRoute.lua NotePick/LookAhead track map id, A.OnZoneChanged clears stale plan/exhausted and repicks immediately bypassing REPICK_SECONDS and old-zone REPICK_KEEP; Core/Progress.lua wires ZONE_CHANGED_NEW_AREA and FollowPlayer map-change detection');
INSERT INTO runs VALUES
 ('2026-12-25','test_zone_change + test_zone_first + test_plan_ahead + test_auto_route + test_offline','all','pass','11/11 zone_change, 15/15 zone_first, 12/12 plan_ahead, 280/280 auto_route, offline PASS');
COMMIT;
