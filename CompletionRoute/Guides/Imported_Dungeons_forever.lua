-- Completionist's Guide :: Imported_Dungeons_forever.lua - GENERATED 2026-11-27 by tools/wiki/gen_dungeons.py
-- Dungeon and raid routes: the quests leading up to an instance, its quests, its entrance, the turn-ins.
-- Every quest step is a line of Imported_Wiki_forever.lua: quest data derived from Warcraft Wiki,
-- https://warcraft.wiki.gg, by its contributors, licensed under CC BY-SA 4.0
-- (https://creativecommons.org/licenses/by-sa/4.0/). This data file is shared under the same licence;
-- see Guides/WIKI_DATA_LICENSE.md. Instances and entrances from the wiki's instance pages; which instances a
-- client has and entrances (Encounter Journal door pins, Map Corpse position) from Blizzard client tables Map / JournalInstance / JournalInstanceEntrance via wago.tools (facts).
-- Steps whose note says "(location: Blizzard quest POI, ...)" take their map point from the client's quest pins, not from the wiki: Blizzard QuestPOIBlob + QuestPOIPoint tables via wago.tools, build wowf 1.60.1.70790 (client data, facts only; see Guides/WIKI_DATA_LICENSE.md).
-- Steps whose note says "(location: <repo> spawn of ...)" take their map point from an open emulator world database (GPL; only ids and coordinates, which are facts, are used; see CREDITS.md): cmangos/classic-db@64adf9f62008.
-- Steps whose note says "(location: community quest database spawn of ...)" take their map point from a GPLv3 community quest database (only ids and coordinates, which are facts, are used; source and commit per value: CREDITS.md and docs/verification.sqlite): commit ed772a8939e5.
-- Steps whose note says "(location: community database ...)" take their map point from an MIT-licensed community collection database (only ids and coordinates, which are facts, are used; source and commit per value: CREDITS.md and docs/verification.sqlite): commit 789b0feb3953.
local _, NS = ...
if not NS.isForever then return end
local R = NS.Guide.Register

R({ id="dungeon:forever:ragefire-chasm:Horde", name="Ragefire Chasm (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1454, faction="Horde", minlevel=9, maxlevel=16, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Hidden Enemies|QID|5726|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|9|N|From Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 4949)|
C Hidden Enemies|QID|5726|QO|1|M|55.0,11.0|Z|1411; Durotar|FACTION|Horde|LVL|9|N|Lieutenant's Insignia|
T Hidden Enemies|QID|5726|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|9|N|To Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 4949)|
A Hidden Enemies|QID|5727|PRE|5726|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|9|N|From Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 4949)|
C Hidden Enemies|QID|5727|QO|1|U|14544|M|49.5,50.6|Z|1454; Orgrimmar|FACTION|Horde|LVL|9|N|Gauge Neeru Fireblade's reaction to you being a member of the Burning Blade. No exact spot on the wiki. Head to the Cleft of Shadow to find Neeru in his tent next to the entrance to Ragefire Chasm. (location: community quest database spawn of npc 3216)|
T Hidden Enemies|QID|5727|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|9|N|To Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 4949)|
A Testing an Enemy's Strength|QID|5723|M|70.0,32.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|9|N|From Rahauro. (location: wiki revision 4498127)|
A Searching for the Lost Satchel|QID|5722|M|70.0,32.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|9|N|From Rahauro.|
A The Power to Destroy...|QID|5725|M|59.7,84.6|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|9|N|From Varimathras. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 2425)|
A Hidden Enemies|QID|5728|PRE|5727|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|9|N|From Thrall. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 4949)|
A Slaying the Beast|QID|5761|M|49.5,50.6|Z|1454; Orgrimmar|FACTION|Horde|LVL|9|N|From Neeru Fireblade. (location: server spawn data and community quest database agree)|
D Enter Ragefire Chasm|M|53.0,48.9|Z|1454; Orgrimmar|N|The entrance to Ragefire Chasm (Cleft of Shadow, Orgrimmar). (location: Blizzard Map table, where a ghost returns to the instance)|
C Testing an Enemy's Strength|QID|5723|QO|1|M|53.0,48.9|Z|1454; Orgrimmar|T|Ragefire Trogg|FACTION|Horde|LVL|9|N|Ragefire Trogg slain (8). No exact spot on the wiki. The wiki lists Ragefire Trogg at Ragefire Chasm. Inside Ragefire Chasm; the point is the entrance.|
C Testing an Enemy's Strength|QID|5723|QO|2|M|53.0,48.9|Z|1454; Orgrimmar|T|Ragefire Shaman|FACTION|Horde|LVL|9|N|Ragefire Shaman slain (8). No exact spot on the wiki. The wiki lists Ragefire Shaman at Ragefire Chasm. Inside Ragefire Chasm; the point is the entrance.|
C Searching for the Lost Satchel|QID|5722|FACTION|Horde|M|53.0,48.9|Z|1454; Orgrimmar|LVL|9|N|Search Ragefire Chasm for Maur Grimtotem's corpse and search it for any items of interest. No exact spot on the wiki. Again, seek the Chasm in the darkest areas of Orgrimmar. Inside Ragefire Chasm; the point is the entrance.|
C The Power to Destroy...|QID|5725|QO|1|M|53.0,48.9|Z|1454; Orgrimmar|FACTION|Horde|LVL|9|N|Spells of Shadow. Inside Ragefire Chasm; the point is the entrance.|
C The Power to Destroy...|QID|5725|QO|2|M|53.0,48.9|Z|1454; Orgrimmar|FACTION|Horde|LVL|9|N|Incantations from the Nether. Inside Ragefire Chasm; the point is the entrance.|
C Hidden Enemies|QID|5728|QO|1|M|53.0,48.9|Z|1454; Orgrimmar|T|Bazzalan|FACTION|Horde|LVL|9|N|Bazzalan slain. No exact spot on the wiki. Bazzalan is a satyr found in Ragefire Chasm. Inside Ragefire Chasm; the point is the entrance.|
C Hidden Enemies|QID|5728|QO|2|M|53.0,48.9|Z|1454; Orgrimmar|T|Jergosh the Invoker|FACTION|Horde|LVL|9|N|Jergosh the Invoker slain. Inside Ragefire Chasm; the point is the entrance.|
C Slaying the Beast|QID|5761|QO|1|M|53.0,48.9|Z|1454; Orgrimmar|FACTION|Horde|LVL|9|N|Taragaman the Hungerer's Heart. No exact spot on the wiki. Comes from Taragaman the Hungerer. Taragaman the Hungerer is a felguard once found in Ragefire Chasm. Inside Ragefire Chasm; the point is the entrance.|
T Testing an Enemy's Strength|QID|5723|M|70.0,32.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|9|N|To Rahauro. (location: wiki revision 4498127)|
T Searching for the Lost Satchel|QID|5722|Z|1456; Thunder Bluff|FACTION|Horde|LVL|9|N|To Maur Grimtotem. No exact spot on the wiki. Search Ragefire Chasm for Maur Grimtotem's corpse and search it for any items of interest.|
T The Power to Destroy...|QID|5725|M|59.7,84.6|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|9|N|To Varimathras. No exact spot on the wiki. Bring the books Spells of Shadow and Incantations from the Nether to Varimathras in Undercity. (location: cmangos/classic-db spawn of npc 2425)|
T Hidden Enemies|QID|5728|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|9|N|To Thrall. No exact spot on the wiki. Kill Bazzalan and Jergosh the Invoker before returning to Thrall in Orgrimmar. (location: cmangos/classic-db spawn of npc 4949)|
T Slaying the Beast|QID|5761|M|49.5,50.6|Z|1454; Orgrimmar|FACTION|Horde|LVL|9|N|To Neeru Fireblade. (location: server spawn data and community quest database agree)|
A Returning the Lost Satchel|QID|5724|PRE|5722|Z|1456; Thunder Bluff|FACTION|Horde|LVL|10|N|From Maur Grimtotem. No coordinates on the wiki; the quest is in Thunder Bluff.|
T Returning the Lost Satchel|QID|5724|M|70.0,32.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|10|N|To Rahauro. (location: wiki revision 4498127)|
A Hidden Enemies|QID|5729|PRE|5728|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|10|N|From Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 4949)|
T Hidden Enemies|QID|5729|M|49.5,50.6|Z|1454; Orgrimmar|FACTION|Horde|LVL|10|N|To Neeru Fireblade. (location: server spawn data and community quest database agree)|
]==] })
R({ id="dungeon:forever:hall-of-thanes:Alliance", name="The Hall of Thanes (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1455, faction="Alliance", minlevel=9, maxlevel=16, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A A Visitor to Dun Morogh|QID|96408|M|50.4,49.0|Z|1426; Dun Morogh|FACTION|Alliance|LVL|9|N|From Beldin Steelgrill.|
C A Visitor to Dun Morogh|QID|96408|FACTION|Alliance|LVL|9|N|Investigate the campsite overlooking the Gol'Bolar Quarry.|
T A Visitor to Dun Morogh|QID|96408|M|64.8,58.4|Z|1426; Dun Morogh|FACTION|Alliance|LVL|9|N|To Earthseer Farsen.|
A Farsen's Watch|QID|96392|PRE|96408|M|64.8,58.4|Z|1426; Dun Morogh|FACTION|Alliance|LVL|9|N|From Earthseer Farsen.|
C Farsen's Watch|QID|96392|QO|1|M|64.9,58.5|Z|1426; Dun Morogh|FACTION|Alliance|LVL|9|N|Use Farsen's Farsight No coordinates on the wiki; the quest is in Dun Morogh. (location: community quest database spawn of npc 264936)|
T Farsen's Watch|QID|96392|M|64.8,58.4|Z|1426; Dun Morogh|FACTION|Alliance|LVL|9|N|To Earthseer Farsen.|
A Nip 'Em in the Bud|QID|96390|PRE|96392|M|64.8,58.4|Z|1426; Dun Morogh|FACTION|Alliance|LVL|9|N|From Earthseer Farsen.|
C Nip 'Em in the Bud|QID|96390|QO|1|T|Dark Iron Spy|M|77.9,62.2|Z|1426; Dun Morogh|FACTION|Alliance|LVL|9|N|Dark Iron Spy slain (10)|
T Nip 'Em in the Bud|QID|96390|M|64.8,58.4|Z|1426; Dun Morogh|FACTION|Alliance|LVL|9|N|To Earthseer Farsen.|
A Underground Map|QID|96391|PRE|96390|U|274268|M|77.4,61.4|Z|1426; Dun Morogh|FACTION|Alliance|LVL|9|N|Starts from the item Dark Iron Map. No coordinates on the wiki; the quest is in Dun Morogh. (location: community database start of quest 96391)|
T Underground Map|QID|96391|M|64.8,58.4|Z|1426; Dun Morogh|FACTION|Alliance|LVL|9|N|To Earthseer Farsen.|
A The Restless Dead|QID|96394|M|33.7,47.5|Z|1455; Ironforge|FACTION|Alliance|LVL|10|N|From Afadra Dunwall.|
A Important Heirlooms|QID|96403|M|32.2,44.4|Z|1455; Ironforge|FACTION|Alliance|LVL|10|N|From Thom Filch.|
A Old Ironforge Incursion|QID|96393|PRE|96391|M|64.8,58.4|Z|1426; Dun Morogh|FACTION|Alliance|LVL|9|N|From Earthseer Farsen.|
D Enter The Hall of Thanes|Z|1455; Ironforge|N|No exact spot for the entrance on the wiki. The wiki lists it at Inside Ironforge.|
C The Restless Dead|QID|96394|QO|1|Z|1455; Ironforge|FACTION|Alliance|LVL|10|N|slain (15) No coordinates on the wiki; the quest is in Ironforge.|
C The Restless Dead|QID|96394|QO|2|Z|1455; Ironforge|FACTION|Alliance|LVL|10|N|slain (10) No coordinates on the wiki; the quest is in Ironforge.|
A An Ancient Grudge|QID|96395|Z|1455; Ironforge|LVL|10|N|From Ghostly Attendant. No exact spot on the wiki. The Ghostly Attendant is a dwarf ghost found at the end of the first hallway on the left from the entrance of the Hall of Thanes instance.|
C An Ancient Grudge|QID|96395|QO|1|T|Faldrim Anvilmar|Z|1455; Ironforge|LVL|10|N|Faldrim Anvilmar slain. No exact spot on the wiki. Faldrim Anvilmar is the first boss in the Hall of Thanes instance, found at Anvilmar's Rest.|
T An Ancient Grudge|QID|96395|Z|1455; Ironforge|LVL|10|N|To Ghostly Attendant. No exact spot on the wiki. The Ghostly Attendant is a dwarf ghost found at the end of the first hallway on the left from the entrance of the Hall of Thanes instance.|
C Important Heirlooms|QID|96403|QO|1|Z|1455; Ironforge|FACTION|Alliance|LVL|10|N|Dwarven Heirloom (8) No coordinates on the wiki; the quest is in Ironforge.|
C Old Ironforge Incursion|QID|96393|QO|1|Z|1426; Dun Morogh|FACTION|Alliance|LVL|9|N|Durgen Dirgehammer's Head. No exact spot on the wiki. Enter the Hall of Thanes beneath Old Ironforge and claim the Head of Durgen Dirgehammer.|
T The Restless Dead|QID|96394|M|33.7,47.5|Z|1455; Ironforge|FACTION|Alliance|LVL|10|N|To Afadra Dunwall.|
T Important Heirlooms|QID|96403|M|32.2,44.4|Z|1455; Ironforge|FACTION|Alliance|LVL|10|N|To Thom Filch.|
T Old Ironforge Incursion|QID|96393|M|39.4,55.8|Z|1455; Ironforge|FACTION|Alliance|LVL|9|N|To King Magni Bronzebeard.|
]==] })
R({ id="dungeon:forever:hall-of-thanes:Horde", name="The Hall of Thanes (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1455, faction="Horde", minlevel=10, maxlevel=15, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
D Enter The Hall of Thanes|Z|1455; Ironforge|N|No exact spot for the entrance on the wiki. The wiki lists it at Inside Ironforge.|
A An Ancient Grudge|QID|96395|Z|1455; Ironforge|LVL|10|N|From Ghostly Attendant. No exact spot on the wiki. The Ghostly Attendant is a dwarf ghost found at the end of the first hallway on the left from the entrance of the Hall of Thanes instance.|
C An Ancient Grudge|QID|96395|QO|1|T|Faldrim Anvilmar|Z|1455; Ironforge|LVL|10|N|Faldrim Anvilmar slain. No exact spot on the wiki. Faldrim Anvilmar is the first boss in the Hall of Thanes instance, found at Anvilmar's Rest.|
T An Ancient Grudge|QID|96395|Z|1455; Ironforge|LVL|10|N|To Ghostly Attendant. No exact spot on the wiki. The Ghostly Attendant is a dwarf ghost found at the end of the first hallway on the left from the entrance of the Hall of Thanes instance.|
]==] })
R({ id="dungeon:forever:wailing-caverns:Horde", name="Wailing Caverns (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1413, faction="Horde", minlevel=10, maxlevel=26, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A The Barrens Oases|QID|886|M|78.0,27.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|10|N|From Arch Druid Hamuul Runetotem. (location: wiki revision 5181418)|
T The Barrens Oases|QID|886|M|52.3,31.9|Z|1413; The Barrens|FACTION|Horde|LVL|10|N|To Tonga Runetotem. (location: server spawn data and community quest database agree)|
A The Forgotten Pools|QID|870|PRE|886|M|52.2,31.9|Z|1413; The Barrens|FACTION|Horde|LVL|10|N|From Tonga Runetotem. (location: wiki revision 2814125)|
C The Forgotten Pools|QID|870|QO|1|M|45.0,22.9|Z|1413; The Barrens|FACTION|Horde|LVL|10|N|Explore the waters of the Forgotten Pools|
T The Forgotten Pools|QID|870|M|52.2,31.9|Z|1413; The Barrens|FACTION|Horde|LVL|10|N|To Tonga Runetotem. (location: wiki revision 2814125)|
A The Stagnant Oasis|QID|877|PRE|870|M|52.2,31.9|Z|1413; The Barrens|FACTION|Horde|LVL|10|N|From Tonga Runetotem. (location: wiki revision 2814125)|
T The Stagnant Oasis|QID|877|M|52.2,31.9|Z|1413; The Barrens|FACTION|Horde|LVL|10|N|To Tonga Runetotem. (location: wiki revision 2814125)|
A Altered Beings|QID|880|PRE|877|M|52.2,31.9|Z|1413; The Barrens|FACTION|Horde|LVL|10|N|From Tonga Runetotem. (location: wiki revision 2814125)|
C Altered Beings|QID|880|QO|1|L|5098 8|M|47.7,40.2|Z|1413; The Barrens|FACTION|Horde|LVL|10|N|Altered Snapjaw Shell (8). No exact spot on the wiki. Hunt oasis snapjaws at the Lushwater and Stagnant Oases. (location: community quest database spawn of npc 3461, drops item 5098)|
T Altered Beings|QID|880|M|52.2,31.9|Z|1413; The Barrens|FACTION|Horde|LVL|10|N|To Tonga Runetotem. (location: wiki revision 2814125)|
A Raptor Horns|QID|865|M|62.4,37.6|Z|1413; The Barrens|LVL|13|N|From Mebok Mizzyrix. (location: wiki revision 5219429)|
C Raptor Horns|QID|865|QO|1|L|5055 5|M|56.8,8.1|Z|1413; The Barrens|LVL|13|N|Intact Raptor Horn (5) (location: the wiki's Sludge Fen page; Takk the Leaper's own page has no point)|
T Raptor Horns|QID|865|M|62.4,37.6|Z|1413; The Barrens|LVL|13|N|To Mebok Mizzyrix. (location: wiki revision 5219429)|
A Hamuul Runetotem|QID|1489|PRE|880|M|52.2,31.9|Z|1413; The Barrens|FACTION|Horde|LVL|10|N|From Tonga Runetotem. (location: wiki revision 2814125)|
A Deviate Hides|QID|1486|M|46.0,35.7|Z|1413; The Barrens|LVL|13|N|From Nalpak. (location: wiki revision 203335)|
A Trouble at the Docks|QID|959|M|63.1,37.6|Z|1413; The Barrens|LVL|14|N|From Crane Operator Bigglefuzz.|
A Serpentbloom|QID|962|M|23.0,21.0;30.0,30.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|14|N|From Apothecary Zamah. (location: the wiki's Pools of Vision page; Apothecary Zamah's own page has no point)|
A Smart Drinks|QID|1491|PRE|865|M|62.4,37.6|Z|1413; The Barrens|LVL|13|N|From Mebok Mizzyrix. (location: wiki revision 5219429)|
A Deviate Eradication|QID|1487|M|46.0,35.7|Z|1413; The Barrens|LVL|15|N|From Ebru. (location: wiki revision 2765972)|
A The Glowing Shard|QID|6981|U|10441|M|63.0,37.2|Z|1413; The Barrens|LVL|15|N|Starts from the item Glowing Shard. No exact spot on the wiki. Comes from Mutanus the Devourer. The wiki lists Mutanus the Devourer at Wailing Caverns. (location: community database start of quest 6981)|
D Enter Wailing Caverns|M|47.7,35.0|Z|1413; The Barrens|N|The entrance to Wailing Caverns (Lushwater Oasis, Northern Barrens). (location: Blizzard Map table, where a ghost returns to the instance)|
T Hamuul Runetotem|QID|1489|M|78.0,27.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|10|N|To Archdruid Hamuul Runetotem. (location: wiki revision 5181418)|
A Nara Wildmane|QID|1490|PRE|1489|M|78.0,27.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|12|N|From Arch Druid Hamuul Runetotem. (location: wiki revision 5181418)|
C Deviate Hides|QID|1486|QO|1|L|6443 20|M|47.9,32.6|Z|1413; The Barrens|LVL|13|N|Deviate Hide (20). No exact spot on the wiki. He, and another quest giving NPC, are located in a Wailing Caverns right eye socket cave ABOVE the entrance to the Wailing Caverns. (location: community quest database spawn of npc 3633, drops item 6443)|
C Trouble at the Docks|QID|959|QO|1|M|46.8,34.7|Z|1413; The Barrens|LVL|14|N|99-Year-Old Port. No exact spot on the wiki. Crane Operator Bigglefuzz in Ratchet wants you to retrieve the bottle of 99-Year-Old Port from Mad Magglish who is hiding in the Wailing Caverns. (location: community quest database spawn of npc 3655, drops item 5334)|
C Serpentbloom|QID|962|QO|1|M|47.7,35.0|Z|1413; The Barrens|L|5339 10|FACTION|Horde|LVL|14|N|Serpentbloom (10). No exact spot on the wiki. The Serpentbloom is located in Wailing Caverns. Inside Wailing Caverns; the point is the entrance.|
C Smart Drinks|QID|1491|QO|1|L|6464 6|M|47.6,33.0|Z|1413; The Barrens|LVL|13|N|Wailing Essence (6) No coordinates on the wiki; the quest is in The Barrens. (location: community quest database spawn of npc 3638, drops item 6464)|
C Deviate Eradication|QID|1487|QO|1|M|47.7,35.0|Z|1413; The Barrens|T|Deviate Ravager|LVL|15|N|Deviate Ravager slain (7). No exact spot on the wiki. Deviate Ravagers are elite raptors that can be found in the Wailing Caverns. Inside Wailing Caverns; the point is the entrance.|
C Deviate Eradication|QID|1487|QO|2|M|47.7,35.0|Z|1413; The Barrens|T|Deviate Viper|LVL|15|N|Deviate Viper slain (7). No exact spot on the wiki. Deviate Vipers are snakes that can be found in the Wailing Caverns. Inside Wailing Caverns; the point is the entrance.|
C Deviate Eradication|QID|1487|QO|3|M|47.7,35.0|Z|1413; The Barrens|T|Deviate Shambler|LVL|15|N|Deviate Shambler slain (7). No exact spot on the wiki. Deviate Shambler can be found in Wailing Caverns. Inside Wailing Caverns; the point is the entrance.|
C Deviate Eradication|QID|1487|QO|4|M|47.7,35.0|Z|1413; The Barrens|T|Deviate Dreadfang|LVL|15|N|Deviate Dreadfang slain (7). No exact spot on the wiki. Deviate Dreadfangs can be found in Wailing Caverns. Inside Wailing Caverns; the point is the entrance.|
C The Glowing Shard|QID|6981|QO|1|U|10441|M|63.0,37.2|Z|1413; The Barrens|LVL|15|N|Speak with someone in Ratchet about the Glowing Shard No coordinates on the wiki; the quest is in The Barrens. (location: community quest database spawn of npc 3442)|
T Deviate Hides|QID|1486|M|46.0,35.7|Z|1413; The Barrens|LVL|13|N|To Nalpak. (location: wiki revision 203335)|
T Trouble at the Docks|QID|959|M|63.1,37.6|Z|1413; The Barrens|LVL|14|N|To Crane Operator Bigglefuzz.|
T Serpentbloom|QID|962|M|23.0,21.0;30.0,30.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|14|N|To Apothecary Zamah. (location: the wiki's Pools of Vision page; Apothecary Zamah's own page has no point)|
T Smart Drinks|QID|1491|M|62.4,37.6|Z|1413; The Barrens|LVL|13|N|To Mebok Mizzyrix. (location: wiki revision 5219429)|
T Deviate Eradication|QID|1487|M|46.0,35.7|Z|1413; The Barrens|LVL|15|N|To Ebru. (location: wiki revision 2765972)|
T The Glowing Shard|QID|6981|M|48.0,33.0|Z|1413; The Barrens|LVL|15|N|To Falla Sagewind. (location: wiki revision 1116658)|
T Nara Wildmane|QID|1490|M|75.7,31.7|Z|1456; Thunder Bluff|FACTION|Horde|LVL|12|N|To Nara Wildmane.|
A Leaders of the Fang|QID|914|PRE|1490|M|75.7,31.7|Z|1456; Thunder Bluff|FACTION|Horde|LVL|10|N|From Nara Wildmane.|
D Enter Wailing Caverns again|M|47.7,35.0|Z|1413; The Barrens|N|The entrance to Wailing Caverns (Lushwater Oasis, Northern Barrens). (location: Blizzard Map table, where a ghost returns to the instance)|
C Leaders of the Fang|QID|914|QO|1|M|47.7,35.0|Z|1413; The Barrens|FACTION|Horde|LVL|10|N|Gem of Cobrahn. No exact spot on the wiki. Comes from Lord Cobrahn. The wiki lists Lord Cobrahn at Wailing Caverns. Inside Wailing Caverns; the point is the entrance.|
C Leaders of the Fang|QID|914|QO|2|M|47.7,35.0|Z|1413; The Barrens|FACTION|Horde|LVL|10|N|Gem of Anacondra. No exact spot on the wiki. Comes from Lady Anacondra. The wiki lists Lady Anacondra at Wailing Caverns. Inside Wailing Caverns; the point is the entrance.|
C Leaders of the Fang|QID|914|QO|3|M|47.7,35.0|Z|1413; The Barrens|FACTION|Horde|LVL|10|N|Gem of Pythas. No exact spot on the wiki. Comes from Lord Pythas. The wiki lists Lord Pythas at Wailing Caverns. Inside Wailing Caverns; the point is the entrance.|
C Leaders of the Fang|QID|914|QO|4|M|47.7,35.0|Z|1413; The Barrens|FACTION|Horde|LVL|10|N|Gem of Serpentis. No exact spot on the wiki. Comes from Lord Serpentis. Lord Serpentis is a night elf located in the Wailing Caverns. Inside Wailing Caverns; the point is the entrance.|
T Leaders of the Fang|QID|914|M|75.7,31.7|Z|1456; Thunder Bluff|FACTION|Horde|LVL|10|N|To Nara Wildmane.|
A In Nightmares|QID|3369|PRE|6981|M|48.0,33.0|Z|1413; The Barrens|FACTION|Horde|LVL|15|N|From Falla Sagewind. (location: wiki revision 1116658)|
T In Nightmares|QID|3369|M|78.0,27.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|15|N|To Arch Druid Hamuul Runetotem. (location: wiki revision 5181418)|
]==] })
R({ id="dungeon:forever:wailing-caverns:Alliance", name="Wailing Caverns (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1413, faction="Alliance", minlevel=13, maxlevel=26, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Raptor Horns|QID|865|M|62.4,37.6|Z|1413; The Barrens|LVL|13|N|From Mebok Mizzyrix. (location: wiki revision 5219429)|
C Raptor Horns|QID|865|QO|1|L|5055 5|M|56.8,8.1|Z|1413; The Barrens|LVL|13|N|Intact Raptor Horn (5) (location: the wiki's Sludge Fen page; Takk the Leaper's own page has no point)|
T Raptor Horns|QID|865|M|62.4,37.6|Z|1413; The Barrens|LVL|13|N|To Mebok Mizzyrix. (location: wiki revision 5219429)|
A Deviate Hides|QID|1486|M|46.0,35.7|Z|1413; The Barrens|LVL|13|N|From Nalpak. (location: wiki revision 203335)|
A Trouble at the Docks|QID|959|M|63.1,37.6|Z|1413; The Barrens|LVL|14|N|From Crane Operator Bigglefuzz.|
A Smart Drinks|QID|1491|PRE|865|M|62.4,37.6|Z|1413; The Barrens|LVL|13|N|From Mebok Mizzyrix. (location: wiki revision 5219429)|
A Deviate Eradication|QID|1487|M|46.0,35.7|Z|1413; The Barrens|LVL|15|N|From Ebru. (location: wiki revision 2765972)|
A The Glowing Shard|QID|6981|U|10441|M|63.0,37.2|Z|1413; The Barrens|LVL|15|N|Starts from the item Glowing Shard. No exact spot on the wiki. Comes from Mutanus the Devourer. The wiki lists Mutanus the Devourer at Wailing Caverns. (location: community database start of quest 6981)|
D Enter Wailing Caverns|M|47.7,35.0|Z|1413; The Barrens|N|The entrance to Wailing Caverns (Lushwater Oasis, Northern Barrens). (location: Blizzard Map table, where a ghost returns to the instance)|
C Deviate Hides|QID|1486|QO|1|L|6443 20|M|47.9,32.6|Z|1413; The Barrens|LVL|13|N|Deviate Hide (20). No exact spot on the wiki. He, and another quest giving NPC, are located in a Wailing Caverns right eye socket cave ABOVE the entrance to the Wailing Caverns. (location: community quest database spawn of npc 3633, drops item 6443)|
C Trouble at the Docks|QID|959|QO|1|M|46.8,34.7|Z|1413; The Barrens|LVL|14|N|99-Year-Old Port. No exact spot on the wiki. Crane Operator Bigglefuzz in Ratchet wants you to retrieve the bottle of 99-Year-Old Port from Mad Magglish who is hiding in the Wailing Caverns. (location: community quest database spawn of npc 3655, drops item 5334)|
C Smart Drinks|QID|1491|QO|1|L|6464 6|M|47.6,33.0|Z|1413; The Barrens|LVL|13|N|Wailing Essence (6) No coordinates on the wiki; the quest is in The Barrens. (location: community quest database spawn of npc 3638, drops item 6464)|
C Deviate Eradication|QID|1487|QO|1|M|47.7,35.0|Z|1413; The Barrens|T|Deviate Ravager|LVL|15|N|Deviate Ravager slain (7). No exact spot on the wiki. Deviate Ravagers are elite raptors that can be found in the Wailing Caverns. Inside Wailing Caverns; the point is the entrance.|
C Deviate Eradication|QID|1487|QO|2|M|47.7,35.0|Z|1413; The Barrens|T|Deviate Viper|LVL|15|N|Deviate Viper slain (7). No exact spot on the wiki. Deviate Vipers are snakes that can be found in the Wailing Caverns. Inside Wailing Caverns; the point is the entrance.|
C Deviate Eradication|QID|1487|QO|3|M|47.7,35.0|Z|1413; The Barrens|T|Deviate Shambler|LVL|15|N|Deviate Shambler slain (7). No exact spot on the wiki. Deviate Shambler can be found in Wailing Caverns. Inside Wailing Caverns; the point is the entrance.|
C Deviate Eradication|QID|1487|QO|4|M|47.7,35.0|Z|1413; The Barrens|T|Deviate Dreadfang|LVL|15|N|Deviate Dreadfang slain (7). No exact spot on the wiki. Deviate Dreadfangs can be found in Wailing Caverns. Inside Wailing Caverns; the point is the entrance.|
C The Glowing Shard|QID|6981|QO|1|U|10441|M|63.0,37.2|Z|1413; The Barrens|LVL|15|N|Speak with someone in Ratchet about the Glowing Shard No coordinates on the wiki; the quest is in The Barrens. (location: community quest database spawn of npc 3442)|
T Deviate Hides|QID|1486|M|46.0,35.7|Z|1413; The Barrens|LVL|13|N|To Nalpak. (location: wiki revision 203335)|
T Trouble at the Docks|QID|959|M|63.1,37.6|Z|1413; The Barrens|LVL|14|N|To Crane Operator Bigglefuzz.|
T Smart Drinks|QID|1491|M|62.4,37.6|Z|1413; The Barrens|LVL|13|N|To Mebok Mizzyrix. (location: wiki revision 5219429)|
T Deviate Eradication|QID|1487|M|46.0,35.7|Z|1413; The Barrens|LVL|15|N|To Ebru. (location: wiki revision 2765972)|
T The Glowing Shard|QID|6981|M|48.0,33.0|Z|1413; The Barrens|LVL|15|N|To Falla Sagewind. (location: wiki revision 1116658)|
A In Nightmares|QID|3370|PRE|6981|M|48.0,33.0|Z|1413; The Barrens|FACTION|Alliance|LVL|15|N|From Falla Sagewind. (location: wiki revision 1116658)|
T In Nightmares|QID|3370|M|35.4,8.4|Z|1457; Darnassus|FACTION|Alliance|LVL|15|N|To Mathrengyl Bearwalker. (location: wiki revision 1500796)|
]==] })
R({ id="dungeon:forever:deadmines:Alliance", name="The Deadmines (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1436, faction="Alliance", minlevel=14, maxlevel=22, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Speak with Shoni|QID|2041|M|69.2,50.6|Z|1455; Ironforge|FACTION|Alliance|LVL|15|N|From Gnoarn. No exact spot on the wiki. Gnoarn is a gnome quest giver located in Tinker Town in Ironforge. (location: cmangos/classic-db spawn of npc 6569)|
T Speak with Shoni|QID|2041|M|62.6,34.1|Z|1453; Stormwind City|FACTION|Alliance|LVL|15|N|To Shoni the Shilent. No exact spot on the wiki. Shoni the Shilent is a gnome quest giver located in the Dwarven District in Stormwind City. (location: cmangos/classic-db spawn of npc 6579)|
A The Defias Brotherhood|QID|65|M|56.2,47.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|From Gryan Stoutmantle.|
C The Defias Brotherhood|QID|65|FACTION|Alliance|LVL|14|N|Gryan Stoutmantle wants you to talk to Wiley in Lakeshire. No exact spot on the wiki. Travel to Lakeshire in the Redridge Mountains, east of Elwynn, and find out what you can.|
T The Defias Brotherhood|QID|65|M|21.4,45.3|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|14|N|To Wiley the Black. No exact spot on the wiki. Wiley the Black is a human quest giver located in the Lakeshire Inn in the Redridge Mountains. (location: cmangos/classic-db spawn of npc 266)|
A The Defias Brotherhood|QID|132|PRE|65|M|21.4,45.3|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|14|N|From Wiley the Black. No exact spot on the wiki. Wiley the Black is a human quest giver located in the Lakeshire Inn in the Redridge Mountains. (location: cmangos/classic-db spawn of npc 266)|
T The Defias Brotherhood|QID|132|M|56.2,47.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|To Gryan Stoutmantle.|
A The Defias Brotherhood|QID|135|PRE|132|M|56.2,47.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|From Gryan Stoutmantle.|
T The Defias Brotherhood|QID|135|M|78.3,70.7|Z|1453; Stormwind City|FACTION|Alliance|LVL|14|N|To Master Mathias Shaw. (location: wiki revision 4273916) (location: server spawn data and community quest database agree)|
A The Defias Brotherhood|QID|141|PRE|135|M|78.3,70.7|Z|1453; Stormwind City|FACTION|Alliance|LVL|14|N|From Master Mathias Shaw. (location: wiki revision 4273916) (location: server spawn data and community quest database agree)|
T The Defias Brotherhood|QID|141|M|56.2,47.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|To Gryan Stoutmantle.|
A The Defias Brotherhood|QID|142|PRE|141|M|56.2,47.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|From Gryan Stoutmantle.|
C The Defias Brotherhood|QID|142|QO|1|M|44.4,69.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|A Mysterious Message|
T The Defias Brotherhood|QID|142|M|56.2,47.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|To Gryan Stoutmantle.|
A The Defias Brotherhood|QID|155|PRE|142|M|55.7,47.5|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|From The Defias Traitor. No exact spot on the wiki. The Defias Traitor is a human quest giver found in front of the scout tower at Sentinel Hill in Westfall. (location: cmangos/classic-db spawn of npc 467)|
C The Defias Brotherhood|QID|155|QO|1|M|42.5,71.5|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|Escort The Defias Traitor to discover where VanCleef is hiding No coordinates on the wiki; the quest is in Westfall. (location: community quest database spawn of quest area 155)|
C The Defias Brotherhood|QID|155|QO|2|M|42.5,71.5|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|Suggested Players [2] No coordinates on the wiki; the quest is in Westfall. (location: community quest database spawn of quest area 155)|
T The Defias Brotherhood|QID|155|M|56.2,47.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|To Gryan Stoutmantle.|
A Red Silk Bandanas|QID|214|PRE|155|M|56.6,47.4|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|From Scout Riell.|
A Collecting Memories|QID|168|M|70.3,40.8|Z|1453; Stormwind City|FACTION|Alliance|LVL|14|N|From Wilder Thistlenettle. (location: wiki revision 218657) (location: server spawn data and community quest database agree)|
A Oh Brother. . .|QID|167|M|70.3,40.8|Z|1453; Stormwind City|FACTION|Alliance|LVL|15|N|From Wilder Thistlenettle. (location: wiki revision 218657) (location: server spawn data and community quest database agree)|
A Underground Assault|QID|2040|PRE|2041|M|62.6,34.1|Z|1453; Stormwind City|FACTION|Alliance|LVL|15|N|From Shoni the Shilent. No exact spot on the wiki. Shoni the Shilent is a gnome quest giver located in the Dwarven District in Stormwind City. (location: cmangos/classic-db spawn of npc 6579)|
A The Defias Brotherhood|QID|166|PRE|155|M|56.2,47.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|From Gryan Stoutmantle.|
D Enter The Deadmines|M|38.2,77.5|Z|1436; Westfall|N|The entrance to The Deadmines (Moonbrook, Westfall). (location: Blizzard Map table, where a ghost returns to the instance)|
C Red Silk Bandanas|QID|214|QO|1|M|42.8,76.5|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|Red Silk Bandana (10). No exact spot on the wiki. Gather 10 Red Silk Bandana from Defias in The Deadmines. (location: community quest database spawn of npc 824, drops item 915)|
C Collecting Memories|QID|168|QO|1|L|1894 4|M|41.6,81.7|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|Miners' Union Card (4). No exact spot on the wiki. The mobs for this quest can be found in the "undead" section of the Deadmines, just outside the entrance to the instance proper. (location: community quest database spawn of npc 623, drops item 1894)|
C Oh Brother. . .|QID|167|QO|1|M|42.2,82.6|Z|1436; Westfall|FACTION|Alliance|LVL|15|N|Thistlenettle's Badge. No exact spot on the wiki. The mob for this quest can be found in the "undead" section of the Deadmines, just outside the entrance to the instance proper. (location: community quest database spawn of npc 626, drops item 1875)|
C Underground Assault|QID|2040|QO|1|M|38.2,77.5|Z|1436; Westfall|FACTION|Alliance|LVL|15|N|Gnoam Sprecklesprocket. No exact spot on the wiki. Comes from Sneed's Shredder. Sneed's Shredder is an elite shredder found in the Deadmines. Inside The Deadmines; the point is the entrance.|
C The Defias Brotherhood|QID|166|QO|1|M|38.2,77.5|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|Head of VanCleef. Inside The Deadmines; the point is the entrance.|
T Red Silk Bandanas|QID|214|M|56.6,47.4|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|To Scout Riell.|
T Collecting Memories|QID|168|M|70.3,40.8|Z|1453; Stormwind City|FACTION|Alliance|LVL|14|N|To Wilder Thistlenettle. (location: wiki revision 218657) (location: server spawn data and community quest database agree)|
T Oh Brother. . .|QID|167|M|70.3,40.8|Z|1453; Stormwind City|FACTION|Alliance|LVL|15|N|To Wilder Thistlenettle. (location: wiki revision 218657) (location: server spawn data and community quest database agree)|
T Underground Assault|QID|2040|M|62.6,34.1|Z|1453; Stormwind City|FACTION|Alliance|LVL|15|N|To Shoni the Shilent. No exact spot on the wiki. Shoni the Shilent is a gnome quest giver located in the Dwarven District in Stormwind City. (location: cmangos/classic-db spawn of npc 6579)|
T The Defias Brotherhood|QID|166|M|56.2,47.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|To Gryan Stoutmantle.|
]==] })
R({ id="dungeon:forever:shadowfang-keep:Horde", name="Shadowfang Keep (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1421, faction="Horde", minlevel=16, maxlevel=27, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Deathstalkers in Shadowfang|QID|1098|M|43.0,41.0|Z|1421; Silverpine Forest|FACTION|Horde|LVL|18|N|From High Executor Hadrec.|
A The Book of Ur|QID|1013|M|53.7,54.4|Z|1458; Undercity|FACTION|Horde|LVL|16|N|From Keeper Bel'dugur.|
A Arugal Must Die|QID|1014|M|44.0,40.0|Z|1421; Silverpine Forest|FACTION|Horde|LVL|18|N|From Dalar Dawnweaver.|
D Enter Shadowfang Keep|M|45.0,68.0|Z|1421; Silverpine Forest|N|The entrance to Shadowfang Keep (Silverpine Forest). (location: Warcraft Wiki, Shadowfang Keep (Classic))|
C The Book of Ur|QID|1013|QO|1|M|45.0,68.0|Z|1421; Silverpine Forest|FACTION|Horde|LVL|16|N|The Book of Ur|
C Arugal Must Die|QID|1014|QO|1|M|45.0,68.0|Z|1421; Silverpine Forest|FACTION|Horde|LVL|18|N|Head of Arugal|
T Deathstalkers in Shadowfang|QID|1098|M|44.2,66.2|Z|1421; Silverpine Forest|FACTION|Horde|LVL|18|N|To Deathstalker Vincent. (location: Blizzard map data for Shadowfang Keep; Deathstalker Vincent's own page has no point)|
T The Book of Ur|QID|1013|M|53.7,54.4|Z|1458; Undercity|FACTION|Horde|LVL|16|N|To Keeper Bel'dugur.|
T Arugal Must Die|QID|1014|M|44.0,40.0|Z|1421; Silverpine Forest|FACTION|Horde|LVL|18|N|To Dalar Dawnweaver.|
]==] })
R({ id="dungeon:forever:stormwind-stockade:Alliance", name="Stormwind Stockade (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1453, faction="Alliance", minlevel=16, maxlevel=29, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A The Unsent Letter|QID|373|U|2874|M|57.7,47.9|Z|1453; Stormwind City|FACTION|Alliance|LVL|16|N|Starts from the item An Unsent Letter. No coordinates on the wiki; the quest is in Stormwind City. (location: community database start of quest 373)|
T The Unsent Letter|QID|373|M|57.7,47.9|Z|1453; Stormwind City|FACTION|Alliance|LVL|16|N|To Baros Alexston. (location: server spawn data and community quest database agree)|
A Bazil Thredd|QID|389|PRE|373|M|57.7,47.9|Z|1453; Stormwind City|FACTION|Alliance|LVL|16|N|From Baros Alexston. (location: server spawn data and community quest database agree)|
T Bazil Thredd|QID|389|M|51.5,69.4|Z|1453; Stormwind City|FACTION|Alliance|LVL|16|N|To Warden Thelwater. No exact spot on the wiki. Speak with Warden Thelwater in the Stockade. (location: cmangos/classic-db spawn of npc 1719)|
A The Dark Iron War|QID|303|M|46.4,16.1|Z|1437; Wetlands|FACTION|Alliance|LVL|25|N|From Motley Garmason. (location: the wiki's Dun Modr page; Motley Garmason's own page has no point)|
C The Dark Iron War|QID|303|QO|1|T|Dark Iron Dwarf (mob)|M|48.9,17.4|Z|1437; Wetlands|FACTION|Alliance|LVL|25|N|Dark Iron Dwarf slain (10) No coordinates on the wiki; the quest is in Wetlands. (location: cmangos/classic-db spawn of npc 1051)|
C The Dark Iron War|QID|303|QO|2|T|Dark Iron Tunneler|M|47.1,17.9|Z|1437; Wetlands|FACTION|Alliance|LVL|25|N|Dark Iron Tunneler slain (5) No coordinates on the wiki; the quest is in Wetlands. (location: cmangos/classic-db spawn of npc 1053)|
C The Dark Iron War|QID|303|QO|3|T|Dark Iron Saboteur|M|46.4,16.1|Z|1437; Wetlands|FACTION|Alliance|LVL|25|N|Dark Iron Saboteur slain (5) (location: the wiki's Dun Modr page; Dark Iron Saboteur's own page has no point)|
C The Dark Iron War|QID|303|QO|4|T|Dark Iron Demolitionist|M|46.4,16.1|Z|1437; Wetlands|FACTION|Alliance|LVL|25|N|Dark Iron Demolitionist slain (5) (location: the wiki's Dun Modr page; Dark Iron Demolitionist's own page has no point)|
T The Dark Iron War|QID|303|M|46.4,16.1|Z|1437; Wetlands|FACTION|Alliance|LVL|25|N|To Motley Garmason. (location: the wiki's Dun Modr page; Motley Garmason's own page has no point)|
A What Comes Around...|QID|386|M|20.9,47.0|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|22|N|From Guard Berton.|
A Crime and Punishment|QID|377|M|71.9,47.8|Z|1431; Duskwood|FACTION|Alliance|LVL|22|N|From Councilman Millstipe. No exact spot on the wiki. Councilman Millstipe is a human located in Darkshire's town hall in Duskwood. (location: cmangos/classic-db spawn of npc 270)|
A Quell The Uprising|QID|387|M|51.5,69.4|Z|1453; Stormwind City|FACTION|Alliance|LVL|22|N|From Warden Thelwater. No coordinates on the wiki; the quest is in Stormwind City. (location: cmangos/classic-db spawn of npc 1719)|
A The Color of Blood|QID|388|M|76.5,63.6|Z|1453; Stormwind City|FACTION|Alliance|LVL|22|N|From Nikova Raskol. No exact spot on the wiki. Nikova Raskol is a human located in Old Town in Stormwind City. (location: cmangos/classic-db spawn of npc 1721)|
A The Fury Runs Deep|QID|378|PRE|303|M|46.4,16.1|Z|1437; Wetlands|FACTION|Alliance|LVL|25|N|From Motley Garmason. (location: the wiki's Dun Modr page; Motley Garmason's own page has no point)|
A The Stockade Riots|QID|391|PRE|389|M|51.5,69.4|Z|1453; Stormwind City|FACTION|Alliance|LVL|16|N|From Warden Thelwater. No coordinates on the wiki; the quest is in Stormwind City. (location: cmangos/classic-db spawn of npc 1719)|
D Enter Stormwind Stockade|M|50.4,66.2|Z|1453; Stormwind City|N|The entrance to Stormwind Stockade (Canals, Stormwind City). (location: Blizzard Map table, where a ghost returns to the instance)|
C What Comes Around...|QID|386|QO|1|M|50.4,66.2|Z|1453; Stormwind City|FACTION|Alliance|LVL|22|N|Head of Targorr. No exact spot on the wiki. Comes from Targorr the Dread. The wiki lists Targorr the Dread at Stormwind Stockade. Inside Stormwind Stockade; the point is the entrance.|
C Crime and Punishment|QID|377|QO|1|M|50.4,66.2|Z|1453; Stormwind City|FACTION|Alliance|LVL|22|N|Hand of Dextren Ward. Inside Stormwind Stockade; the point is the entrance.|
C Quell The Uprising|QID|387|QO|1|M|50.4,66.2|Z|1453; Stormwind City|T|Defias Prisoner|FACTION|Alliance|LVL|22|N|Defias Prisoner slain (10). No exact spot on the wiki. The wiki lists Defias Prisoner at Stormwind Stockade. Inside Stormwind Stockade; the point is the entrance.|
C Quell The Uprising|QID|387|QO|2|M|50.4,66.2|Z|1453; Stormwind City|T|Defias Convict|FACTION|Alliance|LVL|22|N|Defias Convict slain (8). No exact spot on the wiki. The wiki lists Defias Convict at Stormwind Stockade. Inside Stormwind Stockade; the point is the entrance.|
C Quell The Uprising|QID|387|QO|3|M|50.4,66.2|Z|1453; Stormwind City|T|Defias Insurgent|FACTION|Alliance|LVL|22|N|Defias Insurgent slain (8). No exact spot on the wiki. The wiki lists Defias Insurgent at Stormwind Stockades. Inside Stormwind Stockade; the point is the entrance.|
C The Color of Blood|QID|388|QO|1|M|50.4,66.2|Z|1453; Stormwind City|L|2909 10|FACTION|Alliance|LVL|22|N|Red Wool Bandana (10). No exact spot on the wiki. Comes from Defias Captive. The wiki lists Defias Captive at Stormwind Stockade. Inside Stormwind Stockade; the point is the entrance.|
C The Fury Runs Deep|QID|378|QO|1|M|50.4,66.2|Z|1453; Stormwind City|FACTION|Alliance|LVL|25|N|Head of Deepfury. No exact spot on the wiki. Comes from Kam Deepfury. The wiki lists Kam Deepfury at Stormwind Stockade. Inside Stormwind Stockade; the point is the entrance.|
C The Stockade Riots|QID|391|QO|1|M|50.4,66.2|Z|1453; Stormwind City|FACTION|Alliance|LVL|16|N|Head of Bazil Thredd. No exact spot on the wiki. Comes from Bazil Thredd. The wiki lists Bazil Thredd at Stormwind Stockade. Inside Stormwind Stockade; the point is the entrance.|
T What Comes Around...|QID|386|M|20.9,47.0|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|22|N|To Guard Berton.|
T Crime and Punishment|QID|377|M|71.9,47.8|Z|1431; Duskwood|FACTION|Alliance|LVL|22|N|To Councilman Millstipe. No exact spot on the wiki. Councilman Millstipe is a human located in Darkshire's town hall in Duskwood. (location: cmangos/classic-db spawn of npc 270)|
T Quell The Uprising|QID|387|M|51.5,69.4|Z|1453; Stormwind City|FACTION|Alliance|LVL|22|N|To Warden Thelwater. No exact spot on the wiki. Warden Thelwater of Stormwind wants you to kill 10 Defias Prisoners, 8 Defias Convicts, and 8 Defias Insurgents in The Stockade. (location: cmangos/classic-db spawn of npc 1719)|
T The Color of Blood|QID|388|M|76.5,63.6|Z|1453; Stormwind City|FACTION|Alliance|LVL|22|N|To Nikova Raskol. No exact spot on the wiki. Nikova Raskol is a human located in Old Town in Stormwind City. (location: cmangos/classic-db spawn of npc 1721)|
T The Fury Runs Deep|QID|378|M|46.4,16.1|Z|1437; Wetlands|FACTION|Alliance|LVL|25|N|To Motley Garmason. (location: the wiki's Dun Modr page; Motley Garmason's own page has no point)|
T The Stockade Riots|QID|391|M|51.5,69.4|Z|1453; Stormwind City|FACTION|Alliance|LVL|16|N|To Warden Thelwater. No coordinates on the wiki; the quest is in Stormwind City. (location: cmangos/classic-db spawn of npc 1719)|
A The Curious Visitor|QID|392|PRE|391|M|51.5,69.4|Z|1453; Stormwind City|FACTION|Alliance|LVL|16|N|From Warden Thelwater. No coordinates on the wiki; the quest is in Stormwind City. (location: cmangos/classic-db spawn of npc 1719)|
T The Curious Visitor|QID|392|M|57.7,47.9|Z|1453; Stormwind City|FACTION|Alliance|LVL|16|N|To Baros Alexston. (location: server spawn data and community quest database agree)|
]==] })
R({ id="dungeon:forever:blackfathom-deeps:Horde", name="Blackfathom Deeps (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1440, faction="Horde", minlevel=17, maxlevel=30, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Allegiance to the Old Gods|QID|6564|U|16790|M|13.6,12.1|Z|1440; Ashenvale|FACTION|Horde|LVL|19|N|Starts from the item Damp Note. No exact spot on the wiki. Comes from Blackfathom Tide Priestess. Blackfathom Tide Priestesses are naga found in the tunnels leading to the entrance of Blackfathom Deeps. (location: community quest database spawn of npc 4802, drops item 16790)|
T Allegiance to the Old Gods|QID|6564|M|11.6,34.3|Z|1440; Ashenvale|FACTION|Horde|LVL|19|N|To Je'neu Sancrea. No exact spot on the wiki. The wiki lists Je'neu Sancrea at Drowned Sacellum, Blackfathom Deeps. (location: cmangos/classic-db spawn of npc 12736)|
A Stonetalon Standstill|QID|25|M|74.0,60.6|Z|1440; Ashenvale|LVL|23|N|From Mastok Wrilehiss.|
C Stonetalon Standstill|QID|25|QO|1|M|49.4,69.8|Z|1440; Ashenvale|LVL|23|N|Befouled Water Elemental slain (12). No exact spot on the wiki. Dispatch 12 Befouled Water Elementals at Mystral Lake, due east of the Talondeep Path and southwest of Splintertree Post. (location: cmangos/classic-db spawn of npc 3917)|
C Stonetalon Standstill|QID|25|QO|2|T|Tideress|M|48.4,69.6|Z|1440; Ashenvale|LVL|23|N|Tideress slain|
C Stonetalon Standstill|QID|25|QO|3|M|49.4,69.8|Z|1440; Ashenvale|LVL|23|N|Explore Zone. No exact spot on the wiki. Dispatch 12 Befouled Water Elementals at Mystral Lake, due east of the Talondeep Path and southwest of Splintertree Post. (location: cmangos/classic-db spawn of npc 3917)|
C Stonetalon Standstill|QID|25|QO|4|M|49.4,69.8|Z|1440; Ashenvale|LVL|23|N|Scout the gazebo on Mystral Lake that overlooks the nearby Alliance outpost. No exact spot on the wiki. Dispatch 12 Befouled Water Elementals at Mystral Lake, due east of the Talondeep Path and southwest of Splintertree Post. (location: cmangos/classic-db spawn of npc 3917)|
T Stonetalon Standstill|QID|25|M|74.0,60.6|Z|1440; Ashenvale|LVL|23|N|To Mastok Wrilehiss.|
A The Befouled Element|QID|1918|PRE|25|U|16408|M|48.4,69.6|Z|1440; Ashenvale|FACTION|Horde|N|From Befouled Water Globe; the item Befouled Water Globe starts it too. (point: the wiki's Tideress page)|
T The Befouled Element|QID|1918|M|74.0,60.6|Z|1440; Ashenvale|FACTION|Horde|N|To Mastok Wrilehiss.|
A Je'neu of the Earthen Ring|QID|824|PRE|1918|M|74.0,60.6|Z|1440; Ashenvale|FACTION|Horde|N|From Mastok Wrilehiss.|
A Trouble in the Deeps|QID|6562|M|47.0,64.0|Z|1442; Stonetalon Mountains|FACTION|Horde|LVL|17|N|From Tsunaman. (location: wiki revision 4625616)|
A The Orb of Soran'ruk|QID|1740|M|49.0,57.0|Z|1413; The Barrens|C|Warlock|LVL|20|N|From Doan Karhan. (location: wiki revision 2116748)|
A Allegiance to the Old Gods|QID|6565|PRE|6564|M|11.6,34.3|Z|1440; Ashenvale|FACTION|Horde|LVL|20|N|From Je'neu Sancrea. No exact spot on the wiki. The wiki lists Je'neu Sancrea at Drowned Sacellum, Blackfathom Deeps. (location: cmangos/classic-db spawn of npc 12736)|
A Amongst the Ruins|QID|6921|M|11.6,34.3|Z|1440; Ashenvale|FACTION|Horde|LVL|21|N|From Je'neu Sancrea. No exact spot on the wiki. The wiki lists Je'neu Sancrea at Drowned Sacellum, Blackfathom Deeps. (location: cmangos/classic-db spawn of npc 12736)|
A Baron Aquanis|QID|6922|U|16782|Z|1440; Ashenvale|FACTION|Horde|LVL|21|N|Starts from the item Strange Water Globe. No exact spot on the wiki. Comes from Baron Aquanis. Baron Aquanis is a water elemental found in the Moonshrine Ruins of Blackfathom Deeps.|
D Enter Blackfathom Deeps|M|16.5,11.0|Z|1440; Ashenvale|N|The entrance to Blackfathom Deeps (The Zoram Strand, Ashenvale). (location: Blizzard Map table, where a ghost returns to the instance)|
T Trouble in the Deeps|QID|6562|M|11.6,34.3|Z|1440; Ashenvale|FACTION|Horde|LVL|17|N|To Je'neu Sancrea. No exact spot on the wiki. The wiki lists Je'neu Sancrea at Drowned Sacellum, Blackfathom Deeps. (location: cmangos/classic-db spawn of npc 12736)|
A The Essence of Aku'Mai|QID|6563|PRE|6562|M|11.6,34.3|Z|1440; Ashenvale|FACTION|Horde|LVL|17|N|From Je'neu Sancrea. No exact spot on the wiki. The wiki lists Je'neu Sancrea at Drowned Sacellum, Blackfathom Deeps. (location: cmangos/classic-db spawn of npc 12736)|
C The Essence of Aku'Mai|QID|6563|QO|1|M|16.5,11.0|Z|1440; Ashenvale|L|16784 20|FACTION|Horde|LVL|17|N|Sapphire of Aku'Mai (20). No exact spot on the wiki. The Sapphire of Aku'Mai is located in Blackfathom Deeps. Inside Blackfathom Deeps; the point is the entrance.|
C The Orb of Soran'ruk|QID|1740|QO|1|M|16.5,11.0|Z|1440; Ashenvale|L|6914 3|C|Warlock|LVL|20|N|Soran'ruk Fragment (3). No exact spot on the wiki. Comes from Twilight Acolyte. Twilight Acolytes are members of the Twilight's Hammer cult found in the Moonshrine Ruins in Blackfathom Deeps. Inside Blackfathom Deeps; the point is the entrance.|
C The Orb of Soran'ruk|QID|1740|QO|2|M|45.0,68.0|Z|1421; Silverpine Forest|C|Warlock|LVL|20|N|Large Soran'ruk Fragment|
C Allegiance to the Old Gods|QID|6565|QO|1|M|16.5,11.0|Z|1440; Ashenvale|T|Lorgus Jett|FACTION|Horde|LVL|20|N|Lorgus Jett slain. No exact spot on the wiki. The wiki lists Lorgus Jett at Moonshrine Ruins, Blackfathom Deeps. Inside Blackfathom Deeps; the point is the entrance.|
A Blackfathom Villainy|QID|6561|FACTION|Horde|M|16.5,11.0|Z|1440; Ashenvale|LVL|18|N|From Argent Guard Thaelrid. Inside Blackfathom Deeps; the point is the entrance.|
C Blackfathom Villainy|QID|6561|QO|1|M|16.5,11.0|Z|1440; Ashenvale|FACTION|Horde|LVL|18|N|Head of Kelris. No exact spot on the wiki. Comes from Twilight Lord Kelris. Twilight Lord Kelris is an orc boss found in the Moonshrine Sanctum of Blackfathom Deeps. Inside Blackfathom Deeps; the point is the entrance.|
C Amongst the Ruins|QID|6921|QO|1|M|16.5,11.0|Z|1440; Ashenvale|FACTION|Horde|LVL|21|N|Fathom Core. Inside Blackfathom Deeps; the point is the entrance.|
T Je'neu of the Earthen Ring|QID|824|M|11.6,34.3|Z|1440; Ashenvale|FACTION|Horde|N|To Je'neu Sancrea. No exact spot on the wiki. The wiki lists Je'neu Sancrea at Drowned Sacellum, Blackfathom Deeps. (location: cmangos/classic-db spawn of npc 12736)|
T The Orb of Soran'ruk|QID|1740|M|49.0,57.0|Z|1413; The Barrens|C|Warlock|LVL|20|N|To Doan Karhan. (location: wiki revision 2116748)|
T Allegiance to the Old Gods|QID|6565|M|11.6,34.3|Z|1440; Ashenvale|FACTION|Horde|LVL|20|N|To Je'neu Sancrea. No exact spot on the wiki. The wiki lists Je'neu Sancrea at Drowned Sacellum, Blackfathom Deeps. (location: cmangos/classic-db spawn of npc 12736)|
T Amongst the Ruins|QID|6921|M|11.6,34.3|Z|1440; Ashenvale|FACTION|Horde|LVL|21|N|To Je'neu Sancrea. No exact spot on the wiki. The wiki lists Je'neu Sancrea at Drowned Sacellum, Blackfathom Deeps. (location: cmangos/classic-db spawn of npc 12736)|
T Baron Aquanis|QID|6922|M|11.6,34.3|Z|1440; Ashenvale|FACTION|Horde|LVL|21|N|To Je'neu Sancrea. No exact spot on the wiki. The wiki lists Je'neu Sancrea at Drowned Sacellum, Blackfathom Deeps. (location: cmangos/classic-db spawn of npc 12736)|
T The Essence of Aku'Mai|QID|6563|M|11.6,34.3|Z|1440; Ashenvale|FACTION|Horde|LVL|17|N|To Je'neu Sancrea. No exact spot on the wiki. The wiki lists Je'neu Sancrea at Drowned Sacellum, Blackfathom Deeps. (location: cmangos/classic-db spawn of npc 12736)|
T Blackfathom Villainy|QID|6561|M|71.0,34.2|Z|1456; Thunder Bluff|FACTION|Horde|LVL|18|N|To Bashana Runetotem.|
]==] })
R({ id="dungeon:forever:blackfathom-deeps:Alliance", name="Blackfathom Deeps (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1440, faction="Alliance", minlevel=18, maxlevel=27, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A The Powers Below|QID|968|U|5352|M|39.0,86.2|Z|1439; Darkshore|FACTION|Alliance|LVL|14|N|Starts from the item Book: The Powers Below. No coordinates on the wiki; the quest is in Darkshore. (location: community quest database spawn of npc 2339, drops item 5352)|
T The Powers Below|QID|968|M|50.8,5.6|Z|1455; Ironforge|FACTION|Alliance|LVL|14|N|To Gerrig Bonegrip.|
A The Corruption Abroad|QID|3765|M|36.2,67.6|Z|1453; Stormwind City|FACTION|Alliance|LVL|18|N|From Argos Nightwhisper. No exact spot on the wiki. The wiki lists Argos Nightwhisper at Park. (location: cmangos/classic-db spawn of npc 4984)|
T The Corruption Abroad|QID|3765|M|38.0,43.0|Z|1439; Darkshore|FACTION|Alliance|LVL|18|N|To Gershala Nightwhisper. (location: wiki revision 2432993)|
A Knowledge in the Deeps|QID|971|PRE|968|M|50.0,5.5|Z|1455; Ironforge|FACTION|Alliance|LVL|19|N|From Gerrig Bonegrip.|
A In Search of Thaelrid|QID|1198|M|55.4,25.0|Z|1457; Darnassus|FACTION|Alliance|LVL|18|N|From Dawnwatcher Shaedlass. No exact spot on the wiki. Dawnwatcher Shaedlass is a night elf located in the Craftsmen's Terrace in Darnassus. (location: cmangos/classic-db spawn of npc 4786)|
A Researching the Corruption|QID|1275|PRE|3765|M|38.0,43.0|Z|1439; Darkshore|FACTION|Alliance|LVL|18|N|From Gershala Nightwhisper.|
A Twilight Falls|QID|1199|M|55.2,24.0|Z|1457; Darnassus|FACTION|Alliance|LVL|20|N|From Argent Guard Manados. No exact spot on the wiki. Argent Guard Manados is a night elf quest giver located in the Craftsmen's Terrace in Darnassus. (location: cmangos/classic-db spawn of npc 4784)|
A The Orb of Soran'ruk|QID|1740|M|49.0,57.0|Z|1413; The Barrens|C|Warlock|LVL|20|N|From Doan Karhan. (location: wiki revision 2116748)|
D Enter Blackfathom Deeps|M|16.5,11.0|Z|1440; Ashenvale|N|The entrance to Blackfathom Deeps (The Zoram Strand, Ashenvale). (location: Blizzard Map table, where a ghost returns to the instance)|
C Knowledge in the Deeps|QID|971|QO|1|M|16.5,11.0|Z|1440; Ashenvale|FACTION|Alliance|LVL|19|N|Lorgalis Manuscript. No exact spot on the wiki. Comes from Pitted Iron Chest. The Pitted Iron Chest is located at the bottom of the Pool of Ask'ar in Blackfathom Deeps. Inside Blackfathom Deeps; the point is the entrance.|
T In Search of Thaelrid|QID|1198|FACTION|Alliance|M|16.5,11.0|Z|1440; Ashenvale|LVL|18|N|To Argent Guard Thaelrid. No exact spot on the wiki. Seek out Argent Guard Thaelrid in Blackfathom Deeps. Inside Blackfathom Deeps; the point is the entrance.|
C Researching the Corruption|QID|1275|QO|1|L|5952 8|M|13.5,12.2|Z|1440; Ashenvale|FACTION|Alliance|LVL|18|N|Corrupted Brain Stem (8). No exact spot on the wiki. Comes from Blackfathom Oracle. Blackfathom Oracles are naga found in the tunnels leading to the entrance of Blackfathom Deeps in Ashenvale. (location: community quest database spawn of npc 4788, drops item 5952)|
C Twilight Falls|QID|1199|QO|1|M|16.5,11.0|Z|1440; Ashenvale|L|5879 10|FACTION|Alliance|LVL|20|N|Twilight Pendant (10). No exact spot on the wiki. Comes from Twilight Acolyte. Twilight Acolytes are members of the Twilight's Hammer cult found in the Moonshrine Ruins in Blackfathom Deeps. Inside Blackfathom Deeps; the point is the entrance.|
C The Orb of Soran'ruk|QID|1740|QO|1|M|16.5,11.0|Z|1440; Ashenvale|L|6914 3|C|Warlock|LVL|20|N|Soran'ruk Fragment (3). No exact spot on the wiki. Comes from Twilight Acolyte. Twilight Acolytes are members of the Twilight's Hammer cult found in the Moonshrine Ruins in Blackfathom Deeps. Inside Blackfathom Deeps; the point is the entrance.|
C The Orb of Soran'ruk|QID|1740|QO|2|M|45.0,68.0|Z|1421; Silverpine Forest|C|Warlock|LVL|20|N|Large Soran'ruk Fragment|
A Blackfathom Villainy|QID|1200|PRE|1198|M|16.5,11.0|Z|1440; Ashenvale|FACTION|Alliance|LVL|18|N|From Argent Guard Thaelrid. Inside Blackfathom Deeps; the point is the entrance.|
C Blackfathom Villainy|QID|1200|QO|1|M|16.5,11.0|Z|1440; Ashenvale|FACTION|Alliance|LVL|18|N|Head of Kelris. No exact spot on the wiki. Comes from Twilight Lord Kelris. Twilight Lord Kelris is an orc boss found in the Moonshrine Sanctum of Blackfathom Deeps. Inside Blackfathom Deeps; the point is the entrance.|
T Knowledge in the Deeps|QID|971|M|50.0,5.5|Z|1455; Ironforge|FACTION|Alliance|LVL|19|N|To Gerrig Bonegrip.|
T Researching the Corruption|QID|1275|M|38.0,43.0|Z|1439; Darkshore|FACTION|Alliance|LVL|18|N|To Gershala Nightwhisper.|
T Twilight Falls|QID|1199|M|55.2,24.0|Z|1457; Darnassus|FACTION|Alliance|LVL|20|N|To Argent Guard Manados. No exact spot on the wiki. Argent Guard Manados is a night elf quest giver located in the Craftsmen's Terrace in Darnassus. (location: cmangos/classic-db spawn of npc 4784)|
T The Orb of Soran'ruk|QID|1740|M|49.0,57.0|Z|1413; The Barrens|C|Warlock|LVL|20|N|To Doan Karhan. (location: wiki revision 2116748)|
T Blackfathom Villainy|QID|1200|M|56.2,24.4|Z|1457; Darnassus|FACTION|Alliance|LVL|18|N|To Dawnwatcher Selgorm. No exact spot on the wiki. Dawnwatcher Selgorm is a human located in the Craftsmen's Terrace in Darnassus. (location: cmangos/classic-db spawn of npc 4783)|
]==] })
R({ id="dungeon:forever:razorfen-kraul:Alliance", name="Razorfen Kraul (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1441, faction="Alliance", minlevel=20, maxlevel=30, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Lonebrow's Journal|QID|1100|U|5791|M|30.8,24.4|Z|1441; Thousand Needles|FACTION|Alliance|LVL|23|N|From Henrig Lonebrow's Journal; the item Henrig Lonebrow's Journal starts it too. (point: the wiki's Henrig Lonebrow's Journal page)|
C Lonebrow's Journal|QID|1100|FACTION|Alliance|LVL|23|N|Read Henrig Lonebrow's Journal. No exact spot on the wiki. Head west along the main road in Thousand Needles. Henrig Lonebrow's Journal can be found near the Great Lift in Thousand Needles.|
T Lonebrow's Journal|QID|1100|M|89.6,46.6|Z|1444; Feralas|FACTION|Alliance|LVL|23|N|To Falfindel Waywarder. (location: server spawn data and community quest database agree)|
A Blueleaf Tubers|QID|1221|M|62.4,37.6|Z|1413; The Barrens|LVL|20|N|From Mebok Mizzyrix. (location: wiki revision 5219429)|
A The Crone of the Kraul|QID|1101|PRE|1100|M|89.6,46.6|Z|1444; Feralas|FACTION|Alliance|LVL|23|N|From Falfindel Waywarder. (location: server spawn data and community quest database agree)|
A Mortality Wanes|QID|1142|M|69.4,67.6|Z|1457; Darnassus|FACTION|Alliance|LVL|25|N|From Heralath Fallowbrook. No exact spot on the wiki. Heralath Fallowbrook is a night elf quest giver located in Razorfen Kraul. (location: community database start of quest 1142)|
D Enter Razorfen Kraul|M|27.9,16.8|Z|1441; Thousand Needles|N|The entrance to Razorfen Kraul (Southern Barrens). (location: Blizzard Map table, where a ghost returns to the instance)|
C Blueleaf Tubers|QID|1221|QO|1|L|5876 6|M|62.3,37.6|Z|1413; The Barrens|LVL|20|N|Blueleaf Tuber (6). No exact spot on the wiki. Blueleaf Tuber can be discovered by using a Snufflenose Command Stick while a Snufflenose Gopher is summoned inside Razorfen Kraul. (location: community quest database spawn of object 21277, drops item 5880)|
C Blueleaf Tubers|QID|1221|QO|2|M|62.4,37.6|Z|1413; The Barrens|LVL|20|N|Crate With Holes|
C Blueleaf Tubers|QID|1221|QO|3|M|62.0,37.0|Z|1413; The Barrens|LVL|20|N|Snufflenose Owner's Manual|
C Blueleaf Tubers|QID|1221|QO|4|M|62.4,37.6|Z|1413; The Barrens|LVL|20|N|Snufflenose Command Stick|
C The Crone of the Kraul|QID|1101|QO|1|M|27.9,16.8|Z|1441; Thousand Needles|FACTION|Alliance|LVL|23|N|Razorflank's Medallion. No exact spot on the wiki. Comes from Charlga Razorflank. Charlga Razorflank is a quilboar boss found in Razorfen Kraul. Inside Razorfen Kraul; the point is the entrance.|
C Mortality Wanes|QID|1142|QO|1|M|27.9,16.8|Z|1441; Thousand Needles|FACTION|Alliance|LVL|25|N|Treshala's Pendant. Inside Razorfen Kraul; the point is the entrance.|
T Blueleaf Tubers|QID|1221|M|62.4,37.6|Z|1413; The Barrens|LVL|20|N|To Mebok Mizzyrix. (location: wiki revision 5219429)|
T The Crone of the Kraul|QID|1101|M|89.6,46.6|Z|1444; Feralas|FACTION|Alliance|LVL|23|N|To Falfindel Waywarder. (location: server spawn data and community quest database agree)|
T Mortality Wanes|QID|1142|M|69.0,67.0;63.0,57.0|Z|1457; Darnassus|FACTION|Alliance|LVL|25|N|To Treshala Fallowbrook.|
]==] })
R({ id="dungeon:forever:razorfen-kraul:Horde", name="Razorfen Kraul (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1441, faction="Horde", minlevel=20, maxlevel=34, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Blueleaf Tubers|QID|1221|M|62.4,37.6|Z|1413; The Barrens|LVL|20|N|From Mebok Mizzyrix. (location: wiki revision 5219429)|
A Going, Going, Guano!|QID|1109|M|48.6,69.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|From Master Apothecary Faranell.|
A A Vengeful Fate|QID|1102|M|37.0,59.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|29|N|From Auld Stonespire. (location: wiki revision 4456031)|
D Enter Razorfen Kraul|M|27.9,16.8|Z|1441; Thousand Needles|N|The entrance to Razorfen Kraul (Southern Barrens). (location: Blizzard Map table, where a ghost returns to the instance)|
C Blueleaf Tubers|QID|1221|QO|1|L|5876 6|M|62.3,37.6|Z|1413; The Barrens|LVL|20|N|Blueleaf Tuber (6). No exact spot on the wiki. Blueleaf Tuber can be discovered by using a Snufflenose Command Stick while a Snufflenose Gopher is summoned inside Razorfen Kraul. (location: community quest database spawn of object 21277, drops item 5880)|
C Blueleaf Tubers|QID|1221|QO|2|M|62.4,37.6|Z|1413; The Barrens|LVL|20|N|Crate With Holes|
C Blueleaf Tubers|QID|1221|QO|3|M|62.0,37.0|Z|1413; The Barrens|LVL|20|N|Snufflenose Owner's Manual|
C Blueleaf Tubers|QID|1221|QO|4|M|62.4,37.6|Z|1413; The Barrens|LVL|20|N|Snufflenose Command Stick|
C Going, Going, Guano!|QID|1109|QO|1|M|27.9,16.8|Z|1441; Thousand Needles|FACTION|Horde|LVL|30|N|Kraul Guano. No exact spot on the wiki. Comes from Kraul Bat. Kraul Bats are bats located in Razorfen Kraul. Inside Razorfen Kraul; the point is the entrance.|
C A Vengeful Fate|QID|1102|QO|1|M|27.9,16.8|Z|1441; Thousand Needles|FACTION|Horde|LVL|29|N|Razorflank's Heart. No exact spot on the wiki. Comes from Charlga Razorflank. Charlga Razorflank is an elite quilboar boss found in Razorfen Kraul. Inside Razorfen Kraul; the point is the entrance.|
T Blueleaf Tubers|QID|1221|M|62.4,37.6|Z|1413; The Barrens|LVL|20|N|To Mebok Mizzyrix. (location: wiki revision 5219429)|
T Going, Going, Guano!|QID|1109|M|48.6,69.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|To Master Apothecary Faranell.|
T A Vengeful Fate|QID|1102|M|37.0,59.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|29|N|To Auld Stonespire. (location: wiki revision 4456031)|
A Hearts of Zeal|QID|1113|PRE|1109|M|48.6,69.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|From Master Apothecary Faranell.|
C Hearts of Zeal|QID|1113|QO|1|L|5805 20|Z|1458; Undercity|FACTION|Horde|LVL|30|N|Heart of Zeal (20). No exact spot on the wiki. In the northeastern peaks of Tirisfal Glades lies the Scarlet Monastery.|
T Hearts of Zeal|QID|1113|M|48.6,69.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|To Master Apothecary Faranell.|
]==] })
R({ id="dungeon:forever:gnomeregan:Alliance", name="Gnomeregan (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1426, faction="Alliance", minlevel=20, maxlevel=35, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Grime-Encrusted Ring|QID|2945|U|9326|M|24.2,38.2|Z|1426; Dun Morogh|N|Starts from the item Grime-Encrusted Ring. (location: Blizzard map data for Gnomeregan; Dark Iron Agent's own page has no point)|
A The Sparklematic 5200!|QID|2951|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
A The Sparklematic 5200!|QID|4601|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
A The Sparklematic 5200!|QID|4602|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
A Tinkmaster Overspark|QID|2923|M|51.6,48.6|Z|1453; Stormwind City|FACTION|Alliance|LVL|20|N|From Brother Sarno.|
A The Day After|QID|2927|M|69.2,50.6|Z|1455; Ironforge|FACTION|Alliance|LVL|20|N|From Gnoarn. No exact spot on the wiki. Gnoarn is a gnome quest giver located in Tinker Town in Ironforge. (location: cmangos/classic-db spawn of npc 6569)|
A Castpipe's Task|QID|2931|M|59.0,67.0|Z|1442; Stonetalon Mountains|FACTION|Alliance|LVL|25|N|From Gaxim Rustfizzle. (location: wiki revision 707876)|
A A Fine Mess|QID|2904|M|24.2,38.2|Z|1426; Dun Morogh|LVL|22|N|From Kernobee. (location: Blizzard map data for Gnomeregan; Kernobee's own page has no point)|
A Klockmort's Essentials|QID|2925|M|59.5,45.4|Z|1457; Darnassus|FACTION|Alliance|LVL|24|N|From Mathiel. No exact spot on the wiki. Mathiel is a night elf quest giver located in the Warrior's Terrace in Darnassus. (location: cmangos/classic-db spawn of npc 6142)|
A Gyrodrillmatic Excavationators|QID|2928|M|62.6,34.1|Z|1453; Stormwind City|FACTION|Alliance|LVL|20|N|From Shoni the Shilent. No exact spot on the wiki. Shoni the Shilent is a gnome quest giver located in the Dwarven District in Stormwind City. (location: cmangos/classic-db spawn of npc 6579)|
A The Grand Betrayal|QID|2929|M|69.0,49.0|Z|1455; Ironforge|FACTION|Alliance|LVL|25|N|From High Tinker Mekkatorque. (location: wiki revision 2314792)|
D Enter Gnomeregan|M|17.7,39.2|Z|1426; Dun Morogh|N|The entrance to Gnomeregan (Northwestern Dun Morogh). (location: Blizzard Map table, where a ghost returns to the instance)|
C Grime-Encrusted Ring|QID|2945|QO|1|M|24.2,38.2|Z|1426; Dun Morogh|N|Grime-Encrusted Ring (location: Blizzard map data for Gnomeregan; Dark Iron Agent's own page has no point)|
C Grime-Encrusted Ring|QID|2945|QO|2|M|17.7,39.2|Z|1426; Dun Morogh|N|3. Inside Gnomeregan; the point is the entrance.|
C The Sparklematic 5200!|QID|2951|QO|1|M|20.9,36.0|Z|1426; Dun Morogh|N|Required Money: 3 No coordinates on the wiki. (location: community quest database spawn of npc 6213, drops item 9308)|
C The Sparklematic 5200!|QID|2951|QO|2|M|17.7,39.2|Z|1426; Dun Morogh|N|Grime-Encrusted Object. No exact spot on the wiki. Comes from Barkeep Hann. Barkeep Hann is a human drink vendor located in Scarlet Raven Tavern of Darkshire in Duskwood. Inside Gnomeregan; the point is the entrance.|
C The Sparklematic 5200!|QID|4601|QO|1|M|20.9,36.0|Z|1426; Dun Morogh|N|Required Money: 3 No coordinates on the wiki. (location: community quest database spawn of npc 6213, drops item 9308)|
C The Sparklematic 5200!|QID|4601|QO|2|M|17.7,39.2|Z|1426; Dun Morogh|N|Grime-Encrusted Object. No exact spot on the wiki. Comes from Barkeep Hann. Barkeep Hann is a human drink vendor located in Scarlet Raven Tavern of Darkshire in Duskwood. Inside Gnomeregan; the point is the entrance.|
C The Sparklematic 5200!|QID|4602|QO|1|M|20.9,36.0|Z|1426; Dun Morogh|N|Required Money: 3 No coordinates on the wiki. (location: community quest database spawn of npc 6213, drops item 9308)|
C The Sparklematic 5200!|QID|4602|QO|2|M|17.7,39.2|Z|1426; Dun Morogh|N|Grime-Encrusted Object. No exact spot on the wiki. Comes from Barkeep Hann. Barkeep Hann is a human drink vendor located in Scarlet Raven Tavern of Darkshire in Duskwood. Inside Gnomeregan; the point is the entrance.|
T Tinkmaster Overspark|QID|2923|M|70.6,50.0|Z|1455; Ironforge|FACTION|Alliance|LVL|20|N|To Tinkmaster Overspark.|
A Save Techbot's Brain!|QID|2922|PRE|2923|M|70.6,50.0|Z|1455; Ironforge|FACTION|Alliance|LVL|20|N|From Tinkmaster Overspark.|
C Save Techbot's Brain!|QID|2922|QO|1|M|24.2,38.2|Z|1426; Dun Morogh|FACTION|Alliance|LVL|20|N|Techbot's Memory Core (location: Blizzard map data for Gnomeregan; Techbot's own page has no point)|
C A Fine Mess|QID|2904|QO|1|M|17.7,39.2|Z|1426; Dun Morogh|LVL|22|N|Kernobee Rescue. Inside Gnomeregan; the point is the entrance.|
C Gyrodrillmatic Excavationators|QID|2928|QO|1|L|9309 24|M|20.9,36.0|Z|1426; Dun Morogh|FACTION|Alliance|LVL|20|N|Robo-Mechanical Guts (24). No exact spot on the wiki. What I need you to do is go to Gnomeregan and tear apart those robots. (location: community quest database spawn of npc 6213, drops item 9309)|
C The Grand Betrayal|QID|2929|QO|1|M|17.7,39.2|Z|1426; Dun Morogh|T|Mekgineer Thermaplugg|FACTION|Alliance|LVL|25|N|Mekgineer Thermaplugg slain. Inside Gnomeregan; the point is the entrance.|
T Grime-Encrusted Ring|QID|2945|N|To Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
T The Sparklematic 5200!|QID|2951|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
T The Sparklematic 5200!|QID|4601|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
T The Sparklematic 5200!|QID|4602|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
T The Day After|QID|2927|M|45.0,49.0|Z|1426; Dun Morogh|FACTION|Alliance|LVL|20|N|To Ozzie Togglevolt.|
T Castpipe's Task|QID|2931|M|69.8,48.1|Z|1455; Ironforge|FACTION|Alliance|LVL|25|N|To Master Mechanic Castpipe. No exact spot on the wiki. Master Mechanic Castpipe is a gnome quest giver located in Tinker Town in Ironforge. (location: cmangos/classic-db spawn of npc 7950)|
T A Fine Mess|QID|2904|M|27.6,77.5|Z|1434; Stranglethorn Vale|LVL|22|N|To Scooty. (location: the wiki's Grom'gol Base Camp page; Scooty's own page has no point) (location: server spawn data and community quest database agree)|
T Klockmort's Essentials|QID|2925|M|67.0,46.0|Z|1455; Ironforge|FACTION|Alliance|LVL|24|N|To Klockmort Spannerspan.|
T Gyrodrillmatic Excavationators|QID|2928|M|62.6,34.1|Z|1453; Stormwind City|FACTION|Alliance|LVL|20|N|To Shoni the Shilent. No exact spot on the wiki. Shoni the Shilent is a gnome quest giver located in the Dwarven District in Stormwind City. (location: cmangos/classic-db spawn of npc 6579)|
T The Grand Betrayal|QID|2929|M|69.0,49.0|Z|1455; Ironforge|FACTION|Alliance|LVL|25|N|To High Tinker Mekkatorque. (location: wiki revision 2314792)|
T Save Techbot's Brain!|QID|2922|M|70.6,50.0|Z|1455; Ironforge|FACTION|Alliance|LVL|20|N|To Tinkmaster Overspark.|
A Return of the Ring|QID|2947|PRE|2945|Z|1455; Ironforge|FACTION|Alliance|N|From Sparklematic 5200. No coordinates on the wiki; the quest is in Ironforge.|
A The Sparklematic 5200!|QID|2952|PRE|2951;4601;4602|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
A The Sparklematic 5200!|QID|4605|PRE|2951;4601;4602|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
A The Sparklematic 5200!|QID|4606|PRE|2951;4601;4602|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
A Gnogaine|QID|2926|PRE|2927|M|45.0,49.0|Z|1426; Dun Morogh|FACTION|Alliance|LVL|20|N|From Ozzie Togglevolt.|
A Essential Artificials|QID|2924|PRE|2925|M|67.0,46.0|Z|1455; Ironforge|FACTION|Alliance|LVL|24|N|From Klockmort Spannerspan.|
A Data Rescue|QID|2930|PRE|2931|M|69.8,48.1|Z|1455; Ironforge|FACTION|Alliance|LVL|25|N|From Master Mechanic Castpipe. No exact spot on the wiki. Master Mechanic Castpipe is a gnome quest giver located in Tinker Town in Ironforge. (location: cmangos/classic-db spawn of npc 7950)|
D Enter Gnomeregan again|M|17.7,39.2|Z|1426; Dun Morogh|N|The entrance to Gnomeregan (Northwestern Dun Morogh). (location: Blizzard Map table, where a ghost returns to the instance)|
C Return of the Ring|QID|2947|FACTION|Alliance|M|17.7,39.2|Z|1426; Dun Morogh|N|You may either keep the ring, or you may find the person responsible for the imprint and engravings on the inside of the band. Inside Gnomeregan; the point is the entrance.|
C Gnogaine|QID|2926|QO|1|U|9283|M|24.2,38.2|Z|1426; Dun Morogh|FACTION|Alliance|LVL|20|N|Full Leaden Collection Phial (location: Blizzard map data for Gnomeregan; Irradiated Invader's own page has no point)|
C Essential Artificials|QID|2924|QO|1|M|17.7,39.2|Z|1426; Dun Morogh|L|9278 12|FACTION|Alliance|LVL|24|N|Essential Artificial (12). Inside Gnomeregan; the point is the entrance.|
C Data Rescue|QID|2930|QO|1|M|17.7,39.2|Z|1426; Dun Morogh|FACTION|Alliance|LVL|25|N|Prismatic Punch Card. Inside Gnomeregan; the point is the entrance.|
T Return of the Ring|QID|2947|M|36.0,4.0|Z|1455; Ironforge|FACTION|Alliance|N|To Talvash del Kissel.|
T The Sparklematic 5200!|QID|2952|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
T The Sparklematic 5200!|QID|4605|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
T The Sparklematic 5200!|QID|4606|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
T Gnogaine|QID|2926|M|45.0,49.0|Z|1426; Dun Morogh|FACTION|Alliance|LVL|20|N|To Ozzie Togglevolt.|
T Essential Artificials|QID|2924|M|67.0,46.0|Z|1455; Ironforge|FACTION|Alliance|LVL|24|N|To Klockmort Spannerspan.|
T Data Rescue|QID|2930|M|69.8,48.1|Z|1455; Ironforge|FACTION|Alliance|LVL|25|N|To Master Mechanic Castpipe. No exact spot on the wiki. Master Mechanic Castpipe is a gnome quest giver located in Tinker Town in Ironforge. (location: cmangos/classic-db spawn of npc 7950)|
A The Only Cure is More Green Glow|QID|2962|PRE|2926|M|45.0,49.0|Z|1426; Dun Morogh|FACTION|Alliance|LVL|20|N|From Ozzie Togglevolt.|
D Enter Gnomeregan a third time|M|17.7,39.2|Z|1426; Dun Morogh|N|The entrance to Gnomeregan (Northwestern Dun Morogh). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Only Cure is More Green Glow|QID|2962|QO|1|M|17.7,39.2|Z|1426; Dun Morogh|U|9364|FACTION|Alliance|LVL|20|N|High Potency Radioactive Fallout. No exact spot on the wiki. The irradiated slimes, lurkers, and horrors are located at the bottom level of the Hall of Gears inside Gnomeregan. Inside Gnomeregan; the point is the entrance.|
T The Only Cure is More Green Glow|QID|2962|M|45.0,49.0|Z|1426; Dun Morogh|FACTION|Alliance|LVL|20|N|To Ozzie Togglevolt.|
A Gnome Improvement|QID|2948|PRE|2947|M|36.0,4.0|Z|1455; Ironforge|FACTION|Alliance|N|From Talvash del Kissel.|
C Gnome Improvement|QID|2948|QO|1|U|9362|Z|1455; Ironforge|FACTION|Alliance|N|Required Money: 30 No coordinates on the wiki; the quest is in Ironforge.|
C Gnome Improvement|QID|2948|QO|2|Z|1455; Ironforge|FACTION|Alliance|N|Moss Agate No coordinates on the wiki; the quest is in Ironforge.|
C Gnome Improvement|QID|2948|QO|3|Z|1455; Ironforge|FACTION|Alliance|N|Silver Bar No coordinates on the wiki; the quest is in Ironforge.|
T Gnome Improvement|QID|2948|M|36.0,4.0|Z|1455; Ironforge|FACTION|Alliance|N|To Talvash del Kissel.|
]==] })
R({ id="dungeon:forever:gnomeregan:Horde", name="Gnomeregan (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1426, faction="Horde", minlevel=20, maxlevel=35, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Grime-Encrusted Ring|QID|2945|U|9326|M|24.2,38.2|Z|1426; Dun Morogh|N|Starts from the item Grime-Encrusted Ring. (location: Blizzard map data for Gnomeregan; Dark Iron Agent's own page has no point)|
A The Sparklematic 5200!|QID|2951|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
A The Sparklematic 5200!|QID|4601|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
A The Sparklematic 5200!|QID|4602|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
A A Fine Mess|QID|2904|M|24.2,38.2|Z|1426; Dun Morogh|LVL|22|N|From Kernobee. (location: Blizzard map data for Gnomeregan; Kernobee's own page has no point)|
A Rig Wars|QID|2841|M|81.6,8.5;57.8,47.7|Z|1454; Orgrimmar|FACTION|Horde|LVL|25|N|From Nogg.|
A Chief Engineer Scooty|QID|2842|M|75.0,25.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|20|N|From Sovik. (location: wiki revision 4165611)|
D Enter Gnomeregan|M|17.7,39.2|Z|1426; Dun Morogh|N|The entrance to Gnomeregan (Northwestern Dun Morogh). (location: Blizzard Map table, where a ghost returns to the instance)|
C Grime-Encrusted Ring|QID|2945|QO|1|M|24.2,38.2|Z|1426; Dun Morogh|N|Grime-Encrusted Ring (location: Blizzard map data for Gnomeregan; Dark Iron Agent's own page has no point)|
C Grime-Encrusted Ring|QID|2945|QO|2|M|17.7,39.2|Z|1426; Dun Morogh|N|3. Inside Gnomeregan; the point is the entrance.|
C The Sparklematic 5200!|QID|2951|QO|1|M|20.9,36.0|Z|1426; Dun Morogh|N|Required Money: 3 No coordinates on the wiki. (location: community quest database spawn of npc 6213, drops item 9308)|
C The Sparklematic 5200!|QID|2951|QO|2|M|17.7,39.2|Z|1426; Dun Morogh|N|Grime-Encrusted Object. No exact spot on the wiki. Comes from Barkeep Hann. Barkeep Hann is a human drink vendor located in Scarlet Raven Tavern of Darkshire in Duskwood. Inside Gnomeregan; the point is the entrance.|
C The Sparklematic 5200!|QID|4601|QO|1|M|20.9,36.0|Z|1426; Dun Morogh|N|Required Money: 3 No coordinates on the wiki. (location: community quest database spawn of npc 6213, drops item 9308)|
C The Sparklematic 5200!|QID|4601|QO|2|M|17.7,39.2|Z|1426; Dun Morogh|N|Grime-Encrusted Object. No exact spot on the wiki. Comes from Barkeep Hann. Barkeep Hann is a human drink vendor located in Scarlet Raven Tavern of Darkshire in Duskwood. Inside Gnomeregan; the point is the entrance.|
C The Sparklematic 5200!|QID|4602|QO|1|M|20.9,36.0|Z|1426; Dun Morogh|N|Required Money: 3 No coordinates on the wiki. (location: community quest database spawn of npc 6213, drops item 9308)|
C The Sparklematic 5200!|QID|4602|QO|2|M|17.7,39.2|Z|1426; Dun Morogh|N|Grime-Encrusted Object. No exact spot on the wiki. Comes from Barkeep Hann. Barkeep Hann is a human drink vendor located in Scarlet Raven Tavern of Darkshire in Duskwood. Inside Gnomeregan; the point is the entrance.|
C A Fine Mess|QID|2904|QO|1|M|17.7,39.2|Z|1426; Dun Morogh|LVL|22|N|Kernobee Rescue. Inside Gnomeregan; the point is the entrance.|
C Rig Wars|QID|2841|QO|1|M|17.7,39.2|Z|1426; Dun Morogh|FACTION|Horde|LVL|25|N|Rig Blueprints. Inside Gnomeregan; the point is the entrance.|
C Rig Wars|QID|2841|QO|2|M|17.7,39.2|Z|1426; Dun Morogh|FACTION|Horde|LVL|25|N|Thermaplugg's Safe Combination. No exact spot on the wiki. Comes from Mekgineer Thermaplugg. The wiki lists Mekgineer Thermaplugg at Tinkers' Court, Gnomeregan. Inside Gnomeregan; the point is the entrance.|
T Grime-Encrusted Ring|QID|2945|N|To Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
T The Sparklematic 5200!|QID|2951|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
T The Sparklematic 5200!|QID|4601|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
T The Sparklematic 5200!|QID|4602|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
T A Fine Mess|QID|2904|M|27.6,77.5|Z|1434; Stranglethorn Vale|LVL|22|N|To Scooty. (location: the wiki's Grom'gol Base Camp page; Scooty's own page has no point) (location: server spawn data and community quest database agree)|
T Rig Wars|QID|2841|M|81.6,8.5;57.8,47.7|Z|1454; Orgrimmar|FACTION|Horde|LVL|25|N|To Nogg.|
T Chief Engineer Scooty|QID|2842|M|27.6,77.5|Z|1434; Stranglethorn Vale|FACTION|Horde|LVL|20|N|To Scooty. (location: the wiki's Grom'gol Base Camp page; Scooty's own page has no point) (location: server spawn data and community quest database agree)|
A Return of the Ring|QID|2949|PRE|2945|Z|1454; Orgrimmar|FACTION|Horde|N|From The Sparklematic 5200. No coordinates on the wiki; the quest is in Orgrimmar.|
A The Sparklematic 5200!|QID|2952|PRE|2951;4601;4602|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
A The Sparklematic 5200!|QID|4605|PRE|2951;4601;4602|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
A The Sparklematic 5200!|QID|4606|PRE|2951;4601;4602|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
A Gnomer-gooooone!|QID|2843|PRE|2842|M|27.6,77.5|Z|1434; Stranglethorn Vale|FACTION|Horde|LVL|20|N|From Scooty. (location: the wiki's Grom'gol Base Camp page; Scooty's own page has no point) (location: server spawn data and community quest database agree)|
D Enter Gnomeregan again|M|17.7,39.2|Z|1426; Dun Morogh|N|The entrance to Gnomeregan (Northwestern Dun Morogh). (location: Blizzard Map table, where a ghost returns to the instance)|
C Return of the Ring|QID|2949|FACTION|Horde|M|17.7,39.2|Z|1426; Dun Morogh|N|You may either keep the ring, or you may find the person responsible for the imprint and engravings on the inside of the band. Inside Gnomeregan; the point is the entrance.|
C Gnomer-gooooone!|QID|2843|QO|1|M|27.6,77.5|Z|1434; Stranglethorn Vale|FACTION|Horde|LVL|20|N|Goblin Transponder No coordinates on the wiki. (location: community quest database spawn of npc 7853)|
T Return of the Ring|QID|2949|M|81.6,8.5;57.8,47.7|Z|1454; Orgrimmar|FACTION|Horde|N|To Nogg.|
T The Sparklematic 5200!|QID|2952|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
T The Sparklematic 5200!|QID|4605|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
T The Sparklematic 5200!|QID|4606|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects.|
T Gnomer-gooooone!|QID|2843|M|27.6,77.5|Z|1434; Stranglethorn Vale|FACTION|Horde|LVL|20|N|To Scooty. (location: the wiki's Grom'gol Base Camp page; Scooty's own page has no point) (location: server spawn data and community quest database agree)|
A Nogg's Ring Redo|QID|2950|PRE|2949|M|76.0,25.4;57.8,47.7|Z|1454; Orgrimmar|FACTION|Horde|N|From Nogg. (location: server spawn data and community quest database agree)|
C Nogg's Ring Redo|QID|2950|QO|1|U|9362|Z|1454; Orgrimmar|FACTION|Horde|N|Silver Bar No coordinates on the wiki; the quest is in Orgrimmar.|
C Nogg's Ring Redo|QID|2950|QO|2|Z|1454; Orgrimmar|FACTION|Horde|N|Moss Agate No coordinates on the wiki; the quest is in Orgrimmar.|
C Nogg's Ring Redo|QID|2950|QO|3|Z|1454; Orgrimmar|FACTION|Horde|N|30 No coordinates on the wiki; the quest is in Orgrimmar.|
T Nogg's Ring Redo|QID|2950|M|81.6,8.5;57.8,47.7|Z|1454; Orgrimmar|FACTION|Horde|N|To Nogg.|
]==] })
R({ id="dungeon:forever:city-of-dalaran:Alliance", name="The City of Dalaran (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", faction="Alliance", minlevel=24, maxlevel=33, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A An Alarming Request|QID|92432|M|48.3,60.1|Z|1424; Hillsbrad Foothills|FACTION|Alliance|LVL|30|N|From Emissary Jacques.|
T An Alarming Request|QID|92432|M|68.6,45.2|Z|1421; Silverpine Forest|FACTION|Alliance|LVL|30|N|To Image of Archmage Modera.|
A A Green Sample|QID|92456|M|31.3,62.9|Z|1453; Stormwind City|FACTION|Alliance|LVL|24|N|From Shylamiir.|
A Starving Arcane|QID|92457|M|68.6,45.2|Z|1421; Silverpine Forest|FACTION|Alliance|LVL|24|N|From Image of Archmage Modera.|
A Heart of Disruption|QID|92458|PRE|92432|M|68.6,45.2|Z|1421; Silverpine Forest|FACTION|Alliance|LVL|24|N|From Image of Archmage Modera.|
A Power Overwhelming|QID|92489|M|37.6,81.6|Z|1453; Stormwind City|FACTION|Alliance|LVL|24|N|From High Sorcerer Andromath.|
D Enter The City of Dalaran|N|No location for the entrance on the wiki.|
C A Green Sample|QID|92456|QO|1|Z|1453; Stormwind City|FACTION|Alliance|LVL|24|N|Fel Infused Blossom No coordinates on the wiki; the quest is in Stormwind City.|
C Starving Arcane|QID|92457|QO|1|T|Seeking Remnant|Z|1421; Silverpine Forest|FACTION|Alliance|LVL|24|N|Seeking Remnant slain (8). No exact spot on the wiki. Defeat 8 Seeking Remnants, 8 Saturated Remnants, and 8 Mana Echoes inside the City of Dalaran for Archmage Modera outside of Dalaran.|
C Starving Arcane|QID|92457|QO|2|T|Saturated Remnant|Z|1421; Silverpine Forest|FACTION|Alliance|LVL|24|N|Saturated Remnant slain (8). No exact spot on the wiki. Defeat 8 Seeking Remnants, 8 Saturated Remnants, and 8 Mana Echoes inside the City of Dalaran for Archmage Modera outside of Dalaran.|
C Starving Arcane|QID|92457|QO|3|T|Mana Echo|Z|1421; Silverpine Forest|FACTION|Alliance|LVL|24|N|Mana Echo slain (8). No exact spot on the wiki. Defeat 8 Seeking Remnants, 8 Saturated Remnants, and 8 Mana Echoes inside the City of Dalaran for Archmage Modera outside of Dalaran.|
C Heart of Disruption|QID|92458|QO|1|U|277507|Z|1421; Silverpine Forest|FACTION|Alliance|LVL|24|N|Arcane Mote No coordinates on the wiki; the quest is in Silverpine Forest.|
C Power Overwhelming|QID|92489|QO|1|T|Arcanic Enigma|Z|1453; Stormwind City|FACTION|Alliance|LVL|24|N|Arcanic Enigma slain. No exact spot on the wiki. Slay the Mana Elemental in the City of Dalaran for High Sorcerer Andromath in Stormwind City.|
T A Green Sample|QID|92456|M|31.3,62.9|Z|1453; Stormwind City|FACTION|Alliance|LVL|24|N|To Shylamiir.|
T Starving Arcane|QID|92457|M|68.6,45.2|Z|1421; Silverpine Forest|FACTION|Alliance|LVL|24|N|To Image of Archmage Modera.|
T Heart of Disruption|QID|92458|M|68.6,45.2|Z|1421; Silverpine Forest|FACTION|Alliance|LVL|24|N|To Image of Archmage Modera.|
T Power Overwhelming|QID|92489|M|37.6,81.6|Z|1453; Stormwind City|FACTION|Alliance|LVL|24|N|To High Sorcerer Andromath.|
A Friend of the Kirin Tor|QID|92459|PRE|92458|M|68.6,45.2|Z|1421; Silverpine Forest|FACTION|Alliance|LVL|24|N|From Image of Archmage Modera.|
T Friend of the Kirin Tor|QID|92459|M|14.2,60.0|Z|1416; Alterac Mountains|FACTION|Alliance|LVL|24|N|To Archmage Celindra.|
]==] })
R({ id="dungeon:forever:city-of-dalaran:Horde", name="The City of Dalaran (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", faction="Horde", minlevel=24, maxlevel=33, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Prison Break In|QID|544|M|61.1,25.8|Z|1424; Hillsbrad Foothills|FACTION|Horde|LVL|30|N|From Magus Wordeen Voidglare. (location: Blizzard map data for Tarren Mill; Magus Wordeen Voidglare's own page has no point)|
C Prison Break In|QID|544|QO|1|M|20.5,85.0|Z|1416; Alterac Mountains|FACTION|Horde|LVL|30|N|Bloodstone Wedge (location: Blizzard map data for Lordamere Internment Camp; Dermot's own page has no point)|
C Prison Break In|QID|544|QO|2|M|20.5,85.0|Z|1416; Alterac Mountains|FACTION|Horde|LVL|30|N|Bloodstone Marble (location: Blizzard map data for Lordamere Internment Camp; Ricter's own page has no point)|
C Prison Break In|QID|544|QO|3|M|20.5,84.6|Z|1416; Alterac Mountains|FACTION|Horde|LVL|30|N|Bloodstone Shard|
C Prison Break In|QID|544|QO|4|M|20.5,85.0|Z|1416; Alterac Mountains|FACTION|Horde|LVL|30|N|Bloodstone Oval (location: Blizzard map data for Lordamere Internment Camp; Kegan Darkmar's own page has no point)|
T Prison Break In|QID|544|M|61.1,25.8|Z|1424; Hillsbrad Foothills|FACTION|Horde|LVL|30|N|To Magus Wordeen Voidglare. (location: Blizzard map data for Tarren Mill; Magus Wordeen Voidglare's own page has no point)|
A Dalaran Patrols|QID|545|PRE|544|M|61.1,25.8|Z|1424; Hillsbrad Foothills|FACTION|Horde|LVL|30|N|From Magus Wordeen Voidglare. (location: Blizzard map data for Tarren Mill; Magus Wordeen Voidglare's own page has no point)|
C Dalaran Patrols|QID|545|QO|1|T|Dalaran Summoner|M|9.8,77.8|Z|1416; Alterac Mountains|FACTION|Horde|LVL|30|N|Dalaran Summoner slain (6) (location: wiki revision 3112501)|
C Dalaran Patrols|QID|545|QO|2|T|Elemental Slave|M|9.2,79.8|Z|1424; Hillsbrad Foothills|FACTION|Horde|LVL|30|N|Elemental Slave slain (12)|
T Dalaran Patrols|QID|545|M|61.1,25.8|Z|1424; Hillsbrad Foothills|FACTION|Horde|LVL|30|N|To Magus Wordeen Voidglare. (location: Blizzard map data for Tarren Mill; Magus Wordeen Voidglare's own page has no point)|
A Blood in the Streets|QID|92434|PRE|545|M|61.6,20.8|Z|1424; Hillsbrad Foothills|FACTION|Horde|LVL|30|N|From Magus Wordeen Voidglare.|
T Blood in the Streets|QID|92434|M|68.6,45.2|Z|1421; Silverpine Forest|FACTION|Horde|LVL|30|N|To Image of Archmage Modera.|
A Heart of Disruption|QID|96984|PRE|92434|M|68.6,45.2|Z|1421; Silverpine Forest|FACTION|Horde|LVL|24|N|From Image of Archmage Modera.|
A The Grave Knight|QID|96986|M|62.6,20.6|Z|1424; Hillsbrad Foothills|FACTION|Horde|LVL|24|N|From Melisara.|
A Source of Power|QID|96988|M|46.6,74.4|Z|1458; Undercity|FACTION|Horde|LVL|24|N|From Doctor Martin Felben.|
D Enter The City of Dalaran|N|No location for the entrance on the wiki.|
C Heart of Disruption|QID|96984|QO|1|U|277507|Z|1421; Silverpine Forest|FACTION|Horde|LVL|24|N|Arcane Mote. No exact spot on the wiki. Collect the Arcane Mote in the City of Dalaran for Magus Wordeen Voidglare in Tarren Mill.|
C The Grave Knight|QID|96986|QO|1|T|Atrexis the Grave Knight|Z|1454; Orgrimmar|FACTION|Horde|LVL|24|N|Atrexis the Grave Knight slain. No exact spot on the wiki. Defeat Atrexis the Grave Knight in the City of Dalaran for Melisara in Tarren Mill.|
A Opportunistic Education|QID|96987|FACTION|Horde|LVL|24|N|From Rexxie Copperclutch. No coordinates on the wiki.|
C Opportunistic Education|QID|96987|QO|1|FACTION|Horde|LVL|24|N|The Founding of Dalaran No coordinates on the wiki.|
T Opportunistic Education|QID|96987|FACTION|Horde|LVL|24|N|To Rexxie Copperclutch. No exact spot on the wiki. Collect the Founding of Dalaran from the City of Dalaran for Rexxie Copperclutch near the sewer entrance.|
C Source of Power|QID|96988|QO|1|Z|1458; Undercity|FACTION|Horde|LVL|24|N|Cracked Sentry Core (6). No exact spot on the wiki. Collect 6 Cracked Sentry Cores in the City of Dalaran for Doctor Martin Felben in Undercity.|
T Heart of Disruption|QID|96984|M|61.6,20.8|Z|1424; Hillsbrad Foothills|FACTION|Horde|LVL|24|N|To Magus Wordeen Voidglare.|
T The Grave Knight|QID|96986|M|62.6,20.6|Z|1424; Hillsbrad Foothills|FACTION|Horde|LVL|24|N|To Melisara.|
T Source of Power|QID|96988|M|46.6,74.4|Z|1458; Undercity|FACTION|Horde|LVL|24|N|To Doctor Martin Felben.|
A Shrewd Negotiations|QID|97287|PRE|96984|M|61.6,20.8|Z|1424; Hillsbrad Foothills|FACTION|Horde|LVL|24|N|From Magus Wordeen Voidglare.|
T Shrewd Negotiations|QID|97287|M|14.2,60.0|Z|1416; Alterac Mountains|FACTION|Horde|LVL|24|N|To Archmage Celindra.|
]==] })
R({ id="dungeon:forever:scarlet-monastery:Horde", name="Scarlet Monastery (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1420, faction="Horde", minlevel=25, maxlevel=42, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Test of Faith|QID|1149|M|53.9,41.5|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|From Dorn Plainstalker. No exact spot on the wiki. Dorn Plainstalker is a tauren quest giver located in the Weathered Nook in Thousand Needles. (location: cmangos/classic-db spawn of npc 2986)|
C Test of Faith|QID|1149|M|26.4,32.9|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|If you have faith, leap from the planks overlooking Thousand Needles. (location: community quest database spawn of quest area 1149)|
T Test of Faith|QID|1149|M|53.9,41.5|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|To Dorn Plainstalker. No exact spot on the wiki. Dorn Plainstalker is a tauren quest giver located in the Weathered Nook in Thousand Needles. (location: cmangos/classic-db spawn of npc 2986)|
A Test of Endurance|QID|1150|PRE|1149|M|53.9,41.5|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|From Dorn Plainstalker. No exact spot on the wiki. Dorn Plainstalker is a tauren quest giver located in the Weathered Nook in Thousand Needles. (location: cmangos/classic-db spawn of npc 2986)|
C Test of Endurance|QID|1150|QO|1|M|28.0,48.0|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|Grenka's Claw|
T Test of Endurance|QID|1150|M|53.9,41.5|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|To Dorn Plainstalker. No exact spot on the wiki. Dorn Plainstalker is a tauren quest giver located in the Weathered Nook in Thousand Needles. (location: cmangos/classic-db spawn of npc 2986)|
A Test of Strength|QID|1151|PRE|1150|M|53.9,41.5|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|From Dorn Plainstalker. No exact spot on the wiki. Dorn Plainstalker is a tauren quest giver located in the Weathered Nook in Thousand Needles. (location: cmangos/classic-db spawn of npc 2986)|
C Test of Strength|QID|1151|QO|1|M|17.1,38.1|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|Fragments of Rok'Alim. No exact spot on the wiki. Rok'Alim the Pounder roams the north-western part of Thousand Needles, south of the main road. (location: community quest database spawn of npc 4499, drops item 5844)|
T Test of Strength|QID|1151|M|53.9,41.5|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|To Dorn Plainstalker. No exact spot on the wiki. Dorn Plainstalker is a tauren quest giver located in the Weathered Nook in Thousand Needles. (location: cmangos/classic-db spawn of npc 2986)|
A Test of Lore|QID|1152|PRE|1151|M|53.9,41.5|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|From Dorn Plainstalker. No exact spot on the wiki. Dorn Plainstalker is a tauren quest giver located in the Weathered Nook in Thousand Needles. (location: cmangos/classic-db spawn of npc 2986)|
T Test of Lore|QID|1152|M|78.8,45.7|Z|1442; Stonetalon Mountains|FACTION|Horde|LVL|25|N|To Braug Dimspirit. No exact spot on the wiki. Braug Dimspirit is a tauren shaman located just southeast of the Talondeep Path in the Stonetalon Mountains. (location: cmangos/classic-db spawn of npc 4489)|
A Test of Lore|QID|1154|PRE|1152|M|78.8,45.7|Z|1442; Stonetalon Mountains|FACTION|Horde|LVL|25|N|From Braug Dimspirit. No exact spot on the wiki. Braug Dimspirit is a tauren shaman located just southeast of the Talondeep Path in the Stonetalon Mountains. (location: cmangos/classic-db spawn of npc 4489)|
C Test of Lore|QID|1154|QO|1|M|75.5,74.4|Z|1440; Ashenvale|FACTION|Horde|LVL|25|N|Legacy of the Aspects|
T Test of Lore|QID|1154|M|78.8,45.7|Z|1442; Stonetalon Mountains|FACTION|Horde|LVL|25|N|To Braug Dimspirit. No exact spot on the wiki. Braug Dimspirit is a tauren shaman located just southeast of the Talondeep Path in the Stonetalon Mountains. (location: cmangos/classic-db spawn of npc 4489)|
A Test of Lore|QID|6627|PRE|1154|M|78.8,45.7|Z|1442; Stonetalon Mountains|FACTION|Horde|LVL|27|N|From Braug Dimspirit. No exact spot on the wiki. Braug Dimspirit is a tauren shaman located just southeast of the Talondeep Path in the Stonetalon Mountains. (location: cmangos/classic-db spawn of npc 4489)|
C Test of Lore|QID|6627|M|78.8,45.7|Z|1442; Stonetalon Mountains|FACTION|Horde|LVL|27|N|Answer Braug Dimspirit's question successfully and then speak to him again. He will remain in Stonetalon Mountains when you are ready. (location: community quest database spawn of npc 4489)|
T Test of Lore|QID|6627|M|78.8,45.7|Z|1442; Stonetalon Mountains|FACTION|Horde|LVL|27|N|To Braug Dimspirit. No exact spot on the wiki. Braug Dimspirit is a tauren shaman located just southeast of the Talondeep Path in the Stonetalon Mountains. (location: cmangos/classic-db spawn of npc 4489)|
A Test of Lore|QID|1159|PRE|6627|M|78.8,45.7|Z|1442; Stonetalon Mountains|FACTION|Horde|LVL|26|N|From Braug Dimspirit. No exact spot on the wiki. Braug Dimspirit is a tauren shaman located just southeast of the Talondeep Path in the Stonetalon Mountains. (location: cmangos/classic-db spawn of npc 4489)|
T Test of Lore|QID|1159|M|57.6,65.6|Z|1458; Undercity|FACTION|Horde|LVL|26|N|To Parqual Fintallas.|
A Going, Going, Guano!|QID|1109|M|48.6,69.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|From Master Apothecary Faranell.|
C Going, Going, Guano!|QID|1109|QO|1|Z|1458; Undercity|FACTION|Horde|LVL|30|N|Kraul Guano. No exact spot on the wiki. Comes from Kraul Bat. Kraul Bats are bats located in Razorfen Kraul.|
T Going, Going, Guano!|QID|1109|M|48.6,69.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|To Master Apothecary Faranell.|
A Vorrel's Revenge|QID|1051|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|25|N|From Vorrel Sengutz. No exact spot on the wiki. Vorrel Sengutz is a Forsaken quest giver found in the Scarlet Monastery Graveyard.|
A Hearts of Zeal|QID|1113|PRE|1109|M|48.6,69.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|From Master Apothecary Faranell.|
A Test of Lore|QID|1160|PRE|1159|M|57.6,65.6|Z|1458; Undercity|FACTION|Horde|LVL|28|N|From Parqual Fintallas.|
A Compendium of the Fallen|QID|1049|M|34.4,46.9|Z|1456; Thunder Bluff|FACTION|Horde|LVL|28|N|From Sage Truthseeker. No exact spot on the wiki. Sage Truthseeker is a tauren located on the lower rise in Thunder Bluff. (location: cmangos/classic-db spawn of npc 3978)|
A Into The Scarlet Monastery|QID|1048|M|59.7,84.6|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|30|N|From Varimathras. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 2425)|
D Enter Scarlet Monastery|M|85.1,31.4|Z|1420; Tirisfal Glades|N|The entrance to Scarlet Monastery (Scarlet Monastery, Tirisfal Glades). (location: Blizzard Map table, where a ghost returns to the instance)|
C Vorrel's Revenge|QID|1051|QO|1|M|32.3,32.8|Z|1416; Alterac Mountains|FACTION|Horde|LVL|25|N|Vorrel's Wedding Ring. No exact spot on the wiki. Comes from Nancy Vishas. Nancy Vishas is a human found in a small house on the Misty Shore of Lordamere Lake in the Alterac Mountains. (location: community quest database spawn of npc 3984, drops item 5538)|
C Hearts of Zeal|QID|1113|QO|1|M|85.1,31.4|Z|1420; Tirisfal Glades|L|5805 20|FACTION|Horde|LVL|30|N|Heart of Zeal (20). No exact spot on the wiki. In the northeastern peaks of Tirisfal Glades lies the Scarlet Monastery. Inside Scarlet Monastery; the point is the entrance.|
C Test of Lore|QID|1160|QO|1|M|85.1,31.4|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|28|N|Beginnings of the Undead Threat. No exact spot on the wiki. The book you need is located in the instanced dungeon, Scarlet Monastery, in the library section. To get to Scarlet Monastery, head to the hills north-east of Undercity. Inside Scarlet Monastery; the point is the entrance.|
C Into The Scarlet Monastery|QID|1048|QO|1|M|85.1,31.4|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|30|N|slain. Inside Scarlet Monastery; the point is the entrance.|
C Into The Scarlet Monastery|QID|1048|QO|2|M|85.1,31.4|Z|1420; Tirisfal Glades|T|Scarlet Commander Mograine|FACTION|Horde|LVL|30|N|Scarlet Commander Mograine slain. No exact spot on the wiki. The wiki lists Scarlet Commander Mograine at Crusader's Chapel, Scarlet Monastery. Inside Scarlet Monastery; the point is the entrance.|
C Into The Scarlet Monastery|QID|1048|QO|3|M|85.1,31.4|Z|1420; Tirisfal Glades|T|Herod|FACTION|Horde|LVL|30|N|Herod slain. Inside Scarlet Monastery; the point is the entrance.|
C Into The Scarlet Monastery|QID|1048|QO|4|M|85.1,31.4|Z|1420; Tirisfal Glades|T|Houndmaster Loksey (tactics)|FACTION|Horde|LVL|30|N|Houndmaster Loksey slain. No exact spot on the wiki. Houndmaster Loksey is an elite human mini-boss located in the Scarlet Monastery's Library wing. Inside Scarlet Monastery; the point is the entrance.|
T Vorrel's Revenge|QID|1051|M|62.7,19.0|Z|1424; Hillsbrad Foothills|FACTION|Horde|LVL|25|N|To Monika Sengutz.|
T Hearts of Zeal|QID|1113|M|48.6,69.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|To Master Apothecary Faranell.|
T Test of Lore|QID|1160|M|57.6,65.6|Z|1458; Undercity|FACTION|Horde|LVL|28|N|To Parqual Fintallas.|
T Compendium of the Fallen|QID|1049|M|34.4,46.9|Z|1456; Thunder Bluff|FACTION|Horde|LVL|28|N|To Sage Truthseeker. No exact spot on the wiki. Sage Truthseeker is a tauren located on the lower rise in Thunder Bluff. (location: cmangos/classic-db spawn of npc 3978)|
T Into The Scarlet Monastery|QID|1048|M|59.7,84.6|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|30|N|To Varimathras. No exact spot on the wiki. Kill High Inquisitor Whitemane, Scarlet Commander Mograine, Herod, the Scarlet Champion and Houndmaster Loksey and then report back to Varimathras in the Undercity. (location: cmangos/classic-db spawn of npc 2425)|
A Test of Lore|QID|6628|PRE|1160|M|57.6,65.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|From Parqual Fintallas.|
C Test of Lore|QID|6628|M|57.8,65.4|Z|1458; Undercity|FACTION|Horde|LVL|30|N|Answer Parqual Fintallas' question successfully and then speak to him again. He will remain in the Undercity until you are ready. (location: community quest database spawn of npc 4488)|
T Test of Lore|QID|6628|M|57.6,65.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|To Parqual Fintallas.|
]==] })
R({ id="dungeon:forever:razorfen-downs:Alliance", name="Razorfen Downs (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1413, faction="Alliance", minlevel=28, maxlevel=37, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A A Host of Evil|QID|6626|M|49.0,94.0;49.0,94.9|Z|1413; The Barrens|LVL|28|N|From Myriam Moonsinger. (location: wiki revision 2650959)|
A Bring the Light|QID|3636|M|50.3,45.5|Z|1453; Stormwind City|FACTION|Alliance|LVL|32|N|From Archbishop Benedictus. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 1284)|
D Enter Razorfen Downs|M|50.9,92.9|Z|1413; The Barrens|N|The entrance to Razorfen Downs (The Barrens). (location: Blizzard Map table, where a ghost returns to the instance)|
C A Host of Evil|QID|6626|QO|1|T|Razorfen Battleguard|M|39.5,16.8|Z|1441; Thousand Needles|LVL|28|N|Razorfen Battleguard slain (8). No exact spot on the wiki. Razorfen Battleguards are quilboar found outside the Razorfen Downs in Thousand Needles. (location: cmangos/classic-db spawn of npc 7873)|
C A Host of Evil|QID|6626|QO|2|T|Razorfen Thornweaver|M|41.4,22.2|Z|1441; Thousand Needles|LVL|28|N|Razorfen Thornweaver slain (8). No exact spot on the wiki. Razorfen Thornweavers are quilboar located outside the Razorfen Downs in Thousand Needles. (location: cmangos/classic-db spawn of npc 7874)|
C A Host of Evil|QID|6626|QO|3|T|Death's Head Cultist|M|40.8,18.8|Z|1441; Thousand Needles|LVL|28|N|Death's Head Cultist slain (8). No exact spot on the wiki. Death's Head Cultists are quilboar found outside the Razorfen Downs in the Thousand Needles. (location: cmangos/classic-db spawn of npc 7872)|
A Scourge of the Downs|QID|3523|LVL|32|M|50.9,92.9|Z|1413; The Barrens|N|From Belnistrasz. No exact spot on the wiki. The wiki lists Belnistrasz at The Murder Pens, Razorfen Downs. Inside Razorfen Downs; the point is the entrance.|
C Scourge of the Downs|QID|3523|LVL|32|M|50.9,92.9|Z|1413; The Barrens|N|If you agree to aid Belnistrasz, speak with him again and hand the Oathstone he gave you back to him. No exact spot on the wiki. Belnistrasz is in a cage behind Mordresh Fire Eye, the skeleton boss in Razorfen Downs. Inside Razorfen Downs; the point is the entrance.|
T Scourge of the Downs|QID|3523|LVL|32|M|50.9,92.9|Z|1413; The Barrens|N|To Belnistrasz. No exact spot on the wiki. The wiki lists Belnistrasz at The Murder Pens, Razorfen Downs. Inside Razorfen Downs; the point is the entrance.|
A Extinguishing the Idol|QID|3525|PRE|3523|M|50.9,92.9|Z|1413; The Barrens|LVL|32|N|From Belnistrasz. No exact spot on the wiki. The wiki lists Belnistrasz at The Murder Pens, Razorfen Downs. Inside Razorfen Downs; the point is the entrance.|
C Extinguishing the Idol|QID|3525|QO|1|M|50.9,92.9|Z|1413; The Barrens|LVL|32|N|Protect Belnistrasz while he performs the ritual to shut down the idol. No exact spot on the wiki. Escort Belnistrasz to the Quilboar's idol in Razorfen Downs. (location: community quest database spawn of quest area 3525)|
C Bring the Light|QID|3636|QO|1|T|Amnennar the Coldbringer (Classic)|M|48.9,91.7|Z|1413; The Barrens|FACTION|Alliance|LVL|32|N|Amnennar the Coldbringer slain (location: Blizzard map data for Razorfen Downs; Amnennar the Coldbringer (Classic)'s own page has no point)|
T A Host of Evil|QID|6626|M|49.0,94.0;49.0,94.9|Z|1413; The Barrens|LVL|28|N|To Myriam Moonsinger. (location: wiki revision 2650959)|
T Bring the Light|QID|3636|M|50.3,45.5|Z|1453; Stormwind City|FACTION|Alliance|LVL|32|N|To Archbishop Benedictus. No exact spot on the wiki. Archbishop Bendictus wants you to slay Amnennar the Coldbringer in Razorfen Downs. (location: cmangos/classic-db spawn of npc 1284)|
T Extinguishing the Idol|QID|3525|LVL|32|N|To Belnistrasz's Brazier. No exact spot on the wiki. Belnistrasz's Brazier is located in Razorfen Downs.|
]==] })
R({ id="dungeon:forever:razorfen-downs:Horde", name="Razorfen Downs (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1413, faction="Horde", minlevel=28, maxlevel=37, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A A Host of Evil|QID|6626|M|49.0,94.0;49.0,94.9|Z|1413; The Barrens|LVL|28|N|From Myriam Moonsinger. (location: wiki revision 2650959)|
A An Unholy Alliance|QID|6522|U|17008|FACTION|Horde|LVL|28|N|Starts from the item Small Scroll. No exact spot on the wiki. Comes from Charlga Razorflank. Charlga Razorflank is a quilboar boss found in Razorfen Kraul.|
A Bring the End|QID|3341|M|74.0,33.3|Z|1458; Undercity|FACTION|Horde|LVL|33|N|From Andrew Brownell. No exact spot on the wiki. Andrew Brownell is a Forsaken quest giver located in the Magic Quarter in the Undercity. (location: cmangos/classic-db spawn of npc 2308)|
D Enter Razorfen Downs|M|50.9,92.9|Z|1413; The Barrens|N|The entrance to Razorfen Downs (The Barrens). (location: Blizzard Map table, where a ghost returns to the instance)|
C A Host of Evil|QID|6626|QO|1|T|Razorfen Battleguard|M|39.5,16.8|Z|1441; Thousand Needles|LVL|28|N|Razorfen Battleguard slain (8). No exact spot on the wiki. Razorfen Battleguards are quilboar found outside the Razorfen Downs in Thousand Needles. (location: cmangos/classic-db spawn of npc 7873)|
C A Host of Evil|QID|6626|QO|2|T|Razorfen Thornweaver|M|41.4,22.2|Z|1441; Thousand Needles|LVL|28|N|Razorfen Thornweaver slain (8). No exact spot on the wiki. Razorfen Thornweavers are quilboar located outside the Razorfen Downs in Thousand Needles. (location: cmangos/classic-db spawn of npc 7874)|
C A Host of Evil|QID|6626|QO|3|T|Death's Head Cultist|M|40.8,18.8|Z|1441; Thousand Needles|LVL|28|N|Death's Head Cultist slain (8). No exact spot on the wiki. Death's Head Cultists are quilboar found outside the Razorfen Downs in the Thousand Needles. (location: cmangos/classic-db spawn of npc 7872)|
C Bring the End|QID|3341|QO|1|M|48.9,91.7|Z|1413; The Barrens|FACTION|Horde|LVL|33|N|Skull of the Coldbringer (location: Blizzard map data for Razorfen Downs; Amnennar the Coldbringer (Classic)'s own page has no point)|
A Scourge of the Downs|QID|3523|LVL|32|M|50.9,92.9|Z|1413; The Barrens|N|From Belnistrasz. No exact spot on the wiki. The wiki lists Belnistrasz at The Murder Pens, Razorfen Downs. Inside Razorfen Downs; the point is the entrance.|
C Scourge of the Downs|QID|3523|LVL|32|M|50.9,92.9|Z|1413; The Barrens|N|If you agree to aid Belnistrasz, speak with him again and hand the Oathstone he gave you back to him. No exact spot on the wiki. Belnistrasz is in a cage behind Mordresh Fire Eye, the skeleton boss in Razorfen Downs. Inside Razorfen Downs; the point is the entrance.|
T Scourge of the Downs|QID|3523|LVL|32|M|50.9,92.9|Z|1413; The Barrens|N|To Belnistrasz. No exact spot on the wiki. The wiki lists Belnistrasz at The Murder Pens, Razorfen Downs. Inside Razorfen Downs; the point is the entrance.|
A Extinguishing the Idol|QID|3525|PRE|3523|M|50.9,92.9|Z|1413; The Barrens|LVL|32|N|From Belnistrasz. No exact spot on the wiki. The wiki lists Belnistrasz at The Murder Pens, Razorfen Downs. Inside Razorfen Downs; the point is the entrance.|
C Extinguishing the Idol|QID|3525|QO|1|M|50.9,92.9|Z|1413; The Barrens|LVL|32|N|Protect Belnistrasz while he performs the ritual to shut down the idol. No exact spot on the wiki. Escort Belnistrasz to the Quilboar's idol in Razorfen Downs. (location: community quest database spawn of quest area 3525)|
T A Host of Evil|QID|6626|M|49.0,94.0;49.0,94.9|Z|1413; The Barrens|LVL|28|N|To Myriam Moonsinger. (location: wiki revision 2650959)|
T An Unholy Alliance|QID|6522|M|59.7,84.6|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|28|N|To Varimathras. No exact spot on the wiki. Take the Small Scroll to Varimathras in the Undercity. (location: cmangos/classic-db spawn of npc 2425)|
T Bring the End|QID|3341|M|74.0,33.3|Z|1458; Undercity|FACTION|Horde|LVL|33|N|To Andrew Brownell. No exact spot on the wiki. Andrew Brownell is a Forsaken quest giver located in the Magic Quarter in the Undercity. (location: cmangos/classic-db spawn of npc 2308)|
T Extinguishing the Idol|QID|3525|LVL|32|N|To Belnistrasz's Brazier. No exact spot on the wiki. Belnistrasz's Brazier is located in Razorfen Downs.|
A An Unholy Alliance|QID|6521|PRE|6522|M|59.7,84.6|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|28|N|From Varimathras. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 2425)|
D Enter Razorfen Downs again|M|50.9,92.9|Z|1413; The Barrens|N|The entrance to Razorfen Downs (The Barrens). (location: Blizzard Map table, where a ghost returns to the instance)|
C An Unholy Alliance|QID|6521|QO|1|M|48.4,95.4|Z|1413; The Barrens|FACTION|Horde|LVL|28|N|Ambassador Malcin's Head No coordinates on the wiki; the quest is in The Barrens. (location: community quest database spawn of npc 12865, drops item 17009)|
T An Unholy Alliance|QID|6521|M|59.7,84.6|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|28|N|To Varimathras. No exact spot on the wiki. Bring Ambassador Malcin's Head to Varimathras in the Undercity. (location: cmangos/classic-db spawn of npc 2425)|
]==] })
R({ id="dungeon:forever:scarlet-monastery:Alliance", name="Scarlet Monastery (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1420, faction="Alliance", minlevel=28, maxlevel=40, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Brother Anton|QID|6141|M|52.6,43.2|Z|1453; Stormwind City|FACTION|Alliance|LVL|34|N|From Brother Crowley.|
T Brother Anton|QID|6141|M|66.5,7.9|Z|1443; Desolace|FACTION|Alliance|LVL|34|N|To Brother Anton. (location: server spawn data and community quest database agree)|
A Down the Scarlet Path|QID|261|PRE|6141|M|66.5,7.9|Z|1443; Desolace|FACTION|Alliance|LVL|34|N|From Brother Anton. (location: server spawn data and community quest database agree)|
C Down the Scarlet Path|QID|261|QO|1|T|Undead Ravager|M|58.3,90.1|Z|1443; Desolace|FACTION|Alliance|LVL|34|N|Undead Ravager slain (30) (location: wiki revision 2429838)|
T Down the Scarlet Path|QID|261|M|66.5,7.9|Z|1443; Desolace|FACTION|Alliance|LVL|34|N|To Brother Anton. (location: server spawn data and community quest database agree)|
A Down the Scarlet Path|QID|1052|PRE|261|M|66.5,7.9|Z|1443; Desolace|FACTION|Alliance|LVL|34|N|From Brother Anton. (location: server spawn data and community quest database agree)|
T Down the Scarlet Path|QID|1052|M|51.5,58.4|Z|1424; Hillsbrad Foothills|FACTION|Alliance|LVL|34|N|To Raleigh the Devout. No exact spot on the wiki. Raleigh the Devout is a human quest giver located in Southshore in the Hillsbrad Foothills. (location: cmangos/classic-db spawn of npc 3980)|
A Mythology of the Titans|QID|1050|M|75.0,12.5|Z|1455; Ironforge|FACTION|Alliance|LVL|28|N|From Librarian Mae Paledust. No exact spot on the wiki. Librarian Mae Paledust is a dwarf quest giver located in the Library in the Hall of Explorers in Ironforge. (location: cmangos/classic-db spawn of npc 3979)|
A In the Name of the Light|QID|1053|PRE|1052|M|51.5,58.4|Z|1424; Hillsbrad Foothills|FACTION|Alliance|LVL|34|N|From Raleigh the Devout. No exact spot on the wiki. Raleigh the Devout is a human quest giver located in Southshore in the Hillsbrad Foothills. (location: cmangos/classic-db spawn of npc 3980)|
D Enter Scarlet Monastery|M|85.1,31.4|Z|1420; Tirisfal Glades|N|The entrance to Scarlet Monastery (Scarlet Monastery, Tirisfal Glades). (location: Blizzard Map table, where a ghost returns to the instance)|
C Mythology of the Titans|QID|1050|QO|1|M|85.1,31.4|Z|1420; Tirisfal Glades|FACTION|Alliance|LVL|28|N|Mythology of the Titans. Inside Scarlet Monastery; the point is the entrance.|
C In the Name of the Light|QID|1053|QO|1|M|85.1,31.4|Z|1420; Tirisfal Glades|T|High Inquisitor Whitemane (Classic)|FACTION|Alliance|LVL|34|N|High Inquisitor Whitemane slain. No exact spot on the wiki. High Inquisitor Whitemane is a human boss found in the Scarlet Monastery's Cathedral. Inside Scarlet Monastery; the point is the entrance.|
C In the Name of the Light|QID|1053|QO|2|M|85.1,31.4|Z|1420; Tirisfal Glades|T|Scarlet Commander Mograine|FACTION|Alliance|LVL|34|N|Scarlet Commander Mograine slain. No exact spot on the wiki. The wiki lists Scarlet Commander Mograine at Crusader's Chapel, Scarlet Monastery. Inside Scarlet Monastery; the point is the entrance.|
C In the Name of the Light|QID|1053|QO|3|M|85.1,31.4|Z|1420; Tirisfal Glades|T|Herod|FACTION|Alliance|LVL|34|N|Herod slain. Inside Scarlet Monastery; the point is the entrance.|
C In the Name of the Light|QID|1053|QO|4|M|85.1,31.4|Z|1420; Tirisfal Glades|T|Houndmaster Loksey|FACTION|Alliance|LVL|34|N|Houndmaster Loksey slain. Inside Scarlet Monastery; the point is the entrance.|
T Mythology of the Titans|QID|1050|M|75.0,12.5|Z|1455; Ironforge|FACTION|Alliance|LVL|28|N|To Librarian Mae Paledust. No exact spot on the wiki. Librarian Mae Paledust is a dwarf quest giver located in the Library in the Hall of Explorers in Ironforge. (location: cmangos/classic-db spawn of npc 3979)|
T In the Name of the Light|QID|1053|M|51.5,58.4|Z|1424; Hillsbrad Foothills|FACTION|Alliance|LVL|34|N|To Raleigh the Devout. No exact spot on the wiki. Raleigh the Devout is a human quest giver located in Southshore in the Hillsbrad Foothills. (location: cmangos/classic-db spawn of npc 3980)|
]==] })
R({ id="dungeon:forever:uldaman:Alliance", name="Uldaman (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1418, faction="Alliance", minlevel=30, maxlevel=45, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A A Sign of Hope|QID|720|M|53.0,34.1|Z|1418; Badlands|FACTION|Alliance|LVL|35|N|From Crumpled Map.|
T A Sign of Hope|QID|720|M|53.0,43.0|Z|1418; Badlands|FACTION|Alliance|LVL|35|N|To Prospector Ryedol.|
A Ironband Wants You!|QID|707|M|74.6,11.7|Z|1455; Ironforge|FACTION|Alliance|LVL|30|N|From Prospector Stormpike. No exact spot on the wiki. Prospector Stormpike is a dwarf located in the Library in the Hall of Explorers in Ironforge. (location: cmangos/classic-db spawn of npc 1356)|
T Ironband Wants You!|QID|707|M|65.0,65.0|Z|1432; Loch Modan|FACTION|Alliance|LVL|30|N|To Prospector Ironband.|
A Find Agmond|QID|738|PRE|707|M|65.0,65.0|Z|1432; Loch Modan|FACTION|Alliance|LVL|30|N|From Prospector Ironband.|
T Find Agmond|QID|738|M|50.9,62.2|Z|1418; Badlands|FACTION|Alliance|LVL|30|N|To Battered Dwarven Skeleton.|
A Badlands Reagent Run|QID|2500|M|37.0,49.0|Z|1432; Loch Modan|FACTION|Alliance|LVL|37|N|From Ghak Healtouch.|
C Badlands Reagent Run|QID|2500|QO|1|L|7847 5|M|17.2,61.3|Z|1418; Badlands|FACTION|Alliance|LVL|37|N|Buzzard Gizzard (5) No coordinates on the wiki; the quest is in Badlands. (location: community quest database spawn of npc 2831, drops item 7847)|
C Badlands Reagent Run|QID|2500|QO|2|L|7846 10|M|30.1,63.8|Z|1418; Badlands|FACTION|Alliance|LVL|37|N|Crag Coyote Fang (10) No coordinates on the wiki; the quest is in Badlands. (location: community quest database spawn of npc 2729, drops item 7846)|
C Badlands Reagent Run|QID|2500|QO|3|L|7848 5|M|5.5,45.0|Z|1418; Badlands|FACTION|Alliance|LVL|37|N|Rock Elemental Shard (5)|
T Badlands Reagent Run|QID|2500|M|37.0,49.0|Z|1432; Loch Modan|FACTION|Alliance|LVL|37|N|To Ghak Healtouch.|
A Return to the Marsh|QID|1953|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Dustwallow Marsh.|
T Return to the Marsh|QID|1953|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|To Tabetha.|
A The Infernal Orb|QID|1954|PRE|1953|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|From Tabetha. (location: wiki revision 1587198)|
T The Infernal Orb|QID|1954|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|To Tabetha. (location: wiki revision 1587198)|
A The Exorcism|QID|1955|PRE|1954|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|From Tabetha. (location: wiki revision 1587198)|
C The Exorcism|QID|1955|QO|1|T|Demon of the Orb|M|45.8,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|Demon of the Orbs slain No coordinates on the wiki; the quest is in Dustwallow Marsh. (location: community quest database spawn of npc 6549)|
T The Exorcism|QID|1955|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|To Tabetha. (location: wiki revision 1587198)|
A The Shattered Necklace|QID|2198|U|7666|M|42.5,10.8|Z|1418; Badlands|FACTION|Alliance|LVL|37|N|From Shattered Necklace; the item Shattered Necklace starts it too. (point: the wiki's Shadowforge Surveyor page)|
C The Shattered Necklace|QID|2198|FACTION|Alliance|LVL|37|N|Search for the original creator of the shattered necklace to learn of its potential value.|
T The Shattered Necklace|QID|2198|M|36.0,4.0|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|To Talvash del Kissel.|
A Murdaloc|QID|739|PRE|738|M|50.9,62.2|Z|1418; Badlands|FACTION|Alliance|LVL|31|N|From Battered Dwarven Skeleton.|
C Murdaloc|QID|739|QO|1|T|Murdaloc|M|45.7,69.5|Z|1418; Badlands|FACTION|Alliance|LVL|31|N|Murdaloc slain|
C Murdaloc|QID|739|QO|2|T|Stonevault Bonesnapper|M|50.9,67.7|Z|1418; Badlands|FACTION|Alliance|LVL|31|N|Stonevault Bonesnapper slain (12) No coordinates on the wiki; the quest is in Badlands. (location: cmangos/classic-db spawn of npc 2893)|
T Murdaloc|QID|739|M|65.0,65.0|Z|1432; Loch Modan|FACTION|Alliance|LVL|31|N|To Prospector Ironband.|
A The Platinum Discs|QID|2278|N|From Discs of Norgannon. No coordinates on the wiki.|
A A Sign of Hope|QID|721|PRE|720|M|53.0,43.0|Z|1418; Badlands|FACTION|Alliance|LVL|35|N|From Prospector Ryedol.|
A Power Stones|QID|2418|M|46.4,56.9|Z|1418; Badlands|LVL|30|N|From Rigglefuzz. (location: Blizzard map data for Valley of Fangs; Rigglefuzz's own page has no point)|
A Agmond's Fate|QID|704|PRE|739|M|65.0,65.0|Z|1432; Loch Modan|FACTION|Alliance|LVL|35|N|From Prospector Ironband.|
A Solution to Doom|QID|709|M|51.0,77.0|Z|1418; Badlands|LVL|32|N|From Theldurin the Lost. (location: wiki revision 3429432)|
A Amulet of Secrets|QID|722|PRE|720|M|37.3,85.8|Z|1432; Loch Modan|FACTION|Alliance|LVL|37|N|From Hammertoe Grez. No exact spot on the wiki. Hammertoe Grez is a dwarf quest giver located in the outermost part of Uldaman. (location: cmangos/classic-db spawn of npc 2909)|
A Power in Uldaman|QID|1956|PRE|1955|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|From Tabetha. (location: wiki revision 1587198)|
A The Lost Dwarves|QID|2398|M|74.6,11.7|Z|1455; Ironforge|FACTION|Alliance|LVL|35|N|From Prospector Stormpike. No exact spot on the wiki. Prospector Stormpike is a dwarf located in the Library in the Hall of Explorers in Ironforge. (location: cmangos/classic-db spawn of npc 1356)|
A Lore for a Price|QID|2199|PRE|2198|M|36.0,4.0|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|From Talvash del Kissel.|
A Uldaman Reagent Run|QID|17|PRE|2500|M|37.0,49.0|Z|1432; Loch Modan|FACTION|Alliance|LVL|38|N|From Ghak Healtouch.|
A Reclaimed Treasures|QID|1360|M|74.2,9.4|Z|1455; Ironforge|FACTION|Alliance|LVL|33|N|From Krom Stoutarm. No exact spot on the wiki. Krom Stoutarm is a dwarf warlock and quest giver located in the Library in the Hall of Explorers in Ironforge. (location: cmangos/classic-db spawn of npc 6294)|
D Enter Uldaman|M|35.2,10.3|Z|1418; Badlands|N|The entrance to Uldaman (The Maker's Terrace, Badlands). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Platinum Discs|QID|2278|QO|1|M|35.2,10.3|Z|1418; Badlands|N|Learn what lore that the stone watcher has to offer. No exact spot on the wiki. The wiki lists Lore Keeper of Norgannon at Uldaman. Inside Uldaman; the point is the entrance.|
C Power Stones|QID|2418|QO|1|L|8009 8|M|48.2,11.4|Z|1418; Badlands|LVL|30|N|Dentrium Power Stone (8). No exact spot on the wiki. Any dwarf inside or directly outside Uldaman will drop 1 of each stone. (location: community quest database spawn of npc 4846, drops item 8009)|
C Power Stones|QID|2418|QO|2|L|8052 8|M|48.2,11.4|Z|1418; Badlands|LVL|30|N|An'Alleum Power Stone (8). No exact spot on the wiki. Any dwarf inside or directly outside Uldaman will drop 1 of each stone. (location: community quest database spawn of npc 4846, drops item 8052)|
C Agmond's Fate|QID|704|QO|1|M|35.2,10.3|Z|1418; Badlands|L|4610 4|FACTION|Alliance|LVL|35|N|Carved Stone Urn (4). No exact spot on the wiki. The Carved Stone Urns are located throughout Uldaman. Inside Uldaman; the point is the entrance.|
C Solution to Doom|QID|709|QO|1|M|39.3,18.8|Z|1418; Badlands|LVL|32|N|Tablet of Ryun'eh. No exact spot on the wiki. Comes from Ancient Chest. The Ancient Chest is located in Uldaman, outside of the instance. (location: community quest database spawn of object 126260, drops item 4631)|
C Amulet of Secrets|QID|722|QO|1|M|39.0,19.7|Z|1418; Badlands|FACTION|Alliance|LVL|37|N|Hammertoe's Amulet. No exact spot on the wiki. Comes from Magregan Deepshadow. Magregan Deepshadow is a Dark Iron dwarf found just outside the Uldaman instance. (location: community quest database spawn of npc 2932, drops item 4635)|
C Power in Uldaman|QID|1956|QO|1|M|35.2,10.3|Z|1418; Badlands|C|Mage|LVL|35|N|Obsidian Power Source. No exact spot on the wiki. Comes from Obsidian Sentinel. The wiki lists Obsidian Sentinel at Echomok Cavern, Uldaman. Inside Uldaman; the point is the entrance.|
T The Lost Dwarves|QID|2398|M|20.6,56.0|Z|1418; Badlands|FACTION|Alliance|LVL|35|N|To Baelog.|
A The Hidden Chamber|QID|2240|PRE|2398|M|20.6,56.0|Z|1418; Badlands|FACTION|Alliance|LVL|35|N|From Baelog.|
C The Hidden Chamber|QID|2240|QO|1|M|35.2,10.3|Z|1418; Badlands|FACTION|Alliance|LVL|35|N|Explore the Hidden Chamber. Inside Uldaman; the point is the entrance.|
C Lore for a Price|QID|2199|QO|1|M|35.2,10.3|Z|1418; Badlands|L|2842 5|FACTION|Alliance|LVL|37|N|Silver Bar (5). Inside Uldaman; the point is the entrance.|
C Uldaman Reagent Run|QID|17|QO|1|L|8047 12|M|37.0,90.0|Z|1432; Loch Modan|FACTION|Alliance|LVL|38|N|Magenta Fungus Cap (12). No exact spot on the wiki. Comes from Magenta Cap Clusters. The Magenta Cap Clusters is located in Uldaman. (location: community quest database spawn of object 128293, drops item 8047)|
C Reclaimed Treasures|QID|1360|QO|1|M|35.6,23.5|Z|1418; Badlands|FACTION|Alliance|LVL|33|N|Krom Stoutarm's Treasure. No exact spot on the wiki. Comes from Krom Stoutarm's Chest. Krom Stoutarm's Chest is located in Uldaman. (location: community quest database spawn of object 124389, drops item 8027)|
T The Platinum Discs|QID|2278|N|To Discs of Norgannon. No coordinates on the wiki.|
T A Sign of Hope|QID|721|M|37.9,10.6|Z|1418; Badlands|FACTION|Alliance|LVL|35|N|To Hammertoe Grez. No exact spot on the wiki. Hammertoe Grez is a dwarf quest giver located in the outermost part of Uldaman. (location: cmangos/classic-db spawn of npc 2909)|
T Power Stones|QID|2418|M|46.4,56.9|Z|1418; Badlands|LVL|30|N|To Rigglefuzz. (location: Blizzard map data for Valley of Fangs; Rigglefuzz's own page has no point)|
T Agmond's Fate|QID|704|M|65.0,65.0|Z|1432; Loch Modan|FACTION|Alliance|LVL|35|N|To Prospector Ironband.|
T Solution to Doom|QID|709|M|51.0,77.0|Z|1418; Badlands|LVL|32|N|To Theldurin the Lost. (location: wiki revision 3429432)|
T Amulet of Secrets|QID|722|M|37.3,85.8|Z|1432; Loch Modan|FACTION|Alliance|LVL|37|N|To Hammertoe Grez. No exact spot on the wiki. Hammertoe Grez is a dwarf quest giver located in the outermost part of Uldaman. (location: cmangos/classic-db spawn of npc 2909)|
T Power in Uldaman|QID|1956|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|To Tabetha. (location: wiki revision 1587198)|
T Lore for a Price|QID|2199|M|36.0,4.0|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|To Talvash del Kissel.|
T Uldaman Reagent Run|QID|17|M|37.0,49.0|Z|1432; Loch Modan|FACTION|Alliance|LVL|38|N|To Ghak Healtouch.|
T Reclaimed Treasures|QID|1360|M|74.2,9.4|Z|1455; Ironforge|FACTION|Alliance|LVL|33|N|To Krom Stoutarm. No exact spot on the wiki. Krom Stoutarm is a dwarf warlock and quest giver located in the Library in the Hall of Explorers in Ironforge. (location: cmangos/classic-db spawn of npc 6294)|
T The Hidden Chamber|QID|2240|M|74.6,11.7|Z|1455; Ironforge|FACTION|Alliance|LVL|35|N|To Prospector Stormpike. No exact spot on the wiki. Prospector Stormpike is a dwarf located in the Library in the Hall of Explorers in Ironforge. (location: cmangos/classic-db spawn of npc 1356)|
A Back to Uldaman|QID|2200|PRE|2199|M|36.0,4.0|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|From Talvash del Kissel.|
C Back to Uldaman|QID|2200|QO|1|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|Talvash's Phial of Scrying No coordinates on the wiki; the quest is in Ironforge.|
T Back to Uldaman|QID|2200|Z|1418; Badlands|FACTION|Alliance|LVL|37|N|To Remains of a Paladin. No exact spot on the wiki. The wiki lists Remains of a Paladin at Uldaman.|
A Prospect of Faith|QID|723|PRE|722|M|37.9,10.6|Z|1418; Badlands|FACTION|Alliance|LVL|37|N|From Hammertoe Grez. No exact spot on the wiki. Hammertoe Grez is a dwarf quest giver located in the outermost part of Uldaman. (location: cmangos/classic-db spawn of npc 2909)|
D Enter Uldaman again|M|35.2,10.3|Z|1418; Badlands|N|The entrance to Uldaman (The Maker's Terrace, Badlands). (location: Blizzard Map table, where a ghost returns to the instance)|
A Find the Gems|QID|2201|PRE|2200|M|35.2,10.3|Z|1418; Badlands|FACTION|Alliance|LVL|38|N|From Remains of a Paladin. No exact spot on the wiki. The wiki lists Remains of a Paladin at Uldaman. Inside Uldaman; the point is the entrance.|
C Find the Gems|QID|2201|QO|1|M|35.2,10.3|Z|1418; Badlands|U|7668|FACTION|Alliance|LVL|38|N|The ruby has been stashed in a barricaded Shadowforge area. Inside Uldaman; the point is the entrance.|
C Find the Gems|QID|2201|QO|2|M|35.2,10.3|Z|1418; Badlands|FACTION|Alliance|LVL|38|N|The topaz has been hidden in an urn in one of the Trogg areas, near some Alliance dwarves. Inside Uldaman; the point is the entrance.|
C Find the Gems|QID|2201|QO|3|M|35.2,10.3|Z|1418; Badlands|FACTION|Alliance|LVL|38|N|The sapphire has been claimed by Grimlok, the trogg leader. Inside Uldaman; the point is the entrance.|
C Find the Gems|QID|2201|QO|4|M|35.2,10.3|Z|1418; Badlands|FACTION|Alliance|LVL|38|N|Shattered Necklace Ruby. No exact spot on the wiki. Comes from Shadowforge Cache. The Shadowforge Cache is located at Dig Three in Uldaman. Inside Uldaman; the point is the entrance.|
C Find the Gems|QID|2201|QO|5|M|35.2,10.3|Z|1418; Badlands|FACTION|Alliance|LVL|38|N|Shattered Necklace Sapphire. No exact spot on the wiki. Comes from Grimlok. Grimlok is a trogg mini-boss found in the Stone Vault in Uldaman. Inside Uldaman; the point is the entrance.|
C Find the Gems|QID|2201|QO|6|M|35.2,10.3|Z|1418; Badlands|FACTION|Alliance|LVL|38|N|Shattered Necklace Topaz. No exact spot on the wiki. Comes from Conspicuous Urn. The Conspicuous Urn is located in Dig Two of Uldaman. Inside Uldaman; the point is the entrance.|
T Prospect of Faith|QID|723|M|53.0,43.0|Z|1418; Badlands|FACTION|Alliance|LVL|37|N|To Prospector Ryedol.|
T Find the Gems|QID|2201|FACTION|Alliance|LVL|38|N|To Talvash's Scrying Bowl. No exact spot on the wiki. The Talvash's Scrying Bowl is located in Uldaman.|
A Prospect of Faith|QID|724|PRE|723|M|53.0,43.0|Z|1418; Badlands|FACTION|Alliance|LVL|35|N|From Prospector Ryedol.|
A Restoring the Necklace|QID|2204|PRE|2201|Z|1455; Ironforge|FACTION|Alliance|LVL|38|N|From Talvash's Scrying Bowl. No exact spot on the wiki. The Talvash's Scrying Bowl is located in Uldaman.|
D Enter Uldaman a third time|M|35.2,10.3|Z|1418; Badlands|N|The entrance to Uldaman (The Maker's Terrace, Badlands). (location: Blizzard Map table, where a ghost returns to the instance)|
C Restoring the Necklace|QID|2204|QO|1|M|35.2,10.3|Z|1418; Badlands|FACTION|Alliance|LVL|38|N|Shattered Necklace Power Source. No exact spot on the wiki. Comes from Archaedas. The wiki lists Archaedas at Khaz'goroth's Seat, Uldaman. Inside Uldaman; the point is the entrance.|
T Prospect of Faith|QID|724|M|77.5,11.8|Z|1455; Ironforge|FACTION|Alliance|LVL|35|N|To Historian Karnik. No exact spot on the wiki. Historian Karnik is a dwarf quest giver located within the Library in the Hall of Explorers in Ironforge. (location: cmangos/classic-db spawn of npc 2916)|
T Restoring the Necklace|QID|2204|M|36.0,4.0|Z|1455; Ironforge|FACTION|Alliance|LVL|38|N|To Talvash del Kissel.|
A Passing Word of a Threat|QID|725|PRE|724|M|77.5,11.8|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|From Historian Karnik. No exact spot on the wiki. Historian Karnik is a dwarf quest giver located within the Library in the Hall of Explorers in Ironforge. (location: cmangos/classic-db spawn of npc 2916)|
T Passing Word of a Threat|QID|725|M|77.3,9.7|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|To Advisor Belgrum. (location: server spawn data and community quest database agree)|
A Passing Word of a Threat|QID|726|PRE|725|M|77.3,9.7|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|From Advisor Belgrum. (location: server spawn data and community quest database agree)|
T Passing Word of a Threat|QID|726|M|77.5,11.8|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|To Historian Karnik. No exact spot on the wiki. Historian Karnik is a dwarf quest giver located within the Library in the Hall of Explorers in Ironforge. (location: cmangos/classic-db spawn of npc 2916)|
A An Ambassador of Evil|QID|762|PRE|726|M|77.5,11.8|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|From Historian Karnik. No exact spot on the wiki. Historian Karnik is a dwarf quest giver located within the Library in the Hall of Explorers in Ironforge. (location: cmangos/classic-db spawn of npc 2916)|
C An Ambassador of Evil|QID|762|QO|1|M|40.6,24.6|Z|1418; Badlands|FACTION|Alliance|LVL|37|N|Ambassador Infernus' Bracer (location: the wiki's Angor Fortress page; Ambassador Infernus's own page has no point)|
T An Ambassador of Evil|QID|762|M|77.3,9.7|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|To Advisor Belgrum. (location: server spawn data and community quest database agree)|
A Restoring the Necklace|QID|2361|PRE|2204|M|36.0,4.0|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|From Talvash del Kissel.|
A The Lost Tablets of Will|QID|1139|PRE|762|M|77.3,9.7|Z|1455; Ironforge|FACTION|Alliance|LVL|38|N|From Advisor Belgrum. (location: server spawn data and community quest database agree)|
D Enter Uldaman a fourth time|M|35.2,10.3|Z|1418; Badlands|N|The entrance to Uldaman (The Maker's Terrace, Badlands). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Lost Tablets of Will|QID|1139|QO|1|M|35.2,10.3|Z|1418; Badlands|FACTION|Alliance|LVL|38|N|Tablet of Will. No exact spot on the wiki. The Tablet of Will is located in Dig Three of Uldaman. Inside Uldaman; the point is the entrance.|
T Restoring the Necklace|QID|2361|M|36.0,4.0|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|To Talvash del Kissel.|
T The Lost Tablets of Will|QID|1139|M|77.3,9.7|Z|1455; Ironforge|FACTION|Alliance|LVL|38|N|To Advisor Belgrum. (location: server spawn data and community quest database agree)|
A To Ironforge for Yagyin's Digest|QID|727|PRE|709|M|51.0,77.0|Z|1418; Badlands|FACTION|Alliance|LVL|35|N|From Theldurin the Lost. (location: wiki revision 3429432)|
T To Ironforge for Yagyin's Digest|QID|727|M|50.0,5.5|Z|1455; Ironforge|FACTION|Alliance|LVL|35|N|To Gerrig Bonegrip.|
A Mana Surges|QID|1957|PRE|1956|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|From Tabetha. (location: wiki revision 1587198)|
T Mana Surges|QID|1957|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|To Tabetha. (location: wiki revision 1587198)|
A Badlands Reagent Run II|QID|2501|PRE|17|M|37.0,49.0|Z|1432; Loch Modan|FACTION|Alliance|LVL|40|N|From Ghak Healtouch.|
C Badlands Reagent Run II|QID|2501|QO|1|L|7867 3|U|7870|Z|1432; Loch Modan|FACTION|Alliance|LVL|40|N|Vessel of Dragon's Blood (3). No exact spot on the wiki. Use the empty thaumaturgy vessels on scorched guardian dragons found in the Badlands.|
T Badlands Reagent Run II|QID|2501|M|37.0,49.0|Z|1432; Loch Modan|FACTION|Alliance|LVL|40|N|To Ghak Healtouch.|
A The Platinum Discs|QID|2279|PRE|2278|Z|1455; Ironforge|FACTION|Alliance|LVL|40|N|From The Discs of Norgannon. No coordinates on the wiki; the quest is in Ironforge.|
T The Platinum Discs|QID|2279|M|69.9,18.5|Z|1455; Ironforge|FACTION|Alliance|LVL|40|N|To High Explorer Magellas. No coordinates on the wiki; the quest is in Ironforge. (location: cmangos/classic-db spawn of npc 5387)|
]==] })
R({ id="dungeon:forever:uldaman:Horde", name="Uldaman (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1418, faction="Horde", minlevel=30, maxlevel=47, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Badlands Reagent Run|QID|2258|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|36|N|From Jarkal Mossmeld. (location: Blizzard map data for Kargath; Jarkal Mossmeld's own page has no point)|
C Badlands Reagent Run|QID|2258|QO|1|L|7847 5|M|17.2,61.3|Z|1418; Badlands|FACTION|Horde|LVL|36|N|Buzzard Gizzard (5) No coordinates on the wiki; the quest is in Badlands. (location: community quest database spawn of npc 2831, drops item 7847)|
C Badlands Reagent Run|QID|2258|QO|2|L|7846 10|M|30.1,63.8|Z|1418; Badlands|FACTION|Horde|LVL|36|N|Crag Coyote Fang (10) No coordinates on the wiki; the quest is in Badlands. (location: community quest database spawn of npc 2729, drops item 7846)|
C Badlands Reagent Run|QID|2258|QO|3|L|7848 5|M|5.5,45.0|Z|1418; Badlands|FACTION|Horde|LVL|36|N|Rock Elemental Shard (5)|
T Badlands Reagent Run|QID|2258|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|36|N|To Jarkal Mossmeld. (location: Blizzard map data for Kargath; Jarkal Mossmeld's own page has no point)|
A Return to the Marsh|QID|1953|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Dustwallow Marsh.|
T Return to the Marsh|QID|1953|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|To Tabetha.|
A The Infernal Orb|QID|1954|PRE|1953|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|From Tabetha. (location: wiki revision 1587198)|
T The Infernal Orb|QID|1954|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|To Tabetha. (location: wiki revision 1587198)|
A The Exorcism|QID|1955|PRE|1954|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|From Tabetha. (location: wiki revision 1587198)|
C The Exorcism|QID|1955|QO|1|T|Demon of the Orb|M|45.8,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|Demon of the Orbs slain No coordinates on the wiki; the quest is in Dustwallow Marsh. (location: community quest database spawn of npc 6549)|
T The Exorcism|QID|1955|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|To Tabetha. (location: wiki revision 1587198)|
A The Platinum Discs|QID|2278|N|From Discs of Norgannon. No coordinates on the wiki.|
A Power Stones|QID|2418|M|46.4,56.9|Z|1418; Badlands|LVL|30|N|From Rigglefuzz. (location: Blizzard map data for Valley of Fangs; Rigglefuzz's own page has no point)|
A Solution to Doom|QID|709|M|51.0,77.0|Z|1418; Badlands|LVL|32|N|From Theldurin the Lost. (location: wiki revision 3429432)|
A Power in Uldaman|QID|1956|PRE|1955|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|From Tabetha. (location: wiki revision 1587198)|
A Necklace Recovery|QID|2283|M|62.0,33.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|37|N|From Dran Droffers. (location: the wiki's Drag page; Dran Droffers's own page has no point)|
A Uldaman Reagent Run|QID|2202|PRE|2258|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|36|N|From Jarkal Mossmeld. (location: Blizzard map data for Kargath; Jarkal Mossmeld's own page has no point)|
A Reclaimed Treasures|QID|2342|M|62.3,48.6|Z|1458; Undercity|FACTION|Horde|LVL|33|N|From Patrick Garrett. No exact spot on the wiki. Patrick Garrett is a Forsaken quest giver located in the Trade Quarter in the Undercity. (location: cmangos/classic-db spawn of npc 5651)|
A Find the Gems and Power Source|QID|2339|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|37|N|From Jarkal Mossmeld. (location: Blizzard map data for Kargath; Jarkal Mossmeld's own page has no point)|
A Deliver the Gems|QID|2340|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|37|N|From Jarkal Mossmeld. (location: Blizzard map data for Kargath; Jarkal Mossmeld's own page has no point)|
D Enter Uldaman|M|35.2,10.3|Z|1418; Badlands|N|The entrance to Uldaman (The Maker's Terrace, Badlands). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Platinum Discs|QID|2278|QO|1|M|35.2,10.3|Z|1418; Badlands|N|Learn what lore that the stone watcher has to offer. No exact spot on the wiki. The wiki lists Lore Keeper of Norgannon at Uldaman. Inside Uldaman; the point is the entrance.|
C Power Stones|QID|2418|QO|1|L|8009 8|M|48.2,11.4|Z|1418; Badlands|LVL|30|N|Dentrium Power Stone (8). No exact spot on the wiki. Any dwarf inside or directly outside Uldaman will drop 1 of each stone. (location: community quest database spawn of npc 4846, drops item 8009)|
C Power Stones|QID|2418|QO|2|L|8052 8|M|48.2,11.4|Z|1418; Badlands|LVL|30|N|An'Alleum Power Stone (8). No exact spot on the wiki. Any dwarf inside or directly outside Uldaman will drop 1 of each stone. (location: community quest database spawn of npc 4846, drops item 8052)|
C Solution to Doom|QID|709|QO|1|M|39.3,18.8|Z|1418; Badlands|LVL|32|N|Tablet of Ryun'eh. No exact spot on the wiki. Comes from Ancient Chest. The Ancient Chest is located in Uldaman, outside of the instance. (location: community quest database spawn of object 126260, drops item 4631)|
C Power in Uldaman|QID|1956|QO|1|M|35.2,10.3|Z|1418; Badlands|C|Mage|LVL|35|N|Obsidian Power Source. No exact spot on the wiki. Comes from Obsidian Sentinel. The wiki lists Obsidian Sentinel at Echomok Cavern, Uldaman. Inside Uldaman; the point is the entrance.|
C Necklace Recovery|QID|2283|QO|1|M|42.5,10.8|Z|1418; Badlands|FACTION|Horde|LVL|37|N|Shattered Necklace|
C Uldaman Reagent Run|QID|2202|QO|1|L|8047 12|M|37.6,15.3|Z|1418; Badlands|FACTION|Horde|LVL|36|N|Magenta Fungus Cap (12). No exact spot on the wiki. Comes from Magenta Cap Clusters. The Magenta Cap Clusters is located in Uldaman. (location: community quest database spawn of object 126049, drops item 8047)|
C Reclaimed Treasures|QID|2342|QO|1|M|53.0,61.0|Z|1418; Badlands|FACTION|Horde|LVL|33|N|Garrett Family Treasure|
C Find the Gems and Power Source|QID|2339|QO|1|M|35.2,10.3|Z|1418; Badlands|U|7668|FACTION|Horde|LVL|37|N|Shattered Necklace Ruby. No exact spot on the wiki. Comes from Shadowforge Cache. The Shadowforge Cache is located at Dig Three in Uldaman. Inside Uldaman; the point is the entrance.|
C Find the Gems and Power Source|QID|2339|QO|2|M|35.2,10.3|Z|1418; Badlands|FACTION|Horde|LVL|37|N|Shattered Necklace Sapphire. No exact spot on the wiki. Comes from Grimlok. Grimlok is a trogg mini-boss found in the Stone Vault in Uldaman. Inside Uldaman; the point is the entrance.|
C Find the Gems and Power Source|QID|2339|QO|3|M|35.2,10.3|Z|1418; Badlands|FACTION|Horde|LVL|37|N|Shattered Necklace Topaz. No exact spot on the wiki. Comes from Conspicuous Urn. The Conspicuous Urn is located in Dig Two of Uldaman. Inside Uldaman; the point is the entrance.|
C Find the Gems and Power Source|QID|2339|QO|4|M|35.2,10.3|Z|1418; Badlands|FACTION|Horde|LVL|37|N|Shattered Necklace Power Source. No exact spot on the wiki. Comes from Archaedas. The wiki lists Archaedas at Khaz'goroth's Seat, Uldaman. Inside Uldaman; the point is the entrance.|
T The Platinum Discs|QID|2278|N|To Discs of Norgannon. No coordinates on the wiki.|
T Power Stones|QID|2418|M|46.4,56.9|Z|1418; Badlands|LVL|30|N|To Rigglefuzz. (location: Blizzard map data for Valley of Fangs; Rigglefuzz's own page has no point)|
T Solution to Doom|QID|709|M|51.0,77.0|Z|1418; Badlands|LVL|32|N|To Theldurin the Lost. (location: wiki revision 3429432)|
T Power in Uldaman|QID|1956|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|To Tabetha. (location: wiki revision 1587198)|
T Necklace Recovery|QID|2283|M|62.0,33.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|37|N|To Dran Droffers. (location: the wiki's Drag page; Dran Droffers's own page has no point)|
T Uldaman Reagent Run|QID|2202|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|36|N|To Jarkal Mossmeld. (location: Blizzard map data for Kargath; Jarkal Mossmeld's own page has no point)|
T Reclaimed Treasures|QID|2342|M|62.3,48.6|Z|1458; Undercity|FACTION|Horde|LVL|33|N|To Patrick Garrett. No exact spot on the wiki. Patrick Garrett is a Forsaken quest giver located in the Trade Quarter in the Undercity. (location: cmangos/classic-db spawn of npc 5651)|
T Find the Gems and Power Source|QID|2339|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|37|N|To Jarkal Mossmeld. (location: Blizzard map data for Kargath; Jarkal Mossmeld's own page has no point)|
T Deliver the Gems|QID|2340|M|62.0,33.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|37|N|To Dran Droffers. (location: the wiki's Drag page; Dran Droffers's own page has no point)|
A Necklace Recovery, Take 2|QID|2284|PRE|2283|M|62.0,33.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|37|N|From Dran Droffers. (location: the wiki's Drag page; Dran Droffers's own page has no point)|
A The Platinum Discs|QID|2280|PRE|2278|FACTION|Horde|LVL|42|N|From The Discs of Norgannon. No coordinates on the wiki.|
D Enter Uldaman again|M|35.2,10.3|Z|1418; Badlands|N|The entrance to Uldaman (The Maker's Terrace, Badlands). (location: Blizzard Map table, where a ghost returns to the instance)|
T Necklace Recovery, Take 2|QID|2284|FACTION|Horde|M|35.2,10.3|Z|1418; Badlands|LVL|37|N|To Remains of a Paladin. No exact spot on the wiki. The wiki lists Remains of a Paladin at Uldaman. Inside Uldaman; the point is the entrance.|
A Translating the Journal|QID|2318|PRE|2284|M|35.2,10.3|Z|1418; Badlands|FACTION|Horde|LVL|39|N|From Remains of a Paladin. No exact spot on the wiki. The wiki lists Remains of a Paladin at Uldaman. Inside Uldaman; the point is the entrance.|
C Translating the Journal|QID|2318|QO|1|M|35.2,10.3|Z|1418; Badlands|FACTION|Horde|LVL|39|N|Untranslated Journal. No exact spot on the wiki. Jarkal Mossmeld is on the second floor of the Inn in Kargath. Inside Uldaman; the point is the entrance.|
T The Platinum Discs|QID|2280|M|34.4,46.9|Z|1456; Thunder Bluff|FACTION|Horde|LVL|42|N|To Sage Truthseeker. No exact spot on the wiki. Sage Truthseeker is a tauren located on the lower rise in Thunder Bluff. (location: cmangos/classic-db spawn of npc 3978)|
T Translating the Journal|QID|2318|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|39|N|To Jarkal Mossmeld. (location: Blizzard map data for Kargath; Jarkal Mossmeld's own page has no point)|
A To the Undercity for Yagyin's Digest|QID|728|PRE|709|M|51.0,77.0|Z|1418; Badlands|FACTION|Horde|LVL|36|N|From Theldurin the Lost. (location: wiki revision 3429432)|
T To the Undercity for Yagyin's Digest|QID|728|M|53.7,54.4|Z|1458; Undercity|FACTION|Horde|LVL|36|N|To Keeper Bel'dugur.|
A Mana Surges|QID|1957|PRE|1956|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|From Tabetha. (location: wiki revision 1587198)|
T Mana Surges|QID|1957|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|To Tabetha. (location: wiki revision 1587198)|
A Translating the Journal|QID|2338|PRE|2318|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|37|N|From Jarkal Mossmeld. (location: Blizzard map data for Kargath; Jarkal Mossmeld's own page has no point)|
C Translating the Journal|QID|2338|FACTION|Horde|LVL|37|N|Let Jarkal borrow the necklace. In exchange, he will translate the journal for you.|
T Translating the Journal|QID|2338|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|37|N|To Jarkal Mossmeld. (location: Blizzard map data for Kargath; Jarkal Mossmeld's own page has no point)|
A Necklace Recovery, Take 3|QID|2341|PRE|2340|M|62.0,33.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|40|N|From Dran Droffers. (location: the wiki's Drag page; Dran Droffers's own page has no point)|
T Necklace Recovery, Take 3|QID|2341|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|40|N|To Jarkal Mossmeld. (location: Blizzard map data for Kargath; Jarkal Mossmeld's own page has no point)|
A The Platinum Discs|QID|2440|PRE|2280|M|34.4,46.9|Z|1456; Thunder Bluff|FACTION|Horde|LVL|40|N|From Sage Truthseeker. No exact spot on the wiki. Sage Truthseeker is a tauren located on the lower rise in Thunder Bluff. (location: cmangos/classic-db spawn of npc 3978)|
T The Platinum Discs|QID|2440|M|46.6,33.2|Z|1456; Thunder Bluff|FACTION|Horde|LVL|40|N|To Bena Winterhoof. No exact spot on the wiki. Bena Winterhoof is a tauren alchemy trainer located on the middle rise in Thunder Bluff. (location: cmangos/classic-db spawn of npc 3009)|
]==] })
R({ id="dungeon:forever:temple-of-atal-hakkar:Alliance", name="Temple of Atal'Hakkar (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1435, faction="Alliance", minlevel=38, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Rhapsody Shindigger|QID|1451|M|14.7,50.5|Z|1425; The Hinterlands|FACTION|Alliance|LVL|38|N|From Gryphon Master Talonaxe. (location: Blizzard map data for Aerie Peak; Gryphon Master Talonaxe's own page has no point)|
T Rhapsody Shindigger|QID|1451|M|25.0,47.0|Z|1425; The Hinterlands|FACTION|Alliance|LVL|38|N|To Rhapsody Shindigger.|
A Rhapsody's Kalimdor Kocktail|QID|1452|PRE|1451|M|25.0,47.0|Z|1425; The Hinterlands|FACTION|Alliance|LVL|38|N|From Rhapsody Shindigger.|
C Rhapsody's Kalimdor Kocktail|QID|1452|QO|1|L|6257 3|M|40.2,65.3|Z|1446; Tanaris|FACTION|Alliance|LVL|38|N|Roc Gizzard (3)|
C Rhapsody's Kalimdor Kocktail|QID|1452|QO|2|L|6258 3|M|78.0,45.4|Z|1444; Feralas|FACTION|Alliance|LVL|38|N|Ironfur Liver (3) No coordinates on the wiki; the quest is in Feralas. (location: community quest database spawn of npc 5268, drops item 6258)|
C Rhapsody's Kalimdor Kocktail|QID|1452|QO|3|L|6259 3|M|43.9,23.8|Z|1444; Feralas|FACTION|Alliance|LVL|38|N|Groddoc Liver (3) No coordinates on the wiki; the quest is in Feralas. (location: community quest database spawn of npc 5262, drops item 6259)|
T Rhapsody's Kalimdor Kocktail|QID|1452|M|25.0,47.0|Z|1425; The Hinterlands|FACTION|Alliance|LVL|38|N|To Rhapsody Shindigger.|
A Rhapsody's Tale|QID|1469|PRE|1452|M|25.0,47.0|Z|1425; The Hinterlands|FACTION|Alliance|LVL|41|N|From Rhapsody Shindigger.|
T Rhapsody's Tale|QID|1469|M|69.5,40.4|Z|1453; Stormwind City|FACTION|Alliance|LVL|41|N|To Brohann Caskbelly. No exact spot on the wiki. Brohann Caskbelly is a dwarf quest giver located in the Dwarven District of Stormwind City. (location: cmangos/classic-db spawn of npc 5384)|
A Screecher Spirits|QID|3520|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
C Screecher Spirits|QID|3520|QO|1|U|10699|M|46.8,48.5|Z|1444; Feralas|LVL|40|N|Screecher Spirits Collected (3). No exact spot on the wiki. Find and defeat vale screechers in southern and central Feralas, then wave my bramble over their fallen bodies. (location: community quest database spawn of npc 8612)|
T Screecher Spirits|QID|3520|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
A The Prophecy of Mosh'aru|QID|3527|PRE|3520|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
C The Prophecy of Mosh'aru|QID|3527|QO|1|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|First Mosh'aru Tablet (location: Blizzard map data for Zul'Farrak; Theka the Martyr's own page has no point)|
C The Prophecy of Mosh'aru|QID|3527|QO|2|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|Second Mosh'aru Tablet (location: Blizzard map data for Zul'Farrak; Hydromancer Velratha's own page has no point)|
T The Prophecy of Mosh'aru|QID|3527|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
A The Ancient Egg|QID|4787|PRE|3527|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
C The Ancient Egg|QID|4787|QO|1|M|57.5,86.7|Z|1425; The Hinterlands|LVL|40|N|Ancient Egg|
T The Ancient Egg|QID|4787|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
A A Simple Request|QID|8233|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|From Rogue Trainer. No coordinates on the wiki; the quest is in Hillsbrad Foothills.|
T A Simple Request|QID|8233|M|84.3,17.7|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|To Lord Jorach Ravenholdt.|
A Sealed Azure Bag|QID|8234|PRE|8233|M|84.3,17.7|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|From Lord Jorach Ravenholdt.|
C Sealed Azure Bag|QID|8234|QO|1|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|Sealed Azure Bag. No exact spot on the wiki. Retrieve the Sealed Azure Bag from the Timbermaw Shaman in Azshara.|
T Sealed Azure Bag|QID|8234|M|29.2,40.2|Z|1447; Azshara|C|Rogue|LVL|50|N|To Archmage Xylem. (location: server spawn data and community quest database agree)|
A Encoded Fragments|QID|8235|PRE|8234|M|29.2,40.2|Z|1447; Azshara|C|Rogue|LVL|50|N|From Archmage Xylem. (location: server spawn data and community quest database agree)|
C Encoded Fragments|QID|8235|QO|1|L|20023 10|M|71.7,29.5|Z|1447; Azshara|C|Rogue|LVL|50|N|Encoded Fragment (10). No exact spot on the wiki. The Encoded Fragments only dropped off the Forest Ooze creatures in Northeast and Southern Azshara. You'll find them in northeast Azshara. (location: community quest database spawn of npc 8766, drops item 20023)|
T Encoded Fragments|QID|8235|M|29.2,40.2|Z|1447; Azshara|C|Rogue|LVL|50|N|To Archmage Xylem. (location: server spawn data and community quest database agree)|
A Cenarion Aid|QID|8254|Z|1447; Azshara|C|Priest|LVL|50|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Azshara.|
T Cenarion Aid|QID|8254|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
A Of Coursers We Know|QID|8255|PRE|8254|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|From Ogtinc. (location: wiki revision 4096011)|
C Of Coursers We Know|QID|8255|QO|1|L|20027 4|M|39.2,69.2;59.2,28.7;39.2,69.2|Z|1447; Azshara|C|Priest|LVL|50|N|Healthy Courser Gland (4)|
T Of Coursers We Know|QID|8255|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
A The Ichor of Undeath|QID|8256|PRE|8255|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|From Ogtinc. (location: wiki revision 4096011)|
C The Ichor of Undeath|QID|8256|QO|1|M|17.3,70.7|Z|1447; Azshara|C|Priest|LVL|50|N|Ichor of Undeath. No exact spot on the wiki. The Ichor drop from Lingering Highborne ghosts that wander the Ruins of Eldarath, as well as the Shadowsong Shrine to the west. (location: community quest database spawn of npc 6116, drops item 7972)|
T The Ichor of Undeath|QID|8256|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
A Torwa Pathfinder|QID|9063|M|34.7,7.3|Z|1457; Darnassus|C|Druid|LVL|50|N|From Denatharion.|
T Torwa Pathfinder|QID|9063|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|To Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9619)|
A Bloodpetal Poison|QID|9052|PRE|9063|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|From Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9619)|
C Bloodpetal Poison|QID|9052|QO|1|L|22435 8|M|50.1,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|Gorishi Sting (8). No exact spot on the wiki. Comes from Gorishi Wasp. Gorishi Wasps are silithid wasps found at the Slithering Scar in Un'Goro Crater. (location: community quest database spawn of npc 6551, drops item 22435)|
C Bloodpetal Poison|QID|9052|QO|2|L|22434 8|M|44.6,42.5|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|Bloodcap (8) No coordinates on the wiki; the quest is in Un'Goro Crater. (location: community quest database spawn of object 164958, drops item 22434)|
T Bloodpetal Poison|QID|9052|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|To Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9619)|
A Toxic Test|QID|9051|PRE|9052|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|From Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9619)|
C Toxic Test|QID|9051|QO|1|U|22432|C|Druid|M|34.6,22.4|Z|1449; Un'Goro Crater|LVL|50|N|Devilsaur stabbed with barb No coordinates on the wiki. (location: community quest database spawn of npc 6498)|
T Toxic Test|QID|9051|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|To Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9619)|
A What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C What Tomorrow Brings|QID|8286|QO|1|Z|1451; Silithus|LVL|60|N|Discover the Brood of Nozdormu No coordinates on the wiki; the quest is in Silithus.|
T What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Only One May Rise|QID|8288|PRE|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C Only One May Rise|QID|8288|QO|1|LVL|60|N|Head of the Broodlord Lashlayer. No exact spot on the wiki. Comes from Broodlord Lashlayer. The wiki lists Broodlord Lashlayer at Halls of Strife, Blackwing Lair.|
T Only One May Rise|QID|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A The Path of the Righteous|QID|8301|PRE|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C The Path of the Righteous|QID|8301|QO|1|L|20384 200|U|20402|M|27.9,61.8|Z|1451; Silithus|LVL|60|N|Silithid Carapace Fragment (200) No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 11727, drops item 20384)|
T The Path of the Righteous|QID|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Anachronos|QID|8303|PRE|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
T Anachronos|QID|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
A Long Forgotten Memories|QID|8305|PRE|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|From Anachronos.|
C Long Forgotten Memories|QID|8305|LVL|60|N|Locate the Crystalline Tear in Silithus and gaze into its depths.|
T Long Forgotten Memories|QID|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|N|To Crystalline Tear.|
A A Pawn on the Eternal Board|QID|8519|PRE|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|N|From Crystalline Tear.|
C A Pawn on the Eternal Board|QID|8519|QO|1|M|29.0,92.1|Z|1451; Silithus|LVL|60|N|The War of the Shifting Sands No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of quest area 8519)|
T A Pawn on the Eternal Board|QID|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
A The Charge of the Dragonflights|QID|8555|PRE|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|From Anachronos.|
T The Charge of the Dragonflights|QID|8555|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
A Into The Temple of Atal'Hakkar|QID|1475|PRE|1469|M|69.5,40.4|Z|1453; Stormwind City|FACTION|Alliance|LVL|39|N|From Brohann Caskbelly. No exact spot on the wiki. Brohann Caskbelly is a dwarf quest giver located in the Dwarven District of Stormwind City. (location: cmangos/classic-db spawn of npc 5384)|
A The Azure Key|QID|8236|PRE|8235|M|29.2,40.2|Z|1447; Azshara|C|Rogue|LVL|50|N|From Archmage Xylem. (location: server spawn data and community quest database agree)|
A Blood of Morphaz|QID|8257|PRE|8256|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|From Ogtinc. (location: wiki revision 4096011)|
A A Better Ingredient|QID|9053|PRE|9051|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|From Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9619)|
A Jammal'an the Prophet|QID|1446|M|33.0,75.0|Z|1425; The Hinterlands|LVL|38|N|From Atal'ai Exile. (location: wiki revision 2361000)|
A The God Hakkar|QID|3528|PRE|4787|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
A The Essence of Eranikus|QID|3373|Z|1435; Swamp of Sorrows|LVL|48|N|From Essence of Eranikus. No exact spot on the wiki. Comes from Shade of Eranikus. Shade of Eranikus is an elite ghostly dragon boss found in the Temple of Atal'Hakkar.|
A Eranikus, Tyrant of the Dream|QID|8733|PRE|8555|M|27.4,44.6|Z|1438; Teldrassil|LVL|60|N|From Malfurion Stormrage.|
D Enter Temple of Atal'Hakkar|M|76.9,43.9|Z|1435; Swamp of Sorrows|N|The entrance to Temple of Atal'Hakkar (Pool of Tears, Swamp of Sorrows). (location: Blizzard Map table, where a ghost returns to the instance)|
C Into The Temple of Atal'Hakkar|QID|1475|QO|1|L|6288 10|M|76.1,47.4|Z|1435; Swamp of Sorrows|FACTION|Alliance|LVL|39|N|Atal'ai Tablet (10). No exact spot on the wiki. The Atal'ai Tablets are located in the Temple of Atal'Hakkar. (location: community quest database spawn of object 37099, drops item 6288)|
C The Azure Key|QID|8236|QO|1|M|76.9,43.9|Z|1435; Swamp of Sorrows|C|Rogue|LVL|50|N|Azure Key. No exact spot on the wiki. Comes from Morphaz. Morphaz is a young green drake and member of the Wardens of the Dream found in the Temple of Atal'Hakkar. Inside Temple of Atal'Hakkar; the point is the entrance.|
C Blood of Morphaz|QID|8257|QO|1|M|76.9,43.9|Z|1435; Swamp of Sorrows|C|Priest|LVL|50|N|Blood of Morphaz. No exact spot on the wiki. Comes from Morphaz. Morphaz is a young green drake and member of the Wardens of the Dream found in the Temple of Atal'Hakkar. Inside Temple of Atal'Hakkar; the point is the entrance.|
C A Better Ingredient|QID|9053|QO|1|M|76.9,43.9|Z|1435; Swamp of Sorrows|C|Druid|LVL|50|N|Putrid Vine. No exact spot on the wiki. The Putrid Vine drops off Atal'alarion, a guardian at the bottom of the Temple of Atal'hakkar. Inside Temple of Atal'Hakkar; the point is the entrance.|
C Jammal'an the Prophet|QID|1446|QO|1|M|76.9,43.9|Z|1435; Swamp of Sorrows|LVL|38|N|Head of Jammal'an. No exact spot on the wiki. Comes from Jammal'an the Prophet. Jammal'an the Prophet is a jungle troll boss found in the Temple of Atal'Hakkar. Inside Temple of Atal'Hakkar; the point is the entrance.|
C The God Hakkar|QID|3528|QO|1|M|76.9,43.9|Z|1435; Swamp of Sorrows|U|10465|LVL|40|N|Filled Egg of Hakkar. Inside Temple of Atal'Hakkar; the point is the entrance.|
C The Essence of Eranikus|QID|3373|LVL|48|M|76.9,43.9|Z|1435; Swamp of Sorrows|N|Place the Essence of Eranikus in the Essence Font located in this lair in the Sunken Temple. Inside Temple of Atal'Hakkar; the point is the entrance.|
T Into The Temple of Atal'Hakkar|QID|1475|M|69.5,40.4|Z|1453; Stormwind City|FACTION|Alliance|LVL|39|N|To Brohann Caskbelly. No exact spot on the wiki. Brohann Caskbelly is a dwarf quest giver located in the Dwarven District of Stormwind City. (location: cmangos/classic-db spawn of npc 5384)|
T The Azure Key|QID|8236|M|84.3,17.7|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|To Lord Jorach Ravenholdt.|
T Blood of Morphaz|QID|8257|M|51.0,80.0|Z|1448; Felwood|C|Priest|LVL|50|N|To Greta Mosshoof. (location: the wiki's Emerald Sanctuary page; Greta Mosshoof's own page has no point)|
T A Better Ingredient|QID|9053|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|To Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9619)|
T Jammal'an the Prophet|QID|1446|M|33.0,75.0|Z|1425; The Hinterlands|LVL|38|N|To Atal'ai Exile. (location: wiki revision 2361000)|
T The God Hakkar|QID|3528|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
T The Essence of Eranikus|QID|3373|LVL|48|N|To Essence Font. No exact spot on the wiki. The Essence Font is located in the Temple of Atal'Hakkar.|
T Eranikus, Tyrant of the Dream|QID|8733|M|37.0,48.0|Z|1438; Teldrassil|LVL|60|N|To Forest Wisp.|
A The Essence of Eranikus|QID|3374|PRE|3373|U|10589|M|13.6,71.6|Z|1435; Swamp of Sorrows|LVL|50|N|From Oathstone of Ysera's Dragonflight; the item Oathstone of Ysera's Dragonflight starts it too. (point: the wiki's Lord Itharius page)|
C The Essence of Eranikus|QID|3374|QO|1|M|13.6,71.6|Z|1435; Swamp of Sorrows|LVL|50|N|Oathstone of Ysera's Dragonflight|
C The Essence of Eranikus|QID|3374|QO|2|Z|1435; Swamp of Sorrows|LVL|50|N|Chained Essence of Eranikus. No exact spot on the wiki. Comes from Shade of Eranikus. Shade of Eranikus is an elite ghostly dragon boss found in the Temple of Atal'Hakkar.|
T The Essence of Eranikus|QID|3374|M|13.6,71.6|Z|1435; Swamp of Sorrows|LVL|50|N|To Itharius.|
A The Lost Tablets of Mosh'aru|QID|5065|PRE|3528|M|66.9,24.0|Z|1446; Tanaris|LVL|46|N|From Prospector Ironboot. (location: wiki revision 4955158)|
C The Lost Tablets of Mosh'aru|QID|5065|QO|1|M|57.7,4.3|Z|1423; Eastern Plaguelands|LVL|46|N|Third Mosh'aru Tablet|
C The Lost Tablets of Mosh'aru|QID|5065|QO|2|M|58.6,6.1|Z|1423; Eastern Plaguelands|LVL|46|N|Fourth Mosh'aru Tablet|
T The Lost Tablets of Mosh'aru|QID|5065|M|66.9,24.0|Z|1446; Tanaris|LVL|46|N|To Prospector Ironboot. (location: wiki revision 4955158)|
A Tyrande and Remulos|QID|8734|PRE|8733|M|37.0,48.0|Z|1438; Teldrassil|LVL|60|N|From Forest Wisp.|
T Tyrande and Remulos|QID|8734|M|36.2,41.8|Z|1450; Moonglade|LVL|60|N|To Keeper Remulos.|
]==] })
R({ id="dungeon:forever:temple-of-atal-hakkar:Horde", name="Temple of Atal'Hakkar (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1435, faction="Horde", minlevel=38, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Screecher Spirits|QID|3520|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
C Screecher Spirits|QID|3520|QO|1|U|10699|M|46.8,48.5|Z|1444; Feralas|LVL|40|N|Screecher Spirits Collected (3). No exact spot on the wiki. Find and defeat vale screechers in southern and central Feralas, then wave my bramble over their fallen bodies. (location: community quest database spawn of npc 8612)|
T Screecher Spirits|QID|3520|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
A The Prophecy of Mosh'aru|QID|3527|PRE|3520|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
C The Prophecy of Mosh'aru|QID|3527|QO|1|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|First Mosh'aru Tablet (location: Blizzard map data for Zul'Farrak; Theka the Martyr's own page has no point)|
C The Prophecy of Mosh'aru|QID|3527|QO|2|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|Second Mosh'aru Tablet (location: Blizzard map data for Zul'Farrak; Hydromancer Velratha's own page has no point)|
T The Prophecy of Mosh'aru|QID|3527|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
A The Ancient Egg|QID|4787|PRE|3527|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
C The Ancient Egg|QID|4787|QO|1|M|57.5,86.7|Z|1425; The Hinterlands|LVL|40|N|Ancient Egg|
T The Ancient Egg|QID|4787|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
A Larion and Muigin|QID|4145|M|45.5,8.7|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|From Larion. No exact spot on the wiki. Larion is a dwarf located at Marshal's Refuge in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9118)|
C Larion and Muigin|QID|4145|QO|1|T|Bloodpetal Lasher|M|53.4,35.9|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|Bloodpetal Lasher slain (5)|
C Larion and Muigin|QID|4145|QO|2|T|Bloodpetal Trapper|M|23.2,57.9|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|Bloodpetal Trapper slain (5)|
C Larion and Muigin|QID|4145|QO|3|T|Bloodpetal Flayer|M|42.1,61.7|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|Bloodpetal Flayer slain (5)|
C Larion and Muigin|QID|4145|QO|4|T|Bloodpetal Thresher|M|67.2,34.8|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|Bloodpetal Thresher slain (5). No exact spot on the wiki. Bloodpetal Threshers are bloodpetals found in north-eastern Un'Goro Crater. (location: cmangos/classic-db spawn of npc 6511)|
T Larion and Muigin|QID|4145|M|45.5,8.7|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|To Larion. No exact spot on the wiki. Larion is a dwarf located at Marshal's Refuge in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9118)|
A Marvon's Workshop|QID|4147|PRE|4145|M|45.5,8.7|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|From Larion. No exact spot on the wiki. Larion is a dwarf located at Marshal's Refuge in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9118)|
T Marvon's Workshop|QID|4147|M|62.0,39.0|Z|1413; The Barrens|FACTION|Horde|LVL|47|N|To Liv Rizzlefix. (location: wiki revision 4169006)|
A A Simple Request|QID|8233|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|From Rogue Trainer. No coordinates on the wiki; the quest is in Hillsbrad Foothills.|
T A Simple Request|QID|8233|M|84.3,17.7|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|To Lord Jorach Ravenholdt.|
A Sealed Azure Bag|QID|8234|PRE|8233|M|84.3,17.7|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|From Lord Jorach Ravenholdt.|
C Sealed Azure Bag|QID|8234|QO|1|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|Sealed Azure Bag. No exact spot on the wiki. Retrieve the Sealed Azure Bag from the Timbermaw Shaman in Azshara.|
T Sealed Azure Bag|QID|8234|M|29.2,40.2|Z|1447; Azshara|C|Rogue|LVL|50|N|To Archmage Xylem. (location: server spawn data and community quest database agree)|
A Encoded Fragments|QID|8235|PRE|8234|M|29.2,40.2|Z|1447; Azshara|C|Rogue|LVL|50|N|From Archmage Xylem. (location: server spawn data and community quest database agree)|
C Encoded Fragments|QID|8235|QO|1|L|20023 10|M|71.7,29.5|Z|1447; Azshara|C|Rogue|LVL|50|N|Encoded Fragment (10). No exact spot on the wiki. The Encoded Fragments only dropped off the Forest Ooze creatures in Northeast and Southern Azshara. You'll find them in northeast Azshara. (location: community quest database spawn of npc 8766, drops item 20023)|
T Encoded Fragments|QID|8235|M|29.2,40.2|Z|1447; Azshara|C|Rogue|LVL|50|N|To Archmage Xylem. (location: server spawn data and community quest database agree)|
A Cenarion Aid|QID|8254|Z|1447; Azshara|C|Priest|LVL|50|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Azshara.|
T Cenarion Aid|QID|8254|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
A Of Coursers We Know|QID|8255|PRE|8254|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|From Ogtinc. (location: wiki revision 4096011)|
C Of Coursers We Know|QID|8255|QO|1|L|20027 4|M|39.2,69.2;59.2,28.7;39.2,69.2|Z|1447; Azshara|C|Priest|LVL|50|N|Healthy Courser Gland (4)|
T Of Coursers We Know|QID|8255|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
A The Ichor of Undeath|QID|8256|PRE|8255|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|From Ogtinc. (location: wiki revision 4096011)|
C The Ichor of Undeath|QID|8256|QO|1|M|17.3,70.7|Z|1447; Azshara|C|Priest|LVL|50|N|Ichor of Undeath. No exact spot on the wiki. The Ichor drop from Lingering Highborne ghosts that wander the Ruins of Eldarath, as well as the Shadowsong Shrine to the west. (location: community quest database spawn of npc 6116, drops item 7972)|
T The Ichor of Undeath|QID|8256|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
A Torwa Pathfinder|QID|9063|M|34.7,7.3|Z|1457; Darnassus|C|Druid|LVL|50|N|From Denatharion.|
T Torwa Pathfinder|QID|9063|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|To Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9619)|
A Bloodpetal Poison|QID|9052|PRE|9063|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|From Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9619)|
C Bloodpetal Poison|QID|9052|QO|1|L|22435 8|M|50.1,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|Gorishi Sting (8). No exact spot on the wiki. Comes from Gorishi Wasp. Gorishi Wasps are silithid wasps found at the Slithering Scar in Un'Goro Crater. (location: community quest database spawn of npc 6551, drops item 22435)|
C Bloodpetal Poison|QID|9052|QO|2|L|22434 8|M|44.6,42.5|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|Bloodcap (8) No coordinates on the wiki; the quest is in Un'Goro Crater. (location: community quest database spawn of object 164958, drops item 22434)|
T Bloodpetal Poison|QID|9052|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|To Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9619)|
A Toxic Test|QID|9051|PRE|9052|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|From Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9619)|
C Toxic Test|QID|9051|QO|1|U|22432|C|Druid|M|34.6,22.4|Z|1449; Un'Goro Crater|LVL|50|N|Devilsaur stabbed with barb No coordinates on the wiki. (location: community quest database spawn of npc 6498)|
T Toxic Test|QID|9051|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|To Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9619)|
A What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C What Tomorrow Brings|QID|8286|QO|1|Z|1451; Silithus|LVL|60|N|Discover the Brood of Nozdormu No coordinates on the wiki; the quest is in Silithus.|
T What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Only One May Rise|QID|8288|PRE|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C Only One May Rise|QID|8288|QO|1|LVL|60|N|Head of the Broodlord Lashlayer. No exact spot on the wiki. Comes from Broodlord Lashlayer. The wiki lists Broodlord Lashlayer at Halls of Strife, Blackwing Lair.|
T Only One May Rise|QID|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A The Path of the Righteous|QID|8301|PRE|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C The Path of the Righteous|QID|8301|QO|1|L|20384 200|U|20402|M|27.9,61.8|Z|1451; Silithus|LVL|60|N|Silithid Carapace Fragment (200) No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 11727, drops item 20384)|
T The Path of the Righteous|QID|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Anachronos|QID|8303|PRE|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
T Anachronos|QID|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
A Long Forgotten Memories|QID|8305|PRE|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|From Anachronos.|
C Long Forgotten Memories|QID|8305|LVL|60|N|Locate the Crystalline Tear in Silithus and gaze into its depths.|
T Long Forgotten Memories|QID|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|N|To Crystalline Tear.|
A A Pawn on the Eternal Board|QID|8519|PRE|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|N|From Crystalline Tear.|
C A Pawn on the Eternal Board|QID|8519|QO|1|M|29.0,92.1|Z|1451; Silithus|LVL|60|N|The War of the Shifting Sands No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of quest area 8519)|
T A Pawn on the Eternal Board|QID|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
A The Charge of the Dragonflights|QID|8555|PRE|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|From Anachronos.|
T The Charge of the Dragonflights|QID|8555|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
A The Sunken Temple|QID|3380|M|74.4,43.4|Z|1444; Feralas|FACTION|Horde|LVL|46|N|From Witch Doctor Uzer'i.|
A Zapper Fuel|QID|4146|PRE|4147|M|62.0,39.0|Z|1413; The Barrens|FACTION|Horde|LVL|47|N|From Liv Rizzlefix. (location: wiki revision 4169006)|
A The Azure Key|QID|8236|PRE|8235|M|29.2,40.2|Z|1447; Azshara|C|Rogue|LVL|50|N|From Archmage Xylem. (location: server spawn data and community quest database agree)|
A Blood of Morphaz|QID|8257|PRE|8256|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|From Ogtinc. (location: wiki revision 4096011)|
A A Better Ingredient|QID|9053|PRE|9051|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|From Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9619)|
A Jammal'an the Prophet|QID|1446|M|33.0,75.0|Z|1425; The Hinterlands|LVL|38|N|From Atal'ai Exile. (location: wiki revision 2361000)|
A The God Hakkar|QID|3528|PRE|4787|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
A The Essence of Eranikus|QID|3373|Z|1435; Swamp of Sorrows|LVL|48|N|From Essence of Eranikus. No exact spot on the wiki. Comes from Shade of Eranikus. Shade of Eranikus is an elite ghostly dragon boss found in the Temple of Atal'Hakkar.|
A Eranikus, Tyrant of the Dream|QID|8733|PRE|8555|M|27.4,44.6|Z|1438; Teldrassil|LVL|60|N|From Malfurion Stormrage.|
D Enter Temple of Atal'Hakkar|M|76.9,43.9|Z|1435; Swamp of Sorrows|N|The entrance to Temple of Atal'Hakkar (Pool of Tears, Swamp of Sorrows). (location: Blizzard Map table, where a ghost returns to the instance)|
C Zapper Fuel|QID|4146|QO|1|M|76.9,43.9|Z|1435; Swamp of Sorrows|U|11319|FACTION|Horde|LVL|47|N|Atal'ai Haze. No exact spot on the wiki. Comes from Murk Worm. Murk Worms are level 47-48 elite rock borers that could once be found in the Temple of Atal'Hakkar. Inside Temple of Atal'Hakkar; the point is the entrance.|
C The Azure Key|QID|8236|QO|1|M|76.9,43.9|Z|1435; Swamp of Sorrows|C|Rogue|LVL|50|N|Azure Key. No exact spot on the wiki. Comes from Morphaz. Morphaz is a young green drake and member of the Wardens of the Dream found in the Temple of Atal'Hakkar. Inside Temple of Atal'Hakkar; the point is the entrance.|
C Blood of Morphaz|QID|8257|QO|1|M|76.9,43.9|Z|1435; Swamp of Sorrows|C|Priest|LVL|50|N|Blood of Morphaz. No exact spot on the wiki. Comes from Morphaz. Morphaz is a young green drake and member of the Wardens of the Dream found in the Temple of Atal'Hakkar. Inside Temple of Atal'Hakkar; the point is the entrance.|
C A Better Ingredient|QID|9053|QO|1|M|76.9,43.9|Z|1435; Swamp of Sorrows|C|Druid|LVL|50|N|Putrid Vine. No exact spot on the wiki. The Putrid Vine drops off Atal'alarion, a guardian at the bottom of the Temple of Atal'hakkar. Inside Temple of Atal'Hakkar; the point is the entrance.|
C Jammal'an the Prophet|QID|1446|QO|1|M|76.9,43.9|Z|1435; Swamp of Sorrows|LVL|38|N|Head of Jammal'an. No exact spot on the wiki. Comes from Jammal'an the Prophet. Jammal'an the Prophet is a jungle troll boss found in the Temple of Atal'Hakkar. Inside Temple of Atal'Hakkar; the point is the entrance.|
C The God Hakkar|QID|3528|QO|1|M|76.9,43.9|Z|1435; Swamp of Sorrows|U|10465|LVL|40|N|Filled Egg of Hakkar. Inside Temple of Atal'Hakkar; the point is the entrance.|
C The Essence of Eranikus|QID|3373|LVL|48|M|76.9,43.9|Z|1435; Swamp of Sorrows|N|Place the Essence of Eranikus in the Essence Font located in this lair in the Sunken Temple. Inside Temple of Atal'Hakkar; the point is the entrance.|
T The Sunken Temple|QID|3380|M|52.7,45.9|Z|1446; Tanaris|FACTION|Horde|LVL|46|N|To Marvon Rivetseeker.|
T Zapper Fuel|QID|4146|M|45.5,8.7|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|To Larion. No exact spot on the wiki. Larion is a dwarf located at Marshal's Refuge in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9118)|
T The Azure Key|QID|8236|M|84.3,17.7|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|To Lord Jorach Ravenholdt.|
T Blood of Morphaz|QID|8257|M|51.0,80.0|Z|1448; Felwood|C|Priest|LVL|50|N|To Greta Mosshoof. (location: the wiki's Emerald Sanctuary page; Greta Mosshoof's own page has no point)|
T A Better Ingredient|QID|9053|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|To Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9619)|
T Jammal'an the Prophet|QID|1446|M|33.0,75.0|Z|1425; The Hinterlands|LVL|38|N|To Atal'ai Exile. (location: wiki revision 2361000)|
T The God Hakkar|QID|3528|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
T The Essence of Eranikus|QID|3373|LVL|48|N|To Essence Font. No exact spot on the wiki. The Essence Font is located in the Temple of Atal'Hakkar.|
T Eranikus, Tyrant of the Dream|QID|8733|M|37.0,48.0|Z|1438; Teldrassil|LVL|60|N|To Forest Wisp.|
A The Stone Circle|QID|3444|PRE|3380;3445|M|52.0,45.0|Z|1446; Tanaris|LVL|46|N|From Marvon Rivetseeker. (location: wiki revision 5359868)|
C The Stone Circle|QID|3444|QO|1|M|62.5,38.5|Z|1413; The Barrens|LVL|46|N|Stone Circle|
T The Stone Circle|QID|3444|M|52.0,45.0|Z|1446; Tanaris|LVL|46|N|To Marvon Rivetseeker. (location: wiki revision 5359868)|
A Bloodpetal Zapper|QID|4148|PRE|4146|M|45.5,8.7|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|From Larion. No exact spot on the wiki. Larion is a dwarf located at Marshal's Refuge in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9118)|
C Bloodpetal Zapper|QID|4148|M|32.4,42.0|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|For the zapper to work, it needs a sample of the target creature. Head out into the crater and collect a Bloodpetal Sprout. Then I can calibrate it to work on Muigin's little frien (location: community quest database spawn of npc 9167, drops item 11315)|
T Bloodpetal Zapper|QID|4148|M|45.5,8.7|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|To Larion. No exact spot on the wiki. Larion is a dwarf located at Marshal's Refuge in the Un'Goro Crater. (location: cmangos/classic-db spawn of npc 9118)|
A The Essence of Eranikus|QID|3374|PRE|3373|U|10589|M|13.6,71.6|Z|1435; Swamp of Sorrows|LVL|50|N|From Oathstone of Ysera's Dragonflight; the item Oathstone of Ysera's Dragonflight starts it too. (point: the wiki's Lord Itharius page)|
C The Essence of Eranikus|QID|3374|QO|1|M|13.6,71.6|Z|1435; Swamp of Sorrows|LVL|50|N|Oathstone of Ysera's Dragonflight|
C The Essence of Eranikus|QID|3374|QO|2|Z|1435; Swamp of Sorrows|LVL|50|N|Chained Essence of Eranikus. No exact spot on the wiki. Comes from Shade of Eranikus. Shade of Eranikus is an elite ghostly dragon boss found in the Temple of Atal'Hakkar.|
T The Essence of Eranikus|QID|3374|M|13.6,71.6|Z|1435; Swamp of Sorrows|LVL|50|N|To Itharius.|
A The Lost Tablets of Mosh'aru|QID|5065|PRE|3528|M|66.9,24.0|Z|1446; Tanaris|LVL|46|N|From Prospector Ironboot. (location: wiki revision 4955158)|
C The Lost Tablets of Mosh'aru|QID|5065|QO|1|M|57.7,4.3|Z|1423; Eastern Plaguelands|LVL|46|N|Third Mosh'aru Tablet|
C The Lost Tablets of Mosh'aru|QID|5065|QO|2|M|58.6,6.1|Z|1423; Eastern Plaguelands|LVL|46|N|Fourth Mosh'aru Tablet|
T The Lost Tablets of Mosh'aru|QID|5065|M|66.9,24.0|Z|1446; Tanaris|LVL|46|N|To Prospector Ironboot. (location: wiki revision 4955158)|
A Tyrande and Remulos|QID|8734|PRE|8733|M|37.0,48.0|Z|1438; Teldrassil|LVL|60|N|From Forest Wisp.|
T Tyrande and Remulos|QID|8734|M|36.2,41.8|Z|1450; Moonglade|LVL|60|N|To Keeper Remulos.|
]==] })
R({ id="dungeon:forever:maraudon:Alliance", name="Maraudon (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1443, faction="Alliance", minlevel=39, maxlevel=51, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Shadowshard Fragments|QID|7070|M|66.4,49.3|Z|1445; Dustwallow Marsh|FACTION|Alliance|LVL|39|N|From Archmage Tervosh. (location: the wiki's Theramore Isle page; Archmage Tervosh's own page has no point) (location: server spawn data and community quest database agree)|
A Twisted Evils|QID|7028|M|62.0,40.0|Z|1443; Desolace|LVL|41|N|From Willow.|
A Vyletongue Corruption|QID|7041|M|64.9,9.4|Z|1443; Desolace|FACTION|Alliance|LVL|41|N|From Talendria. (location: Blizzard map data for Nijel's Point; Talendria's own page has no point)|
A The Pariah's Instructions|QID|7067|M|46.4,86.6|Z|1443; Desolace|LVL|39|N|From Centaur Pariah.|
A Legends of Maraudon|QID|7044|M|32.1,64.0|Z|1443; Desolace|LVL|41|N|From Cavindra. (location: server spawn data and community quest database agree)|
A Corruption of Earth and Seed|QID|7065|M|63.8,10.6|Z|1443; Desolace|FACTION|Alliance|LVL|45|N|From Keeper Marandis.|
D Enter Maraudon|M|29.1,62.9|Z|1443; Desolace|N|The entrance to Maraudon (Valley of Spears, Desolace). (location: Blizzard Map table, where a ghost returns to the instance)|
C Shadowshard Fragments|QID|7070|QO|1|L|17756 10|M|27.2,57.7|Z|1443; Desolace|FACTION|Alliance|LVL|39|N|Shadowshard Fragment (10). No exact spot on the wiki. Comes from Shadowshard Rumbler. Shadowshard Rumblers are earth elementals located in the upper Wicked Tunnels in Desolace. (location: community quest database spawn of npc 11777, drops item 17756)|
C Twisted Evils|QID|7028|QO|1|L|17684 15|M|28.1,62.4|Z|1443; Desolace|LVL|41|N|Theradric Crystal Carving (15). No exact spot on the wiki. Willow (the quest giver and finisher) can be found in Kormek's Hut, NE of the Kodo Graveyard, outside of the walled area on the map. (location: community quest database spawn of npc 13718, drops item 17684)|
C Vyletongue Corruption|QID|7041|QO|1|U|17693|M|33.2,65.7|Z|1443; Desolace|FACTION|Alliance|LVL|41|N|Vylestem Vines healed (8). No exact spot on the wiki. Vylestem Vines can be found in Maraudon. (location: community quest database spawn of object 178907, drops item 17696)|
C Vyletongue Corruption|QID|7041|QO|2|M|33.2,65.7|Z|1443; Desolace|FACTION|Alliance|LVL|41|N|Filled Cerulean Vial. No exact spot on the wiki. Fill the Coated Cerulean Vial at the orange crystal pool in Maraudon. (location: community quest database spawn of object 178907, drops item 17696)|
C The Pariah's Instructions|QID|7067|QO|1|M|29.1,62.9|Z|1443; Desolace|U|17781|LVL|39|N|Amulet of Union. Inside Maraudon; the point is the entrance.|
C The Pariah's Instructions|QID|7067|QO|2|M|29.1,62.9|Z|1443; Desolace|LVL|39|N|Amulet of Spirits. No exact spot on the wiki. Comes from The Nameless Prophet. The Nameless Prophet is a centaur located in the tunnels outside Maraudon in Desolace. Inside Maraudon; the point is the entrance.|
C Legends of Maraudon|QID|7044|QO|1|M|29.1,62.9|Z|1443; Desolace|LVL|41|N|Celebrian Diamond. No exact spot on the wiki. Comes from Lord Vyletongue. The wiki lists Lord Vyletongue at Vyletongue Seat, Maraudon. Inside Maraudon; the point is the entrance.|
C Legends of Maraudon|QID|7044|QO|2|M|29.1,62.9|Z|1443; Desolace|LVL|41|N|Celebrian Rod. No exact spot on the wiki. Comes from Noxxion. The wiki lists Noxxion at Noxious Hollow, Maraudon. Inside Maraudon; the point is the entrance.|
T Legends of Maraudon|QID|7044|LVL|41|M|29.1,62.9|Z|1443; Desolace|N|To Celebras the Redeemed. Inside Maraudon; the point is the entrance.|
A The Scepter of Celebras|QID|7046|PRE|7044|M|29.1,62.9|Z|1443; Desolace|LVL|41|N|From Celebras the Redeemed. Inside Maraudon; the point is the entrance.|
C The Scepter of Celebras|QID|7046|QO|1|M|29.1,62.9|Z|1443; Desolace|LVL|41|N|Create the Scepter of Celebras. No exact spot on the wiki. Celebras the Redeemed appears after you kill Celebras the Cursed, in the area between the purple and orange parts of outer Maraudon. Inside Maraudon; the point is the entrance.|
T The Scepter of Celebras|QID|7046|LVL|41|M|29.1,62.9|Z|1443; Desolace|N|To Celebras the Redeemed. Inside Maraudon; the point is the entrance.|
C Corruption of Earth and Seed|QID|7065|QO|1|M|29.1,62.9|Z|1443; Desolace|T|Princess Theradras (tactics)|FACTION|Alliance|LVL|45|N|Princess Theradras slain. No exact spot on the wiki. Princess Theradras is the final boss in Maraudon. Inside Maraudon; the point is the entrance.|
A Seeds of Life|QID|7066|LVL|39|M|29.1,62.9|Z|1443; Desolace|N|From Zaetar's Spirit. No exact spot on the wiki. Zaetar's Spirit can be found at Zaetar's Grave in Maraudon. Inside Maraudon; the point is the entrance.|
T Shadowshard Fragments|QID|7070|M|66.4,49.3|Z|1445; Dustwallow Marsh|FACTION|Alliance|LVL|39|N|To Archmage Tervosh. (location: the wiki's Theramore Isle page; Archmage Tervosh's own page has no point) (location: server spawn data and community quest database agree)|
T Twisted Evils|QID|7028|M|62.0,40.0|Z|1443; Desolace|LVL|41|N|To Willow.|
T Vyletongue Corruption|QID|7041|M|64.9,9.4|Z|1443; Desolace|FACTION|Alliance|LVL|41|N|To Talendria. (location: Blizzard map data for Nijel's Point; Talendria's own page has no point)|
T The Pariah's Instructions|QID|7067|M|46.4,86.6|Z|1443; Desolace|LVL|39|N|To Centaur Pariah.|
T Corruption of Earth and Seed|QID|7065|M|63.8,10.6|Z|1443; Desolace|FACTION|Alliance|LVL|45|N|To Keeper Marandis.|
T Seeds of Life|QID|7066|M|36.2,41.8|Z|1450; Moonglade|LVL|39|N|To Keeper Remulos.|
]==] })
R({ id="dungeon:forever:maraudon:Horde", name="Maraudon (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1443, faction="Horde", minlevel=39, maxlevel=51, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Shadowshard Fragments|QID|7068|M|39.2,86.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|39|N|From Uthel'nay. No exact spot on the wiki. Uthel'nay is a jungle troll mage trainer located in the Valley of Spirits in Orgrimmar. (location: cmangos/classic-db spawn of npc 7311)|
A Twisted Evils|QID|7028|M|62.0,40.0|Z|1443; Desolace|LVL|41|N|From Willow.|
A Vyletongue Corruption|QID|7029|M|26.0,75.0|Z|1443; Desolace|FACTION|Horde|LVL|41|N|From Vark Battlescar. (location: the wiki's Shadowprey Village page; Vark Battlescar's own page has no point)|
A The Pariah's Instructions|QID|7067|M|46.4,86.6|Z|1443; Desolace|LVL|39|N|From Centaur Pariah.|
A Legends of Maraudon|QID|7044|M|32.1,64.0|Z|1443; Desolace|LVL|41|N|From Cavindra. (location: server spawn data and community quest database agree)|
A Corruption of Earth and Seed|QID|7064|M|26.0,77.0|Z|1443; Desolace|FACTION|Horde|LVL|45|N|From Selendra.|
D Enter Maraudon|M|29.1,62.9|Z|1443; Desolace|N|The entrance to Maraudon (Valley of Spears, Desolace). (location: Blizzard Map table, where a ghost returns to the instance)|
C Shadowshard Fragments|QID|7068|QO|1|L|17756 10|M|27.2,57.7|Z|1443; Desolace|FACTION|Horde|LVL|39|N|Shadowshard Fragment (10). No exact spot on the wiki. Comes from Shadowshard Rumbler. Shadowshard Rumblers are earth elementals located in the upper Wicked Tunnels in Desolace. (location: community quest database spawn of npc 11777, drops item 17756)|
C Twisted Evils|QID|7028|QO|1|L|17684 15|M|28.1,62.4|Z|1443; Desolace|LVL|41|N|Theradric Crystal Carving (15). No exact spot on the wiki. Willow (the quest giver and finisher) can be found in Kormek's Hut, NE of the Kodo Graveyard, outside of the walled area on the map. (location: community quest database spawn of npc 13718, drops item 17684)|
C Vyletongue Corruption|QID|7029|QO|1|U|17693|M|33.2,65.7|Z|1443; Desolace|FACTION|Horde|LVL|41|N|Vylestem Vines healed (8). No exact spot on the wiki. Vylestem Vines can be found in Maraudon. (location: community quest database spawn of object 178907, drops item 17696)|
C Vyletongue Corruption|QID|7029|QO|2|M|33.2,65.7|Z|1443; Desolace|FACTION|Horde|LVL|41|N|Filled Cerulean Vial. No exact spot on the wiki. Fill the Coated Cerulean Vial at the orange crystal pool in Maraudon. (location: community quest database spawn of object 178907, drops item 17696)|
C The Pariah's Instructions|QID|7067|QO|1|M|29.1,62.9|Z|1443; Desolace|U|17781|LVL|39|N|Amulet of Union. Inside Maraudon; the point is the entrance.|
C The Pariah's Instructions|QID|7067|QO|2|M|29.1,62.9|Z|1443; Desolace|LVL|39|N|Amulet of Spirits. No exact spot on the wiki. Comes from The Nameless Prophet. The Nameless Prophet is a centaur located in the tunnels outside Maraudon in Desolace. Inside Maraudon; the point is the entrance.|
C Legends of Maraudon|QID|7044|QO|1|M|29.1,62.9|Z|1443; Desolace|LVL|41|N|Celebrian Diamond. No exact spot on the wiki. Comes from Lord Vyletongue. The wiki lists Lord Vyletongue at Vyletongue Seat, Maraudon. Inside Maraudon; the point is the entrance.|
C Legends of Maraudon|QID|7044|QO|2|M|29.1,62.9|Z|1443; Desolace|LVL|41|N|Celebrian Rod. No exact spot on the wiki. Comes from Noxxion. The wiki lists Noxxion at Noxious Hollow, Maraudon. Inside Maraudon; the point is the entrance.|
T Legends of Maraudon|QID|7044|LVL|41|M|29.1,62.9|Z|1443; Desolace|N|To Celebras the Redeemed. Inside Maraudon; the point is the entrance.|
A The Scepter of Celebras|QID|7046|PRE|7044|M|29.1,62.9|Z|1443; Desolace|LVL|41|N|From Celebras the Redeemed. Inside Maraudon; the point is the entrance.|
C The Scepter of Celebras|QID|7046|QO|1|M|29.1,62.9|Z|1443; Desolace|LVL|41|N|Create the Scepter of Celebras. No exact spot on the wiki. Celebras the Redeemed appears after you kill Celebras the Cursed, in the area between the purple and orange parts of outer Maraudon. Inside Maraudon; the point is the entrance.|
T The Scepter of Celebras|QID|7046|LVL|41|M|29.1,62.9|Z|1443; Desolace|N|To Celebras the Redeemed. Inside Maraudon; the point is the entrance.|
C Corruption of Earth and Seed|QID|7064|QO|1|M|29.1,62.9|Z|1443; Desolace|T|Princess Theradras (tactics)|FACTION|Horde|LVL|45|N|Princess Theradras slain. No exact spot on the wiki. Princess Theradras is the final boss in Maraudon. Inside Maraudon; the point is the entrance.|
A Seeds of Life|QID|7066|LVL|39|M|29.1,62.9|Z|1443; Desolace|N|From Zaetar's Spirit. No exact spot on the wiki. Zaetar's Spirit can be found at Zaetar's Grave in Maraudon. Inside Maraudon; the point is the entrance.|
T Shadowshard Fragments|QID|7068|M|39.2,86.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|39|N|To Uthel'nay. No exact spot on the wiki. Uthel'nay is a jungle troll mage trainer located in the Valley of Spirits in Orgrimmar. (location: cmangos/classic-db spawn of npc 7311)|
T Twisted Evils|QID|7028|M|62.0,40.0|Z|1443; Desolace|LVL|41|N|To Willow.|
T Vyletongue Corruption|QID|7029|M|26.0,75.0|Z|1443; Desolace|FACTION|Horde|LVL|41|N|To Vark Battlescar. (location: the wiki's Shadowprey Village page; Vark Battlescar's own page has no point)|
T The Pariah's Instructions|QID|7067|M|46.4,86.6|Z|1443; Desolace|LVL|39|N|To Centaur Pariah.|
T Corruption of Earth and Seed|QID|7064|M|26.0,77.0|Z|1443; Desolace|FACTION|Horde|LVL|45|N|To Selendra.|
T Seeds of Life|QID|7066|M|36.2,41.8|Z|1450; Moonglade|LVL|39|N|To Keeper Remulos.|
]==] })
R({ id="dungeon:forever:zul-farrak:Alliance", name="Zul'Farrak (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1446, faction="Alliance", minlevel=40, maxlevel=50, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Screecher Spirits|QID|3520|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
C Screecher Spirits|QID|3520|QO|1|U|10699|M|46.8,48.5|Z|1444; Feralas|LVL|40|N|Screecher Spirits Collected (3). No exact spot on the wiki. Find and defeat vale screechers in southern and central Feralas, then wave my bramble over their fallen bodies. (location: community quest database spawn of npc 8612)|
T Screecher Spirits|QID|3520|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
A Witherbark Cages|QID|2988|M|14.7,50.5|Z|1425; The Hinterlands|FACTION|Alliance|LVL|40|N|From Gryphon Master Talonaxe. (location: Blizzard map data for Aerie Peak; Gryphon Master Talonaxe's own page has no point)|
C Witherbark Cages|QID|2988|QO|1|M|23.2,58.6|Z|1425; The Hinterlands|FACTION|Alliance|LVL|40|N|Check First Cage (location: wiki revision 1577774)|
C Witherbark Cages|QID|2988|QO|2|M|23.1,58.6|Z|1425; The Hinterlands|FACTION|Alliance|LVL|40|N|Check Second Cage (location: wiki revision 2787247)|
C Witherbark Cages|QID|2988|QO|3|M|32.0,57.5|Z|1425; The Hinterlands|FACTION|Alliance|LVL|40|N|Check Third Cage (location: wiki revision 150376)|
T Witherbark Cages|QID|2988|M|14.7,50.5|Z|1425; The Hinterlands|FACTION|Alliance|LVL|40|N|To Gryphon Master Talonaxe. (location: Blizzard map data for Aerie Peak; Gryphon Master Talonaxe's own page has no point)|
A The Brassbolts Brothers|QID|2769|M|67.0,46.0|Z|1455; Ironforge|FACTION|Alliance|LVL|40|N|From Klockmort Spannerspan.|
T The Brassbolts Brothers|QID|2769|M|78.1,77.1|Z|1441; Thousand Needles|FACTION|Alliance|LVL|40|N|To Wizzle Brassbolts. No exact spot on the wiki. Speak with Wizzle Brassbolts in the Shimmering Flats. (location: cmangos/classic-db spawn of npc 4453)|
A The Altar of Zul|QID|2989|PRE|2988|M|14.7,50.5|Z|1425; The Hinterlands|FACTION|Alliance|LVL|40|N|From Gryphon Master Talonaxe. (location: Blizzard map data for Aerie Peak; Gryphon Master Talonaxe's own page has no point)|
C The Altar of Zul|QID|2989|QO|1|M|49.0,68.0|Z|1425; The Hinterlands|FACTION|Alliance|LVL|40|N|Search the Altar of Zul|
T The Altar of Zul|QID|2989|M|14.7,50.5|Z|1425; The Hinterlands|FACTION|Alliance|LVL|40|N|To Gryphon Master Talonaxe. (location: Blizzard map data for Aerie Peak; Gryphon Master Talonaxe's own page has no point)|
A Thadius Grimshade|QID|2990|PRE|2989|M|14.7,50.5|Z|1425; The Hinterlands|FACTION|Alliance|LVL|40|N|From Gryphon Master Talonaxe. (location: Blizzard map data for Aerie Peak; Gryphon Master Talonaxe's own page has no point)|
T Thadius Grimshade|QID|2990|M|65.0,19.0|Z|1419; Blasted Lands|FACTION|Alliance|LVL|40|N|To Thadius Grimshade. (location: the wiki's Nethergarde Keep page; Thadius Grimshade's own page has no point)|
A Tran'rek|QID|2864|M|26.9,77.2|Z|1434; Stranglethorn Vale|LVL|40|N|From Krazek. (location: Blizzard map data for Nesingwary's Expedition; Krazek's own page has no point) (location: server spawn data and community quest database agree)|
A Troll Temper|QID|3042|M|51.0,27.0|Z|1446; Tanaris|LVL|40|N|From Trenton Lighthammer. (location: the wiki's Gadgetzan page; Trenton Lighthammer's own page has no point)|
A Tabetha's Task|QID|2861|M|27.0,8.0|Z|1455; Ironforge|LVL|40|N|From Bati.|
A Divino-matic Rod|QID|2768|M|51.0,27.0|Z|1446; Tanaris|LVL|40|N|From Chief Engineer Bilgewhizzle. (location: the wiki's Gadgetzan page; Chief Engineer Bilgewhizzle's own page has no point)|
A Nekrum's Medallion|QID|2991|PRE|2990|M|65.0,19.0|Z|1419; Blasted Lands|FACTION|Alliance|LVL|40|N|From Thadius Grimshade. (location: the wiki's Nethergarde Keep page; Thadius Grimshade's own page has no point)|
A The Prophecy of Mosh'aru|QID|3527|PRE|3520|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
A Gahz'rilla|QID|2770|PRE|2769|M|78.1,77.1|Z|1441; Thousand Needles|LVL|40|N|From Wizzle Brassbolts. No coordinates on the wiki; the quest is in Thousand Needles. (location: cmangos/classic-db spawn of npc 4453)|
D Enter Zul'Farrak|M|38.7,19.9|Z|1446; Tanaris|N|The entrance to Zul'Farrak (Sandsorrow Watch, Tanaris). (location: Blizzard Map table, where a ghost returns to the instance)|
T Tran'rek|QID|2864|M|51.6,26.8|Z|1446; Tanaris|LVL|40|N|To Tran'rek. (location: Blizzard map data for Zul'Farrak; Tran'rek's own page has no point) (location: server spawn data and community quest database agree)|
A Scarab Shells|QID|2865|PRE|2864|M|51.6,26.8|Z|1446; Tanaris|LVL|40|N|From Tran'rek. (location: Blizzard map data for Zul'Farrak; Tran'rek's own page has no point) (location: server spawn data and community quest database agree)|
C Scarab Shells|QID|2865|QO|1|M|38.7,19.9|Z|1446; Tanaris|L|9238 5|LVL|40|N|Uncracked Scarab Shell (5). Inside Zul'Farrak; the point is the entrance.|
C Troll Temper|QID|3042|QO|1|M|38.7,19.9|Z|1446; Tanaris|L|9523 20|LVL|40|N|Troll Temper (20). Inside Zul'Farrak; the point is the entrance.|
C Divino-matic Rod|QID|2768|QO|1|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|Divino-Matic Rod (location: Blizzard map data for Zul'Farrak; Sergeant Bly's own page has no point)|
C Nekrum's Medallion|QID|2991|QO|1|M|37.4,12.7|Z|1446; Tanaris|FACTION|Alliance|LVL|40|N|Nekrum's Medallion (location: Blizzard map data for Zul'Farrak; Nekrum Gutchewer's own page has no point)|
C The Prophecy of Mosh'aru|QID|3527|QO|1|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|First Mosh'aru Tablet (location: Blizzard map data for Zul'Farrak; Theka the Martyr's own page has no point)|
C The Prophecy of Mosh'aru|QID|3527|QO|2|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|Second Mosh'aru Tablet (location: Blizzard map data for Zul'Farrak; Hydromancer Velratha's own page has no point)|
C Gahz'rilla|QID|2770|QO|1|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|Gahz'rilla's Electrified Scale (location: Blizzard map data for Zul'Farrak; Gahz'rilla's own page has no point)|
T Troll Temper|QID|3042|M|51.0,27.0|Z|1446; Tanaris|LVL|40|N|To Trenton Lighthammer. (location: the wiki's Gadgetzan page; Trenton Lighthammer's own page has no point)|
T Tabetha's Task|QID|2861|M|46.0,57.0|Z|1445; Dustwallow Marsh|LVL|40|N|To Tabetha. (location: wiki revision 1587198)|
T Divino-matic Rod|QID|2768|M|51.0,27.0|Z|1446; Tanaris|LVL|40|N|To Chief Engineer Bilgewhizzle. (location: the wiki's Gadgetzan page; Chief Engineer Bilgewhizzle's own page has no point)|
T Nekrum's Medallion|QID|2991|M|65.0,19.0|Z|1419; Blasted Lands|FACTION|Alliance|LVL|40|N|To Thadius Grimshade. (location: the wiki's Nethergarde Keep page; Thadius Grimshade's own page has no point)|
T The Prophecy of Mosh'aru|QID|3527|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
T Gahz'rilla|QID|2770|M|78.1,77.1|Z|1441; Thousand Needles|LVL|40|N|To Wizzle Brassbolts. No exact spot on the wiki. Bring Gahz'rilla's Electrified Scale to Wizzle Brassbolts in the Shimmering Flats. (location: cmangos/classic-db spawn of npc 4453)|
T Scarab Shells|QID|2865|M|51.6,26.8|Z|1446; Tanaris|LVL|40|N|To Tran'rek. (location: Blizzard map data for Zul'Farrak; Tran'rek's own page has no point) (location: server spawn data and community quest database agree)|
A Tiara of the Deep|QID|2846|PRE|2861|M|46.0,57.0|Z|1445; Dustwallow Marsh|LVL|40|N|From Tabetha. (location: wiki revision 1587198)|
D Enter Zul'Farrak again|M|38.7,19.9|Z|1446; Tanaris|N|The entrance to Zul'Farrak (Sandsorrow Watch, Tanaris). (location: Blizzard Map table, where a ghost returns to the instance)|
C Tiara of the Deep|QID|2846|QO|1|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|Tiara of the Deep (location: Blizzard map data for Zul'Farrak; Hydromancer Velratha's own page has no point)|
T Tiara of the Deep|QID|2846|M|46.0,57.0|Z|1445; Dustwallow Marsh|LVL|40|N|To Tabetha. (location: wiki revision 1587198)|
A The Divination|QID|2992|PRE|2991|M|65.0,19.0|Z|1419; Blasted Lands|FACTION|Alliance|LVL|41|N|From Thadius Grimshade. (location: the wiki's Nethergarde Keep page; Thadius Grimshade's own page has no point)|
C The Divination|QID|2992|QO|1|M|65.0,19.0|Z|1419; Blasted Lands|FACTION|Alliance|LVL|41|N|Wait for Grimshade to finish (location: the wiki's Nethergarde Keep page; Thadius Grimshade's own page has no point)|
T The Divination|QID|2992|M|65.0,19.0|Z|1419; Blasted Lands|FACTION|Alliance|LVL|41|N|To Thadius Grimshade. (location: the wiki's Nethergarde Keep page; Thadius Grimshade's own page has no point)|
A The Ancient Egg|QID|4787|PRE|3527|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
C The Ancient Egg|QID|4787|QO|1|M|57.5,86.7|Z|1425; The Hinterlands|LVL|40|N|Ancient Egg|
T The Ancient Egg|QID|4787|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
]==] })
R({ id="dungeon:forever:zul-farrak:Horde", name="Zul'Farrak (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1446, faction="Horde", minlevel=40, maxlevel=50, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Venom Bottles|QID|2933|M|23.5,58.8|Z|1425; The Hinterlands|FACTION|Horde|LVL|40|N|From Venom Bottle. No coordinates on the wiki; the quest is in The Hinterlands. (location: cmangos/classic-db spawn of object 142702)|
T Venom Bottles|QID|2933|M|61.4,19.2|Z|1424; Hillsbrad Foothills|FACTION|Horde|LVL|40|N|To Apothecary Lydon.|
A Screecher Spirits|QID|3520|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
C Screecher Spirits|QID|3520|QO|1|U|10699|M|46.8,48.5|Z|1444; Feralas|LVL|40|N|Screecher Spirits Collected (3). No exact spot on the wiki. Find and defeat vale screechers in southern and central Feralas, then wave my bramble over their fallen bodies. (location: community quest database spawn of npc 8612)|
T Screecher Spirits|QID|3520|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
A Undamaged Venom Sac|QID|2934|PRE|2933|M|61.4,19.2|Z|1424; Hillsbrad Foothills|FACTION|Horde|LVL|40|N|From Apothecary Lydon.|
C Undamaged Venom Sac|QID|2934|QO|1|M|28.9,71.1|Z|1425; The Hinterlands|FACTION|Horde|LVL|40|N|Undamaged Venom Sac|
T Undamaged Venom Sac|QID|2934|M|61.4,19.2|Z|1424; Hillsbrad Foothills|FACTION|Horde|LVL|40|N|To Apothecary Lydon.|
A Consult Master Gadrin|QID|2935|PRE|2934|M|61.4,19.2|Z|1424; Hillsbrad Foothills|FACTION|Horde|LVL|40|N|From Apothecary Lydon.|
T Consult Master Gadrin|QID|2935|M|56.0,75.0|Z|1411; Durotar|FACTION|Horde|LVL|40|N|To Master Gadrin. (location: wiki revision 2595223)|
A Tran'rek|QID|2864|M|26.9,77.2|Z|1434; Stranglethorn Vale|LVL|40|N|From Krazek. (location: Blizzard map data for Nesingwary's Expedition; Krazek's own page has no point) (location: server spawn data and community quest database agree)|
A The Spider God|QID|2936|PRE|2935|M|56.0,75.0|Z|1411; Durotar|FACTION|Horde|LVL|40|N|From Master Gadrin. (location: wiki revision 2595223)|
A Troll Temper|QID|3042|M|51.0,27.0|Z|1446; Tanaris|LVL|40|N|From Trenton Lighthammer. (location: the wiki's Gadgetzan page; Trenton Lighthammer's own page has no point)|
A Tabetha's Task|QID|2861|M|27.0,8.0|Z|1455; Ironforge|LVL|40|N|From Bati.|
A Divino-matic Rod|QID|2768|M|51.0,27.0|Z|1446; Tanaris|LVL|40|N|From Chief Engineer Bilgewhizzle. (location: the wiki's Gadgetzan page; Chief Engineer Bilgewhizzle's own page has no point)|
A The Prophecy of Mosh'aru|QID|3527|PRE|3520|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
A Gahz'rilla|QID|2770|PRE|2769|M|78.1,77.1|Z|1441; Thousand Needles|LVL|40|N|From Wizzle Brassbolts. No coordinates on the wiki; the quest is in Thousand Needles. (location: cmangos/classic-db spawn of npc 4453)|
D Enter Zul'Farrak|M|38.7,19.9|Z|1446; Tanaris|N|The entrance to Zul'Farrak (Sandsorrow Watch, Tanaris). (location: Blizzard Map table, where a ghost returns to the instance)|
T Tran'rek|QID|2864|M|51.6,26.8|Z|1446; Tanaris|LVL|40|N|To Tran'rek. (location: Blizzard map data for Zul'Farrak; Tran'rek's own page has no point) (location: server spawn data and community quest database agree)|
A Scarab Shells|QID|2865|PRE|2864|M|51.6,26.8|Z|1446; Tanaris|LVL|40|N|From Tran'rek. (location: Blizzard map data for Zul'Farrak; Tran'rek's own page has no point) (location: server spawn data and community quest database agree)|
C Scarab Shells|QID|2865|QO|1|M|38.7,19.9|Z|1446; Tanaris|L|9238 5|LVL|40|N|Uncracked Scarab Shell (5). Inside Zul'Farrak; the point is the entrance.|
C The Spider God|QID|2936|QO|1|M|38.7,19.9|Z|1446; Tanaris|FACTION|Horde|LVL|40|N|Find the Spider God's name. Inside Zul'Farrak; the point is the entrance.|
C Troll Temper|QID|3042|QO|1|M|38.7,19.9|Z|1446; Tanaris|L|9523 20|LVL|40|N|Troll Temper (20). Inside Zul'Farrak; the point is the entrance.|
C Divino-matic Rod|QID|2768|QO|1|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|Divino-Matic Rod (location: Blizzard map data for Zul'Farrak; Sergeant Bly's own page has no point)|
C The Prophecy of Mosh'aru|QID|3527|QO|1|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|First Mosh'aru Tablet (location: Blizzard map data for Zul'Farrak; Theka the Martyr's own page has no point)|
C The Prophecy of Mosh'aru|QID|3527|QO|2|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|Second Mosh'aru Tablet (location: Blizzard map data for Zul'Farrak; Hydromancer Velratha's own page has no point)|
C Gahz'rilla|QID|2770|QO|1|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|Gahz'rilla's Electrified Scale (location: Blizzard map data for Zul'Farrak; Gahz'rilla's own page has no point)|
T The Spider God|QID|2936|M|56.0,75.0|Z|1411; Durotar|FACTION|Horde|LVL|40|N|To Master Gadrin. (location: wiki revision 2595223)|
T Troll Temper|QID|3042|M|51.0,27.0|Z|1446; Tanaris|LVL|40|N|To Trenton Lighthammer. (location: the wiki's Gadgetzan page; Trenton Lighthammer's own page has no point)|
T Tabetha's Task|QID|2861|M|46.0,57.0|Z|1445; Dustwallow Marsh|LVL|40|N|To Tabetha. (location: wiki revision 1587198)|
T Divino-matic Rod|QID|2768|M|51.0,27.0|Z|1446; Tanaris|LVL|40|N|To Chief Engineer Bilgewhizzle. (location: the wiki's Gadgetzan page; Chief Engineer Bilgewhizzle's own page has no point)|
T The Prophecy of Mosh'aru|QID|3527|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
T Gahz'rilla|QID|2770|M|78.1,77.1|Z|1441; Thousand Needles|LVL|40|N|To Wizzle Brassbolts. No exact spot on the wiki. Bring Gahz'rilla's Electrified Scale to Wizzle Brassbolts in the Shimmering Flats. (location: cmangos/classic-db spawn of npc 4453)|
T Scarab Shells|QID|2865|M|51.6,26.8|Z|1446; Tanaris|LVL|40|N|To Tran'rek. (location: Blizzard map data for Zul'Farrak; Tran'rek's own page has no point) (location: server spawn data and community quest database agree)|
A Tiara of the Deep|QID|2846|PRE|2861|M|46.0,57.0|Z|1445; Dustwallow Marsh|LVL|40|N|From Tabetha. (location: wiki revision 1587198)|
D Enter Zul'Farrak again|M|38.7,19.9|Z|1446; Tanaris|N|The entrance to Zul'Farrak (Sandsorrow Watch, Tanaris). (location: Blizzard Map table, where a ghost returns to the instance)|
C Tiara of the Deep|QID|2846|QO|1|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|Tiara of the Deep (location: Blizzard map data for Zul'Farrak; Hydromancer Velratha's own page has no point)|
T Tiara of the Deep|QID|2846|M|46.0,57.0|Z|1445; Dustwallow Marsh|LVL|40|N|To Tabetha. (location: wiki revision 1587198)|
A The Ancient Egg|QID|4787|PRE|3527|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
C The Ancient Egg|QID|4787|QO|1|M|57.5,86.7|Z|1425; The Hinterlands|LVL|40|N|Ancient Egg|
T The Ancient Egg|QID|4787|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
A Summoning Shadra|QID|2937|PRE|2936|M|56.0,75.0|Z|1411; Durotar|FACTION|Horde|LVL|40|N|From Master Gadrin. (location: wiki revision 2595223)|
C Summoning Shadra|QID|2937|QO|1|U|9323|M|34.6,72.8|Z|1425; The Hinterlands|FACTION|Horde|LVL|40|N|Shadra's Venom|
T Summoning Shadra|QID|2937|M|61.4,19.2|Z|1424; Hillsbrad Foothills|FACTION|Horde|LVL|40|N|To Apothecary Lydon.|
]==] })
R({ id="dungeon:forever:blackrock-depths:Alliance", name="The Blackrock Depths (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1428, faction="Alliance", minlevel=48, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Overmaster Pyron|QID|4262|M|83.0,68.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Jalinda Sprig.|
C Overmaster Pyron|QID|4262|QO|1|T|Overmaster Pyron|M|21.3,13.4|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Overmaster Pyron slain. No exact spot on the wiki. The wiki lists Overmaster Pyron at Grinding Quarry, Blackrock Mountain. (location: cmangos/classic-db spawn of npc 9026)|
T Overmaster Pyron|QID|4262|M|83.0,68.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Jalinda Sprig.|
A The Smoldering Ruins of Thaurissan|QID|3702|M|38.4,55.3|Z|1455; Ironforge|FACTION|Alliance|LVL|50|N|From Royal Historian Archesonus. No exact spot on the wiki. Royal Historian Archesonus is a dwarf located in the High Seat in Ironforge. (location: cmangos/classic-db spawn of npc 8879)|
C The Smoldering Ruins of Thaurissan|QID|3702|M|38.4,55.3|Z|1455; Ironforge|FACTION|Alliance|LVL|50|N|Listen to Royal Historian Archesonus recant the history of Thaurissan. (location: community quest database spawn of npc 8879)|
T The Smoldering Ruins of Thaurissan|QID|3702|M|38.4,55.3|Z|1455; Ironforge|FACTION|Alliance|LVL|50|N|To Royal Historian Archesonus. No exact spot on the wiki. Royal Historian Archesonus is a dwarf located in the High Seat in Ironforge. (location: cmangos/classic-db spawn of npc 8879)|
A The Smoldering Ruins of Thaurissan|QID|3701|PRE|3702|M|38.4,55.3|Z|1455; Ironforge|FACTION|Alliance|LVL|50|N|From Royal Historian Archesonus. No exact spot on the wiki. Royal Historian Archesonus is a dwarf located in the High Seat in Ironforge. (location: cmangos/classic-db spawn of npc 8879)|
C The Smoldering Ruins of Thaurissan|QID|3701|QO|1|Z|1455; Ironforge|FACTION|Alliance|LVL|50|N|Information Recovered (12). No exact spot on the wiki. Venture to the smoldering ruins of Thaurissan in the Burning Steppes and gather as much information as possible.|
T The Smoldering Ruins of Thaurissan|QID|3701|M|38.4,55.3|Z|1455; Ironforge|FACTION|Alliance|LVL|50|N|To Royal Historian Archesonus. No exact spot on the wiki. Royal Historian Archesonus is a dwarf located in the High Seat in Ironforge. (location: cmangos/classic-db spawn of npc 8879)|
A Dragonkin Menace|QID|4182|M|85.8,68.9|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Helendis Riverhorn.|
C Dragonkin Menace|QID|4182|QO|1|T|Black Broodling|M|87.8,33.4|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Black Broodling slain (15) (location: server spawn data and community quest database agree)|
C Dragonkin Menace|QID|4182|QO|2|T|Black Dragonspawn|M|87.2,39.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Black Dragonspawn slain (10) No coordinates on the wiki; the quest is in Burning Steppes. (location: cmangos/classic-db spawn of npc 7040)|
C Dragonkin Menace|QID|4182|QO|3|T|Black Wyrmkin|M|54.4,58.5|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Black Wyrmkin slain (4)|
C Dragonkin Menace|QID|4182|QO|4|T|Black Drake (Burning Steppes)|M|90.3,44.1|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Black Drake slain|
T Dragonkin Menace|QID|4182|M|85.8,68.9|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Helendis Riverhorn.|
A The True Masters|QID|4183|PRE|4182|M|85.8,68.9|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Helendis Riverhorn.|
T The True Masters|QID|4183|M|24.9,44.4|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|48|N|To Magistrate Solomon. No exact spot on the wiki. Magistrate Solomon is a human quest giver located in the Lakeshire Town Hall in the Redridge Mountains. (location: cmangos/classic-db spawn of npc 344)|
A The True Masters|QID|4184|PRE|4183|M|24.9,44.4|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|48|N|From Magistrate Solomon. No exact spot on the wiki. Magistrate Solomon is a human quest giver located in the Lakeshire Town Hall in the Redridge Mountains. (location: cmangos/classic-db spawn of npc 344)|
T The True Masters|QID|4184|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Highlord Bolvar Fordragon. No exact spot on the wiki. Travel to Stormwind and deliver Solomon's Plea to Highlord Bolvar Fordragon.|
A The True Masters|QID|4185|PRE|4184|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Highlord Bolvar Fordragon. No coordinates on the wiki; the quest is in Burning Steppes.|
C The True Masters|QID|4185|QO|1|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Advice from Lady Prestor No coordinates on the wiki; the quest is in Burning Steppes.|
T The True Masters|QID|4185|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Highlord Bolvar Fordragon. No coordinates on the wiki; the quest is in Burning Steppes.|
A The True Masters|QID|4186|PRE|4185|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Highlord Bolvar Fordragon. No coordinates on the wiki; the quest is in Burning Steppes.|
T The True Masters|QID|4186|M|24.9,44.4|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|48|N|To Magistrate Solomon. No exact spot on the wiki. Magistrate Solomon is a human quest giver located in the Lakeshire Town Hall in the Redridge Mountains. (location: cmangos/classic-db spawn of npc 344)|
A The True Masters|QID|4223|PRE|4186|M|24.9,44.4|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|48|N|From Magistrate Solomon. No exact spot on the wiki. Magistrate Solomon is a human quest giver located in the Lakeshire Town Hall in the Redridge Mountains. (location: cmangos/classic-db spawn of npc 344)|
T The True Masters|QID|4223|M|84.7,69.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
A The True Masters|QID|4224|PRE|4223|M|84.7,69.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
C The True Masters|QID|4224|QO|1|M|65.0,23.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Ragged John's Story. No exact spot on the wiki. Ragged John is found at Flame Crest, along the northern border of the Burning Steppes. We are in the middle of Blackrock Mountain when the filthy animals attacked. (location: community quest database spawn of npc 9563)|
T The True Masters|QID|4224|M|84.7,69.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
A Just Compensation|QID|8926|PRE|8978|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
T Just Compensation|QID|8926|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|To Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
A In Search of Anthion|QID|8929|PRE|8926|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
C In Search of Anthion|QID|8929|FACTION|Alliance|LVL|58|N|Use the Extra-Dimensional Ghost Revealer at the entrance to Stratholme and speak with the ghost of Anthion Harmon.|
T In Search of Anthion|QID|8929|M|26.1,11.3|Z|1423; Eastern Plaguelands|FACTION|Alliance|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A Dead Man's Plea|QID|8945|PRE|8929;8930|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
C Dead Man's Plea|QID|8945|QO|1|LVL|58|N|Ysida Freed No coordinates on the wiki.|
T Dead Man's Plea|QID|8945|LVL|58|N|To Ysida Harmon. No exact spot on the wiki. Go into Stratholme and rescue Ysida Harmon from Baron Rivendare.|
A Proof of Life|QID|8946|PRE|8945|Z|1423; Eastern Plaguelands|LVL|58|N|From Ysida Harmon. No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Proof of Life|QID|8946|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A Anthion's Strange Request|QID|8947|PRE|8946|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
C Anthion's Strange Request|QID|8947|QO|1|L|11371 3|Z|1423; Eastern Plaguelands|LVL|58|N|Dark Iron Bar (3) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Anthion's Strange Request|QID|8947|QO|2|L|12810 20|Z|1423; Eastern Plaguelands|LVL|58|N|Enchanted Leather (20) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Anthion's Strange Request|QID|8947|QO|3|L|14342 3|M|56.0,37.2|Z|1452; Winterspring|LVL|58|N|Mooncloth (3)|
C Anthion's Strange Request|QID|8947|QO|4|L|15407 4|Z|1423; Eastern Plaguelands|LVL|58|N|Cured Rugged Hide (4) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Anthion's Strange Request|QID|8947|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A Anthion's Old Friend|QID|8948|PRE|8947|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
T Anthion's Old Friend|QID|8948|LVL|58|N|To Falrin Treeshaper. No exact spot on the wiki. Take the Incomplete Banner of Provocation to Falrin Treeshaper at the library in Dire Maul.|
A Falrin's Vendetta|QID|8949|PRE|8948|LVL|58|N|From Falrin Treeshaper. No coordinates on the wiki.|
C Falrin's Vendetta|QID|8949|QO|1|L|21982 25|M|61.2,39.6|Z|1444; Feralas|LVL|58|N|Ogre Warbeads (25). No exact spot on the wiki. Collect 25 Ogre Warbeads from Ogres inside Dire Maul or Blackrock Spire and return to Falrin Treeshaper inside the Athenaeum in Dire Maul. (location: community quest database spawn of npc 11443, drops item 21982)|
T Falrin's Vendetta|QID|8949|LVL|58|N|To Falrin Treeshaper. No exact spot on the wiki. Collect 25 Ogre Warbeads from Ogres inside Dire Maul or Blackrock Spire and return to Falrin Treeshaper inside the Athenaeum in Dire Maul.|
A The Instigator's Enchantment|QID|8950|PRE|8949|LVL|58|N|From Falrin Treeshaper. No coordinates on the wiki.|
C The Instigator's Enchantment|QID|8950|QO|1|M|58.9,41.9|Z|1444; Feralas|LVL|58|N|Jeering Spectre's Essence (location: Blizzard map data for Dire Maul; Eldreth Phantasm's own page has no point)|
C The Instigator's Enchantment|QID|8950|QO|2|L|20520 4|M|27.0,24.9|Z|1423; Eastern Plaguelands|LVL|58|N|Dark Rune (4) (location: the wiki's Plaguewood page; Dark Summoner (Eastern Plaguelands)'s own page has no point)|
C The Instigator's Enchantment|QID|8950|QO|3|L|14344 8|LVL|58|N|Large Brilliant Shard (8) No coordinates on the wiki.|
T The Instigator's Enchantment|QID|8950|LVL|58|N|To Falrin Treeshaper. No exact spot on the wiki. Bring the following to Falrin Treeshaper inside Dire Maul: 1 Jeering Spectre's Essence, 4 Dark Runes and 8 Large Brilliant Shards.|
A Anthion's Parting Words|QID|8951|M|26.1,11.3|Z|1423; Eastern Plaguelands|FACTION|Alliance|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
T Anthion's Parting Words|QID|8951|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|To Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
A Bodley's Unfortunate Fate|QID|8960|PRE|8951;8952;8953;8954;8955;8956;8957;8958|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
T Bodley's Unfortunate Fate|QID|8960|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Spectral Chalice|QID|4083|N|From Spectral Chalice. No exact spot on the wiki. The Spectral Chalice is located in Summoners' Tomb in the Blackrock Depths.|
A A Binding Contract|QID|7604|U|18628|N|Starts from the item Thorium Brotherhood Contract. No coordinates on the wiki.|
A Dark Iron Legacy|QID|3801|M|29.0,28.9|Z|1428; Burning Steppes|LVL|48|N|From Franclorn Forgewright. No exact spot on the wiki. The wiki lists Franclorn Forgewright at Forgewright's Tomb, Blackrock Mountain. (location: cmangos/classic-db spawn of npc 8888)|
A Yuka Screwspigot|QID|4324|M|67.0,24.0|Z|1446; Tanaris|LVL|48|N|From Yorba Screwspigot. (location: wiki revision 1806155)|
A Marshal Windsor|QID|4241|PRE|4224|M|17.7,59.1|Z|2548; Riverglades|FACTION|Alliance|LVL|48|N|From Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
A The Heart of the Mountain|QID|4123|M|65.2,23.9|Z|1428; Burning Steppes|LVL|50|N|From Maxwort Uberglint. No exact spot on the wiki. The wiki lists Maxwort Uberglint at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 9536)|
A Ragnar Thunderbrew|QID|4128|M|65.0,19.0|Z|1419; Blasted Lands|FACTION|Alliance|LVL|50|N|From Enohar Thunderbrew. (location: the wiki's Nethergarde Keep page; Enohar Thunderbrew's own page has no point)|
A Incendius!|QID|4263|PRE|4262|M|83.0,68.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|49|N|From Jalinda Sprig.|
A Kharan Mighthammer|QID|4341|PRE|3701|M|39.1,56.2|Z|1455; Ironforge|FACTION|Alliance|LVL|50|N|From King Magni Bronzebeard. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 2784)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter The Blackrock Depths|M|22.6,7.5|Z|1428; Burning Steppes|N|The entrance to The Blackrock Depths (The Masonary, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Spectral Chalice|QID|4083|QO|1|L|7910 2|M|42.4,27.0|Z|1451; Silithus|N|Star Ruby (2) No coordinates on the wiki. (location: community quest database spawn of object 177388, drops item 7910)|
C The Spectral Chalice|QID|4083|QO|2|L|3577 20|M|31.5,58.2|Z|1424; Hillsbrad Foothills|N|Gold Bar (20) No coordinates on the wiki. (location: community quest database spawn of object 4096, drops item 3577)|
C The Spectral Chalice|QID|4083|QO|3|L|6037 10|M|42.4,27.0|Z|1451; Silithus|N|Truesilver Bar (10) No coordinates on the wiki. (location: community quest database spawn of object 177388, drops item 7910)|
C A Binding Contract|QID|7604|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|U|18628|N|Sulfuron Ingot. No exact spot on the wiki. Comes from Golemagg the Incinerator. The wiki lists Golemagg the Incinerator at Molten Core. Inside The Blackrock Depths; the point is the entrance.|
T A Binding Contract|QID|7604|N|To Lokhtos Darkbargainer. No exact spot on the wiki. Lokhtos Darkbargainer is a Dark Iron dwarf found in the Grim Guzzler, a tavern in Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|M|22.6,7.5|Z|1428; Burning Steppes|
T Yuka Screwspigot|QID|4324|M|65.4,23.8|Z|1428; Burning Steppes|LVL|48|N|To Yuka Screwspigot. (location: the wiki's Flame Crest page; Yuka Screwspigot's own page has no point)|
A Ribbly Screwspigot|QID|4136|PRE|4324|M|65.4,23.8|Z|1428; Burning Steppes|LVL|48|N|From Yuka Screwspigot. (location: the wiki's Flame Crest page; Yuka Screwspigot's own page has no point)|
C Ribbly Screwspigot|QID|4136|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|LVL|48|N|Ribbly's Head. No exact spot on the wiki. Comes from Ribbly Screwspigot. The wiki lists Ribbly Screwspigot at Grim Guzzler, Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
A The Love Potion|QID|4201|LVL|50|M|22.6,7.5|Z|1428; Burning Steppes|N|From Mistress Nagmara. No exact spot on the wiki. Mistress Nagmara is succubus minion of Plugger Spazzring, found in Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
C The Love Potion|QID|4201|QO|1|M|93.1,79.3|Z|2482; Mount Hyjal|LVL|50|N|Gromsblood x4|
C The Love Potion|QID|4201|QO|2|M|13.5,73.4|Z|1447; Azshara|LVL|50|N|Giant Silver Vein x10|
C The Love Potion|QID|4201|QO|3|M|32.0,49.6|Z|1449; Un'Goro Crater|LVL|50|N|Nagmara's Filled Vial No coordinates on the wiki; the quest is in Un'Goro Crater. (location: community quest database spawn of object 165678, drops item 11413)|
T The Love Potion|QID|4201|LVL|50|M|22.6,7.5|Z|1428; Burning Steppes|N|To Mistress Nagmara. No exact spot on the wiki. Mistress Nagmara is succubus minion of Plugger Spazzring, found in Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
T Marshal Windsor|QID|4241|FACTION|Alliance|M|22.6,7.5|Z|1428; Burning Steppes|LVL|48|N|To Marshal Windsor. Inside The Blackrock Depths; the point is the entrance.|
A Abandoned Hope|QID|4242|PRE|4241|M|22.6,7.5|Z|1428; Burning Steppes|FACTION|Alliance|LVL|50|N|From Marshal Windsor. Inside The Blackrock Depths; the point is the entrance.|
T Abandoned Hope|QID|4242|M|17.7,59.1|Z|2548; Riverglades|FACTION|Alliance|LVL|50|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
C The Heart of the Mountain|QID|4123|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|LVL|50|N|The Heart of the Mountain. No exact spot on the wiki. Comes from Heart of the Mountain. The Heart of the Mountain is located in the Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
C Incendius!|QID|4263|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|T|Lord Incendius|FACTION|Alliance|LVL|49|N|Lord Incendius slain. No exact spot on the wiki. The wiki lists Lord Incendius at Shadowforge City, Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
T Kharan Mighthammer|QID|4341|FACTION|Alliance|M|22.6,7.5|Z|1428; Burning Steppes|LVL|50|N|To Kharan Mighthammer. No exact spot on the wiki. The wiki lists Kharan Mighthammer at Detention Block, Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
A Kharan's Tale|QID|4342|PRE|4341|M|22.6,7.5|Z|1428; Burning Steppes|FACTION|Alliance|LVL|51|N|From Kharan Mighthammer. No exact spot on the wiki. The wiki lists Kharan Mighthammer at Detention Block, Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
C Kharan's Tale|QID|4342|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|FACTION|Alliance|LVL|51|N|Kharan's Tale. Inside The Blackrock Depths; the point is the entrance.|
T Kharan's Tale|QID|4342|FACTION|Alliance|M|22.6,7.5|Z|1428; Burning Steppes|LVL|51|N|To Kharan Mighthammer. No exact spot on the wiki. The wiki lists Kharan Mighthammer at Detention Block, Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
A The Bearer of Bad News|QID|4361|PRE|4342|M|22.6,7.5|Z|1428; Burning Steppes|FACTION|Alliance|LVL|51|N|From Kharan Mighthammer. No exact spot on the wiki. The wiki lists Kharan Mighthammer at Detention Block, Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
T The Bearer of Bad News|QID|4361|M|39.1,56.2|Z|1455; Ironforge|FACTION|Alliance|LVL|51|N|To King Magni Bronzebeard. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 2784)|
A The Fate of the Kingdom|QID|4362|PRE|4361|M|39.1,56.2|Z|1455; Ironforge|FACTION|Alliance|LVL|52|N|From King Magni Bronzebeard. No coordinates on the wiki; the quest is in Ironforge. (location: cmangos/classic-db spawn of npc 2784)|
C The Fate of the Kingdom|QID|4362|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|FACTION|Alliance|LVL|52|N|Emperor Dagran Thaurissan slain. Inside The Blackrock Depths; the point is the entrance.|
T The Fate of the Kingdom|QID|4362|M|39.6,56.8|Z|1455; Ironforge|FACTION|Alliance|LVL|52|N|To Princess Moira Bronzebeard.|
A The Princess's Surprise|QID|4363|PRE|4362|M|39.6,56.8|Z|1455; Ironforge|FACTION|Alliance|LVL|52|N|From Princess Moira Bronzebeard.|
C Three Kings of Flame|QID|8961|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|LVL|58|N|Incendicite of Incendius. No exact spot on the wiki. Comes from Lord Incendius. The wiki lists Lord Incendius at Shadowforge City, Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
C Three Kings of Flame|QID|8961|QO|2|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Ember of Emberseer No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
A The Challenge|QID|9015|PRE|8950|M|22.6,7.5|Z|1428; Burning Steppes|LVL|58|N|From Falrin Treeshaper. Inside The Blackrock Depths; the point is the entrance.|
C The Challenge|QID|9015|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|U|21986|LVL|58|N|Theldren's Team Defeated. Inside The Blackrock Depths; the point is the entrance.|
C The Challenge|QID|9015|QO|2|M|22.6,7.5|Z|1428; Burning Steppes|LVL|58|N|Top Piece of Lord Valthalak's Amulet. No exact spot on the wiki. Comes from Theldren. The wiki lists Theldren at Ring of the Law, Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
T The Spectral Chalice|QID|4083|N|To Spectral Chalice. No exact spot on the wiki. The Spectral Chalice is located in Summoners' Tomb in the Blackrock Depths.|
T Dark Iron Legacy|QID|3801|M|29.0,28.9|Z|1428; Burning Steppes|LVL|48|N|To Franclorn Forgewright. No exact spot on the wiki. The wiki lists Franclorn Forgewright at Forgewright's Tomb, Blackrock Mountain. (location: cmangos/classic-db spawn of npc 8888)|
T The Heart of the Mountain|QID|4123|M|65.2,23.9|Z|1428; Burning Steppes|LVL|50|N|To Maxwort Uberglint. No exact spot on the wiki. The wiki lists Maxwort Uberglint at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 9536)|
T Ragnar Thunderbrew|QID|4128|M|46.8,52.5|Z|1426; Dun Morogh|FACTION|Alliance|LVL|50|N|To Ragnar Thunderbrew.|
T Incendius!|QID|4263|M|83.0,68.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|49|N|To Jalinda Sprig.|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
T Ribbly Screwspigot|QID|4136|M|65.4,23.8|Z|1428; Burning Steppes|LVL|48|N|To Yuka Screwspigot. (location: the wiki's Flame Crest page; Yuka Screwspigot's own page has no point)|
T The Princess's Surprise|QID|4363|M|39.1,56.2|Z|1455; Ironforge|FACTION|Alliance|LVL|52|N|To King Magni Bronzebeard. No coordinates on the wiki; the quest is in Ironforge. (location: cmangos/classic-db spawn of npc 2784)|
T The Challenge|QID|9015|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A Dark Iron Legacy|QID|3802|PRE|3801|M|29.0,28.9|Z|1428; Burning Steppes|LVL|48|N|From Franclorn Forgewright. No exact spot on the wiki. The wiki lists Franclorn Forgewright at Forgewright's Tomb, Blackrock Mountain. (location: cmangos/classic-db spawn of npc 8888)|
A Hurley Blackbreath|QID|4126|PRE|4128|M|46.8,52.5|Z|1426; Dun Morogh|FACTION|Alliance|LVL|50|N|From Ragnar Thunderbrew.|
A A Crumpled Up Note|QID|4264|PRE|4242|U|11446|M|46.8,67.7|Z|1415; Eastern Kingdoms|FACTION|Alliance|LVL|50|N|Starts from the item A Crumpled Up Note. No coordinates on the wiki. (location: community quest database spawn of npc 9026, drops item 11446)|
D Enter The Blackrock Depths again|M|22.6,7.5|Z|1428; Burning Steppes|N|The entrance to The Blackrock Depths (The Masonary, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C Dark Iron Legacy|QID|3802|LVL|48|M|22.6,7.5|Z|1428; Burning Steppes|N|Slay Fineous Darkvire and recover the great hammer, :Ironfel. Take Ironfel to the Shrine of Thaurissan and place it on the statue of Franclorn Forgewright. Inside The Blackrock Depths; the point is the entrance.|
C Hurley Blackbreath|QID|4126|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|FACTION|Alliance|LVL|50|N|Lost Thunderbrew Recipe. No exact spot on the wiki. Comes from Hurley Blackbreath. The wiki lists Hurley Blackbreath at Grim Guzzler, Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
C A Crumpled Up Note|QID|4264|FACTION|Alliance|M|22.6,7.5|Z|1428; Burning Steppes|LVL|50|N|You may have just stumbled on to something that Marshal Windsor would be interested in seeing. There may be hope, after all. Inside The Blackrock Depths; the point is the entrance.|
T A Crumpled Up Note|QID|4264|FACTION|Alliance|M|22.6,7.5|Z|1428; Burning Steppes|LVL|50|N|To Marshal Windsor. Inside The Blackrock Depths; the point is the entrance.|
A A Shred of Hope|QID|4282|PRE|4264|M|22.6,7.5|Z|1428; Burning Steppes|FACTION|Alliance|LVL|52|N|From Marshal Windsor. Inside The Blackrock Depths; the point is the entrance.|
C A Shred of Hope|QID|4282|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|FACTION|Alliance|LVL|52|N|Marshal Windsor's Lost Information (from General Angerforge). Inside The Blackrock Depths; the point is the entrance.|
C A Shred of Hope|QID|4282|QO|2|M|22.6,7.5|Z|1428; Burning Steppes|FACTION|Alliance|LVL|52|N|Marshal Windsor's Lost Information (from Golem Lord Argelmach). Inside The Blackrock Depths; the point is the entrance.|
T A Shred of Hope|QID|4282|FACTION|Alliance|M|22.6,7.5|Z|1428; Burning Steppes|LVL|52|N|To Marshal Windsor. Inside The Blackrock Depths; the point is the entrance.|
A Jail Break!|QID|4322|PRE|4282|M|22.6,7.5|Z|1428; Burning Steppes|FACTION|Alliance|LVL|52|N|From Marshal Windsor. Inside The Blackrock Depths; the point is the entrance.|
C Jail Break!|QID|4322|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|FACTION|Alliance|LVL|52|N|Jail Break! No exact spot on the wiki. There are several mobs inside the closet, as well as further mobs that ambush you outside the closet. Inside The Blackrock Depths; the point is the entrance.|
T Dark Iron Legacy|QID|3802|LVL|48|N|To Monument of Franclorn Forgewright. No exact spot on the wiki. The Monument of Franclorn Forgewright is located in the Shrine of Thaurissan in Blackrock Depths.|
T Hurley Blackbreath|QID|4126|M|46.8,52.5|Z|1426; Dun Morogh|FACTION|Alliance|LVL|50|N|To Ragnar Thunderbrew.|
T Jail Break!|QID|4322|M|17.7,59.1|Z|2548; Riverglades|FACTION|Alliance|LVL|52|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
A Stormwind Rendezvous|QID|6402|PRE|4322|Z|1453; Stormwind City|FACTION|Alliance|LVL|51|N|From Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes.|
T Stormwind Rendezvous|QID|6402|M|73.6,91.0|Z|1453; Stormwind City|FACTION|Alliance|LVL|51|N|To Reginald Windsor. No exact spot on the wiki. The wiki lists Reginald Windsor at Detention Block, Blackrock Depths. (location: community quest database spawn of npc 12580)|
A Components of Importance|QID|8962|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8962|QO|1|M|57.1,80.5|Z|1451; Silithus|LVL|58|N|Druidical Remains (location: Blizzard map data for Hive'Regal; Hive'Regal Spitfire's own page has no point)|
T Components of Importance|QID|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8963|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8963|QO|1|M|59.9,52.8|Z|1452; Winterspring|LVL|58|N|Starbreeze Village Relic|
T Components of Importance|QID|8963|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8965|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8965|QO|1|M|0.0,69.4|Z|1424; Hillsbrad Foothills|LVL|58|N|Soul Ashes of the Banished|
T Components of Importance|QID|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:forever:blackrock-depths:Horde", name="The Blackrock Depths (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1428, faction="Horde", minlevel=48, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Disharmony of Flame|QID|3906|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|48|N|From Thunderheart. (location: Blizzard map data for Kargath; Thunderheart's own page has no point)|
C Disharmony of Flame|QID|3906|QO|1|M|25.4,80.1|Z|1427; Searing Gorge|FACTION|Horde|LVL|48|N|slain. No exact spot on the wiki. Travel to Blackrock Mountain, through the Chasm of Flame, into the quarry. (location: cmangos/classic-db spawn of npc 9026)|
T Disharmony of Flame|QID|3906|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|48|N|To Thunderheart. (location: Blizzard map data for Kargath; Thunderheart's own page has no point)|
A The Rise of the Machines|QID|4061|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|52|N|From Hierophant Theodora Mulvadania. (location: Blizzard map data for Kargath; Hierophant Theodora Mulvadania's own page has no point)|
C The Rise of the Machines|QID|4061|QO|1|L|11266 10|M|65.1,34.4|Z|1428; Burning Steppes|FACTION|Horde|LVL|52|N|Fractured Elemental Shard (10) (location: Blizzard map data for Ruins of Thaurissan; War Reaver's own page has no point)|
T The Rise of the Machines|QID|4061|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|52|N|To Hierophant Theodora Mulvadania. (location: Blizzard map data for Kargath; Hierophant Theodora Mulvadania's own page has no point)|
A The Rise of the Machines|QID|4062|PRE|4061|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|52|N|From Hierophant Theodora Mulvadania. (location: Blizzard map data for Kargath; Hierophant Theodora Mulvadania's own page has no point)|
T The Rise of the Machines|QID|4062|M|25.8,44.4|Z|1418; Badlands|FACTION|Horde|LVL|52|N|To Lotwil Veriatus. (location: wiki revision 2218492)|
A An Earnest Proposition|QID|8913|M|34.8,38.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar.|
C An Earnest Proposition|QID|8913|QO|1|L|22381 15|M|38.4,55.6|Z|1451; Silithus|FACTION|Horde|LVL|58|N|Silithus Venom Sample (15) No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 11736, drops item 22381)|
C An Earnest Proposition|QID|8913|QO|2|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Dungeon Set 1 Bracers No coordinates on the wiki; the quest is in Orgrimmar.|
C An Earnest Proposition|QID|8913|QO|3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Required money: 20 No coordinates on the wiki; the quest is in Orgrimmar.|
T An Earnest Proposition|QID|8913|M|34.8,38.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar.|
A A Supernatural Device|QID|8923|PRE|8913;8914;8915;8916;8917;8918;8919;8920|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
T A Supernatural Device|QID|8923|M|51.0,27.0|Z|1446; Tanaris|FACTION|Horde|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A The Ectoplasmic Distiller|QID|8921|PRE|8922;8923|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C The Ectoplasmic Distiller|QID|8921|QO|1|Z|1446; Tanaris|LVL|58|N|Delicate Arcanite Converter No coordinates on the wiki; the quest is in Tanaris.|
C The Ectoplasmic Distiller|QID|8921|QO|2|L|16203 4|Z|1446; Tanaris|LVL|58|N|Greater Eternal Essence (4) No coordinates on the wiki; the quest is in Tanaris.|
C The Ectoplasmic Distiller|QID|8921|QO|3|L|13423 10|Z|1446; Tanaris|LVL|58|N|Stonescale Oil (10) No coordinates on the wiki; the quest is in Tanaris.|
C The Ectoplasmic Distiller|QID|8921|QO|4|L|22338 25|M|60.1,40.4|Z|1428; Burning Steppes|LVL|58|N|Volcanic Ash (25). No exact spot on the wiki. Volcanic Ash can be found in the Burning Steppes, mostly between Blackrock Mountain and Flame Crest. (location: community quest database spawn of object 181098, drops item 22338)|
C The Ectoplasmic Distiller|QID|8921|QO|5|Z|1446; Tanaris|LVL|58|N|Required money: 40 No coordinates on the wiki; the quest is in Tanaris.|
T The Ectoplasmic Distiller|QID|8921|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A Hunting for Ectoplasm|QID|8924|PRE|8921|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C Hunting for Ectoplasm|QID|8924|QO|1|L|21937 12|U|21946|M|51.4,37.3|Z|1451; Silithus|LVL|58|N|Scorched Ectoplasm (12)|
C Hunting for Ectoplasm|QID|8924|QO|2|L|21936 12|M|53.1,43.4|Z|1452; Winterspring|LVL|58|N|Frozen Ectoplasm (12) (location: Blizzard map data for Lake Kel'Theril; Anguished Highborne's own page has no point)|
C Hunting for Ectoplasm|QID|8924|QO|3|L|21935 12|M|75.7,31.4|Z|1423; Eastern Plaguelands|LVL|58|N|Stable Ectoplasm (12) (location: the wiki's Noxious Glade page; Death Singer's own page has no point)|
T Hunting for Ectoplasm|QID|8924|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A A Portable Power Source|QID|8925|PRE|8924|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C A Portable Power Source|QID|8925|QO|1|M|35.7,56.2|Z|1428; Burning Steppes|LVL|58|N|Magma Core (Classic)|
T A Portable Power Source|QID|8925|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A A Shifty Merchant|QID|8928|PRE|8925|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C A Shifty Merchant|QID|8928|QO|1|Z|1452; Winterspring|LVL|58|N|Fel Elemental Rod. No exact spot on the wiki. Search for an imp inside a cave at the entrance of Darkwhisper Gorge in southern Winterspring, purchase a Fel Elemental Rod and return to Mux Manascrambler in Gadgetzan.|
T A Shifty Merchant|QID|8928|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A Return to Mokvar|QID|8978|PRE|8928|M|51.0,27.0|Z|1446; Tanaris|FACTION|Horde|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
T Return to Mokvar|QID|8978|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
A Just Compensation|QID|8927|PRE|8978|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
T Just Compensation|QID|8927|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
A In Search of Anthion|QID|8930|PRE|8927|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
C In Search of Anthion|QID|8930|FACTION|Horde|LVL|58|N|Use the Extra-Dimensional Ghost Revealer at the entrance to Stratholme and speak with the ghost of Anthion Harmon.|
T In Search of Anthion|QID|8930|M|26.1,11.3|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A Dead Man's Plea|QID|8945|PRE|8929;8930|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
C Dead Man's Plea|QID|8945|QO|1|LVL|58|N|Ysida Freed No coordinates on the wiki.|
T Dead Man's Plea|QID|8945|LVL|58|N|To Ysida Harmon. No exact spot on the wiki. Go into Stratholme and rescue Ysida Harmon from Baron Rivendare.|
A Proof of Life|QID|8946|PRE|8945|Z|1423; Eastern Plaguelands|LVL|58|N|From Ysida Harmon. No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Proof of Life|QID|8946|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A Anthion's Strange Request|QID|8947|PRE|8946|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
C Anthion's Strange Request|QID|8947|QO|1|L|11371 3|Z|1423; Eastern Plaguelands|LVL|58|N|Dark Iron Bar (3) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Anthion's Strange Request|QID|8947|QO|2|L|12810 20|Z|1423; Eastern Plaguelands|LVL|58|N|Enchanted Leather (20) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Anthion's Strange Request|QID|8947|QO|3|L|14342 3|M|56.0,37.2|Z|1452; Winterspring|LVL|58|N|Mooncloth (3)|
C Anthion's Strange Request|QID|8947|QO|4|L|15407 4|Z|1423; Eastern Plaguelands|LVL|58|N|Cured Rugged Hide (4) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Anthion's Strange Request|QID|8947|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A Anthion's Old Friend|QID|8948|PRE|8947|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
T Anthion's Old Friend|QID|8948|LVL|58|N|To Falrin Treeshaper. No exact spot on the wiki. Take the Incomplete Banner of Provocation to Falrin Treeshaper at the library in Dire Maul.|
A Falrin's Vendetta|QID|8949|PRE|8948|LVL|58|N|From Falrin Treeshaper. No coordinates on the wiki.|
C Falrin's Vendetta|QID|8949|QO|1|L|21982 25|M|61.2,39.6|Z|1444; Feralas|LVL|58|N|Ogre Warbeads (25). No exact spot on the wiki. Collect 25 Ogre Warbeads from Ogres inside Dire Maul or Blackrock Spire and return to Falrin Treeshaper inside the Athenaeum in Dire Maul. (location: community quest database spawn of npc 11443, drops item 21982)|
T Falrin's Vendetta|QID|8949|LVL|58|N|To Falrin Treeshaper. No exact spot on the wiki. Collect 25 Ogre Warbeads from Ogres inside Dire Maul or Blackrock Spire and return to Falrin Treeshaper inside the Athenaeum in Dire Maul.|
A The Instigator's Enchantment|QID|8950|PRE|8949|LVL|58|N|From Falrin Treeshaper. No coordinates on the wiki.|
C The Instigator's Enchantment|QID|8950|QO|1|M|58.9,41.9|Z|1444; Feralas|LVL|58|N|Jeering Spectre's Essence (location: Blizzard map data for Dire Maul; Eldreth Phantasm's own page has no point)|
C The Instigator's Enchantment|QID|8950|QO|2|L|20520 4|M|27.0,24.9|Z|1423; Eastern Plaguelands|LVL|58|N|Dark Rune (4) (location: the wiki's Plaguewood page; Dark Summoner (Eastern Plaguelands)'s own page has no point)|
C The Instigator's Enchantment|QID|8950|QO|3|L|14344 8|LVL|58|N|Large Brilliant Shard (8) No coordinates on the wiki.|
T The Instigator's Enchantment|QID|8950|LVL|58|N|To Falrin Treeshaper. No exact spot on the wiki. Bring the following to Falrin Treeshaper inside Dire Maul: 1 Jeering Spectre's Essence, 4 Dark Runes and 8 Large Brilliant Shards.|
A Anthion's Parting Words|QID|9016|M|26.1,11.3|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
T Anthion's Parting Words|QID|9016|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
A Bodley's Unfortunate Fate|QID|9032|PRE|9016;9017;9018;9019;9020;9021;9022;9023|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
T Bodley's Unfortunate Fate|QID|9032|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Horde|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Spectral Chalice|QID|4083|N|From Spectral Chalice. No exact spot on the wiki. The Spectral Chalice is located in Summoners' Tomb in the Blackrock Depths.|
A A Binding Contract|QID|7604|U|18628|N|Starts from the item Thorium Brotherhood Contract. No coordinates on the wiki.|
A Dark Iron Legacy|QID|3801|M|29.0,28.9|Z|1428; Burning Steppes|LVL|48|N|From Franclorn Forgewright. No exact spot on the wiki. The wiki lists Franclorn Forgewright at Forgewright's Tomb, Blackrock Mountain. (location: cmangos/classic-db spawn of npc 8888)|
A Commander Gor'shak|QID|3981|PRE|3906|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|48|N|From Galamav the Marksman. (location: Blizzard map data for Kargath; Galamav the Marksman's own page has no point)|
A KILL ON SIGHT: Dark Iron Dwarves|QID|4081|M|3.8,47.5|Z|1418; Badlands|FACTION|Horde|LVL|48|N|From WANTED.|
A Yuka Screwspigot|QID|4324|M|67.0,24.0|Z|1446; Tanaris|LVL|48|N|From Yorba Screwspigot. (location: wiki revision 1806155)|
A KILL ON SIGHT: High Ranking Dark Iron Officials|QID|4082|M|4.0,46.9|Z|1418; Badlands|FACTION|Horde|LVL|49|N|From KILL ON SIGHT.|
A The Heart of the Mountain|QID|4123|M|65.2,23.9|Z|1428; Burning Steppes|LVL|50|N|From Maxwort Uberglint. No exact spot on the wiki. The wiki lists Maxwort Uberglint at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 9536)|
A Vivian Lagrave|QID|4133|M|50.0,68.0;50.1,68.0|Z|1458; Undercity|FACTION|Horde|LVL|50|N|From Apothecary Zinge.|
A Disharmony of Fire|QID|3907|PRE|3906|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|48|N|From Thunderheart. (location: Blizzard map data for Kargath; Thunderheart's own page has no point)|
A The Rise of the Machines|QID|4063|PRE|4062|M|25.8,44.4|Z|1418; Badlands|FACTION|Horde|LVL|52|N|From Lotwil Veriatus. (location: wiki revision 2218492)|
A Operation: Death to Angerforge|QID|4132|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|54|N|From Warlord Goretooth. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter The Blackrock Depths|M|22.6,7.5|Z|1428; Burning Steppes|N|The entrance to The Blackrock Depths (The Masonary, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Spectral Chalice|QID|4083|QO|1|L|7910 2|M|42.4,27.0|Z|1451; Silithus|N|Star Ruby (2) No coordinates on the wiki. (location: community quest database spawn of object 177388, drops item 7910)|
C The Spectral Chalice|QID|4083|QO|2|L|3577 20|M|31.5,58.2|Z|1424; Hillsbrad Foothills|N|Gold Bar (20) No coordinates on the wiki. (location: community quest database spawn of object 4096, drops item 3577)|
C The Spectral Chalice|QID|4083|QO|3|L|6037 10|M|42.4,27.0|Z|1451; Silithus|N|Truesilver Bar (10) No coordinates on the wiki. (location: community quest database spawn of object 177388, drops item 7910)|
C A Binding Contract|QID|7604|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|U|18628|N|Sulfuron Ingot. No exact spot on the wiki. Comes from Golemagg the Incinerator. The wiki lists Golemagg the Incinerator at Molten Core. Inside The Blackrock Depths; the point is the entrance.|
T A Binding Contract|QID|7604|N|To Lokhtos Darkbargainer. No exact spot on the wiki. Lokhtos Darkbargainer is a Dark Iron dwarf found in the Grim Guzzler, a tavern in Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|M|22.6,7.5|Z|1428; Burning Steppes|
T Commander Gor'shak|QID|3981|FACTION|Horde|M|22.6,7.5|Z|1428; Burning Steppes|LVL|48|N|To Commander Gor'shak. No exact spot on the wiki. The wiki lists Commander Gor'shak at Detention Block, Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
C KILL ON SIGHT: Dark Iron Dwarves|QID|4081|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|T|Anvilrage Warden|FACTION|Horde|LVL|48|N|Anvilrage Warden slain (10). No exact spot on the wiki. Anvilrage Wardens are Dark Iron dwarves found in Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
C KILL ON SIGHT: Dark Iron Dwarves|QID|4081|QO|2|M|22.6,7.5|Z|1428; Burning Steppes|T|Anvilrage Guardsman|FACTION|Horde|LVL|48|N|Anvilrage Guardsman slain (15). No exact spot on the wiki. Anvilrage Guardsmen are Dark Iron dwarves found in Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
C KILL ON SIGHT: Dark Iron Dwarves|QID|4081|QO|3|M|22.6,7.5|Z|1428; Burning Steppes|T|Anvilrage Footman|FACTION|Horde|LVL|48|N|Anvilrage Footman slain (5). No exact spot on the wiki. Anvilrage Footmen are Dark Iron dwarves found in Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
T Yuka Screwspigot|QID|4324|M|65.4,23.8|Z|1428; Burning Steppes|LVL|48|N|To Yuka Screwspigot. (location: the wiki's Flame Crest page; Yuka Screwspigot's own page has no point)|
A Ribbly Screwspigot|QID|4136|PRE|4324|M|65.4,23.8|Z|1428; Burning Steppes|LVL|48|N|From Yuka Screwspigot. (location: the wiki's Flame Crest page; Yuka Screwspigot's own page has no point)|
C Ribbly Screwspigot|QID|4136|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|LVL|48|N|Ribbly's Head. No exact spot on the wiki. Comes from Ribbly Screwspigot. The wiki lists Ribbly Screwspigot at Grim Guzzler, Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
A What Is Going On?|QID|3982|PRE|3981|M|22.6,7.5|Z|1428; Burning Steppes|FACTION|Horde|LVL|51|N|From Commander Gor'shak. No exact spot on the wiki. The wiki lists Commander Gor'shak at Detention Block, Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
C What Is Going On?|QID|3982|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|FACTION|Horde|LVL|51|N|Survive the Onslaught. Inside The Blackrock Depths; the point is the entrance.|
T What Is Going On?|QID|3982|FACTION|Horde|M|22.6,7.5|Z|1428; Burning Steppes|LVL|51|N|To Commander Gor'shak. No exact spot on the wiki. The wiki lists Commander Gor'shak at Detention Block, Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
A What Is Going On?|QID|4001|PRE|3982|M|22.6,7.5|Z|1428; Burning Steppes|FACTION|Horde|LVL|49|N|From Commander Gor'shak. No exact spot on the wiki. The wiki lists Commander Gor'shak at Detention Block, Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
C What Is Going On?|QID|4001|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|FACTION|Horde|LVL|49|N|Information Gathered from Kharan. Inside The Blackrock Depths; the point is the entrance.|
T What Is Going On?|QID|4001|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|49|N|To Thrall. No exact spot on the wiki. Take that information to Thrall in Orgrimmar. (location: cmangos/classic-db spawn of npc 4949)|
A The Eastern Kingdoms|QID|4002|PRE|4001|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|50|N|From Thrall. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 4949)|
T The Eastern Kingdoms|QID|4002|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|50|N|To Thrall. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 4949)|
C KILL ON SIGHT: High Ranking Dark Iron Officials|QID|4082|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|T|Anvilrage Soldier|FACTION|Horde|LVL|49|N|Anvilrage Soldier slain (10). No exact spot on the wiki. Anvilrage Soldiers are Dark Iron dwarves found in Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
C KILL ON SIGHT: High Ranking Dark Iron Officials|QID|4082|QO|2|M|22.6,7.5|Z|1428; Burning Steppes|T|Anvilrage Medic|FACTION|Horde|LVL|49|N|Anvilrage Medic slain (10). No exact spot on the wiki. Anvilrage Medics are Dark Iron dwarves found in Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
C KILL ON SIGHT: High Ranking Dark Iron Officials|QID|4082|QO|3|M|22.6,7.5|Z|1428; Burning Steppes|T|Anvilrage Officer|FACTION|Horde|LVL|49|N|Anvilrage Officer slain (10). No exact spot on the wiki. Anvilrage Officers are Dark Iron dwarves found in Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
T KILL ON SIGHT: High Ranking Dark Iron Officials|QID|4082|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|49|N|To Warlord Goretooth. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
A The Love Potion|QID|4201|LVL|50|M|22.6,7.5|Z|1428; Burning Steppes|N|From Mistress Nagmara. No exact spot on the wiki. Mistress Nagmara is succubus minion of Plugger Spazzring, found in Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
C The Love Potion|QID|4201|QO|1|M|93.1,79.3|Z|2482; Mount Hyjal|LVL|50|N|Gromsblood x4|
C The Love Potion|QID|4201|QO|2|M|13.5,73.4|Z|1447; Azshara|LVL|50|N|Giant Silver Vein x10|
C The Love Potion|QID|4201|QO|3|M|32.0,49.6|Z|1449; Un'Goro Crater|LVL|50|N|Nagmara's Filled Vial No coordinates on the wiki; the quest is in Un'Goro Crater. (location: community quest database spawn of object 165678, drops item 11413)|
T The Love Potion|QID|4201|LVL|50|M|22.6,7.5|Z|1428; Burning Steppes|N|To Mistress Nagmara. No exact spot on the wiki. Mistress Nagmara is succubus minion of Plugger Spazzring, found in Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
C The Heart of the Mountain|QID|4123|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|LVL|50|N|The Heart of the Mountain. No exact spot on the wiki. Comes from Heart of the Mountain. The Heart of the Mountain is located in the Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
T Vivian Lagrave|QID|4133|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|50|N|To Shadowmage Vivian Lagrave. (location: Blizzard map data for Kargath; Shadowmage Vivian Lagrave's own page has no point)|
A Lost Thunderbrew Recipe|QID|4134|PRE|4133|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|50|N|From Shadowmage Vivian Lagrave. (location: Blizzard map data for Kargath; Shadowmage Vivian Lagrave's own page has no point)|
C Lost Thunderbrew Recipe|QID|4134|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|FACTION|Horde|LVL|50|N|Lost Thunderbrew Recipe. No exact spot on the wiki. Comes from Hurley Blackbreath. The wiki lists Hurley Blackbreath at Grim Guzzler, Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
C Disharmony of Fire|QID|3907|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|T|Lord Incendius|FACTION|Horde|LVL|48|N|Lord Incendius slain. No exact spot on the wiki. The wiki lists Lord Incendius at Shadowforge City, Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
C Disharmony of Fire|QID|3907|QO|2|M|22.6,7.5|Z|1428; Burning Steppes|FACTION|Horde|LVL|48|N|Tablet of Kurniya. No exact spot on the wiki. Comes from Lord Incendius. The wiki lists Lord Incendius at Shadowforge City, Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
C The Rise of the Machines|QID|4063|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|FACTION|Horde|LVL|52|N|Head of Argelmach. No exact spot on the wiki. Comes from Golem Lord Argelmach. Golem Lord Argelmach is a Dark Iron dwarf mini-boss found in Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
C The Rise of the Machines|QID|4063|QO|2|M|22.6,7.5|Z|1428; Burning Steppes|L|11269 10|FACTION|Horde|LVL|52|N|Intact Elemental Core (10). No exact spot on the wiki. Comes from Wrath Hammer Construct. Wrath Hammer Constructs are golems found in the Manufactory in Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
A Grark Lorkrub|QID|4122|PRE|4082|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|52|N|From Lexlort. (location: Blizzard map data for Kargath; Lexlort's own page has no point)|
C Operation: Death to Angerforge|QID|4132|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|T|General Angerforge|FACTION|Horde|LVL|54|N|General Angerforge slain. No exact spot on the wiki. General Angerforge is a Dark Iron dwarf mini-boss located in the West Garrison within the instance Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
A The Royal Rescue|QID|4003|PRE|4002|M|22.6,7.5|Z|1428; Burning Steppes|FACTION|Horde|LVL|49|N|From Thrall. Inside The Blackrock Depths; the point is the entrance.|
C The Royal Rescue|QID|4003|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|T|Dagran Thaurissan|FACTION|Horde|LVL|49|N|Emperor Dagran Thaurissan slain. Inside The Blackrock Depths; the point is the entrance.|
T The Royal Rescue|QID|4003|M|39.6,56.8|Z|1455; Ironforge|FACTION|Horde|LVL|49|N|To Princess Moira Bronzebeard.|
A The Princess Saved?|QID|4004|PRE|4003|M|39.6,56.8|Z|1455; Ironforge|FACTION|Horde|LVL|51|N|From Princess Moira Bronzebeard.|
T The Princess Saved?|QID|4004|FACTION|Horde|M|22.6,7.5|Z|1428; Burning Steppes|LVL|51|N|To Thrall. Inside The Blackrock Depths; the point is the entrance.|
C Three Kings of Flame|QID|8961|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|LVL|58|N|Incendicite of Incendius. No exact spot on the wiki. Comes from Lord Incendius. The wiki lists Lord Incendius at Shadowforge City, Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
C Three Kings of Flame|QID|8961|QO|2|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Ember of Emberseer No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
A The Challenge|QID|9015|PRE|8950|M|22.6,7.5|Z|1428; Burning Steppes|LVL|58|N|From Falrin Treeshaper. Inside The Blackrock Depths; the point is the entrance.|
C The Challenge|QID|9015|QO|1|M|22.6,7.5|Z|1428; Burning Steppes|U|21986|LVL|58|N|Theldren's Team Defeated. Inside The Blackrock Depths; the point is the entrance.|
C The Challenge|QID|9015|QO|2|M|22.6,7.5|Z|1428; Burning Steppes|LVL|58|N|Top Piece of Lord Valthalak's Amulet. No exact spot on the wiki. Comes from Theldren. The wiki lists Theldren at Ring of the Law, Blackrock Depths. Inside The Blackrock Depths; the point is the entrance.|
T The Spectral Chalice|QID|4083|N|To Spectral Chalice. No exact spot on the wiki. The Spectral Chalice is located in Summoners' Tomb in the Blackrock Depths.|
T Dark Iron Legacy|QID|3801|M|29.0,28.9|Z|1428; Burning Steppes|LVL|48|N|To Franclorn Forgewright. No exact spot on the wiki. The wiki lists Franclorn Forgewright at Forgewright's Tomb, Blackrock Mountain. (location: cmangos/classic-db spawn of npc 8888)|
T KILL ON SIGHT: Dark Iron Dwarves|QID|4081|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|48|N|To Warlord Goretooth. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
T The Heart of the Mountain|QID|4123|M|65.2,23.9|Z|1428; Burning Steppes|LVL|50|N|To Maxwort Uberglint. No exact spot on the wiki. The wiki lists Maxwort Uberglint at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 9536)|
T Disharmony of Fire|QID|3907|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|48|N|To Thunderheart. (location: Blizzard map data for Kargath; Thunderheart's own page has no point)|
T The Rise of the Machines|QID|4063|M|25.8,44.4|Z|1418; Badlands|FACTION|Horde|LVL|52|N|To Lotwil Veriatus. (location: wiki revision 2218492)|
T Operation: Death to Angerforge|QID|4132|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|54|N|To Warlord Goretooth. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
T Ribbly Screwspigot|QID|4136|M|65.4,23.8|Z|1428; Burning Steppes|LVL|48|N|To Yuka Screwspigot. (location: the wiki's Flame Crest page; Yuka Screwspigot's own page has no point)|
T Lost Thunderbrew Recipe|QID|4134|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|50|N|To Shadowmage Vivian Lagrave. (location: Blizzard map data for Kargath; Shadowmage Vivian Lagrave's own page has no point)|
T Grark Lorkrub|QID|4122|M|40.1,34.1|Z|1428; Burning Steppes|FACTION|Horde|LVL|52|N|To Grark Lorkrub.|
T The Challenge|QID|9015|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A Dark Iron Legacy|QID|3802|PRE|3801|M|29.0,28.9|Z|1428; Burning Steppes|LVL|48|N|From Franclorn Forgewright. No exact spot on the wiki. The wiki lists Franclorn Forgewright at Forgewright's Tomb, Blackrock Mountain. (location: cmangos/classic-db spawn of npc 8888)|
D Enter The Blackrock Depths again|M|22.6,7.5|Z|1428; Burning Steppes|N|The entrance to The Blackrock Depths (The Masonary, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C Dark Iron Legacy|QID|3802|LVL|48|M|22.6,7.5|Z|1428; Burning Steppes|N|Slay Fineous Darkvire and recover the great hammer, :Ironfel. Take Ironfel to the Shrine of Thaurissan and place it on the statue of Franclorn Forgewright. Inside The Blackrock Depths; the point is the entrance.|
T Dark Iron Legacy|QID|3802|LVL|48|N|To Monument of Franclorn Forgewright. No exact spot on the wiki. The Monument of Franclorn Forgewright is located in the Shrine of Thaurissan in Blackrock Depths.|
A Precarious Predicament|QID|4121|PRE|4122|M|40.1,34.1|Z|1428; Burning Steppes|FACTION|Horde|LVL|54|N|From Grark Lorkrub.|
C Precarious Predicament|QID|4121|QO|1|M|25.7,27.1|Z|1428; Burning Steppes|FACTION|Horde|LVL|54|N|Prisoner Transport No coordinates on the wiki; the quest is in Burning Steppes. (location: community quest database spawn of quest area 4121)|
C Precarious Predicament|QID|4121|QO|2|M|25.7,27.1|Z|1428; Burning Steppes|FACTION|Horde|LVL|54|N|Thorium Shackles No coordinates on the wiki; the quest is in Burning Steppes. (location: community quest database spawn of quest area 4121)|
T Precarious Predicament|QID|4121|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|54|N|To Lexlort. (location: Blizzard map data for Kargath; Lexlort's own page has no point)|
A Components of Importance|QID|8962|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8962|QO|1|M|57.1,80.5|Z|1451; Silithus|LVL|58|N|Druidical Remains (location: Blizzard map data for Hive'Regal; Hive'Regal Spitfire's own page has no point)|
T Components of Importance|QID|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8963|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8963|QO|1|M|59.9,52.8|Z|1452; Winterspring|LVL|58|N|Starbreeze Village Relic|
T Components of Importance|QID|8963|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8965|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8965|QO|1|M|0.0,69.4|Z|1424; Hillsbrad Foothills|LVL|58|N|Soul Ashes of the Banished|
T Components of Importance|QID|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:forever:stratholme:Alliance", name="Stratholme (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1423, faction="Alliance", minlevel=50, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A The Restless Souls|QID|5281|M|69.9,53.6|Z|1423; Eastern Plaguelands|LVL|55|N|From Caretaker Alen.|
T The Restless Souls|QID|5281|M|11.4,26.6|Z|1423; Eastern Plaguelands|LVL|55|N|To Egan.|
A Doctor Theolen Krastinov, the Butcher|QID|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|1|T|Doctor Theolen Krastinov (Classic)|Z|1422; Western Plaguelands|LVL|55|N|Doctor Theolen Krastinov slain. No exact spot on the wiki. The wiki lists Doctor Theolen Krastinov at Hall of the Damned, Scholomance.|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|2|Z|1422; Western Plaguelands|LVL|55|N|Remains of Eva Sarkhoff Burned. No exact spot on the wiki. The Remains of Eva Sarkhoff can be found in Scholomance.|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|3|Z|1422; Western Plaguelands|LVL|55|N|Remains of Lucien Sarkhoff Burned. No exact spot on the wiki. The Remains of Lucien Sarkhoff can be found in Scholomance.|
T Doctor Theolen Krastinov, the Butcher|QID|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|To Eva Sarkhoff. (location: wiki revision 3500398)|
A Krastinov's Bag of Horrors|QID|5515|PRE|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
C Krastinov's Bag of Horrors|QID|5515|QO|1|Z|1422; Western Plaguelands|LVL|55|N|Krastinov's Bag of Horrors (quest item). No exact spot on the wiki. Comes from Jandice Barov. Jandice Barov is a human ghost mini-boss found in Scholomance.|
T Krastinov's Bag of Horrors|QID|5515|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|To Eva Sarkhoff. (location: wiki revision 3500398)|
A Kirtonos the Herald|QID|5384|PRE|5515|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
C Kirtonos the Herald|QID|5384|QO|1|T|Kirtonos the Herald (tactics)|U|13523|M|62.9,57.3|Z|1422; Western Plaguelands|LVL|55|N|Kirtonos the Herald slain (location: Blizzard map data for Gahrron's Withering; Kirtonos the Herald's own page has no point)|
T Kirtonos the Herald|QID|5384|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|To Eva Sarkhoff. (location: wiki revision 3500398)|
A The Human, Ras Frostwhisper|QID|5461|PRE|5384|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|From Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
C The Human, Ras Frostwhisper|QID|5461|QO|1|Z|1422; Western Plaguelands|LVL|57|N|Keepsake of Remembrance No coordinates on the wiki; the quest is in Western Plaguelands.|
T The Human, Ras Frostwhisper|QID|5461|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|To Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
A The Dying, Ras Frostwhisper|QID|5462|PRE|5461|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|From Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
T The Dying, Ras Frostwhisper|QID|5462|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Just Compensation|QID|8926|PRE|8978|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
T Just Compensation|QID|8926|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|To Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
A In Search of Anthion|QID|8929|PRE|8926|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
C In Search of Anthion|QID|8929|FACTION|Alliance|LVL|58|N|Use the Extra-Dimensional Ghost Revealer at the entrance to Stratholme and speak with the ghost of Anthion Harmon.|
T In Search of Anthion|QID|8929|M|26.1,11.3|Z|1423; Eastern Plaguelands|FACTION|Alliance|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A Anthion's Parting Words|QID|8951|M|26.1,11.3|Z|1423; Eastern Plaguelands|FACTION|Alliance|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
T Anthion's Parting Words|QID|8951|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|To Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
A Bodley's Unfortunate Fate|QID|8960|PRE|8951;8952;8953;8954;8955;8956;8957;8958|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
T Bodley's Unfortunate Fate|QID|8960|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|1455; Ironforge|LVL|58|N|Incendicite of Incendius. No exact spot on the wiki. Comes from Lord Incendius. The wiki lists Lord Incendius at Shadowforge City, Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Ember of Emberseer No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8965|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8965|QO|1|M|0.0,69.4|Z|1424; Hillsbrad Foothills|LVL|58|N|Soul Ashes of the Banished|
T Components of Importance|QID|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Flesh Does Not Lie|QID|5212|M|71.7,49.9|Z|1423; Eastern Plaguelands|LVL|55|N|From Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/classic-db spawn of npc 11035)|
A The Great Ezra Grimm|QID|5214|M|70.9,48.4|Z|1423; Eastern Plaguelands|LVL|55|N|From Smokey LaRue. (location: Blizzard map data for Light's Hope Chapel; Smokey LaRue's own page has no point) (location: server spawn data and community quest database agree)|
A Houses of the Holy|QID|5243|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|55|N|From Leonid Barthalomew the Revered.|
A The Archivist|QID|5251|M|66.4,44.8|Z|1423; Eastern Plaguelands|LVL|55|N|From Duke Nicholas Zverenhoff.|
A The Restless Souls|QID|5282|PRE|5281|M|11.4,26.6|Z|1423; Eastern Plaguelands|LVL|50|N|From Egan.|
A Menethil's Gift|QID|5463|PRE|5462|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|From Leonid Barthalomew the Revered.|
A Dead Man's Plea|QID|8945|PRE|8929;8930|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A The Left Piece of Lord Valthalak's Amulet|QID|8968|PRE|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Stratholme|M|26.1,10.4|Z|1423; Eastern Plaguelands|N|The entrance to Stratholme (Plaguewood, Eastern Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
A Aurius' Reckoning|QID|5125|LVL|55|M|26.1,10.4|Z|1423; Eastern Plaguelands|N|From Aurius. No exact spot on the wiki. The wiki lists Aurius Rivendare at The Slaughter House, Stratholme. Inside Stratholme; the point is the entrance.|
T Aurius' Reckoning|QID|5125|LVL|55|M|26.1,10.4|Z|1423; Eastern Plaguelands|N|To Aurius. No exact spot on the wiki. The wiki lists Aurius Rivendare at The Slaughter House, Stratholme. Inside Stratholme; the point is the entrance.|
C The Flesh Does Not Lie|QID|5212|QO|1|M|26.1,10.4|Z|1423; Eastern Plaguelands|L|13174 10|LVL|55|N|Plagued Flesh Sample (10). No exact spot on the wiki. You suspect that any creature in Stratholme would have said flesh sample. Inside Stratholme; the point is the entrance.|
C The Great Ezra Grimm|QID|5214|QO|1|M|26.0,7.1|Z|1423; Eastern Plaguelands|LVL|55|N|Grimm's Premium Tobacco|
C Houses of the Holy|QID|5243|QO|1|L|13180 5|M|26.0,10.8|Z|1423; Eastern Plaguelands|LVL|55|N|Stratholme Holy Water (5)|
C The Archivist|QID|5251|QO|1|M|26.1,10.4|Z|1423; Eastern Plaguelands|T|Archivist Galford|LVL|55|N|Archivist Galford slain. Inside Stratholme; the point is the entrance.|
C The Archivist|QID|5251|QO|2|M|26.1,10.4|Z|1423; Eastern Plaguelands|LVL|55|N|Archive Burned. Inside Stratholme; the point is the entrance.|
C The Restless Souls|QID|5282|QO|1|M|26.1,10.4|Z|1423; Eastern Plaguelands|U|13289|LVL|50|N|Souls Freed (15). Inside Stratholme; the point is the entrance.|
C Dead Man's Plea|QID|8945|QO|1|M|26.1,10.4|Z|1423; Eastern Plaguelands|LVL|58|N|Ysida Freed. Inside Stratholme; the point is the entrance.|
T Dead Man's Plea|QID|8945|LVL|58|M|26.1,10.4|Z|1423; Eastern Plaguelands|N|To Ysida Harmon. No exact spot on the wiki. Go into Stratholme and rescue Ysida Harmon from Baron Rivendare. Inside Stratholme; the point is the entrance.|
C The Left Piece of Lord Valthalak's Amulet|QID|8968|QO|1|T|Jarien|U|22051|M|31.2,15.3|Z|1423; Eastern Plaguelands|LVL|58|N|Jarien slain (location: Blizzard map data for Stratholme; Jarien and Sothos's own page has no point)|
C The Left Piece of Lord Valthalak's Amulet|QID|8968|QO|2|T|Sothos|M|31.2,15.3|Z|1423; Eastern Plaguelands|LVL|58|N|Sothos slain (location: Blizzard map data for Stratholme; Jarien and Sothos's own page has no point)|
C The Left Piece of Lord Valthalak's Amulet|QID|8968|QO|3|M|22.6,3.4|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
T The Flesh Does Not Lie|QID|5212|M|71.7,49.9|Z|1423; Eastern Plaguelands|LVL|55|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/classic-db spawn of npc 11035)|
T The Great Ezra Grimm|QID|5214|M|70.9,48.4|Z|1423; Eastern Plaguelands|LVL|55|N|To Smokey LaRue. (location: Blizzard map data for Light's Hope Chapel; Smokey LaRue's own page has no point) (location: server spawn data and community quest database agree)|
T Houses of the Holy|QID|5243|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|55|N|To Leonid Barthalomew the Revered.|
T The Archivist|QID|5251|M|66.4,44.8|Z|1423; Eastern Plaguelands|LVL|55|N|To Duke Nicholas Zverenhoff.|
T The Restless Souls|QID|5282|M|11.4,26.6|Z|1423; Eastern Plaguelands|LVL|50|N|To Egan.|
T Menethil's Gift|QID|5463|Z|1420; Tirisfal Glades|LVL|57|N|To Menethil's Gift. No exact spot on the wiki. Travel to Stratholme and find Menethil's Gift.|
T The Left Piece of Lord Valthalak's Amulet|QID|8968|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8987|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8987|QO|1|M|74.8,69.9|Z|1423; Eastern Plaguelands|LVL|58|N|Brilliant Sword of Zealotry|
T More Components of Importance|QID|8987|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Active Agent|QID|5213|PRE|5212|M|71.7,49.9|Z|1423; Eastern Plaguelands|LVL|55|N|From Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/classic-db spawn of npc 11035)|
A The Truth Comes Crashing Down|QID|5262|PRE|5251|U|13250|M|22.6,3.4|Z|1423; Eastern Plaguelands|LVL|55|N|From Head of Balnazzar; the item Head of Balnazzar starts it too. (point: the wiki's Stratholme (Classic) page)|
A The Right Piece of Lord Valthalak's Amulet|QID|8991|PRE|8987|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Stratholme again|M|26.1,10.4|Z|1423; Eastern Plaguelands|N|The entrance to Stratholme (Plaguewood, Eastern Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Active Agent|QID|5213|QO|1|M|26.0,10.8|Z|1423; Eastern Plaguelands|LVL|55|N|Scourge Data|
C The Right Piece of Lord Valthalak's Amulet|QID|8991|QO|1|T|Jarien|U|22051|M|31.2,15.3|Z|1423; Eastern Plaguelands|LVL|58|N|Jarien slain (location: Blizzard map data for Stratholme; Jarien and Sothos's own page has no point)|
C The Right Piece of Lord Valthalak's Amulet|QID|8991|QO|2|T|Sothos|M|31.2,15.3|Z|1423; Eastern Plaguelands|LVL|58|N|Sothos slain (location: Blizzard map data for Stratholme; Jarien and Sothos's own page has no point)|
C The Right Piece of Lord Valthalak's Amulet|QID|8991|QO|3|M|26.1,10.4|Z|1423; Eastern Plaguelands|LVL|58|N|Lord Valthalak's Amulet. Inside Stratholme; the point is the entrance.|
T The Active Agent|QID|5213|M|71.7,49.9|Z|1423; Eastern Plaguelands|LVL|55|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/classic-db spawn of npc 11035)|
T The Truth Comes Crashing Down|QID|5262|M|66.4,44.8|Z|1423; Eastern Plaguelands|LVL|55|N|To Duke Nicholas Zverenhoff.|
T The Right Piece of Lord Valthalak's Amulet|QID|8991|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Above and Beyond|QID|5263|PRE|5262|M|66.4,44.8|Z|1423; Eastern Plaguelands|LVL|55|N|From Duke Nicholas Zverenhoff.|
D Enter Stratholme a third time|M|26.1,10.4|Z|1423; Eastern Plaguelands|N|The entrance to Stratholme (Plaguewood, Eastern Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
C Above and Beyond|QID|5263|QO|1|M|22.6,3.4|Z|1423; Eastern Plaguelands|LVL|55|N|Head of Baron Rivendare|
T Above and Beyond|QID|5263|M|66.4,44.8|Z|1423; Eastern Plaguelands|LVL|55|N|To Duke Nicholas Zverenhoff.|
A Lord Maxwell Tyrosus|QID|5264|PRE|5263|M|66.4,44.8|Z|1423; Eastern Plaguelands|LVL|55|N|From Duke Nicholas Zverenhoff.|
T Lord Maxwell Tyrosus|QID|5264|M|71.8,48.4|Z|1423; Eastern Plaguelands|LVL|55|N|To Lord Maxwell Tyrosus.|
A Menethil's Gift|QID|5464|PRE|5463|Z|1423; Eastern Plaguelands|LVL|57|N|From Menethil's Gift. No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Menethil's Gift|QID|5464|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Proof of Life|QID|8946|PRE|8945|Z|1423; Eastern Plaguelands|LVL|58|N|From Ysida Harmon. No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Proof of Life|QID|8946|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:forever:stratholme:Horde", name="Stratholme (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1423, faction="Horde", minlevel=50, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Key to the City|QID|93680|M|61.6,20.8|Z|1424; Hillsbrad Foothills|FACTION|Horde|LVL|30|N|From Magus Wordeen Voidglare.|
C Key to the City|QID|93680|QO|1|Z|1416; Alterac Mountains|FACTION|Horde|LVL|30|N|Grimy Key No coordinates on the wiki; the quest is in Alterac Mountains.|
T Key to the City|QID|93680|M|61.6,20.8|Z|1424; Hillsbrad Foothills|FACTION|Horde|LVL|30|N|To Magus Wordeen Voidglare.|
A The Champion of the Banshee Queen|QID|5961|M|58.1,91.8|Z|1458; Undercity|FACTION|Horde|LVL|54|N|From Lady Sylvanas Windrunner. No coordinates on the wiki; the quest is in Undercity. (location: cmangos/classic-db spawn of npc 10181)|
T The Champion of the Banshee Queen|QID|5961|Z|1458; Undercity|FACTION|Horde|LVL|54|N|To Nathanos Blightcaller. No exact spot on the wiki. Speak with Nathanos Blightcaller in the Eastern Plaguelands.|
A To Kill With Purpose|QID|6022|PRE|5961|M|22.2,63.5|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|54|N|From Nathanos Blightcaller. No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 11878)|
C To Kill With Purpose|QID|6022|QO|1|U|15454|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|54|N|Coagulated Rot. No exact spot on the wiki. You kill with purpose while you remain on my stead.|
T To Kill With Purpose|QID|6022|M|22.2,63.5|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|54|N|To Nathanos Blightcaller. No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 11878)|
A The Restless Souls|QID|5281|M|69.9,53.6|Z|1423; Eastern Plaguelands|LVL|55|N|From Caretaker Alen.|
T The Restless Souls|QID|5281|M|11.4,26.6|Z|1423; Eastern Plaguelands|LVL|55|N|To Egan.|
A Doctor Theolen Krastinov, the Butcher|QID|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|1|T|Doctor Theolen Krastinov (Classic)|Z|1422; Western Plaguelands|LVL|55|N|Doctor Theolen Krastinov slain. No exact spot on the wiki. The wiki lists Doctor Theolen Krastinov at Hall of the Damned, Scholomance.|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|2|Z|1422; Western Plaguelands|LVL|55|N|Remains of Eva Sarkhoff Burned. No exact spot on the wiki. The Remains of Eva Sarkhoff can be found in Scholomance.|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|3|Z|1422; Western Plaguelands|LVL|55|N|Remains of Lucien Sarkhoff Burned. No exact spot on the wiki. The Remains of Lucien Sarkhoff can be found in Scholomance.|
T Doctor Theolen Krastinov, the Butcher|QID|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|To Eva Sarkhoff. (location: wiki revision 3500398)|
A Krastinov's Bag of Horrors|QID|5515|PRE|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
C Krastinov's Bag of Horrors|QID|5515|QO|1|Z|1422; Western Plaguelands|LVL|55|N|Krastinov's Bag of Horrors (quest item). No exact spot on the wiki. Comes from Jandice Barov. Jandice Barov is a human ghost mini-boss found in Scholomance.|
T Krastinov's Bag of Horrors|QID|5515|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|To Eva Sarkhoff. (location: wiki revision 3500398)|
A Kirtonos the Herald|QID|5384|PRE|5515|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
C Kirtonos the Herald|QID|5384|QO|1|T|Kirtonos the Herald (tactics)|U|13523|M|62.9,57.3|Z|1422; Western Plaguelands|LVL|55|N|Kirtonos the Herald slain (location: Blizzard map data for Gahrron's Withering; Kirtonos the Herald's own page has no point)|
T Kirtonos the Herald|QID|5384|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|To Eva Sarkhoff. (location: wiki revision 3500398)|
A The Human, Ras Frostwhisper|QID|5461|PRE|5384|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|From Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
C The Human, Ras Frostwhisper|QID|5461|QO|1|Z|1422; Western Plaguelands|LVL|57|N|Keepsake of Remembrance No coordinates on the wiki; the quest is in Western Plaguelands.|
T The Human, Ras Frostwhisper|QID|5461|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|To Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
A The Dying, Ras Frostwhisper|QID|5462|PRE|5461|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|From Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
T The Dying, Ras Frostwhisper|QID|5462|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Duskwing, Oh How I Hate Thee...|QID|6135|PRE|6022;6042;6133|M|22.2,63.5|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|56|N|From Nathanos Blightcaller. No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 11878)|
C Duskwing, Oh How I Hate Thee...|QID|6135|QO|1|M|26.1,59.0|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|56|N|Patch of Duskwing's Fur. No exact spot on the wiki. It is said that Duskwing roams the countryside to the north of Marris Stead. (location: community quest database spawn of npc 11897, drops item 15850)|
T Duskwing, Oh How I Hate Thee...|QID|6135|M|22.2,63.5|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|56|N|To Nathanos Blightcaller. No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 11878)|
A An Earnest Proposition|QID|8913|M|34.8,38.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar.|
C An Earnest Proposition|QID|8913|QO|1|L|22381 15|M|38.4,55.6|Z|1451; Silithus|FACTION|Horde|LVL|58|N|Silithus Venom Sample (15) No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 11736, drops item 22381)|
C An Earnest Proposition|QID|8913|QO|2|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Dungeon Set 1 Bracers No coordinates on the wiki; the quest is in Orgrimmar.|
C An Earnest Proposition|QID|8913|QO|3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Required money: 20 No coordinates on the wiki; the quest is in Orgrimmar.|
T An Earnest Proposition|QID|8913|M|34.8,38.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar.|
A A Supernatural Device|QID|8923|PRE|8913;8914;8915;8916;8917;8918;8919;8920|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
T A Supernatural Device|QID|8923|M|51.0,27.0|Z|1446; Tanaris|FACTION|Horde|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A The Ectoplasmic Distiller|QID|8921|PRE|8922;8923|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C The Ectoplasmic Distiller|QID|8921|QO|1|Z|1446; Tanaris|LVL|58|N|Delicate Arcanite Converter No coordinates on the wiki; the quest is in Tanaris.|
C The Ectoplasmic Distiller|QID|8921|QO|2|L|16203 4|Z|1446; Tanaris|LVL|58|N|Greater Eternal Essence (4) No coordinates on the wiki; the quest is in Tanaris.|
C The Ectoplasmic Distiller|QID|8921|QO|3|L|13423 10|Z|1446; Tanaris|LVL|58|N|Stonescale Oil (10) No coordinates on the wiki; the quest is in Tanaris.|
C The Ectoplasmic Distiller|QID|8921|QO|4|L|22338 25|M|60.1,40.4|Z|1428; Burning Steppes|LVL|58|N|Volcanic Ash (25). No exact spot on the wiki. Volcanic Ash can be found in the Burning Steppes, mostly between Blackrock Mountain and Flame Crest. (location: community quest database spawn of object 181098, drops item 22338)|
C The Ectoplasmic Distiller|QID|8921|QO|5|Z|1446; Tanaris|LVL|58|N|Required money: 40 No coordinates on the wiki; the quest is in Tanaris.|
T The Ectoplasmic Distiller|QID|8921|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A Hunting for Ectoplasm|QID|8924|PRE|8921|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C Hunting for Ectoplasm|QID|8924|QO|1|L|21937 12|U|21946|M|51.4,37.3|Z|1451; Silithus|LVL|58|N|Scorched Ectoplasm (12)|
C Hunting for Ectoplasm|QID|8924|QO|2|L|21936 12|M|53.1,43.4|Z|1452; Winterspring|LVL|58|N|Frozen Ectoplasm (12) (location: Blizzard map data for Lake Kel'Theril; Anguished Highborne's own page has no point)|
C Hunting for Ectoplasm|QID|8924|QO|3|L|21935 12|M|75.7,31.4|Z|1423; Eastern Plaguelands|LVL|58|N|Stable Ectoplasm (12) (location: the wiki's Noxious Glade page; Death Singer's own page has no point)|
T Hunting for Ectoplasm|QID|8924|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A A Portable Power Source|QID|8925|PRE|8924|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C A Portable Power Source|QID|8925|QO|1|M|35.7,56.2|Z|1428; Burning Steppes|LVL|58|N|Magma Core (Classic)|
T A Portable Power Source|QID|8925|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A A Shifty Merchant|QID|8928|PRE|8925|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C A Shifty Merchant|QID|8928|QO|1|Z|1452; Winterspring|LVL|58|N|Fel Elemental Rod. No exact spot on the wiki. Search for an imp inside a cave at the entrance of Darkwhisper Gorge in southern Winterspring, purchase a Fel Elemental Rod and return to Mux Manascrambler in Gadgetzan.|
T A Shifty Merchant|QID|8928|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A Return to Mokvar|QID|8978|PRE|8928|M|51.0,27.0|Z|1446; Tanaris|FACTION|Horde|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
T Return to Mokvar|QID|8978|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
A Just Compensation|QID|8927|PRE|8978|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
T Just Compensation|QID|8927|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
A In Search of Anthion|QID|8930|PRE|8927|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
C In Search of Anthion|QID|8930|FACTION|Horde|LVL|58|N|Use the Extra-Dimensional Ghost Revealer at the entrance to Stratholme and speak with the ghost of Anthion Harmon.|
T In Search of Anthion|QID|8930|M|26.1,11.3|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A Anthion's Parting Words|QID|9016|M|26.1,11.3|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
T Anthion's Parting Words|QID|9016|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
A Bodley's Unfortunate Fate|QID|9032|PRE|9016;9017;9018;9019;9020;9021;9022;9023|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
T Bodley's Unfortunate Fate|QID|9032|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Horde|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|1455; Ironforge|LVL|58|N|Incendicite of Incendius. No exact spot on the wiki. Comes from Lord Incendius. The wiki lists Lord Incendius at Shadowforge City, Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Ember of Emberseer No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8965|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8965|QO|1|M|0.0,69.4|Z|1424; Hillsbrad Foothills|LVL|58|N|Soul Ashes of the Banished|
T Components of Importance|QID|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Flesh Does Not Lie|QID|5212|M|71.7,49.9|Z|1423; Eastern Plaguelands|LVL|55|N|From Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/classic-db spawn of npc 11035)|
A The Great Ezra Grimm|QID|5214|M|70.9,48.4|Z|1423; Eastern Plaguelands|LVL|55|N|From Smokey LaRue. (location: Blizzard map data for Light's Hope Chapel; Smokey LaRue's own page has no point) (location: server spawn data and community quest database agree)|
A Houses of the Holy|QID|5243|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|55|N|From Leonid Barthalomew the Revered.|
A The Archivist|QID|5251|M|66.4,44.8|Z|1423; Eastern Plaguelands|LVL|55|N|From Duke Nicholas Zverenhoff.|
A The Restless Souls|QID|5282|PRE|5281|M|11.4,26.6|Z|1423; Eastern Plaguelands|LVL|50|N|From Egan.|
A Menethil's Gift|QID|5463|PRE|5462|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|From Leonid Barthalomew the Revered.|
A Ramstein|QID|6163|PRE|6135;6136|M|22.2,63.5|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|56|N|From Nathanos Blightcaller. No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 11878)|
A Dead Man's Plea|QID|8945|PRE|8929;8930|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A The Left Piece of Lord Valthalak's Amulet|QID|8968|PRE|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Stratholme|M|26.1,10.4|Z|1423; Eastern Plaguelands|N|The entrance to Stratholme (Plaguewood, Eastern Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
A Aurius' Reckoning|QID|5125|LVL|55|M|26.1,10.4|Z|1423; Eastern Plaguelands|N|From Aurius. No exact spot on the wiki. The wiki lists Aurius Rivendare at The Slaughter House, Stratholme. Inside Stratholme; the point is the entrance.|
T Aurius' Reckoning|QID|5125|LVL|55|M|26.1,10.4|Z|1423; Eastern Plaguelands|N|To Aurius. No exact spot on the wiki. The wiki lists Aurius Rivendare at The Slaughter House, Stratholme. Inside Stratholme; the point is the entrance.|
C The Flesh Does Not Lie|QID|5212|QO|1|M|26.1,10.4|Z|1423; Eastern Plaguelands|L|13174 10|LVL|55|N|Plagued Flesh Sample (10). No exact spot on the wiki. You suspect that any creature in Stratholme would have said flesh sample. Inside Stratholme; the point is the entrance.|
C The Great Ezra Grimm|QID|5214|QO|1|M|26.0,7.1|Z|1423; Eastern Plaguelands|LVL|55|N|Grimm's Premium Tobacco|
C Houses of the Holy|QID|5243|QO|1|L|13180 5|M|26.0,10.8|Z|1423; Eastern Plaguelands|LVL|55|N|Stratholme Holy Water (5)|
C The Archivist|QID|5251|QO|1|M|26.1,10.4|Z|1423; Eastern Plaguelands|T|Archivist Galford|LVL|55|N|Archivist Galford slain. Inside Stratholme; the point is the entrance.|
C The Archivist|QID|5251|QO|2|M|26.1,10.4|Z|1423; Eastern Plaguelands|LVL|55|N|Archive Burned. Inside Stratholme; the point is the entrance.|
C The Restless Souls|QID|5282|QO|1|M|26.1,10.4|Z|1423; Eastern Plaguelands|U|13289|LVL|50|N|Souls Freed (15). Inside Stratholme; the point is the entrance.|
C Ramstein|QID|6163|QO|1|M|22.6,3.4|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|56|N|Head of Ramstein the Gorger|
C Dead Man's Plea|QID|8945|QO|1|M|26.1,10.4|Z|1423; Eastern Plaguelands|LVL|58|N|Ysida Freed. Inside Stratholme; the point is the entrance.|
T Dead Man's Plea|QID|8945|LVL|58|M|26.1,10.4|Z|1423; Eastern Plaguelands|N|To Ysida Harmon. No exact spot on the wiki. Go into Stratholme and rescue Ysida Harmon from Baron Rivendare. Inside Stratholme; the point is the entrance.|
C The Left Piece of Lord Valthalak's Amulet|QID|8968|QO|1|T|Jarien|U|22051|M|31.2,15.3|Z|1423; Eastern Plaguelands|LVL|58|N|Jarien slain (location: Blizzard map data for Stratholme; Jarien and Sothos's own page has no point)|
C The Left Piece of Lord Valthalak's Amulet|QID|8968|QO|2|T|Sothos|M|31.2,15.3|Z|1423; Eastern Plaguelands|LVL|58|N|Sothos slain (location: Blizzard map data for Stratholme; Jarien and Sothos's own page has no point)|
C The Left Piece of Lord Valthalak's Amulet|QID|8968|QO|3|M|22.6,3.4|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
T The Flesh Does Not Lie|QID|5212|M|71.7,49.9|Z|1423; Eastern Plaguelands|LVL|55|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/classic-db spawn of npc 11035)|
T The Great Ezra Grimm|QID|5214|M|70.9,48.4|Z|1423; Eastern Plaguelands|LVL|55|N|To Smokey LaRue. (location: Blizzard map data for Light's Hope Chapel; Smokey LaRue's own page has no point) (location: server spawn data and community quest database agree)|
T Houses of the Holy|QID|5243|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|55|N|To Leonid Barthalomew the Revered.|
T The Archivist|QID|5251|M|66.4,44.8|Z|1423; Eastern Plaguelands|LVL|55|N|To Duke Nicholas Zverenhoff.|
T The Restless Souls|QID|5282|M|11.4,26.6|Z|1423; Eastern Plaguelands|LVL|50|N|To Egan.|
T Menethil's Gift|QID|5463|Z|1420; Tirisfal Glades|LVL|57|N|To Menethil's Gift. No exact spot on the wiki. Travel to Stratholme and find Menethil's Gift.|
T Ramstein|QID|6163|M|22.2,63.5|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|56|N|To Nathanos Blightcaller. No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 11878)|
T The Left Piece of Lord Valthalak's Amulet|QID|8968|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8987|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8987|QO|1|M|74.8,69.9|Z|1423; Eastern Plaguelands|LVL|58|N|Brilliant Sword of Zealotry|
T More Components of Importance|QID|8987|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Active Agent|QID|5213|PRE|5212|M|71.7,49.9|Z|1423; Eastern Plaguelands|LVL|55|N|From Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/classic-db spawn of npc 11035)|
A The Truth Comes Crashing Down|QID|5262|PRE|5251|U|13250|M|22.6,3.4|Z|1423; Eastern Plaguelands|LVL|55|N|From Head of Balnazzar; the item Head of Balnazzar starts it too. (point: the wiki's Stratholme (Classic) page)|
A The Right Piece of Lord Valthalak's Amulet|QID|8991|PRE|8987|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Stratholme again|M|26.1,10.4|Z|1423; Eastern Plaguelands|N|The entrance to Stratholme (Plaguewood, Eastern Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Active Agent|QID|5213|QO|1|M|26.0,10.8|Z|1423; Eastern Plaguelands|LVL|55|N|Scourge Data|
C The Right Piece of Lord Valthalak's Amulet|QID|8991|QO|1|T|Jarien|U|22051|M|31.2,15.3|Z|1423; Eastern Plaguelands|LVL|58|N|Jarien slain (location: Blizzard map data for Stratholme; Jarien and Sothos's own page has no point)|
C The Right Piece of Lord Valthalak's Amulet|QID|8991|QO|2|T|Sothos|M|31.2,15.3|Z|1423; Eastern Plaguelands|LVL|58|N|Sothos slain (location: Blizzard map data for Stratholme; Jarien and Sothos's own page has no point)|
C The Right Piece of Lord Valthalak's Amulet|QID|8991|QO|3|M|26.1,10.4|Z|1423; Eastern Plaguelands|LVL|58|N|Lord Valthalak's Amulet. Inside Stratholme; the point is the entrance.|
T The Active Agent|QID|5213|M|71.7,49.9|Z|1423; Eastern Plaguelands|LVL|55|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/classic-db spawn of npc 11035)|
T The Truth Comes Crashing Down|QID|5262|M|66.4,44.8|Z|1423; Eastern Plaguelands|LVL|55|N|To Duke Nicholas Zverenhoff.|
T The Right Piece of Lord Valthalak's Amulet|QID|8991|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Above and Beyond|QID|5263|PRE|5262|M|66.4,44.8|Z|1423; Eastern Plaguelands|LVL|55|N|From Duke Nicholas Zverenhoff.|
D Enter Stratholme a third time|M|26.1,10.4|Z|1423; Eastern Plaguelands|N|The entrance to Stratholme (Plaguewood, Eastern Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
C Above and Beyond|QID|5263|QO|1|M|22.6,3.4|Z|1423; Eastern Plaguelands|LVL|55|N|Head of Baron Rivendare|
T Above and Beyond|QID|5263|M|66.4,44.8|Z|1423; Eastern Plaguelands|LVL|55|N|To Duke Nicholas Zverenhoff.|
A Lord Maxwell Tyrosus|QID|5264|PRE|5263|M|66.4,44.8|Z|1423; Eastern Plaguelands|LVL|55|N|From Duke Nicholas Zverenhoff.|
T Lord Maxwell Tyrosus|QID|5264|M|71.8,48.4|Z|1423; Eastern Plaguelands|LVL|55|N|To Lord Maxwell Tyrosus.|
A Menethil's Gift|QID|5464|PRE|5463|Z|1423; Eastern Plaguelands|LVL|57|N|From Menethil's Gift. No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Menethil's Gift|QID|5464|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Proof of Life|QID|8946|PRE|8945|Z|1423; Eastern Plaguelands|LVL|58|N|From Ysida Harmon. No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Proof of Life|QID|8946|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:forever:scholomance:Alliance", name="Scholomance (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1422, faction="Alliance", minlevel=52, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A A Call to Arms: The Plaguelands!|QID|5066|Z|1457; Darnassus|FACTION|Alliance|LVL|50|N|From Herald Moonstalker. No coordinates on the wiki; the quest is in Darnassus.|
T A Call to Arms: The Plaguelands!|QID|5066|M|42.7,84.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|To Commander Ashlam Valorfist. No exact spot on the wiki. The wiki lists Commander Ashlam Valorfist at Chillwind Camp, Western Plaguelands. (location: cmangos/classic-db spawn of npc 10838)|
A Broodling Essence|QID|4726|M|65.2,24.0|Z|1428; Burning Steppes|LVL|50|N|From Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
C Broodling Essence|QID|4726|QO|1|L|12283 8|U|12284|M|63.8,57.3|Z|1428; Burning Steppes|LVL|50|N|Broodling Essence (8) No coordinates on the wiki; the quest is in Burning Steppes. (location: community quest database spawn of object 175264, drops item 12283)|
T Broodling Essence|QID|4726|M|65.2,24.0|Z|1428; Burning Steppes|LVL|50|N|To Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
A Clear the Way|QID|5092|PRE|5066;5090;5091|M|42.7,84.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|From Commander Ashlam Valorfist. No exact spot on the wiki. The wiki lists Commander Ashlam Valorfist at Chillwind Camp, Western Plaguelands. (location: cmangos/classic-db spawn of npc 10838)|
C Clear the Way|QID|5092|QO|1|T|Skeletal Flayer|M|38.6,57.1|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|Skeletal Flayers slain (10). No exact spot on the wiki. Skeletal Flayers are skeletal warriors found in the Sorrow Hill Crypt in the Western Plaguelands during Ambushed!. (location: cmangos/classic-db spawn of npc 1783)|
C Clear the Way|QID|5092|QO|2|T|Slavering Ghoul|M|49.9,76.7|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|Slavering Ghouls slain (10). No exact spot on the wiki. Kill 10 Skeletal Flayers and 10 Slavering Ghouls in Sorrow Hill. (location: cmangos/classic-db spawn of npc 1791)|
T Clear the Way|QID|5092|M|42.7,84.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|To Commander Ashlam Valorfist. No exact spot on the wiki. The wiki lists Commander Ashlam Valorfist at Chillwind Camp, Western Plaguelands. (location: cmangos/classic-db spawn of npc 10838)|
A Felnok Steelspring|QID|4808|PRE|4726|M|65.2,24.0|Z|1428; Burning Steppes|LVL|50|N|From Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
T Felnok Steelspring|QID|4808|M|62.0,39.0|Z|1452; Winterspring|LVL|50|N|To Felnok Steelspring. (location: wiki revision 3266493)|
A Return to Tinkee|QID|4810|PRE|4808|M|62.0,39.0|Z|1452; Winterspring|LVL|52|N|From Felnok Steelspring. (location: wiki revision 3266493)|
T Return to Tinkee|QID|4810|M|65.2,24.0|Z|1428; Burning Steppes|LVL|52|N|To Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
A All Along the Watchtowers|QID|5097|PRE|5092|M|42.7,84.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|From Commander Ashlam Valorfist. No exact spot on the wiki. The wiki lists Commander Ashlam Valorfist at Chillwind Camp, Western Plaguelands. (location: cmangos/classic-db spawn of npc 10838)|
C All Along the Watchtowers|QID|5097|QO|1|U|12815|M|40.0,71.6|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|Tower One marked. No exact spot on the wiki. Using the Beacon Torch, mark each tower in Andorhal; you will need to stand in the doorway of the tower to successfully mark it. (location: cmangos/classic-db spawn of npc 10902)|
C All Along the Watchtowers|QID|5097|QO|2|M|42.3,66.2|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|Tower Two marked. No exact spot on the wiki. Using the Beacon Torch, mark each tower in Andorhal; you will need to stand in the doorway of the tower to successfully mark it. (location: cmangos/classic-db spawn of npc 10903)|
C All Along the Watchtowers|QID|5097|QO|3|M|44.3,63.3|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|Tower Three marked. No exact spot on the wiki. Using the Beacon Torch, mark each tower in Andorhal; you will need to stand in the doorway of the tower to successfully mark it. (location: cmangos/classic-db spawn of npc 10904)|
C All Along the Watchtowers|QID|5097|QO|4|M|46.6,71.1|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|Tower Four marked. No exact spot on the wiki. Using the Beacon Torch, mark each tower in Andorhal; you will need to stand in the doorway of the tower to successfully mark it. (location: cmangos/classic-db spawn of npc 10905)|
T All Along the Watchtowers|QID|5097|M|42.7,84.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|To Commander Ashlam Valorfist. No exact spot on the wiki. The wiki lists Commander Ashlam Valorfist at Chillwind Camp, Western Plaguelands. (location: cmangos/classic-db spawn of npc 10838)|
A Scholomance|QID|5533|PRE|5097|M|42.7,84.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|From Commander Ashlam Valorfist. No exact spot on the wiki. The wiki lists Commander Ashlam Valorfist at Chillwind Camp, Western Plaguelands. (location: cmangos/classic-db spawn of npc 10838)|
T Scholomance|QID|5533|M|42.7,83.8|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|To Alchemist Arbington. No exact spot on the wiki. Alchemist Arbington is a human quest giver located at Chillwind Camp in the Western Plaguelands. (location: cmangos/classic-db spawn of npc 11056)|
A Skeletal Fragments|QID|5537|PRE|5533|M|42.7,83.8|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|From Alchemist Arbington. No exact spot on the wiki. Alchemist Arbington is a human quest giver located at Chillwind Camp in the Western Plaguelands. (location: cmangos/classic-db spawn of npc 11056)|
C Skeletal Fragments|QID|5537|QO|1|L|14619 15|M|40.1,57.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|Skeletal Fragments (15)|
T Skeletal Fragments|QID|5537|M|42.7,83.8|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|To Alchemist Arbington. No exact spot on the wiki. Alchemist Arbington is a human quest giver located at Chillwind Camp in the Western Plaguelands. (location: cmangos/classic-db spawn of npc 11056)|
A Mold Rhymes With...|QID|5538|PRE|5537|M|42.7,83.8|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|From Alchemist Arbington. No exact spot on the wiki. Alchemist Arbington is a human quest giver located at Chillwind Camp in the Western Plaguelands. (location: cmangos/classic-db spawn of npc 11056)|
C Mold Rhymes With...|QID|5538|QO|1|U|14628|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|Required: 15 No coordinates on the wiki; the quest is in Western Plaguelands.|
T Mold Rhymes With...|QID|5538|M|51.5,28.8|Z|1446; Tanaris|FACTION|Alliance|LVL|55|N|To Krinkle Goodsteel.|
A Fire Plume Forged|QID|5801|PRE|5538|M|51.5,28.8|Z|1446; Tanaris|FACTION|Alliance|LVL|55|N|From Krinkle Goodsteel.|
C Fire Plume Forged|QID|5801|QO|1|Z|1446; Tanaris|FACTION|Alliance|LVL|55|N|Unfinished Skeleton Key. No exact spot on the wiki. You must be on the shore of the lava lake that is in front of Blazerunner's cave.|
T Fire Plume Forged|QID|5801|M|42.7,83.8|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|To Alchemist Arbington. No exact spot on the wiki. Alchemist Arbington is a human quest giver located at Chillwind Camp in the Western Plaguelands. (location: cmangos/classic-db spawn of npc 11056)|
A Tinkee Steamboil|QID|4907|PRE|4810|M|62.0,39.0|Z|1452; Winterspring|LVL|57|N|From Felnok Steelspring. (location: wiki revision 3266493)|
T Tinkee Steamboil|QID|4907|M|65.2,24.0|Z|1428; Burning Steppes|LVL|57|N|To Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
A Egg Freezing|QID|4734|PRE|4907|M|65.2,24.0|Z|1428; Burning Steppes|LVL|57|N|From Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
C Egg Freezing|QID|4734|QO|1|U|12286|LVL|57|N|Test the Eggscilliscope Prototype. No exact spot on the wiki. Use the Eggscilloscope Prototype on an egg in the Rookery.|
T Egg Freezing|QID|4734|M|65.2,24.0|Z|1428; Burning Steppes|LVL|57|N|To Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
A Egg Collection|QID|4735|PRE|4734|M|65.2,24.0|Z|1428; Burning Steppes|LVL|57|N|From Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
C Egg Collection|QID|4735|QO|1|U|12287|LVL|57|N|Collected Dragon Egg (8) No coordinates on the wiki.|
T Egg Collection|QID|4735|M|65.2,24.0|Z|1428; Burning Steppes|LVL|57|N|To Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
A Leonid Barthalomew|QID|5522|PRE|4735|M|65.2,24.0|Z|1428; Burning Steppes|LVL|57|N|From Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
T Leonid Barthalomew|QID|5522|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Araj's Scarab|QID|5803|PRE|5801|M|42.7,83.8|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|From Alchemist Arbington. No exact spot on the wiki. Alchemist Arbington is a human quest giver located at Chillwind Camp in the Western Plaguelands. (location: cmangos/classic-db spawn of npc 11056)|
C Araj's Scarab|QID|5803|QO|1|M|44.0,69.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|Araj's Scarab|
T Araj's Scarab|QID|5803|M|42.7,83.8|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|To Alchemist Arbington. No exact spot on the wiki. Alchemist Arbington is a human quest giver located at Chillwind Camp in the Western Plaguelands. (location: cmangos/classic-db spawn of npc 11056)|
A The Key to Scholomance|QID|5505|PRE|5803|M|42.7,83.8|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|From Alchemist Arbington. No exact spot on the wiki. Alchemist Arbington is a human quest giver located at Chillwind Camp in the Western Plaguelands. (location: cmangos/classic-db spawn of npc 11056)|
T The Key to Scholomance|QID|5505|M|42.7,83.8|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|To Alchemist Arbington. No exact spot on the wiki. Alchemist Arbington is a human quest giver located at Chillwind Camp in the Western Plaguelands. (location: cmangos/classic-db spawn of npc 11056)|
A Anthion's Parting Words|QID|8951|M|26.1,11.3|Z|1423; Eastern Plaguelands|FACTION|Alliance|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
T Anthion's Parting Words|QID|8951|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|To Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
A Bodley's Unfortunate Fate|QID|8960|PRE|8951;8952;8953;8954;8955;8956;8957;8958|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
T Bodley's Unfortunate Fate|QID|8960|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|1455; Ironforge|LVL|58|N|Incendicite of Incendius. No exact spot on the wiki. Comes from Lord Incendius. The wiki lists Lord Incendius at Shadowforge City, Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Ember of Emberseer No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8965|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8965|QO|1|M|0.0,69.4|Z|1424; Hillsbrad Foothills|LVL|58|N|Soul Ashes of the Banished|
T Components of Importance|QID|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Plagued Hatchlings|QID|5529|M|71.7,49.9|Z|1423; Eastern Plaguelands|LVL|55|N|From Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/classic-db spawn of npc 11035)|
A Barov Family Fortune|QID|5343|M|43.6,83.6|Z|1420; Tirisfal Glades|FACTION|Alliance|LVL|52|N|From Weldon Barov.|
A Doctor Theolen Krastinov, the Butcher|QID|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
A Betina Bigglezink|QID|5531|PRE|5522|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|From Leonid Barthalomew the Revered.|
A The Left Piece of Lord Valthalak's Amulet|QID|8969|PRE|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Scholomance|M|69.1,73.0|Z|1422; Western Plaguelands|N|The entrance to Scholomance (Caer Darrow, Western Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
C Plagued Hatchlings|QID|5529|QO|1|M|69.1,73.0|Z|1422; Western Plaguelands|T|Plagued Hatchling|LVL|55|N|Plagued Hatchling slain (20). No exact spot on the wiki. Plagued Hatchlings are plagued whelps that can be found in the Great Ossuary in Scholomance. Inside Scholomance; the point is the entrance.|
C Barov Family Fortune|QID|5343|QO|1|M|69.1,73.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|52|N|The Deed to Brill. No exact spot on the wiki. The Deed to Brill is located in the Laboratory room of Scholomance (halfway down and to the right). Inside Scholomance; the point is the entrance.|
C Barov Family Fortune|QID|5343|QO|2|M|69.1,73.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|52|N|The Deed to Caer Darrow. No exact spot on the wiki. The Deed to Caer Darrow is located in Scholomance in the Barov Family Vault next to Lord Alexei Barov. Inside Scholomance; the point is the entrance.|
C Barov Family Fortune|QID|5343|QO|3|M|69.1,73.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|52|N|The Deed to Southshore. No exact spot on the wiki. The Deed to Southshore is located in The Reliquary room of Scholomance (in the northeast corner on a table). Inside Scholomance; the point is the entrance.|
C Barov Family Fortune|QID|5343|QO|4|M|69.1,73.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|52|N|The Deed to Tarren Mill. No exact spot on the wiki. The Deed to Tarren Mill is located in Scholomance in the room immediately following the Chamber of Summoning (on a table at the far right end). Inside Scholomance; the point is the entrance.|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|1|M|69.1,73.0|Z|1422; Western Plaguelands|T|Doctor Theolen Krastinov (Classic)|LVL|55|N|Doctor Theolen Krastinov slain. No exact spot on the wiki. The wiki lists Doctor Theolen Krastinov at Hall of the Damned, Scholomance. Inside Scholomance; the point is the entrance.|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|2|M|69.1,73.0|Z|1422; Western Plaguelands|LVL|55|N|Remains of Eva Sarkhoff Burned. No exact spot on the wiki. The Remains of Eva Sarkhoff can be found in Scholomance. Inside Scholomance; the point is the entrance.|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|3|M|69.1,73.0|Z|1422; Western Plaguelands|LVL|55|N|Remains of Lucien Sarkhoff Burned. No exact spot on the wiki. The Remains of Lucien Sarkhoff can be found in Scholomance. Inside Scholomance; the point is the entrance.|
T Doctor Theolen Krastinov, the Butcher|QID|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|To Eva Sarkhoff. (location: wiki revision 3500398)|
A Krastinov's Bag of Horrors|QID|5515|PRE|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
C Krastinov's Bag of Horrors|QID|5515|QO|1|M|69.1,73.0|Z|1422; Western Plaguelands|LVL|55|N|Krastinov's Bag of Horrors (quest item). No exact spot on the wiki. Comes from Jandice Barov. Jandice Barov is a human ghost mini-boss found in Scholomance. Inside Scholomance; the point is the entrance.|
T Krastinov's Bag of Horrors|QID|5515|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|To Eva Sarkhoff. (location: wiki revision 3500398)|
A Kirtonos the Herald|QID|5384|PRE|5515|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
C Kirtonos the Herald|QID|5384|QO|1|T|Kirtonos the Herald (tactics)|U|13523|M|62.9,57.3|Z|1422; Western Plaguelands|LVL|55|N|Kirtonos the Herald slain (location: Blizzard map data for Gahrron's Withering; Kirtonos the Herald's own page has no point)|
C The Left Piece of Lord Valthalak's Amulet|QID|8969|QO|1|M|69.1,73.0|Z|1422; Western Plaguelands|T|Kormok|U|22052|LVL|58|N|Kormok slain. No exact spot on the wiki. Kormok is an ogre necromancer boss found in Scholomance. Inside Scholomance; the point is the entrance.|
C The Left Piece of Lord Valthalak's Amulet|QID|8969|QO|2|M|22.6,3.4|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
T Plagued Hatchlings|QID|5529|M|71.7,49.9|Z|1423; Eastern Plaguelands|LVL|55|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/classic-db spawn of npc 11035)|
T Barov Family Fortune|QID|5343|M|43.6,83.6|Z|1420; Tirisfal Glades|FACTION|Alliance|LVL|52|N|To Weldon Barov.|
T Betina Bigglezink|QID|5531|M|71.7,49.9|Z|1423; Eastern Plaguelands|LVL|57|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/classic-db spawn of npc 11035)|
T The Left Piece of Lord Valthalak's Amulet|QID|8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
T Kirtonos the Herald|QID|5384|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|To Eva Sarkhoff. (location: wiki revision 3500398)|
A The Human, Ras Frostwhisper|QID|5461|PRE|5384|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|From Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
C The Human, Ras Frostwhisper|QID|5461|QO|1|Z|1422; Western Plaguelands|LVL|57|N|Keepsake of Remembrance No coordinates on the wiki; the quest is in Western Plaguelands.|
T The Human, Ras Frostwhisper|QID|5461|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|To Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
A The Dying, Ras Frostwhisper|QID|5462|PRE|5461|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|From Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
T The Dying, Ras Frostwhisper|QID|5462|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Menethil's Gift|QID|5463|PRE|5462|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|From Leonid Barthalomew the Revered.|
T Menethil's Gift|QID|5463|Z|1420; Tirisfal Glades|LVL|57|N|To Menethil's Gift. No exact spot on the wiki. Travel to Stratholme and find Menethil's Gift.|
A Menethil's Gift|QID|5464|PRE|5463|Z|1423; Eastern Plaguelands|LVL|57|N|From Menethil's Gift. No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Menethil's Gift|QID|5464|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Soulbound Keepsake|QID|5465|PRE|5464|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|From Leonid Barthalomew the Revered.|
T Soulbound Keepsake|QID|5465|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|To Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8988|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8988|QO|1|M|0.0,69.4|Z|1424; Hillsbrad Foothills|LVL|58|N|Soul Ashes of the Banished|
T More Components of Importance|QID|8988|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Lich, Ras Frostwhisper|QID|5466|PRE|5465|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|From Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
A Dawn's Gambit|QID|4771|PRE|5531|M|71.7,49.9|Z|1423; Eastern Plaguelands|LVL|57|N|From Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/classic-db spawn of npc 11035)|
A The Right Piece of Lord Valthalak's Amulet|QID|8992|PRE|8988|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Scholomance again|M|69.1,73.0|Z|1422; Western Plaguelands|N|The entrance to Scholomance (Caer Darrow, Western Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Lich, Ras Frostwhisper|QID|5466|QO|1|M|69.1,73.0|Z|1422; Western Plaguelands|U|13624|LVL|57|N|Human Head of Ras Frostwhisper. No exact spot on the wiki. Comes from Ras Frostwhisper. The wiki lists Ras Frostwhisper at Laboratory, Scholomance. Inside Scholomance; the point is the entrance.|
C Dawn's Gambit|QID|4771|QO|1|M|69.1,73.0|Z|1422; Western Plaguelands|T|Vectus|U|12368|LVL|57|N|Vectus slain. No exact spot on the wiki. The wiki lists Vectus at Viewing Room, Scholomance. Inside Scholomance; the point is the entrance.|
C Dawn's Gambit|QID|4771|QO|2|M|69.1,73.0|Z|1422; Western Plaguelands|LVL|57|N|Place Dawn's Gambit. No exact spot on the wiki. Place Dawn's Gambit in the Viewing Room of the Scholomance. Inside Scholomance; the point is the entrance.|
C The Right Piece of Lord Valthalak's Amulet|QID|8992|QO|1|M|69.1,73.0|Z|1422; Western Plaguelands|T|Kormok|U|22052|LVL|58|N|Kormok slain. No exact spot on the wiki. Kormok is an ogre necromancer boss found in Scholomance. Inside Scholomance; the point is the entrance.|
C The Right Piece of Lord Valthalak's Amulet|QID|8992|QO|2|M|69.1,73.0|Z|1422; Western Plaguelands|LVL|58|N|Lord Valthalak's Amulet. Inside Scholomance; the point is the entrance.|
T The Lich, Ras Frostwhisper|QID|5466|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|To Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
T Dawn's Gambit|QID|4771|M|71.7,49.9|Z|1423; Eastern Plaguelands|LVL|57|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/classic-db spawn of npc 11035)|
T The Right Piece of Lord Valthalak's Amulet|QID|8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Last Barov|QID|5344|PRE|5343|M|43.6,83.6|Z|1420; Tirisfal Glades|FACTION|Alliance|LVL|58|N|From Weldon Barov.|
C The Last Barov|QID|5344|QO|1|M|83.0,71.6|Z|1420; Tirisfal Glades|FACTION|Alliance|LVL|58|N|Head of Alexi Barov|
C The Last Barov|QID|5344|QO|2|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|58|N|Suggested Players [3] No coordinates on the wiki; the quest is in Western Plaguelands.|
T The Last Barov|QID|5344|M|43.6,83.6|Z|1420; Tirisfal Glades|FACTION|Alliance|LVL|58|N|To Weldon Barov.|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:forever:scholomance:Horde", name="Scholomance (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1422, faction="Horde", minlevel=52, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A A Call to Arms: The Plaguelands!|QID|5093|M|48.2,66.1|Z|1454; Orgrimmar|FACTION|Horde|LVL|50|N|From Warcaller Gorlach. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 10880)|
T A Call to Arms: The Plaguelands!|QID|5093|M|83.1,68.9|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|50|N|To High Executor Derrington. No exact spot on the wiki. High Executor Derrington is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/classic-db spawn of npc 10837)|
A Broodling Essence|QID|4726|M|65.2,24.0|Z|1428; Burning Steppes|LVL|50|N|From Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
C Broodling Essence|QID|4726|QO|1|L|12283 8|U|12284|M|63.8,57.3|Z|1428; Burning Steppes|LVL|50|N|Broodling Essence (8) No coordinates on the wiki; the quest is in Burning Steppes. (location: community quest database spawn of object 175264, drops item 12283)|
T Broodling Essence|QID|4726|M|65.2,24.0|Z|1428; Burning Steppes|LVL|50|N|To Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
A Scarlet Diversions|QID|5096|PRE|5093;5094;5095|M|83.1,68.9|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|50|N|From High Executor Derrington. No exact spot on the wiki. High Executor Derrington is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/classic-db spawn of npc 10837)|
C Scarlet Diversions|QID|5096|QO|1|U|12807|M|40.7,52.0|Z|1422; Western Plaguelands|FACTION|Horde|LVL|50|N|Destroy the command tent and plant the Scourge banner in the camp. No exact spot on the wiki. Once the tent has burned down, you can plant the Scourge Banner in the middle of the camp. (location: community quest database spawn of quest area 5096)|
T Scarlet Diversions|QID|5096|M|83.1,68.9|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|50|N|To High Executor Derrington. No exact spot on the wiki. High Executor Derrington is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/classic-db spawn of npc 10837)|
A Felnok Steelspring|QID|4808|PRE|4726|M|65.2,24.0|Z|1428; Burning Steppes|LVL|50|N|From Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
T Felnok Steelspring|QID|4808|M|62.0,39.0|Z|1452; Winterspring|LVL|50|N|To Felnok Steelspring. (location: wiki revision 3266493)|
A Return to Tinkee|QID|4810|PRE|4808|M|62.0,39.0|Z|1452; Winterspring|LVL|52|N|From Felnok Steelspring. (location: wiki revision 3266493)|
T Return to Tinkee|QID|4810|M|65.2,24.0|Z|1428; Burning Steppes|LVL|52|N|To Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
A All Along the Watchtowers|QID|5098|PRE|5096|M|83.1,68.9|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|50|N|From High Executor Derrington. No exact spot on the wiki. High Executor Derrington is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/classic-db spawn of npc 10837)|
C All Along the Watchtowers|QID|5098|QO|1|U|12815|M|40.0,71.6|Z|1422; Western Plaguelands|FACTION|Horde|LVL|50|N|Tower One marked. No exact spot on the wiki. Using the Beacon Torch, mark each tower in Andorhal; you will need to stand in the doorway of the tower to successfully mark it. (location: cmangos/classic-db spawn of npc 10902)|
C All Along the Watchtowers|QID|5098|QO|2|M|42.3,66.2|Z|1422; Western Plaguelands|FACTION|Horde|LVL|50|N|Tower Two marked. No exact spot on the wiki. Using the Beacon Torch, mark each tower in Andorhal; you will need to stand in the doorway of the tower to successfully mark it. (location: cmangos/classic-db spawn of npc 10903)|
C All Along the Watchtowers|QID|5098|QO|3|M|44.3,63.3|Z|1422; Western Plaguelands|FACTION|Horde|LVL|50|N|Tower Three marked. No exact spot on the wiki. Using the Beacon Torch, mark each tower in Andorhal; you will need to stand in the doorway of the tower to successfully mark it. (location: cmangos/classic-db spawn of npc 10904)|
C All Along the Watchtowers|QID|5098|QO|4|M|46.6,71.1|Z|1422; Western Plaguelands|FACTION|Horde|LVL|50|N|Tower Four marked. No exact spot on the wiki. Using the Beacon Torch, mark each tower in Andorhal; you will need to stand in the doorway of the tower to successfully mark it. (location: cmangos/classic-db spawn of npc 10905)|
T All Along the Watchtowers|QID|5098|M|83.1,68.9|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|50|N|To High Executor Derrington. No exact spot on the wiki. High Executor Derrington is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/classic-db spawn of npc 10837)|
A Scholomance|QID|838|PRE|5098|M|83.1,68.9|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|From High Executor Derrington. No exact spot on the wiki. High Executor Derrington is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/classic-db spawn of npc 10837)|
T Scholomance|QID|838|M|83.3,69.2|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|To Apothecary Dithers. No exact spot on the wiki. Apothecary Dithers is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/classic-db spawn of npc 11057)|
A Skeletal Fragments|QID|964|PRE|838|M|83.3,69.2|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|From Apothecary Dithers. No exact spot on the wiki. Apothecary Dithers is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/classic-db spawn of npc 11057)|
C Skeletal Fragments|QID|964|QO|1|L|14619 15|M|40.1,57.0|Z|1422; Western Plaguelands|FACTION|Horde|LVL|55|N|Skeletal Fragments (15)|
T Skeletal Fragments|QID|964|M|83.3,69.2|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|To Apothecary Dithers. No exact spot on the wiki. Apothecary Dithers is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/classic-db spawn of npc 11057)|
A Mold Rhymes With...|QID|5514|PRE|964|M|83.3,69.2|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|From Apothecary Dithers. No exact spot on the wiki. Apothecary Dithers is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/classic-db spawn of npc 11057)|
C Mold Rhymes With...|QID|5514|QO|1|U|14628|Z|1422; Western Plaguelands|FACTION|Horde|LVL|55|N|Required Money: 15 No coordinates on the wiki; the quest is in Western Plaguelands.|
T Mold Rhymes With...|QID|5514|M|51.5,28.8|Z|1446; Tanaris|FACTION|Horde|LVL|55|N|To Krinkle Goodsteel.|
A Fire Plume Forged|QID|5802|PRE|5514|M|51.5,28.8|Z|1446; Tanaris|FACTION|Horde|LVL|55|N|From Krinkle Goodsteel.|
C Fire Plume Forged|QID|5802|QO|1|U|14644|Z|1446; Tanaris|FACTION|Horde|LVL|55|N|Unfinished Skeleton Key. No exact spot on the wiki. You must be on the shore of the lava lake that is in front of Blazerunner's cave.|
T Fire Plume Forged|QID|5802|M|83.3,69.2|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|To Apothecary Dithers. No exact spot on the wiki. Apothecary Dithers is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/classic-db spawn of npc 11057)|
A Tinkee Steamboil|QID|4907|PRE|4810|M|62.0,39.0|Z|1452; Winterspring|LVL|57|N|From Felnok Steelspring. (location: wiki revision 3266493)|
T Tinkee Steamboil|QID|4907|M|65.2,24.0|Z|1428; Burning Steppes|LVL|57|N|To Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
A Egg Freezing|QID|4734|PRE|4907|M|65.2,24.0|Z|1428; Burning Steppes|LVL|57|N|From Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
C Egg Freezing|QID|4734|QO|1|U|12286|LVL|57|N|Test the Eggscilliscope Prototype. No exact spot on the wiki. Use the Eggscilloscope Prototype on an egg in the Rookery.|
T Egg Freezing|QID|4734|M|65.2,24.0|Z|1428; Burning Steppes|LVL|57|N|To Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
A Egg Collection|QID|4735|PRE|4734|M|65.2,24.0|Z|1428; Burning Steppes|LVL|57|N|From Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
C Egg Collection|QID|4735|QO|1|U|12287|LVL|57|N|Collected Dragon Egg (8) No coordinates on the wiki.|
T Egg Collection|QID|4735|M|65.2,24.0|Z|1428; Burning Steppes|LVL|57|N|To Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
A Leonid Barthalomew|QID|5522|PRE|4735|M|65.2,24.0|Z|1428; Burning Steppes|LVL|57|N|From Tinkee Steamboil. No exact spot on the wiki. The wiki lists Tinkee Steamboil at Flame Crest, Burning Steppes. (location: cmangos/classic-db spawn of npc 10267)|
T Leonid Barthalomew|QID|5522|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Araj's Scarab|QID|5804|PRE|5802|M|83.3,69.2|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|From Apothecary Dithers. No exact spot on the wiki. Apothecary Dithers is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/classic-db spawn of npc 11057)|
C Araj's Scarab|QID|5804|QO|1|M|44.0,69.0|Z|1422; Western Plaguelands|FACTION|Horde|LVL|55|N|Araj's Scarab|
T Araj's Scarab|QID|5804|M|83.3,69.2|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|To Apothecary Dithers. No exact spot on the wiki. Apothecary Dithers is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/classic-db spawn of npc 11057)|
A The Key to Scholomance|QID|5511|PRE|5804|M|83.1,68.9|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|From Apothecary Dithers. No exact spot on the wiki. Apothecary Dithers is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/classic-db spawn of npc 10837)|
T The Key to Scholomance|QID|5511|M|83.1,68.9|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|To Apothecary Dithers. No exact spot on the wiki. Apothecary Dithers is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/classic-db spawn of npc 10837)|
A Material Assistance|QID|7667|M|38.7,35.9|Z|1454; Orgrimmar|FACTION|Horde|C|Shaman|LVL|58|N|From Sagorne Creststrider. No exact spot on the wiki. The wiki lists Sagorne Creststrider at Grommash Hold. (location: cmangos/classic-db spawn of npc 13417)|
C Material Assistance|QID|7667|QO|1|M|50.0,81.6|Z|1449; Un'Goro Crater|FACTION|Horde|C|Shaman|LVL|58|N|Azerothian Diamond|
C Material Assistance|QID|7667|QO|2|M|26.0,10.8|Z|1423; Eastern Plaguelands|FACTION|Horde|C|Shaman|LVL|58|N|Pristine Black Diamond|
T Material Assistance|QID|7667|M|38.7,35.9|Z|1454; Orgrimmar|FACTION|Horde|C|Shaman|LVL|58|N|To Sagorne Creststrider. No exact spot on the wiki. The wiki lists Sagorne Creststrider at Grommash Hold. (location: cmangos/classic-db spawn of npc 13417)|
A Anthion's Parting Words|QID|9016|M|26.1,11.3|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
T Anthion's Parting Words|QID|9016|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
A Bodley's Unfortunate Fate|QID|9032|PRE|9016;9017;9018;9019;9020;9021;9022;9023|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
T Bodley's Unfortunate Fate|QID|9032|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Horde|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|1455; Ironforge|LVL|58|N|Incendicite of Incendius. No exact spot on the wiki. Comes from Lord Incendius. The wiki lists Lord Incendius at Shadowforge City, Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Ember of Emberseer No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8965|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8965|QO|1|M|0.0,69.4|Z|1424; Hillsbrad Foothills|LVL|58|N|Soul Ashes of the Banished|
T Components of Importance|QID|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Plagued Hatchlings|QID|5529|M|71.7,49.9|Z|1423; Eastern Plaguelands|LVL|55|N|From Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/classic-db spawn of npc 11035)|
A Barov Family Fortune|QID|5341|M|83.0,71.6|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|52|N|From Alexi Barov.|
A Doctor Theolen Krastinov, the Butcher|QID|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
A Betina Bigglezink|QID|5531|PRE|5522|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|From Leonid Barthalomew the Revered.|
A The Darkreaver Menace|QID|7668|PRE|7667|M|38.7,35.9|Z|1454; Orgrimmar|FACTION|Horde|C|Shaman|LVL|58|N|From Sagorne Creststrider. No exact spot on the wiki. The wiki lists Sagorne Creststrider at Grommash Hold. (location: community quest database spawn of npc 13417)|
A The Left Piece of Lord Valthalak's Amulet|QID|8969|PRE|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Scholomance|M|69.1,73.0|Z|1422; Western Plaguelands|N|The entrance to Scholomance (Caer Darrow, Western Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
C Plagued Hatchlings|QID|5529|QO|1|M|69.1,73.0|Z|1422; Western Plaguelands|T|Plagued Hatchling|LVL|55|N|Plagued Hatchling slain (20). No exact spot on the wiki. Plagued Hatchlings are plagued whelps that can be found in the Great Ossuary in Scholomance. Inside Scholomance; the point is the entrance.|
C Barov Family Fortune|QID|5341|QO|1|M|69.1,73.0|Z|1422; Western Plaguelands|FACTION|Horde|LVL|52|N|The Deed to Brill. No exact spot on the wiki. The Deed to Brill is located in the Laboratory room of Scholomance (halfway down and to the right). Inside Scholomance; the point is the entrance.|
C Barov Family Fortune|QID|5341|QO|2|M|69.1,73.0|Z|1422; Western Plaguelands|FACTION|Horde|LVL|52|N|The Deed to Caer Darrow. No exact spot on the wiki. The Deed to Caer Darrow is located in Scholomance in the Barov Family Vault next to Lord Alexei Barov. Inside Scholomance; the point is the entrance.|
C Barov Family Fortune|QID|5341|QO|3|M|69.1,73.0|Z|1422; Western Plaguelands|FACTION|Horde|LVL|52|N|The Deed to Southshore. No exact spot on the wiki. The Deed to Southshore is located in The Reliquary room of Scholomance (in the northeast corner on a table). Inside Scholomance; the point is the entrance.|
C Barov Family Fortune|QID|5341|QO|4|M|69.1,73.0|Z|1422; Western Plaguelands|FACTION|Horde|LVL|52|N|The Deed to Tarren Mill. No exact spot on the wiki. The Deed to Tarren Mill is located in Scholomance in the room immediately following the Chamber of Summoning (on a table at the far right end). Inside Scholomance; the point is the entrance.|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|1|M|69.1,73.0|Z|1422; Western Plaguelands|T|Doctor Theolen Krastinov (Classic)|LVL|55|N|Doctor Theolen Krastinov slain. No exact spot on the wiki. The wiki lists Doctor Theolen Krastinov at Hall of the Damned, Scholomance. Inside Scholomance; the point is the entrance.|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|2|M|69.1,73.0|Z|1422; Western Plaguelands|LVL|55|N|Remains of Eva Sarkhoff Burned. No exact spot on the wiki. The Remains of Eva Sarkhoff can be found in Scholomance. Inside Scholomance; the point is the entrance.|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|3|M|69.1,73.0|Z|1422; Western Plaguelands|LVL|55|N|Remains of Lucien Sarkhoff Burned. No exact spot on the wiki. The Remains of Lucien Sarkhoff can be found in Scholomance. Inside Scholomance; the point is the entrance.|
T Doctor Theolen Krastinov, the Butcher|QID|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|To Eva Sarkhoff. (location: wiki revision 3500398)|
A Krastinov's Bag of Horrors|QID|5515|PRE|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
C Krastinov's Bag of Horrors|QID|5515|QO|1|M|69.1,73.0|Z|1422; Western Plaguelands|LVL|55|N|Krastinov's Bag of Horrors (quest item). No exact spot on the wiki. Comes from Jandice Barov. Jandice Barov is a human ghost mini-boss found in Scholomance. Inside Scholomance; the point is the entrance.|
T Krastinov's Bag of Horrors|QID|5515|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|To Eva Sarkhoff. (location: wiki revision 3500398)|
A Kirtonos the Herald|QID|5384|PRE|5515|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
C Kirtonos the Herald|QID|5384|QO|1|T|Kirtonos the Herald (tactics)|U|13523|M|62.9,57.3|Z|1422; Western Plaguelands|LVL|55|N|Kirtonos the Herald slain (location: Blizzard map data for Gahrron's Withering; Kirtonos the Herald's own page has no point)|
C The Darkreaver Menace|QID|7668|QO|1|M|69.1,73.0|Z|1422; Western Plaguelands|U|18746|FACTION|Horde|C|Shaman|LVL|58|N|Darkreaver's Head. No exact spot on the wiki. Comes from Death Knight Darkreaver. The wiki lists Death Knight Darkreaver at Scholomance. Inside Scholomance; the point is the entrance.|
C The Left Piece of Lord Valthalak's Amulet|QID|8969|QO|1|M|69.1,73.0|Z|1422; Western Plaguelands|T|Kormok|U|22052|LVL|58|N|Kormok slain. No exact spot on the wiki. Kormok is an ogre necromancer boss found in Scholomance. Inside Scholomance; the point is the entrance.|
C The Left Piece of Lord Valthalak's Amulet|QID|8969|QO|2|M|22.6,3.4|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
T Plagued Hatchlings|QID|5529|M|71.7,49.9|Z|1423; Eastern Plaguelands|LVL|55|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/classic-db spawn of npc 11035)|
T Barov Family Fortune|QID|5341|M|83.0,71.6|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|52|N|To Alexi Barov.|
T Betina Bigglezink|QID|5531|M|71.7,49.9|Z|1423; Eastern Plaguelands|LVL|57|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/classic-db spawn of npc 11035)|
T The Darkreaver Menace|QID|7668|M|38.7,35.9|Z|1454; Orgrimmar|FACTION|Horde|C|Shaman|LVL|58|N|To Sagorne Creststrider. No exact spot on the wiki. The wiki lists Sagorne Creststrider at Grommash Hold. (location: community quest database spawn of npc 13417)|
T The Left Piece of Lord Valthalak's Amulet|QID|8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
T Kirtonos the Herald|QID|5384|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|To Eva Sarkhoff. (location: wiki revision 3500398)|
A The Human, Ras Frostwhisper|QID|5461|PRE|5384|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|From Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
C The Human, Ras Frostwhisper|QID|5461|QO|1|Z|1422; Western Plaguelands|LVL|57|N|Keepsake of Remembrance No coordinates on the wiki; the quest is in Western Plaguelands.|
T The Human, Ras Frostwhisper|QID|5461|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|To Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
A The Dying, Ras Frostwhisper|QID|5462|PRE|5461|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|From Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
T The Dying, Ras Frostwhisper|QID|5462|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Menethil's Gift|QID|5463|PRE|5462|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|From Leonid Barthalomew the Revered.|
T Menethil's Gift|QID|5463|Z|1420; Tirisfal Glades|LVL|57|N|To Menethil's Gift. No exact spot on the wiki. Travel to Stratholme and find Menethil's Gift.|
A Menethil's Gift|QID|5464|PRE|5463|Z|1423; Eastern Plaguelands|LVL|57|N|From Menethil's Gift. No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Menethil's Gift|QID|5464|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Soulbound Keepsake|QID|5465|PRE|5464|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|From Leonid Barthalomew the Revered.|
T Soulbound Keepsake|QID|5465|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|To Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8988|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8988|QO|1|M|0.0,69.4|Z|1424; Hillsbrad Foothills|LVL|58|N|Soul Ashes of the Banished|
T More Components of Importance|QID|8988|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Lich, Ras Frostwhisper|QID|5466|PRE|5465|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|From Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
A Dawn's Gambit|QID|4771|PRE|5531|M|71.7,49.9|Z|1423; Eastern Plaguelands|LVL|57|N|From Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/classic-db spawn of npc 11035)|
A The Right Piece of Lord Valthalak's Amulet|QID|8992|PRE|8988|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Scholomance again|M|69.1,73.0|Z|1422; Western Plaguelands|N|The entrance to Scholomance (Caer Darrow, Western Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Lich, Ras Frostwhisper|QID|5466|QO|1|M|69.1,73.0|Z|1422; Western Plaguelands|U|13624|LVL|57|N|Human Head of Ras Frostwhisper. No exact spot on the wiki. Comes from Ras Frostwhisper. The wiki lists Ras Frostwhisper at Laboratory, Scholomance. Inside Scholomance; the point is the entrance.|
C Dawn's Gambit|QID|4771|QO|1|M|69.1,73.0|Z|1422; Western Plaguelands|T|Vectus|U|12368|LVL|57|N|Vectus slain. No exact spot on the wiki. The wiki lists Vectus at Viewing Room, Scholomance. Inside Scholomance; the point is the entrance.|
C Dawn's Gambit|QID|4771|QO|2|M|69.1,73.0|Z|1422; Western Plaguelands|LVL|57|N|Place Dawn's Gambit. No exact spot on the wiki. Place Dawn's Gambit in the Viewing Room of the Scholomance. Inside Scholomance; the point is the entrance.|
C The Right Piece of Lord Valthalak's Amulet|QID|8992|QO|1|M|69.1,73.0|Z|1422; Western Plaguelands|T|Kormok|U|22052|LVL|58|N|Kormok slain. No exact spot on the wiki. Kormok is an ogre necromancer boss found in Scholomance. Inside Scholomance; the point is the entrance.|
C The Right Piece of Lord Valthalak's Amulet|QID|8992|QO|2|M|69.1,73.0|Z|1422; Western Plaguelands|LVL|58|N|Lord Valthalak's Amulet. Inside Scholomance; the point is the entrance.|
T The Lich, Ras Frostwhisper|QID|5466|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|To Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
T Dawn's Gambit|QID|4771|M|71.7,49.9|Z|1423; Eastern Plaguelands|LVL|57|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/classic-db spawn of npc 11035)|
T The Right Piece of Lord Valthalak's Amulet|QID|8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Last Barov|QID|5342|PRE|5341|M|83.0,71.6|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|52|N|From Alexi Barov.|
C The Last Barov|QID|5342|QO|1|M|43.6,83.6|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|52|N|Head of Weldon Barov|
C The Last Barov|QID|5342|QO|2|M|43.5,83.7|Z|1422; Western Plaguelands|FACTION|Horde|LVL|52|N|Suggested Players [3] No coordinates on the wiki; the quest is in Western Plaguelands. (location: community quest database spawn of npc 11023, drops item 13469)|
T The Last Barov|QID|5342|M|83.0,71.6|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|52|N|To Alexi Barov.|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:forever:upper-blackrock-spire:Alliance", name="Upper Blackrock Spire (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1428, faction="Alliance", minlevel=52, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Dragonkin Menace|QID|4182|M|85.8,68.9|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Helendis Riverhorn.|
C Dragonkin Menace|QID|4182|QO|1|T|Black Broodling|M|87.8,33.4|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Black Broodling slain (15) (location: server spawn data and community quest database agree)|
C Dragonkin Menace|QID|4182|QO|2|T|Black Dragonspawn|M|87.2,39.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Black Dragonspawn slain (10) No coordinates on the wiki; the quest is in Burning Steppes. (location: cmangos/classic-db spawn of npc 7040)|
C Dragonkin Menace|QID|4182|QO|3|T|Black Wyrmkin|M|54.4,58.5|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Black Wyrmkin slain (4)|
C Dragonkin Menace|QID|4182|QO|4|T|Black Drake (Burning Steppes)|M|90.3,44.1|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Black Drake slain|
T Dragonkin Menace|QID|4182|M|85.8,68.9|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Helendis Riverhorn.|
A The True Masters|QID|4183|PRE|4182|M|85.8,68.9|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Helendis Riverhorn.|
T The True Masters|QID|4183|M|24.9,44.4|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|48|N|To Magistrate Solomon. No exact spot on the wiki. Magistrate Solomon is a human quest giver located in the Lakeshire Town Hall in the Redridge Mountains. (location: cmangos/classic-db spawn of npc 344)|
A The True Masters|QID|4184|PRE|4183|M|24.9,44.4|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|48|N|From Magistrate Solomon. No exact spot on the wiki. Magistrate Solomon is a human quest giver located in the Lakeshire Town Hall in the Redridge Mountains. (location: cmangos/classic-db spawn of npc 344)|
T The True Masters|QID|4184|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Highlord Bolvar Fordragon. No exact spot on the wiki. Travel to Stormwind and deliver Solomon's Plea to Highlord Bolvar Fordragon.|
A The True Masters|QID|4185|PRE|4184|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Highlord Bolvar Fordragon. No coordinates on the wiki; the quest is in Burning Steppes.|
C The True Masters|QID|4185|QO|1|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Advice from Lady Prestor No coordinates on the wiki; the quest is in Burning Steppes.|
T The True Masters|QID|4185|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Highlord Bolvar Fordragon. No coordinates on the wiki; the quest is in Burning Steppes.|
A The True Masters|QID|4186|PRE|4185|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Highlord Bolvar Fordragon. No coordinates on the wiki; the quest is in Burning Steppes.|
T The True Masters|QID|4186|M|24.9,44.4|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|48|N|To Magistrate Solomon. No exact spot on the wiki. Magistrate Solomon is a human quest giver located in the Lakeshire Town Hall in the Redridge Mountains. (location: cmangos/classic-db spawn of npc 344)|
A The True Masters|QID|4223|PRE|4186|M|24.9,44.4|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|48|N|From Magistrate Solomon. No exact spot on the wiki. Magistrate Solomon is a human quest giver located in the Lakeshire Town Hall in the Redridge Mountains. (location: cmangos/classic-db spawn of npc 344)|
T The True Masters|QID|4223|M|84.7,69.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
A The True Masters|QID|4224|PRE|4223|M|84.7,69.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
C The True Masters|QID|4224|QO|1|M|65.0,23.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Ragged John's Story. No exact spot on the wiki. Ragged John is found at Flame Crest, along the northern border of the Burning Steppes. We are in the middle of Blackrock Mountain when the filthy animals attacked. (location: community quest database spawn of npc 9563)|
T The True Masters|QID|4224|M|84.7,69.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
A Marshal Windsor|QID|4241|PRE|4224|M|17.7,59.1|Z|2548; Riverglades|FACTION|Alliance|LVL|48|N|From Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
T Marshal Windsor|QID|4241|FACTION|Alliance|LVL|48|N|To Marshal Windsor. No coordinates on the wiki.|
A Abandoned Hope|QID|4242|PRE|4241|FACTION|Alliance|LVL|50|N|From Marshal Windsor. No coordinates on the wiki.|
T Abandoned Hope|QID|4242|M|17.7,59.1|Z|2548; Riverglades|FACTION|Alliance|LVL|50|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
A A Crumpled Up Note|QID|4264|PRE|4242|U|11446|M|46.8,67.7|Z|1415; Eastern Kingdoms|FACTION|Alliance|LVL|50|N|Starts from the item A Crumpled Up Note. No coordinates on the wiki. (location: community quest database spawn of npc 9026, drops item 11446)|
C A Crumpled Up Note|QID|4264|FACTION|Alliance|LVL|50|N|You may have just stumbled on to something that Marshal Windsor would be interested in seeing. There may be hope, after all.|
T A Crumpled Up Note|QID|4264|FACTION|Alliance|LVL|50|N|To Marshal Windsor. No coordinates on the wiki.|
A A Shred of Hope|QID|4282|PRE|4264|FACTION|Alliance|LVL|52|N|From Marshal Windsor. No coordinates on the wiki.|
C A Shred of Hope|QID|4282|QO|1|FACTION|Alliance|LVL|52|N|Marshal Windsor's Lost Information (from General Angerforge) No coordinates on the wiki.|
C A Shred of Hope|QID|4282|QO|2|FACTION|Alliance|LVL|52|N|Marshal Windsor's Lost Information (from Golem Lord Argelmach) No coordinates on the wiki.|
T A Shred of Hope|QID|4282|FACTION|Alliance|LVL|52|N|To Marshal Windsor. No coordinates on the wiki.|
A Jail Break!|QID|4322|PRE|4282|FACTION|Alliance|LVL|52|N|From Marshal Windsor. No coordinates on the wiki.|
C Jail Break!|QID|4322|QO|1|FACTION|Alliance|LVL|52|N|Jail Break! No exact spot on the wiki. There are several mobs inside the closet, as well as further mobs that ambush you outside the closet.|
T Jail Break!|QID|4322|M|17.7,59.1|Z|2548; Riverglades|FACTION|Alliance|LVL|52|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
A Seal of Ascension|QID|4742|LVL|57|N|From Vaelan. No coordinates on the wiki.|
C Seal of Ascension|QID|4742|QO|1|M|49.1,64.1|Z|1415; Eastern Kingdoms|LVL|57|N|Unadorned Seal of Ascension No coordinates on the wiki. (location: community quest database spawn of npc 9046, drops item 12219)|
C Seal of Ascension|QID|4742|QO|2|M|49.1,64.1|Z|1415; Eastern Kingdoms|LVL|57|N|Gemstone of Smolderthorn. No exact spot on the wiki. Comes from War Master Voone. War Master Voone is a forest troll mini-boss found in Tazz'Alor in Lower Blackrock Spire. (location: community quest database spawn of npc 9046, drops item 12219)|
C Seal of Ascension|QID|4742|QO|3|M|49.1,64.1|Z|1415; Eastern Kingdoms|LVL|57|N|Gemstone of Spirestone. No exact spot on the wiki. Comes from Highlord Omokk. Highlord Omokk is an ogre mini-boss found in Mok'Doom within Lower Blackrock Spire. (location: community quest database spawn of npc 9046, drops item 12219)|
C Seal of Ascension|QID|4742|QO|4|M|49.1,64.1|Z|1415; Eastern Kingdoms|LVL|57|N|Gemstone of Bloodaxe No coordinates on the wiki. (location: community quest database spawn of npc 9046, drops item 12219)|
T Seal of Ascension|QID|4742|LVL|57|N|To Vaelan. No coordinates on the wiki.|
A Seal of Ascension|QID|4743|PRE|4742|LVL|60|N|From Vaelan. No coordinates on the wiki.|
C Seal of Ascension|QID|4743|QO|1|U|12339|M|56.4,87.8|Z|1445; Dustwallow Marsh|LVL|60|N|Forged Seal of Ascension No coordinates on the wiki; the quest is in Dustwallow Marsh. (location: community quest database spawn of object 175322, drops item 12324)|
T Seal of Ascension|QID|4743|LVL|60|N|To Vaelan. No coordinates on the wiki.|
A General Drakkisath's Command|QID|5089|U|12780|FACTION|Alliance|LVL|55|N|Starts from the item General Drakkisath's Command. No coordinates on the wiki.|
T General Drakkisath's Command|QID|5089|M|17.7,59.1|Z|2548; Riverglades|FACTION|Alliance|LVL|55|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
A Stormwind Rendezvous|QID|6402|PRE|4322|Z|1453; Stormwind City|FACTION|Alliance|LVL|51|N|From Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes.|
T Stormwind Rendezvous|QID|6402|M|73.6,91.0|Z|1453; Stormwind City|FACTION|Alliance|LVL|51|N|To Reginald Windsor. No exact spot on the wiki. The wiki lists Reginald Windsor at Detention Block, Blackrock Depths. (location: community quest database spawn of npc 12580)|
A The Great Masquerade|QID|6403|PRE|6402|M|73.6,91.0|Z|1453; Stormwind City|FACTION|Alliance|LVL|51|N|From Reginald Windsor. No exact spot on the wiki. The wiki lists Reginald Windsor at Detention Block, Blackrock Depths. (location: community quest database spawn of npc 12580)|
C The Great Masquerade|QID|6403|QO|1|M|79.7,38.8|Z|1453; Stormwind City|FACTION|Alliance|LVL|51|N|Reginald's March No coordinates on the wiki; the quest is in Stormwind City. (location: community quest database spawn of quest area 6403)|
T The Great Masquerade|QID|6403|M|80.2,38.3|Z|1453; Stormwind City|FACTION|Alliance|LVL|51|N|To Highlord Bolvar Fordragon. No coordinates on the wiki; the quest is in Stormwind City. (location: cmangos/classic-db spawn of npc 1748)|
A The Dragon's Eye|QID|6501|PRE|6403|M|80.2,38.3|Z|1453; Stormwind City|FACTION|Alliance|LVL|51|N|From Highlord Bolvar Fordragon. No coordinates on the wiki; the quest is in Stormwind City. (location: cmangos/classic-db spawn of npc 1748)|
C The Dragon's Eye|QID|6501|FACTION|Alliance|LVL|51|N|You must search the world for a being capable of restoring the power to the Fragment of the Dragon's Eye. The only information you possess about such a being is that they exist.|
T The Dragon's Eye|QID|6501|M|59.7,49.8|Z|1452; Winterspring|FACTION|Alliance|LVL|51|N|To Haleh.|
A Anthion's Parting Words|QID|8951|M|26.1,11.3|Z|1423; Eastern Plaguelands|FACTION|Alliance|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
T Anthion's Parting Words|QID|8951|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|To Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
A Bodley's Unfortunate Fate|QID|8960|PRE|8951;8952;8953;8954;8955;8956;8957;8958|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
T Bodley's Unfortunate Fate|QID|8960|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|1455; Ironforge|LVL|58|N|Incendicite of Incendius. No exact spot on the wiki. Comes from Lord Incendius. The wiki lists Lord Incendius at Shadowforge City, Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Ember of Emberseer No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8962|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8962|QO|1|M|57.1,80.5|Z|1451; Silithus|LVL|58|N|Druidical Remains (location: Blizzard map data for Hive'Regal; Hive'Regal Spitfire's own page has no point)|
T Components of Importance|QID|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Left Piece of Lord Valthalak's Amulet|QID|8966|PRE|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C The Left Piece of Lord Valthalak's Amulet|QID|8966|QO|1|T|Mor Grayhoof|U|22049|Z|1423; Eastern Plaguelands|LVL|58|N|Mor Grayhoof slain No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C The Left Piece of Lord Valthalak's Amulet|QID|8966|QO|2|M|22.6,3.4|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
T The Left Piece of Lord Valthalak's Amulet|QID|8966|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8986|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8986|QO|1|M|57.1,80.5|Z|1451; Silithus|LVL|58|N|Druidical Remains (location: Blizzard map data for Hive'Regal; Hive'Regal Spitfire's own page has no point)|
T More Components of Importance|QID|8986|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Right Piece of Lord Valthalak's Amulet|QID|8989|PRE|8986|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C The Right Piece of Lord Valthalak's Amulet|QID|8989|QO|1|T|Mor Grayhoof|U|22049|LVL|58|N|Mor Grayhoof slain No coordinates on the wiki.|
C The Right Piece of Lord Valthalak's Amulet|QID|8989|QO|2|LVL|58|N|Lord Valthalak's Amulet No coordinates on the wiki.|
T The Right Piece of Lord Valthalak's Amulet|QID|8989|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A General Drakkisath's Demise|QID|5102|PRE|5089|M|17.7,59.1|Z|2548; Riverglades|FACTION|Alliance|LVL|55|N|From Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
A Drakefire Amulet|QID|6502|PRE|6501|M|59.7,49.8|Z|1452; Winterspring|FACTION|Alliance|LVL|52|N|From Haleh.|
A Mea Culpa, Lord Valthalak|QID|8995|PRE|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Upper Blackrock Spire|M|33.0,25.2|Z|1428; Burning Steppes|N|The entrance to Upper Blackrock Spire (Inside Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C General Drakkisath's Demise|QID|5102|QO|1|M|33.0,25.2|Z|1428; Burning Steppes|T|General Drakkisath|FACTION|Alliance|LVL|55|N|General Drakkisath slain. No exact spot on the wiki. The wiki lists General Drakkisath at The Spire Throne, Upper Blackrock Spire. Inside Upper Blackrock Spire; the point is the entrance.|
C Drakefire Amulet|QID|6502|QO|1|M|33.0,25.2|Z|1428; Burning Steppes|FACTION|Alliance|LVL|52|N|Blood of the Black Dragon Champion. No exact spot on the wiki. Comes from General Drakkisath. The wiki lists General Drakkisath at The Spire Throne, Upper Blackrock Spire. Inside Upper Blackrock Spire; the point is the entrance.|
C Mea Culpa, Lord Valthalak|QID|8995|QO|1|M|33.0,25.2|Z|1428; Burning Steppes|T|Lord Valthalak|U|22056|LVL|58|N|Lord Valthalak slain. No exact spot on the wiki. The wiki lists Lord Valthalak at Furnace, Upper Blackrock Spire. Inside Upper Blackrock Spire; the point is the entrance.|
C Mea Culpa, Lord Valthalak|QID|8995|QO|2|M|33.0,25.2|Z|1428; Burning Steppes|LVL|58|N|Lord Valthalak's Amulet. Inside Upper Blackrock Spire; the point is the entrance.|
T General Drakkisath's Demise|QID|5102|M|17.7,59.1|Z|2548; Riverglades|FACTION|Alliance|LVL|55|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
T Drakefire Amulet|QID|6502|M|59.7,49.8|Z|1452; Winterspring|FACTION|Alliance|LVL|52|N|To Haleh.|
T Mea Culpa, Lord Valthalak|QID|8995|LVL|58|N|To Spirit of Lord Valthalak. No exact spot on the wiki. The Spirit of Lord Valthalak can be found in Blackrock Spire.|
A Return to Bodley|QID|8996|PRE|8995|LVL|58|N|From Spirit of Lord Valthalak. No exact spot on the wiki. The Spirit of Lord Valthalak can be found in Blackrock Spire.|
C Return to Bodley|QID|8996|QO|1|LVL|58|N|Brazier of Beckoning (Lord Valthalak) No coordinates on the wiki.|
T Return to Bodley|QID|8996|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:forever:dire-maul:Alliance", name="Dire Maul (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1444, faction="Alliance", minlevel=54, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Just Compensation|QID|8926|PRE|8978|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
T Just Compensation|QID|8926|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|To Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
A In Search of Anthion|QID|8929|PRE|8926|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
C In Search of Anthion|QID|8929|FACTION|Alliance|LVL|58|N|Use the Extra-Dimensional Ghost Revealer at the entrance to Stratholme and speak with the ghost of Anthion Harmon.|
T In Search of Anthion|QID|8929|M|26.1,11.3|Z|1423; Eastern Plaguelands|FACTION|Alliance|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A Dead Man's Plea|QID|8945|PRE|8929;8930|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
C Dead Man's Plea|QID|8945|QO|1|LVL|58|N|Ysida Freed No coordinates on the wiki.|
T Dead Man's Plea|QID|8945|LVL|58|N|To Ysida Harmon. No exact spot on the wiki. Go into Stratholme and rescue Ysida Harmon from Baron Rivendare.|
A Proof of Life|QID|8946|PRE|8945|Z|1423; Eastern Plaguelands|LVL|58|N|From Ysida Harmon. No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Proof of Life|QID|8946|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A Anthion's Strange Request|QID|8947|PRE|8946|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
C Anthion's Strange Request|QID|8947|QO|1|L|11371 3|Z|1423; Eastern Plaguelands|LVL|58|N|Dark Iron Bar (3) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Anthion's Strange Request|QID|8947|QO|2|L|12810 20|Z|1423; Eastern Plaguelands|LVL|58|N|Enchanted Leather (20) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Anthion's Strange Request|QID|8947|QO|3|L|14342 3|M|56.0,37.2|Z|1452; Winterspring|LVL|58|N|Mooncloth (3)|
C Anthion's Strange Request|QID|8947|QO|4|L|15407 4|Z|1423; Eastern Plaguelands|LVL|58|N|Cured Rugged Hide (4) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Anthion's Strange Request|QID|8947|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A Anthion's Parting Words|QID|8951|M|26.1,11.3|Z|1423; Eastern Plaguelands|FACTION|Alliance|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
T Anthion's Parting Words|QID|8951|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|To Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
A Bodley's Unfortunate Fate|QID|8960|PRE|8951;8952;8953;8954;8955;8956;8957;8958|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
T Bodley's Unfortunate Fate|QID|8960|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|1455; Ironforge|LVL|58|N|Incendicite of Incendius. No exact spot on the wiki. Comes from Lord Incendius. The wiki lists Lord Incendius at Shadowforge City, Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Ember of Emberseer No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8963|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8963|QO|1|M|59.9,52.8|Z|1452; Winterspring|LVL|58|N|Starbreeze Village Relic|
T Components of Importance|QID|8963|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Feathermoon Stronghold|QID|7494|M|55.9,81.4|Z|1455; Ironforge|FACTION|Alliance|LVL|54|N|From Courier Hammerfall. No coordinates on the wiki; the quest is in Ironforge. (location: cmangos/classic-db spawn of npc 10877)|
A Pusillin and the Elder Azj'Tordin|QID|7441|M|76.0,37.0|Z|1444; Feralas|LVL|54|N|From Azj'Tordin. (location: wiki revision 2919265)|
A The Madness Within|QID|7461|M|58.9,41.9|Z|1444; Feralas|LVL|56|N|From Shen'dralar Ancient. (location: Blizzard map data for Dire Maul; Shen'dralar Ancient's own page has no point)|
A Elven Legends|QID|7482|M|31.0,44.0|Z|1444; Feralas|FACTION|Alliance|LVL|54|N|From Scholar Runethorn. (location: the wiki's Feathermoon Stronghold (Classic) page; Scholar Runethorn's own page has no point)|
A Garona: A Study on Stealth and Treachery|QID|7498|U|18356|C|Rogue|LVL|54|N|Starts from the item Garona: A Study on Stealth and Treachery. No coordinates on the wiki.|
A Codex of Defense|QID|7499|U|18357|C|Warrior|LVL|54|N|Starts from the item Codex of Defense. No exact spot on the wiki. Comes from A Dusty Tome. A Dusty Tome is a random spawn in Dire Maul.|
A The Arcanist's Cookbook|QID|7500|U|18358|C|Mage|LVL|54|N|Starts from the item The Arcanist's Cookbook. No coordinates on the wiki.|
A The Light and How To Swing It|QID|7501|U|18359|C|Paladin|LVL|54|N|Starts from the item The Light and How to Swing It. No exact spot on the wiki. Comes from A Dusty Tome. A Dusty Tome is a random spawn in Dire Maul.|
A Harnessing Shadows|QID|7502|U|18360|C|Warlock|LVL|54|N|Starts from the item Harnessing Shadows. No exact spot on the wiki. Comes from A Dusty Tome. A Dusty Tome is a random spawn in Dire Maul.|
A The Greatest Race of Hunters|QID|7503|U|18361|C|Hunter|LVL|54|N|Starts from the item The Greatest Race of Hunters. No exact spot on the wiki. Comes from A Dusty Tome. A Dusty Tome is a random spawn in Dire Maul.|
A Holy Bologna: What the Light Won't Tell You|QID|7504|U|18362|C|Priest|LVL|54|N|Starts from the item Holy Bologna: What the Light Won't Tell You. No exact spot on the wiki. Comes from A Dusty Tome. A Dusty Tome is a random spawn in Dire Maul.|
A Frost Shock and You|QID|7505|U|18363|C|Shaman|LVL|54|N|Starts from the item Frost Shock and You. No exact spot on the wiki. Comes from A Dusty Tome. A Dusty Tome is a random spawn in Dire Maul.|
A The Emerald Dream...|QID|7506|U|18364|C|Druid|LVL|54|N|Starts from the item The Emerald Dream. No exact spot on the wiki. Comes from A Dusty Tome. A Dusty Tome is a random spawn in Dire Maul.|
A Nostro's Compendium|QID|7507|U|18401|LVL|60|N|Starts from the item Nostro's Compendium of Dragon Slaying. No coordinates on the wiki.|
A Unfinished Gordok Business|QID|7703|Z|1444; Feralas|LVL|56|N|From Captain Kromcrush. No exact spot on the wiki. Captain Kromcrush is an ogre mini-boss found in the Gordok Commons of Dire Maul.|
A Anthion's Old Friend|QID|8948|PRE|8947|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A The Left Piece of Lord Valthalak's Amulet|QID|8967|PRE|8963|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Dire Maul|M|62.0,33.3|Z|1444; Feralas|N|The entrance to Dire Maul (High Wilderness, Feralas). (location: Blizzard Map table, where a ghost returns to the instance)|
A Free Knot!|QID|5525|N|From Knot Thimblejack. No exact spot on the wiki. Knot Thimblejack is a goblin quest giver located in the Halls of Destruction in Dire Maul North, where he is being held by the Gordok ogres. Inside Dire Maul; the point is the entrance.|M|62.0,33.3|Z|1444; Feralas|
C Free Knot!|QID|5525|QO|1|M|62.0,33.3|Z|1444; Feralas|N|Gordok Shackle Key. Inside Dire Maul; the point is the entrance.|
T Free Knot!|QID|5525|N|To Knot Thimblejack. No exact spot on the wiki. Knot Thimblejack is a goblin quest giver located in the Halls of Destruction in Dire Maul North, where he is being held by the Gordok ogres. Inside Dire Maul; the point is the entrance.|M|62.0,33.3|Z|1444; Feralas|
C Pusillin and the Elder Azj'Tordin|QID|7441|QO|1|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|Book of Incantations. No exact spot on the wiki. Comes from Pusillin. The wiki lists Pusillin at Dire Maul East. Inside Dire Maul; the point is the entrance.|
A The Gordok Ogre Suit|QID|5518|LVL|56|M|62.0,33.3|Z|1444; Feralas|N|From Knot Thimblejack. No exact spot on the wiki. Knot Thimblejack is a goblin quest giver located in the Halls of Destruction in Dire Maul North, where he is being held by the Gordok ogres. Inside Dire Maul; the point is the entrance.|
C The Gordok Ogre Suit|QID|5518|QO|1|M|62.0,33.3|Z|1444; Feralas|LVL|56|N|Bolt of Runecloth x4. No exact spot on the wiki. He is currently chained inside the Gordok wing of Dire Maul. Inside Dire Maul; the point is the entrance.|
C The Gordok Ogre Suit|QID|5518|QO|2|M|62.0,33.3|Z|1444; Feralas|LVL|56|N|Rugged Leather x8. No exact spot on the wiki. He is currently chained inside the Gordok wing of Dire Maul. Inside Dire Maul; the point is the entrance.|
C The Gordok Ogre Suit|QID|5518|QO|3|M|62.0,33.3|Z|1444; Feralas|LVL|56|N|Rune Thread x2. No exact spot on the wiki. He is currently chained inside the Gordok wing of Dire Maul. Inside Dire Maul; the point is the entrance.|
C The Gordok Ogre Suit|QID|5518|QO|4|M|62.0,33.3|Z|1444; Feralas|LVL|56|N|Ogre Tannin. No exact spot on the wiki. Comes from Guard Slip'kik. Guard Slip'kik is an ogre mini-boss found in the Gordok Commons of Dire Maul. Inside Dire Maul; the point is the entrance.|
T The Gordok Ogre Suit|QID|5518|LVL|56|M|62.0,33.3|Z|1444; Feralas|N|To Knot Thimblejack. No exact spot on the wiki. Knot Thimblejack is a goblin quest giver located in the Halls of Destruction in Dire Maul North, where he is being held by the Gordok ogres. Inside Dire Maul; the point is the entrance.|
C The Madness Within|QID|7461|QO|1|M|62.0,33.3|Z|1444; Feralas|T|Prince Tortheldrin|LVL|56|N|Prince Tortheldrin slain. No exact spot on the wiki. Prince Tortheldrin is an elite night elf found in the Capital Gardens of Dire Maul. Inside Dire Maul; the point is the entrance.|
C The Madness Within|QID|7461|QO|2|M|62.0,33.3|Z|1444; Feralas|T|Immol'thar|LVL|56|N|Immol'thar slain. No exact spot on the wiki. Immol'thar is an elite void terror found in the Capital Gardens of Dire Maul. Inside Dire Maul; the point is the entrance.|
T The Madness Within|QID|7461|M|58.9,41.9|Z|1444; Feralas|LVL|56|N|To Shen'dralar Ancient. (location: Blizzard map data for Dire Maul; Shen'dralar Ancient's own page has no point)|
A Arcane Refreshment|QID|7463|C|Mage|M|62.0,33.3|Z|1444; Feralas|LVL|60|N|From Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings. Inside Dire Maul; the point is the entrance.|
C Arcane Refreshment|QID|7463|QO|1|M|62.0,33.3|Z|1444; Feralas|C|Mage|LVL|60|N|Hydrospawn Essence. No exact spot on the wiki. Lorekeeper Lydros is located in the The Athenaeum in Dire Maul, more commonly known as the "library" in Dire Maul north. Hydrospawn is a boss located in Dire Maul East. Inside Dire Maul; the point is the entrance.|
T Arcane Refreshment|QID|7463|C|Mage|M|62.0,33.3|Z|1444; Feralas|LVL|60|N|To Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings. Inside Dire Maul; the point is the entrance.|
C Elven Legends|QID|7482|QO|1|M|62.0,33.3|Z|1444; Feralas|FACTION|Alliance|LVL|54|N|Master Telmius Dreamseeker Found. Inside Dire Maul; the point is the entrance.|
T Garona: A Study on Stealth and Treachery|QID|7498|C|Rogue|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|To Lorekeeper Kildrath. No exact spot on the wiki. Lorekeeper Kildrath is a night elf found in the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
T Codex of Defense|QID|7499|C|Warrior|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|To Lorekeeper Kildrath. No exact spot on the wiki. Lorekeeper Kildrath is a night elf found in the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
T The Arcanist's Cookbook|QID|7500|C|Mage|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|To Lorekeeper Kildrath. No exact spot on the wiki. Lorekeeper Kildrath is a night elf found in the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
T The Light and How To Swing It|QID|7501|C|Paladin|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|To Lorekeeper Mykos. No exact spot on the wiki. Lorekeeper Mykos is a night elf located in the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
T Harnessing Shadows|QID|7502|C|Warlock|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|To Lorekeeper Mykos. No exact spot on the wiki. Lorekeeper Mykos is a night elf located in the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
T The Greatest Race of Hunters|QID|7503|C|Hunter|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|To Lorekeeper Mykos. No exact spot on the wiki. Lorekeeper Mykos is a night elf located in the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
T Holy Bologna: What the Light Won't Tell You|QID|7504|C|Priest|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|To Lorekeeper Javon. No exact spot on the wiki. Lorekeeper Javon is a night elf located in the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
T Frost Shock and You|QID|7505|C|Shaman|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|To Lorekeeper Javon. No exact spot on the wiki. Lorekeeper Javon is a night elf located in the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
T The Emerald Dream...|QID|7506|C|Druid|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|To Lorekeeper Javon. No exact spot on the wiki. Lorekeeper Javon is a night elf located in the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
T Nostro's Compendium|QID|7507|LVL|60|M|62.0,33.3|Z|1444; Feralas|N|To Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings. Inside Dire Maul; the point is the entrance.|
C Unfinished Gordok Business|QID|7703|QO|1|M|62.0,33.3|Z|1444; Feralas|LVL|56|N|Gauntlet of Gordok Might. No exact spot on the wiki. Comes from The Prince's Chest. The Prince's Chest is located in Dire Maul. Inside Dire Maul; the point is the entrance.|
A The Treasure of the Shen'dralar|QID|7877|PRE|7461|M|58.9,41.9|Z|1444; Feralas|LVL|56|N|From Shen'dralar Ancient. (location: Blizzard map data for Dire Maul; Shen'dralar Ancient's own page has no point)|
T Anthion's Old Friend|QID|8948|LVL|58|M|62.0,33.3|Z|1444; Feralas|N|To Falrin Treeshaper. No exact spot on the wiki. Take the Incomplete Banner of Provocation to Falrin Treeshaper at the library in Dire Maul. Inside Dire Maul; the point is the entrance.|
A Falrin's Vendetta|QID|8949|PRE|8948|M|62.0,33.3|Z|1444; Feralas|LVL|58|N|From Falrin Treeshaper. Inside Dire Maul; the point is the entrance.|
C Falrin's Vendetta|QID|8949|QO|1|L|21982 25|M|61.2,39.6|Z|1444; Feralas|LVL|58|N|Ogre Warbeads (25). No exact spot on the wiki. Collect 25 Ogre Warbeads from Ogres inside Dire Maul or Blackrock Spire and return to Falrin Treeshaper inside the Athenaeum in Dire Maul. (location: community quest database spawn of npc 11443, drops item 21982)|
T Falrin's Vendetta|QID|8949|LVL|58|M|62.0,33.3|Z|1444; Feralas|N|To Falrin Treeshaper. No exact spot on the wiki. Collect 25 Ogre Warbeads from Ogres inside Dire Maul or Blackrock Spire and return to Falrin Treeshaper inside the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
A The Instigator's Enchantment|QID|8950|PRE|8949|M|62.0,33.3|Z|1444; Feralas|LVL|58|N|From Falrin Treeshaper. Inside Dire Maul; the point is the entrance.|
C The Instigator's Enchantment|QID|8950|QO|1|M|58.9,41.9|Z|1444; Feralas|LVL|58|N|Jeering Spectre's Essence (location: Blizzard map data for Dire Maul; Eldreth Phantasm's own page has no point)|
C The Instigator's Enchantment|QID|8950|QO|2|L|20520 4|M|27.0,24.9|Z|1423; Eastern Plaguelands|LVL|58|N|Dark Rune (4) (location: the wiki's Plaguewood page; Dark Summoner (Eastern Plaguelands)'s own page has no point)|
C The Instigator's Enchantment|QID|8950|QO|3|M|62.0,33.3|Z|1444; Feralas|L|14344 8|LVL|58|N|Large Brilliant Shard (8). Inside Dire Maul; the point is the entrance.|
T The Instigator's Enchantment|QID|8950|LVL|58|M|62.0,33.3|Z|1444; Feralas|N|To Falrin Treeshaper. No exact spot on the wiki. Bring the following to Falrin Treeshaper inside Dire Maul: 1 Jeering Spectre's Essence, 4 Dark Runes and 8 Large Brilliant Shards. Inside Dire Maul; the point is the entrance.|
C The Left Piece of Lord Valthalak's Amulet|QID|8967|QO|1|M|62.0,33.3|Z|1444; Feralas|T|Isalien|U|22050|LVL|58|N|Isalien slain. Inside Dire Maul; the point is the entrance.|
C The Left Piece of Lord Valthalak's Amulet|QID|8967|QO|2|M|22.6,3.4|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
T Feathermoon Stronghold|QID|7494|M|30.4,46.2|Z|1444; Feralas|FACTION|Alliance|LVL|54|N|To Latronicus Moonspear. No exact spot on the wiki. Speak with Latronicus Moonspear at the Feathermoon Stronghold in Feralas. (location: cmangos/classic-db spawn of npc 7877)|
T Pusillin and the Elder Azj'Tordin|QID|7441|M|76.0,37.0|Z|1444; Feralas|LVL|54|N|To Azj'Tordin. (location: wiki revision 2919265)|
T Elven Legends|QID|7482|M|31.0,44.0|Z|1444; Feralas|FACTION|Alliance|LVL|54|N|To Scholar Runethorn. (location: the wiki's Feathermoon Stronghold (Classic) page; Scholar Runethorn's own page has no point)|
T Unfinished Gordok Business|QID|7703|Z|1444; Feralas|LVL|56|N|To Captain Kromcrush. No exact spot on the wiki. Captain Kromcrush is an ogre mini-boss found in the Gordok Commons of Dire Maul.|
T The Left Piece of Lord Valthalak's Amulet|QID|8967|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
T The Treasure of the Shen'dralar|QID|7877|LVL|56|N|To Treasure of the Shen'dralar. No exact spot on the wiki. The Treasure of the Shen'dralar is located in the Athenaeum (library) of Dire Maul west.|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8985|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8985|QO|1|M|59.9,52.8|Z|1452; Winterspring|LVL|58|N|Starbreeze Village Relic|
T More Components of Importance|QID|8985|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Lethtendris's Web|QID|7488|PRE|7494|M|30.4,46.2|Z|1444; Feralas|FACTION|Alliance|LVL|54|N|From Latronicus Moonspear. No coordinates on the wiki; the quest is in Feralas. (location: cmangos/classic-db spawn of npc 7877)|
A The Forging of Quel'Serrar|QID|7508|PRE|7507|U|18513|Z|1444; Feralas|LVL|60|N|Starts from the item A Dull and Flat Elven Blade. No coordinates on the wiki; the quest is in Feralas.|
A The Right Piece of Lord Valthalak's Amulet|QID|8990|PRE|8985|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Dire Maul again|M|62.0,33.3|Z|1444; Feralas|N|The entrance to Dire Maul (High Wilderness, Feralas). (location: Blizzard Map table, where a ghost returns to the instance)|
C Lethtendris's Web|QID|7488|QO|1|M|62.0,33.3|Z|1444; Feralas|FACTION|Alliance|LVL|54|N|Lethtendris' Web. Inside Dire Maul; the point is the entrance.|
T The Forging of Quel'Serrar|QID|7508|LVL|60|M|62.0,33.3|Z|1444; Feralas|N|To Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings. Inside Dire Maul; the point is the entrance.|
A The Forging of Quel'Serrar|QID|7509|PRE|7508|M|62.0,33.3|Z|1444; Feralas|LVL|60|N|From Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings. Inside Dire Maul; the point is the entrance.|
C The Forging of Quel'Serrar|QID|7509|QO|1|M|62.0,33.3|Z|1444; Feralas|U|18489|LVL|60|N|Treated Ancient Blade. No exact spot on the wiki. Comes from Onyxia. The wiki lists Onyxia at Onyxia's Lair, Dustwallow Marsh. Inside Dire Maul; the point is the entrance.|
T The Forging of Quel'Serrar|QID|7509|LVL|60|M|62.0,33.3|Z|1444; Feralas|N|To Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings. Inside Dire Maul; the point is the entrance.|
C The Right Piece of Lord Valthalak's Amulet|QID|8990|QO|1|M|62.0,33.3|Z|1444; Feralas|T|Isalien|U|22050|LVL|58|N|Isalien slain. Inside Dire Maul; the point is the entrance.|
C The Right Piece of Lord Valthalak's Amulet|QID|8990|QO|2|M|62.0,33.3|Z|1444; Feralas|LVL|58|N|Lord Valthalak's Amulet. Inside Dire Maul; the point is the entrance.|
T Lethtendris's Web|QID|7488|M|30.4,46.2|Z|1444; Feralas|FACTION|Alliance|LVL|54|N|To Latronicus Moonspear. No exact spot on the wiki. Bring Lethtendris' Web to Latronicus Moonspear at the Feathermoon Stronghold in Feralas. (location: cmangos/classic-db spawn of npc 7877)|
T The Right Piece of Lord Valthalak's Amulet|QID|8990|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Challenge|QID|9015|PRE|8950|LVL|58|N|From Falrin Treeshaper. No coordinates on the wiki.|
C The Challenge|QID|9015|QO|1|U|21986|LVL|58|N|Theldren's Team Defeated No coordinates on the wiki.|
C The Challenge|QID|9015|QO|2|LVL|58|N|Top Piece of Lord Valthalak's Amulet. No exact spot on the wiki. Comes from Theldren. The wiki lists Theldren at Ring of the Law, Blackrock Depths.|
T The Challenge|QID|9015|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
]==] })
R({ id="dungeon:forever:dire-maul:Horde", name="Dire Maul (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1444, faction="Horde", minlevel=54, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Camp Mojache|QID|7492|M|48.2,66.1|Z|1454; Orgrimmar|FACTION|Horde|LVL|54|N|From Warcaller Gorlach. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 10880)|
T Camp Mojache|QID|7492|M|76.2,43.8|Z|1444; Feralas|FACTION|Horde|LVL|54|N|To Talo Thornhoof. No exact spot on the wiki. Speak with Talo Thornhoof at Camp Mojache in Feralas. (location: cmangos/classic-db spawn of npc 7776)|
A An Earnest Proposition|QID|8913|M|34.8,38.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar.|
C An Earnest Proposition|QID|8913|QO|1|L|22381 15|M|38.4,55.6|Z|1451; Silithus|FACTION|Horde|LVL|58|N|Silithus Venom Sample (15) No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 11736, drops item 22381)|
C An Earnest Proposition|QID|8913|QO|2|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Dungeon Set 1 Bracers No coordinates on the wiki; the quest is in Orgrimmar.|
C An Earnest Proposition|QID|8913|QO|3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Required money: 20 No coordinates on the wiki; the quest is in Orgrimmar.|
T An Earnest Proposition|QID|8913|M|34.8,38.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar.|
A A Supernatural Device|QID|8923|PRE|8913;8914;8915;8916;8917;8918;8919;8920|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
T A Supernatural Device|QID|8923|M|51.0,27.0|Z|1446; Tanaris|FACTION|Horde|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A The Ectoplasmic Distiller|QID|8921|PRE|8922;8923|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C The Ectoplasmic Distiller|QID|8921|QO|1|Z|1446; Tanaris|LVL|58|N|Delicate Arcanite Converter No coordinates on the wiki; the quest is in Tanaris.|
C The Ectoplasmic Distiller|QID|8921|QO|2|L|16203 4|Z|1446; Tanaris|LVL|58|N|Greater Eternal Essence (4) No coordinates on the wiki; the quest is in Tanaris.|
C The Ectoplasmic Distiller|QID|8921|QO|3|L|13423 10|Z|1446; Tanaris|LVL|58|N|Stonescale Oil (10) No coordinates on the wiki; the quest is in Tanaris.|
C The Ectoplasmic Distiller|QID|8921|QO|4|L|22338 25|M|60.1,40.4|Z|1428; Burning Steppes|LVL|58|N|Volcanic Ash (25). No exact spot on the wiki. Volcanic Ash can be found in the Burning Steppes, mostly between Blackrock Mountain and Flame Crest. (location: community quest database spawn of object 181098, drops item 22338)|
C The Ectoplasmic Distiller|QID|8921|QO|5|Z|1446; Tanaris|LVL|58|N|Required money: 40 No coordinates on the wiki; the quest is in Tanaris.|
T The Ectoplasmic Distiller|QID|8921|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A Hunting for Ectoplasm|QID|8924|PRE|8921|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C Hunting for Ectoplasm|QID|8924|QO|1|L|21937 12|U|21946|M|51.4,37.3|Z|1451; Silithus|LVL|58|N|Scorched Ectoplasm (12)|
C Hunting for Ectoplasm|QID|8924|QO|2|L|21936 12|M|53.1,43.4|Z|1452; Winterspring|LVL|58|N|Frozen Ectoplasm (12) (location: Blizzard map data for Lake Kel'Theril; Anguished Highborne's own page has no point)|
C Hunting for Ectoplasm|QID|8924|QO|3|L|21935 12|M|75.7,31.4|Z|1423; Eastern Plaguelands|LVL|58|N|Stable Ectoplasm (12) (location: the wiki's Noxious Glade page; Death Singer's own page has no point)|
T Hunting for Ectoplasm|QID|8924|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A A Portable Power Source|QID|8925|PRE|8924|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C A Portable Power Source|QID|8925|QO|1|M|35.7,56.2|Z|1428; Burning Steppes|LVL|58|N|Magma Core (Classic)|
T A Portable Power Source|QID|8925|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A A Shifty Merchant|QID|8928|PRE|8925|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C A Shifty Merchant|QID|8928|QO|1|Z|1452; Winterspring|LVL|58|N|Fel Elemental Rod. No exact spot on the wiki. Search for an imp inside a cave at the entrance of Darkwhisper Gorge in southern Winterspring, purchase a Fel Elemental Rod and return to Mux Manascrambler in Gadgetzan.|
T A Shifty Merchant|QID|8928|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A Return to Mokvar|QID|8978|PRE|8928|M|51.0,27.0|Z|1446; Tanaris|FACTION|Horde|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
T Return to Mokvar|QID|8978|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
A Just Compensation|QID|8927|PRE|8978|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
T Just Compensation|QID|8927|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
A In Search of Anthion|QID|8930|PRE|8927|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
C In Search of Anthion|QID|8930|FACTION|Horde|LVL|58|N|Use the Extra-Dimensional Ghost Revealer at the entrance to Stratholme and speak with the ghost of Anthion Harmon.|
T In Search of Anthion|QID|8930|M|26.1,11.3|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A Dead Man's Plea|QID|8945|PRE|8929;8930|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
C Dead Man's Plea|QID|8945|QO|1|LVL|58|N|Ysida Freed No coordinates on the wiki.|
T Dead Man's Plea|QID|8945|LVL|58|N|To Ysida Harmon. No exact spot on the wiki. Go into Stratholme and rescue Ysida Harmon from Baron Rivendare.|
A Proof of Life|QID|8946|PRE|8945|Z|1423; Eastern Plaguelands|LVL|58|N|From Ysida Harmon. No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Proof of Life|QID|8946|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A Anthion's Strange Request|QID|8947|PRE|8946|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
C Anthion's Strange Request|QID|8947|QO|1|L|11371 3|Z|1423; Eastern Plaguelands|LVL|58|N|Dark Iron Bar (3) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Anthion's Strange Request|QID|8947|QO|2|L|12810 20|Z|1423; Eastern Plaguelands|LVL|58|N|Enchanted Leather (20) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Anthion's Strange Request|QID|8947|QO|3|L|14342 3|M|56.0,37.2|Z|1452; Winterspring|LVL|58|N|Mooncloth (3)|
C Anthion's Strange Request|QID|8947|QO|4|L|15407 4|Z|1423; Eastern Plaguelands|LVL|58|N|Cured Rugged Hide (4) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Anthion's Strange Request|QID|8947|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A Anthion's Parting Words|QID|9016|M|26.1,11.3|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
T Anthion's Parting Words|QID|9016|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
A Bodley's Unfortunate Fate|QID|9032|PRE|9016;9017;9018;9019;9020;9021;9022;9023|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
T Bodley's Unfortunate Fate|QID|9032|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Horde|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|1455; Ironforge|LVL|58|N|Incendicite of Incendius. No exact spot on the wiki. Comes from Lord Incendius. The wiki lists Lord Incendius at Shadowforge City, Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Ember of Emberseer No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8963|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8963|QO|1|M|59.9,52.8|Z|1452; Winterspring|LVL|58|N|Starbreeze Village Relic|
T Components of Importance|QID|8963|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Lethtendris's Web|QID|7489|PRE|7492|M|76.2,43.8|Z|1444; Feralas|FACTION|Horde|LVL|54|N|From Talo Thornhoof. No coordinates on the wiki; the quest is in Feralas. (location: cmangos/classic-db spawn of npc 7776)|
A Pusillin and the Elder Azj'Tordin|QID|7441|M|76.0,37.0|Z|1444; Feralas|LVL|54|N|From Azj'Tordin. (location: wiki revision 2919265)|
A The Madness Within|QID|7461|M|58.9,41.9|Z|1444; Feralas|LVL|56|N|From Shen'dralar Ancient. (location: Blizzard map data for Dire Maul; Shen'dralar Ancient's own page has no point)|
A Elven Legends|QID|7481|M|75.2,43.8|Z|1444; Feralas|FACTION|Horde|LVL|54|N|From Sage Korolusk. (location: the wiki's Camp Mojache page; Sage Korolusk's own page has no point) (location: server spawn data and community quest database agree)|
A Garona: A Study on Stealth and Treachery|QID|7498|U|18356|C|Rogue|LVL|54|N|Starts from the item Garona: A Study on Stealth and Treachery. No coordinates on the wiki.|
A Codex of Defense|QID|7499|U|18357|C|Warrior|LVL|54|N|Starts from the item Codex of Defense. No exact spot on the wiki. Comes from A Dusty Tome. A Dusty Tome is a random spawn in Dire Maul.|
A The Arcanist's Cookbook|QID|7500|U|18358|C|Mage|LVL|54|N|Starts from the item The Arcanist's Cookbook. No coordinates on the wiki.|
A The Light and How To Swing It|QID|7501|U|18359|C|Paladin|LVL|54|N|Starts from the item The Light and How to Swing It. No exact spot on the wiki. Comes from A Dusty Tome. A Dusty Tome is a random spawn in Dire Maul.|
A Harnessing Shadows|QID|7502|U|18360|C|Warlock|LVL|54|N|Starts from the item Harnessing Shadows. No exact spot on the wiki. Comes from A Dusty Tome. A Dusty Tome is a random spawn in Dire Maul.|
A The Greatest Race of Hunters|QID|7503|U|18361|C|Hunter|LVL|54|N|Starts from the item The Greatest Race of Hunters. No exact spot on the wiki. Comes from A Dusty Tome. A Dusty Tome is a random spawn in Dire Maul.|
A Holy Bologna: What the Light Won't Tell You|QID|7504|U|18362|C|Priest|LVL|54|N|Starts from the item Holy Bologna: What the Light Won't Tell You. No exact spot on the wiki. Comes from A Dusty Tome. A Dusty Tome is a random spawn in Dire Maul.|
A Frost Shock and You|QID|7505|U|18363|C|Shaman|LVL|54|N|Starts from the item Frost Shock and You. No exact spot on the wiki. Comes from A Dusty Tome. A Dusty Tome is a random spawn in Dire Maul.|
A The Emerald Dream...|QID|7506|U|18364|C|Druid|LVL|54|N|Starts from the item The Emerald Dream. No exact spot on the wiki. Comes from A Dusty Tome. A Dusty Tome is a random spawn in Dire Maul.|
A Nostro's Compendium|QID|7507|U|18401|LVL|60|N|Starts from the item Nostro's Compendium of Dragon Slaying. No coordinates on the wiki.|
A Unfinished Gordok Business|QID|7703|Z|1444; Feralas|LVL|56|N|From Captain Kromcrush. No exact spot on the wiki. Captain Kromcrush is an ogre mini-boss found in the Gordok Commons of Dire Maul.|
A Anthion's Old Friend|QID|8948|PRE|8947|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
A The Left Piece of Lord Valthalak's Amulet|QID|8967|PRE|8963|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Dire Maul|M|62.0,33.3|Z|1444; Feralas|N|The entrance to Dire Maul (High Wilderness, Feralas). (location: Blizzard Map table, where a ghost returns to the instance)|
A Free Knot!|QID|5525|N|From Knot Thimblejack. No exact spot on the wiki. Knot Thimblejack is a goblin quest giver located in the Halls of Destruction in Dire Maul North, where he is being held by the Gordok ogres. Inside Dire Maul; the point is the entrance.|M|62.0,33.3|Z|1444; Feralas|
C Free Knot!|QID|5525|QO|1|M|62.0,33.3|Z|1444; Feralas|N|Gordok Shackle Key. Inside Dire Maul; the point is the entrance.|
T Free Knot!|QID|5525|N|To Knot Thimblejack. No exact spot on the wiki. Knot Thimblejack is a goblin quest giver located in the Halls of Destruction in Dire Maul North, where he is being held by the Gordok ogres. Inside Dire Maul; the point is the entrance.|M|62.0,33.3|Z|1444; Feralas|
C Lethtendris's Web|QID|7489|QO|1|M|62.0,33.3|Z|1444; Feralas|FACTION|Horde|LVL|54|N|Lethtendris' Web. No exact spot on the wiki. So eager was she to gather magical power that she defied her brethren and created a device of insidious design, a web meant to siphon the tainted magical energies of Dire Maul. Inside Dire Maul; the point is the entrance.|
C Pusillin and the Elder Azj'Tordin|QID|7441|QO|1|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|Book of Incantations. No exact spot on the wiki. Comes from Pusillin. The wiki lists Pusillin at Dire Maul East. Inside Dire Maul; the point is the entrance.|
A The Gordok Ogre Suit|QID|5518|LVL|56|M|62.0,33.3|Z|1444; Feralas|N|From Knot Thimblejack. No exact spot on the wiki. Knot Thimblejack is a goblin quest giver located in the Halls of Destruction in Dire Maul North, where he is being held by the Gordok ogres. Inside Dire Maul; the point is the entrance.|
C The Gordok Ogre Suit|QID|5518|QO|1|M|62.0,33.3|Z|1444; Feralas|LVL|56|N|Bolt of Runecloth x4. No exact spot on the wiki. He is currently chained inside the Gordok wing of Dire Maul. Inside Dire Maul; the point is the entrance.|
C The Gordok Ogre Suit|QID|5518|QO|2|M|62.0,33.3|Z|1444; Feralas|LVL|56|N|Rugged Leather x8. No exact spot on the wiki. He is currently chained inside the Gordok wing of Dire Maul. Inside Dire Maul; the point is the entrance.|
C The Gordok Ogre Suit|QID|5518|QO|3|M|62.0,33.3|Z|1444; Feralas|LVL|56|N|Rune Thread x2. No exact spot on the wiki. He is currently chained inside the Gordok wing of Dire Maul. Inside Dire Maul; the point is the entrance.|
C The Gordok Ogre Suit|QID|5518|QO|4|M|62.0,33.3|Z|1444; Feralas|LVL|56|N|Ogre Tannin. No exact spot on the wiki. Comes from Guard Slip'kik. Guard Slip'kik is an ogre mini-boss found in the Gordok Commons of Dire Maul. Inside Dire Maul; the point is the entrance.|
T The Gordok Ogre Suit|QID|5518|LVL|56|M|62.0,33.3|Z|1444; Feralas|N|To Knot Thimblejack. No exact spot on the wiki. Knot Thimblejack is a goblin quest giver located in the Halls of Destruction in Dire Maul North, where he is being held by the Gordok ogres. Inside Dire Maul; the point is the entrance.|
C The Madness Within|QID|7461|QO|1|M|62.0,33.3|Z|1444; Feralas|T|Prince Tortheldrin|LVL|56|N|Prince Tortheldrin slain. No exact spot on the wiki. Prince Tortheldrin is an elite night elf found in the Capital Gardens of Dire Maul. Inside Dire Maul; the point is the entrance.|
C The Madness Within|QID|7461|QO|2|M|62.0,33.3|Z|1444; Feralas|T|Immol'thar|LVL|56|N|Immol'thar slain. No exact spot on the wiki. Immol'thar is an elite void terror found in the Capital Gardens of Dire Maul. Inside Dire Maul; the point is the entrance.|
T The Madness Within|QID|7461|M|58.9,41.9|Z|1444; Feralas|LVL|56|N|To Shen'dralar Ancient. (location: Blizzard map data for Dire Maul; Shen'dralar Ancient's own page has no point)|
A Arcane Refreshment|QID|7463|C|Mage|M|62.0,33.3|Z|1444; Feralas|LVL|60|N|From Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings. Inside Dire Maul; the point is the entrance.|
C Arcane Refreshment|QID|7463|QO|1|M|62.0,33.3|Z|1444; Feralas|C|Mage|LVL|60|N|Hydrospawn Essence. No exact spot on the wiki. Lorekeeper Lydros is located in the The Athenaeum in Dire Maul, more commonly known as the "library" in Dire Maul north. Hydrospawn is a boss located in Dire Maul East. Inside Dire Maul; the point is the entrance.|
T Arcane Refreshment|QID|7463|C|Mage|M|62.0,33.3|Z|1444; Feralas|LVL|60|N|To Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings. Inside Dire Maul; the point is the entrance.|
C Elven Legends|QID|7481|QO|1|M|62.0,33.3|Z|1444; Feralas|FACTION|Horde|LVL|54|N|Master Telmius Dreamseeker Found. Inside Dire Maul; the point is the entrance.|
T Garona: A Study on Stealth and Treachery|QID|7498|C|Rogue|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|To Lorekeeper Kildrath. No exact spot on the wiki. Lorekeeper Kildrath is a night elf found in the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
T Codex of Defense|QID|7499|C|Warrior|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|To Lorekeeper Kildrath. No exact spot on the wiki. Lorekeeper Kildrath is a night elf found in the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
T The Arcanist's Cookbook|QID|7500|C|Mage|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|To Lorekeeper Kildrath. No exact spot on the wiki. Lorekeeper Kildrath is a night elf found in the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
T The Light and How To Swing It|QID|7501|C|Paladin|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|To Lorekeeper Mykos. No exact spot on the wiki. Lorekeeper Mykos is a night elf located in the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
T Harnessing Shadows|QID|7502|C|Warlock|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|To Lorekeeper Mykos. No exact spot on the wiki. Lorekeeper Mykos is a night elf located in the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
T The Greatest Race of Hunters|QID|7503|C|Hunter|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|To Lorekeeper Mykos. No exact spot on the wiki. Lorekeeper Mykos is a night elf located in the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
T Holy Bologna: What the Light Won't Tell You|QID|7504|C|Priest|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|To Lorekeeper Javon. No exact spot on the wiki. Lorekeeper Javon is a night elf located in the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
T Frost Shock and You|QID|7505|C|Shaman|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|To Lorekeeper Javon. No exact spot on the wiki. Lorekeeper Javon is a night elf located in the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
T The Emerald Dream...|QID|7506|C|Druid|M|62.0,33.3|Z|1444; Feralas|LVL|54|N|To Lorekeeper Javon. No exact spot on the wiki. Lorekeeper Javon is a night elf located in the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
T Nostro's Compendium|QID|7507|LVL|60|M|62.0,33.3|Z|1444; Feralas|N|To Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings. Inside Dire Maul; the point is the entrance.|
C Unfinished Gordok Business|QID|7703|QO|1|M|62.0,33.3|Z|1444; Feralas|LVL|56|N|Gauntlet of Gordok Might. No exact spot on the wiki. Comes from The Prince's Chest. The Prince's Chest is located in Dire Maul. Inside Dire Maul; the point is the entrance.|
A The Treasure of the Shen'dralar|QID|7877|PRE|7461|M|58.9,41.9|Z|1444; Feralas|LVL|56|N|From Shen'dralar Ancient. (location: Blizzard map data for Dire Maul; Shen'dralar Ancient's own page has no point)|
T Anthion's Old Friend|QID|8948|LVL|58|M|62.0,33.3|Z|1444; Feralas|N|To Falrin Treeshaper. No exact spot on the wiki. Take the Incomplete Banner of Provocation to Falrin Treeshaper at the library in Dire Maul. Inside Dire Maul; the point is the entrance.|
A Falrin's Vendetta|QID|8949|PRE|8948|M|62.0,33.3|Z|1444; Feralas|LVL|58|N|From Falrin Treeshaper. Inside Dire Maul; the point is the entrance.|
C Falrin's Vendetta|QID|8949|QO|1|L|21982 25|M|61.2,39.6|Z|1444; Feralas|LVL|58|N|Ogre Warbeads (25). No exact spot on the wiki. Collect 25 Ogre Warbeads from Ogres inside Dire Maul or Blackrock Spire and return to Falrin Treeshaper inside the Athenaeum in Dire Maul. (location: community quest database spawn of npc 11443, drops item 21982)|
T Falrin's Vendetta|QID|8949|LVL|58|M|62.0,33.3|Z|1444; Feralas|N|To Falrin Treeshaper. No exact spot on the wiki. Collect 25 Ogre Warbeads from Ogres inside Dire Maul or Blackrock Spire and return to Falrin Treeshaper inside the Athenaeum in Dire Maul. Inside Dire Maul; the point is the entrance.|
A The Instigator's Enchantment|QID|8950|PRE|8949|M|62.0,33.3|Z|1444; Feralas|LVL|58|N|From Falrin Treeshaper. Inside Dire Maul; the point is the entrance.|
C The Instigator's Enchantment|QID|8950|QO|1|M|58.9,41.9|Z|1444; Feralas|LVL|58|N|Jeering Spectre's Essence (location: Blizzard map data for Dire Maul; Eldreth Phantasm's own page has no point)|
C The Instigator's Enchantment|QID|8950|QO|2|L|20520 4|M|27.0,24.9|Z|1423; Eastern Plaguelands|LVL|58|N|Dark Rune (4) (location: the wiki's Plaguewood page; Dark Summoner (Eastern Plaguelands)'s own page has no point)|
C The Instigator's Enchantment|QID|8950|QO|3|M|62.0,33.3|Z|1444; Feralas|L|14344 8|LVL|58|N|Large Brilliant Shard (8). Inside Dire Maul; the point is the entrance.|
T The Instigator's Enchantment|QID|8950|LVL|58|M|62.0,33.3|Z|1444; Feralas|N|To Falrin Treeshaper. No exact spot on the wiki. Bring the following to Falrin Treeshaper inside Dire Maul: 1 Jeering Spectre's Essence, 4 Dark Runes and 8 Large Brilliant Shards. Inside Dire Maul; the point is the entrance.|
C The Left Piece of Lord Valthalak's Amulet|QID|8967|QO|1|M|62.0,33.3|Z|1444; Feralas|T|Isalien|U|22050|LVL|58|N|Isalien slain. Inside Dire Maul; the point is the entrance.|
C The Left Piece of Lord Valthalak's Amulet|QID|8967|QO|2|M|22.6,3.4|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
T Lethtendris's Web|QID|7489|M|76.2,43.8|Z|1444; Feralas|FACTION|Horde|LVL|54|N|To Talo Thornhoof. No exact spot on the wiki. Bring Lethtendris's Web to Talo Thornhoof at Camp Mojache in Feralas. (location: cmangos/classic-db spawn of npc 7776)|
T Pusillin and the Elder Azj'Tordin|QID|7441|M|76.0,37.0|Z|1444; Feralas|LVL|54|N|To Azj'Tordin. (location: wiki revision 2919265)|
T Elven Legends|QID|7481|M|75.2,43.8|Z|1444; Feralas|FACTION|Horde|LVL|54|N|To Sage Korolusk. (location: the wiki's Camp Mojache page; Sage Korolusk's own page has no point) (location: server spawn data and community quest database agree)|
T Unfinished Gordok Business|QID|7703|Z|1444; Feralas|LVL|56|N|To Captain Kromcrush. No exact spot on the wiki. Captain Kromcrush is an ogre mini-boss found in the Gordok Commons of Dire Maul.|
T The Left Piece of Lord Valthalak's Amulet|QID|8967|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
T The Treasure of the Shen'dralar|QID|7877|LVL|56|N|To Treasure of the Shen'dralar. No exact spot on the wiki. The Treasure of the Shen'dralar is located in the Athenaeum (library) of Dire Maul west.|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8985|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8985|QO|1|M|59.9,52.8|Z|1452; Winterspring|LVL|58|N|Starbreeze Village Relic|
T More Components of Importance|QID|8985|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Forging of Quel'Serrar|QID|7508|PRE|7507|U|18513|Z|1444; Feralas|LVL|60|N|Starts from the item A Dull and Flat Elven Blade. No coordinates on the wiki; the quest is in Feralas.|
A The Right Piece of Lord Valthalak's Amulet|QID|8990|PRE|8985|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Dire Maul again|M|62.0,33.3|Z|1444; Feralas|N|The entrance to Dire Maul (High Wilderness, Feralas). (location: Blizzard Map table, where a ghost returns to the instance)|
T The Forging of Quel'Serrar|QID|7508|LVL|60|M|62.0,33.3|Z|1444; Feralas|N|To Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings. Inside Dire Maul; the point is the entrance.|
A The Forging of Quel'Serrar|QID|7509|PRE|7508|M|62.0,33.3|Z|1444; Feralas|LVL|60|N|From Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings. Inside Dire Maul; the point is the entrance.|
C The Forging of Quel'Serrar|QID|7509|QO|1|M|62.0,33.3|Z|1444; Feralas|U|18489|LVL|60|N|Treated Ancient Blade. No exact spot on the wiki. Comes from Onyxia. The wiki lists Onyxia at Onyxia's Lair, Dustwallow Marsh. Inside Dire Maul; the point is the entrance.|
T The Forging of Quel'Serrar|QID|7509|LVL|60|M|62.0,33.3|Z|1444; Feralas|N|To Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings. Inside Dire Maul; the point is the entrance.|
C The Right Piece of Lord Valthalak's Amulet|QID|8990|QO|1|M|62.0,33.3|Z|1444; Feralas|T|Isalien|U|22050|LVL|58|N|Isalien slain. Inside Dire Maul; the point is the entrance.|
C The Right Piece of Lord Valthalak's Amulet|QID|8990|QO|2|M|62.0,33.3|Z|1444; Feralas|LVL|58|N|Lord Valthalak's Amulet. Inside Dire Maul; the point is the entrance.|
T The Right Piece of Lord Valthalak's Amulet|QID|8990|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Challenge|QID|9015|PRE|8950|LVL|58|N|From Falrin Treeshaper. No coordinates on the wiki.|
C The Challenge|QID|9015|QO|1|U|21986|LVL|58|N|Theldren's Team Defeated No coordinates on the wiki.|
C The Challenge|QID|9015|QO|2|LVL|58|N|Top Piece of Lord Valthalak's Amulet. No exact spot on the wiki. Comes from Theldren. The wiki lists Theldren at Ring of the Law, Blackrock Depths.|
T The Challenge|QID|9015|M|26.1,11.3|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
]==] })
R({ id="dungeon:forever:lower-blackrock-spire:Alliance", name="Lower Blackrock Spire (Alliance)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1428, faction="Alliance", minlevel=55, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Hot Fiery Death|QID|5103|Z|1452; Winterspring|LVL|55|N|From Human Remains. No exact spot on the wiki. Human Remains can be found in Blackrock Spire.|
C Hot Fiery Death|QID|5103|LVL|55|N|Someone in this world must know what to do with these gauntlets. Good luck!|
T Hot Fiery Death|QID|5103|M|61.0,39.0|Z|1452; Winterspring|LVL|55|N|To Malyfous Darkhammer.|
A Anthion's Parting Words|QID|8951|M|26.1,11.3|Z|1423; Eastern Plaguelands|FACTION|Alliance|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
T Anthion's Parting Words|QID|8951|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|To Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
A Bodley's Unfortunate Fate|QID|8960|PRE|8951;8952;8953;8954;8955;8956;8957;8958|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/classic-db spawn of npc 16013)|
T Bodley's Unfortunate Fate|QID|8960|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|1455; Ironforge|LVL|58|N|Incendicite of Incendius. No exact spot on the wiki. Comes from Lord Incendius. The wiki lists Lord Incendius at Shadowforge City, Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Ember of Emberseer No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8962|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8962|QO|1|M|57.1,80.5|Z|1451; Silithus|LVL|58|N|Druidical Remains (location: Blizzard map data for Hive'Regal; Hive'Regal Spitfire's own page has no point)|
T Components of Importance|QID|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A En-Ay-Es-Tee-Why|QID|4862|M|65.4,23.8|Z|1428; Burning Steppes|LVL|55|N|From Kibler. (location: the wiki's Flame Crest page; Kibler's own page has no point)|
A Seal of Ascension|QID|4742|LVL|57|N|From Vaelan. No coordinates on the wiki.|
A General Drakkisath's Command|QID|5089|U|12780|FACTION|Alliance|LVL|55|N|Starts from the item General Drakkisath's Command. No coordinates on the wiki.|
A Fiery Plate Gauntlets|QID|5124|PRE|5103|M|61.0,39.0|Z|1452; Winterspring|LVL|55|N|From Malyfous Darkhammer.|
A The Left Piece of Lord Valthalak's Amulet|QID|8966|PRE|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Lower Blackrock Spire|M|33.0,25.2|Z|1428; Burning Steppes|N|The entrance to Lower Blackrock Spire (Inside Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C En-Ay-Es-Tee-Why|QID|4862|QO|1|M|33.0,25.2|Z|1428; Burning Steppes|L|12530 15|LVL|55|N|Spire Spider Egg (15). No exact spot on the wiki. The Spire Spider Egg is located in Lower Blackrock Spire. Inside Lower Blackrock Spire; the point is the entrance.|
A Bijou's Belongings|QID|5001|FACTION|Alliance|M|33.0,25.2|Z|1428; Burning Steppes|LVL|55|N|From Bijou. No exact spot on the wiki. Bijou is a goblin found in Tazz'Alor in Lower Blackrock Spire. Inside Lower Blackrock Spire; the point is the entrance.|
C Bijou's Belongings|QID|5001|QO|1|M|33.0,25.2|Z|1428; Burning Steppes|FACTION|Alliance|LVL|55|N|Bijou's Belongings. No exact spot on the wiki. Bijou's Belongings can appear in multiple places in Lower Blackrock Spire. Inside Lower Blackrock Spire; the point is the entrance.|
T Bijou's Belongings|QID|5001|FACTION|Alliance|M|33.0,25.2|Z|1428; Burning Steppes|LVL|55|N|To Bijou. No exact spot on the wiki. Bijou is a goblin found in Tazz'Alor in Lower Blackrock Spire. Inside Lower Blackrock Spire; the point is the entrance.|
A Message to Maxwell|QID|5002|PRE|5001|M|33.0,25.2|Z|1428; Burning Steppes|FACTION|Alliance|LVL|57|N|From Bijou. No exact spot on the wiki. Bijou is a goblin found in Tazz'Alor in Lower Blackrock Spire. Inside Lower Blackrock Spire; the point is the entrance.|
C Seal of Ascension|QID|4742|QO|1|M|49.1,64.1|Z|1415; Eastern Kingdoms|LVL|57|N|Unadorned Seal of Ascension No coordinates on the wiki. (location: community quest database spawn of npc 9046, drops item 12219)|
C Seal of Ascension|QID|4742|QO|2|M|49.1,64.1|Z|1415; Eastern Kingdoms|LVL|57|N|Gemstone of Smolderthorn. No exact spot on the wiki. Comes from War Master Voone. War Master Voone is a forest troll mini-boss found in Tazz'Alor in Lower Blackrock Spire. (location: community quest database spawn of npc 9046, drops item 12219)|
C Seal of Ascension|QID|4742|QO|3|M|49.1,64.1|Z|1415; Eastern Kingdoms|LVL|57|N|Gemstone of Spirestone. No exact spot on the wiki. Comes from Highlord Omokk. Highlord Omokk is an ogre mini-boss found in Mok'Doom within Lower Blackrock Spire. (location: community quest database spawn of npc 9046, drops item 12219)|
C Seal of Ascension|QID|4742|QO|4|M|49.1,64.1|Z|1415; Eastern Kingdoms|LVL|57|N|Gemstone of Bloodaxe No coordinates on the wiki. (location: community quest database spawn of npc 9046, drops item 12219)|
A Urok Doomhowl|QID|4867|LVL|55|M|33.0,25.2|Z|1428; Burning Steppes|N|From Warosh. Inside Lower Blackrock Spire; the point is the entrance.|
C Urok Doomhowl|QID|4867|QO|1|M|33.0,25.2|Z|1428; Burning Steppes|U|12730|LVL|55|N|Warosh's Mojo. Inside Lower Blackrock Spire; the point is the entrance.|
T Urok Doomhowl|QID|4867|LVL|55|M|33.0,25.2|Z|1428; Burning Steppes|N|To Warosh the Redeemed. No exact spot on the wiki. Warosh the Redeemed can be found within Hordemar City in Lower Blackrock Spire. Inside Lower Blackrock Spire; the point is the entrance.|
C Fiery Plate Gauntlets|QID|5124|QO|1|M|53.8,43.8|Z|1452; Winterspring|LVL|55|N|Unfired Plate Gauntlets No coordinates on the wiki; the quest is in Winterspring. (location: community quest database spawn of object 175404, drops item 7910)|
C Fiery Plate Gauntlets|QID|5124|QO|2|L|12655 6|M|53.8,43.8|Z|1452; Winterspring|LVL|55|N|Enchanted Thorium Bar (6) No coordinates on the wiki; the quest is in Winterspring. (location: community quest database spawn of object 175404, drops item 7910)|
C Fiery Plate Gauntlets|QID|5124|QO|3|L|7078 2|M|53.8,43.8|Z|1452; Winterspring|LVL|55|N|Essence of Fire (2). No exact spot on the wiki. Comes from Molten Giant. Molten Giants are molten giants found in the Molten Core. (location: community quest database spawn of object 175404, drops item 7910)|
C Fiery Plate Gauntlets|QID|5124|QO|4|L|7910 4|M|53.8,43.8|Z|1452; Winterspring|LVL|55|N|Star Ruby (4) No coordinates on the wiki; the quest is in Winterspring. (location: community quest database spawn of object 175404, drops item 7910)|
C The Left Piece of Lord Valthalak's Amulet|QID|8966|QO|1|M|33.0,25.2|Z|1428; Burning Steppes|T|Mor Grayhoof|U|22049|LVL|58|N|Mor Grayhoof slain. Inside Lower Blackrock Spire; the point is the entrance.|
C The Left Piece of Lord Valthalak's Amulet|QID|8966|QO|2|M|22.6,3.4|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
T En-Ay-Es-Tee-Why|QID|4862|M|65.4,23.8|Z|1428; Burning Steppes|LVL|55|N|To Kibler. (location: the wiki's Flame Crest page; Kibler's own page has no point)|
T Seal of Ascension|QID|4742|LVL|57|N|To Vaelan. No coordinates on the wiki.|
T General Drakkisath's Command|QID|5089|M|17.7,59.1|Z|2548; Riverglades|FACTION|Alliance|LVL|55|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
T Fiery Plate Gauntlets|QID|5124|M|61.0,39.0|Z|1452; Winterspring|LVL|55|N|To Malyfous Darkhammer.|
T The Left Piece of Lord Valthalak's Amulet|QID|8966|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
T Message to Maxwell|QID|5002|M|17.7,59.1|Z|2548; Riverglades|FACTION|Alliance|LVL|57|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8986|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8986|QO|1|M|57.1,80.5|Z|1451; Silithus|LVL|58|N|Druidical Remains (location: Blizzard map data for Hive'Regal; Hive'Regal Spitfire's own page has no point)|
T More Components of Importance|QID|8986|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Seal of Ascension|QID|4743|PRE|4742|LVL|60|N|From Vaelan. No coordinates on the wiki.|
A Maxwell's Mission|QID|5081|PRE|5002|M|17.7,59.1|Z|2548; Riverglades|FACTION|Alliance|LVL|55|N|From Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
A The Right Piece of Lord Valthalak's Amulet|QID|8989|PRE|8986|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Lower Blackrock Spire again|M|33.0,25.2|Z|1428; Burning Steppes|N|The entrance to Lower Blackrock Spire (Inside Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C Seal of Ascension|QID|4743|QO|1|U|12339|M|56.4,87.8|Z|1445; Dustwallow Marsh|LVL|60|N|Forged Seal of Ascension No coordinates on the wiki; the quest is in Dustwallow Marsh. (location: community quest database spawn of object 175322, drops item 12324)|
C Maxwell's Mission|QID|5081|QO|1|M|33.0,25.2|Z|1428; Burning Steppes|T|Highlord Omokk|FACTION|Alliance|LVL|55|N|Highlord Omokk slain. No exact spot on the wiki. Highlord Omokk is an ogre mini-boss found in Mok'Doom within Lower Blackrock Spire. Inside Lower Blackrock Spire; the point is the entrance.|
C Maxwell's Mission|QID|5081|QO|2|M|33.0,25.2|Z|1428; Burning Steppes|T|War Master Voone|FACTION|Alliance|LVL|55|N|War Master Voone slain. No exact spot on the wiki. War Master Voone is a forest troll mini-boss found in Tazz'Alor in Lower Blackrock Spire. Inside Lower Blackrock Spire; the point is the entrance.|
C Maxwell's Mission|QID|5081|QO|3|M|33.0,25.2|Z|1428; Burning Steppes|T|Overlord Wyrmthalak|FACTION|Alliance|LVL|55|N|Overlord Wyrmthalak slain. Inside Lower Blackrock Spire; the point is the entrance.|
C The Right Piece of Lord Valthalak's Amulet|QID|8989|QO|1|M|33.0,25.2|Z|1428; Burning Steppes|T|Mor Grayhoof|U|22049|LVL|58|N|Mor Grayhoof slain. Inside Lower Blackrock Spire; the point is the entrance.|
C The Right Piece of Lord Valthalak's Amulet|QID|8989|QO|2|M|33.0,25.2|Z|1428; Burning Steppes|LVL|58|N|Lord Valthalak's Amulet. Inside Lower Blackrock Spire; the point is the entrance.|
T Seal of Ascension|QID|4743|LVL|60|N|To Vaelan. No coordinates on the wiki.|
T Maxwell's Mission|QID|5081|M|17.7,59.1|Z|2548; Riverglades|FACTION|Alliance|LVL|55|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
T The Right Piece of Lord Valthalak's Amulet|QID|8989|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A General Drakkisath's Demise|QID|5102|PRE|5089|M|17.7,59.1|Z|2548; Riverglades|FACTION|Alliance|LVL|55|N|From Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
C General Drakkisath's Demise|QID|5102|QO|1|T|General Drakkisath|FACTION|Alliance|LVL|55|N|General Drakkisath slain. No exact spot on the wiki. The wiki lists General Drakkisath at The Spire Throne, Upper Blackrock Spire.|
T General Drakkisath's Demise|QID|5102|M|17.7,59.1|Z|2548; Riverglades|FACTION|Alliance|LVL|55|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/classic-db spawn of npc 9560)|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:forever:lower-blackrock-spire:Horde", name="Lower Blackrock Spire (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1428, faction="Horde", minlevel=55, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Hot Fiery Death|QID|5103|Z|1452; Winterspring|LVL|55|N|From Human Remains. No exact spot on the wiki. Human Remains can be found in Blackrock Spire.|
C Hot Fiery Death|QID|5103|LVL|55|N|Someone in this world must know what to do with these gauntlets. Good luck!|
T Hot Fiery Death|QID|5103|M|61.0,39.0|Z|1452; Winterspring|LVL|55|N|To Malyfous Darkhammer.|
A Anthion's Parting Words|QID|9016|M|26.1,11.3|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
T Anthion's Parting Words|QID|9016|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
A Bodley's Unfortunate Fate|QID|9032|PRE|9016;9017;9018;9019;9020;9021;9022;9023|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
T Bodley's Unfortunate Fate|QID|9032|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Horde|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|1455; Ironforge|LVL|58|N|Incendicite of Incendius. No exact spot on the wiki. Comes from Lord Incendius. The wiki lists Lord Incendius at Shadowforge City, Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Ember of Emberseer No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8962|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8962|QO|1|M|57.1,80.5|Z|1451; Silithus|LVL|58|N|Druidical Remains (location: Blizzard map data for Hive'Regal; Hive'Regal Spitfire's own page has no point)|
T Components of Importance|QID|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A En-Ay-Es-Tee-Why|QID|4862|M|65.4,23.8|Z|1428; Burning Steppes|LVL|55|N|From Kibler. (location: the wiki's Flame Crest page; Kibler's own page has no point)|
A Operative Bijou|QID|4981|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|55|N|From Lexlort. (location: Blizzard map data for Kargath; Lexlort's own page has no point)|
A Seal of Ascension|QID|4742|LVL|57|N|From Vaelan. No coordinates on the wiki.|
A Warlord's Command|QID|4903|U|12563|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|55|N|Starts from the item Warlord Goretooth's Command. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
A Fiery Plate Gauntlets|QID|5124|PRE|5103|M|61.0,39.0|Z|1452; Winterspring|LVL|55|N|From Malyfous Darkhammer.|
A The Left Piece of Lord Valthalak's Amulet|QID|8966|PRE|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Lower Blackrock Spire|M|33.0,25.2|Z|1428; Burning Steppes|N|The entrance to Lower Blackrock Spire (Inside Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C En-Ay-Es-Tee-Why|QID|4862|QO|1|M|33.0,25.2|Z|1428; Burning Steppes|L|12530 15|LVL|55|N|Spire Spider Egg (15). No exact spot on the wiki. The Spire Spider Egg is located in Lower Blackrock Spire. Inside Lower Blackrock Spire; the point is the entrance.|
T Operative Bijou|QID|4981|FACTION|Horde|M|33.0,25.2|Z|1428; Burning Steppes|LVL|55|N|To Bijou. No exact spot on the wiki. Bijou is a goblin found in Tazz'Alor in Lower Blackrock Spire. Inside Lower Blackrock Spire; the point is the entrance.|
A Bijou's Belongings|QID|4982|PRE|4981|M|33.0,25.2|Z|1428; Burning Steppes|FACTION|Horde|LVL|55|N|From Bijou. No exact spot on the wiki. Bijou is a goblin found in Tazz'Alor in Lower Blackrock Spire. Inside Lower Blackrock Spire; the point is the entrance.|
C Bijou's Belongings|QID|4982|QO|1|M|33.0,25.2|Z|1428; Burning Steppes|FACTION|Horde|LVL|55|N|Bijou's Belongings. No exact spot on the wiki. Bijou's Belongings can appear in multiple places in Lower Blackrock Spire. Inside Lower Blackrock Spire; the point is the entrance.|
T Bijou's Belongings|QID|4982|FACTION|Horde|M|33.0,25.2|Z|1428; Burning Steppes|LVL|55|N|To Bijou. No exact spot on the wiki. Bijou is a goblin found in Tazz'Alor in Lower Blackrock Spire. Inside Lower Blackrock Spire; the point is the entrance.|
A Bijou's Reconnaissance Report|QID|4983|PRE|4982|M|33.0,25.2|Z|1428; Burning Steppes|FACTION|Horde|LVL|56|N|From Bijou. No exact spot on the wiki. Bijou is a goblin found in Tazz'Alor in Lower Blackrock Spire. Inside Lower Blackrock Spire; the point is the entrance.|
C Seal of Ascension|QID|4742|QO|1|M|49.1,64.1|Z|1415; Eastern Kingdoms|LVL|57|N|Unadorned Seal of Ascension No coordinates on the wiki. (location: community quest database spawn of npc 9046, drops item 12219)|
C Seal of Ascension|QID|4742|QO|2|M|49.1,64.1|Z|1415; Eastern Kingdoms|LVL|57|N|Gemstone of Smolderthorn. No exact spot on the wiki. Comes from War Master Voone. War Master Voone is a forest troll mini-boss found in Tazz'Alor in Lower Blackrock Spire. (location: community quest database spawn of npc 9046, drops item 12219)|
C Seal of Ascension|QID|4742|QO|3|M|49.1,64.1|Z|1415; Eastern Kingdoms|LVL|57|N|Gemstone of Spirestone. No exact spot on the wiki. Comes from Highlord Omokk. Highlord Omokk is an ogre mini-boss found in Mok'Doom within Lower Blackrock Spire. (location: community quest database spawn of npc 9046, drops item 12219)|
C Seal of Ascension|QID|4742|QO|4|M|49.1,64.1|Z|1415; Eastern Kingdoms|LVL|57|N|Gemstone of Bloodaxe No coordinates on the wiki. (location: community quest database spawn of npc 9046, drops item 12219)|
A Urok Doomhowl|QID|4867|LVL|55|M|33.0,25.2|Z|1428; Burning Steppes|N|From Warosh. Inside Lower Blackrock Spire; the point is the entrance.|
C Urok Doomhowl|QID|4867|QO|1|M|33.0,25.2|Z|1428; Burning Steppes|U|12730|LVL|55|N|Warosh's Mojo. Inside Lower Blackrock Spire; the point is the entrance.|
T Urok Doomhowl|QID|4867|LVL|55|M|33.0,25.2|Z|1428; Burning Steppes|N|To Warosh the Redeemed. No exact spot on the wiki. Warosh the Redeemed can be found within Hordemar City in Lower Blackrock Spire. Inside Lower Blackrock Spire; the point is the entrance.|
C Warlord's Command|QID|4903|QO|1|M|33.0,25.2|Z|1428; Burning Steppes|T|Overlord Wyrmthalak|FACTION|Horde|LVL|55|N|Overlord Wyrmthalak slain. Inside Lower Blackrock Spire; the point is the entrance.|
C Warlord's Command|QID|4903|QO|2|M|33.0,25.2|Z|1428; Burning Steppes|T|Highlord Omokk|FACTION|Horde|LVL|55|N|Highlord Omokk slain. No exact spot on the wiki. Highlord Omokk is an ogre mini-boss found in Mok'Doom within Lower Blackrock Spire. Inside Lower Blackrock Spire; the point is the entrance.|
C Warlord's Command|QID|4903|QO|3|M|33.0,25.2|Z|1428; Burning Steppes|T|War Master Voone|FACTION|Horde|LVL|55|N|War Master Voone slain. No exact spot on the wiki. War Master Voone is a forest troll mini-boss found in Tazz'Alor in Lower Blackrock Spire. Inside Lower Blackrock Spire; the point is the entrance.|
C Warlord's Command|QID|4903|QO|4|M|33.0,25.2|Z|1428; Burning Steppes|FACTION|Horde|LVL|55|N|Important Blackrock Documents. No exact spot on the wiki. Comes from Highlord Omokk. Highlord Omokk is an ogre mini-boss found in Mok'Doom within Lower Blackrock Spire. Inside Lower Blackrock Spire; the point is the entrance.|
C Fiery Plate Gauntlets|QID|5124|QO|1|M|53.8,43.8|Z|1452; Winterspring|LVL|55|N|Unfired Plate Gauntlets No coordinates on the wiki; the quest is in Winterspring. (location: community quest database spawn of object 175404, drops item 7910)|
C Fiery Plate Gauntlets|QID|5124|QO|2|L|12655 6|M|53.8,43.8|Z|1452; Winterspring|LVL|55|N|Enchanted Thorium Bar (6) No coordinates on the wiki; the quest is in Winterspring. (location: community quest database spawn of object 175404, drops item 7910)|
C Fiery Plate Gauntlets|QID|5124|QO|3|L|7078 2|M|53.8,43.8|Z|1452; Winterspring|LVL|55|N|Essence of Fire (2). No exact spot on the wiki. Comes from Molten Giant. Molten Giants are molten giants found in the Molten Core. (location: community quest database spawn of object 175404, drops item 7910)|
C Fiery Plate Gauntlets|QID|5124|QO|4|L|7910 4|M|53.8,43.8|Z|1452; Winterspring|LVL|55|N|Star Ruby (4) No coordinates on the wiki; the quest is in Winterspring. (location: community quest database spawn of object 175404, drops item 7910)|
C The Left Piece of Lord Valthalak's Amulet|QID|8966|QO|1|M|33.0,25.2|Z|1428; Burning Steppes|T|Mor Grayhoof|U|22049|LVL|58|N|Mor Grayhoof slain. Inside Lower Blackrock Spire; the point is the entrance.|
C The Left Piece of Lord Valthalak's Amulet|QID|8966|QO|2|M|22.6,3.4|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
T En-Ay-Es-Tee-Why|QID|4862|M|65.4,23.8|Z|1428; Burning Steppes|LVL|55|N|To Kibler. (location: the wiki's Flame Crest page; Kibler's own page has no point)|
T Seal of Ascension|QID|4742|LVL|57|N|To Vaelan. No coordinates on the wiki.|
T Warlord's Command|QID|4903|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|55|N|To Warlord Goretooth. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
T Fiery Plate Gauntlets|QID|5124|M|61.0,39.0|Z|1452; Winterspring|LVL|55|N|To Malyfous Darkhammer.|
T The Left Piece of Lord Valthalak's Amulet|QID|8966|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
T Bijou's Reconnaissance Report|QID|4983|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|56|N|To Lexlort. (location: Blizzard map data for Kargath; Lexlort's own page has no point)|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8986|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8986|QO|1|M|57.1,80.5|Z|1451; Silithus|LVL|58|N|Druidical Remains (location: Blizzard map data for Hive'Regal; Hive'Regal Spitfire's own page has no point)|
T More Components of Importance|QID|8986|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Seal of Ascension|QID|4743|PRE|4742|LVL|60|N|From Vaelan. No coordinates on the wiki.|
A The Right Piece of Lord Valthalak's Amulet|QID|8989|PRE|8986|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Lower Blackrock Spire again|M|33.0,25.2|Z|1428; Burning Steppes|N|The entrance to Lower Blackrock Spire (Inside Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C Seal of Ascension|QID|4743|QO|1|U|12339|M|56.4,87.8|Z|1445; Dustwallow Marsh|LVL|60|N|Forged Seal of Ascension No coordinates on the wiki; the quest is in Dustwallow Marsh. (location: community quest database spawn of object 175322, drops item 12324)|
C The Right Piece of Lord Valthalak's Amulet|QID|8989|QO|1|M|33.0,25.2|Z|1428; Burning Steppes|T|Mor Grayhoof|U|22049|LVL|58|N|Mor Grayhoof slain. Inside Lower Blackrock Spire; the point is the entrance.|
C The Right Piece of Lord Valthalak's Amulet|QID|8989|QO|2|M|33.0,25.2|Z|1428; Burning Steppes|LVL|58|N|Lord Valthalak's Amulet. Inside Lower Blackrock Spire; the point is the entrance.|
T Seal of Ascension|QID|4743|LVL|60|N|To Vaelan. No coordinates on the wiki.|
T The Right Piece of Lord Valthalak's Amulet|QID|8989|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Eitrigg's Wisdom|QID|4941|PRE|4903|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|55|N|From Warlord Goretooth. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
T Eitrigg's Wisdom|QID|4941|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|55|N|To Thrall. No exact spot on the wiki. You recall having seen Eitrigg in Thrall's chamber. (location: cmangos/classic-db spawn of npc 4949)|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:forever:upper-blackrock-spire:Horde", name="Upper Blackrock Spire (Horde)", type="Dungeons", folder="Dungeons", folderOrder=0, instance="Dungeon", zone=1428, faction="Horde", minlevel=56, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Seal of Ascension|QID|4742|LVL|57|N|From Vaelan. No coordinates on the wiki.|
C Seal of Ascension|QID|4742|QO|1|M|49.1,64.1|Z|1415; Eastern Kingdoms|LVL|57|N|Unadorned Seal of Ascension No coordinates on the wiki. (location: community quest database spawn of npc 9046, drops item 12219)|
C Seal of Ascension|QID|4742|QO|2|M|49.1,64.1|Z|1415; Eastern Kingdoms|LVL|57|N|Gemstone of Smolderthorn. No exact spot on the wiki. Comes from War Master Voone. War Master Voone is a forest troll mini-boss found in Tazz'Alor in Lower Blackrock Spire. (location: community quest database spawn of npc 9046, drops item 12219)|
C Seal of Ascension|QID|4742|QO|3|M|49.1,64.1|Z|1415; Eastern Kingdoms|LVL|57|N|Gemstone of Spirestone. No exact spot on the wiki. Comes from Highlord Omokk. Highlord Omokk is an ogre mini-boss found in Mok'Doom within Lower Blackrock Spire. (location: community quest database spawn of npc 9046, drops item 12219)|
C Seal of Ascension|QID|4742|QO|4|M|49.1,64.1|Z|1415; Eastern Kingdoms|LVL|57|N|Gemstone of Bloodaxe No coordinates on the wiki. (location: community quest database spawn of npc 9046, drops item 12219)|
T Seal of Ascension|QID|4742|LVL|57|N|To Vaelan. No coordinates on the wiki.|
A Seal of Ascension|QID|4743|PRE|4742|LVL|60|N|From Vaelan. No coordinates on the wiki.|
C Seal of Ascension|QID|4743|QO|1|U|12339|M|56.4,87.8|Z|1445; Dustwallow Marsh|LVL|60|N|Forged Seal of Ascension No coordinates on the wiki; the quest is in Dustwallow Marsh. (location: community quest database spawn of object 175322, drops item 12324)|
T Seal of Ascension|QID|4743|LVL|60|N|To Vaelan. No coordinates on the wiki.|
A Warlord's Command|QID|4903|U|12563|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|55|N|Starts from the item Warlord Goretooth's Command. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
C Warlord's Command|QID|4903|QO|1|T|Overlord Wyrmthalak|FACTION|Horde|LVL|55|N|Overlord Wyrmthalak slain No coordinates on the wiki.|
C Warlord's Command|QID|4903|QO|2|T|Highlord Omokk|FACTION|Horde|LVL|55|N|Highlord Omokk slain. No exact spot on the wiki. Highlord Omokk is an ogre mini-boss found in Mok'Doom within Lower Blackrock Spire.|
C Warlord's Command|QID|4903|QO|3|T|War Master Voone|FACTION|Horde|LVL|55|N|War Master Voone slain. No exact spot on the wiki. War Master Voone is a forest troll mini-boss found in Tazz'Alor in Lower Blackrock Spire.|
C Warlord's Command|QID|4903|QO|4|FACTION|Horde|LVL|55|N|Important Blackrock Documents. No exact spot on the wiki. Comes from Highlord Omokk. Highlord Omokk is an ogre mini-boss found in Mok'Doom within Lower Blackrock Spire.|
T Warlord's Command|QID|4903|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|55|N|To Warlord Goretooth. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
A Eitrigg's Wisdom|QID|4941|PRE|4903|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|55|N|From Warlord Goretooth. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
T Eitrigg's Wisdom|QID|4941|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|55|N|To Thrall. No exact spot on the wiki. You recall having seen Eitrigg in Thrall's chamber. (location: cmangos/classic-db spawn of npc 4949)|
A For The Horde!|QID|4974|PRE|4941|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|55|N|From Thrall. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 4949)|
C For The Horde!|QID|4974|QO|1|FACTION|Horde|LVL|55|N|Head of Rend Blackhand. No exact spot on the wiki. Comes from Rend Blackhand. The wiki lists Rend Blackhand at Blackrock Stadium, Upper Blackrock Spire.|
T For The Horde!|QID|4974|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|55|N|To Thrall. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 4949)|
A What the Wind Carries|QID|6566|PRE|4974|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|56|N|From Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 4949)|
C What the Wind Carries|QID|6566|M|31.8,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|56|N|Listen to Thrall speak. No exact spot on the wiki. It would appear as if the influence of the Black Dragonflight had extended beyond the borders of the Burning Steppes and into the kingdom of Stormwind itself! (location: community quest database spawn of quest area 6566)|
T What the Wind Carries|QID|6566|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|56|N|To Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 4949)|
A The Champion of the Horde|QID|6567|PRE|6566|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|55|N|From Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 4949)|
T The Champion of the Horde|QID|6567|M|55.8,91.8|Z|1458; Undercity|FACTION|Horde|LVL|55|N|To Rexxar.|
A Mistress of Deception|QID|6568|PRE|6567|M|55.8,91.8|Z|1458; Undercity|FACTION|Horde|LVL|55|N|From Rexxar.|
T Mistress of Deception|QID|6568|M|51.6,79.3|Z|1422; Western Plaguelands|FACTION|Horde|LVL|55|N|To Myranda the Hag. (location: Blizzard map data for Sorrow Hill; Myranda the Hag's own page has no point)|
A Oculus Illusions|QID|6569|PRE|6568|M|51.6,79.3|Z|1422; Western Plaguelands|FACTION|Horde|LVL|56|N|From Myranda the Hag. (location: Blizzard map data for Sorrow Hill; Myranda the Hag's own page has no point)|
C Oculus Illusions|QID|6569|QO|1|FACTION|Horde|LVL|56|N|20 Black Dragonspawn Eyes No coordinates on the wiki.|
T Oculus Illusions|QID|6569|M|51.6,79.3|Z|1422; Western Plaguelands|FACTION|Horde|LVL|56|N|To Myranda the Hag. (location: Blizzard map data for Sorrow Hill; Myranda the Hag's own page has no point)|
A Emberstrife|QID|6570|PRE|6569|M|51.6,79.3|Z|1422; Western Plaguelands|FACTION|Horde|LVL|56|N|From Myranda the Hag. (location: Blizzard map data for Sorrow Hill; Myranda the Hag's own page has no point)|
T Emberstrife|QID|6570|M|56.0,87.0|Z|1445; Dustwallow Marsh|FACTION|Horde|LVL|56|N|To Emberstrife.|
A The Test of Skulls, Scryer|QID|6582|PRE|6570|M|56.0,87.0|Z|1445; Dustwallow Marsh|FACTION|Horde|LVL|56|N|From Emberstrife.|
C The Test of Skulls, Scryer|QID|6582|M|52.7,55.9|Z|1452; Winterspring|FACTION|Horde|LVL|56|N|You must find the blue dragonflight drake champion, Scryer, and slay him. Pry his skull from his corpse and return it to Emberstrife. No exact spot on the wiki. You know that Scryer can be found in Winterspring. (location: community quest database spawn of npc 10664, drops item 16869)|
T The Test of Skulls, Scryer|QID|6582|M|56.0,87.0|Z|1445; Dustwallow Marsh|FACTION|Horde|LVL|56|N|To Emberstrife.|
A The Test of Skulls, Somnus|QID|6583|PRE|6582|M|56.0,87.0|Z|1445; Dustwallow Marsh|FACTION|Horde|LVL|56|N|From Emberstrife.|
C The Test of Skulls, Somnus|QID|6583|QO|1|M|76.0,66.6|Z|1435; Swamp of Sorrows|FACTION|Horde|LVL|56|N|The Skull of Somnus. No exact spot on the wiki. Somnus wanders around the lake in eastern Swamp of Sorrows, the same lake that the Sunken Temple has sunken into. (location: community quest database spawn of npc 12900, drops item 16870)|
T The Test of Skulls, Somnus|QID|6583|M|56.0,87.0|Z|1445; Dustwallow Marsh|FACTION|Horde|LVL|56|N|To Emberstrife.|
A The Test of Skulls, Chronalis|QID|6584|PRE|6583|M|56.0,87.0|Z|1445; Dustwallow Marsh|FACTION|Horde|LVL|56|N|From Emberstrife.|
C The Test of Skulls, Chronalis|QID|6584|M|64.2,48.5|Z|1446; Tanaris|FACTION|Horde|LVL|56|N|Guarding the Caverns of Time in the Tanaris Desert is Chronalis, child of Nozdormu. Destroy him and return his skull to Emberstrife. (location: community quest database spawn of npc 8197, drops item 16871)|
T The Test of Skulls, Chronalis|QID|6584|M|56.0,87.0|Z|1445; Dustwallow Marsh|FACTION|Horde|LVL|56|N|To Emberstrife.|
A The Test of Skulls, Axtroz|QID|6585|PRE|6584|M|56.0,87.0|Z|1445; Dustwallow Marsh|FACTION|Horde|LVL|56|N|From Emberstrife.|
T The Test of Skulls, Axtroz|QID|6585|M|56.0,87.0|Z|1445; Dustwallow Marsh|FACTION|Horde|LVL|56|N|To Emberstrife.|
A Ascension...|QID|6601|PRE|6585|M|56.0,87.0|Z|1445; Dustwallow Marsh|FACTION|Horde|LVL|56|N|From Emberstrife.|
C Ascension...|QID|6601|FACTION|Horde|LVL|56|N|It would appear as if the charade is over. You know that the Amulet of Draconic Subversion that Myranda the Hag created for you will not function inside Blackrock Spire. Perhaps yo|
T Ascension...|QID|6601|M|25.6,70.0|Z|1443; Desolace|FACTION|Horde|LVL|56|N|To Rokaro.|
A Anthion's Parting Words|QID|9016|M|26.1,11.3|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/classic-db spawn of npc 16016)|
T Anthion's Parting Words|QID|9016|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
A Bodley's Unfortunate Fate|QID|9032|PRE|9016;9017;9018;9019;9020;9021;9022;9023|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 16012)|
T Bodley's Unfortunate Fate|QID|9032|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Horde|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|1455; Ironforge|LVL|58|N|Incendicite of Incendius. No exact spot on the wiki. Comes from Lord Incendius. The wiki lists Lord Incendius at Shadowforge City, Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Ember of Emberseer No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8962|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8962|QO|1|M|57.1,80.5|Z|1451; Silithus|LVL|58|N|Druidical Remains (location: Blizzard map data for Hive'Regal; Hive'Regal Spitfire's own page has no point)|
T Components of Importance|QID|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Left Piece of Lord Valthalak's Amulet|QID|8966|PRE|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C The Left Piece of Lord Valthalak's Amulet|QID|8966|QO|1|T|Mor Grayhoof|U|22049|Z|1423; Eastern Plaguelands|LVL|58|N|Mor Grayhoof slain No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C The Left Piece of Lord Valthalak's Amulet|QID|8966|QO|2|M|22.6,3.4|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
T The Left Piece of Lord Valthalak's Amulet|QID|8966|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8986|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8986|QO|1|M|57.1,80.5|Z|1451; Silithus|LVL|58|N|Druidical Remains (location: Blizzard map data for Hive'Regal; Hive'Regal Spitfire's own page has no point)|
T More Components of Importance|QID|8986|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Right Piece of Lord Valthalak's Amulet|QID|8989|PRE|8986|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C The Right Piece of Lord Valthalak's Amulet|QID|8989|QO|1|T|Mor Grayhoof|U|22049|LVL|58|N|Mor Grayhoof slain No coordinates on the wiki.|
C The Right Piece of Lord Valthalak's Amulet|QID|8989|QO|2|LVL|58|N|Lord Valthalak's Amulet No coordinates on the wiki.|
T The Right Piece of Lord Valthalak's Amulet|QID|8989|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Blood of the Black Dragon Champion|QID|6602|PRE|6601|M|25.6,70.0|Z|1443; Desolace|FACTION|Horde|LVL|56|N|From Rokaro.|
A Mea Culpa, Lord Valthalak|QID|8995|PRE|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Upper Blackrock Spire|M|33.0,25.2|Z|1428; Burning Steppes|N|The entrance to Upper Blackrock Spire (Inside Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C Blood of the Black Dragon Champion|QID|6602|QO|1|M|33.0,25.2|Z|1428; Burning Steppes|FACTION|Horde|LVL|56|N|Blood of the Black Dragon Champion. No exact spot on the wiki. Comes from General Drakkisath. The wiki lists General Drakkisath at The Spire Throne, Upper Blackrock Spire. Inside Upper Blackrock Spire; the point is the entrance.|
C Mea Culpa, Lord Valthalak|QID|8995|QO|1|M|33.0,25.2|Z|1428; Burning Steppes|T|Lord Valthalak|U|22056|LVL|58|N|Lord Valthalak slain. No exact spot on the wiki. The wiki lists Lord Valthalak at Furnace, Upper Blackrock Spire. Inside Upper Blackrock Spire; the point is the entrance.|
C Mea Culpa, Lord Valthalak|QID|8995|QO|2|M|33.0,25.2|Z|1428; Burning Steppes|LVL|58|N|Lord Valthalak's Amulet. Inside Upper Blackrock Spire; the point is the entrance.|
T Blood of the Black Dragon Champion|QID|6602|M|25.6,70.0|Z|1443; Desolace|FACTION|Horde|LVL|56|N|To Rokaro.|
T Mea Culpa, Lord Valthalak|QID|8995|LVL|58|N|To Spirit of Lord Valthalak. No exact spot on the wiki. The Spirit of Lord Valthalak can be found in Blackrock Spire.|
A Return to Bodley|QID|8996|PRE|8995|LVL|58|N|From Spirit of Lord Valthalak. No exact spot on the wiki. The Spirit of Lord Valthalak can be found in Blackrock Spire.|
C Return to Bodley|QID|8996|QO|1|LVL|58|N|Brazier of Beckoning (Lord Valthalak) No coordinates on the wiki.|
T Return to Bodley|QID|8996|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:forever:zul-gurub", name="Zul'Gurub", type="Dungeons", folder="Raids", folderOrder=1, instance="Raid", zone=1434, minlevel=58, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Screecher Spirits|QID|3520|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
C Screecher Spirits|QID|3520|QO|1|U|10699|M|46.8,48.5|Z|1444; Feralas|LVL|40|N|Screecher Spirits Collected (3). No exact spot on the wiki. Find and defeat vale screechers in southern and central Feralas, then wave my bramble over their fallen bodies. (location: community quest database spawn of npc 8612)|
T Screecher Spirits|QID|3520|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
A The Prophecy of Mosh'aru|QID|3527|PRE|3520|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
C The Prophecy of Mosh'aru|QID|3527|QO|1|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|First Mosh'aru Tablet (location: Blizzard map data for Zul'Farrak; Theka the Martyr's own page has no point)|
C The Prophecy of Mosh'aru|QID|3527|QO|2|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|Second Mosh'aru Tablet (location: Blizzard map data for Zul'Farrak; Hydromancer Velratha's own page has no point)|
T The Prophecy of Mosh'aru|QID|3527|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
A The Ancient Egg|QID|4787|PRE|3527|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
C The Ancient Egg|QID|4787|QO|1|M|57.5,86.7|Z|1425; The Hinterlands|LVL|40|N|Ancient Egg|
T The Ancient Egg|QID|4787|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
A The God Hakkar|QID|3528|PRE|4787|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
C The God Hakkar|QID|3528|QO|1|U|10465|Z|1446; Tanaris|LVL|40|N|Filled Egg of Hakkar No coordinates on the wiki; the quest is in Tanaris.|
T The God Hakkar|QID|3528|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
A The Lost Tablets of Mosh'aru|QID|5065|PRE|3528|M|66.9,24.0|Z|1446; Tanaris|LVL|46|N|From Prospector Ironboot. (location: wiki revision 4955158)|
C The Lost Tablets of Mosh'aru|QID|5065|QO|1|M|57.7,4.3|Z|1423; Eastern Plaguelands|LVL|46|N|Third Mosh'aru Tablet|
C The Lost Tablets of Mosh'aru|QID|5065|QO|2|M|58.6,6.1|Z|1423; Eastern Plaguelands|LVL|46|N|Fourth Mosh'aru Tablet|
T The Lost Tablets of Mosh'aru|QID|5065|M|66.9,24.0|Z|1446; Tanaris|LVL|46|N|To Prospector Ironboot. (location: wiki revision 4955158)|
A The Final Tablets|QID|4788|PRE|5065|M|66.9,24.0|Z|1446; Tanaris|LVL|55|N|From Prospector Ironboot. (location: wiki revision 4955158)|
C The Final Tablets|QID|4788|QO|1|Z|1446; Tanaris|LVL|55|N|Fifth Mosh'aru Tablet. No exact spot on the wiki. The Fifth Mosh'aru Tablet is located in Blackrock Spire.|
C The Final Tablets|QID|4788|QO|2|Z|1446; Tanaris|LVL|55|N|Sixth Mosh'aru Tablet. No exact spot on the wiki. The Sixth Mosh'aru Tablet is located in Blackrock Spire.|
T The Final Tablets|QID|4788|M|66.9,24.0|Z|1446; Tanaris|LVL|55|N|To Prospector Ironboot. (location: wiki revision 4955158)|
A Confront Yeh'kinya|QID|8181|PRE|4788|M|66.9,24.0|Z|1446; Tanaris|LVL|59|N|From Prospector Ironboot. (location: wiki revision 4955158)|
A Strength of Mount Mugamba|QID|8041|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|From Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
A Strength of Mount Mugamba|QID|8042|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|From Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
A Strength of Mount Mugamba|QID|8043|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|From Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
A The Rage of Mugamba|QID|8044|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|From Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
A The Heathen's Brand|QID|8045|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|From Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
A The Heathen's Brand|QID|8046|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|From Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
A The Heathen's Brand|QID|8047|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|From Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
A The Hero's Brand|QID|8048|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|From Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
A The Eye of Zuldazar|QID|8049|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|60|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A Paragons of Power: The Freethinker's Armguards|QID|8053|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|58|N|From Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
A Paragons of Power: The Freethinker's Belt|QID|8054|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|From Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
A Paragons of Power: The Freethinker's Breastplate|QID|8055|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|From Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
A Paragons of Power: The Augur's Bracers|QID|8056|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|58|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
A Paragons of Power: The Haruspex's Bracers|QID|8057|M|15.3,16.0|Z|1434; Stranglethorn Vale|C|Druid|LVL|58|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
A Paragons of Power: The Vindicator's Armguards|QID|8058|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|58|N|From Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
A Paragons of Power: The Demoniac's Wraps|QID|8059|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A Paragons of Power: The Illusionist's Wraps|QID|8060|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A Paragons of Power: The Confessor's Wraps|QID|8061|C|Priest|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A Paragons of Power: The Predator's Bracers|QID|8062|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|58|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
A Paragons of Power: The Madcap's Bracers|QID|8063|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|58|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
A Paragons of Power: The Haruspex's Belt|QID|8064|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|58|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
A Paragons of Power: The Haruspex's Tunic|QID|8065|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|58|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
A Paragons of Power: The Predator's Belt|QID|8066|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|58|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
A Paragons of Power: The Predator's Mantle|QID|8067|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|60|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
A Paragons of Power: The Illusionist's Mantle|QID|8068|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|60|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A Paragons of Power: The Illusionist's Robes|QID|8069|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A Paragons of Power: The Confessor's Bindings|QID|8070|C|Priest|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|60|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A Paragons of Power: The Confessor's Mantle|QID|8071|C|Priest|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A Paragons of Power: The Madcap's Mantle|QID|8072|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|58|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
A Paragons of Power: The Madcap's Tunic|QID|8073|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|58|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
A Paragons of Power: The Augur's Belt|QID|8074|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|60|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
A Paragons of Power: The Augur's Hauberk|QID|8075|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|58|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
A Paragons of Power: The Demoniac's Mantle|QID|8076|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A Paragons of Power: The Demoniac's Robes|QID|8077|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A Paragons of Power: The Vindicator's Belt|QID|8078|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|58|N|From Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
A Paragons of Power: The Vindicator's Breastplate|QID|8079|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|From Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
A The Pebble of Kajaro|QID|8101|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A The Pebble of Kajaro|QID|8102|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A The Pebble of Kajaro|QID|8103|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A The Jewel of Kajaro|QID|8104|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|60|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A Kezan's Taint|QID|8106|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A Enchanted South Seas Kelp|QID|8110|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|60|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
A Enchanted South Seas Kelp|QID|8111|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|60|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
A Enchanted South Seas Kelp|QID|8112|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|60|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
A Pristine Enchanted South Seas Kelp|QID|8113|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|60|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
A Vision of Voodress|QID|8116|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|60|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
A Vision of Voodress|QID|8117|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|60|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
A Vision of Voodress|QID|8118|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|60|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
A The Unmarred Vision of Voodress|QID|8119|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|60|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
A Zandalarian Shadow Talisman|QID|8141|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|60|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
A Zandalarian Shadow Talisman|QID|8142|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|60|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
A Zandalarian Shadow Talisman|QID|8143|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|60|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
A Zandalarian Shadow Mastery Talisman|QID|8144|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|60|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
A The Maelstrom's Tendril|QID|8145|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|60|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
A The Maelstrom's Tendril|QID|8146|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|60|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
A The Maelstrom's Tendril|QID|8147|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|60|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
A Maelstrom's Wrath|QID|8148|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|60|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
A The Heart of Hakkar|QID|8183|U|19802|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|60|N|Starts from the item Heart of Hakkar. (location: Blizzard map data for Zul'Gurub; Hakkar (tactics)'s own page has no point)|
A A Collection of Heads|QID|8201|M|15.3,15.5|Z|1434; Stranglethorn Vale|LVL|58|N|From Exzhal. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14910)|
A Nat's Measuring Tape|QID|8227|Z|1445; Dustwallow Marsh|LVL|59|N|From Battered Tackle Box. No exact spot on the wiki. Battered Tackle Box is located at Pagle's Pointe in Zul'Gurub.|
A A Bijou for Zanza|QID|8240|M|14.5,15.8|Z|1434; Stranglethorn Vale|LVL|58|N|From Vinchaxa. No exact spot on the wiki. Vinchaxa is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 15070)|
D Enter Zul'Gurub|M|54.0,17.6|Z|1434; Stranglethorn Vale|N|The entrance to Zul'Gurub (Northeastern Stranglethorn Vale). (location: Blizzard Map table, where a ghost returns to the instance)|
C Paragons of Power: The Freethinker's Armguards|QID|8053|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Bindings (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Freethinker's Armguards|QID|8053|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|58|N|Zandalar Tribe (). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Freethinker's Belt|QID|8054|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|60|N|Primal Hakkari Shawl (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Freethinker's Belt|QID|8054|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|60|N|with Zandalar Tribe. Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Freethinker's Breastplate|QID|8055|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|60|N|Primal Hakkari Tabard (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Freethinker's Breastplate|QID|8055|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|60|N|Zandalar Tribe (Revered). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Augur's Bracers|QID|8056|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Armsplint (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Augur's Bracers|QID|8056|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|58|N|Zandalar Tribe (Friendly). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Haruspex's Bracers|QID|8057|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|C|Druid|LVL|58|N|Primal Hakkari Stanchion (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Haruspex's Bracers|QID|8057|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|C|Druid|LVL|58|N|Zandalar Tribe (). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Vindicator's Armguards|QID|8058|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Armsplint (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Vindicator's Armguards|QID|8058|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|58|N|Zandalar Tribe (). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Demoniac's Wraps|QID|8059|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Stanchion (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Demoniac's Wraps|QID|8059|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|58|N|Zandalar Tribe (Friendly). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Illusionist's Wraps|QID|8060|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Bindings (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Illusionist's Wraps|QID|8060|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|58|N|Zandalar Tribe (Friendly). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Confessor's Wraps|QID|8061|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|C|Priest|LVL|58|N|Primal Hakkari Stanchion (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Confessor's Wraps|QID|8061|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|C|Priest|LVL|58|N|Zandalar Tribe (). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Predator's Bracers|QID|8062|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Bindings (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Predator's Bracers|QID|8062|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|58|N|Zandalar Tribe (Friendly). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Madcap's Bracers|QID|8063|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Armsplint (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Madcap's Bracers|QID|8063|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|58|N|Zandalar Tribe (Friendly). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Haruspex's Belt|QID|8064|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Sash (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Haruspex's Belt|QID|8064|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|58|N|Zandalar Tribe (). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Haruspex's Tunic|QID|8065|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Tabard (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Haruspex's Tunic|QID|8065|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|58|N|Zandalar Tribe (Revered). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Predator's Belt|QID|8066|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Shawl (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Predator's Belt|QID|8066|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|58|N|Zandalar Tribe (Honored). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Predator's Mantle|QID|8067|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|60|N|Primal Hakkari Aegis (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Predator's Mantle|QID|8067|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|60|N|with Zandalar Tribe. Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Illusionist's Mantle|QID|8068|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|60|N|Primal Hakkari Shawl (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Illusionist's Mantle|QID|8068|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|60|N|with Zandalar Tribe. Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Illusionist's Robes|QID|8069|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Kossack (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Illusionist's Robes|QID|8069|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|58|N|Zandalar Tribe (Revered). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Confessor's Bindings|QID|8070|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|C|Priest|LVL|60|N|Primal Hakkari Sash (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Confessor's Bindings|QID|8070|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|C|Priest|LVL|60|N|Zandalar Tribe (). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Confessor's Mantle|QID|8071|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|C|Priest|LVL|58|N|Primal Hakkari Aegis (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Confessor's Mantle|QID|8071|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|C|Priest|LVL|58|N|Zandalar Tribe (Revered). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Madcap's Mantle|QID|8072|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Girdle (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Madcap's Mantle|QID|8072|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|58|N|Zandalar Tribe (Honored). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Madcap's Tunic|QID|8073|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Aegis (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Madcap's Tunic|QID|8073|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|58|N|Zandalar Tribe (). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Augur's Belt|QID|8074|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|60|N|Primal Hakkari Girdle (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Augur's Belt|QID|8074|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|60|N|with Zandalar Tribe. Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Augur's Hauberk|QID|8075|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Tabard (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Augur's Hauberk|QID|8075|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|58|N|Zandalar Tribe (Revered). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Demoniac's Mantle|QID|8076|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Sash (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Demoniac's Mantle|QID|8076|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|58|N|Zandalar Tribe (Honored). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Demoniac's Robes|QID|8077|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Kossack (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Demoniac's Robes|QID|8077|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|58|N|Zandalar Tribe (Revered). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Vindicator's Belt|QID|8078|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Girdle (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Vindicator's Belt|QID|8078|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|58|N|Zandalar Tribe (Honored). Inside Zul'Gurub; the point is the entrance.|
C Paragons of Power: The Vindicator's Breastplate|QID|8079|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|60|N|Primal Hakkari Kossack (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Vindicator's Breastplate|QID|8079|QO|2|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|60|N|with Zandalar Tribe. Inside Zul'Gurub; the point is the entrance.|
C The Pebble of Kajaro|QID|8102|QO|1|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|58|N|Pebble of Kajaro (Friendly). Inside Zul'Gurub; the point is the entrance.|
C The Pebble of Kajaro|QID|8103|QO|1|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|58|N|Pebble of Kajaro (Honored) - the honored version of the necklace. Inside Zul'Gurub; the point is the entrance.|
C The Jewel of Kajaro|QID|8104|QO|1|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|60|N|Pebble of Kajaro (Revered). Inside Zul'Gurub; the point is the entrance.|
C Maelstrom's Wrath|QID|8148|QO|1|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|60|N|Maelstrom's Tendril (revered). Inside Zul'Gurub; the point is the entrance.|
C A Collection of Heads|QID|8201|QO|1|M|54.0,17.6|Z|1434; Stranglethorn Vale|U|19883|LVL|58|N|Gurubashi Head Collection. Inside Zul'Gurub; the point is the entrance.|
C A Bijou for Zanza|QID|8240|LVL|58|M|54.0,17.6|Z|1434; Stranglethorn Vale|N|Destroy any one of the Hakkari Bijous found in Zul'Gurub at the Altar of Zanza on Yojamba Isle. When done, speak with Vinchaxa nearby. Inside Zul'Gurub; the point is the entrance.|
T Confront Yeh'kinya|QID|8181|M|67.0,22.4|Z|1446; Tanaris|LVL|59|N|To Yeh'kinya.|
T Strength of Mount Mugamba|QID|8041|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|To Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
T Strength of Mount Mugamba|QID|8042|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|To Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
T Strength of Mount Mugamba|QID|8043|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|To Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
T The Rage of Mugamba|QID|8044|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|To Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
T The Heathen's Brand|QID|8045|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|To Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
T The Heathen's Brand|QID|8046|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|To Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
T The Heathen's Brand|QID|8047|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|To Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
T The Hero's Brand|QID|8048|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|To Jin'rokh the Breaker. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14902)|
T The Eye of Zuldazar|QID|8049|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|60|N|To Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
T Paragons of Power: The Freethinker's Armguards|QID|8053|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|58|N|To Jin'rokh the Breaker. No exact spot on the wiki. Jin'rokh the Breaker is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14902)|
T Paragons of Power: The Freethinker's Belt|QID|8054|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|To Jin'rokh the Breaker. No exact spot on the wiki. Jin'rokh the Breaker is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14902)|
T Paragons of Power: The Freethinker's Breastplate|QID|8055|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|To Jin'rokh the Breaker. No exact spot on the wiki. Jin'rokh the Breaker is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14902)|
T Paragons of Power: The Augur's Bracers|QID|8056|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|58|N|To Maywiki of Zuldazar. No exact spot on the wiki. Maywiki of Zuldazar is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
T Paragons of Power: The Haruspex's Bracers|QID|8057|M|15.3,16.0|Z|1434; Stranglethorn Vale|C|Druid|LVL|58|N|To Maywiki of Zuldazar. No exact spot on the wiki. Maywiki of Zuldazar is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
T Paragons of Power: The Vindicator's Armguards|QID|8058|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|58|N|To Jin'rokh the Breaker. No exact spot on the wiki. Jin'rokh the Breaker is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14902)|
T Paragons of Power: The Demoniac's Wraps|QID|8059|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|To Al'tabim the All-Seeing. No exact spot on the wiki. Al'tabim the All-Seeing is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14903)|
T Paragons of Power: The Illusionist's Wraps|QID|8060|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|To Al'tabim the All-Seeing. No exact spot on the wiki. Al'tabim the All-Seeing is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14903)|
T Paragons of Power: The Confessor's Wraps|QID|8061|C|Priest|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|To Al'tabim the All-Seeing. No exact spot on the wiki. Al'tabim the All-Seeing is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14903)|
T Paragons of Power: The Predator's Bracers|QID|8062|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|58|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
T Paragons of Power: The Madcap's Bracers|QID|8063|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|58|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
T Paragons of Power: The Haruspex's Belt|QID|8064|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|58|N|To Maywiki of Zuldazar. No exact spot on the wiki. Maywiki of Zuldazar is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
T Paragons of Power: The Haruspex's Tunic|QID|8065|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|58|N|To Maywiki of Zuldazar. No exact spot on the wiki. Maywiki of Zuldazar is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
T Paragons of Power: The Predator's Belt|QID|8066|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|58|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
T Paragons of Power: The Predator's Mantle|QID|8067|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|60|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
T Paragons of Power: The Illusionist's Mantle|QID|8068|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|60|N|To Al'tabim the All-Seeing. No exact spot on the wiki. Al'tabim the All-Seeing is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14903)|
T Paragons of Power: The Illusionist's Robes|QID|8069|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|To Al'tabim the All-Seeing. No exact spot on the wiki. Al'tabim the All-Seeing is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14903)|
T Paragons of Power: The Confessor's Bindings|QID|8070|C|Priest|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|60|N|To Al'tabim the All-Seeing. No exact spot on the wiki. Al'tabim the All-Seeing is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14903)|
T Paragons of Power: The Confessor's Mantle|QID|8071|C|Priest|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|To Al'tabim the All-Seeing. No exact spot on the wiki. Al'tabim the All-Seeing is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14903)|
T Paragons of Power: The Madcap's Mantle|QID|8072|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|58|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
T Paragons of Power: The Madcap's Tunic|QID|8073|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|58|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
T Paragons of Power: The Augur's Belt|QID|8074|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|60|N|To Maywiki of Zuldazar. No exact spot on the wiki. Maywiki of Zuldazar is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
T Paragons of Power: The Augur's Hauberk|QID|8075|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|58|N|To Maywiki of Zuldazar. No exact spot on the wiki. Maywiki of Zuldazar is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
T Paragons of Power: The Demoniac's Mantle|QID|8076|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|To Al'tabim the All-Seeing. No exact spot on the wiki. Al'tabim the All-Seeing is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14903)|
T Paragons of Power: The Demoniac's Robes|QID|8077|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|To Al'tabim the All-Seeing. No exact spot on the wiki. Al'tabim the All-Seeing is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14903)|
T Paragons of Power: The Vindicator's Belt|QID|8078|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|58|N|To Jin'rokh the Breaker. No exact spot on the wiki. Jin'rokh the Breaker is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14902)|
T Paragons of Power: The Vindicator's Breastplate|QID|8079|M|15.3,14.4|Z|1434; Stranglethorn Vale|LVL|60|N|To Jin'rokh the Breaker. No exact spot on the wiki. Jin'rokh the Breaker is located on Yojamba Isle, Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14902)|
T The Pebble of Kajaro|QID|8101|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|To Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
T The Pebble of Kajaro|QID|8102|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|To Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
T The Pebble of Kajaro|QID|8103|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|To Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
T The Jewel of Kajaro|QID|8104|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|60|N|To Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
T Kezan's Taint|QID|8106|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|To Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
T Enchanted South Seas Kelp|QID|8110|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|60|N|To Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
T Enchanted South Seas Kelp|QID|8111|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|60|N|To Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
T Enchanted South Seas Kelp|QID|8112|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|60|N|To Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
T Pristine Enchanted South Seas Kelp|QID|8113|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|60|N|To Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
T Vision of Voodress|QID|8116|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|60|N|To Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
T Vision of Voodress|QID|8117|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|60|N|To Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
T Vision of Voodress|QID|8118|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|60|N|To Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
T The Unmarred Vision of Voodress|QID|8119|M|15.3,16.0|Z|1434; Stranglethorn Vale|LVL|60|N|To Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14904)|
T Zandalarian Shadow Talisman|QID|8141|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|60|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
T Zandalarian Shadow Talisman|QID|8142|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|60|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
T Zandalarian Shadow Talisman|QID|8143|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|60|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
T Zandalarian Shadow Mastery Talisman|QID|8144|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|60|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
T The Maelstrom's Tendril|QID|8145|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|60|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
T The Maelstrom's Tendril|QID|8146|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|60|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
T The Maelstrom's Tendril|QID|8147|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|60|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
T Maelstrom's Wrath|QID|8148|M|14.1,13.7|Z|1434; Stranglethorn Vale|LVL|60|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 14905)|
T The Heart of Hakkar|QID|8183|M|14.0,15.4|Z|1434; Stranglethorn Vale|LVL|60|N|To Molthor. (location: wiki revision 5191168)|
T A Collection of Heads|QID|8201|M|15.3,15.5|Z|1434; Stranglethorn Vale|LVL|58|N|To Exzhal. No exact spot on the wiki. String 5 Channeler's Heads, then return the Collection of Troll Heads to Exzhal on Yojamba Isle. (location: cmangos/classic-db spawn of npc 14910)|
T Nat's Measuring Tape|QID|8227|M|59.0,60.0|Z|1445; Dustwallow Marsh|LVL|59|N|To Nat Pagle. (location: wiki revision 433882)|
T A Bijou for Zanza|QID|8240|M|14.5,15.8|Z|1434; Stranglethorn Vale|LVL|58|N|To Vinchaxa. No exact spot on the wiki. Vinchaxa is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale. (location: cmangos/classic-db spawn of npc 15070)|
A The Eye of Zuldazar|QID|8050|PRE|8049|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|60|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A Kezan's Taint|QID|8107|PRE|8106|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
T The Eye of Zuldazar|QID|8050|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|60|N|To Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
T Kezan's Taint|QID|8107|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|To Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A The Eye of Zuldazar|QID|8051|PRE|8050|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|60|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A Kezan's Taint|QID|8108|PRE|8107|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
T The Eye of Zuldazar|QID|8051|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|60|N|To Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
T Kezan's Taint|QID|8108|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|To Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A The All-Seeing Eye of Zuldazar|QID|8052|PRE|8051|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|60|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A Kezan's Unstoppable Taint|QID|8109|PRE|8108|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
D Enter Zul'Gurub again|M|54.0,17.6|Z|1434; Stranglethorn Vale|N|The entrance to Zul'Gurub (Northeastern Stranglethorn Vale). (location: Blizzard Map table, where a ghost returns to the instance)|
C The All-Seeing Eye of Zuldazar|QID|8052|QO|1|M|54.0,17.6|Z|1434; Stranglethorn Vale|LVL|60|N|The Eye of Zuldazar (Revered). Inside Zul'Gurub; the point is the entrance.|
T The All-Seeing Eye of Zuldazar|QID|8052|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|60|N|To Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
T Kezan's Unstoppable Taint|QID|8109|M|15.3,16.1|Z|1434; Stranglethorn Vale|LVL|58|N|To Al'tabim the All-Seeing. No coordinates on the wiki. (location: cmangos/classic-db spawn of npc 14903)|
A The Hand of Rastakhan|QID|8182|PRE|8181|M|66.9,24.0|Z|1446; Tanaris|LVL|40|N|From Prospector Ironboot. (location: wiki revision 4955158)|
T The Hand of Rastakhan|QID|8182|M|14.0,15.4|Z|1434; Stranglethorn Vale|LVL|40|N|To Molthor. (location: wiki revision 5191168)|
]==] })
R({ id="dungeon:forever:blackwing-lair:Alliance", name="Blackwing Lair (Alliance)", type="Dungeons", folder="Raids", folderOrder=1, instance="Raid", zone=1428, faction="Alliance", minlevel=60, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C What Tomorrow Brings|QID|8286|QO|1|Z|1451; Silithus|LVL|60|N|Discover the Brood of Nozdormu No coordinates on the wiki; the quest is in Silithus.|
T What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A The Lord of Blackrock|QID|7781|U|19003|Z|1427; Searing Gorge|FACTION|Alliance|N|Starts from the item Head of Nefarian. No exact spot on the wiki. Comes from Nefarian. Nefarian is located atop Blackwing Lair after Chromaggus.|
A Only One May Rise|QID|8288|PRE|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A The Good News and The Bad News|QID|8728|M|65.3,18.6|Z|1446; Tanaris|LVL|60|N|From Narain Soothfancy.|
D Enter Blackwing Lair|M|32.5,32.4|Z|1428; Burning Steppes|N|The entrance to Blackwing Lair (Upper Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C Only One May Rise|QID|8288|QO|1|M|32.5,32.4|Z|1428; Burning Steppes|LVL|60|N|Head of the Broodlord Lashlayer. No exact spot on the wiki. Comes from Broodlord Lashlayer. The wiki lists Broodlord Lashlayer at Halls of Strife, Blackwing Lair. Inside Blackwing Lair; the point is the entrance.|
C The Good News and The Bad News|QID|8728|QO|1|L|12360 20|M|50.0,26.0|Z|1446; Tanaris|LVL|60|N|Arcanite Bar (20)|
C The Good News and The Bad News|QID|8728|QO|2|L|12361 10|M|50.0,81.6|Z|1449; Un'Goro Crater|LVL|60|N|Blue Sapphire (10)|
C The Good News and The Bad News|QID|8728|QO|3|L|12800 10|M|50.0,81.6|Z|1449; Un'Goro Crater|LVL|60|N|Azerothian Diamond (10)|
C The Good News and The Bad News|QID|8728|QO|4|L|18562 10|M|73.0,46.2|Z|1446; Tanaris|LVL|60|N|Elementium Ingot (10). No exact spot on the wiki. Comes from Blackwing Technician. Blackwing Technicians can be found in the Crimson Laboratories of Blackwing Lair after defeating Broodlord Lashlayer. (location: community quest database spawn of npc 7855, drops item 12361)|
T The Lord of Blackrock|QID|7781|M|80.2,38.3|Z|1453; Stormwind City|FACTION|Alliance|N|To Grand Admiral Jes-Tereth. (location: server spawn data and community quest database agree)|
T Only One May Rise|QID|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
T The Good News and The Bad News|QID|8728|M|65.3,18.6|Z|1446; Tanaris|LVL|60|N|To Narain Soothfancy.|
A The Path of the Righteous|QID|8301|PRE|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C The Path of the Righteous|QID|8301|QO|1|L|20384 200|U|20402|M|27.9,61.8|Z|1451; Silithus|LVL|60|N|Silithid Carapace Fragment (200) No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 11727, drops item 20384)|
T The Path of the Righteous|QID|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Anachronos|QID|8303|PRE|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
T Anachronos|QID|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
A Long Forgotten Memories|QID|8305|PRE|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|From Anachronos.|
C Long Forgotten Memories|QID|8305|LVL|60|N|Locate the Crystalline Tear in Silithus and gaze into its depths.|
T Long Forgotten Memories|QID|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|N|To Crystalline Tear.|
A A Pawn on the Eternal Board|QID|8519|PRE|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|N|From Crystalline Tear.|
C A Pawn on the Eternal Board|QID|8519|QO|1|M|29.0,92.1|Z|1451; Silithus|LVL|60|N|The War of the Shifting Sands No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of quest area 8519)|
T A Pawn on the Eternal Board|QID|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
A The Charge of the Dragonflights|QID|8555|PRE|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|From Anachronos.|
T The Charge of the Dragonflights|QID|8555|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
D Enter Blackwing Lair again|M|32.5,32.4|Z|1428; Burning Steppes|N|The entrance to Blackwing Lair (Upper Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
A Nefarius's Corruption|QID|8730|PRE|8555|M|32.5,32.4|Z|1428; Burning Steppes|LVL|60|N|From Vaelastrasz the Corrupt. No exact spot on the wiki. The wiki lists Vaelastrasz the Corrupt at Shadow Wing Lair, Blackwing Lair. Inside Blackwing Lair; the point is the entrance.|
C Nefarius's Corruption|QID|8730|QO|1|M|32.5,32.4|Z|1428; Burning Steppes|LVL|60|N|Red Scepter Shard. Inside Blackwing Lair; the point is the entrance.|
T Nefarius's Corruption|QID|8730|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
A The Lord of Blackrock|QID|7782|PRE|7781|M|80.2,38.3|Z|1453; Stormwind City|FACTION|Alliance|N|From Grand Admiral Jes-Tereth. (location: server spawn data and community quest database agree)|
C The Lord of Blackrock|QID|7782|FACTION|Alliance|N|Venture to the Valley of Heroes in Stormwind City and speak with Field Marshal Stonebridge.|
T The Lord of Blackrock|QID|7782|M|71.4,80.5|Z|1453; Stormwind City|FACTION|Alliance|N|To Field Marshal Stonebridge.|
A The Wrath of Neptulon|QID|8729|PRE|8728|M|65.3,18.6|Z|1446; Tanaris|LVL|60|N|From Narain Soothfancy.|
C The Wrath of Neptulon|QID|8729|QO|1|U|21136|M|65.0,55.0|Z|1447; Azshara|LVL|60|N|Blue Scepter Shard|
T The Wrath of Neptulon|QID|8729|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
]==] })
R({ id="dungeon:forever:blackwing-lair:Horde", name="Blackwing Lair (Horde)", type="Dungeons", folder="Raids", folderOrder=1, instance="Raid", zone=1428, faction="Horde", minlevel=60, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C What Tomorrow Brings|QID|8286|QO|1|Z|1451; Silithus|LVL|60|N|Discover the Brood of Nozdormu No coordinates on the wiki; the quest is in Silithus.|
T What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A The Lord of Blackrock|QID|7783|U|19002|Z|1427; Searing Gorge|FACTION|Horde|N|Starts from the item Head of Nefarian. No exact spot on the wiki. Comes from Nefarian. Nefarian is located atop Blackwing Lair after Chromaggus.|
A Only One May Rise|QID|8288|PRE|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A The Good News and The Bad News|QID|8728|M|65.3,18.6|Z|1446; Tanaris|LVL|60|N|From Narain Soothfancy.|
D Enter Blackwing Lair|M|32.5,32.4|Z|1428; Burning Steppes|N|The entrance to Blackwing Lair (Upper Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C Only One May Rise|QID|8288|QO|1|M|32.5,32.4|Z|1428; Burning Steppes|LVL|60|N|Head of the Broodlord Lashlayer. No exact spot on the wiki. Comes from Broodlord Lashlayer. The wiki lists Broodlord Lashlayer at Halls of Strife, Blackwing Lair. Inside Blackwing Lair; the point is the entrance.|
C The Good News and The Bad News|QID|8728|QO|1|L|12360 20|M|50.0,26.0|Z|1446; Tanaris|LVL|60|N|Arcanite Bar (20)|
C The Good News and The Bad News|QID|8728|QO|2|L|12361 10|M|50.0,81.6|Z|1449; Un'Goro Crater|LVL|60|N|Blue Sapphire (10)|
C The Good News and The Bad News|QID|8728|QO|3|L|12800 10|M|50.0,81.6|Z|1449; Un'Goro Crater|LVL|60|N|Azerothian Diamond (10)|
C The Good News and The Bad News|QID|8728|QO|4|L|18562 10|M|73.0,46.2|Z|1446; Tanaris|LVL|60|N|Elementium Ingot (10). No exact spot on the wiki. Comes from Blackwing Technician. Blackwing Technicians can be found in the Crimson Laboratories of Blackwing Lair after defeating Broodlord Lashlayer. (location: community quest database spawn of npc 7855, drops item 12361)|
T The Lord of Blackrock|QID|7783|M|48.3,66.8;78.8,32.8;34.5,77.2|Z|1454; Orgrimmar|FACTION|Horde|N|To Eitrigg.|
T Only One May Rise|QID|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
T The Good News and The Bad News|QID|8728|M|65.3,18.6|Z|1446; Tanaris|LVL|60|N|To Narain Soothfancy.|
A The Path of the Righteous|QID|8301|PRE|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C The Path of the Righteous|QID|8301|QO|1|L|20384 200|U|20402|M|27.9,61.8|Z|1451; Silithus|LVL|60|N|Silithid Carapace Fragment (200) No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 11727, drops item 20384)|
T The Path of the Righteous|QID|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Anachronos|QID|8303|PRE|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
T Anachronos|QID|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
A Long Forgotten Memories|QID|8305|PRE|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|From Anachronos.|
C Long Forgotten Memories|QID|8305|LVL|60|N|Locate the Crystalline Tear in Silithus and gaze into its depths.|
T Long Forgotten Memories|QID|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|N|To Crystalline Tear.|
A A Pawn on the Eternal Board|QID|8519|PRE|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|N|From Crystalline Tear.|
C A Pawn on the Eternal Board|QID|8519|QO|1|M|29.0,92.1|Z|1451; Silithus|LVL|60|N|The War of the Shifting Sands No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of quest area 8519)|
T A Pawn on the Eternal Board|QID|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
A The Charge of the Dragonflights|QID|8555|PRE|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|From Anachronos.|
T The Charge of the Dragonflights|QID|8555|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
D Enter Blackwing Lair again|M|32.5,32.4|Z|1428; Burning Steppes|N|The entrance to Blackwing Lair (Upper Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
A Nefarius's Corruption|QID|8730|PRE|8555|M|32.5,32.4|Z|1428; Burning Steppes|LVL|60|N|From Vaelastrasz the Corrupt. No exact spot on the wiki. The wiki lists Vaelastrasz the Corrupt at Shadow Wing Lair, Blackwing Lair. Inside Blackwing Lair; the point is the entrance.|
C Nefarius's Corruption|QID|8730|QO|1|M|32.5,32.4|Z|1428; Burning Steppes|LVL|60|N|Red Scepter Shard. Inside Blackwing Lair; the point is the entrance.|
T Nefarius's Corruption|QID|8730|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
A The Lord of Blackrock|QID|7784|PRE|7783|M|31.7,37.8;78.8,32.8;34.5,77.2|Z|1454; Orgrimmar|FACTION|Horde|N|From Eitrigg. (location: server spawn data and community quest database agree)|
T The Lord of Blackrock|QID|7784|M|51.0,75.7|Z|1454; Orgrimmar|FACTION|Horde|N|To Overlord Natoj. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 14720)|
A The Wrath of Neptulon|QID|8729|PRE|8728|M|65.3,18.6|Z|1446; Tanaris|LVL|60|N|From Narain Soothfancy.|
C The Wrath of Neptulon|QID|8729|QO|1|U|21136|M|65.0,55.0|Z|1447; Azshara|LVL|60|N|Blue Scepter Shard|
T The Wrath of Neptulon|QID|8729|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
]==] })
R({ id="dungeon:forever:molten-core", name="Molten Core", type="Dungeons", folder="Raids", folderOrder=1, instance="Raid", zone=1428, minlevel=60, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Poisoned Water|QID|6804|M|79.0,74.0|Z|1447; Azshara|LVL|56|N|From Duke Hydraxis. (location: wiki revision 3078386)|
C Poisoned Water|QID|6804|QO|1|L|17309 12|U|17310|M|43.8,39.9|Z|1423; Eastern Plaguelands|LVL|56|N|Discordant Bracers (12) (location: the wiki's Blackwood Lake page; Blighted Horror (Eastern Plaguelands)'s own page has no point)|
T Poisoned Water|QID|6804|M|79.0,74.0|Z|1447; Azshara|LVL|56|N|To Duke Hydraxis. (location: wiki revision 3078386)|
A Eye of the Emberseer|QID|6821|PRE|6804;6805|M|79.0,74.0|Z|1447; Azshara|LVL|55|N|From Duke Hydraxis. (location: wiki revision 3078386)|
C Eye of the Emberseer|QID|6821|QO|1|Z|1447; Azshara|LVL|55|N|Eye of the Emberseer No coordinates on the wiki; the quest is in Azshara.|
T Eye of the Emberseer|QID|6821|M|79.0,74.0|Z|1447; Azshara|LVL|55|N|To Duke Hydraxis. (location: wiki revision 3078386)|
A What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C What Tomorrow Brings|QID|8286|QO|1|Z|1451; Silithus|LVL|60|N|Discover the Brood of Nozdormu No coordinates on the wiki; the quest is in Silithus.|
T What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Only One May Rise|QID|8288|PRE|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C Only One May Rise|QID|8288|QO|1|LVL|60|N|Head of the Broodlord Lashlayer. No exact spot on the wiki. Comes from Broodlord Lashlayer. The wiki lists Broodlord Lashlayer at Halls of Strife, Blackwing Lair.|
T Only One May Rise|QID|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A The Path of the Righteous|QID|8301|PRE|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C The Path of the Righteous|QID|8301|QO|1|L|20384 200|U|20402|M|27.9,61.8|Z|1451; Silithus|LVL|60|N|Silithid Carapace Fragment (200) No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 11727, drops item 20384)|
T The Path of the Righteous|QID|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Anachronos|QID|8303|PRE|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
T Anachronos|QID|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
A Long Forgotten Memories|QID|8305|PRE|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|From Anachronos.|
C Long Forgotten Memories|QID|8305|LVL|60|N|Locate the Crystalline Tear in Silithus and gaze into its depths.|
T Long Forgotten Memories|QID|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|N|To Crystalline Tear.|
A A Pawn on the Eternal Board|QID|8519|PRE|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|N|From Crystalline Tear.|
C A Pawn on the Eternal Board|QID|8519|QO|1|M|29.0,92.1|Z|1451; Silithus|LVL|60|N|The War of the Shifting Sands No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of quest area 8519)|
T A Pawn on the Eternal Board|QID|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
A The Charge of the Dragonflights|QID|8555|PRE|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|From Anachronos.|
T The Charge of the Dragonflights|QID|8555|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
A Azuregos's Magical Ledger|QID|8575|PRE|8555|U|20949|Z|1446; Tanaris|LVL|60|N|Starts from the item Magical Ledger. No coordinates on the wiki; the quest is in Tanaris.|
T Azuregos's Magical Ledger|QID|8575|M|65.3,18.6|Z|1446; Tanaris|LVL|60|N|To Narain Soothfancy.|
A Translating the Ledger|QID|8576|PRE|8575|M|65.3,18.6|Z|1446; Tanaris|LVL|60|N|From Narain Soothfancy.|
T Translating the Ledger|QID|8576|M|65.3,18.6|Z|1446; Tanaris|LVL|60|N|To Narain Soothfancy.|
A Stewvul, Ex-B.F.F.|QID|8577|PRE|8576|M|65.3,18.6|Z|1446; Tanaris|LVL|60|N|From Narain Soothfancy.|
C Stewvul, Ex-B.F.F.|QID|8577|LVL|60|N|Narain Soothfancy wants you to find his ex-best friend forever (BFF), Stewvul, and take back the scrying goggles that Stewvul stole from him.|
T Stewvul, Ex-B.F.F.|QID|8577|M|46.2,86.6|Z|1421; Silverpine Forest|LVL|60|N|To Inconspicuous Crate.|
A Attunement to the Core|QID|7487|M|29.9,31.8|Z|1428; Burning Steppes|N|From Lothos Riftwaker. (location: Blizzard map data for Blackrock Mountain; Lothos Riftwaker's own page has no point)|
A The Molten Core|QID|6822|PRE|6821|M|79.0,74.0|Z|1447; Azshara|LVL|60|N|From Duke Hydraxis. (location: wiki revision 3078386)|
A Scrying Goggles? No Problem!|QID|8578|PRE|8577|M|46.2,86.6|Z|1421; Silverpine Forest|LVL|60|N|From Inconspicuous Crate.|
D Enter Molten Core|M|26.3,24.6|Z|1428; Burning Steppes|N|The entrance to Molten Core (Inside Blackrock Depths, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C Attunement to the Core|QID|7487|QO|1|M|26.3,24.6|Z|1428; Burning Steppes|N|Core Fragment. No exact spot on the wiki. Follow this ledge north around the cavern, passing one island, keeping out of the lava where possible, until the ledge angles up out of the lava and ends. Inside Molten Core; the point is the entrance.|
C The Molten Core|QID|6822|QO|1|M|26.3,24.6|Z|1428; Burning Steppes|T|Molten Giant|LVL|60|N|Molten Giant slain. No exact spot on the wiki. Molten Giants are molten giants found in the Molten Core. Inside Molten Core; the point is the entrance.|
C The Molten Core|QID|6822|QO|2|M|26.3,24.6|Z|1428; Burning Steppes|T|Firelord (mob)|LVL|60|N|Firelord slain. No exact spot on the wiki. Firelords are fire elementals found in Molten Core. Inside Molten Core; the point is the entrance.|
C The Molten Core|QID|6822|QO|3|M|26.3,24.6|Z|1428; Burning Steppes|T|Ancient Core Hound (Molten Core)|LVL|60|N|Ancient Core Hound slain. No exact spot on the wiki. Ancient Core Hounds are found in Molten Core. Inside Molten Core; the point is the entrance.|
C The Molten Core|QID|6822|QO|4|M|26.3,24.6|Z|1428; Burning Steppes|T|Lava Surger|LVL|60|N|Lava Surger slain. No exact spot on the wiki. Lava Surgers are lava elementals found in Molten Core. Inside Molten Core; the point is the entrance.|
C Scrying Goggles? No Problem!|QID|8578|QO|1|M|26.3,24.6|Z|1428; Burning Steppes|LVL|60|N|Narain's Scrying Goggles. Inside Molten Core; the point is the entrance.|
T Attunement to the Core|QID|7487|M|29.9,31.8|Z|1428; Burning Steppes|N|To Lothos Riftwaker. (location: Blizzard map data for Blackrock Mountain; Lothos Riftwaker's own page has no point)|
T The Molten Core|QID|6822|M|79.0,74.0|Z|1447; Azshara|LVL|60|N|To Duke Hydraxis. (location: wiki revision 3078386)|
T Scrying Goggles? No Problem!|QID|8578|M|65.3,18.6|Z|1446; Tanaris|LVL|60|N|To Narain Soothfancy.|
A Agent of Hydraxis|QID|6823|PRE|6822|M|79.0,74.0|Z|1447; Azshara|LVL|60|N|From Duke Hydraxis. (location: wiki revision 3078386)|
C Agent of Hydraxis|QID|6823|QO|1|M|87.8,78.2|Z|1447; Azshara|LVL|60|N|Hydraxian Waterlords ()|
T Agent of Hydraxis|QID|6823|M|79.0,74.0|Z|1447; Azshara|LVL|60|N|To Duke Hydraxis. (location: wiki revision 3078386)|
A Hands of the Enemy|QID|6824|PRE|6823|M|79.0,74.0|Z|1447; Azshara|LVL|60|N|From Duke Hydraxis. (location: wiki revision 3078386)|
D Enter Molten Core again|M|26.3,24.6|Z|1428; Burning Steppes|N|The entrance to Molten Core (Inside Blackrock Depths, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C Hands of the Enemy|QID|6824|QO|1|M|26.3,24.6|Z|1428; Burning Steppes|LVL|60|N|Hand of Shazzrah. No exact spot on the wiki. Comes from Shazzrah. The wiki lists Shazzrah at Molten Core. Inside Molten Core; the point is the entrance.|
C Hands of the Enemy|QID|6824|QO|2|M|26.3,24.6|Z|1428; Burning Steppes|LVL|60|N|Hand of Lucifron. No exact spot on the wiki. Comes from Lucifron. The wiki lists Lucifron at Magmadar Cavern, Molten Core. Inside Molten Core; the point is the entrance.|
C Hands of the Enemy|QID|6824|QO|3|M|26.3,24.6|Z|1428; Burning Steppes|LVL|60|N|Hand of Gehennas. No exact spot on the wiki. Comes from Gehennas. The wiki lists Gehennas at Molten Core. Inside Molten Core; the point is the entrance.|
C Hands of the Enemy|QID|6824|QO|4|M|26.3,24.6|Z|1428; Burning Steppes|LVL|60|N|Hand of Sulfuron. No exact spot on the wiki. Comes from Sulfuron Harbinger. The wiki lists Sulfuron Harbinger at Molten Core. Inside Molten Core; the point is the entrance.|
T Hands of the Enemy|QID|6824|M|79.0,74.0|Z|1447; Azshara|LVL|60|N|To Duke Hydraxis. (location: wiki revision 3078386)|
A A Hero's Reward|QID|7486|PRE|6824|M|79.0,74.0|Z|1447; Azshara|LVL|55|N|From Duke Hydraxis. (location: wiki revision 3078386)|
C A Hero's Reward|QID|7486|LVL|55|N|Claim your reward from Hydraxis' Coffer. No exact spot on the wiki. The coffer is located underwater on the south side of the island. Under the surf at the southern base of this island, you will find a coffer.|
T A Hero's Reward|QID|7486|M|79.2,74.8|Z|1447; Azshara|LVL|55|N|To Hydraxis' Coffer.|
]==] })
R({ id="dungeon:forever:naxxramas", name="Naxxramas", type="Dungeons", folder="Raids", folderOrder=1, instance="Raid", zone=1423, minlevel=60, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A The Dread Citadel - Naxxramas|QID|9121|M|71.8,48.6|Z|1423; Eastern Plaguelands|LVL|60|N|From Archmage Angela Dosantos.|
C The Dread Citadel - Naxxramas|QID|9121|QO|1|L|12363 5|M|50.0,81.6|Z|1449; Un'Goro Crater|LVL|60|N|Arcane Crystal (5)|
C The Dread Citadel - Naxxramas|QID|9121|QO|2|M|26.0,10.8|Z|1423; Eastern Plaguelands|LVL|60|N|Righteous Orb|
C The Dread Citadel - Naxxramas|QID|9121|QO|3|L|20725 2|M|51.4,30.6|Z|1423; Eastern Plaguelands|LVL|60|N|Nexus Crystal (2) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 12337, drops item 12811)|
C The Dread Citadel - Naxxramas|QID|9121|QO|4|M|51.0,51.1|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 60 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of object 324, drops item 12363)|
C The Dread Citadel - Naxxramas|QID|9121|QO|5|M|51.0,51.1|Z|1423; Eastern Plaguelands|LVL|60|N|Argent Dawn (Honored) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of object 324, drops item 12363)|
C The Dread Citadel - Naxxramas|QID|9121|QO|6|M|51.0,51.1|Z|1423; Eastern Plaguelands|LVL|60|N|Arcane Crystal (2) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of object 324, drops item 12363)|
C The Dread Citadel - Naxxramas|QID|9121|QO|7|M|51.0,51.1|Z|1423; Eastern Plaguelands|LVL|60|N|Nexus Crystal No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of object 324, drops item 12363)|
C The Dread Citadel - Naxxramas|QID|9121|QO|8|M|51.0,51.1|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 30 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of object 324, drops item 12363)|
C The Dread Citadel - Naxxramas|QID|9121|QO|9|M|51.0,51.1|Z|1423; Eastern Plaguelands|LVL|60|N|Argent Dawn (Revered) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of object 324, drops item 12363)|
C The Dread Citadel - Naxxramas|QID|9121|QO|10|M|51.0,51.1|Z|1423; Eastern Plaguelands|LVL|60|N|Argent Dawn (Exalted) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of object 324, drops item 12363)|
T The Dread Citadel - Naxxramas|QID|9121|M|71.8,48.6|Z|1423; Eastern Plaguelands|LVL|60|N|To Archmage Angela Dosantos.|
A Echoes of War|QID|9033|PRE|9121|M|71.8,48.6|Z|1423; Eastern Plaguelands|LVL|60|N|From Commander Eligor Dawnbringer.|
A The Fall of Kel'Thuzad|QID|9120|U|22520|Z|1423; Eastern Plaguelands|LVL|60|N|Starts from the item The Phylactery of Kel'Thuzad. (zone only: the wiki's The Phylactery of Kel'Thuzad page names where it drops, with no point)|
A Omarion's Handbook|QID|9233|U|22719|M|82.1,58.4|Z|1423; Eastern Plaguelands|LVL|60|N|Starts from the item Omarion's Handbook. (location: Blizzard map data for Light's Hope Chapel; Master Craftsman Omarion's own page has no point)|
A Icebane Gauntlets|QID|9234|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Icebane Bracers|QID|9235|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Glacial Cloak|QID|9237|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Glacial Wrists|QID|9238|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Glacial Gloves|QID|9239|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Glacial Vest|QID|9240|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Polar Bracers|QID|9241|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Polar Gloves|QID|9242|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Polar Tunic|QID|9243|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Icy Scale Bracers|QID|9244|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Icy Scale Gauntlets|QID|9245|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Icy Scale Breastplate|QID|9246|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Book of Deathstones|QID|66294|U|191613|LVL|60|N|Starts from the item Book of Deathstones: Rune of Fortune. No coordinates on the wiki.|
D Enter Naxxramas|Z|1423; Eastern Plaguelands|N|No exact spot for the entrance on the wiki. The wiki lists it at Plaguewood, Eastern Plaguelands.|
C Echoes of War|QID|9033|QO|1|T|Deathknight Captain|Z|1423; Eastern Plaguelands|LVL|60|N|Deathknight Captain slain (8) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Echoes of War|QID|9033|QO|2|T|Venom Stalker|Z|1423; Eastern Plaguelands|LVL|60|N|Venom Stalker slain (3) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Echoes of War|QID|9033|QO|3|T|Living Monstrosity|Z|1423; Eastern Plaguelands|LVL|60|N|Living Monstrosity slain (5) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Echoes of War|QID|9033|QO|4|T|Stoneskin Gargoyle|Z|1423; Eastern Plaguelands|LVL|60|N|Stoneskin Gargoyle slain (5) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Echoes of War|QID|9033|M|71.8,48.6|Z|1423; Eastern Plaguelands|LVL|60|N|To Commander Eligor Dawnbringer.|
A The Fate of Ramaladni|QID|9229|PRE|9033|M|71.8,48.4|Z|1423; Eastern Plaguelands|LVL|60|N|From Korfax, Champion of the Light.|
C The Fate of Ramaladni|QID|9229|QO|1|Z|1423; Eastern Plaguelands|LVL|60|N|Fate of Ramaladni. No exact spot on the wiki. And so it would be that Ramaladni, the spirit of retribution, would enter Naxxramas to exact vengeance... and never return. Enter Naxxramas and find what became of Ramaladni.|
T The Fate of Ramaladni|QID|9229|M|71.8,48.4|Z|1423; Eastern Plaguelands|LVL|60|N|To Korfax, Champion of the Light.|
A Ramaladni's Icy Grasp|QID|9230|PRE|9229|M|71.8,48.4|Z|1423; Eastern Plaguelands|LVL|60|N|From Korfax, Champion of the Light.|
C Ramaladni's Icy Grasp|QID|9230|QO|1|M|50.0,26.0|Z|1446; Tanaris|LVL|60|N|Arcanite Bar|
C Ramaladni's Icy Grasp|QID|9230|QO|2|M|50.0,81.6|Z|1449; Un'Goro Crater|LVL|60|N|Blue Sapphire|
C Ramaladni's Icy Grasp|QID|9230|QO|3|M|68.2,38.5|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune. No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8532, drops item 12361)|
A The Only Song I Know...|QID|9232|PRE|9033|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
C The Only Song I Know...|QID|9232|QO|1|L|22682 2|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (2). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C The Only Song I Know...|QID|9232|QO|2|L|7080 2|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (2) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C The Only Song I Know...|QID|9232|QO|3|L|12361 2|M|50.0,81.6|Z|1449; Un'Goro Crater|LVL|60|N|Blue Sapphire (2)|
C The Only Song I Know...|QID|9232|QO|4|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 30 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Gauntlets|QID|9234|QO|1|L|22682 5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (5). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Gauntlets|QID|9234|QO|2|L|12359 12|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Thorium Bar (12) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Gauntlets|QID|9234|QO|3|L|12360 2|M|50.0,26.0|Z|1446; Tanaris|LVL|60|N|Arcanite Bar (2)|
C Icebane Gauntlets|QID|9234|QO|4|L|7080 2|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (2) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Gauntlets|QID|9234|QO|5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 200 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Bracers|QID|9235|QO|1|L|22682 4|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (4). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Bracers|QID|9235|QO|2|L|12359 12|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Thorium Bar (12) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Bracers|QID|9235|QO|3|L|12360 2|M|50.0,26.0|Z|1446; Tanaris|LVL|60|N|Arcanite Bar (2)|
C Icebane Bracers|QID|9235|QO|4|L|7080 2|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (2) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Bracers|QID|9235|QO|5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 200 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
A Icebane Breastplate|QID|9236|PRE|9033|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
C Icebane Breastplate|QID|9236|QO|1|L|22682 8|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (8). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Breastplate|QID|9236|QO|2|L|12359 16|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Thorium Bar (16) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Breastplate|QID|9236|QO|3|L|12360 2|M|50.0,26.0|Z|1446; Tanaris|LVL|60|N|Arcanite Bar (2)|
C Icebane Breastplate|QID|9236|QO|4|L|7080 4|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (4) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Breastplate|QID|9236|QO|5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Argent Dawn (Exalted) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Breastplate|QID|9236|QO|6|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 300 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Cloak|QID|9237|QO|1|L|22682 5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (5). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Cloak|QID|9237|QO|2|L|14048 4|Z|1446; Tanaris|LVL|60|N|Bolt of Runecloth (4) No coordinates on the wiki; the quest is in Tanaris.|
C Glacial Cloak|QID|9237|QO|3|L|7080 2|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (2) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Cloak|QID|9237|QO|4|L|14227 4|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Ironweb Spider Silk (4) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Cloak|QID|9237|QO|5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Argent Dawn (Exalted) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Cloak|QID|9237|QO|6|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 200 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Wrists|QID|9238|QO|1|L|22682 4|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (4). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Wrists|QID|9238|QO|2|L|14048 2|Z|1446; Tanaris|LVL|60|N|Bolt of Runecloth (2) No coordinates on the wiki; the quest is in Tanaris.|
C Glacial Wrists|QID|9238|QO|3|L|7080 2|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (2) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Wrists|QID|9238|QO|4|L|14227 2|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Ironweb Spider Silk (2) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Wrists|QID|9238|QO|5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 200 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Gloves|QID|9239|QO|1|L|7080 4|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (4) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Gloves|QID|9239|QO|2|L|14048 4|Z|1446; Tanaris|LVL|60|N|Bolt of Runecloth (4) No coordinates on the wiki; the quest is in Tanaris.|
C Glacial Gloves|QID|9239|QO|3|L|14227 2|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Ironweb Spider Silk (2) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Gloves|QID|9239|QO|4|L|22682 5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (5). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Gloves|QID|9239|QO|5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 200 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Vest|QID|9240|QO|1|L|22682 8|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (8). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Vest|QID|9240|QO|2|L|14048 8|Z|1446; Tanaris|LVL|60|N|Bolt of Runecloth (8) No coordinates on the wiki; the quest is in Tanaris.|
C Glacial Vest|QID|9240|QO|3|L|7080 6|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (6) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Vest|QID|9240|QO|4|L|14227 4|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Ironweb Spider Silk (4) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Vest|QID|9240|QO|5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Argent Dawn (Exalted) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Vest|QID|9240|QO|6|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 300 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Bracers|QID|9241|QO|1|L|22682 4|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (4). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Bracers|QID|9241|QO|2|L|12810 12|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Enchanted Leather (12) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Bracers|QID|9241|QO|3|L|7080 3|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (3) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Bracers|QID|9241|QO|4|L|15407 3|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Cured Rugged Hide (3) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Bracers|QID|9241|QO|5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 200 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Gloves|QID|9242|QO|1|L|22682 5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (5). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Gloves|QID|9242|QO|2|L|12810 12|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Enchanted Leather (12) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Gloves|QID|9242|QO|3|L|7080 3|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (3) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Gloves|QID|9242|QO|4|L|15407 3|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Cured Rugged Hide (3) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Gloves|QID|9242|QO|5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 200 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Tunic|QID|9243|QO|1|L|22682 8|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (8). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Tunic|QID|9243|QO|2|L|12810 16|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Enchanted Leather (16) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Tunic|QID|9243|QO|3|L|7080 5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (5) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Tunic|QID|9243|QO|4|L|15407 5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Cured Rugged Hide (5) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Tunic|QID|9243|QO|5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Argent Dawn (Exalted) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Tunic|QID|9243|QO|6|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 300 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Bracers|QID|9244|QO|1|L|22682 4|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (4). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Bracers|QID|9244|QO|2|L|15408 16|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Heavy Scorpid Scale (16) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Bracers|QID|9244|QO|3|L|7080 5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (5) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Bracers|QID|9244|QO|4|L|15407 3|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Cured Rugged Hide (3) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Bracers|QID|9244|QO|5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Required Money: 200 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Gauntlets|QID|9245|QO|1|L|22682 5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (5). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Gauntlets|QID|9245|QO|2|L|15408 16|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Heavy Scorpid Scale (16) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Gauntlets|QID|9245|QO|3|L|7080 5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (5) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Gauntlets|QID|9245|QO|4|L|15407 3|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Cured Rugged Hide (3) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Gauntlets|QID|9245|QO|5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Required Money: 200 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Breastplate|QID|9246|QO|1|L|22682 8|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (8). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Breastplate|QID|9246|QO|2|L|15408 24|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Heavy Scorpid Scale (24) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Breastplate|QID|9246|QO|3|L|7080 7|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (7) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Breastplate|QID|9246|QO|4|L|15407 5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Cured Rugged Hide (5) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Breastplate|QID|9246|QO|5|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Argent Dawn (Exalted) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Breastplate|QID|9246|QO|6|M|53.9,67.9|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 300 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
T Book of Deathstones|QID|66294|Z|1423; Eastern Plaguelands|LVL|60|N|To Archmage Tarsis Kir-Moldir. No exact spot on the wiki. Take the Book of Deathstones to Archmage Tarsis Kir-Moldir in Naxxramas.|
T The Fall of Kel'Thuzad|QID|9120|M|71.7,48.6|Z|1423; Eastern Plaguelands|LVL|60|N|To Father Inigo Montoy. (location: Blizzard map data for Light's Hope Chapel; Inigo Montoy's own page has no point) (location: server spawn data and community quest database agree)|
T Omarion's Handbook|QID|9233|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Icebane Gauntlets|QID|9234|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Icebane Bracers|QID|9235|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Glacial Cloak|QID|9237|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Glacial Wrists|QID|9238|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Glacial Gloves|QID|9239|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Glacial Vest|QID|9240|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Polar Bracers|QID|9241|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Polar Gloves|QID|9242|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Polar Tunic|QID|9243|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Icy Scale Bracers|QID|9244|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Icy Scale Gauntlets|QID|9245|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Icy Scale Breastplate|QID|9246|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Ramaladni's Icy Grasp|QID|9230|M|71.8,48.4|Z|1423; Eastern Plaguelands|LVL|60|N|To Korfax, Champion of the Light.|
T The Only Song I Know...|QID|9232|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Icebane Breastplate|QID|9236|M|71.2,49.8|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
]==] })
R({ id="dungeon:forever:onyxia-s-lair:Alliance", name="Onyxia's Lair (Alliance)", type="Dungeons", folder="Raids", folderOrder=1, instance="Raid", zone=1445, faction="Alliance", minlevel=60, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Victory for the Alliance|QID|7495|U|18423|Z|1445; Dustwallow Marsh|FACTION|Alliance|LVL|60|N|Starts from the item Head of Onyxia (Classic). No exact spot on the wiki. Comes from Onyxia. The wiki lists Onyxia at Onyxia's Lair, Dustwallow Marsh.|
D Enter Onyxia's Lair|M|52.9,77.7|Z|1445; Dustwallow Marsh|N|The entrance to Onyxia's Lair (Wyrmbog, Dustwallow Marsh). (location: Blizzard Map table, where a ghost returns to the instance)|
T Victory for the Alliance|QID|7495|M|34.7,21.6|Z|1429; Elwynn Forest|FACTION|Alliance|LVL|60|N|To King Varian Wrynn. No exact spot on the wiki. Take the Head of Onyxia to King Varian Wrynn in Stormwind. (location: cmangos/classic-db spawn of npc 1748)|
A Celebrating Good Times|QID|7496|PRE|7495|M|34.7,21.6|Z|1429; Elwynn Forest|FACTION|Alliance|LVL|60|N|From King Varian Wrynn. No coordinates on the wiki; the quest is in Elwynn Forest. (location: cmangos/classic-db spawn of npc 1748)|
T Celebrating Good Times|QID|7496|M|67.6,85.0|Z|1453; Stormwind City|FACTION|Alliance|LVL|60|N|To Major Mattingly.|
]==] })
R({ id="dungeon:forever:onyxia-s-lair:Horde", name="Onyxia's Lair (Horde)", type="Dungeons", folder="Raids", folderOrder=1, instance="Raid", zone=1445, faction="Horde", minlevel=60, maxlevel=60, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Victory for the Horde|QID|7490|U|18422|Z|1445; Dustwallow Marsh|FACTION|Horde|LVL|60|N|Starts from the item Head of Onyxia (Classic). No exact spot on the wiki. Comes from Onyxia. The wiki lists Onyxia at Onyxia's Lair, Dustwallow Marsh.|
D Enter Onyxia's Lair|M|52.9,77.7|Z|1445; Dustwallow Marsh|N|The entrance to Onyxia's Lair (Wyrmbog, Dustwallow Marsh). (location: Blizzard Map table, where a ghost returns to the instance)|
T Victory for the Horde|QID|7490|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|60|N|To Thrall. No exact spot on the wiki. Take the Head of Onyxia to Thrall in Orgrimmar. (location: cmangos/classic-db spawn of npc 4949)|
A For All To See|QID|7491|PRE|7490|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|60|N|From Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/classic-db spawn of npc 4949)|
T For All To See|QID|7491|M|51.7,75.5|Z|1454; Orgrimmar|FACTION|Horde|LVL|60|N|To Overlord Runthak. (location: wiki revision 2923215) (location: server spawn data and community quest database agree)|
]==] })
R({ id="dungeon:forever:ruins-of-ahn-qiraj", name="Ruins of Ahn'Qiraj", type="Dungeons", folder="Raids", folderOrder=1, instance="Raid", zone=1451, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Signet of Unyielding Strength|QID|8556|M|50.1,35.9|Z|1451; Silithus|C|Warrior|N|From Windcaller Yessendra. (location: the wiki's Cenarion Hold page; Windcaller Yessendra's own page has no point)|
A Drape of Unyielding Strength|QID|8557|M|50.1,35.9|Z|1451; Silithus|C|Warrior|N|From Keyl Swiftclaw. (point: the wiki's Cenarion Hold page)|
A Sickle of Unyielding Strength|QID|8558|M|50.1,35.9|Z|1451; Silithus|C|Warrior|N|From Warden Haro. (location: the wiki's Cenarion Hold page; Warden Haro's own page has no point)|
A Shroud of Infinite Wisdom|QID|8689|M|50.1,35.9|Z|1451; Silithus|C|Priest|N|From Keyl Swiftclaw. (point: the wiki's Cenarion Hold page)|
A Cloak of the Gathering Storm|QID|8690|M|50.1,35.9|Z|1451; Silithus|C|Shaman|N|From Keyl Swiftclaw. (point: the wiki's Cenarion Hold page)|
A Drape of Vaulted Secrets|QID|8691|M|50.1,35.9|Z|1451; Silithus|C|Mage|N|From Keyl Swiftclaw. (point: the wiki's Cenarion Hold page)|
A Cloak of Unending Life|QID|8692|M|50.1,35.9|Z|1451; Silithus|C|Druid|N|From Keyl Swiftclaw. (point: the wiki's Cenarion Hold page)|
A Cloak of Veiled Shadows|QID|8693|M|50.1,35.9|Z|1451; Silithus|C|Rogue|N|From Keyl Swiftclaw. (point: the wiki's Cenarion Hold page)|
A Shroud of Unspoken Names|QID|8694|M|50.1,35.9|Z|1451; Silithus|C|Warlock|N|From Keyl Swiftclaw. (point: the wiki's Cenarion Hold page)|
A Cape of Eternal Justice|QID|8695|M|50.1,35.9|Z|1451; Silithus|C|Paladin|N|From Keyl Swiftclaw. (point: the wiki's Cenarion Hold page)|
A Cloak of the Unseen Path|QID|8696|M|50.1,35.9|Z|1451; Silithus|C|Hunter|N|From Keyl Swiftclaw. (point: the wiki's Cenarion Hold page)|
A Ring of Infinite Wisdom|QID|8697|M|50.1,35.9|Z|1451; Silithus|C|Priest|N|From Windcaller Yessendra. (location: the wiki's Cenarion Hold page; Windcaller Yessendra's own page has no point)|
A Ring of the Gathering Storm|QID|8698|M|50.1,35.9|Z|1451; Silithus|C|Shaman|N|From Windcaller Yessendra. (location: the wiki's Cenarion Hold page; Windcaller Yessendra's own page has no point)|
A Band of Vaulted Secrets|QID|8699|M|50.1,35.9|Z|1451; Silithus|C|Mage|N|From Windcaller Yessendra. (location: the wiki's Cenarion Hold page; Windcaller Yessendra's own page has no point)|
A Band of Unending Life|QID|8700|M|50.1,35.9|Z|1451; Silithus|C|Druid|N|From Windcaller Yessendra. (location: the wiki's Cenarion Hold page; Windcaller Yessendra's own page has no point)|
A Band of Veiled Shadows|QID|8701|M|50.1,35.9|Z|1451; Silithus|C|Rogue|N|From Windcaller Yessendra. (location: the wiki's Cenarion Hold page; Windcaller Yessendra's own page has no point)|
A Ring of Unspoken Names|QID|8702|M|50.1,35.9|Z|1451; Silithus|C|Warlock|N|From Windcaller Yessendra. (location: the wiki's Cenarion Hold page; Windcaller Yessendra's own page has no point)|
A Ring of Eternal Justice|QID|8703|M|50.1,35.9|Z|1451; Silithus|C|Paladin|N|From Windcaller Yessendra. (location: the wiki's Cenarion Hold page; Windcaller Yessendra's own page has no point)|
A Signet of the Unseen Path|QID|8704|M|50.1,35.9|Z|1451; Silithus|C|Hunter|N|From Windcaller Yessendra. (location: the wiki's Cenarion Hold page; Windcaller Yessendra's own page has no point)|
A Gavel of Infinite Wisdom|QID|8705|M|50.1,35.9|Z|1451; Silithus|C|Priest|N|From Warden Haro. (location: the wiki's Cenarion Hold page; Warden Haro's own page has no point)|
A Hammer of the Gathering Storm|QID|8706|M|50.1,35.9|Z|1451; Silithus|C|Shaman|N|From Warden Haro. (location: the wiki's Cenarion Hold page; Warden Haro's own page has no point)|
A Blade of Vaulted Secrets|QID|8707|M|50.1,35.9|Z|1451; Silithus|C|Mage|N|From Warden Haro. (location: the wiki's Cenarion Hold page; Warden Haro's own page has no point)|
A Mace of Unending Life|QID|8708|M|50.1,35.9|Z|1451; Silithus|C|Druid|N|From Warden Haro. (location: the wiki's Cenarion Hold page; Warden Haro's own page has no point)|
A Dagger of Veiled Shadows|QID|8709|M|50.1,35.9|Z|1451; Silithus|C|Rogue|N|From Warden Haro. (location: the wiki's Cenarion Hold page; Warden Haro's own page has no point)|
A Kris of Unspoken Names|QID|8710|M|50.1,35.9|Z|1451; Silithus|C|Warlock|N|From Warden Haro. (location: the wiki's Cenarion Hold page; Warden Haro's own page has no point)|
A Blade of Eternal Justice|QID|8711|M|50.1,35.9|Z|1451; Silithus|C|Paladin|N|From Warden Haro. (location: the wiki's Cenarion Hold page; Warden Haro's own page has no point)|
A Scythe of the Unseen Path|QID|8712|M|50.1,35.9|Z|1451; Silithus|C|Hunter|N|From Warden Haro. (location: the wiki's Cenarion Hold page; Warden Haro's own page has no point)|
A The Fall of Ossirian|QID|8791|U|21220|Z|1451; Silithus|N|Starts from the item Head of Ossirian the Unscarred. No exact spot on the wiki. Comes from Ossirian the Unscarred. The wiki lists Ossirian the Unscarred at Ruins of Ahn'Qiraj.|
D Enter Ruins of Ahn'Qiraj|M|29.0,92.8|Z|1451; Silithus|N|The entrance to Ruins of Ahn'Qiraj (Ahn'Qiraj: The Fallen Kingdom). (location: Blizzard Map table, where a ghost returns to the instance)|
C Signet of Unyielding Strength|QID|8556|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Warrior|N|Qiraji Magisterial Ring. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Signet of Unyielding Strength|QID|8556|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20868 2|C|Warrior|N|Lambent Idol (2). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Signet of Unyielding Strength|QID|8556|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20861 5|C|Warrior|N|Bronze Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Signet of Unyielding Strength|QID|8556|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20865 5|C|Warrior|N|Ivory Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Signet of Unyielding Strength|QID|8556|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Warrior|N|Cenarion Circle (Honored). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Drape of Unyielding Strength|QID|8557|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Warrior|N|Qiraji Martial Drape. No exact spot on the wiki. Comes from Kurinnaxx. Kurinnaxx, a large sand reaver, is the first boss found in the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Drape of Unyielding Strength|QID|8557|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20867 2|C|Warrior|N|Onyx Idol (2). No exact spot on the wiki. Comes from Scarab Coffer. Scarab Coffers are located in throughout the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Drape of Unyielding Strength|QID|8557|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20860 5|C|Warrior|N|Silver Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Drape of Unyielding Strength|QID|8557|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20864 5|C|Warrior|N|Bone Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Drape of Unyielding Strength|QID|8557|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Warrior|N|Cenarion Circle (Revered). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Sickle of Unyielding Strength|QID|8558|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Warrior|N|Qiraji Spiked Hilt. No exact spot on the wiki. Comes from Buru the Gorger. The wiki lists Buru the Gorger at Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Sickle of Unyielding Strength|QID|8558|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20873 2|C|Warrior|N|Alabaster Idol (2). No exact spot on the wiki. Comes from Scarab Coffer. Scarab Coffers are located in throughout the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Sickle of Unyielding Strength|QID|8558|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20862 5|C|Warrior|N|Crystal Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Sickle of Unyielding Strength|QID|8558|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20858 5|C|Warrior|N|Stone Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Sickle of Unyielding Strength|QID|8558|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Warrior|N|Cenarion Circle (Exalted). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Shroud of Infinite Wisdom|QID|8689|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Priest|N|Qiraji Martial Drape. No exact spot on the wiki. Comes from Kurinnaxx. Kurinnaxx, a large sand reaver, is the first boss found in the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Shroud of Infinite Wisdom|QID|8689|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20870 2|C|Priest|N|Jasper Idol (2). No exact spot on the wiki. Comes from Scarab Coffer. Scarab Coffers are located in throughout the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Shroud of Infinite Wisdom|QID|8689|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20859 5|C|Priest|N|Gold Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Shroud of Infinite Wisdom|QID|8689|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20863 5|C|Priest|N|Clay Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Shroud of Infinite Wisdom|QID|8689|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Priest|N|Cenarion Circle (Revered). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of the Gathering Storm|QID|8690|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Shaman|N|Qiraji Regal Drape. No exact spot on the wiki. Comes from Kurinnaxx. Kurinnaxx, a large sand reaver, is the first boss found in the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of the Gathering Storm|QID|8690|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20871 2|C|Shaman|N|Obsidian Idol (2). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of the Gathering Storm|QID|8690|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20859 5|C|Shaman|N|Gold Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of the Gathering Storm|QID|8690|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20863 5|C|Shaman|N|Clay Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of the Gathering Storm|QID|8690|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Shaman|N|Cenarion Circle (Revered). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Drape of Vaulted Secrets|QID|8691|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Mage|N|Qiraji Martial Drape. No exact spot on the wiki. Comes from Kurinnaxx. Kurinnaxx, a large sand reaver, is the first boss found in the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Drape of Vaulted Secrets|QID|8691|QO|2|M|29.0,92.8|Z|1451; Silithus|C|Mage|N|Alabaster Idol x2. No exact spot on the wiki. Comes from Scarab Coffer. Scarab Coffers are located in throughout the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Drape of Vaulted Secrets|QID|8691|QO|3|M|29.0,92.8|Z|1451; Silithus|C|Mage|N|Stone Scarab x5. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Drape of Vaulted Secrets|QID|8691|QO|4|M|29.0,92.8|Z|1451; Silithus|C|Mage|N|Crystal Scarab x5. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Drape of Vaulted Secrets|QID|8691|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Mage|N|Cenarion Circle (Revered). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of Unending Life|QID|8692|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Druid|N|Qiraji Regal Drape. No exact spot on the wiki. Comes from Kurinnaxx. Kurinnaxx, a large sand reaver, is the first boss found in the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of Unending Life|QID|8692|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20872 2|C|Druid|N|Vermillion Idol (2). No exact spot on the wiki. Comes from Scarab Coffer. Scarab Coffers are located in throughout the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of Unending Life|QID|8692|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20860 5|C|Druid|N|Silver Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of Unending Life|QID|8692|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20864 5|C|Druid|N|Bone Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of Unending Life|QID|8692|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Druid|N|Cenarion Circle (Revered). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of Veiled Shadows|QID|8693|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Rogue|N|Qiraji Martial Drape. No exact spot on the wiki. Comes from Kurinnaxx. Kurinnaxx, a large sand reaver, is the first boss found in the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of Veiled Shadows|QID|8693|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20866 2|C|Rogue|N|Azure Idol (2). No exact spot on the wiki. Comes from Scarab Coffer. Scarab Coffers are located in throughout the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of Veiled Shadows|QID|8693|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20861 5|C|Rogue|N|Bronze Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of Veiled Shadows|QID|8693|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20865 5|C|Rogue|N|Ivory Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of Veiled Shadows|QID|8693|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Rogue|N|Cenarion Circle (Revered). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Shroud of Unspoken Names|QID|8694|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Warlock|N|Qiraji Regal Drape. No exact spot on the wiki. Comes from Kurinnaxx. Kurinnaxx, a large sand reaver, is the first boss found in the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Shroud of Unspoken Names|QID|8694|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20869 2|C|Warlock|N|Amber Idol (2). No exact spot on the wiki. Comes from Scarab Coffer. Scarab Coffers are located in throughout the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Shroud of Unspoken Names|QID|8694|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20865 5|C|Warlock|N|Ivory Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Shroud of Unspoken Names|QID|8694|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20861 5|C|Warlock|N|Bronze Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Shroud of Unspoken Names|QID|8694|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Warlock|N|Cenarion Circle (Revered). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cape of Eternal Justice|QID|8695|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Paladin|N|Qiraji Regal Drape. No exact spot on the wiki. Comes from Kurinnaxx. Kurinnaxx, a large sand reaver, is the first boss found in the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cape of Eternal Justice|QID|8695|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20871 2|C|Paladin|N|Obsidian Idol (2). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cape of Eternal Justice|QID|8695|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20859 5|C|Paladin|N|Gold Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cape of Eternal Justice|QID|8695|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20863 5|C|Paladin|N|Clay Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cape of Eternal Justice|QID|8695|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Paladin|N|Cenarion Circle (Revered). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of the Unseen Path|QID|8696|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Hunter|N|Qiraji Regal Drape. No exact spot on the wiki. Comes from Kurinnaxx. Kurinnaxx, a large sand reaver, is the first boss found in the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of the Unseen Path|QID|8696|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20868 2|C|Hunter|N|Lambent Idol (2). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of the Unseen Path|QID|8696|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20858 5|C|Hunter|N|Stone Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of the Unseen Path|QID|8696|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20862 5|C|Hunter|N|Crystal Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Cloak of the Unseen Path|QID|8696|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Hunter|N|Cenarion Circle. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of Infinite Wisdom|QID|8697|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Priest|N|Qiraji Ceremonial Ring. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of Infinite Wisdom|QID|8697|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20871 2|C|Priest|N|Obsidian Idol (2). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of Infinite Wisdom|QID|8697|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20860 5|C|Priest|N|Silver Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of Infinite Wisdom|QID|8697|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20864 5|C|Priest|N|Bone Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of Infinite Wisdom|QID|8697|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Priest|N|Cenarion Circle (Honored). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of the Gathering Storm|QID|8698|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Shaman|N|Qiraji Magisterial Ring. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of the Gathering Storm|QID|8698|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20872 2|C|Shaman|N|Vermillion Idol (2). No exact spot on the wiki. Comes from Scarab Coffer. Scarab Coffers are located in throughout the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of the Gathering Storm|QID|8698|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20860 5|C|Shaman|N|Silver Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of the Gathering Storm|QID|8698|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20864 5|C|Shaman|N|Bone Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of the Gathering Storm|QID|8698|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Shaman|N|Cenarion Circle (Honored). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Band of Vaulted Secrets|QID|8699|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Mage|N|Qiraji Magisterial Ring. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Band of Vaulted Secrets|QID|8699|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20866 2|C|Mage|N|Azure Idol (2). No exact spot on the wiki. Comes from Scarab Coffer. Scarab Coffers are located in throughout the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Band of Vaulted Secrets|QID|8699|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20859 5|C|Mage|N|Gold Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Band of Vaulted Secrets|QID|8699|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20863 5|C|Mage|N|Clay Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Band of Vaulted Secrets|QID|8699|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Mage|N|Cenarion Circle (Honored). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Band of Veiled Shadows|QID|8701|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Rogue|N|Qiraji Ceremonial Ring. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Band of Veiled Shadows|QID|8701|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20867 2|C|Rogue|N|Onyx Idol (2). No exact spot on the wiki. Comes from Scarab Coffer. Scarab Coffers are located in throughout the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Band of Veiled Shadows|QID|8701|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20858 5|C|Rogue|N|Stone Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Band of Veiled Shadows|QID|8701|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20862 5|C|Rogue|N|Crystal Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Band of Veiled Shadows|QID|8701|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Rogue|N|Cenarion Circle (Honored). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of Unspoken Names|QID|8702|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Warlock|N|Qiraji Ceremonial Ring. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of Unspoken Names|QID|8702|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20870 2|C|Warlock|N|Jasper Idol (2). No exact spot on the wiki. Comes from Scarab Coffer. Scarab Coffers are located in throughout the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of Unspoken Names|QID|8702|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20858 5|C|Warlock|N|Stone Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of Unspoken Names|QID|8702|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20862 5|C|Warlock|N|Crystal Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of Unspoken Names|QID|8702|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Warlock|N|Cenarion Circle (Honored). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of Eternal Justice|QID|8703|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Paladin|N|Qiraji Magisterial Ring. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of Eternal Justice|QID|8703|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20872 2|C|Paladin|N|Vermillion Idol (2). No exact spot on the wiki. Comes from Scarab Coffer. Scarab Coffers are located in throughout the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of Eternal Justice|QID|8703|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20860 5|C|Paladin|N|Silver Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of Eternal Justice|QID|8703|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20864 5|C|Paladin|N|Bone Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Ring of Eternal Justice|QID|8703|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Paladin|N|Cenarion Circle (Honored). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Signet of the Unseen Path|QID|8704|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Hunter|N|Qiraji Ceremonial Ring. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Signet of the Unseen Path|QID|8704|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20869 2|C|Hunter|N|Amber Idol (2). No exact spot on the wiki. Comes from Scarab Coffer. Scarab Coffers are located in throughout the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Signet of the Unseen Path|QID|8704|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20859 5|C|Hunter|N|Gold Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Signet of the Unseen Path|QID|8704|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20863 5|C|Hunter|N|Clay Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Signet of the Unseen Path|QID|8704|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Hunter|N|Cenarion Circle (Honored). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Gavel of Infinite Wisdom|QID|8705|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Priest|N|Qiraji Ornate Hilt. No exact spot on the wiki. Comes from Buru the Gorger. The wiki lists Buru the Gorger at Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Gavel of Infinite Wisdom|QID|8705|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20868 2|C|Priest|N|Lambent Idol (2). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Gavel of Infinite Wisdom|QID|8705|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20861 5|C|Priest|N|Bronze Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Gavel of Infinite Wisdom|QID|8705|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20865 5|C|Priest|N|Ivory Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Gavel of Infinite Wisdom|QID|8705|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Priest|N|Cenarion Circle (Exalted). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Hammer of the Gathering Storm|QID|8706|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Shaman|N|Qiraji Spiked Hilt. No exact spot on the wiki. Comes from Buru the Gorger. The wiki lists Buru the Gorger at Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Hammer of the Gathering Storm|QID|8706|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20869 2|C|Shaman|N|Amber Idol (2). No exact spot on the wiki. Comes from Scarab Coffer. Scarab Coffers are located in throughout the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Hammer of the Gathering Storm|QID|8706|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20865 5|C|Shaman|N|Ivory Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Hammer of the Gathering Storm|QID|8706|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20861 5|C|Shaman|N|Bronze Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Hammer of the Gathering Storm|QID|8706|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Shaman|N|Cenarion Circle (Exalted). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Blade of Vaulted Secrets|QID|8707|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Mage|N|Qiraji Ornate Hilt. No exact spot on the wiki. Comes from Buru the Gorger. The wiki lists Buru the Gorger at Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Blade of Vaulted Secrets|QID|8707|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20871 2|C|Mage|N|Obsidian Idol (2). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Blade of Vaulted Secrets|QID|8707|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20860 5|C|Mage|N|Silver Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Blade of Vaulted Secrets|QID|8707|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20864 5|C|Mage|N|Bone Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Blade of Vaulted Secrets|QID|8707|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Mage|N|Cenarion Circle (Exalted). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Mace of Unending Life|QID|8708|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Druid|N|Qiraji Ornate Hilt. No exact spot on the wiki. Comes from Buru the Gorger. The wiki lists Buru the Gorger at Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Mace of Unending Life|QID|8708|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20870 2|C|Druid|N|Jasper Idol (2). No exact spot on the wiki. Comes from Scarab Coffer. Scarab Coffers are located in throughout the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Mace of Unending Life|QID|8708|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20862 5|C|Druid|N|Crystal Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Mace of Unending Life|QID|8708|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20858 5|C|Druid|N|Stone Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Mace of Unending Life|QID|8708|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Druid|N|Cenarion Circle (Exalted). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Dagger of Veiled Shadows|QID|8709|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Rogue|N|Qiraji Spiked Hilt. No exact spot on the wiki. Comes from Buru the Gorger. The wiki lists Buru the Gorger at Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Dagger of Veiled Shadows|QID|8709|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20872 2|C|Rogue|N|Vermillion Idol (2). No exact spot on the wiki. Comes from Scarab Coffer. Scarab Coffers are located in throughout the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Dagger of Veiled Shadows|QID|8709|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20859 5|C|Rogue|N|Gold Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Dagger of Veiled Shadows|QID|8709|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20863 5|C|Rogue|N|Clay Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Dagger of Veiled Shadows|QID|8709|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Rogue|N|Cenarion Circle (Exalted). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Kris of Unspoken Names|QID|8710|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Warlock|N|Qiraji Ornate Hilt. No exact spot on the wiki. Comes from Buru the Gorger. The wiki lists Buru the Gorger at Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Kris of Unspoken Names|QID|8710|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20867 2|C|Warlock|N|Onyx Idol (2). No exact spot on the wiki. Comes from Scarab Coffer. Scarab Coffers are located in throughout the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Kris of Unspoken Names|QID|8710|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20859 5|C|Warlock|N|Gold Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Kris of Unspoken Names|QID|8710|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20863 5|C|Warlock|N|Clay Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Kris of Unspoken Names|QID|8710|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Warlock|N|Cenarion Circle (Exalted). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Blade of Eternal Justice|QID|8711|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Paladin|N|Qiraji Spiked Hilt. No exact spot on the wiki. Comes from Buru the Gorger. The wiki lists Buru the Gorger at Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Blade of Eternal Justice|QID|8711|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20869 2|C|Paladin|N|Amber Idol (2). No exact spot on the wiki. Comes from Scarab Coffer. Scarab Coffers are located in throughout the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Blade of Eternal Justice|QID|8711|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20861 5|C|Paladin|N|Bronze Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Blade of Eternal Justice|QID|8711|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20865 5|C|Paladin|N|Ivory Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Blade of Eternal Justice|QID|8711|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Paladin|N|Cenarion Circle (Exalted). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Scythe of the Unseen Path|QID|8712|QO|1|M|29.0,92.8|Z|1451; Silithus|C|Hunter|N|Qiraji Spiked Hilt. No exact spot on the wiki. Comes from Buru the Gorger. The wiki lists Buru the Gorger at Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Scythe of the Unseen Path|QID|8712|QO|2|M|29.0,92.8|Z|1451; Silithus|L|20866 2|C|Hunter|N|Azure Idol (2). No exact spot on the wiki. Comes from Scarab Coffer. Scarab Coffers are located in throughout the Ruins of Ahn'Qiraj. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Scythe of the Unseen Path|QID|8712|QO|3|M|29.0,92.8|Z|1451; Silithus|L|20860 5|C|Hunter|N|Silver Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Scythe of the Unseen Path|QID|8712|QO|4|M|29.0,92.8|Z|1451; Silithus|L|20864 5|C|Hunter|N|Bone Scarab (5). Inside Ruins of Ahn'Qiraj; the point is the entrance.|
C Scythe of the Unseen Path|QID|8712|QO|5|M|29.0,92.8|Z|1451; Silithus|C|Hunter|N|Cenarion Circle. Inside Ruins of Ahn'Qiraj; the point is the entrance.|
T Signet of Unyielding Strength|QID|8556|M|50.1,35.9|Z|1451; Silithus|C|Warrior|N|To Windcaller Yessendra. (location: the wiki's Cenarion Hold page; Windcaller Yessendra's own page has no point)|
T Drape of Unyielding Strength|QID|8557|M|50.1,35.9|Z|1451; Silithus|C|Warrior|N|To Keyl Swiftclaw. (point: the wiki's Cenarion Hold page)|
T Sickle of Unyielding Strength|QID|8558|M|50.1,35.9|Z|1451; Silithus|C|Warrior|N|To Warden Haro. (location: the wiki's Cenarion Hold page; Warden Haro's own page has no point)|
T Shroud of Infinite Wisdom|QID|8689|M|50.1,35.9|Z|1451; Silithus|C|Priest|N|To Keyl Swiftclaw. (point: the wiki's Cenarion Hold page)|
T Cloak of the Gathering Storm|QID|8690|M|50.1,35.9|Z|1451; Silithus|C|Shaman|N|To Keyl Swiftclaw. (point: the wiki's Cenarion Hold page)|
T Drape of Vaulted Secrets|QID|8691|M|50.1,35.9|Z|1451; Silithus|C|Mage|N|To Keyl Swiftclaw. (point: the wiki's Cenarion Hold page)|
T Cloak of Unending Life|QID|8692|M|50.1,35.9|Z|1451; Silithus|C|Druid|N|To Keyl Swiftclaw. (point: the wiki's Cenarion Hold page)|
T Cloak of Veiled Shadows|QID|8693|M|50.1,35.9|Z|1451; Silithus|C|Rogue|N|To Keyl Swiftclaw. (point: the wiki's Cenarion Hold page)|
T Shroud of Unspoken Names|QID|8694|M|50.1,35.9|Z|1451; Silithus|C|Warlock|N|To Keyl Swiftclaw. (point: the wiki's Cenarion Hold page)|
T Cape of Eternal Justice|QID|8695|M|50.1,35.9|Z|1451; Silithus|C|Paladin|N|To Keyl Swiftclaw. (point: the wiki's Cenarion Hold page)|
T Cloak of the Unseen Path|QID|8696|M|50.1,35.9|Z|1451; Silithus|C|Hunter|N|To Keyl Swiftclaw. (point: the wiki's Cenarion Hold page)|
T Ring of Infinite Wisdom|QID|8697|M|50.1,35.9|Z|1451; Silithus|C|Priest|N|To Windcaller Yessendra. (location: the wiki's Cenarion Hold page; Windcaller Yessendra's own page has no point)|
T Ring of the Gathering Storm|QID|8698|M|50.1,35.9|Z|1451; Silithus|C|Shaman|N|To Windcaller Yessendra. (location: the wiki's Cenarion Hold page; Windcaller Yessendra's own page has no point)|
T Band of Vaulted Secrets|QID|8699|M|50.1,35.9|Z|1451; Silithus|C|Mage|N|To Windcaller Yessendra. (location: the wiki's Cenarion Hold page; Windcaller Yessendra's own page has no point)|
T Band of Unending Life|QID|8700|M|50.1,35.9|Z|1451; Silithus|C|Druid|N|To Windcaller Yessendra. (location: the wiki's Cenarion Hold page; Windcaller Yessendra's own page has no point)|
T Band of Veiled Shadows|QID|8701|M|50.1,35.9|Z|1451; Silithus|C|Rogue|N|To Windcaller Yessendra. (location: the wiki's Cenarion Hold page; Windcaller Yessendra's own page has no point)|
T Ring of Unspoken Names|QID|8702|M|50.1,35.9|Z|1451; Silithus|C|Warlock|N|To Windcaller Yessendra. (location: the wiki's Cenarion Hold page; Windcaller Yessendra's own page has no point)|
T Ring of Eternal Justice|QID|8703|M|50.1,35.9|Z|1451; Silithus|C|Paladin|N|To Windcaller Yessendra. (location: the wiki's Cenarion Hold page; Windcaller Yessendra's own page has no point)|
T Signet of the Unseen Path|QID|8704|M|50.1,35.9|Z|1451; Silithus|C|Hunter|N|To Windcaller Yessendra. (location: the wiki's Cenarion Hold page; Windcaller Yessendra's own page has no point)|
T Gavel of Infinite Wisdom|QID|8705|M|50.1,35.9|Z|1451; Silithus|C|Priest|N|To Warden Haro. (location: the wiki's Cenarion Hold page; Warden Haro's own page has no point)|
T Hammer of the Gathering Storm|QID|8706|M|50.1,35.9|Z|1451; Silithus|C|Shaman|N|To Warden Haro. (location: the wiki's Cenarion Hold page; Warden Haro's own page has no point)|
T Blade of Vaulted Secrets|QID|8707|M|50.1,35.9|Z|1451; Silithus|C|Mage|N|To Warden Haro. (location: the wiki's Cenarion Hold page; Warden Haro's own page has no point)|
T Mace of Unending Life|QID|8708|M|50.1,35.9|Z|1451; Silithus|C|Druid|N|To Warden Haro. (location: the wiki's Cenarion Hold page; Warden Haro's own page has no point)|
T Dagger of Veiled Shadows|QID|8709|M|50.1,35.9|Z|1451; Silithus|C|Rogue|N|To Warden Haro. (location: the wiki's Cenarion Hold page; Warden Haro's own page has no point)|
T Kris of Unspoken Names|QID|8710|M|50.1,35.9|Z|1451; Silithus|C|Warlock|N|To Warden Haro. (location: the wiki's Cenarion Hold page; Warden Haro's own page has no point)|
T Blade of Eternal Justice|QID|8711|M|50.1,35.9|Z|1451; Silithus|C|Paladin|N|To Warden Haro. (location: the wiki's Cenarion Hold page; Warden Haro's own page has no point)|
T Scythe of the Unseen Path|QID|8712|M|50.1,35.9|Z|1451; Silithus|C|Hunter|N|To Warden Haro. (location: the wiki's Cenarion Hold page; Warden Haro's own page has no point)|
T The Fall of Ossirian|QID|8791|M|49.2,34.3|Z|1451; Silithus|N|To Commander Mar'alith.|
]==] })
R({ id="dungeon:forever:temple-of-ahn-qiraj", name="Temple of Ahn'Qiraj", type="Dungeons", folder="Raids", folderOrder=1, instance="Raid", zone=1451, forever=true, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A C'Thun's Legacy|QID|8801|U|21221|N|Starts from the item Eye of C'Thun. No coordinates on the wiki.|
D Enter Temple of Ahn'Qiraj|M|29.0,92.7|Z|1451; Silithus|N|The entrance to Temple of Ahn'Qiraj (Ahn'Qiraj: The Fallen Kingdom). (location: Blizzard Map table, where a ghost returns to the instance)|
A Mortal Champions|QID|8579|N|From Kandrostrasz. Inside Temple of Ahn'Qiraj; the point is the entrance.|M|29.0,92.7|Z|1451; Silithus|
C Mortal Champions|QID|8579|QO|1|M|29.0,92.7|Z|1451; Silithus|N|Qiraji Lord's Insignia. No exact spot on the wiki. Comes from C'Thun. C'Thun is the final boss in the Temple of Ahn'Qiraj. Inside Temple of Ahn'Qiraj; the point is the entrance.|
T Mortal Champions|QID|8579|N|To Kandrostrasz. Inside Temple of Ahn'Qiraj; the point is the entrance.|M|29.0,92.7|Z|1451; Silithus|
T C'Thun's Legacy|QID|8801|N|To Caelestrasz. Inside Temple of Ahn'Qiraj; the point is the entrance.|M|29.0,92.7|Z|1451; Silithus|
A The Savior of Kalimdor|QID|8802|PRE|8801|M|29.0,92.7|Z|1451; Silithus|N|From Caelastrasz. Inside Temple of Ahn'Qiraj; the point is the entrance.|
T The Savior of Kalimdor|QID|8802|M|63.9,53.3|Z|1446; Tanaris|N|To Anachronos.|
]==] })
