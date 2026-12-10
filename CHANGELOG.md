# Changes

## Unreleased

- Flight paths on WoW Forever: a flight path counts as found only when the client's own state says so (Reachable or Current in Enum.FlightPathState), or isUndiscovered is false. Forever flight paths are per character (no account-wide set). The saved Forever sets are cleared once, and each character's flight map refills its own. Before, undiscovered flight masters were routed to as if known.
- "Only goals that give exp" (was "Only quests that give XP") applies to every guide: a grey quest's steps are left out of the guide being followed, unless a later step needs that quest first. The auto routes already applied it.
- Contribute point check: a quest accepted or turned in at the giver or ender is recorded as a conflict when the guide's point is more than 5 yards away (was 40).
- Kinds instead of master routes: Gold, Professions and Items each expand to their kinds, and each kind starts its own automatic route. Gold kinds are Herbalism, Mining, Skinning (Gathering split by profession from the guide's name), Fishing, Mob Farming, Methods, and Daily Gold or Instances where the flavor has them. Professions are the profession guides' skills. The Items master row ('All collectible items') and the Gold and Professions 'Auto: closest' rows are gone; a start with no kind is refused and lists the kinds.
- Race starts: a race's starting zone at levels 1-10 (Elwynn Forest, Teldrassil, Dun Morogh, Durotar, Mulgore, Tirisfal Glades) is no longer offered to another race. The login fallbacks, the Recommended section and the authored chain skip it; a saved route of that kind is cleared at login and the routes list opens. Batch mode works on the Quests category, not on whole guides.
- Auto accept batching: when a quest list still has quests after one is accepted or turned in, the open list is read once more (capped per NPC visit). The client may not send the list event again while the window stays open.
- Gold is a category again on every client: the closest gold route that fits your level and is not done. Its data file is loaded by each TOC.
- Routes list: the Advanced toggle is gone. Each category row expands to its routes, with "Auto: closest" first (the automatic route, as the category click did before). Clicking a category name opens it; the Auto row starts the route. The level filter row stays on the list.
- `/cr left [count] [category]`: what is left on this character, counted once per step, and the nearest remaining steps in yards (same instance only). Achievement steps are flagged manual on clients with no achievement tracking.
- Achievement steps in the step card say **account-wide** or **this character only** (achievement flag 0x20000), read from the client.
- Contribute point check: a quest accepted or turned in at the NPC (quest dialog open) that is more than 40 yards from the guide's point is recorded as a `CONFLICT` line in `/cr contribute export` and reported once in chat.
- Legacy guide leaves out character-bound challenges (Explorer).

## 2.0.0-beta1 (not yet published)

- Routes to the nearest thing not done: quests, dungeons, professions, achievements, legacy points, items.
- Batch mode, turn-ins first, "set your home" suggestions, two-step quests, objective markers and a crossbones arrow.
- Optional auto accept, turn-in, reward choice, inn home binding and equip (each with its own switch); repeatable and already-done quests are never auto-accepted, and picked-up quests already done on your character or account scope are skipped.
- Auto equip calculates class stat weights across item levels, ignores Poor (grey) trash over worn gear, weighs Hunter melee weapons as stat sticks (+Agility) rather than melee swing DPS, and equips wearable lighter armor (such as white cloth pieces) into empty armor slots before upgrading back to your primary armor type.
- Shipped flight master, teleport, and instance entrance world coordinates match HereBeDragons world axes (`west, north`) across all game versions.
- Quests wait until yellow (`questLevel <= playerLevel + 2`) and count as too old for **XP quests only** when their needed mobs are grey (even if the quest itself is still green, such as *Souvenirs of Death*, checked both via shipped `QuestMobLevel` data and live target level/`UnitIsTrivial`); elite, group, and dungeon-interior items/quests are hidden by default across Quests, Items, Legacy Points, and quest dialogue behind an optional **Group content** checkbox (plus live quest-tag/target elite guards), the waypoint arrow labels distant accept, turn-in, and counted objectives clearly, large kill/objective areas show crossed bones + "In hunt area", and clicking the crossbones targets the step's mob(s).
- Hearth routing validates saved bind coordinates against `InnData` (healing drifted coordinates on rest/hearth) and never uses a Hearthstone when already within 200 yards of home.
- Legacy exploration steps label as **Explore** instead of **Complete** in the step card, details, tooltip, and arrow (`Go explore` / `Explore`), detect already-explored criteria via `GetAchievementCriteriaInfo` title fallback plus live `ACHIEVEMENT_EARNED` / `CRITERIA_UPDATE` / `CRITERIA_COMPLETE` updates, hide Legacy dungeon/raid/Valthalak steps behind **Group content**, and gate high-level Legacy zones/challenges cleanly at low levels.
- **Items** exposes collectible sub-options (**All collectible items**, **Mounts**, **Pets**, **Toys**, **Heirlooms**, **Recipes**, **Appearances**) in both the category list and **Advanced** mode (with `PickClosestItems` enforcing `Group content` and zone safety), **Advanced** mode no longer overlaps the behavior checkboxes, and the disabled `Mark NPCs (game blocks)` text is removed.
- Category routes omit the `"step N of M"` counter from the window header and point to the closest objective; clicking the **Next** arrow (or `Skip`/`Ignore this objective`) marks that objective **Ignored** (`NS.Auto.IgnoreCurrent`) and jumps straight to the next closest objective (and clicking **Back** restores it).
- Walking legs and quest turn-ins (such as *The Engraved Ring* from Silverpine Forest to Brill) point directly toward the final endpoint instead of shifting across intermediate road vertices or zone-border transition waypoints, and the Silverpine–Tirisfal border road aligns with the pass east of Lordamere Lake.
- Added **Auto flight path** setting (accepts flight master gossip for learn-flight-path steps and auto-flies `F` / router taxi hops with Retail `C_TaxiMap` fallback), plus `HomeStep` ignore checks and legacy `batch:*` ignored-key cleanup.
- Turning in a quest at a lone quest giver while on a quest guide automatically accepts any uncompleted non-repeatable quests offered there.
- Quest objectives now keep a directional arrow pointing to the spawn for specific NPC kills (`1/1`) and ground object pickups, while multi-mob hunt objectives route the arrow to the best camp location first (within 60 yards) before switching to crossbones across the hunt area.
- Contribute also records where a quest item was used.
- WoW Forever: objective places for more new quests.
- Free software: GPL-3.0-or-later.
