# Items category and Batch mode (2026-11-28)

Owner spec: Gold removed; Items added; Batch checkbox added.

## Items (rebuilt 2026-11-28 evening: AllTheThings only)
Owner spec: "we only want to use items that are in All The Things, and it should tell the user what item they are
currently going for."

| What | How |
|---|---|
| Item list | ONLY `Data/ATTItems_<flavor>.lua`, built from AllTheThings (MIT) by `sh tools/att/fetch_att_items.sh` (clone on the x10, `extract_att_items.lua` -> `gen_att_items.py`) |
| Kinds | items, appearances (transmog sources), mounts, pets, toys, heirlooms, recipes; unobtainable (`u=`) and shop/promo/trading-post/black-market entries left out |
| Point | own coords > the npc/object it drops from or is sold by > the quest that rewards it > the nearest coords above it |
| Done | in bags, or collected: toy / heirloom / mount / pet journal, known recipe spell, learned appearance (`A.ATTOwned`) |
| Shown | step title "Collect <item name> (mount)" (live name, asked again until the client knows it); routes list line "now: <item>" |
| Faction | ATT `r=` honoured |
| Picker | `A.PickClosestItems`: straight line to all, owned checks only on the nearest 32, doubling; retail 300 picks 55 s -> 2.3 s (vplayer CPU) |

Counts (ATT commit 837840e): items with a point / without (not routable yet):

| Client | routed | no point |
|---|---|---|
| era | 5,443 | 6,471 |
| forever | 7,564 | 8,666 |
| tbc | 10,410 | 9,349 |
| mop | 31,241 | 18,719 |
| retail | 78,490 | 39,600 |

"No point" = listed under a zone/instance header with no npc/object/coords (zone-wide drops, some boss loot).
Next: give those the zone's (or instance entrance's) point; world drops stay unrouted.
vplayer `--category Items --limit 100`: all five clients 300 units, 0 stalls, 0 errors (tbc 1 no-route).

## Batch mode
- Box "Batch" on the routes list (top right), or `/cr batch [on|off]`. Saved in `profile.autoBatch`.
- Quests / Achievements / Legacy: closest unit + every other open unit in the player's zone or that unit's zone, max `A.BATCH_MAX` (15). Accepts first, objectives, turn-ins; step optimizer orders them.
- Dungeons: always gathers all quests before the entrance (unchanged).
- Measured (vplayer era, 150 items): batch 238 s/quest vs one-at-a-time 247 s/quest (~4% less travel).

## Gold
Removed from categories, TOCs (`Imported_Gold_*` no longer loaded), recommended list, `/cr gold`. Test archived to `archive/gold/`. Generator `tools/wiki/gen_gold.py` kept, unused.

SQL record: `docs/verification.sqlite` table `category_runs`, labels `items-2026-11-28`, `batch-2026-11-28`.
