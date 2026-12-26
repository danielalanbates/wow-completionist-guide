# Completionist's Guide

A single World of Warcraft addon (`CompletionRoute`) with community-driven guides and optimal travel routing across every game version: Classic Era, TBC Anniversary, Mists of Pandaria Classic, Retail, and WoW Forever.

Pick a category and the addon routes you to the closest uncompleted goal using flight paths, boats, zeppelins, portals, trams, class teleports, and your hearthstone.

## Categories

| Category | Description |
|---|---|
| Quests | Zone quests, storylines, quest chains, missions, and active holiday quests |
| Dungeons | Dungeon and raid routes that gather all lead-up and prerequisite quests before entry |
| Items | Collectible items, appearances, mounts, pets, toys, heirlooms, and recipes |
| Professions | Primary and secondary profession leveling matched to current skill |
| Gold | Herbalism, mining, skinning, fishing, mob farming, enchanting, disenchanting, daily gold, and instance routes |
| Events | Active holiday quests and event items (WoW Forever) |
| Pets | Hunter pet guides by role (PvP, Solo, Party) |
| Achievements | Achievements and criteria (MoP Classic and Retail) |
| Legacy Points | Legacy challenges (WoW Forever) |

## Core Features

| Feature | Details |
|---|---|
| Single goal by default | Displays one active step at a time with automatic completion from game events |
| Batch mode | Checkbox on the routes list groups open goals in the current zone and destination zone |
| Dungeon quest batching | Always gathers dungeon lead-up quests before directing you inside |
| Optimal travel routing | Shortest-path routing over flight paths, transit, teleports, roads, and Hearthstone |
| Smart waypoint arrow | Custom directional arrow with distance display, crossbones target indicator near kill objectives, and click-to-use item or hearth buttons |
| Account-wide progress | Tracks completion across characters, realms, game types, and account |
| Discovered flight paths | Routes only to flight masters discovered by the character (or account on Retail) |
| Speed leveling | Opt-in experience-per-minute quest loop and cap planner (Classic Era, TBC Anniversary, WoW Forever) |
| Skip and quest protection | Skip single steps or entire quest chains with prerequisite warnings and route re-planning |
| Optional automation | Toggles for auto accept, auto turn-in, quest reward selection, and gear upgrades |
| Stable step keys | Progress persists across guide updates |
| Player contributions | Optional local position recording and export for community map-point improvements |
| Bug report snapshots | `/cr bug` captures routing and step context without personal or character identifiers |

## Coverage Summary

| Game Version | Quest Routes | Indexed Quests | Dungeon Routes | Gold Routes | Profession Routes | Located Items | Flight Nodes |
|---|---:|---:|---:|---:|---:|---:|---:|
| Classic Era | 185 | 3,302 | 45 | 160 | 24 | 5,443 | 82 |
| TBC Anniversary | 270 | 5,024 | 76 | 200 | 30 | 10,410 | 181 |
| Mists of Pandaria Classic | 474 | 10,561 | 143 | 274 | 64 | 31,241 | 577 |
| Retail | 2,762 | 28,394 | 271 | 329 | 82 | 78,490 | 1,376 |
| WoW Forever | 202 | 3,643 | 49 | 167 | 24 | 7,564 | 90 |

## Installation

1. Copy the `CompletionRoute/` folder into `Interface/AddOns/` inside your World of Warcraft client folder (`_retail_`, `_classic_era_`, `_anniversary_`, `_classic_`, or `_forever_`).
2. Or run the installer script:

```bash
tools/install.sh
tools/install.sh _forever_
```

3. Restart World of Warcraft and enable **Completionist's Guide** in the AddOns list.

Open a flight master map once per continent to record discovered flight paths. Set your hearth or use your Hearthstone once to record your exact inn location.

## Commands

| Command | Action |
|---|---|
| `/cr` | Show or hide the step window |
| `/cr routes` | Open the routes list |
| `/cr route` | Explain the active travel route |
| `/cr batch` | Toggle batch mode |
| `/cr speed` | Start speed leveling (`/cr speed plan`, `/cr speed off`) |
| `/cr next` | Mark the current step complete |
| `/cr skip [questID]` | Skip a quest with prerequisite check |
| `/cr skipstep` | Skip the current step |
| `/cr unskip <questID\|all>` | Restore skipped quests |
| `/cr reset` | Reset progress for the active route |
| `/cr left [count] [category]` | Show remaining steps and nearest objectives |
| `/cr taxi` | Show discovered flight paths |
| `/cr hearth` | Show hearthstone destination and status |
| `/cr teleports` | List known teleports, transporters, and hearth toys |
| `/cr auto` | View or toggle auto accept, turn-in, and reward settings |
| `/cr options` | Open settings |
| `/cr bug [note]` | Save a bug report snapshot |

A minimap button provides quick access (left click toggles the step window, right click opens routes, drag repositions).

## Community Data Sources

All guide content is built from freely available community and client fact tables:

- Warcraft Wiki (`warcraft.wiki.gg`, CC BY-SA 4.0)
- Open emulator world databases (cmangos, TrinityCore)
- Community quest and collection databases (QuestieDB, AllTheThings)
- Blizzard client DB2 fact tables via `wago.tools`
- Companion open dataset: [wow-completionist-data](https://github.com/danielalanbates/wow-completionist-data) (CC BY-SA 4.0)

Full source attribution and notices are in [CREDITS.md](CREDITS.md), [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md), and [CompletionRoute/Guides/WIKI_DATA_LICENSE.md](CompletionRoute/Guides/WIKI_DATA_LICENSE.md).

## Verification

```bash
sh tools/check_all.sh
python3 tools/test_publish.py
python3 tools/package_release.py --version 2.0.0-beta2
luajit -joff tools/gen_quest_index.lua --check era tbc mop retail forever
```

## License

Copyright (c) 2026 Daniel Bates / Bates LLC. All rights reserved.

Code is licensed under **GNU General Public License v3.0 or later** ([LICENSE](LICENSE)). Warcraft Wiki data files are licensed under **CC BY-SA 4.0**. Third-party libraries retain their respective licenses ([THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)).

Website: https://batesai.org  
Contact: help@batesai.org

World of Warcraft is a trademark of Blizzard Entertainment, Inc. This project is not affiliated with or endorsed by Blizzard Entertainment.
