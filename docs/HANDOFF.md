# Handoff for the next AI (written 2026-11-10, 16:30 Pacific)

**2026-12-25 (fresh-clone release gate, Gold guides, custom icon, Forever install):** Audited `master` (`caf941b`).
Restored `CompletionRoute/Guides/Imported_Gold_*.lua` (added `!CompletionRoute/Guides/Imported_Gold_*.lua` to
`.gitignore` and stripped the 114 retired `Methods` guides so counts are era 160 / tbc 200 / mop 274 / retail 329 /
forever 167), refreshed and verified all five `Data/QuestIndex_*.lua`, updated `Data/Events_forever.lua` line 4 and
`tools/events/gen_events.py` line 184 to say "community quest database (GPL-3.0, facts only; CREDITS.md)" so
`package_release.py` clears `interop-derived`, added custom 64x64 `CompletionRoute/Textures/icon.tga` (reproducible
via `tools/gen_textures.py` from `docs/curseforge/logo.png`) referenced by `## IconTexture:` in all six TOCs, fixed
`tools/test_xp_goals.lua` (requires `Cond.StepApplies(st)` before marking grey) and `tools/test_package.py`
(`## Install` replacement marker), removed emojis/dev notes/changelog text from `README.md`,
`docs/curseforge/DESCRIPTION.md`, and `tools/release/README.md`, appended `coverage_snapshot` + audit rows to
`docs/PROGRESS.sql`, verified `vplayer.lua forever` (25/25 Quests, 49/49 Dungeons, 0 stalls/errors), and installed into
`/Applications/World of Warcraft/_forever_/Interface/AddOns/CompletionRoute` (66M; restart WoW once to load it). Fresh
clones (including Muse) now pass `validate_toc`, `gen_quest_index --check`, `check_all.sh`, `test_publish.py`, and
`package_release.py` without Google Drive. No CurseForge upload performed.

**2026-12-11 (plan ahead, owner: "top down view ... next 10 steps ... no wasted movement"):** `A.LookAhead`
(Core/AutoRoute.lua) builds one chain per quest within `PLAN_AREA` and `StepOrder.Route` orders them as one open path
(straight-line yards; farthest-first insertion, Or-opt and reversal; new quests join under `PLAN_DETOUR`). Replanned when
any loop step is done, `planKey` changes, or the player strays. `P.Refresh` puts it ahead of the loaded pick; `P.planned`
turns off the far-turn-in demotion in `TurnInsFirst` and stops `A.Follow`. Profile `planAhead`. Test:
`tools/test_plan_ahead.lua`. Limits: no flights or terrain inside the loop. Open: not confirmed in game.

**2026-12-11 (flight paths, third report):** `GetTaxiNodesForMap` says `isUndiscovered = false` for every node on Forever (74
"known" at level 20). Outside Retail only an open flight map is read (`GetAllTaxiNodes` state at `GetTaxiMapID`, legacy
taxi API), plus `ATTCharacterData[guid].FlightPaths` (`TG.ImportTaxi`); character sets cleared once (`taxiCleared3`).
Checked against the owner's saved data (8 paths, no flight to another). Open: not confirmed in game.

**2026-12-11 (ignored quests are handed in):** `auto.ignoredQuests` kept a finished quest out of `TurnInsFirst`; now only
`auto.ignoredHandIns` (ignored while already complete) does. Test: `tools/test_ignored_turnin.lua`. Reproduced from the
owner's SavedVariables with `tools/replay_char.lua --spec`. Open: not confirmed in game.

**2026-12-11 (escort label, one-leg flights):** `Data/Escorts.lua` (hand-reviewed ids, Classic + TBC) and `G.IsEscort`
(Core/Guide.lua) mark escort quests; others are found by a note sentence starting "Escort ...". `TG.FindPath` now joins
consecutive taxi hops (`leg.hops` keeps the stops). Test: `tools/test_escort_flights.lua`. New TOC file: restart the client
once. Open: nothing confirmed in game; Wrath-to-Retail escorts rely on the note rule alone.

**2026-12-10 (hunter pet guides rebuilt):** `Core/PetPick.lua` writes one step per mode from `Data/PetTargets_forever.lua`.
Rebuild: `tools/pets/extract_beasts.py <cmangos dump>` then `tools/pets/gen_targets.py`; ability teachers are curated in
`tools/pets/teachers.tsv`. Web and Furious Howl rank levels were read from Blizzard's SpellLevels (build 1.60.1.70790).
"No steps left" was a saved skip (`auto.ignored["gpets:pvp"]`), now cleared when the route is chosen. The Season Rewards
legacy guide is removed (owner). Open: nothing confirmed in game; teachers new in Forever or dungeon-only have no
position (Coldrasp, Venomweb Spitter, Deep Widow, all Howl rank 4); `Data/Events_forever.lua` still fails the release
gate (credits Questie).

**2026-12-04 (ready for Muse and CurseForge):** the shipped generated data is now committed; `tools/release.sh` builds
and uploads alpha/beta files from a clone (docs/MUSE.md); the CurseForge webhook is not used; credits corrected
(community-database map points do ship). After a data rebuild, run the packager gate and commit the data. Open: the
owner creates the CurseForge project and token and the project number goes into the TOCs; first run on Muse (Linux
untested); first upload (CurseForge's WoW Forever version unconfirmed). Not confirmed in game.

**2026-12-03 late:** (1) item use is recorded (`Core/Contribute.lua`, kind u); one-count objectives were never recorded
before (step ticked off before the 0.3 s poll). (2) A database-only quest taken after the route started was missing from
`AutoRoute` `unitIndex`, so it did not count as field work. (3) `extract_questie.lua` now reads QuestieDB's
`Forever/traces` (not the inferred relations): re-run `fetch_questie.sh`, then `gen_obj_spots.py forever`.
`Data/QuestReq_forever.lua` was NOT regenerated from the new rows. No server exists: sharing is manual
(`/cr contribute export`).

**2026-12-03 night (2):** home-location suggestion (`AutoRoute.HomeStep`); the route follows the player
(`Progress.FollowPlayer`, `AutoRoute.WithAccepts` / `Follow`; distances are constants at the top of each block).

**2026-12-03 night:** auto equip (`UI/ItemScore.lua` AutoEquip) and auto quest reward (`IS.PickReward`: upgrade, else
vendor value), both tick boxes in the guides window; also: quests in the log that no guide has are routed from
`NS.ExtraQuests`. Tests: `tools/test_gear.lua`. Keep test runs one at a time while the owner plays (RAM).

**2026-12-03 evening:** two-step quests (`Progress.Part`, `NS.QuestParts` from `tools/gen_obj_spots.py`, which needs
`tools/db2/questie/*.sqlite` with the `part` table: re-run `tools/questie/fetch_questie.sh`). Route re-bake complete
(`tools/rebake_stale.py`; the OR-Tools venv was deleted afterwards for disk space). Disk was 8.4 GB free.

**2026-12-03 later:** automatic loop built (docs/AUTO_UPDATE.md): `Core/Community.lua`, the app's `Sync.swift` /
`SyncView.swift`, server in the data repository (`server/`, live). Also: crossed bones on the arrow near kill
objectives; ready turn-ins come before anything else (`AutoRoute.TurnInsFirst`). Not confirmed in game. Never publish a
release without the owner's word. The owner reports bugs while playing: replay offline, fix, test, rsync the changed
files into the clients (leave RouteOrder alone while a bake runs), tell him whether /reload or a restart is needed.

**2026-12-03 (owner playing Forever, Mira Stone):** reported "Accept Thunderhorn Totem" with its prerequisite still
in the log, and objectives not checked first. Fixed on master (PRs #49-#52 merged locally): PRE needs the turn-in
(QuestAuto sets `Cond.preOnLog` to still see what an open NPC window offers); `Progress.StandIn` replaces a turn-in with
an objectives step until the client says complete (client text and marker, else `Data/ObjSpots_<fl>.lua` from
`tools/gen_obj_spots.py`); a quest in your own log is never "done by an alt"; `SetRaidTarget` is never called on
Retail 12.0+ / Forever. Dungeons collect lead-up quests their guide misses. New TOC files: restart the client once.

| Tool | Use |
|---|---|
| `tools/replay_char.lua --sv <copy> --charsv <copy> --name N --surname S --log 754,761:complete --done ...` | what a character sees at login, offline; reproduce a report before fixing it |
| `tools/rebake_stale.py` | re-bake only stale RouteOrder entries (venv with OR-Tools, `CR_TMP` outside the repo) |
| `docs/PROGRESS.sql` | chart of checks run and open issues |

**Working setup today:** clone `/Users/Shared/cg`, venv `/Users/Shared/cg-venv`, job dir `/Users/Shared/cg-tmp`
(local disk: Drive refused reads). Generated data was copied from the installed Forever add-on; the previous build is
in `World of Warcraft/AddOns-archive/`. **Next / possible paths:** (1) when Drive serves reads again, regenerate wiki
guides + dungeons and clear the open issues in PROGRESS.sql; (2) give quests without objective data real C steps in the
generators (needs a rebake); (3) in-game confirmation of client quest markers on Forever; (4) owner decision on the
arrow distance (road bend vs target).

**2026-12-02 (beta session, owner playing Forever):** branch `lag-ui-trade-gating` (PR #51, stacked on #50), installed in
all five clients. (1) Lag root cause: `routing.recordRoads` points became graph nodes (2,830 points: 55 ms / 27 MB per
search, 2 GB to start the Quests route); learned paths are now off (`routing.learnRoads`). (2) Category routes except
Dungeons take one step at a time (`StepOrder.Nearest`); the auto-complete look-ahead must stay >= what it picks from.
(3) `A.Offer`: XP-only (default on), level +3 cap, no holiday quests; trade quests gated (`C.TradeMatch`); data
`Data/QuestReq_<fl>.lua` from `tools/gen_quest_req.py` (rows from extract_questie.lua / extract_att.lua `req`, `lvl`;
gitignored, copied by hand into clients). NOT regenerated: the community-database points were extracted without the
profession constants, so some corrections were lost there too (re-run fetch_questie.sh). New TOC file: the client must be
restarted, not just /reload. Nothing verified in game. (4) The Mac's disk hit 0 twice: iCloud CloudKit cache runaway
(`rm -rf ~/Library/Caches/CloudKit/com.apple.bird/*/MMCS/*; killall bird cloudd`). Older failures still open:
test_flow (2), test_progress_keys (mop data), test_subzones, test_level_list (2), test_package, test_contribute (gc).
Read this first, then `docs/STATUS.md` (newest section on top), `docs/IDEAS.md` and `docs/FINISH_PLAN.md`.

**2026-11-29:** emu-audit-all (PR #49) fafb327 + ee29755, installed in all 5 clients from the Drive canonical folder (`Code/Completionist's Guide`, which holds the generated data incl. Data/ATTItems_*.lua). (1) Core/External.lua imports AllTheThings + DataStore quest history into `NS.db.global.external` (separate from our own `chars`); the wider scopes and the Quests auto-route count it; `/cr quests`, `/cr import [clear]`. (2) AutoRoute skips quests other characters in scope did without recording them done. (3) Forever key is now `Name Surname-Realm`: the old `Mira-` record was shared by ~10 Forever characters (realm name empty), now marked shared. **Gotchas:** `wt-emu`'s working tree is stale (older than its own HEAD; do `git reset --hard origin/emu-audit-all` there before using it), git inside Drive is very slow - commit from a temp clone, then copy tracked files into the canonical folder and run its tools/install.sh. Branch `items-batch` has a superseded copy of the importer (5b5da51); ignore it.
**2026-11-27 (7):** category-routes: routes list = categories only, auto-routes to the closest undone item (Core/AutoRoute.lua); vplayer --category 0 stalls/errors on all 5 (docs/STATUS.md top). Not installed.
**2026-11-27 (6):** att-points merged: community collection database rung (AllTheThings, MIT) after the quest database rung + achievement points; Retail zone-only Wiki 16,602 -> 13,687, Dungeons 6,015 -> 5,081 (docs/STATUS.md top). Rebaked, check_all + vplayer clean. Not installed.

**2026-11-27 (5):** PR #43 review found nothing to fix; legacy-points (PR #44, 964e0d3) merged; QuestIndex_forever regenerated; installed in anniversary/classic/classic_era/retail (Forever running, not installed); Drive synced. Next: owner confirms Innkeeper Wiley and which Legacy id copy Forever counts; install into Forever when closed.
**2026-11-27 (4):** questie-points: community quest database (QuestieDB, GPLv3, facts only) rung after emu; zone-only era -46%, tbc -45%, forever -38%, mop -73%, retail -12% (docs/STATUS.md top). Issue #34 roadmap in IDEAS.md.
**2026-11-27 (3):** emu-spawn-points merged: GPL emulator spawns (cmangos/TrinityCore) fill zone-only/no-point steps; zone-only era -47%, tbc -48%, forever -43%, mop -38%, retail -10% (docs/STATUS.md top). Next: loot-table objectives, Midnight doors.
**2026-11-27 (2):** PR #40 reviewed 201/201 traces ok; PR #41 bake_resume CR_TMP fix merged, installed, synced. mop vplayer: Exploration - Eastern Kingdoms hits the 90 s cap (timing edge). Next: Midnight doors, Retail full vplayer.
**2026-11-27:** shared-overlays merged: subzones only in shared overlays get small-rectangle centres; zone-only tbc -2.4%, mop -3.2% (5% goal missed; docs/STATUS.md top). Next: Midnight doors, Retail full vplayer.
**2026-11-26 late (3):** dungeon-subzones reviewed (150/150 traces ok); Jergosh Classic place fixed (jergosh-classic-page), rebaked, installed, synced. Next: shared overlays (Honor Hold), Midnight doors.
**2026-11-26 night (2):** dungeon-subzones merged: Dungeons guides regenerated after the subzone rung, zone-only tbc -15%, mop -10% (docs/STATUS.md top). Next: shared overlays (Honor Hold), Jergosh Classic location, Midnight doors.
**2026-11-27:** att-points (#45) reviewed: 250 sampled ATT points match source + zone, MIT notice verified in full, installed in all 5 clients, Drive canonical synced. Next: Retail C/T steps (no ATT objectives/enders); subzone rung in gen_dungeons.py.
**2026-11-26 night:** db2-subzones merged: subzone centres from Blizzard WorldMapOverlay cut zone-only steps on all five (docs/STATUS.md top). Next: same rung in gen_dungeons.py; Midnight doors; pocket-map portals.
**2026-11-26 late:** doors-review merged: Uldir door journal-id fix + test; no regressions (era/forever/tbc rerun). Next unchanged.
**2026-11-26 late night:** db2-subzones reviewed; Classic "formerly" guard (Maleb) merged, installed, synced (docs/STATUS.md top). Next: subzone rung in gen_dungeons.py; shared overlays.
**2026-11-26:** retail-vplayer merged: Retail vplayer 2,970 guides, 0 errors/stalls; DB2 instance doors cut no_route 6,431 -> 3,019 (docs/STATUS.md top). Next: Midnight instance doors, pocket-map portals, zone-only steps Era/TBC/Forever.
**2026-11-25 late night:** wiki-refresh-forever reviewed (move-log fix + test), merged, pushed, installed in the clients not running, Drive canonical synced. Next: owner beta feedback; unnamed Forever ids; Retail vplayer.
**2026-11-25 night:** branch wiki-refresh-forever: incremental wiki refresh (`tools/wiki/refresh_changed.py`), Forever quest pins, Forever-only ids charted in `forever_unmapped` (docs/STATUS.md top).
**2026-11-25 evening:** branch history-points-complete finished the history fetch, added the Cataclysm beta rule, regenerated and rebaked (docs/STATUS.md top). Not merged or installed.
**Earlier 2026-11-25:** master a5a92df includes PR #31 (Classic points recovered from pre-4.0.3 wiki revisions,
history fetch only 1,130/~3,300 pages done). Installed in all five clients; not rebaked. Work clone lives in Drive at
`My Drive/Code/_work/CompletionistGuide-work/repo` (nothing under ~ outside Drive). **Next:** finish
`tools/wiki/fetch_coord_history.py --recover`; refresh wiki cache Questbox/Npcbox -> regen -> rebake (+ verification.sqlite
chart rows); Forever-only quest ids. See `docs/STATUS.md` top section.

**2026-11-11 night: there is one build.** The owner runs exactly what a public release ships. Sections 3 to 5 below
were written before that: where they say dev build, fallback points, `--no-fallback`, `--wiki-only`, `--shippable`,
`_gaps` guides, `Imported_Entrances` or a release rebake, read `docs/RELEASE.md` instead. The generators' default
output is the build, and none of those variants exists any more.
**State on 2026-11-12:** that work is branch `public-build-only` (worktree `wt-public`, its own copy of the
regenerated data; gate and tests pass there). It is not merged, installed or baked: `repo/`, the Drive copy and the
five clients still hold the dev build. The steps are in `docs/STATUS.md`, top section, *To apply*; the rebake that
follows covers 1,611 of 1,640 guides.
These notes cover work that was **in flight** when they were written. Before trusting any line, check the real state
with the commands in each table, because jobs may have finished, failed or been cut off since.

## 2026-12-03 (late): add-on only, GPL, CurseForge

| Change | Detail |
|---|---|
| Licence | GPL-3.0-or-later (owner: "the best open license"). Replaces PolyForm + rider for this repository; do not restore it |
| Companion app | deleted (source, installed copy, docs/AUTO_UPDATE.md). Contribution server shut down and archived in wow-completionist-data (it had stored nothing) |
| Contributions | Contribute box -> copy the window's text -> issue form in the data repository -> tools/process_issues.py there |
| Releases | CurseForge: docs/DISTRIBUTION.md, tools/publish_curseforge.py. Nothing published; needs the owner's project and token |
| Blizzard rules | docs/BLIZZARD_RULES.md (binding); AGENTS.md |
| Client driving | the August scripts and their login hooks are removed |
| Cross-version sync | script, launch agent and tests removed. Each game version keeps its own progress |
| Town trips | off by default (`/cr town on`): quests out here are finished first |
| Equip | option "Include bind on equip", off by default |
| Starter items | rare-drop quests wait until the item is held (NS.QuestRare) |

## Speed leveling (2026-12-11)

Owner: "a speed leveling auto quest guide ... route the player from 1 to last level in the most efficient route possible ... automatic ... maybe a 'load' button if it is computationally expensive". It is an extra, opt-in route: the completionist routes are unchanged (they still never drop a quest for experience).

| Part | Where |
|---|---|
| Choice of the next group, whole-plan projection, time slicing | `Core/Speed.lua` |
| Numbers per quest and per level | `Data/QuestXP_{classic,tbc}.lua`, from `tools/speed/gen_quest_xp.py` (cmangos, commits in CREDITS.md) |
| The route walking the group | `Core/AutoRoute.lua` (A.Offer, A.LookAhead), `Core/Progress.lua` |
| Plan window (Calculate button) | `UI/SpeedPlan.lua` |
| Test | `tools/test_speed.lua` |

* Offline estimate, level 1 to 60 as a Tauren hunter: about 114 h, 42 h of it plain killing, worked out in about 4 s of CPU. `SP.GRIND_SHARE` = 0.8; 1.0 estimates 107 h with 68 h killing, 0.6 estimates 125 h with 33 h.
* Not modeled: shared kills between quests, hearthstone, boats and flight paths (long legs are priced as walking or a flight), rested experience, dungeons, group quests, competition for mobs. Forever quests missing from the database are priced at the typical value of their level.
* Never run in a client. To check there: the group it picks, the window heading, the Calculate button, and any hitch while it works.
* MoP and Retail have no numbers (different experience systems).

## 0. The goal (Daniel's words, condensed)

An extremely versatile guide addon, freely available to anyone on **every** version of WoW (Classic Era, TBC Anniversary,
MoP Classic, Retail, WoW Forever) as **one** addon. It has the full feature set of a commercial guide suite, but quests are
community-driven and use only freely available information. **Optimal routing for the chosen guide is the core**: no
other free addon has it. Coverage target: every quest, mission, story, item-started quest and achievement. Results are
charted in SQL (`docs/verification.sqlite`). Daniel beta-tests in game and does not run in-game commands, so location and
quest data must be fixed offline with every resource available. An **online quest database is allowed, including as a
separate GitHub repo** (see section 5, phase 4).

## 1. Owner rules that bind this project

| Rule | Detail |
|---|---|
| No commercial guide content, ever | The project is fully independent. Never read, import, imitate or **name** the commercial guide addon it replaced. It was purged from all git history on 2026-11-07; `tools/install.sh` refuses to install if such files reappear. |
| Data sources | **2026-11-27 owner decision:** Questie/QuestieDB facts (ids, coordinates, relations, drop sources) are allowed under GPLv3, credited in CREDITS.md, never named in the add-on UI (docs/EMU_DATA.md). Earlier text: Quest and NPC data come from the Warcraft Wiki (warcraft.wiki.gg, CC BY-SA 4.0) and Blizzard client data (wago.tools DB2), plus the project's own data. Nothing derived from another addon is read, generated, loaded, installed, baked or shipped (the WoW-Pro adapter and the Questie-derived dev build were both removed on 2026-11-11: an addon for the public cannot depend on one, and the owner runs only the public build; the GatherMate2 and Routes node import in `Core/Farm.lua` went on 2026-11-12 for the same reason). The Questie tooling is in `archive/questie-tooling/`; `tools/measure/` holds one explicit offline comparison that never writes into `CompletionRoute/`. Wiki-derived data ships under CC BY-SA. Code is PolyForm Noncommercial with the 10% commercial rider, all rights reserved (batesai.org, help@batesai.org). |
| One build | What the six TOCs list = what `tools/install.sh` installs = what the generators write by default = what `tools/bake_resume.py` bakes = what `tools/package_release.py` packages (plus the version stamp). `tools/validate_toc.lua`, the installer and the packager's gate each refuse a file outside that set. |
| Testing | Daniel beta-tests in game himself. The AI never logs into Battle.net, launches WoW or drives the game. Verification is offline: `tools/vplayer.lua`, `tools/test_*.lua`, `tools/validate_toc.lua`, plus his reports. |
| Releases | GitHub releases are public and must be bug free, so none is made until Daniel's beta passes. The beta is the local install plus the companion app in /Applications ("Completionist's Guide.app", 2.0.0-beta). The app runs `tools/install.sh` from the Google Drive project folder and does not bundle guide data, so it needs a rebuild only when `app/` changes. |
| Publishing | Work goes to `github.com/danielalanbates/wow-completionist-guide` as a PR. **Merge locally and push**, not with the GitHub merge button or `gh pr merge`: those stamp the owner's primary email on the merge commit, which was purged from history on 2026-11-10. The repo-local `user.email` is the GitHub noreply address. |
| Flight paths (idea #2) | Flight paths are shared across characters **only on Retail and WoW Forever**. On Classic Era, TBC Anniversary and MoP Classic each character has its own. |
| Quest skipping | Skipping a quest warns if later quests need it. Confirming drops the whole chain, **rebuilds the guide** without it, and re-plans for the **least game time (shortest travel)**. Replacement quests are a separate idea, not part of the feature. |
| Mac limits | 8 GB of RAM. Keep at least 8 GB of disk free (guard at 11 GB). Run one heavy job at a time, using `~/Downloads/CompletionistGuide-work/heavy.sh <cmd>` (a lock plus nice 10). Never close, kill or install into a WoW client that is running (`pgrep -lf 'World of Warcraft.app/Contents/MacOS'`). No auto-test loops and no app-launch loops. |
| Where to save | The only place to write is under ~/Downloads. The canonical project copy is Google Drive → My Drive/Code/Completionist's Guide. Archive code that does not work into an archive folder; never delete it silently. |

## 2. Where things live

| What | Where |
|---|---|
| Main work clone (branch `master`) | `~/Downloads/CompletionistGuide-work/repo`. It holds the gitignored generated data (`CompletionRoute/Guides/Imported_{Wiki,Spine,Dungeons,Gold,Professions,Achievements,QuestLines,Missions}_*`, `CompletionRoute/Data/{RouteOrder,QuestDeps,QuestIndex}_*`, `tools/db2`, `tools/wiki/cache`, `tools/wiki/wiki.sqlite`, `docs/verification.sqlite`). No other generated file belongs under `CompletionRoute/`. |
| Offline measurement inputs | `tools/measure/questie/` (gitignored): the older Questie-derived `Imported_Quests_<flavor>.lua` files, read only by `gen_wiki_guides.py --measure-fallback` (`tools/measure/README.md`). |
| Feature worktrees | `~/Downloads/CompletionistGuide-work/wt-skip` (`quest-skip`), `wt-graph` (`routing-graph`), `wt-bug` (`beta-bug-report`), `wt-pkg` (`release-packager`). Their generated-data paths are **symlinks into repo/**, so never write through them. `git worktree list` shows them. |
| Python venv (OR-Tools) | `~/Downloads/CompletionistGuide-work/venv` |
| Optimizer job directory | `<work>/tmp` beside the clone (`TMP_DEFAULT` in `tools/optimize_routes.py`, also `tools/collect_routes.py` and `tools/cost_matrix.lua`; env `CR_TMP` overrides it). Was `~/.claude/jobs/ff3c728a/tmp` until 2026-11-25. Result rows: `routeopt/<flavor>.jsonl`. |
| Canonical copy | Google Drive → My Drive/Code/Completionist's Guide (has the generated data too). Sync with plain `cp` or `rsync` **without `--delete`**: on 2026-11-07 `rsync --delete` wiped the gitignored generated files and they had to be restored from the game folders. |
| Game clients | `/Volumes/EXTERNAL/Video Games/Mac/World of Warcraft/{_classic_era_,_anniversary_,_classic_,_retail_,_forever_}`. `tools/install.sh <dir>` installs the build: the whole `CompletionRoute` folder, file for file what the release zip holds (about 45 MB per client; a client loads only what its own TOC lists). A generated file that is not part of the build stops it. |

## 3. Done on 2026-11-10

* PR #3 (gold guides, secondary professions, guides listed by level) merged.
* The owner's personal email was purged from all git history (file contents and commit metadata) and force-pushed. The merged
  branch was deleted. GitHub still keeps `refs/pull/1-3/head` with the old history, which only GitHub Support can remove.
* `tools/cost_matrix.lua --list` prints each quest guide's id, step count and checksum without computing matrices.
* `docs/IDEAS.md` was added: 60 ranked ideas. Daniel approved #1–#9.
* `tools/bake_resume.py`: the resumable bake driver described in section 4.

## 4. In flight when this was written

* 2026-11-27 verify (`auto-route-verify`): adversarial offline check of AutoRoute. Real bug fixed: a dungeon whose run was
  level-gated was recorded as DONE for good (blocked branch fell through to `done=true`); now marked "blocked" for the sitting and
  re-checked on the next start. test_auto_route.lua 27/27 (new: gated dungeon, per-character isolation). Installed to all 5 clients.

**Update 2026-11-10, 21:20.** The Mac slept from about 20:50 to 21:00, which killed two builders mid-response. To prevent
idle sleep, `caffeinate -is -w <bake pid>` is now attached to the bake driver and ends with it. State:
* `beta-bug-report` is **done**: built, independently verified (1 major and 4 minor findings, all fixed with regression
  tests), and all harnesses pass.
* `routing-graph` and `release-packager` were relaunched with a "continue the interrupted work" brief.
* `quest-skip`: built (6 commits); the correctness check is done, and the routing and performance check was running.
* Bake: 698 of 1,221 guides done.
* Phase 4 (`~/Downloads/CompletionistGuide-work/wow-completionist-data`, local git with no remote) was started early,
  because it touches no addon file. Its build, verify and fix is running.

**Update 2026-11-10, 22:20.** The main bake **finished**: all 1,221 guides, 0 failures, and every flavor's rows are
current (tbc 354, forever 240, mop 772, retail 1021, era 234). The new `RouteOrder_mop.lua` and `RouteOrder_retail.lua`
are installed in `_classic_` and `_retail_` and copied to Drive. The forced map-fix pass (235 era/tbc/forever guides)
started at 22:18 under `caffeinate -is`. If it dies, re-run
`python3 tools/bake_resume.py --flavors era,tbc,forever --force-mapfix`. When it ends, install into
`_classic_era_`, `_anniversary_` and `_forever_`, copy those three RouteOrder files to Drive, and refresh STATUS.

**Update 2026-11-10, 22:45.** From here this file is kept on branch `integration` (worktree `wt-int`).
* `quest-skip` is **done**. It was built, checked by two independent reviewers (1 major and 11 minor or performance
  findings), and all of those were fixed. 542 skip checks pass.
* `integration` (worktree `wt-int`) = `route-bake-finish` + `quest-skip` + `beta-bug-report`. Conflicts were in Slash help,
  README and STATUS (both sides kept). Every harness passes on it, plus the ingest unit tests.
* Phase 2a started as workflow `beta-features-phase2a`: #6 in worktree `wt-ids` (branch `stable-step-id`) and #7 in
  `wt-auto` (branch `auto-quest`), both from `integration`. #9 then #1 wait for `routing-graph`, because they change
  the same cost code.
* Still running: `routing-graph` and `release-packager` (phase-1 resume), the data repo, and the map-fix bake.

**Update 2026-11-10, 22:55.** `routing-graph` and `release-packager` are **done**, both built, verified and fixed, and both
are merged into `integration`, merge order quest-skip → beta-bug-report → routing-graph → release-packager. Fix commit
`472f8a4` resolved three break points between branches:
* The quest-skip re-planner's `FindPaths` was ported to the discovered-flight-path rule.
* `test_bug_report` now expects the new default policy, `known`.
* The packager learned `Data/QuestDeps_*.lua`: only the new `gen_quest_deps.py --wiki-only` build ships, and the
  local build names its sources (Questie-derived gaps guides, storylines) in its header, so the packager refuses
  it. `Data/Teleports.lua` (wiki CC BY-SA) was added too.

Every harness passes on `integration`. Phase 2b (#9 cost model, then #1 bake gate and coordinate-aware checksum) runs
as workflow `beta-features-phase2b` in worktree `wt-cost` (branch `cost-model`, from `integration`). `wt-ids` and
`wt-auto` were branched before these merges, so expect conflicts in Slash help, README and STATUS when they merge.

**Update 2026-11-10, 23:00.** The map-fix bake pass is **done**: 235 guides, 0 failures, and every flavor's rows are
current. All five RouteOrder files are installed in the five clients (route-bake-finish code, which is the current beta)
and copied to Drive. STATUS has the counts. These orders become stale on purpose once #1 changes the checksum, and
then the full rebake follows.

**Update 2026-11-10, 23:15.** Phase 4 is **done**. `wow-completionist-data` was built, reviewed (4 major and 4 minor
findings, all fixed: Classic coordinates read against Blizzard positions with a per-point `confidence`, retail turn-in
pins beat drifting wiki points, shared quest ids, faction-alternative prerequisites), privacy-checked across all history,
and **published** at https://github.com/danielalanbates/wow-completionist-data (public). That repo holds 49 tests, its
own `docs/HANDOFF.md`, and the plan for the addon generators to read from it (not implemented). Its working tree, without
`.git` and `build/`, is copied to Drive at My Drive/Code/wow-completionist-data. The addon README links to it.

**Update 2026-11-11, 03:05.**
* `stable-step-id` (#6) and `auto-quest` (#7) are **done**: built, verified and fixed, then merged into `integration`
  (`d6b6d9f`, `b0dbdf1`). The auto-quest merge moved QuestAuto to key-based skip marks; every harness passes, including
  test_progress_keys (196) and test_quest_auto (1,272). test_skip's 2 ms frame check can flake under machine load; it
  is a known, existing timing check.
* Still running:
  * Phase 2b (`wt-cost`, #9 then #1). It was branched before these two merges, so expect `Core/Guide.lua` conflicts
    (step keys against the new checksum).
  * Phase 5, workflow `coverage-push-phase5`, in two worktrees. Each has **private copy-on-write data** (`cp -c`),
    not links, so its generators may write.
    * `wt-cov1` (`coverage-ach`): achievements, item-started quests, and storylines from wiki and Blizzard data only.
    * `wt-cov2` (`coverage-prof`): profession tiers, no-route rows, the Blasted Lands offset, and `--no-fallback`
      points for release.
  * Their generated data is not merged. Merge the code, then re-run the generators in `repo/` as each branch's
    report says, **before** the full rebake.
* `caffeinate -is -t 36000` holds off sleep until about 13:00.

**Update 2026-11-11, 04:55.** `cost-model` (#9 then #1) is **done**: built, verified (1 major, 5 minor findings), fixed, and
merged into `integration` (`7b92174`). That merge kept both the step keys and `CostModel.Locate`, and loads CostModel in
test_progress_keys and test_quest_auto. Every harness passes **except `test_route_order`, which fails by design**:
checksum v2 makes all 1,953 old RouteOrder entries stale, so until the rebake every guide plays in author order plus
the live window.
* **Full rebake: waits for phase 5.** Phase 5 regenerates most guides, so baking first would only be redone. Order:
  1. merge `coverage-ach` and `coverage-prof` into `integration`;
  2. `git worktree remove wt-int`, then check out `integration` in `repo/`;
  3. re-run the generators in `repo/` as each phase-5 report says, and `tools/gen_quest_deps.py`;
  4. `heavy.sh python3 tools/bake_resume.py --dry-run`, then run it without `--dry-run` (gate on; about 7 to 10 h; safe to
     kill and re-run);
  5. `test_route_order` must pass, then `test_cost_parity` and `unittest tools/test_bake_gate.py`;
  6. install into clients that are not running, sync Drive, open the PR, and merge locally.
* Free-AI second opinion, per the owner's rule to use free AIs where possible. Gemini 2.5 Flash on the free tier
  (gemini-pro-latest hit its quota, 3.8-flash was overloaded) reviewed QuestAuto, Skip, CostModel, Replan and Teleports.
  It reported 2 minor items, and both were rejected:
  * "QuestIsDaily is Classic only": wrong. Retail's own quest frame uses the global.
  * "store nil instead of true for a guide-less root": that would lose the skip, because nil means unskipped
    (Skip.lua:846).
  The script and its output are in the session scratchpad (`freeai/`). Nothing changed.

**Update 2026-11-11, 07:45 (new session; the earlier one was cleared).**
* Phase 5 (`coverage-push-phase5`, run `wf_50bf916c-593`) survived the session change. Both builds and both reviews are
  done (ach: 6 major + 3 minor findings; prof: 4 major + 6 minor). The two fix agents were still running in `wt-cov1` and
  `wt-cov2` (uncommitted edits there are theirs; do not touch). Results: that run's `journal.jsonl`.
* A read-only review of the merged tree runs as `integration-premerge-review` (`wf_d7d40fec-138`): real-client API and
  protected-action safety, cross-feature state and SavedVariables safety, plain Lua 5.1 behaviour and cost; then one
  skeptic verifies every finding. Fixes are applied on `integration` **after** the two coverage branches are merged.
* **Nothing since PR #3 is on GitHub.** A bundle of all local branches is in Drive at
  `My Drive/Code/Completionist's Guide/_wip-backup/` (restore with `git clone <bundle>`). The Drive working tree is still
  the 11-10 beta (code of `route-bake-finish` + its data), on purpose: the companion app installs from it, so it only
  changes when a consistent code + data + bake set exists.
* **Owner's work email in public history.** 40 commits on `origin/master` (2026-09-18 to 2026-11-09) carry the global
  `git config user.email` as author and committer; the 11-10 purge only looked for the other address. Plan: at publish
  time, with all worktrees removed, rewrite author/committer to the GitHub noreply address in a fresh mirror clone
  (`git filter-repo --mailmap`), check that every branch tree is unchanged, keep a rollback bundle, then force-push
  `master`. The repo-local `user.email` is already the noreply address; the global one is the owner's and is left alone.
* `tools/optimize_routes.py`, `tools/cost_matrix.lua` and `tools/collect_routes.py` hardcode a home-directory path for the
  job folder. Replace with `CR_TMP` or `~` expansion before publishing.
* Order from here: phase-5 fixes land -> merge `coverage-ach`, `coverage-prof` -> apply review fixes -> all harnesses ->
  check out `integration` in `repo/` -> regenerate (section 5 of each phase-5 report) -> full rebake -> install, Drive,
  PR, local merge, push.

**Update 2026-11-11, 17:15.**
* A usage limit stopped every agent twice (08:03 and 12:24). `coverage-ach` finished; the `coverage-prof` fixer did
  not, so its uncommitted work was committed as `5bec90d` and finished by hand. Both are merged; `integration` is now
  checked out in `repo/` and all other worktrees except `wt-cov1` / `wt-cov2` are gone (those two hold only caches
  that were merged into `repo/`; remove them with `git worktree remove --force`).
* Data regenerated in `repo/`; tests and numbers are at the top of STATUS. The regeneration script (cache merge,
  generators, every harness) is a session scratch file; the order is: `parse_wiki.py`, `fetch_titles.py`,
  `fetch_titles.py --db2-names`, `fetch_coord_history.py`, `parse_wiki.py`, `gen_wiki_guides.py`,
  `gen_professions.py`, `gen_gold.py`, `gen_completion_guides.py retail mop`, `gen_quest_deps.py`, `coverage.py
  --label L`, `status_report.py --label L`.
* **Rebake running** (started 17:08): `caffeinate -is nice -n 10 venv/bin/python tools/bake_resume.py` from `repo/`,
  log in the session scratchpad. If it died: run the same command again; it skips finished guides
  (`--dry-run` shows what is left). Do not change `Routing/CostModel.lua`, `Routing/TravelGraph.lua`,
  `Routing/StepOrder.lua` or the guide data while it runs.
* After the rebake: `luajit -joff tools/test_route_order.lua` must pass, then `tools/install.sh` per client that is
  not running, copy code + data to Drive (no `--delete`), rewrite the work email out of history (plan in the 07:45
  update), push, PR, local merge.
* Usage: a 5-hour window lasted about 40 minutes with four agents at the highest effort. Run at most one agent
  beside the main session, or none.

**Update 2026-11-11, 19:00. Published; rebake paused; four clients on the new build.**
* **Published.** PR #4 (`integration`) is merged into `master` on GitHub, merged locally with the noreply identity.
  Before the push the owner's work email was rewritten out of every commit's author and committer field
  (`git filter-repo --mailmap` in a scratch clone; every tree unchanged; a fresh clone shows only the noreply
  address). `refs/pull/1-3/head` on GitHub still hold the old commits; only GitHub Support can remove them. The
  owner's global `git config user.email` is still the work address: any new repo needs a repo-local `user.email`.
  `repo/` is on the rewritten history; only `master` exists besides the branch in use.
* **Rebake paused at 895 of 2,618 guides.** tbc (352) and forever (243) are done; era has 200 of 236 rows; mop (769)
  and retail (1,018) have none, so those two play in author order with the live window. It stopped twice on its
  free-disk guard: the internal disk fell to 8 GB (the owner's floor) while other jobs ran on the Mac and swap grew
  to 4 GB with a game client open. This project uses under 2 GB. **Resume** when the disk has room and no client is
  being played: `caffeinate -is nice -n 10 venv/bin/python tools/bake_resume.py --min-free-gb 9` from `repo/` (about
  4 hours; resumable). Then `luajit -joff tools/test_route_order.lua` must pass, then re-run `tools/install.sh`.
* **Installed** (19:00) on `_classic_era_`, `_anniversary_`, `_classic_`, `_retail_`: today's code and data, with the
  partial bake. **Not on `_forever_`** (it was running; it still has the 11-10 beta). The 11-10 addon folders and the
  CompletionRoute SavedVariables of those four clients are in
  `/Volumes/EXTERNAL/Video Games/Mac/CompletionRoute-archive/2026-11-10-beta/` (restore by copying back).
* **Drive working tree not synced** (it is the 11-10 beta, code and data): the regenerated data is about 150 MB and
  the internal disk is at the floor. The companion app installs from Drive, so until Drive is synced its button
  installs the OLD build; sync code and data together (`rsync -a` without `--delete`, from `repo/`), then archive the
  superseded `Guides/Imported_Storylines_retail.lua` there too.
* The `_wip-backup` bundle in Drive was removed (GitHub has the work).

**Update 2026-11-12, 00:45. Beta feedback round; what is in flight.**
The owner played WoW Forever on the evening of 11-11 and sent a stream of requests. Merged and installed on all five
clients (PRs #6 to #12): larger text with an Options slider; the scope header as four buttons; "Current" for the level
button; the routes list opens on a character's first launch; the WoW-Pro adapter removed (**no other addon's guides,
ever: the addon is for the public**); a plain archery-arrow pointer (`tools/gen_pointer.py`); the step window hangs
from its top-left corner, scales toward the drag and fits its text; "Routes" instead of "Guides" in the list title
and button; the travel line names only non-walking legs; **Contribute** (`Core/Contribute.lua`, docs/CONTRIBUTE.md).
* **Owner decisions:** keep the PolyForm licence; do not use Questie data (its licence file was read on 11-11: old
  history unlicensed, the rest GPLv3 only); his own clients must run the public build only.
* **Contribution pipeline (done, untested end to end):** `wow-completionist-data` has a "Location contribution" issue
  form, a GitHub Action and `tools/contrib.py` that merge exports into `contributions/` (CSV, JSON, SQLite). No
  client had recorded anything yet at 00:40. **Not built:** a generator step in this repo that reads
  `contributions/areas/<flavor>.json` and gives steps without a point their contributed place.
* **Usage limit:** three agents plus the main session used a 5-hour window in about 40 minutes, twice more (20:20 on
  11-11). Rule from now on: **one background agent at a time.**
* **Running:** workflow `recents-restart-autoadvance` (worktree `wt-flow`, branch `recents-restart-autoadvance`):
  a readability audit of every step and a simpler step window, Recents in the routes list, Start over, auto-advance.
* **Paused, partial work on disk, to finish one at a time:**
  * `wt-public` (branch `public-build-only`): 5 commits (TOCs list only what ships, generators default to the public
    build, Questie tooling archived, install.sh, bake covers shipped guides only) plus about 32 uncommitted files of
    the interrupted builder. Left to do: tests, regenerated data, packager dry run, docs, an independent check; then
    merge, copy its data into `repo/`, **rebake** (`tools/bake_resume.py --min-free-gb 10`; every earlier bake is
    void because the data changes), reinstall. The saved script and brief:
    `~/.claude/projects/-Users-daniel/<session>/workflows/scripts/public-build-only-*.js`.
  * `wt-state` (branch `state-review-fixes`): the saved-progress reviewer finished (its findings are in that
    workflow's `journal.jsonl`); the fixer was cut off with 17 uncommitted files. It was created before the WoW-Pro
    removal and the UI changes, so it needs rebasing onto master.
* `repo/` data is still the dev build (gaps guides and fallback points) and its route orders are partial and stale.
  The clients therefore still load Questie-derived extras until `public-build-only` lands.

**Update 2026-11-12, 05:30. The public build is live locally; rebake running.**
* PR #14 (simpler step window, Recent, Start over, auto-advance) and PR #15 (one build: the developer's install is
  the public release) are merged and pushed. `repo/` holds the public data (byte-identical to the checked worktree);
  every harness passes there and the release gate passes (106 files).
* **Installed** on all five clients at 05:20 (each client folder is now the whole add-on folder, about 45 MB, the
  same set the packager ships). **Drive** matches master; the retired guide files and Questie tools there were moved
  to `My Drive/Code/_archive-2026-11-11/Completionist's Guide/dev-build/`. Local copies of the retired files:
  `~/Downloads/CompletionistGuide-work/archive/dev-build-2026-11-11/` and `repo/tools/measure/questie/` (gitignored).
* **Rebake running** since 05:17 on the public data: 1,611 wiki guides, gate on, log in the session scratchpad
  (`bake/bake-public.log`). If it died: `caffeinate -is nice -n 10 venv/bin/python tools/bake_resume.py
  --min-free-gb 10` from `repo/`. Afterwards: `test_route_order`, `test_cost_parity`, the gate, `tools/install.sh`
  for the five clients, copy the five `Data/RouteOrder_*.lua` to Drive, refresh `docs/status_table.txt`
  (STATUS top section, "To apply", step 6).
* **Running (the one background agent):** the saved-progress fixer, continuing in `wt-state`
  (`state-review-fixes`); it merges master into its branch first.
* **Next after that:** a generator step that reads `contributions/areas/<flavor>.json` from the data repository and
  gives steps without a point their contributed place; then the first real contribution through the issue form
  (the Action has never run).

**Update 2026-11-12, 07:00.**
* **PR #17 (saved-progress review, nine findings fixed)** is merged and installed on all five clients. Its blocker was
  real: the live saved-variable files of Era, TBC and MoP carried developer sweep flags (`autoVerifyAll`,
  `autoSweep`, `autoQuitAfter`) left by `tools/queue_verify.py` in August. The code now ignores and drops them without
  `devRun`; the three lines were also removed from the three live files (backup beside each:
  `CompletionRoute.lua.pre-defuse-2026-11-12.bak`). Never leave developer flags in a player's saved variables.
* **PR #18 (contributions reach the shipped guides)** is merged: `gen_wiki_guides.py` reads
  `contributions/areas/<flavor>.json` from a sibling `wow-completionist-data` checkout (or `--contributions` /
  `CR_CONTRIB`), uses only trusted or confirmed areas, never over a wiki point or quest pin, and records the data
  repository commit in the file header (the packager refuses an unknown or dirty commit). Nothing to regenerate
  while no contribution exists. Data repository PR #2 added the licence scope and a consent tick box to the form.
  **The whole loop has only run on invented data**: the first real issue is the first test of the Action.
* **Rebake:** running since 05:17, 586 of 1,611 at 06:45 (tbc, forever, era done; mop and retail to go). When it
  ends: `test_route_order`, `test_cost_parity`, the gate, `tools/install.sh` for the clients that are not running,
  copy `Data/RouteOrder_*.lua` to Drive, `python3 tools/status_report.py > docs/status_table.txt`.
* **Known and not done:**
  * `tools/wiki/gen_spine.py` orders ties unstably on MoP and Retail (object addresses and set order), so every
    regeneration moves a few steps and makes those routes' bakes stale. A stable tie-break is described in the STATUS
    section of 2026-11-12 (contributions review); it reorders the two files once and needs a rebake of the changed
    routes. Apply it together with the next regeneration, not during a bake.
  * The import of old index marks is still lazy (per guide when first loaded).
  * The re-plan search does not look for an order that is better only because it starts with the hearthstone.
  * No worktrees are left; `repo/` is the only checkout, on `master`.

**Update 2026-11-12, 12:15.**
* **The rebake is finished.** Every quest guide on all five clients has a current, gated row
  (`python3 tools/bake_resume.py --dry-run`: "to do 0" everywhere). Kept baked orders: era 82, tbc 122, forever 82,
  mop 240, retail 603; the rest play in author order with the live window. `test_route_order`, `test_cost_parity`,
  all 27 harnesses and the release gate (`tools/package_release.py`: PASS) pass on this data. Installed in all five
  clients at 12:12 (no client was running) and copied to the Drive folder; the tracked files there match GitHub.
* **PR #20 merged:** `tools/bake_resume.py --jobs N` (use `--jobs 4` on this Mac: the last 500 guides took 40 min
  instead of about 8 h), the optimizer's locked row merge, no leftover `.solving.<pid>` files, and a stable tie order in
  `tools/wiki/gen_spine.py` (MoP and Retail regenerate byte-identically now; `tools/test_gen_determinism.py`).
* **Gotcha that cost a re-write:** `bake_resume.py` writes `RouteOrder_<flavor>.lua` only for flavors it touched in
  that run, at the very end. A run stopped before its end (this morning's, stopped at 11:26 to apply the stable order)
  leaves its flavors' result rows complete but their RouteOrder files old. After any stopped bake, rewrite them:
  `luajit tools/cost_matrix.lua <fl> --list --out L; venv/bin/python tools/optimize_routes.py <fl> --in <empty file>
  --merge --current L --lua-out CompletionRoute/Data/RouteOrder_<fl>.lua`.
* **In progress: Classic points from page history** (branch `classic-history-points` in worktree `wt-spine`,
  uncommitted code there). The wiki writes retail-map numbers; in the 22 zones the Cataclysm redrew, Classic clients
  need Classic-map numbers. Measured against the offline reference (`tools/measure/`, never shipped), Era steps in
  those zones: median 0.92 map units off, 26% more than 5 off (Dun Morogh 75%, Orgrimmar 63%, Azshara 68%).
  Findings so far:
  * The existing rule (a coordinate already on its page before 4.0.3 is a Classic number) has false positives: on
    1-2 November 2010 a burst of edits added coordinates to many pages, some in Classic numbers (Kum'isha the
    Collector) and some already in the new maps' numbers (Baros Alexston, Duke Nicholas Zverenhoff). Extending that
    rule to all 22 zones helped Azshara, Winterspring, Burning Steppes and Felwood but hurt Stormwind City,
    Orgrimmar and Eastern Plaguelands.
  * New on the branch: `fetch_coord_history.py` keeps the page's own pre-4.0.3 points (`coord_pre`, also where the
    page was re-measured since), `--before DATE`; `gen_wiki_guides.py` offers them to era/tbc/forever only, ranked
    after a current Classic point and before a retail-number one. On half the pages: median 0.92 -> 0.71, >5 off
    26% -> 22%.
  * Next: finish the 22-zone fetch (scratch database, not the checkout's), fetch a second pass with
    `--before 2010-06-29` (before the Cataclysm beta), measure both with
    `scratchpad/history/acc.py`-style per-zone tables, adopt the rule that wins overall without a zone getting
    clearly worse, then regenerate era/tbc/forever, rebake those (`--jobs 4`), test, install. The measurement
    decides the rule; the reference never decides a single point.

| Job | What it does | How to check | If it died |
|---|---|---|---|
| Route bake (started 15:46, about 3.5 h) | Bakes the 478 MoP and 725 retail quest guides that had no baked order, plus 10 TBC and 8 Forever guides with a stale checksum, at full solver quality. It runs from a session-scratch copy of `tools/bake_resume.py`. | `python3 tools/bake_resume.py --dry-run` from repo/: "to do 0" on mop and retail means done. | Re-run `python3 tools/bake_resume.py` from repo/. It skips finished guides. |
| Forced map-fix re-bake (queued after the bake) | 235 era, tbc and forever guides whose wiki points moved in the 2026-11-09 Classic map fix. The checksum cannot see moved coordinates. | No easy check, because the rows look current either way. | `python3 tools/bake_resume.py --flavors era,tbc,forever --force-mapfix` (about 40 min). |
| After both bakes | Install the new `RouteOrder_*` into every client that is **not running** (`tools/install.sh _retail_` and so on), copy `CompletionRoute/Data/RouteOrder_*.lua` to the Drive copy, and update the baked counts in docs/STATUS.md (`tools/status_report.py`). | `ls -la` on the RouteOrder files in a client folder | Do those steps. |
| Quest skip, branch `quest-skip` (wt-skip) | Spec: STATUS/ROUTING entries on that branch and section 1 above. Quest-level skip (`/cr skip`, `/cr unskip`, `/cr skipped`, step panel), a reverse prerequisite index generated offline (`Data/QuestDeps_<flavor>.lua`), a confirmation popup listing blocked quests, a chain drop that rebuilds the guide (projection; ticks still keyed by author index), and a time-sliced in-game re-plan (≤ 2 ms per frame) for least travel. New harness `tools/test_skip.lua`. Built by one agent, checked by two independent verifiers, then fixed. | `git -C wt-skip log --oneline route-bake-finish..` and run every harness in wt-skip | Review what is committed against the spec, then finish, verify and fix it. Uncommitted work in a dead worktree is unverified: review it before keeping it. |
| Phase 1, branch `routing-graph` (wt-graph) | #2: route only through discovered flight paths (shared only on retail and forever; `vplayer --taxi learn\|all`). #4: rebuild the travel graph only when an access chain unlocks, a flight path is learned, the hearth is re-bound or a teleport changes. #5: `Data/Teleports.lua` (class teleports, alternative hearthstones and toys, engineering devices) as router edges, with every id checked in DB2. | Same as above | Same as above |
| Phase 1, branch `beta-bug-report` (wt-bug) | #3: `/cr bug [note]` and a Report button save a snapshot (no character name or realm) to SavedVariables. `tools/ingest_beta_reports.py` loads them into the `beta_reports` table, and `tools/vplayer.lua --repro <id>` replays one. Docs: `docs/BETA_REPORTS.md`. | Same as above | Same as above |
| Phase 1, branch `release-packager` (wt-pkg) | #8: `tools/package_release.py` builds `dist/` with a provenance manifest and refuses to build on unknown provenance, WoW-Pro or Questie data, the banned product name, personal data, secrets, symlinks, or a TOC listing a file that isn't shipped. Adds LICENSE, ATTRIBUTION and a player README. Dry-run only; it never makes a release. Docs: `docs/RELEASE.md`. | Same as above | Same as above |

## 5. What comes next

### Phase 2: start after quest-skip is merged into the integration branch
These touch the same files as quest skip (`Core/Progress.lua`, `Core/Guide.lua`, `Routing/StepOrder.lua`), so they wait for it.

| Idea | Build | Notes |
|---|---|---|
| #6 Stable step identity | Store done, skipped and locked marks by a stable step key (for example a hash of action + quest id + objective index + zone + rounded point) instead of the author step index, with a one-time migration of existing SavedVariables. | This is what lets guide data be regenerated without moving players' ticks. Quest skip already keeps its own marks by author index plus quest id; move them to the stable key. |
| #7 Auto accept and turn-in | Only for quests in the active guide, never for skipped or locked quests, never when a turn-in offers a reward choice (unless `UI/ItemScore.lua` gives a clear winner and the option allows it). Hold a modifier to bypass. Use the existing `autoAccept` and `autoTurnin` options. Cover the Classic gossip/quest-frame APIs and Retail C_GossipInfo. | |
| #9, then #1: one cost model, then the bake gate | **Built on branch `cost-model` (worktree `wt-cost`), 2026-11-10, review fixes 2026-11-11, offline only, not merged.** #9: `Routing/CostModel.lua` (all six TOCs, version 2) owns the located rule (NPC point, else ride along in the same zone, else the new zone's centre; chosen by `tools/cost_holdout.lua`), one no-route cost (1,800 s), speed per level band at each step's planning level, the walking factor, the offline flight rule (faction-wide, measured against a level-band rule), the gate limits and the planning character (`CostModel.Persona`: per guide the faction, class, race and profession at least half of its located steps are written for; before the fix 89 guides, 75 with a bake today, had nothing to bake, now 12, all split between classes). cost_matrix, optimize_routes (reads the row's `"cm"`), StepOrder, Replan, Router.StepWorld and vplayer use it; the client files hold no fallback copies. `tools/test_cost_parity.lua`: optimizer and vplayer (`--who plan --live off`) agree within 2% per guide (harness 30/30; 20 per client with the full solver 100/100; 50 changed guides 50/50). #1: checksum version 2 (zone + first point) in Core/Guide.lua, cost_matrix and optimize_routes, equal on all 2,621 quest guides; `optimize_routes.py --gate` plays the planning character (`vplayer --who gate`), both factions for a guide for both (entries carry `va`/`vb`, plus `vah`/`vbh`), and saves the solves before the gate so a killed or failed gate never re-solves (`tools/test_bake_gate.py`, new); `bake_resume.py` gates each batch, resumes ungated rows, writes only current entries; `test_route_order.lua` fails on stale entries. Saved quest-skip re-plans reset once after the update (documented). Numbers: docs/ROUTING.md "One cost model" and "Bake gate". | **The orchestrator must run next, in repo/ after merging:** `cd ~/Downloads/CompletionistGuide-work/repo`, then `~/Downloads/CompletionistGuide-work/heavy.sh python3 tools/bake_resume.py --dry-run` (every quest guide shows as to do, about 2,620: every row is stale under checksum v2 and cost model v2), then `~/Downloads/CompletionistGuide-work/heavy.sh python3 tools/bake_resume.py` (all five flavors, gate on; the solve is about 6-8 h as before; the gate adds two vplayer runs per batch of 20, four when the batch holds guides for both factions, 16-32 s per batch on the samples, so roughly +1 to +2.5 h over about 131 batches, more on the largest zone guides; an estimate, not measured on the full set). Safe to kill and re-run at any point. Then `luajit tools/test_route_order.lua` must pass, then `luajit tools/test_cost_parity.lua` and `venv/bin/python -m unittest tools/test_bake_gate.py`, the sample vplayer runs and `python3 tools/collect_routes.py collect`, then install. Until the rebake, every guide plays in author order with the live window (checked). |

### Phase 3: integration and publish
1. Create the integration branch from `route-bake-finish`. Merge in this order: `quest-skip`, `routing-graph`,
   `beta-bug-report`, `release-packager`, then the phase-2 branches. Expect conflicts in: the top of docs/STATUS.md, the
   README feature and command tables, the docs/IDEAS.md rows, `Core/Guide.lua`, `Core/Progress.lua`, the slash-command
   handler, the TOCs, `tools/install.sh`, `tools/vplayer.lua` and the `Routing/*` files. After each merge, run every
   harness (`for t in tools/test_*.lua; do luajit $t; done; luajit tools/validate_toc.lua`).
2. Run the full rebake, then sample vplayer runs (author + live against baked + live, about 20 guides per flavor). Put the
   numbers in docs/STATUS.md and `docs/verification.sqlite`.
3. Install into the clients that are not running, sync the Drive copy (no `--delete`), and rebuild the app only if `app/`
   changed. Archive the previous app build into an archive folder if you rebuild.
4. Open the PR, merge it locally with the noreply identity, push, close the PR, delete the merged branches and remove the
   worktrees (`git worktree remove`). Make no release until Daniel's beta passes; `tools/package_release.py` then builds it.
5. Update the project memory and this file.

### Phase 4: open quest database repo (owner-approved 2026-11-10)
A separate public repo (working name `wow-completionist-data`), built locally at `~/Downloads/CompletionistGuide-work/wow-completionist-data`
and pushed only after it has been verified.
* **Contents.** Per-flavor quests (id, name, faction, level and required level, start and end NPC or object with coordinates,
  prerequisites and breadcrumbs, zone, type, class and race limits, which flavors have the quest), NPCs with coordinates,
  achievements with locations, and missions. Formats: SQLite plus JSON/CSV. Every record keeps its source (wiki page
  title + revision, or the DB2 table and build) for CC BY-SA attribution.
* **Licences.** Data is CC BY-SA 4.0 with attribution to warcraft.wiki.gg. Any code in that repo stays PolyForm NC + rider.
  The README points to batesai.org and help@batesai.org.
* **Why.** It keeps the share-alike data apart from the PolyForm code, gives players one place to send corrections as pull
  requests ("community driven"), and becomes the single input of the addon's generators (`tools/wiki/gen_*.py`).
  The release packager (#8) can then pull a pinned data version.
* **Gate.** Before any push, run the same banned-name, personal-data and secret scans as `tools/package_release.py`.

### Phase 5: coverage push (the "every quest, mission, story, item quest, achievement" goal)
Current numbers are in docs/STATUS.md. Known gaps:
* **Achievements:** located shares are below the 80% target (mop about 68%, retail about 43%). *Workstream A below.*
* **Retail Cooking tiers:** Pandaria stops at 22 of 75; Outland and Shadowlands have no guide.
* **No-route rows:** mop has 27 and retail 62 routable steps with no route.
* **Blasted Lands:** a 5.5-unit point offset with no known cause.
* **Item-started quests:** coverage has never been measured. *Workstream A below.*
Measure each gap with `tools/coverage.py` and `tools/status_report.py`, close it from the wiki and DB2, and record the
results in `docs/verification.sqlite`.

**Workstream A done offline on branch `coverage-ach` (2026-11-11, worktree wt-cov1; reviewed and fixed the same day;
not merged, nothing run in a client).** Achievements, item-started quests and storylines; numbers in STATUS 2026-11-11.
Release build (no fallback): achievements located retail 42.0% → 82.6%, mop 68.8% → 84.8% (retail is 76.3% without
the achievement wiki-page source, so its 80% rests on that source); item-started quests with a located accept (point +
zone) era 21 → 60, tbc 37 → 143, mop 54 → 190, retail 195 → 628, forever 22 → 61; storylines ship for the first time
(`Imported_QuestLines_retail.lua`, 1,492 of 1,653 lines with a point on every quest). The review fixes (topic and zone
pages, achievement zone and expansion scope, glyph lists, Dalaran / Midnight maps, a source on every step, the build
header) are listed in STATUS. What changed: `coverage.py` (`--shippable`, item quests from Blizzard ItemSparse,
`coverage_ach_types`, `item_quests`, internal achievements apart), `status_report.py` (the located share, item quests,
`--label`), `parse_wiki.py` (item sources and coords, `achievement_links`, `race_courses`, `glyph_points`),
`fetch_titles.py --db2-names`, `gen_wiki_guides.py` (item-started accepts, `|U|<item>|`, no points from zone or topic
pages, the fallback-build guard), `gen_completion_guides.py` (achievement places, quest lines, `--selfcheck`),
`wikimaps.py` (coverage-prof's version, see below), the retail TOC, `install.sh`, `package_release.py` +
`test_package.py`, the new `tools/test_completion.lua`, and the tools that load the storyline file.

Merging: `git merge-tree` of `coverage-ach` into today's integration (2a40df8, cost-model merged) is clean.
`tools/wiki/wikimaps.py` is coverage-prof's file taken verbatim (its Dalaran fix), so that file merges cleanly with
coverage-prof too. A trial merge with coverage-prof (957bb1f) conflicts in `tools/wiki/gen_wiki_guides.py`,
`tools/wiki/fetch_titles.py` and the docs (STATUS, HANDOFF, `tools/wiki/README.md`): coverage-prof adds QuestPOI pins,
place pages and zone-level steps in the same functions (`entity_coords`, `loc_tag`, the C-step block); keep both
sides' rules, then rerun `test_wiki.lua` and `test_completion.lua`. After the merge, `tools/test_route_order.lua` stays red until the full
rebake (`tools/bake_resume.py`): 7 checks fail on integration alone (stale rows under checksum v2) and 2 more with this
branch's data: RouteOrder rows naming a guide the regenerated wiki guides no longer have, in this build mop 5
(`wiki:mop:109:Both:4`, `wiki:mop:407:Both:1`..`:4`) and retail 34 (`wiki:retail:110:Both:4`, `114:Alliance:3`,
`1355:Both:1`..`:5`, `2214:Both:10`, `2437:Both:5`..`:11`, `42:Both:1`..`:3`, `534:Both:1`..`:2`, `543:Both:1`..`:2`,
`626:Both`, `680:Both:9`..`:12`, `695:Horde`, `76:Both:1`..`:2`, `84:Both:1`..`:2`, `862:Alliance:1`..`:2`). The exact
ids depend on the regeneration (the spine split is not byte-stable).

To regenerate in the main checkout after merging, in this order, each under `heavy.sh` (times measured in wt-cov1):
1. `python3 tools/wiki/db2_fetch.py WorldMapOverlay UiMapXMapArt UiMapArt UiMapArtStyleLayer DungeonEncounter AreaTable -- retail mop`
   (12 small requests, under a minute; `gen_completion_guides.py` would fetch them itself).
2. `python3 tools/wiki/fetch_titles.py --db2-names --min-interval 1.5`, then `python3 tools/wiki/parse_wiki.py`, then
   the same pair once more (round 1: 301 requests, about 14 min, 6,377 pages; round 2: 8 requests, 292 pages;
   resumable; each `parse_wiki.py` about 1.5 min). Faster: copy `tools/wiki/cache/wiki_raw.sqlite` (370 MB) from wt-cov1,
   which already holds these pages, then run `parse_wiki.py` once. `parse_wiki.py` rebuilds `wiki.sqlite` (now with
   `glyph_points`) and drops the tables `gen_wiki_guides.py` writes there, so step 3 must follow.
   Check: `python3 tools/wiki/fetch_titles.py --db2-names --dry-run` should report a few hundred titles at most.
3. `python3 tools/wiki/gen_wiki_guides.py` (all five flavors, about 2 min). For a release build use `--no-fallback`
   and run steps 4-5 after it: the achievement and quest-line files made from the default build say so in their
   header and the packager refuses them.
4. `python3 tools/gen_completion_guides.py retail mop` (about 10 s once it has the lock): achievements, the new
   `Imported_QuestLines_retail.lua`, missions. The old `Imported_Storylines_retail.lua` is no longer written or loaded;
   archive it rather than delete it. Then `luajit -joff tools/test_completion.lua`.
5. `python3 tools/gen_quest_deps.py` as usual (`--wiki-only` for a release; about 10 s); it now reads the quest-line file.
6. `python3 tools/coverage.py --label <name>` and `--shippable --label <name>-ship` (the latter on a `--no-fallback`
   build), then `python3 tools/status_report.py --label <name>` (under a minute each).
7. Rebake: the regenerated wiki guides change some splits, so their baked orders go stale (and `test_route_order.lua`
   reports the orphan rows above); the full rebake planned after phase 5 covers it.
Then `tools/install.sh` per client that is not running (retail now installs `Imported_QuestLines_retail.lua` and drops
the old storylines file from the client folder).

**Workstream B, branch `coverage-prof` (worktree `wt-cov2`), 2026-11-11.** Offline only, not merged, not installed;
numbers in docs/STATUS.md "2026-11-11: Coverage workstream B".
* Done: retail Cooking tiers (Outland, Shadowlands get guides; Pandaria, Cataclysm, Northrend reach 75; trainers for
  Kul Tiran, Dragon Isles, Khaz Algar, Midnight Cooking and Khaz Algar, Midnight Fishing); routable no_route on the
  re-run guides mop 14 -> 6, retail 57 -> 47 (MoP Pandaria and Isle of Thunder chains, the Maelstrom, the Tazavesh
  portal); the Blasted Lands offset (Classic-map numbers found through page history; median 5.54 -> 0.27 units) and
  Dalaran resolving to a Deadwind Pass micro map; release-build points (retail quest pins, wiki place pages,
  zone-level steps: era 40.2% -> 50.1% of steps with a point, retail 40.1% -> 70.9%).
* Changed code: `tools/wiki/wikimaps.py`, new `tools/wiki/fetch_coord_history.py`, `tools/wiki/fetch_titles.py`,
  `tools/wiki/gen_wiki_guides.py`, `tools/wiki/gen_professions.py`, new `tools/prof_tiers.py`, `Data/Access.lua`,
  `Data/Transit.lua`; tests `test_access.lua`, `test_professions.lua`, `test_wiki.lua`.
* **Re-run in the main checkout, in this order** (one heavy job at a time; times measured in `wt-cov2` on the shared
  8 GB Mac with a warm cache unless noted):
  1. `python3 tools/wiki/fetch_titles.py`: 54 requests, about 1 min. Fetches the place pages named by NPC pages that
     have no point (2,627 pages).
  2. `python3 tools/wiki/parse_wiki.py`: about 2 min. Rebuilds `wiki.sqlite` with the place pages.
  3. `python3 tools/wiki/fetch_coord_history.py`: 87 history requests the first time (about 2 min), seconds after.
     Writes `tools/wiki/cache/coord_history.sqlite`, which `parse_wiki.py` does not delete. Blasted Lands only by
     default; `--changed-zones` would check every zone the Cataclysm redrew (not run; expect thousands of requests).
  4. `python3 tools/wiki/gen_wiki_guides.py` (dev build, about 1.5 min) or `--no-fallback` (release build, about 70 s).
     Both also rebuild the spine. Every wiki guide's points can move (Dalaran, Blasted Lands, quest pins, place pages,
     zone-level steps).
  5. `python3 tools/wiki/gen_professions.py`: about 10 s; the first run fetches the trainer categories and pages
     (about 10 requests).
  6. `python3 tools/gen_completion_guides.py retail mop`: about 10 s (achievement points come from step 4's files).
  7. `python3 tools/gen_quest_deps.py` (or `--wiki-only` for a release): about 6 s.
  8. Optional: `python3 tools/wiki/gen_gold.py` (the Dalaran fix moves gold points there; not run or timed here).
  9. The baked route orders are stale wherever points moved; the checksum does not see it. This lines up with the
     full rebake that `cost-model` (#1, new checksum) needs anyway.
* Not done: anything in a client; Tol Barad on MoP Classic, Midnight, Argus and Forbidden Reach no_route rows (no
  cited exit); the pre-4.0.3 history outside Blasted Lands; Classic points for NPCs that moved at the Cataclysm;
  Legion and Draenor Cooking trainers; Shadowlands Cooking 75-175; the route-order rebake that the packager still
  fails on (5 problems, all `RouteOrder` rows for `_gaps` guides).

## 6. Other pathways considered

* **Bake strategy.** Incremental (`bake_resume.py`, recompute only missing or stale guides) is the default. A full rebake is
  needed after any cost-model, graph or checksum change. A faster alternative is lower solver limits (`--limit-s 4
  --dp-time 1`, used at the 2026-11-09 deadline), which cost route quality; `tools/optimize_routes.py` documents the limits.
* **Stale detection.** Option A (built on branch `cost-model`, checksum version 2) puts coordinates into the checksum. Option B stores a per-guide content hash
  in the result rows and compares it. B avoids invalidating the client-side check but needs the same hash in cost_matrix.
* **Re-planning after a skip.** In-game local search from the baked order minus the removed steps (being built). The
  alternative is shipping per-chain alternative bakes. That isn't feasible because the number of combinations explodes.
* **Flight paths in the bake.** Either assume every faction node (optimistic; the live router corrects it in game) or use a
  per-level-band discovery model. Decided on branch `cost-model`: faction-wide stays (measured with `vplayer --taxi learn`
  on 100 sample guides: both bakes beat author order, faction-wide by 0.4% more); `--taxi band` remains for experiments.

## 7. Gotchas

* Homebrew git's HTTPS hangs, so use `/usr/bin/git` for push and fetch. `grep` in this shell is ugrep, so use
  `/usr/bin/grep` for complex patterns. zsh aborts on unmatched globs, so use `bash -O nullglob -c` for `rm` with globs.
* `kern.memorystatus_vm_pressure_level` stays at 2 ("warn") with a game open, so gate on level 4 or under 10% free instead.
* **Worktrees and symlinks.** A pattern ending in `/` ignores a directory but not a symlink of the same name. On
  2026-11-11 a worktree's link `tools/teleports_db2` (to the data in `repo/`) was committed by `git add -A` and reached
  `master` in PR #6; its target was an absolute path in the home folder, and checking it out in `repo/` replaced the
  ignored cache directory there (regenerate with `tools/check_teleports.py --fetch --wiki`). The link was removed the
  same evening and the three directory patterns now have no trailing slash. After linking data into a worktree, run
  `git status --short` and make sure no link shows as untracked before any `git add`.
* Generated data is gitignored. It lives in repo/, the Drive copy and the game folders. If it is lost, regenerate it with
  `tools/wiki/gen_*.py`, `tools/gen_completion_guides.py` and `tools/gen_quest_deps.py` (order: `docs/RELEASE.md`
  "Making a build"), or copy it back from a client's `Interface/AddOns/CompletionRoute`.
* `tools/install.sh` installs the whole add-on folder into each client (the release zip's file set) and stops on any generated file that is not
  part of the build (a `_gaps` or `Imported_Quests_*` file, `Data/Imported_*`, a file that credits another addon's data).
  The Drive copy made before 2026-11-11 night still holds such files until it is cleaned.
