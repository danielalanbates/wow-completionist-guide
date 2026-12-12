# Attribution and third-party notices: Completionist's Guide @VERSION@

Completionist's Guide (the `CompletionRoute` add-on) is (c) 2026 Daniel Bates / Bates LLC. It is
free software under the GNU General Public License v3.0 or later (`LICENSE.txt`). Contact: help@batesai.org,
https://batesai.org. That licence covers the code and the project's own data. The material below keeps its own terms.

## Warcraft Wiki data (CC BY-SA 4.0)

* **Source:** Warcraft Wiki, https://warcraft.wiki.gg, written by the Warcraft Wiki contributors. The authors of each
  page are listed in that page's history: `https://warcraft.wiki.gg/wiki/<page title>?action=history`.
* **Licence:** Creative Commons Attribution-ShareAlike 4.0 International (CC BY-SA 4.0),
  https://creativecommons.org/licenses/by-sa/4.0/
* **Changes:** the wikitext was parsed and written as guide steps. Coordinates were moved onto each game client's map
  IDs, objectives became steps, the wiki's previous/next links became prerequisites, and gold and profession pages
  became routes and skill plans. Which quests exist in which client was checked against Blizzard's client tables
  (facts only). The tools that did this are in the source repository (`tools/wiki/`).
* **ShareAlike:** if you redistribute these files, or anything adapted from them, you must license it under CC BY-SA
  4.0 (or a compatible licence) and keep this attribution. The rest of the add-on is not under CC BY-SA. The wiki
  data is kept in its own files, listed here.
* **No endorsement:** Warcraft Wiki and its contributors do not endorse this add-on.

Files in this package with Warcraft Wiki data:

@WIKI_FILES@

## Hand-written guides (CC BY-SA 4.0)

Written by the CompletionRoute contributors and licensed CC BY-SA 4.0, as each file's header says:

@CCBYSA_OWN_FILES@

## Blizzard client data

Facts such as flight-path nodes, map extents, quest ids, mission tables and (retail) quest map pins, taken from
Blizzard Entertainment's game client data tables as exported by wago.tools (https://wago.tools). The retail wiki
quest file uses a quest pin (QuestPOIBlob and QuestPOIPoint) only for a step the wiki gives no coordinate for; that
step's note says "(location: Blizzard quest POI, ...)" and the file header names the client build. World of Warcraft and Blizzard Entertainment are
trademarks or registered trademarks of Blizzard Entertainment, Inc. This add-on is not affiliated with or endorsed by
Blizzard Entertainment. Files built only from these tables:

@BLIZZARD_FILES@

## Map points from open databases

Some quest steps take only their map point (ids and coordinates; no text, code or artwork) from an open database. The
step's note says which:

* `(location: cmangos/classic-db ...)`, `(location: cmangos/tbc-db ...)`: cmangos, https://github.com/cmangos (GPL-3.0).
* `(location: TrinityCore ...)`: TrinityCore, https://github.com/TrinityCore/TrinityCore (GPL-2.0).
* `(location: community quest database ...)`: QuestieDB, https://github.com/Questie/QuestieDB (GPL-3.0).
* `(location: community database ...)`: AllTheThings, https://github.com/ATTWoWAddon/AllTheThings (MIT, notice below).

## Player contributions (CC BY-SA 4.0)

A step whose note says "(location: player contributions, N players)" takes its map point from positions that
players of this add-on chose to share: where they stood when they accepted a quest, turned it in, made progress on
an objective or ticked the step by hand. A contribution holds the client flavor and build, quest ids or step keys,
map ids, positions and weights, and nothing else (no character, realm or account names, no times). Contributions are merged
and published in the open data repository wow-completionist-data,
https://github.com/danielalanbates/wow-completionist-data, under CC BY-SA 4.0
(https://creativecommons.org/licenses/by-sa/4.0/). A point is used only for a step that the wiki and the client's
quest pin do not place. Each file with such steps names the repository and the commit of the merged data in its
header; a file with no such step holds no contributed data.

## Community databases (facts only)

`Data/ATTItems_*.lua` holds item ids and where each is obtained, from AllTheThings
(https://github.com/ATTWoWAddon/AllTheThings, MIT licence). `Data/QuestReq_*.lua` holds only ids: which quests need a
profession, skill level or specialization, from AllTheThings and the community quest database
(https://github.com/Questie/QuestieDB, GPL-3.0). `Data/ObjSpots_*.lua` holds only ids and coordinates of quest
objectives, from QuestieDB. `Data/QuestXP_*.lua` holds only numbers for speed leveling: the experience, kills and
mob level of each quest and of each level, from cmangos classic-db and tbc-db (https://github.com/cmangos, GPL-3.0).
No text, code or artwork of any of these projects is included. The AllTheThings notice:

> MIT License. Copyright (c) 2026 AllTheThings WoW Addon.
> Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated
> documentation files (the "Software"), to deal in the Software without restriction, including without limitation the
> rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit
> persons to whom the Software is furnished to do so, subject to the following conditions: The above copyright notice
> and this permission notice shall be included in all copies or substantial portions of the Software. THE SOFTWARE IS
> PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
> MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT
> HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
> ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

## Libraries

@LIBRARIES@

## Not included

No guide text from any other add-on is in this package, and nothing from any commercial guide. Facts taken from
other projects are listed above. The add-on does not read other add-ons' guides. Player contributions come from this
add-on's own players.
