# Completionist's Guide @VERSION@

A World of Warcraft addon (`CompletionRoute`) with community-driven guides and optimal travel routing across Classic Era, TBC Anniversary, Mists of Pandaria Classic, Retail, and WoW Forever.

Choose a category (Quests, Dungeons, Items, Professions, Gold, Events, Pets, Achievements, or Legacy Points on WoW Forever) and the addon routes you to the closest uncompleted goal using flight paths, boats, zeppelins, portals, trams, teleports, and your hearthstone.

## Install

1. Quit World of Warcraft.
2. Unzip this archive and copy the `CompletionRoute` folder into `Interface/AddOns/` inside your game folder (`_retail_`, `_classic_era_`, `_anniversary_`, `_classic_`, or `_forever_`).
3. Launch World of Warcraft and enable **Completionist's Guide** in the AddOns list.

@PACKAGE_NOTE@

## Commands

- `/cr` — show or hide the step window
- `/cr routes` — open the routes list
- `/cr route` — explain the active route
- `/cr batch` — toggle batch mode
- `/cr speed` — start speed leveling (`/cr speed plan`, `/cr speed off`)
- `/cr skip [questID]` — skip a quest with prerequisite warning
- `/cr skipstep` — skip the current step
- `/cr unskip <questID|all>` — restore skipped quests
- `/cr reset` — start the active route over
- `/cr taxi` — show discovered flight paths
- `/cr hearth` — show hearthstone destination
- `/cr teleports` — list known teleports and hearth toys
- `/cr auto` — view or toggle auto accept, turn-in, and reward selection
- `/cr options` — open settings
- `/cr bug [note]` — save a bug report snapshot

Open a flight master map once on each continent so the router records your discovered flight paths. Set your hearth or use your Hearthstone once so it records your exact inn location.

## Data Sources

Guide content is built from Warcraft Wiki (CC BY-SA 4.0), Blizzard client fact tables, and open community databases (cmangos, TrinityCore, QuestieDB, AllTheThings). See `ATTRIBUTION.md` for full sources and licenses.

## License

Copyright (c) 2026 Daniel Bates / Bates LLC. All rights reserved.
Free software under the GNU General Public License v3.0 or later (`LICENSE.txt`). Warcraft Wiki data files are CC BY-SA 4.0 (`ATTRIBUTION.md`).
Source: https://github.com/danielalanbates/wow-completionist-guide
Contact: help@batesai.org · https://batesai.org

World of Warcraft is a trademark of Blizzard Entertainment, Inc. This addon is not affiliated with or endorsed by Blizzard Entertainment or Warcraft Wiki.
