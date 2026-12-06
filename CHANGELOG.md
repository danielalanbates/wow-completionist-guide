# Changes

## 2.0.0-beta1 (not yet published)

- Routes to the nearest thing not done: quests, dungeons, professions, achievements, legacy points, items.
- Batch mode, turn-ins first, "set your home" suggestions, two-step quests, objective markers and a crossbones arrow.
- Optional auto accept, turn-in, reward choice, inn home binding and equip (each with its own switch); repeatable and already-done quests are never auto-accepted, and picked-up quests already done on your character or account scope are skipped.
- Auto equip calculates class stat weights across item levels, ignores Poor (grey) trash over worn gear, and weighs Hunter melee weapons as stat sticks (+Agility) rather than melee swing DPS.
- Shipped flight master, teleport, and instance entrance world coordinates match HereBeDragons world axes (`west, north`) across all game versions.
- Quests wait until yellow (`questLevel <= playerLevel + 2`), elite, group, and dungeon-interior items/quests are hidden by default across Quests, Items, Legacy Points, and quest dialogue behind an optional **Group content** checkbox (plus live quest-tag/target elite guards), the waypoint arrow labels distant accept, turn-in, and counted objectives clearly, large kill/objective areas show crossed bones + "In hunt area", and clicking the crossbones targets the step's mob(s).
- Legacy exploration steps label as **Explore** instead of **Complete** in the step card, details, tooltip, and arrow (`Go explore` / `Explore`), detect already-explored criteria via `GetAchievementCriteriaInfo` title fallback plus live `ACHIEVEMENT_EARNED` / `CRITERIA_UPDATE` / `CRITERIA_COMPLETE` updates, hide Legacy dungeon/raid/Valthalak steps behind **Group content**, and gate high-level Legacy zones/challenges cleanly at low levels.
- **Items** exposes collectible sub-options (**All collectible items**, **Mounts**, **Pets**, **Toys**, **Heirlooms**, **Recipes**, **Appearances**) in both the category list and **Advanced** mode (with `PickClosestItems` enforcing `Group content` and zone safety), **Advanced** mode no longer overlaps the behavior checkboxes, and the disabled `Mark NPCs (game blocks)` text is removed.
- Category routes omit the `"step N of M"` counter from the window header and point to the closest objective; clicking the **Next** arrow (or `Skip`/`Ignore this objective`) marks that objective **Ignored** (`NS.Auto.IgnoreCurrent`) and jumps straight to the next closest objective (and clicking **Back** restores it).
- Contribute also records where a quest item was used.
- WoW Forever: objective places for more new quests.
- Free software: GPL-3.0-or-later.
