-- Completionist's Guide :: Imported_Dungeons_tbc.lua - GENERATED 2026-11-27 by tools/wiki/gen_dungeons.py
-- Dungeon and raid routes: the quests leading up to an instance, its quests, its entrance, the turn-ins.
-- Every quest step is a line of Imported_Wiki_tbc.lua: quest data derived from Warcraft Wiki,
-- https://warcraft.wiki.gg, by its contributors, licensed under CC BY-SA 4.0
-- (https://creativecommons.org/licenses/by-sa/4.0/). This data file is shared under the same licence;
-- see Guides/WIKI_DATA_LICENSE.md. Instances and entrances from the wiki's instance pages; which instances a
-- client has and entrances (Encounter Journal door pins, Map Corpse position) from Blizzard client tables Map / JournalInstance / JournalInstanceEntrance via wago.tools (facts).
-- Steps whose note says "(location: <repo> spawn of ...)" take their map point from an open emulator world database (GPL; only ids and coordinates, which are facts, are used; see CREDITS.md): cmangos/tbc-db@816863c7e71b.
-- Steps whose note says "(location: community quest database spawn of ...)" take their map point from a GPLv3 community quest database (only ids and coordinates, which are facts, are used; source and commit per value: CREDITS.md and docs/verification.sqlite): commit ed772a8939e5.
-- Steps whose note says "(location: community database ...)" take their map point from an MIT-licensed community collection database (only ids and coordinates, which are facts, are used; source and commit per value: CREDITS.md and docs/verification.sqlite): commit 789b0feb3953.
local _, NS = ...
if NS.flavor ~= "tbc" then return end
local R = NS.Guide.Register

R({ id="dungeon:tbc:ragefire-chasm:Horde", name="Ragefire Chasm (Horde)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1454, faction="Horde", minlevel=13, maxlevel=20, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Hidden Enemies|QID|5726|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|9|N|From Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 4949)|
C Hidden Enemies|QID|5726|QO|1|M|55.0,11.0|Z|1411; Durotar|FACTION|Horde|LVL|9|N|Lieutenant's Insignia|
T Hidden Enemies|QID|5726|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|9|N|To Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 4949)|
A Hidden Enemies|QID|5727|PRE|5726|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|9|N|From Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 4949)|
C Hidden Enemies|QID|5727|QO|1|U|14544|M|49.5,50.6|Z|1454; Orgrimmar|FACTION|Horde|LVL|9|N|Gauge Neeru Fireblade's reaction to you being a member of the Burning Blade. No exact spot on the wiki. Head to the Cleft of Shadow to find Neeru in his tent next to the entrance to Ragefire Chasm. (location: community quest database spawn of npc 3216)|
T Hidden Enemies|QID|5727|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|9|N|To Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 4949)|
A Testing an Enemy's Strength|QID|5723|M|70.0,32.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|9|N|From Rahauro. (location: wiki revision 4498127)|
A Searching for the Lost Satchel|QID|5722|M|70.0,32.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|9|N|From Rahauro.|
A The Power to Destroy...|QID|5725|Z|213; Ragefire Chasm|FACTION|Horde|LVL|9|N|From Varimathras. No coordinates on the wiki; the quest is in Ragefire Chasm.|
A Slaying the Beast|QID|5761|M|49.5,50.6|Z|1454; Orgrimmar|FACTION|Horde|LVL|9|N|From Neeru Fireblade. (location: server spawn data and community quest database agree)|
D Enter Ragefire Chasm|M|53.0,48.9|Z|1454; Orgrimmar|N|The entrance to Ragefire Chasm (Cleft of Shadow, Orgrimmar). (location: Blizzard Map table, where a ghost returns to the instance)|
C Testing an Enemy's Strength|QID|5723|QO|1|T|Ragefire Trogg|M|65.6,56.5|Z|213; Ragefire Chasm|FACTION|Horde|LVL|9|N|Ragefire Trogg slain (8) No coordinates on the wiki; the quest is in Ragefire Chasm. (location: cmangos/tbc-db spawn of npc 11318)|
C Testing an Enemy's Strength|QID|5723|QO|2|T|Ragefire Shaman|M|64.9,41.1|Z|213; Ragefire Chasm|FACTION|Horde|LVL|9|N|Ragefire Shaman slain (8) No coordinates on the wiki; the quest is in Ragefire Chasm. (location: cmangos/tbc-db spawn of npc 11319)|
C Searching for the Lost Satchel|QID|5722|FACTION|Horde|Z|213; Ragefire Chasm|LVL|9|N|Search Ragefire Chasm for Maur Grimtotem's corpse and search it for any items of interest. No exact spot on the wiki. Again, seek the Chasm in the darkest areas of Orgrimmar.|
T Searching for the Lost Satchel|QID|5722|M|58.1,38.1|Z|213; Ragefire Chasm|FACTION|Horde|LVL|9|N|To Maur Grimtotem. No coordinates on the wiki; the quest is in Ragefire Chasm. (location: cmangos/tbc-db spawn of npc 11834)|
A Returning the Lost Satchel|QID|5724|PRE|5722|M|58.1,38.1|Z|213; Ragefire Chasm|FACTION|Horde|LVL|10|N|From Maur Grimtotem. No coordinates on the wiki; the quest is in Ragefire Chasm. (location: cmangos/tbc-db spawn of npc 11834)|
C The Power to Destroy...|QID|5725|QO|1|Z|213; Ragefire Chasm|FACTION|Horde|LVL|9|N|Spells of Shadow. Inside Ragefire Chasm.|
C The Power to Destroy...|QID|5725|QO|2|Z|213; Ragefire Chasm|FACTION|Horde|LVL|9|N|Incantations from the Nether. Inside Ragefire Chasm.|
A Hidden Enemies|QID|5728|PRE|5727|Z|213; Ragefire Chasm|FACTION|Horde|LVL|9|N|From Thrall. Inside Ragefire Chasm.|
C Hidden Enemies|QID|5728|QO|1|T|Bazzalan|M|41.5,86.2|Z|213; Ragefire Chasm|FACTION|Horde|LVL|9|N|Bazzalan slain No coordinates on the wiki; the quest is in Ragefire Chasm. (location: cmangos/tbc-db spawn of npc 11519)|
C Hidden Enemies|QID|5728|QO|2|T|Jergosh the Invoker|M|33.0,84.5|Z|213; Ragefire Chasm|FACTION|Horde|LVL|9|N|Jergosh the Invoker slain No coordinates on the wiki; the quest is in Ragefire Chasm. (location: cmangos/tbc-db spawn of npc 11518)|
T Hidden Enemies|QID|5728|Z|213; Ragefire Chasm|FACTION|Horde|LVL|9|N|To Thrall. No exact spot on the wiki. Kill Bazzalan and Jergosh the Invoker before returning to Thrall in Orgrimmar.|
C Slaying the Beast|QID|5761|QO|1|Z|213; Ragefire Chasm|FACTION|Horde|LVL|9|N|Taragaman the Hungerer's Heart. Inside Ragefire Chasm.|
T Testing an Enemy's Strength|QID|5723|M|70.0,32.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|9|N|To Rahauro. (location: wiki revision 4498127)|
T The Power to Destroy...|QID|5725|Z|213; Ragefire Chasm|FACTION|Horde|LVL|9|N|To Varimathras. No exact spot on the wiki. Bring the books Spells of Shadow and Incantations from the Nether to Varimathras in Undercity.|
T Slaying the Beast|QID|5761|M|49.5,50.6|Z|1454; Orgrimmar|FACTION|Horde|LVL|9|N|To Neeru Fireblade. (location: server spawn data and community quest database agree)|
T Returning the Lost Satchel|QID|5724|M|70.0,32.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|10|N|To Rahauro. (location: wiki revision 4498127)|
A Hidden Enemies|QID|5729|PRE|5728|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|10|N|From Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 4949)|
T Hidden Enemies|QID|5729|M|49.5,50.6|Z|1454; Orgrimmar|FACTION|Horde|LVL|10|N|To Neeru Fireblade. (location: server spawn data and community quest database agree)|
]==] })
R({ id="dungeon:tbc:deadmines:Alliance", name="The Deadmines (Alliance)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1436, faction="Alliance", minlevel=16, maxlevel=24, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Speak with Shoni|QID|2041|M|69.2,50.6|Z|1455; Ironforge|FACTION|Alliance|LVL|15|N|From Gnoarn. No exact spot on the wiki. Gnoarn is a gnome quest giver located in Tinker Town in Ironforge. (location: cmangos/tbc-db spawn of npc 6569)|
T Speak with Shoni|QID|2041|M|55.5,12.5|Z|1453; Stormwind City|FACTION|Alliance|LVL|15|N|To Shoni the Shilent. No exact spot on the wiki. Shoni the Shilent is a gnome quest giver located in the Dwarven District in Stormwind City. (location: cmangos/tbc-db spawn of npc 6579)|
A The Defias Brotherhood|QID|65|M|56.2,47.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|From Gryan Stoutmantle.|
C The Defias Brotherhood|QID|65|FACTION|Alliance|LVL|14|N|Gryan Stoutmantle wants you to talk to Wiley in Lakeshire. No exact spot on the wiki. Travel to Lakeshire in the Redridge Mountains, east of Elwynn, and find out what you can.|
T The Defias Brotherhood|QID|65|M|26.5,45.3|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|14|N|To Wiley the Black. No exact spot on the wiki. Wiley the Black is a human quest giver located in the Lakeshire Inn in the Redridge Mountains. (location: cmangos/tbc-db spawn of npc 266)|
A The Defias Brotherhood|QID|132|PRE|65|M|26.5,45.3|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|14|N|From Wiley the Black. No exact spot on the wiki. Wiley the Black is a human quest giver located in the Lakeshire Inn in the Redridge Mountains. (location: cmangos/tbc-db spawn of npc 266)|
T The Defias Brotherhood|QID|132|M|56.2,47.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|To Gryan Stoutmantle.|
A The Defias Brotherhood|QID|135|PRE|132|M|56.2,47.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|From Gryan Stoutmantle.|
T The Defias Brotherhood|QID|135|M|75.8,59.8|Z|1453; Stormwind City|FACTION|Alliance|LVL|14|N|To Master Mathias Shaw. (location: wiki revision 4273916) (location: server spawn data and community quest database agree)|
A The Defias Brotherhood|QID|141|PRE|135|M|75.8,59.8|Z|1453; Stormwind City|FACTION|Alliance|LVL|14|N|From Master Mathias Shaw. (location: wiki revision 4273916) (location: server spawn data and community quest database agree)|
T The Defias Brotherhood|QID|141|M|56.2,47.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|To Gryan Stoutmantle.|
A The Defias Brotherhood|QID|142|PRE|141|M|56.2,47.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|From Gryan Stoutmantle.|
C The Defias Brotherhood|QID|142|QO|1|M|44.4,69.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|A Mysterious Message|
T The Defias Brotherhood|QID|142|M|56.2,47.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|To Gryan Stoutmantle.|
A The Defias Brotherhood|QID|155|PRE|142|M|55.7,47.5|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|From The Defias Traitor. No exact spot on the wiki. The Defias Traitor is a human quest giver found in front of the scout tower at Sentinel Hill in Westfall. (location: cmangos/tbc-db spawn of npc 467)|
C The Defias Brotherhood|QID|155|QO|1|M|42.5,71.5|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|Escort The Defias Traitor to discover where VanCleef is hiding No coordinates on the wiki; the quest is in Westfall. (location: community quest database spawn of quest area 155)|
C The Defias Brotherhood|QID|155|QO|2|M|42.5,71.5|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|Suggested Players [2] No coordinates on the wiki; the quest is in Westfall. (location: community quest database spawn of quest area 155)|
T The Defias Brotherhood|QID|155|M|56.2,47.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|To Gryan Stoutmantle.|
A The Tome of Valor|QID|1649|U|6776|M|39.8,30.8|Z|1453; Stormwind City|FACTION|Alliance|C|Paladin|LVL|20|N|Starts from the item Tome of Valor (Classic). No coordinates on the wiki; the quest is in Stormwind City. (location: community database start of quest 1649)|
C The Tome of Valor|QID|1649|QO|1|M|40.5,29.9|Z|1453; Stormwind City|FACTION|Alliance|C|Paladin|LVL|20|N|Speak to Duthorian Rall in Stormwind.|
T The Tome of Valor|QID|1649|M|40.5,29.9|Z|1453; Stormwind City|FACTION|Alliance|C|Paladin|LVL|20|N|To Duthorian Rall.|
A The Tome of Valor|QID|1650|PRE|1649|M|40.5,29.9|Z|1453; Stormwind City|FACTION|Alliance|C|Paladin|LVL|20|N|From Duthorian Rall.|
T The Tome of Valor|QID|1650|M|42.0,88.0|Z|1436; Westfall|FACTION|Alliance|C|Paladin|LVL|20|N|To Daphne Stilwell.|
A The Tome of Valor|QID|1651|PRE|1650|M|42.0,88.0|Z|1436; Westfall|FACTION|Alliance|C|Paladin|LVL|20|N|From Daphne Stilwell.|
C The Tome of Valor|QID|1651|QO|1|M|42.1,88.4|Z|1436; Westfall|FACTION|Alliance|C|Paladin|LVL|20|N|Protect Daphne Stilwell No coordinates on the wiki; the quest is in Westfall. (location: community quest database spawn of quest area 1651)|
T The Tome of Valor|QID|1651|M|42.0,88.0|Z|1436; Westfall|FACTION|Alliance|C|Paladin|LVL|20|N|To Daphne Stilwell.|
A The Test of Righteousness|QID|1653|PRE|1651|M|40.5,29.9|Z|1453; Stormwind City|FACTION|Alliance|C|Paladin|LVL|20|N|From Duthorian Rall.|
T The Test of Righteousness|QID|1653|M|52.0,37.0|Z|1426; Dun Morogh|FACTION|Alliance|C|Paladin|LVL|20|N|To Jordan Stilwell.|
A Red Silk Bandanas|QID|214|PRE|155|M|56.6,47.4|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|From Scout Riell.|
A Collecting Memories|QID|168|M|65.4,21.2|Z|1453; Stormwind City|FACTION|Alliance|LVL|14|N|From Wilder Thistlenettle. (location: wiki revision 218657) (location: server spawn data and community quest database agree)|
A Oh Brother. . .|QID|167|M|65.4,21.2|Z|1453; Stormwind City|FACTION|Alliance|LVL|15|N|From Wilder Thistlenettle. (location: wiki revision 218657) (location: server spawn data and community quest database agree)|
A Underground Assault|QID|2040|PRE|2041|M|55.5,12.5|Z|1453; Stormwind City|FACTION|Alliance|LVL|15|N|From Shoni the Shilent. No exact spot on the wiki. Shoni the Shilent is a gnome quest giver located in the Dwarven District in Stormwind City. (location: cmangos/tbc-db spawn of npc 6579)|
A The Defias Brotherhood|QID|166|PRE|155|M|56.2,47.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|From Gryan Stoutmantle.|
A The Test of Righteousness|QID|1654|PRE|1653|M|52.0,37.0|Z|1426; Dun Morogh|FACTION|Alliance|C|Paladin|LVL|20|N|From Jordan Stilwell.|
C The Test of Righteousness|QID|1654|QO|1|U|6996|M|45.0,68.0|Z|1421; Silverpine Forest|FACTION|Alliance|C|Paladin|LVL|20|N|Jordan's Smithing Hammer|
C The Test of Righteousness|QID|1654|QO|2|Z|1426; Dun Morogh|FACTION|Alliance|C|Paladin|LVL|20|N|Jordan's Refined Ore Shipment No coordinates on the wiki; the quest is in Dun Morogh.|
C The Test of Righteousness|QID|1654|QO|4|M|37.4,40.1|Z|1439; Darkshore|FACTION|Alliance|C|Paladin|LVL|20|N|Purified Kor Gem (location: wiki revision 1122082)|
D Enter The Deadmines|M|38.2,77.5|Z|1436; Westfall|N|The entrance to The Deadmines (Moonbrook, Westfall). (location: Blizzard Map table, where a ghost returns to the instance)|
C Red Silk Bandanas|QID|214|QO|1|Z|291; The Deadmines|FACTION|Alliance|LVL|14|N|Red Silk Bandana (10). No exact spot on the wiki. Gather 10 Red Silk Bandana from Defias in The Deadmines.|
C Collecting Memories|QID|168|QO|1|L|1894 4|Z|291; The Deadmines|FACTION|Alliance|LVL|14|N|Miners' Union Card (4). No exact spot on the wiki. The mobs for this quest can be found in the "undead" section of the Deadmines, just outside the entrance to the instance proper.|
C Oh Brother. . .|QID|167|QO|1|Z|291; The Deadmines|FACTION|Alliance|LVL|15|N|Thistlenettle's Badge. No exact spot on the wiki. The mob for this quest can be found in the "undead" section of the Deadmines, just outside the entrance to the instance proper.|
C Underground Assault|QID|2040|QO|1|Z|291; The Deadmines|FACTION|Alliance|LVL|15|N|Gnoam Sprecklesprocket. Inside The Deadmines.|
C The Defias Brotherhood|QID|166|QO|1|Z|291; The Deadmines|FACTION|Alliance|LVL|14|N|Head of VanCleef. Inside The Deadmines.|
C The Test of Righteousness|QID|1654|QO|3|Z|291; The Deadmines|FACTION|Alliance|C|Paladin|LVL|20|N|Whitestone Oak Lumber. No exact spot on the wiki. Comes from Goblin Woodcarver. Goblin Woodcarver are level 18-19 elite goblins that could be found in the Mast Room of the original Deadmines.|
T Red Silk Bandanas|QID|214|M|56.6,47.4|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|To Scout Riell.|
T Collecting Memories|QID|168|M|65.4,21.2|Z|1453; Stormwind City|FACTION|Alliance|LVL|14|N|To Wilder Thistlenettle. (location: wiki revision 218657) (location: server spawn data and community quest database agree)|
T Oh Brother. . .|QID|167|M|65.4,21.2|Z|1453; Stormwind City|FACTION|Alliance|LVL|15|N|To Wilder Thistlenettle. (location: wiki revision 218657) (location: server spawn data and community quest database agree)|
T Underground Assault|QID|2040|M|55.5,12.5|Z|1453; Stormwind City|FACTION|Alliance|LVL|15|N|To Shoni the Shilent. No exact spot on the wiki. Shoni the Shilent is a gnome quest giver located in the Dwarven District in Stormwind City. (location: cmangos/tbc-db spawn of npc 6579)|
T The Defias Brotherhood|QID|166|M|56.2,47.6|Z|1436; Westfall|FACTION|Alliance|LVL|14|N|To Gryan Stoutmantle.|
T The Test of Righteousness|QID|1654|M|52.0,37.0|Z|1426; Dun Morogh|FACTION|Alliance|C|Paladin|LVL|20|N|To Jordan Stilwell.|
A The Test of Righteousness|QID|1806|PRE|1654|M|52.0,37.0|Z|1426; Dun Morogh|FACTION|Alliance|C|Paladin|LVL|20|N|From Jordan Stilwell.|
C The Test of Righteousness|QID|1806|FACTION|Alliance|C|Paladin|LVL|20|N|Wait for Jordan Stilwell to finish forging a weapon for you.|
T The Test of Righteousness|QID|1806|M|52.0,37.0|Z|1426; Dun Morogh|FACTION|Alliance|C|Paladin|LVL|20|N|To Jordan Stilwell.|
]==] })
R({ id="dungeon:tbc:wailing-caverns:Alliance", name="Wailing Caverns (Alliance)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1413, faction="Alliance", minlevel=16, maxlevel=24, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Raptor Horns|QID|865|M|62.4,37.6|Z|1413; The Barrens|LVL|13|N|From Mebok Mizzyrix. (location: wiki revision 5219429)|
C Raptor Horns|QID|865|QO|1|L|5055 5|M|56.8,8.1|Z|1413; The Barrens|LVL|13|N|Intact Raptor Horn (5) (location: the wiki's Sludge Fen page; Takk the Leaper's own page has no point)|
T Raptor Horns|QID|865|M|62.4,37.6|Z|1413; The Barrens|LVL|13|N|To Mebok Mizzyrix. (location: wiki revision 5219429)|
A Deviate Hides|QID|1486|M|46.0,35.7|Z|1413; The Barrens|LVL|13|N|From Nalpak. (location: wiki revision 203335)|
A Trouble at the Docks|QID|959|M|63.1,37.6|Z|1413; The Barrens|LVL|14|N|From Crane Operator Bigglefuzz.|
A Smart Drinks|QID|1491|PRE|865|M|62.4,37.6|Z|1413; The Barrens|LVL|13|N|From Mebok Mizzyrix. (location: wiki revision 5219429)|
A Deviate Eradication|QID|1487|M|46.0,35.7|Z|1413; The Barrens|LVL|15|N|From Ebru. (location: wiki revision 2765972)|
A The Glowing Shard|QID|6981|U|10441|Z|279; Wailing Caverns|LVL|15|N|Starts from the item Glowing Shard. (zone only: the wiki's Glowing Shard page names where it drops, with no point)|
D Enter Wailing Caverns|M|47.7,35.0|Z|1413; The Barrens|N|The entrance to Wailing Caverns (Lushwater Oasis, Northern Barrens). (location: Blizzard Map table, where a ghost returns to the instance)|
C Deviate Hides|QID|1486|QO|1|L|6443 20|Z|279; Wailing Caverns|LVL|13|N|Deviate Hide (20). No exact spot on the wiki. He, and another quest giving NPC, are located in a Wailing Caverns right eye socket cave ABOVE the entrance to the Wailing Caverns.|
C Trouble at the Docks|QID|959|QO|1|Z|279; Wailing Caverns|LVL|14|N|99-Year-Old Port. Inside Wailing Caverns.|
C Smart Drinks|QID|1491|QO|1|L|6464 6|Z|279; Wailing Caverns|LVL|13|N|Wailing Essence (6). Inside Wailing Caverns.|
C Deviate Eradication|QID|1487|QO|1|T|Deviate Ravager|M|37.5,39.9|Z|279; Wailing Caverns|LVL|15|N|Deviate Ravager slain (7) No coordinates on the wiki; the quest is in Wailing Caverns. (location: cmangos/tbc-db spawn of npc 3636)|
C Deviate Eradication|QID|1487|QO|2|T|Deviate Viper|M|8.6,41.3|Z|279; Wailing Caverns|LVL|15|N|Deviate Viper slain (7) No coordinates on the wiki; the quest is in Wailing Caverns. (location: cmangos/tbc-db spawn of npc 5755)|
C Deviate Eradication|QID|1487|QO|3|T|Deviate Shambler|M|73.0,43.5|Z|279; Wailing Caverns|LVL|15|N|Deviate Shambler slain (7) No coordinates on the wiki; the quest is in Wailing Caverns. (location: cmangos/tbc-db spawn of npc 5761)|
C Deviate Eradication|QID|1487|QO|4|T|Deviate Dreadfang|M|79.1,77.8|Z|279; Wailing Caverns|LVL|15|N|Deviate Dreadfang slain (7) No coordinates on the wiki; the quest is in Wailing Caverns. (location: cmangos/tbc-db spawn of npc 5056)|
C The Glowing Shard|QID|6981|QO|1|U|10441|Z|279; Wailing Caverns|LVL|15|N|Speak with someone in Ratchet about the Glowing Shard. Inside Wailing Caverns.|
T Deviate Hides|QID|1486|M|46.0,35.7|Z|1413; The Barrens|LVL|13|N|To Nalpak. (location: wiki revision 203335)|
T Trouble at the Docks|QID|959|M|63.1,37.6|Z|1413; The Barrens|LVL|14|N|To Crane Operator Bigglefuzz.|
T Smart Drinks|QID|1491|M|62.4,37.6|Z|1413; The Barrens|LVL|13|N|To Mebok Mizzyrix. (location: wiki revision 5219429)|
T Deviate Eradication|QID|1487|M|46.0,35.7|Z|1413; The Barrens|LVL|15|N|To Ebru. (location: wiki revision 2765972)|
T The Glowing Shard|QID|6981|M|48.0,33.0|Z|1413; The Barrens|LVL|15|N|To Falla Sagewind. (location: wiki revision 1116658)|
A In Nightmares|QID|3370|PRE|6981|M|48.0,33.0|Z|1413; The Barrens|FACTION|Alliance|LVL|15|N|From Falla Sagewind. (location: wiki revision 1116658)|
T In Nightmares|QID|3370|M|35.4,8.4|Z|1457; Darnassus|FACTION|Alliance|LVL|15|N|To Mathrengyl Bearwalker. (location: wiki revision 1500796)|
]==] })
R({ id="dungeon:tbc:wailing-caverns:Horde", name="Wailing Caverns (Horde)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1413, faction="Horde", minlevel=16, maxlevel=24, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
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
A The Glowing Shard|QID|6981|U|10441|Z|279; Wailing Caverns|LVL|15|N|Starts from the item Glowing Shard. (zone only: the wiki's Glowing Shard page names where it drops, with no point)|
D Enter Wailing Caverns|M|47.7,35.0|Z|1413; The Barrens|N|The entrance to Wailing Caverns (Lushwater Oasis, Northern Barrens). (location: Blizzard Map table, where a ghost returns to the instance)|
T Hamuul Runetotem|QID|1489|M|78.0,27.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|10|N|To Archdruid Hamuul Runetotem. (location: wiki revision 5181418)|
A Nara Wildmane|QID|1490|PRE|1489|M|78.0,27.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|12|N|From Arch Druid Hamuul Runetotem. (location: wiki revision 5181418)|
C Deviate Hides|QID|1486|QO|1|L|6443 20|Z|279; Wailing Caverns|LVL|13|N|Deviate Hide (20). No exact spot on the wiki. He, and another quest giving NPC, are located in a Wailing Caverns right eye socket cave ABOVE the entrance to the Wailing Caverns.|
C Trouble at the Docks|QID|959|QO|1|Z|279; Wailing Caverns|LVL|14|N|99-Year-Old Port. Inside Wailing Caverns.|
C Serpentbloom|QID|962|QO|1|L|5339 10|Z|279; Wailing Caverns|FACTION|Horde|LVL|14|N|Serpentbloom (10). No exact spot on the wiki. Unfortunately Serpentbloom can only be found in the darkest recesses of the Wailing Caverns, a dangerous cave system located in the Barrens.|
C Smart Drinks|QID|1491|QO|1|L|6464 6|Z|279; Wailing Caverns|LVL|13|N|Wailing Essence (6). Inside Wailing Caverns.|
C Deviate Eradication|QID|1487|QO|1|T|Deviate Ravager|M|37.5,39.9|Z|279; Wailing Caverns|LVL|15|N|Deviate Ravager slain (7) No coordinates on the wiki; the quest is in Wailing Caverns. (location: cmangos/tbc-db spawn of npc 3636)|
C Deviate Eradication|QID|1487|QO|2|T|Deviate Viper|M|8.6,41.3|Z|279; Wailing Caverns|LVL|15|N|Deviate Viper slain (7) No coordinates on the wiki; the quest is in Wailing Caverns. (location: cmangos/tbc-db spawn of npc 5755)|
C Deviate Eradication|QID|1487|QO|3|T|Deviate Shambler|M|73.0,43.5|Z|279; Wailing Caverns|LVL|15|N|Deviate Shambler slain (7) No coordinates on the wiki; the quest is in Wailing Caverns. (location: cmangos/tbc-db spawn of npc 5761)|
C Deviate Eradication|QID|1487|QO|4|T|Deviate Dreadfang|M|79.1,77.8|Z|279; Wailing Caverns|LVL|15|N|Deviate Dreadfang slain (7) No coordinates on the wiki; the quest is in Wailing Caverns. (location: cmangos/tbc-db spawn of npc 5056)|
C The Glowing Shard|QID|6981|QO|1|U|10441|Z|279; Wailing Caverns|LVL|15|N|Speak with someone in Ratchet about the Glowing Shard. Inside Wailing Caverns.|
T Deviate Hides|QID|1486|M|46.0,35.7|Z|1413; The Barrens|LVL|13|N|To Nalpak. (location: wiki revision 203335)|
T Trouble at the Docks|QID|959|M|63.1,37.6|Z|1413; The Barrens|LVL|14|N|To Crane Operator Bigglefuzz.|
T Serpentbloom|QID|962|M|23.0,21.0;30.0,30.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|14|N|To Apothecary Zamah. (location: the wiki's Pools of Vision page; Apothecary Zamah's own page has no point)|
T Smart Drinks|QID|1491|M|62.4,37.6|Z|1413; The Barrens|LVL|13|N|To Mebok Mizzyrix. (location: wiki revision 5219429)|
T Deviate Eradication|QID|1487|M|46.0,35.7|Z|1413; The Barrens|LVL|15|N|To Ebru. (location: wiki revision 2765972)|
T The Glowing Shard|QID|6981|M|48.0,33.0|Z|1413; The Barrens|LVL|15|N|To Falla Sagewind. (location: wiki revision 1116658)|
T Nara Wildmane|QID|1490|M|75.7,31.7|Z|1456; Thunder Bluff|FACTION|Horde|LVL|12|N|To Nara Wildmane.|
A Leaders of the Fang|QID|914|PRE|1490|M|75.7,31.7|Z|1456; Thunder Bluff|FACTION|Horde|LVL|10|N|From Nara Wildmane.|
D Enter Wailing Caverns again|M|47.7,35.0|Z|1413; The Barrens|N|The entrance to Wailing Caverns (Lushwater Oasis, Northern Barrens). (location: Blizzard Map table, where a ghost returns to the instance)|
C Leaders of the Fang|QID|914|QO|1|Z|279; Wailing Caverns|FACTION|Horde|LVL|10|N|Gem of Cobrahn. Inside Wailing Caverns.|
C Leaders of the Fang|QID|914|QO|2|Z|279; Wailing Caverns|FACTION|Horde|LVL|10|N|Gem of Anacondra. Inside Wailing Caverns.|
C Leaders of the Fang|QID|914|QO|3|Z|279; Wailing Caverns|FACTION|Horde|LVL|10|N|Gem of Pythas. Inside Wailing Caverns.|
C Leaders of the Fang|QID|914|QO|4|Z|279; Wailing Caverns|FACTION|Horde|LVL|10|N|Gem of Serpentis. Inside Wailing Caverns.|
T Leaders of the Fang|QID|914|M|75.7,31.7|Z|1456; Thunder Bluff|FACTION|Horde|LVL|10|N|To Nara Wildmane.|
A In Nightmares|QID|3369|PRE|6981|M|48.0,33.0|Z|1413; The Barrens|FACTION|Horde|LVL|15|N|From Falla Sagewind. (location: wiki revision 1116658)|
T In Nightmares|QID|3369|M|78.0,27.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|15|N|To Arch Druid Hamuul Runetotem. (location: wiki revision 5181418)|
]==] })
R({ id="dungeon:tbc:shadowfang-keep:Horde", name="Shadowfang Keep (Horde)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1421, faction="Horde", minlevel=17, maxlevel=25, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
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
R({ id="dungeon:tbc:blackfathom-deeps:Alliance", name="Blackfathom Deeps (Alliance)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1440, faction="Alliance", minlevel=20, maxlevel=28, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A The Powers Below|QID|968|U|5352|M|39.0,86.2|Z|1439; Darkshore|FACTION|Alliance|LVL|14|N|Starts from the item Book: The Powers Below. No coordinates on the wiki; the quest is in Darkshore. (location: community quest database spawn of npc 2339, drops item 5352)|
T The Powers Below|QID|968|M|50.8,5.6|Z|1455; Ironforge|FACTION|Alliance|LVL|14|N|To Gerrig Bonegrip.|
A The Corruption Abroad|QID|3765|M|21.4,55.8|Z|1453; Stormwind City|FACTION|Alliance|LVL|18|N|From Argos Nightwhisper. No exact spot on the wiki. The wiki lists Argos Nightwhisper at Park. (location: cmangos/tbc-db spawn of npc 4984)|
T The Corruption Abroad|QID|3765|M|38.0,43.0|Z|1439; Darkshore|FACTION|Alliance|LVL|18|N|To Gershala Nightwhisper. (location: wiki revision 2432993)|
A Knowledge in the Deeps|QID|971|PRE|968|M|50.0,5.5|Z|1455; Ironforge|FACTION|Alliance|LVL|19|N|From Gerrig Bonegrip.|
A In Search of Thaelrid|QID|1198|M|55.4,25.0|Z|1457; Darnassus|FACTION|Alliance|LVL|18|N|From Dawnwatcher Shaedlass. No exact spot on the wiki. Dawnwatcher Shaedlass is a night elf located in the Craftsmen's Terrace in Darnassus. (location: cmangos/tbc-db spawn of npc 4786)|
A Researching the Corruption|QID|1275|PRE|3765|M|38.0,43.0|Z|1439; Darkshore|FACTION|Alliance|LVL|18|N|From Gershala Nightwhisper.|
A Twilight Falls|QID|1199|M|55.2,24.0|Z|1457; Darnassus|FACTION|Alliance|LVL|20|N|From Argent Guard Manados. No exact spot on the wiki. Argent Guard Manados is a night elf quest giver located in the Craftsmen's Terrace in Darnassus. (location: cmangos/tbc-db spawn of npc 4784)|
A The Orb of Soran'ruk|QID|1740|M|49.0,57.0|Z|1413; The Barrens|C|Warlock|LVL|20|N|From Doan Karhan. (location: wiki revision 2116748)|
C The Orb of Soran'ruk|QID|1740|QO|2|M|45.0,68.0|Z|1421; Silverpine Forest|C|Warlock|LVL|20|N|Large Soran'ruk Fragment|
D Enter Blackfathom Deeps|M|16.5,11.0|Z|1440; Ashenvale|N|The entrance to Blackfathom Deeps (The Zoram Strand, Ashenvale). (location: Blizzard Map table, where a ghost returns to the instance)|
C Knowledge in the Deeps|QID|971|QO|1|M|33.5,41.7|Z|221; Blackfathom Deeps|FACTION|Alliance|LVL|19|N|Lorgalis Manuscript|
T In Search of Thaelrid|QID|1198|M|20.8,75.3|Z|221; Blackfathom Deeps|FACTION|Alliance|LVL|18|N|To Argent Guard Thaelrid. No coordinates on the wiki; the quest is in Blackfathom Deeps. (location: cmangos/tbc-db spawn of npc 4787)|
C Researching the Corruption|QID|1275|QO|1|L|5952 8|Z|221; Blackfathom Deeps|FACTION|Alliance|LVL|18|N|Corrupted Brain Stem (8). No exact spot on the wiki. Comes from Blackfathom Oracle. Blackfathom Oracles are naga found in the tunnels leading to the entrance of Blackfathom Deeps in Ashenvale.|
C Twilight Falls|QID|1199|QO|1|L|5879 10|Z|221; Blackfathom Deeps|FACTION|Alliance|LVL|20|N|Twilight Pendant (10). No exact spot on the wiki. Comes from Twilight Acolyte. Twilight Acolytes are members of the Twilight's Hammer cult found in the Moonshrine Ruins in Blackfathom Deeps.|
C The Orb of Soran'ruk|QID|1740|QO|1|L|6914 3|Z|221; Blackfathom Deeps|C|Warlock|LVL|20|N|Soran'ruk Fragment (3). No exact spot on the wiki. Comes from Twilight Acolyte. Twilight Acolytes are members of the Twilight's Hammer cult found in the Moonshrine Ruins in Blackfathom Deeps.|
A Blackfathom Villainy|QID|1200|PRE|1198|M|20.8,75.3|Z|221; Blackfathom Deeps|FACTION|Alliance|LVL|18|N|From Argent Guard Thaelrid. No coordinates on the wiki; the quest is in Blackfathom Deeps. (location: cmangos/tbc-db spawn of npc 4787)|
C Blackfathom Villainy|QID|1200|QO|1|Z|221; Blackfathom Deeps|FACTION|Alliance|LVL|18|N|Head of Kelris. No exact spot on the wiki. Comes from Twilight Lord Kelris. Twilight Lord Kelris is an orc boss found in the Moonshrine Sanctum of Blackfathom Deeps.|
T Knowledge in the Deeps|QID|971|M|50.0,5.5|Z|1455; Ironforge|FACTION|Alliance|LVL|19|N|To Gerrig Bonegrip.|
T Researching the Corruption|QID|1275|M|38.0,43.0|Z|1439; Darkshore|FACTION|Alliance|LVL|18|N|To Gershala Nightwhisper.|
T Twilight Falls|QID|1199|M|55.2,24.0|Z|1457; Darnassus|FACTION|Alliance|LVL|20|N|To Argent Guard Manados. No exact spot on the wiki. Argent Guard Manados is a night elf quest giver located in the Craftsmen's Terrace in Darnassus. (location: cmangos/tbc-db spawn of npc 4784)|
T The Orb of Soran'ruk|QID|1740|M|49.0,57.0|Z|1413; The Barrens|C|Warlock|LVL|20|N|To Doan Karhan. (location: wiki revision 2116748)|
T Blackfathom Villainy|QID|1200|M|56.2,24.4|Z|1457; Darnassus|FACTION|Alliance|LVL|18|N|To Dawnwatcher Selgorm. No exact spot on the wiki. Dawnwatcher Selgorm is a human located in the Craftsmen's Terrace in Darnassus. (location: cmangos/tbc-db spawn of npc 4783)|
]==] })
R({ id="dungeon:tbc:blackfathom-deeps:Horde", name="Blackfathom Deeps (Horde)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1440, faction="Horde", minlevel=20, maxlevel=28, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Allegiance to the Old Gods|QID|6564|U|16790|Z|221; Blackfathom Deeps|FACTION|Horde|LVL|19|N|Starts from the item Damp Note. (zone only: the wiki's Damp Note page names where it drops, with no point)|
T Allegiance to the Old Gods|QID|6564|Z|221; Blackfathom Deeps|FACTION|Horde|LVL|19|N|To Je'neu Sancrea. No exact spot on the wiki. Bring the Damp Note to Je'neu Sancrea in Ashenvale.|
A Stonetalon Standstill|QID|25|M|74.0,60.6|Z|1440; Ashenvale|LVL|23|N|From Mastok Wrilehiss.|
C Stonetalon Standstill|QID|25|QO|1|M|49.4,69.8|Z|1440; Ashenvale|LVL|23|N|Befouled Water Elemental slain (12). No exact spot on the wiki. Dispatch 12 Befouled Water Elementals at Mystral Lake, due east of the Talondeep Path and southwest of Splintertree Post. (location: cmangos/tbc-db spawn of npc 3917)|
C Stonetalon Standstill|QID|25|QO|2|T|Tideress|M|48.4,69.6|Z|1440; Ashenvale|LVL|23|N|Tideress slain|
C Stonetalon Standstill|QID|25|QO|3|M|49.4,69.8|Z|1440; Ashenvale|LVL|23|N|Explore Zone. No exact spot on the wiki. Dispatch 12 Befouled Water Elementals at Mystral Lake, due east of the Talondeep Path and southwest of Splintertree Post. (location: cmangos/tbc-db spawn of npc 3917)|
C Stonetalon Standstill|QID|25|QO|4|M|49.4,69.8|Z|1440; Ashenvale|LVL|23|N|Scout the gazebo on Mystral Lake that overlooks the nearby Alliance outpost. No exact spot on the wiki. Dispatch 12 Befouled Water Elementals at Mystral Lake, due east of the Talondeep Path and southwest of Splintertree Post. (location: cmangos/tbc-db spawn of npc 3917)|
T Stonetalon Standstill|QID|25|M|74.0,60.6|Z|1440; Ashenvale|LVL|23|N|To Mastok Wrilehiss.|
A The Befouled Element|QID|1918|PRE|25|U|16408|M|48.4,69.6|Z|1440; Ashenvale|FACTION|Horde|N|From Befouled Water Globe; the item Befouled Water Globe starts it too. (point: the wiki's Tideress page)|
T The Befouled Element|QID|1918|M|74.0,60.6|Z|1440; Ashenvale|FACTION|Horde|N|To Mastok Wrilehiss.|
A Je'neu of the Earthen Ring|QID|824|PRE|1918|M|74.0,60.6|Z|1440; Ashenvale|FACTION|Horde|N|From Mastok Wrilehiss.|
A Trouble in the Deeps|QID|6562|M|47.0,64.0|Z|1442; Stonetalon Mountains|FACTION|Horde|LVL|17|N|From Tsunaman. (location: wiki revision 4625616)|
A The Orb of Soran'ruk|QID|1740|M|49.0,57.0|Z|1413; The Barrens|C|Warlock|LVL|20|N|From Doan Karhan. (location: wiki revision 2116748)|
A Baron Aquanis|QID|6922|U|16782|Z|221; Blackfathom Deeps|FACTION|Horde|LVL|21|N|Starts from the item Strange Water Globe. No exact spot on the wiki. Comes from Baron Aquanis. Baron Aquanis is a water elemental found in the Moonshrine Ruins of Blackfathom Deeps.|
C The Orb of Soran'ruk|QID|1740|QO|2|M|45.0,68.0|Z|1421; Silverpine Forest|C|Warlock|LVL|20|N|Large Soran'ruk Fragment|
D Enter Blackfathom Deeps|M|16.5,11.0|Z|1440; Ashenvale|N|The entrance to Blackfathom Deeps (The Zoram Strand, Ashenvale). (location: Blizzard Map table, where a ghost returns to the instance)|
T Je'neu of the Earthen Ring|QID|824|Z|221; Blackfathom Deeps|FACTION|Horde|N|To Je'neu Sancrea. Inside Blackfathom Deeps.|
T Trouble in the Deeps|QID|6562|Z|221; Blackfathom Deeps|FACTION|Horde|LVL|17|N|To Je'neu Sancrea. No exact spot on the wiki. Speak to Je'neu Sancrea in Ashenvale.|
A The Essence of Aku'Mai|QID|6563|PRE|6562|Z|221; Blackfathom Deeps|FACTION|Horde|LVL|17|N|From Je'neu Sancrea. Inside Blackfathom Deeps.|
C The Essence of Aku'Mai|QID|6563|QO|1|L|16784 20|Z|221; Blackfathom Deeps|FACTION|Horde|LVL|17|N|Sapphire of Aku'Mai (20). Inside Blackfathom Deeps.|
T The Essence of Aku'Mai|QID|6563|Z|221; Blackfathom Deeps|FACTION|Horde|LVL|17|N|To Je'neu Sancrea. No exact spot on the wiki. Bring 20 Sapphires of Aku'Mai to Je'neu Sancrea in Ashenvale.|
C The Orb of Soran'ruk|QID|1740|QO|1|L|6914 3|Z|221; Blackfathom Deeps|C|Warlock|LVL|20|N|Soran'ruk Fragment (3). No exact spot on the wiki. Comes from Twilight Acolyte. Twilight Acolytes are members of the Twilight's Hammer cult found in the Moonshrine Ruins in Blackfathom Deeps.|
A Allegiance to the Old Gods|QID|6565|PRE|6564|Z|221; Blackfathom Deeps|FACTION|Horde|LVL|20|N|From Je'neu Sancrea. Inside Blackfathom Deeps.|
C Allegiance to the Old Gods|QID|6565|QO|1|T|Lorgus Jett|M|58.1,90.7|Z|221; Blackfathom Deeps|FACTION|Horde|LVL|20|N|Lorgus Jett slain. No exact spot on the wiki. The wiki lists Lorgus Jett at Moonshrine Ruins, Blackfathom Deeps. (location: cmangos/tbc-db spawn of npc 12902)|
T Allegiance to the Old Gods|QID|6565|Z|221; Blackfathom Deeps|FACTION|Horde|LVL|20|N|To Je'neu Sancrea. No exact spot on the wiki. Kill Lorgus Jett in Blackfathom Deeps and then return to Je'neu Sancrea in Ashenvale.|
A Blackfathom Villainy|QID|6561|M|20.8,75.3|Z|221; Blackfathom Deeps|FACTION|Horde|LVL|18|N|From Argent Guard Thaelrid. No coordinates on the wiki; the quest is in Blackfathom Deeps. (location: cmangos/tbc-db spawn of npc 4787)|
C Blackfathom Villainy|QID|6561|QO|1|Z|221; Blackfathom Deeps|FACTION|Horde|LVL|18|N|Head of Kelris. No exact spot on the wiki. Comes from Twilight Lord Kelris. Twilight Lord Kelris is an orc boss found in the Moonshrine Sanctum of Blackfathom Deeps.|
A Amongst the Ruins|QID|6921|Z|221; Blackfathom Deeps|FACTION|Horde|LVL|21|N|From Je'neu Sancrea. Inside Blackfathom Deeps.|
C Amongst the Ruins|QID|6921|QO|1|Z|221; Blackfathom Deeps|FACTION|Horde|LVL|21|N|Fathom Core. Inside Blackfathom Deeps.|
T Amongst the Ruins|QID|6921|Z|221; Blackfathom Deeps|FACTION|Horde|LVL|21|N|To Je'neu Sancrea. No exact spot on the wiki. Bring the Fathom Core to Je'neu Sancrea at Zoram'gar Outpost, Ashenvale.|
T Baron Aquanis|QID|6922|Z|221; Blackfathom Deeps|FACTION|Horde|LVL|21|N|To Je'neu Sancrea. Inside Blackfathom Deeps.|
T The Orb of Soran'ruk|QID|1740|M|49.0,57.0|Z|1413; The Barrens|C|Warlock|LVL|20|N|To Doan Karhan. (location: wiki revision 2116748)|
T Blackfathom Villainy|QID|6561|M|71.0,34.2|Z|1456; Thunder Bluff|FACTION|Horde|LVL|18|N|To Bashana Runetotem.|
]==] })
R({ id="dungeon:tbc:stormwind-stockade:Alliance", name="Stormwind Stockade (Alliance)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1453, faction="Alliance", minlevel=21, maxlevel=29, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A The Unsent Letter|QID|373|U|2874|Z|291; The Deadmines|FACTION|Alliance|LVL|16|N|Starts from the item An Unsent Letter. (zone only: the wiki's An Unsent Letter page names where it drops, with no point)|
T The Unsent Letter|QID|373|M|49.2,30.3|Z|1453; Stormwind City|FACTION|Alliance|LVL|16|N|To Baros Alexston. (location: server spawn data and community quest database agree)|
A Bazil Thredd|QID|389|PRE|373|M|49.2,30.3|Z|1453; Stormwind City|FACTION|Alliance|LVL|16|N|From Baros Alexston. (location: server spawn data and community quest database agree)|
T Bazil Thredd|QID|389|M|41.1,58.1|Z|1453; Stormwind City|FACTION|Alliance|LVL|16|N|To Warden Thelwater. No exact spot on the wiki. Speak with Warden Thelwater in the Stockade. (location: cmangos/tbc-db spawn of npc 1719)|
A The Dark Iron War|QID|303|M|46.4,16.1|Z|1437; Wetlands|FACTION|Alliance|LVL|25|N|From Motley Garmason. (location: the wiki's Dun Modr page; Motley Garmason's own page has no point)|
C The Dark Iron War|QID|303|QO|1|T|Dark Iron Dwarf (mob)|M|48.9,17.4|Z|1437; Wetlands|FACTION|Alliance|LVL|25|N|Dark Iron Dwarf slain (10) No coordinates on the wiki; the quest is in Wetlands. (location: cmangos/tbc-db spawn of npc 1051)|
C The Dark Iron War|QID|303|QO|2|T|Dark Iron Tunneler|M|47.1,17.9|Z|1437; Wetlands|FACTION|Alliance|LVL|25|N|Dark Iron Tunneler slain (5) No coordinates on the wiki; the quest is in Wetlands. (location: cmangos/tbc-db spawn of npc 1053)|
C The Dark Iron War|QID|303|QO|3|T|Dark Iron Saboteur|M|46.4,16.1|Z|1437; Wetlands|FACTION|Alliance|LVL|25|N|Dark Iron Saboteur slain (5) (location: the wiki's Dun Modr page; Dark Iron Saboteur's own page has no point)|
C The Dark Iron War|QID|303|QO|4|T|Dark Iron Demolitionist|M|46.4,16.1|Z|1437; Wetlands|FACTION|Alliance|LVL|25|N|Dark Iron Demolitionist slain (5) (location: the wiki's Dun Modr page; Dark Iron Demolitionist's own page has no point)|
T The Dark Iron War|QID|303|M|46.4,16.1|Z|1437; Wetlands|FACTION|Alliance|LVL|25|N|To Motley Garmason. (location: the wiki's Dun Modr page; Motley Garmason's own page has no point)|
A What Comes Around...|QID|386|M|26.0,47.0|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|22|N|From Guard Berton.|
A Crime and Punishment|QID|377|M|71.9,47.8|Z|1431; Duskwood|FACTION|Alliance|LVL|22|N|From Councilman Millstipe. No exact spot on the wiki. Councilman Millstipe is a human located in Darkshire's town hall in Duskwood. (location: cmangos/tbc-db spawn of npc 270)|
A Quell The Uprising|QID|387|M|41.1,58.1|Z|1453; Stormwind City|FACTION|Alliance|LVL|22|N|From Warden Thelwater. No coordinates on the wiki; the quest is in Stormwind City. (location: cmangos/tbc-db spawn of npc 1719)|
A The Color of Blood|QID|388|M|73.4,50.7|Z|1453; Stormwind City|FACTION|Alliance|LVL|22|N|From Nikova Raskol. No exact spot on the wiki. Nikova Raskol is a human located in Old Town in Stormwind City. (location: cmangos/tbc-db spawn of npc 1721)|
A The Fury Runs Deep|QID|378|PRE|303|M|46.4,16.1|Z|1437; Wetlands|FACTION|Alliance|LVL|25|N|From Motley Garmason. (location: the wiki's Dun Modr page; Motley Garmason's own page has no point)|
A The Stockade Riots|QID|391|PRE|389|M|41.1,58.1|Z|1453; Stormwind City|FACTION|Alliance|LVL|16|N|From Warden Thelwater. No coordinates on the wiki; the quest is in Stormwind City. (location: cmangos/tbc-db spawn of npc 1719)|
D Enter Stormwind Stockade|M|39.6,53.9|Z|1453; Stormwind City|N|The entrance to Stormwind Stockade (Canals, Stormwind City). (location: Blizzard Map table, where a ghost returns to the instance)|
C What Comes Around...|QID|386|QO|1|Z|225; The Stockade|FACTION|Alliance|LVL|22|N|Head of Targorr. No exact spot on the wiki. Comes from Targorr the Dread. The wiki lists Targorr the Dread at Stormwind Stockade.|
C Crime and Punishment|QID|377|QO|1|Z|225; The Stockade|FACTION|Alliance|LVL|22|N|Hand of Dextren Ward. Inside Stormwind Stockade.|
C Quell The Uprising|QID|387|QO|1|T|Defias Prisoner|M|49.3,35.5|Z|1453; Stormwind City|FACTION|Alliance|LVL|22|N|Defias Prisoner slain (10). No exact spot on the wiki. The wiki lists Defias Prisoner at Stormwind Stockade. (location: cmangos/tbc-db spawn of npc 1706)|
C Quell The Uprising|QID|387|QO|2|T|Defias Convict|M|62.7,36.1|Z|1453; Stormwind City|FACTION|Alliance|LVL|22|N|Defias Convict slain (8). No exact spot on the wiki. The wiki lists Defias Convict at Stormwind Stockade. (location: cmangos/tbc-db spawn of npc 1711)|
C Quell The Uprising|QID|387|QO|3|T|Defias Insurgent|M|67.7,43.6|Z|1453; Stormwind City|FACTION|Alliance|LVL|22|N|Defias Insurgent slain (8). No exact spot on the wiki. The wiki lists Defias Insurgent at Stormwind Stockades. (location: cmangos/tbc-db spawn of npc 1715)|
C The Color of Blood|QID|388|QO|1|L|2909 10|Z|225; The Stockade|FACTION|Alliance|LVL|22|N|Red Wool Bandana (10). No exact spot on the wiki. Comes from Defias Captive. The wiki lists Defias Captive at Stormwind Stockade.|
C The Fury Runs Deep|QID|378|QO|1|Z|225; The Stockade|FACTION|Alliance|LVL|25|N|Head of Deepfury. No exact spot on the wiki. Comes from Kam Deepfury. The wiki lists Kam Deepfury at Stormwind Stockade.|
C The Stockade Riots|QID|391|QO|1|Z|225; The Stockade|FACTION|Alliance|LVL|16|N|Head of Bazil Thredd. No exact spot on the wiki. Comes from Bazil Thredd. The wiki lists Bazil Thredd at Stormwind Stockade.|
T What Comes Around...|QID|386|M|26.0,47.0|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|22|N|To Guard Berton.|
T Crime and Punishment|QID|377|M|71.9,47.8|Z|1431; Duskwood|FACTION|Alliance|LVL|22|N|To Councilman Millstipe. No exact spot on the wiki. Councilman Millstipe is a human located in Darkshire's town hall in Duskwood. (location: cmangos/tbc-db spawn of npc 270)|
T Quell The Uprising|QID|387|M|41.1,58.1|Z|1453; Stormwind City|FACTION|Alliance|LVL|22|N|To Warden Thelwater. No exact spot on the wiki. Warden Thelwater of Stormwind wants you to kill 10 Defias Prisoners, 8 Defias Convicts, and 8 Defias Insurgents in The Stockade. (location: cmangos/tbc-db spawn of npc 1719)|
T The Color of Blood|QID|388|M|73.4,50.7|Z|1453; Stormwind City|FACTION|Alliance|LVL|22|N|To Nikova Raskol. No exact spot on the wiki. Nikova Raskol is a human located in Old Town in Stormwind City. (location: cmangos/tbc-db spawn of npc 1721)|
T The Fury Runs Deep|QID|378|M|46.4,16.1|Z|1437; Wetlands|FACTION|Alliance|LVL|25|N|To Motley Garmason. (location: the wiki's Dun Modr page; Motley Garmason's own page has no point)|
T The Stockade Riots|QID|391|M|41.1,58.1|Z|1453; Stormwind City|FACTION|Alliance|LVL|16|N|To Warden Thelwater. No coordinates on the wiki; the quest is in Stormwind City. (location: cmangos/tbc-db spawn of npc 1719)|
A The Curious Visitor|QID|392|PRE|391|M|41.1,58.1|Z|1453; Stormwind City|FACTION|Alliance|LVL|16|N|From Warden Thelwater. No coordinates on the wiki; the quest is in Stormwind City. (location: cmangos/tbc-db spawn of npc 1719)|
T The Curious Visitor|QID|392|M|49.2,30.3|Z|1453; Stormwind City|FACTION|Alliance|LVL|16|N|To Baros Alexston. (location: server spawn data and community quest database agree)|
]==] })
R({ id="dungeon:tbc:razorfen-kraul:Alliance", name="Razorfen Kraul (Alliance)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1441, faction="Alliance", minlevel=23, maxlevel=31, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Lonebrow's Journal|QID|1100|U|5791|M|30.8,24.4|Z|1441; Thousand Needles|FACTION|Alliance|LVL|23|N|From Henrig Lonebrow's Journal; the item Henrig Lonebrow's Journal starts it too. (point: the wiki's Henrig Lonebrow's Journal page)|
C Lonebrow's Journal|QID|1100|FACTION|Alliance|LVL|23|N|Read Henrig Lonebrow's Journal. No exact spot on the wiki. Head west along the main road in Thousand Needles. Henrig Lonebrow's Journal can be found near the Great Lift in Thousand Needles.|
T Lonebrow's Journal|QID|1100|M|89.6,46.6|Z|1444; Feralas|FACTION|Alliance|LVL|23|N|To Falfindel Waywarder. (location: server spawn data and community quest database agree)|
A Blueleaf Tubers|QID|1221|M|62.4,37.6|Z|1413; The Barrens|LVL|20|N|From Mebok Mizzyrix. (location: wiki revision 5219429)|
A The Crone of the Kraul|QID|1101|PRE|1100|M|89.6,46.6|Z|1444; Feralas|FACTION|Alliance|LVL|23|N|From Falfindel Waywarder. (location: server spawn data and community quest database agree)|
D Enter Razorfen Kraul|M|27.9,16.8|Z|1441; Thousand Needles|N|The entrance to Razorfen Kraul (Southern Barrens). (location: Blizzard Map table, where a ghost returns to the instance)|
C Blueleaf Tubers|QID|1221|QO|1|L|5876 6|Z|301; Razorfen Kraul|LVL|20|N|Blueleaf Tuber (6). No exact spot on the wiki. Blueleaf Tuber can be discovered by using a Snufflenose Command Stick while a Snufflenose Gopher is summoned inside Razorfen Kraul.|
C Blueleaf Tubers|QID|1221|QO|2|M|62.4,37.6|Z|1413; The Barrens|LVL|20|N|Crate With Holes|
C Blueleaf Tubers|QID|1221|QO|3|M|62.0,37.0|Z|1413; The Barrens|LVL|20|N|Snufflenose Owner's Manual|
C Blueleaf Tubers|QID|1221|QO|4|M|62.4,37.6|Z|1413; The Barrens|LVL|20|N|Snufflenose Command Stick|
C The Crone of the Kraul|QID|1101|QO|1|M|23.7,31.3|Z|301; Razorfen Kraul|FACTION|Alliance|LVL|23|N|Razorflank's Medallion|
A Mortality Wanes|QID|1142|M|36.6,33.2|Z|301; Razorfen Kraul|FACTION|Alliance|LVL|25|N|From Heralath Fallowbrook. No coordinates on the wiki; the quest is in Razorfen Kraul. (location: cmangos/tbc-db spawn of npc 4510)|
C Mortality Wanes|QID|1142|QO|1|Z|301; Razorfen Kraul|FACTION|Alliance|LVL|25|N|Treshala's Pendant. No exact spot on the wiki. Find it p-p-please... and return it to Treshala in Darnassus...|
T Blueleaf Tubers|QID|1221|M|62.4,37.6|Z|1413; The Barrens|LVL|20|N|To Mebok Mizzyrix. (location: wiki revision 5219429)|
T The Crone of the Kraul|QID|1101|M|89.6,46.6|Z|1444; Feralas|FACTION|Alliance|LVL|23|N|To Falfindel Waywarder. (location: server spawn data and community quest database agree)|
T Mortality Wanes|QID|1142|M|69.0,67.0;63.0,57.0|Z|1457; Darnassus|FACTION|Alliance|LVL|25|N|To Treshala Fallowbrook.|
]==] })
R({ id="dungeon:tbc:razorfen-kraul:Horde", name="Razorfen Kraul (Horde)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1441, faction="Horde", minlevel=23, maxlevel=31, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Blueleaf Tubers|QID|1221|M|62.4,37.6|Z|1413; The Barrens|LVL|20|N|From Mebok Mizzyrix. (location: wiki revision 5219429)|
A Going, Going, Guano!|QID|1109|M|48.6,69.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|From Master Apothecary Faranell.|
A A Vengeful Fate|QID|1102|M|37.0,59.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|29|N|From Auld Stonespire. (location: wiki revision 4456031)|
D Enter Razorfen Kraul|M|27.9,16.8|Z|1441; Thousand Needles|N|The entrance to Razorfen Kraul (Southern Barrens). (location: Blizzard Map table, where a ghost returns to the instance)|
C Blueleaf Tubers|QID|1221|QO|1|L|5876 6|Z|301; Razorfen Kraul|LVL|20|N|Blueleaf Tuber (6). No exact spot on the wiki. Blueleaf Tuber can be discovered by using a Snufflenose Command Stick while a Snufflenose Gopher is summoned inside Razorfen Kraul.|
C Blueleaf Tubers|QID|1221|QO|2|M|62.4,37.6|Z|1413; The Barrens|LVL|20|N|Crate With Holes|
C Blueleaf Tubers|QID|1221|QO|3|M|62.0,37.0|Z|1413; The Barrens|LVL|20|N|Snufflenose Owner's Manual|
C Blueleaf Tubers|QID|1221|QO|4|M|62.4,37.6|Z|1413; The Barrens|LVL|20|N|Snufflenose Command Stick|
C Going, Going, Guano!|QID|1109|QO|1|M|40.9,88.3|Z|1413; The Barrens|FACTION|Horde|LVL|30|N|Kraul Guano (location: Blizzard map data for Razorfen Kraul; Kraul Bat's own page has no point)|
C A Vengeful Fate|QID|1102|QO|1|M|23.7,31.3|Z|301; Razorfen Kraul|FACTION|Horde|LVL|29|N|Razorflank's Heart|
T Blueleaf Tubers|QID|1221|M|62.4,37.6|Z|1413; The Barrens|LVL|20|N|To Mebok Mizzyrix. (location: wiki revision 5219429)|
T Going, Going, Guano!|QID|1109|M|48.6,69.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|To Master Apothecary Faranell.|
T A Vengeful Fate|QID|1102|M|37.0,59.0|Z|1456; Thunder Bluff|FACTION|Horde|LVL|29|N|To Auld Stonespire. (location: wiki revision 4456031)|
A Hearts of Zeal|QID|1113|PRE|1109|M|48.6,69.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|From Master Apothecary Faranell.|
C Hearts of Zeal|QID|1113|QO|1|L|5805 20|Z|302; Scarlet Monastery|FACTION|Horde|LVL|30|N|Heart of Zeal (20). No exact spot on the wiki. In the northeastern peaks of Tirisfal Glades lies the Scarlet Monastery.|
T Hearts of Zeal|QID|1113|M|48.6,69.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|To Master Apothecary Faranell.|
]==] })
R({ id="dungeon:tbc:gnomeregan:Alliance", name="Gnomeregan (Alliance)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1426, faction="Alliance", minlevel=24, maxlevel=32, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Grime-Encrusted Ring|QID|2945|U|9326|M|24.2,38.2|Z|1426; Dun Morogh|N|Starts from the item Grime-Encrusted Ring. (location: Blizzard map data for Gnomeregan; Dark Iron Agent's own page has no point)|
A Tinkmaster Overspark|QID|2923|M|41.3,31.2|Z|1453; Stormwind City|FACTION|Alliance|LVL|20|N|From Brother Sarno.|
A The Day After|QID|2927|M|69.2,50.6|Z|1455; Ironforge|FACTION|Alliance|LVL|20|N|From Gnoarn. No exact spot on the wiki. Gnoarn is a gnome quest giver located in Tinker Town in Ironforge. (location: cmangos/tbc-db spawn of npc 6569)|
A Castpipe's Task|QID|2931|M|59.0,67.0|Z|1442; Stonetalon Mountains|FACTION|Alliance|LVL|25|N|From Gaxim Rustfizzle. (location: wiki revision 707876)|
A A Fine Mess|QID|2904|M|24.2,38.2|Z|1426; Dun Morogh|LVL|22|N|From Kernobee. (location: Blizzard map data for Gnomeregan; Kernobee's own page has no point)|
A Klockmort's Essentials|QID|2925|M|59.5,45.4|Z|1457; Darnassus|FACTION|Alliance|LVL|24|N|From Mathiel. No exact spot on the wiki. Mathiel is a night elf quest giver located in the Warrior's Terrace in Darnassus. (location: cmangos/tbc-db spawn of npc 6142)|
A Gyrodrillmatic Excavationators|QID|2928|M|55.5,12.5|Z|1453; Stormwind City|FACTION|Alliance|LVL|20|N|From Shoni the Shilent. No exact spot on the wiki. Shoni the Shilent is a gnome quest giver located in the Dwarven District in Stormwind City. (location: cmangos/tbc-db spawn of npc 6579)|
A The Grand Betrayal|QID|2929|M|69.0,49.0|Z|1455; Ironforge|FACTION|Alliance|LVL|25|N|From High Tinker Mekkatorque. (location: wiki revision 2314792)|
D Enter Gnomeregan|M|17.7,39.2|Z|1426; Dun Morogh|N|The entrance to Gnomeregan (Northwestern Dun Morogh). (location: Blizzard Map table, where a ghost returns to the instance)|
C Grime-Encrusted Ring|QID|2945|QO|1|M|24.2,38.2|Z|1426; Dun Morogh|N|Grime-Encrusted Ring (location: Blizzard map data for Gnomeregan; Dark Iron Agent's own page has no point)|
C Grime-Encrusted Ring|QID|2945|QO|2|Z|226; Gnomeregan|N|3. Inside Gnomeregan.|
T Grime-Encrusted Ring|QID|2945|M|42.7,66.0|Z|226; Gnomeregan|N|To Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 142487)|
A Return of the Ring|QID|2947|PRE|2945|M|42.7,66.0|Z|226; Gnomeregan|FACTION|Alliance|N|From Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 142487)|
C Return of the Ring|QID|2947|FACTION|Alliance|Z|226; Gnomeregan|N|You may either keep the ring, or you may find the person responsible for the imprint and engravings on the inside of the band.|
A The Sparklematic 5200!|QID|2951|M|42.7,66.0|Z|226; Gnomeregan|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 142487)|
C The Sparklematic 5200!|QID|2951|QO|1|M|20.9,36.0|Z|1426; Dun Morogh|N|Required Money: 3 No coordinates on the wiki. (location: community quest database spawn of npc 6213, drops item 9308)|
C The Sparklematic 5200!|QID|2951|QO|2|Z|226; Gnomeregan|N|Grime-Encrusted Object. No exact spot on the wiki. Comes from Barkeep Hann. Barkeep Hann is a human drink vendor located in Scarlet Raven Tavern of Darkshire in Duskwood.|
T The Sparklematic 5200!|QID|2951|M|42.7,66.0|Z|226; Gnomeregan|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 142487)|
A The Sparklematic 5200!|QID|2952|PRE|2951;4601;4602|M|42.7,66.0|Z|226; Gnomeregan|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 142487)|
T The Sparklematic 5200!|QID|2952|M|42.7,66.0|Z|226; Gnomeregan|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 142487)|
A The Sparklematic 5200!|QID|4601|M|63.1,68.0|Z|227; Gnomeregan|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 175084)|
C The Sparklematic 5200!|QID|4601|QO|1|M|20.9,36.0|Z|1426; Dun Morogh|N|Required Money: 3 No coordinates on the wiki. (location: community quest database spawn of npc 6213, drops item 9308)|
C The Sparklematic 5200!|QID|4601|QO|2|Z|226; Gnomeregan|N|Grime-Encrusted Object. No exact spot on the wiki. Comes from Barkeep Hann. Barkeep Hann is a human drink vendor located in Scarlet Raven Tavern of Darkshire in Duskwood.|
T The Sparklematic 5200!|QID|4601|M|63.1,68.0|Z|227; Gnomeregan|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 175084)|
A The Sparklematic 5200!|QID|4602|M|39.9,61.6|Z|226; Gnomeregan|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 175085)|
C The Sparklematic 5200!|QID|4602|QO|1|M|20.9,36.0|Z|1426; Dun Morogh|N|Required Money: 3 No coordinates on the wiki. (location: community quest database spawn of npc 6213, drops item 9308)|
C The Sparklematic 5200!|QID|4602|QO|2|Z|226; Gnomeregan|N|Grime-Encrusted Object. No exact spot on the wiki. Comes from Barkeep Hann. Barkeep Hann is a human drink vendor located in Scarlet Raven Tavern of Darkshire in Duskwood.|
T The Sparklematic 5200!|QID|4602|M|39.9,61.6|Z|226; Gnomeregan|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 175085)|
A The Sparklematic 5200!|QID|4605|PRE|2951;4601;4602|M|63.1,68.0|Z|227; Gnomeregan|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 175084)|
T The Sparklematic 5200!|QID|4605|M|63.1,68.0|Z|227; Gnomeregan|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 175084)|
A The Sparklematic 5200!|QID|4606|PRE|2951;4601;4602|M|39.9,61.6|Z|226; Gnomeregan|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 175085)|
T The Sparklematic 5200!|QID|4606|M|39.9,61.6|Z|226; Gnomeregan|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 175085)|
T Tinkmaster Overspark|QID|2923|M|70.6,50.0|Z|1455; Ironforge|FACTION|Alliance|LVL|20|N|To Tinkmaster Overspark.|
A Save Techbot's Brain!|QID|2922|PRE|2923|M|70.6,50.0|Z|1455; Ironforge|FACTION|Alliance|LVL|20|N|From Tinkmaster Overspark.|
C Save Techbot's Brain!|QID|2922|QO|1|M|24.2,38.2|Z|1426; Dun Morogh|FACTION|Alliance|LVL|20|N|Techbot's Memory Core (location: Blizzard map data for Gnomeregan; Techbot's own page has no point)|
C A Fine Mess|QID|2904|QO|1|Z|226; Gnomeregan|LVL|22|N|Kernobee Rescue. Inside Gnomeregan.|
C Gyrodrillmatic Excavationators|QID|2928|QO|1|L|9309 24|Z|226; Gnomeregan|FACTION|Alliance|LVL|20|N|Robo-Mechanical Guts (24). Inside Gnomeregan.|
C The Grand Betrayal|QID|2929|QO|1|T|Mekgineer Thermaplugg|Z|226; Gnomeregan|FACTION|Alliance|LVL|25|N|Mekgineer Thermaplugg slain. Inside Gnomeregan.|
T The Day After|QID|2927|M|45.0,49.0|Z|1426; Dun Morogh|FACTION|Alliance|LVL|20|N|To Ozzie Togglevolt.|
T Castpipe's Task|QID|2931|M|69.8,48.1|Z|1455; Ironforge|FACTION|Alliance|LVL|25|N|To Master Mechanic Castpipe. No exact spot on the wiki. Master Mechanic Castpipe is a gnome quest giver located in Tinker Town in Ironforge. (location: cmangos/tbc-db spawn of npc 7950)|
T A Fine Mess|QID|2904|M|27.6,77.5|Z|1434; Stranglethorn Vale|LVL|22|N|To Scooty. (location: the wiki's Grom'gol Base Camp page; Scooty's own page has no point) (location: server spawn data and community quest database agree)|
T Klockmort's Essentials|QID|2925|M|67.0,46.0|Z|1455; Ironforge|FACTION|Alliance|LVL|24|N|To Klockmort Spannerspan.|
T Gyrodrillmatic Excavationators|QID|2928|M|55.5,12.5|Z|1453; Stormwind City|FACTION|Alliance|LVL|20|N|To Shoni the Shilent. No exact spot on the wiki. Shoni the Shilent is a gnome quest giver located in the Dwarven District in Stormwind City. (location: cmangos/tbc-db spawn of npc 6579)|
T The Grand Betrayal|QID|2929|M|69.0,49.0|Z|1455; Ironforge|FACTION|Alliance|LVL|25|N|To High Tinker Mekkatorque. (location: wiki revision 2314792)|
T Return of the Ring|QID|2947|M|36.0,4.0|Z|1455; Ironforge|FACTION|Alliance|N|To Talvash del Kissel.|
T Save Techbot's Brain!|QID|2922|M|70.6,50.0|Z|1455; Ironforge|FACTION|Alliance|LVL|20|N|To Tinkmaster Overspark.|
A Gnogaine|QID|2926|PRE|2927|M|45.0,49.0|Z|1426; Dun Morogh|FACTION|Alliance|LVL|20|N|From Ozzie Togglevolt.|
A Essential Artificials|QID|2924|PRE|2925|M|67.0,46.0|Z|1455; Ironforge|FACTION|Alliance|LVL|24|N|From Klockmort Spannerspan.|
A Data Rescue|QID|2930|PRE|2931|M|69.8,48.1|Z|1455; Ironforge|FACTION|Alliance|LVL|25|N|From Master Mechanic Castpipe. No exact spot on the wiki. Master Mechanic Castpipe is a gnome quest giver located in Tinker Town in Ironforge. (location: cmangos/tbc-db spawn of npc 7950)|
D Enter Gnomeregan again|M|17.7,39.2|Z|1426; Dun Morogh|N|The entrance to Gnomeregan (Northwestern Dun Morogh). (location: Blizzard Map table, where a ghost returns to the instance)|
C Gnogaine|QID|2926|QO|1|U|9283|M|24.2,38.2|Z|1426; Dun Morogh|FACTION|Alliance|LVL|20|N|Full Leaden Collection Phial (location: Blizzard map data for Gnomeregan; Irradiated Invader's own page has no point)|
C Essential Artificials|QID|2924|QO|1|L|9278 12|Z|226; Gnomeregan|FACTION|Alliance|LVL|24|N|Essential Artificial (12). No exact spot on the wiki. Comes from Artificial Extrapolator. Artificial Extrapolators are found in Gnomeregan.|
C Data Rescue|QID|2930|QO|1|Z|226; Gnomeregan|FACTION|Alliance|LVL|25|N|Prismatic Punch Card. Inside Gnomeregan.|
T Gnogaine|QID|2926|M|45.0,49.0|Z|1426; Dun Morogh|FACTION|Alliance|LVL|20|N|To Ozzie Togglevolt.|
T Essential Artificials|QID|2924|M|67.0,46.0|Z|1455; Ironforge|FACTION|Alliance|LVL|24|N|To Klockmort Spannerspan.|
T Data Rescue|QID|2930|M|69.8,48.1|Z|1455; Ironforge|FACTION|Alliance|LVL|25|N|To Master Mechanic Castpipe. No exact spot on the wiki. Master Mechanic Castpipe is a gnome quest giver located in Tinker Town in Ironforge. (location: cmangos/tbc-db spawn of npc 7950)|
A The Only Cure is More Green Glow|QID|2962|PRE|2926|M|45.0,49.0|Z|1426; Dun Morogh|FACTION|Alliance|LVL|20|N|From Ozzie Togglevolt.|
D Enter Gnomeregan a third time|M|17.7,39.2|Z|1426; Dun Morogh|N|The entrance to Gnomeregan (Northwestern Dun Morogh). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Only Cure is More Green Glow|QID|2962|QO|1|U|9364|Z|226; Gnomeregan|FACTION|Alliance|LVL|20|N|High Potency Radioactive Fallout. No exact spot on the wiki. The Hall of Gears is the first circular room inside the front entrance.|
T The Only Cure is More Green Glow|QID|2962|M|45.0,49.0|Z|1426; Dun Morogh|FACTION|Alliance|LVL|20|N|To Ozzie Togglevolt.|
A Gnome Improvement|QID|2948|PRE|2947|M|36.0,4.0|Z|1455; Ironforge|FACTION|Alliance|N|From Talvash del Kissel.|
C Gnome Improvement|QID|2948|QO|1|U|9362|Z|1455; Ironforge|FACTION|Alliance|N|Required Money: 30 No coordinates on the wiki; the quest is in Ironforge.|
C Gnome Improvement|QID|2948|QO|2|Z|1455; Ironforge|FACTION|Alliance|N|Moss Agate No coordinates on the wiki; the quest is in Ironforge.|
C Gnome Improvement|QID|2948|QO|3|Z|1455; Ironforge|FACTION|Alliance|N|Silver Bar No coordinates on the wiki; the quest is in Ironforge.|
T Gnome Improvement|QID|2948|M|36.0,4.0|Z|1455; Ironforge|FACTION|Alliance|N|To Talvash del Kissel.|
]==] })
R({ id="dungeon:tbc:gnomeregan:Horde", name="Gnomeregan (Horde)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1426, faction="Horde", minlevel=24, maxlevel=32, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Grime-Encrusted Ring|QID|2945|U|9326|M|24.2,38.2|Z|1426; Dun Morogh|N|Starts from the item Grime-Encrusted Ring. (location: Blizzard map data for Gnomeregan; Dark Iron Agent's own page has no point)|
A A Fine Mess|QID|2904|M|24.2,38.2|Z|1426; Dun Morogh|LVL|22|N|From Kernobee. (location: Blizzard map data for Gnomeregan; Kernobee's own page has no point)|
A Rig Wars|QID|2841|M|81.6,8.5;57.8,47.7|Z|1454; Orgrimmar|FACTION|Horde|LVL|25|N|From Nogg.|
A Chief Engineer Scooty|QID|2842|M|75.0,25.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|20|N|From Sovik. (location: wiki revision 4165611)|
D Enter Gnomeregan|M|17.7,39.2|Z|1426; Dun Morogh|N|The entrance to Gnomeregan (Northwestern Dun Morogh). (location: Blizzard Map table, where a ghost returns to the instance)|
C Grime-Encrusted Ring|QID|2945|QO|1|M|24.2,38.2|Z|1426; Dun Morogh|N|Grime-Encrusted Ring (location: Blizzard map data for Gnomeregan; Dark Iron Agent's own page has no point)|
C Grime-Encrusted Ring|QID|2945|QO|2|Z|226; Gnomeregan|N|3. Inside Gnomeregan.|
T Grime-Encrusted Ring|QID|2945|M|42.7,66.0|Z|226; Gnomeregan|N|To Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 142487)|
A Return of the Ring|QID|2949|PRE|2945|M|42.7,66.0|Z|226; Gnomeregan|FACTION|Horde|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 142487)|
C Return of the Ring|QID|2949|FACTION|Horde|Z|226; Gnomeregan|N|You may either keep the ring, or you may find the person responsible for the imprint and engravings on the inside of the band.|
A The Sparklematic 5200!|QID|2951|M|42.7,66.0|Z|226; Gnomeregan|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 142487)|
C The Sparklematic 5200!|QID|2951|QO|1|M|20.9,36.0|Z|1426; Dun Morogh|N|Required Money: 3 No coordinates on the wiki. (location: community quest database spawn of npc 6213, drops item 9308)|
C The Sparklematic 5200!|QID|2951|QO|2|Z|226; Gnomeregan|N|Grime-Encrusted Object. No exact spot on the wiki. Comes from Barkeep Hann. Barkeep Hann is a human drink vendor located in Scarlet Raven Tavern of Darkshire in Duskwood.|
T The Sparklematic 5200!|QID|2951|M|42.7,66.0|Z|226; Gnomeregan|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 142487)|
A The Sparklematic 5200!|QID|2952|PRE|2951;4601;4602|M|42.7,66.0|Z|226; Gnomeregan|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 142487)|
T The Sparklematic 5200!|QID|2952|M|42.7,66.0|Z|226; Gnomeregan|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 142487)|
A The Sparklematic 5200!|QID|4601|M|63.1,68.0|Z|227; Gnomeregan|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 175084)|
C The Sparklematic 5200!|QID|4601|QO|1|M|20.9,36.0|Z|1426; Dun Morogh|N|Required Money: 3 No coordinates on the wiki. (location: community quest database spawn of npc 6213, drops item 9308)|
C The Sparklematic 5200!|QID|4601|QO|2|Z|226; Gnomeregan|N|Grime-Encrusted Object. No exact spot on the wiki. Comes from Barkeep Hann. Barkeep Hann is a human drink vendor located in Scarlet Raven Tavern of Darkshire in Duskwood.|
T The Sparklematic 5200!|QID|4601|M|63.1,68.0|Z|227; Gnomeregan|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 175084)|
A The Sparklematic 5200!|QID|4602|M|39.9,61.6|Z|226; Gnomeregan|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 175085)|
C The Sparklematic 5200!|QID|4602|QO|1|M|20.9,36.0|Z|1426; Dun Morogh|N|Required Money: 3 No coordinates on the wiki. (location: community quest database spawn of npc 6213, drops item 9308)|
C The Sparklematic 5200!|QID|4602|QO|2|Z|226; Gnomeregan|N|Grime-Encrusted Object. No exact spot on the wiki. Comes from Barkeep Hann. Barkeep Hann is a human drink vendor located in Scarlet Raven Tavern of Darkshire in Duskwood.|
T The Sparklematic 5200!|QID|4602|M|39.9,61.6|Z|226; Gnomeregan|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 175085)|
A The Sparklematic 5200!|QID|4605|PRE|2951;4601;4602|M|63.1,68.0|Z|227; Gnomeregan|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 175084)|
T The Sparklematic 5200!|QID|4605|M|63.1,68.0|Z|227; Gnomeregan|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 175084)|
A The Sparklematic 5200!|QID|4606|PRE|2951;4601;4602|M|39.9,61.6|Z|226; Gnomeregan|N|From The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 175085)|
T The Sparklematic 5200!|QID|4606|M|39.9,61.6|Z|226; Gnomeregan|N|To The Sparklematic 5200. No exact spot on the wiki. The Sparklematic 5200 is a slot-machine-like contraption in the Clean Zone of Gnomeregan, used to wash the grime off of Grime-Encrusted Objects. (location: cmangos/tbc-db spawn of object 175085)|
C A Fine Mess|QID|2904|QO|1|Z|226; Gnomeregan|LVL|22|N|Kernobee Rescue. Inside Gnomeregan.|
C Rig Wars|QID|2841|QO|1|Z|226; Gnomeregan|FACTION|Horde|LVL|25|N|Rig Blueprints. No exact spot on the wiki. Comes from Thermaplugg's Safe. Thermaplugg's Safe is located in Gnomeregan.|
C Rig Wars|QID|2841|QO|2|Z|226; Gnomeregan|FACTION|Horde|LVL|25|N|Thermaplugg's Safe Combination. No exact spot on the wiki. Comes from Mekgineer Thermaplugg. The wiki lists Mekgineer Thermaplugg at Tinkers' Court, Gnomeregan.|
T A Fine Mess|QID|2904|M|27.6,77.5|Z|1434; Stranglethorn Vale|LVL|22|N|To Scooty. (location: the wiki's Grom'gol Base Camp page; Scooty's own page has no point) (location: server spawn data and community quest database agree)|
T Rig Wars|QID|2841|M|81.6,8.5;57.8,47.7|Z|1454; Orgrimmar|FACTION|Horde|LVL|25|N|To Nogg.|
T Chief Engineer Scooty|QID|2842|M|27.6,77.5|Z|1434; Stranglethorn Vale|FACTION|Horde|LVL|20|N|To Scooty. (location: the wiki's Grom'gol Base Camp page; Scooty's own page has no point) (location: server spawn data and community quest database agree)|
T Return of the Ring|QID|2949|M|81.6,8.5;57.8,47.7|Z|1454; Orgrimmar|FACTION|Horde|N|To Nogg.|
A Gnomer-gooooone!|QID|2843|PRE|2842|M|27.6,77.5|Z|1434; Stranglethorn Vale|FACTION|Horde|LVL|20|N|From Scooty. (location: the wiki's Grom'gol Base Camp page; Scooty's own page has no point) (location: server spawn data and community quest database agree)|
D Enter Gnomeregan again|M|17.7,39.2|Z|1426; Dun Morogh|N|The entrance to Gnomeregan (Northwestern Dun Morogh). (location: Blizzard Map table, where a ghost returns to the instance)|
C Gnomer-gooooone!|QID|2843|QO|1|Z|226; Gnomeregan|FACTION|Horde|LVL|20|N|Goblin Transponder. Inside Gnomeregan.|
T Gnomer-gooooone!|QID|2843|M|27.6,77.5|Z|1434; Stranglethorn Vale|FACTION|Horde|LVL|20|N|To Scooty. (location: the wiki's Grom'gol Base Camp page; Scooty's own page has no point) (location: server spawn data and community quest database agree)|
A Nogg's Ring Redo|QID|2950|PRE|2949|M|76.0,25.4;57.8,47.7|Z|1454; Orgrimmar|FACTION|Horde|N|From Nogg. (location: server spawn data and community quest database agree)|
C Nogg's Ring Redo|QID|2950|QO|1|U|9362|Z|1454; Orgrimmar|FACTION|Horde|N|Silver Bar No coordinates on the wiki; the quest is in Orgrimmar.|
C Nogg's Ring Redo|QID|2950|QO|2|Z|1454; Orgrimmar|FACTION|Horde|N|Moss Agate No coordinates on the wiki; the quest is in Orgrimmar.|
C Nogg's Ring Redo|QID|2950|QO|3|Z|1454; Orgrimmar|FACTION|Horde|N|30 No coordinates on the wiki; the quest is in Orgrimmar.|
T Nogg's Ring Redo|QID|2950|M|81.6,8.5;57.8,47.7|Z|1454; Orgrimmar|FACTION|Horde|N|To Nogg.|
]==] })
R({ id="dungeon:tbc:scarlet-monastery:Alliance", name="Scarlet Monastery (Alliance)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1420, faction="Alliance", minlevel=28, maxlevel=36, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Brother Anton|QID|6141|M|42.5,24.3|Z|1453; Stormwind City|FACTION|Alliance|LVL|34|N|From Brother Crowley.|
T Brother Anton|QID|6141|M|66.5,7.9|Z|1443; Desolace|FACTION|Alliance|LVL|34|N|To Brother Anton. (location: server spawn data and community quest database agree)|
A Down the Scarlet Path|QID|261|PRE|6141|M|66.5,7.9|Z|1443; Desolace|FACTION|Alliance|LVL|34|N|From Brother Anton. (location: server spawn data and community quest database agree)|
C Down the Scarlet Path|QID|261|QO|1|T|Undead Ravager|M|58.3,90.1|Z|1443; Desolace|FACTION|Alliance|LVL|34|N|Undead Ravager slain (30) (location: wiki revision 2429838)|
T Down the Scarlet Path|QID|261|M|66.5,7.9|Z|1443; Desolace|FACTION|Alliance|LVL|34|N|To Brother Anton. (location: server spawn data and community quest database agree)|
A Down the Scarlet Path|QID|1052|PRE|261|M|66.5,7.9|Z|1443; Desolace|FACTION|Alliance|LVL|34|N|From Brother Anton. (location: server spawn data and community quest database agree)|
T Down the Scarlet Path|QID|1052|M|51.5,58.4|Z|1424; Hillsbrad Foothills|FACTION|Alliance|LVL|34|N|To Raleigh the Devout. No exact spot on the wiki. Raleigh the Devout is a human quest giver located in Southshore in the Hillsbrad Foothills. (location: cmangos/tbc-db spawn of npc 3980)|
A Mythology of the Titans|QID|1050|M|75.0,12.5|Z|1455; Ironforge|FACTION|Alliance|LVL|28|N|From Librarian Mae Paledust. No exact spot on the wiki. Librarian Mae Paledust is a dwarf quest giver located in the Library in the Hall of Explorers in Ironforge. (location: cmangos/tbc-db spawn of npc 3979)|
A In the Name of the Light|QID|1053|PRE|1052|M|51.5,58.4|Z|1424; Hillsbrad Foothills|FACTION|Alliance|LVL|34|N|From Raleigh the Devout. No exact spot on the wiki. Raleigh the Devout is a human quest giver located in Southshore in the Hillsbrad Foothills. (location: cmangos/tbc-db spawn of npc 3980)|
D Enter Scarlet Monastery|M|85.1,31.4|Z|1420; Tirisfal Glades|N|The entrance to Scarlet Monastery (Scarlet Monastery, Tirisfal Glades). (location: Blizzard Map table, where a ghost returns to the instance)|
C Mythology of the Titans|QID|1050|QO|1|Z|302; Scarlet Monastery|FACTION|Alliance|LVL|28|N|Mythology of the Titans. Inside Scarlet Monastery.|
C In the Name of the Light|QID|1053|QO|1|T|High Inquisitor Whitemane (Classic)|Z|302; Scarlet Monastery|FACTION|Alliance|LVL|34|N|High Inquisitor Whitemane slain. Inside Scarlet Monastery.|
C In the Name of the Light|QID|1053|QO|2|T|Scarlet Commander Mograine|Z|302; Scarlet Monastery|FACTION|Alliance|LVL|34|N|Scarlet Commander Mograine slain. Inside Scarlet Monastery.|
C In the Name of the Light|QID|1053|QO|3|T|Herod|Z|302; Scarlet Monastery|FACTION|Alliance|LVL|34|N|Herod slain. Inside Scarlet Monastery.|
C In the Name of the Light|QID|1053|QO|4|T|Houndmaster Loksey|Z|302; Scarlet Monastery|FACTION|Alliance|LVL|34|N|Houndmaster Loksey slain. Inside Scarlet Monastery.|
T Mythology of the Titans|QID|1050|M|75.0,12.5|Z|1455; Ironforge|FACTION|Alliance|LVL|28|N|To Librarian Mae Paledust. No exact spot on the wiki. Librarian Mae Paledust is a dwarf quest giver located in the Library in the Hall of Explorers in Ironforge. (location: cmangos/tbc-db spawn of npc 3979)|
T In the Name of the Light|QID|1053|M|51.5,58.4|Z|1424; Hillsbrad Foothills|FACTION|Alliance|LVL|34|N|To Raleigh the Devout. No exact spot on the wiki. Raleigh the Devout is a human quest giver located in Southshore in the Hillsbrad Foothills. (location: cmangos/tbc-db spawn of npc 3980)|
]==] })
R({ id="dungeon:tbc:scarlet-monastery:Horde", name="Scarlet Monastery (Horde)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1420, faction="Horde", minlevel=28, maxlevel=36, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Test of Faith|QID|1149|M|53.9,41.5|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|From Dorn Plainstalker. No exact spot on the wiki. Dorn Plainstalker is a tauren quest giver located in the Weathered Nook in Thousand Needles. (location: cmangos/tbc-db spawn of npc 2986)|
C Test of Faith|QID|1149|M|26.4,32.9|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|If you have faith, leap from the planks overlooking Thousand Needles. (location: community quest database spawn of quest area 1149)|
T Test of Faith|QID|1149|M|53.9,41.5|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|To Dorn Plainstalker. No exact spot on the wiki. Dorn Plainstalker is a tauren quest giver located in the Weathered Nook in Thousand Needles. (location: cmangos/tbc-db spawn of npc 2986)|
A Test of Endurance|QID|1150|PRE|1149|M|53.9,41.5|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|From Dorn Plainstalker. No exact spot on the wiki. Dorn Plainstalker is a tauren quest giver located in the Weathered Nook in Thousand Needles. (location: cmangos/tbc-db spawn of npc 2986)|
C Test of Endurance|QID|1150|QO|1|M|28.0,48.0|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|Grenka's Claw|
T Test of Endurance|QID|1150|M|53.9,41.5|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|To Dorn Plainstalker. No exact spot on the wiki. Dorn Plainstalker is a tauren quest giver located in the Weathered Nook in Thousand Needles. (location: cmangos/tbc-db spawn of npc 2986)|
A Test of Strength|QID|1151|PRE|1150|M|53.9,41.5|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|From Dorn Plainstalker. No exact spot on the wiki. Dorn Plainstalker is a tauren quest giver located in the Weathered Nook in Thousand Needles. (location: cmangos/tbc-db spawn of npc 2986)|
C Test of Strength|QID|1151|QO|1|M|17.1,38.1|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|Fragments of Rok'Alim. No exact spot on the wiki. Rok'Alim the Pounder roams the north-western part of Thousand Needles, south of the main road. (location: community quest database spawn of npc 4499, drops item 5844)|
T Test of Strength|QID|1151|M|53.9,41.5|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|To Dorn Plainstalker. No exact spot on the wiki. Dorn Plainstalker is a tauren quest giver located in the Weathered Nook in Thousand Needles. (location: cmangos/tbc-db spawn of npc 2986)|
A Test of Lore|QID|1152|PRE|1151|M|53.9,41.5|Z|1441; Thousand Needles|FACTION|Horde|LVL|25|N|From Dorn Plainstalker. No exact spot on the wiki. Dorn Plainstalker is a tauren quest giver located in the Weathered Nook in Thousand Needles. (location: cmangos/tbc-db spawn of npc 2986)|
T Test of Lore|QID|1152|M|78.8,45.7|Z|1442; Stonetalon Mountains|FACTION|Horde|LVL|25|N|To Braug Dimspirit. No exact spot on the wiki. Braug Dimspirit is a tauren shaman located just southeast of the Talondeep Path in the Stonetalon Mountains. (location: cmangos/tbc-db spawn of npc 4489)|
A Test of Lore|QID|1154|PRE|1152|M|78.8,45.7|Z|1442; Stonetalon Mountains|FACTION|Horde|LVL|25|N|From Braug Dimspirit. No exact spot on the wiki. Braug Dimspirit is a tauren shaman located just southeast of the Talondeep Path in the Stonetalon Mountains. (location: cmangos/tbc-db spawn of npc 4489)|
C Test of Lore|QID|1154|QO|1|M|75.5,74.4|Z|1440; Ashenvale|FACTION|Horde|LVL|25|N|Legacy of the Aspects|
T Test of Lore|QID|1154|M|78.8,45.7|Z|1442; Stonetalon Mountains|FACTION|Horde|LVL|25|N|To Braug Dimspirit. No exact spot on the wiki. Braug Dimspirit is a tauren shaman located just southeast of the Talondeep Path in the Stonetalon Mountains. (location: cmangos/tbc-db spawn of npc 4489)|
A Test of Lore|QID|6627|PRE|1154|M|78.8,45.7|Z|1442; Stonetalon Mountains|FACTION|Horde|LVL|27|N|From Braug Dimspirit. No exact spot on the wiki. Braug Dimspirit is a tauren shaman located just southeast of the Talondeep Path in the Stonetalon Mountains. (location: cmangos/tbc-db spawn of npc 4489)|
C Test of Lore|QID|6627|M|78.8,45.7|Z|1442; Stonetalon Mountains|FACTION|Horde|LVL|27|N|Answer Braug Dimspirit's question successfully and then speak to him again. He will remain in Stonetalon Mountains when you are ready. (location: community quest database spawn of npc 4489)|
T Test of Lore|QID|6627|M|78.8,45.7|Z|1442; Stonetalon Mountains|FACTION|Horde|LVL|27|N|To Braug Dimspirit. No exact spot on the wiki. Braug Dimspirit is a tauren shaman located just southeast of the Talondeep Path in the Stonetalon Mountains. (location: cmangos/tbc-db spawn of npc 4489)|
A Test of Lore|QID|1159|PRE|6627|M|78.8,45.7|Z|1442; Stonetalon Mountains|FACTION|Horde|LVL|26|N|From Braug Dimspirit. No exact spot on the wiki. Braug Dimspirit is a tauren shaman located just southeast of the Talondeep Path in the Stonetalon Mountains. (location: cmangos/tbc-db spawn of npc 4489)|
T Test of Lore|QID|1159|M|57.6,65.6|Z|1458; Undercity|FACTION|Horde|LVL|26|N|To Parqual Fintallas.|
A Going, Going, Guano!|QID|1109|M|48.6,69.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|From Master Apothecary Faranell.|
C Going, Going, Guano!|QID|1109|QO|1|M|40.9,88.3|Z|1413; The Barrens|FACTION|Horde|LVL|30|N|Kraul Guano (location: Blizzard map data for Razorfen Kraul; Kraul Bat's own page has no point)|
T Going, Going, Guano!|QID|1109|M|48.6,69.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|To Master Apothecary Faranell.|
A Hearts of Zeal|QID|1113|PRE|1109|M|48.6,69.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|From Master Apothecary Faranell.|
A Test of Lore|QID|1160|PRE|1159|M|57.6,65.6|Z|1458; Undercity|FACTION|Horde|LVL|28|N|From Parqual Fintallas.|
A Compendium of the Fallen|QID|1049|M|34.4,46.9|Z|1456; Thunder Bluff|FACTION|Horde|LVL|28|N|From Sage Truthseeker. No exact spot on the wiki. Sage Truthseeker is a tauren located on the lower rise in Thunder Bluff. (location: cmangos/tbc-db spawn of npc 3978)|
D Enter Scarlet Monastery|M|85.1,31.4|Z|1420; Tirisfal Glades|N|The entrance to Scarlet Monastery (Scarlet Monastery, Tirisfal Glades). (location: Blizzard Map table, where a ghost returns to the instance)|
A Vorrel's Revenge|QID|1051|M|72.3,59.0|Z|302; Scarlet Monastery|FACTION|Horde|LVL|25|N|From Vorrel Sengutz. No exact spot on the wiki. Vorrel Sengutz is a Forsaken quest giver found in the Scarlet Monastery Graveyard. (location: cmangos/tbc-db spawn of npc 3981)|
C Vorrel's Revenge|QID|1051|QO|1|M|32.3,32.8|Z|1416; Alterac Mountains|FACTION|Horde|LVL|25|N|Vorrel's Wedding Ring. No exact spot on the wiki. Comes from Nancy Vishas. Nancy Vishas is a human found in a small house on the Misty Shore of Lordamere Lake in the Alterac Mountains. (location: community quest database spawn of npc 3984, drops item 5538)|
C Hearts of Zeal|QID|1113|QO|1|L|5805 20|Z|302; Scarlet Monastery|FACTION|Horde|LVL|30|N|Heart of Zeal (20). No exact spot on the wiki. In the northeastern peaks of Tirisfal Glades lies the Scarlet Monastery.|
C Test of Lore|QID|1160|QO|1|Z|302; Scarlet Monastery|FACTION|Horde|LVL|28|N|Beginnings of the Undead Threat. No exact spot on the wiki. Beginnings of the Undead Threat is a book in the Scarlet Monastery Library which describes the events that led to the rise of the Lich King Ner'zhul.|
A Into The Scarlet Monastery|QID|1048|Z|302; Scarlet Monastery|FACTION|Horde|LVL|30|N|From Varimathras. Inside Scarlet Monastery.|
C Into The Scarlet Monastery|QID|1048|QO|1|Z|302; Scarlet Monastery|FACTION|Horde|LVL|30|N|slain. Inside Scarlet Monastery.|
C Into The Scarlet Monastery|QID|1048|QO|2|T|Scarlet Commander Mograine|Z|302; Scarlet Monastery|FACTION|Horde|LVL|30|N|Scarlet Commander Mograine slain. Inside Scarlet Monastery.|
C Into The Scarlet Monastery|QID|1048|QO|3|T|Herod|Z|302; Scarlet Monastery|FACTION|Horde|LVL|30|N|Herod slain. Inside Scarlet Monastery.|
C Into The Scarlet Monastery|QID|1048|QO|4|T|Houndmaster Loksey (tactics)|Z|302; Scarlet Monastery|FACTION|Horde|LVL|30|N|Houndmaster Loksey slain. Inside Scarlet Monastery.|
T Into The Scarlet Monastery|QID|1048|Z|302; Scarlet Monastery|FACTION|Horde|LVL|30|N|To Varimathras. No exact spot on the wiki. Kill High Inquisitor Whitemane, Scarlet Commander Mograine, Herod, the Scarlet Champion and Houndmaster Loksey and then report back to Varimathras in the Undercity.|
T Hearts of Zeal|QID|1113|M|48.6,69.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|To Master Apothecary Faranell.|
T Test of Lore|QID|1160|M|57.6,65.6|Z|1458; Undercity|FACTION|Horde|LVL|28|N|To Parqual Fintallas.|
T Compendium of the Fallen|QID|1049|M|34.4,46.9|Z|1456; Thunder Bluff|FACTION|Horde|LVL|28|N|To Sage Truthseeker. No exact spot on the wiki. Sage Truthseeker is a tauren located on the lower rise in Thunder Bluff. (location: cmangos/tbc-db spawn of npc 3978)|
T Vorrel's Revenge|QID|1051|M|62.7,19.0|Z|1424; Hillsbrad Foothills|FACTION|Horde|LVL|25|N|To Monika Sengutz.|
A Test of Lore|QID|6628|PRE|1160|M|57.6,65.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|From Parqual Fintallas.|
C Test of Lore|QID|6628|M|57.8,65.4|Z|1458; Undercity|FACTION|Horde|LVL|30|N|Answer Parqual Fintallas' question successfully and then speak to him again. He will remain in the Undercity until you are ready. (location: community quest database spawn of npc 4488)|
T Test of Lore|QID|6628|M|57.6,65.6|Z|1458; Undercity|FACTION|Horde|LVL|30|N|To Parqual Fintallas.|
]==] })
R({ id="dungeon:tbc:razorfen-downs:Alliance", name="Razorfen Downs (Alliance)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1413, faction="Alliance", minlevel=33, maxlevel=41, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A A Host of Evil|QID|6626|M|49.0,94.0;49.0,94.9|Z|1413; The Barrens|LVL|28|N|From Myriam Moonsinger. (location: wiki revision 2650959)|
D Enter Razorfen Downs|M|50.9,92.9|Z|1413; The Barrens|N|The entrance to Razorfen Downs (The Barrens). (location: Blizzard Map table, where a ghost returns to the instance)|
C A Host of Evil|QID|6626|QO|1|T|Razorfen Battleguard|Z|300; Razorfen Downs|LVL|28|N|Razorfen Battleguard slain (8). No exact spot on the wiki. Razorfen Battleguards are quilboar found outside the Razorfen Downs in Thousand Needles.|
C A Host of Evil|QID|6626|QO|2|T|Razorfen Thornweaver|Z|300; Razorfen Downs|LVL|28|N|Razorfen Thornweaver slain (8). No exact spot on the wiki. Razorfen Thornweavers are quilboar located outside the Razorfen Downs in Thousand Needles.|
C A Host of Evil|QID|6626|QO|3|T|Death's Head Cultist|Z|300; Razorfen Downs|LVL|28|N|Death's Head Cultist slain (8). No exact spot on the wiki. Death's Head Cultists are quilboar found outside the Razorfen Downs in the Thousand Needles.|
A Scourge of the Downs|QID|3523|M|77.6,15.6|Z|300; Razorfen Downs|LVL|32|N|From Belnistrasz.|
C Scourge of the Downs|QID|3523|LVL|32|Z|300; Razorfen Downs|N|If you agree to aid Belnistrasz, speak with him again and hand the Oathstone he gave you back to him. No exact spot on the wiki. Belnistrasz is in a cage behind Mordresh Fire Eye, the skeleton boss in Razorfen Downs.|
T Scourge of the Downs|QID|3523|M|77.6,15.6|Z|300; Razorfen Downs|LVL|32|N|To Belnistrasz.|
A Extinguishing the Idol|QID|3525|PRE|3523|M|77.6,15.6|Z|300; Razorfen Downs|LVL|32|N|From Belnistrasz.|
C Extinguishing the Idol|QID|3525|QO|1|Z|300; Razorfen Downs|LVL|32|N|Protect Belnistrasz while he performs the ritual to shut down the idol. Inside Razorfen Downs.|
T Extinguishing the Idol|QID|3525|M|46.9,22.3|Z|300; Razorfen Downs|LVL|32|N|To Belnistrasz's Brazier. No coordinates on the wiki; the quest is in Razorfen Downs. (location: cmangos/tbc-db spawn of object 152097)|
A Bring the Light|QID|3636|Z|300; Razorfen Downs|FACTION|Alliance|LVL|32|N|From Archbishop Benedictus. Inside Razorfen Downs.|
C Bring the Light|QID|3636|QO|1|T|Amnennar the Coldbringer (Classic)|M|45.0,59.1|Z|300; Razorfen Downs|FACTION|Alliance|LVL|32|N|Amnennar the Coldbringer slain. No exact spot on the wiki. In the Barrens lies a horrid tangle of briars called Razorfen Downs. (location: cmangos/tbc-db spawn of npc 7358)|
T Bring the Light|QID|3636|Z|300; Razorfen Downs|FACTION|Alliance|LVL|32|N|To Archbishop Benedictus. Inside Razorfen Downs.|
T A Host of Evil|QID|6626|M|49.0,94.0;49.0,94.9|Z|1413; The Barrens|LVL|28|N|To Myriam Moonsinger. (location: wiki revision 2650959)|
]==] })
R({ id="dungeon:tbc:razorfen-downs:Horde", name="Razorfen Downs (Horde)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1413, faction="Horde", minlevel=33, maxlevel=41, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A A Host of Evil|QID|6626|M|49.0,94.0;49.0,94.9|Z|1413; The Barrens|LVL|28|N|From Myriam Moonsinger. (location: wiki revision 2650959)|
A An Unholy Alliance|QID|6522|U|17008|M|23.7,31.3|Z|301; Razorfen Kraul|FACTION|Horde|LVL|28|N|From Small Scroll; the item Small Scroll starts it too. (point: the wiki's Charlga Razorflank (Classic) page)|
A Bring the End|QID|3341|M|74.0,33.3|Z|1458; Undercity|FACTION|Horde|LVL|33|N|From Andrew Brownell. No exact spot on the wiki. Andrew Brownell is a Forsaken quest giver located in the Magic Quarter in the Undercity. (location: cmangos/tbc-db spawn of npc 2308)|
D Enter Razorfen Downs|M|50.9,92.9|Z|1413; The Barrens|N|The entrance to Razorfen Downs (The Barrens). (location: Blizzard Map table, where a ghost returns to the instance)|
C A Host of Evil|QID|6626|QO|1|T|Razorfen Battleguard|Z|300; Razorfen Downs|LVL|28|N|Razorfen Battleguard slain (8). No exact spot on the wiki. Razorfen Battleguards are quilboar found outside the Razorfen Downs in Thousand Needles.|
C A Host of Evil|QID|6626|QO|2|T|Razorfen Thornweaver|Z|300; Razorfen Downs|LVL|28|N|Razorfen Thornweaver slain (8). No exact spot on the wiki. Razorfen Thornweavers are quilboar located outside the Razorfen Downs in Thousand Needles.|
C A Host of Evil|QID|6626|QO|3|T|Death's Head Cultist|Z|300; Razorfen Downs|LVL|28|N|Death's Head Cultist slain (8). No exact spot on the wiki. Death's Head Cultists are quilboar found outside the Razorfen Downs in the Thousand Needles.|
C Bring the End|QID|3341|QO|1|Z|300; Razorfen Downs|FACTION|Horde|LVL|33|N|Skull of the Coldbringer. No exact spot on the wiki. In the Barrens lies a horrid mess of tangled vines called Razorfen Downs.|
A Scourge of the Downs|QID|3523|M|77.6,15.6|Z|300; Razorfen Downs|LVL|32|N|From Belnistrasz.|
C Scourge of the Downs|QID|3523|LVL|32|Z|300; Razorfen Downs|N|If you agree to aid Belnistrasz, speak with him again and hand the Oathstone he gave you back to him. No exact spot on the wiki. Belnistrasz is in a cage behind Mordresh Fire Eye, the skeleton boss in Razorfen Downs.|
T Scourge of the Downs|QID|3523|M|77.6,15.6|Z|300; Razorfen Downs|LVL|32|N|To Belnistrasz.|
A Extinguishing the Idol|QID|3525|PRE|3523|M|77.6,15.6|Z|300; Razorfen Downs|LVL|32|N|From Belnistrasz.|
C Extinguishing the Idol|QID|3525|QO|1|Z|300; Razorfen Downs|LVL|32|N|Protect Belnistrasz while he performs the ritual to shut down the idol. Inside Razorfen Downs.|
T Extinguishing the Idol|QID|3525|M|46.9,22.3|Z|300; Razorfen Downs|LVL|32|N|To Belnistrasz's Brazier. No coordinates on the wiki; the quest is in Razorfen Downs. (location: cmangos/tbc-db spawn of object 152097)|
T A Host of Evil|QID|6626|M|49.0,94.0;49.0,94.9|Z|1413; The Barrens|LVL|28|N|To Myriam Moonsinger. (location: wiki revision 2650959)|
T An Unholy Alliance|QID|6522|Z|300; Razorfen Downs|FACTION|Horde|LVL|28|N|To Varimathras. No exact spot on the wiki. Take the Small Scroll to Varimathras in the Undercity.|
T Bring the End|QID|3341|M|74.0,33.3|Z|1458; Undercity|FACTION|Horde|LVL|33|N|To Andrew Brownell. No exact spot on the wiki. Andrew Brownell is a Forsaken quest giver located in the Magic Quarter in the Undercity. (location: cmangos/tbc-db spawn of npc 2308)|
A An Unholy Alliance|QID|6521|PRE|6522|Z|300; Razorfen Downs|FACTION|Horde|LVL|28|N|From Varimathras. No coordinates on the wiki; the quest is in Razorfen Downs.|
D Enter Razorfen Downs again|M|50.9,92.9|Z|1413; The Barrens|N|The entrance to Razorfen Downs (The Barrens). (location: Blizzard Map table, where a ghost returns to the instance)|
C An Unholy Alliance|QID|6521|QO|1|Z|300; Razorfen Downs|FACTION|Horde|LVL|28|N|Ambassador Malcin's Head. Inside Razorfen Downs.|
T An Unholy Alliance|QID|6521|Z|300; Razorfen Downs|FACTION|Horde|LVL|28|N|To Varimathras. No exact spot on the wiki. Bring Ambassador Malcin's Head to Varimathras in the Undercity.|
]==] })
R({ id="dungeon:tbc:uldaman:Alliance", name="Uldaman (Alliance)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1418, faction="Alliance", minlevel=36, maxlevel=44, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A A Sign of Hope|QID|720|M|53.0,34.1|Z|1418; Badlands|FACTION|Alliance|LVL|35|N|From Crumpled Map.|
T A Sign of Hope|QID|720|M|53.0,43.0|Z|1418; Badlands|FACTION|Alliance|LVL|35|N|To Prospector Ryedol.|
A Ironband Wants You!|QID|707|M|74.6,11.7|Z|1455; Ironforge|FACTION|Alliance|LVL|30|N|From Prospector Stormpike. No exact spot on the wiki. Prospector Stormpike is a dwarf located in the Library in the Hall of Explorers in Ironforge. (location: cmangos/tbc-db spawn of npc 1356)|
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
C Murdaloc|QID|739|QO|2|T|Stonevault Bonesnapper|M|50.9,67.7|Z|1418; Badlands|FACTION|Alliance|LVL|31|N|Stonevault Bonesnapper slain (12) No coordinates on the wiki; the quest is in Badlands. (location: cmangos/tbc-db spawn of npc 2893)|
T Murdaloc|QID|739|M|65.0,65.0|Z|1432; Loch Modan|FACTION|Alliance|LVL|31|N|To Prospector Ironband.|
A A Sign of Hope|QID|721|PRE|720|M|53.0,43.0|Z|1418; Badlands|FACTION|Alliance|LVL|35|N|From Prospector Ryedol.|
A Power Stones|QID|2418|M|46.4,56.9|Z|1418; Badlands|LVL|30|N|From Rigglefuzz. (location: Blizzard map data for Valley of Fangs; Rigglefuzz's own page has no point)|
A Agmond's Fate|QID|704|PRE|739|M|65.0,65.0|Z|1432; Loch Modan|FACTION|Alliance|LVL|35|N|From Prospector Ironband.|
A Solution to Doom|QID|709|M|51.0,77.0|Z|1418; Badlands|LVL|32|N|From Theldurin the Lost. (location: wiki revision 3429432)|
A Amulet of Secrets|QID|722|PRE|720|Z|230; Uldaman|FACTION|Alliance|LVL|37|N|From Hammertoe Grez. No coordinates on the wiki; the quest is in Uldaman.|
A Power in Uldaman|QID|1956|PRE|1955|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|From Tabetha. (location: wiki revision 1587198)|
A The Lost Dwarves|QID|2398|M|74.6,11.7|Z|1455; Ironforge|FACTION|Alliance|LVL|35|N|From Prospector Stormpike. No exact spot on the wiki. Prospector Stormpike is a dwarf located in the Library in the Hall of Explorers in Ironforge. (location: cmangos/tbc-db spawn of npc 1356)|
A Lore for a Price|QID|2199|PRE|2198|M|36.0,4.0|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|From Talvash del Kissel.|
A Uldaman Reagent Run|QID|17|PRE|2500|M|37.0,49.0|Z|1432; Loch Modan|FACTION|Alliance|LVL|38|N|From Ghak Healtouch.|
A Reclaimed Treasures|QID|1360|M|74.2,9.4|Z|1455; Ironforge|FACTION|Alliance|LVL|33|N|From Krom Stoutarm. No exact spot on the wiki. Krom Stoutarm is a dwarf warlock and quest giver located in the Library in the Hall of Explorers in Ironforge. (location: cmangos/tbc-db spawn of npc 6294)|
D Enter Uldaman|M|35.2,10.3|Z|1418; Badlands|N|The entrance to Uldaman (The Maker's Terrace, Badlands). (location: Blizzard Map table, where a ghost returns to the instance)|
A The Platinum Discs|QID|2278|M|38.8,7.1|Z|230; Uldaman|N|From Discs of Norgannon. No coordinates on the wiki; the quest is in Uldaman. (location: cmangos/tbc-db spawn of object 131474)|
C The Platinum Discs|QID|2278|QO|1|Z|230; Uldaman|N|Learn what lore that the stone watcher has to offer. Inside Uldaman.|
T The Platinum Discs|QID|2278|M|38.8,7.1|Z|230; Uldaman|N|To Discs of Norgannon. No coordinates on the wiki; the quest is in Uldaman. (location: cmangos/tbc-db spawn of object 131474)|
C Power Stones|QID|2418|QO|1|L|8009 8|Z|230; Uldaman|LVL|30|N|Dentrium Power Stone (8). No exact spot on the wiki. Any dwarf inside or directly outside Uldaman will drop 1 of each stone.|
C Power Stones|QID|2418|QO|2|L|8052 8|Z|230; Uldaman|LVL|30|N|An'Alleum Power Stone (8). No exact spot on the wiki. Any dwarf inside or directly outside Uldaman will drop 1 of each stone.|
C Agmond's Fate|QID|704|QO|1|L|4610 4|Z|230; Uldaman|FACTION|Alliance|LVL|35|N|Carved Stone Urn (4). No exact spot on the wiki. Although the quest text says "the dig site outside Uldaman", the urns are actually inside the Uldaman caves (just outside the instanced area).|
C Solution to Doom|QID|709|QO|1|Z|230; Uldaman|LVL|32|N|Tablet of Ryun'eh. No exact spot on the wiki. Comes from Ancient Chest. The Ancient Chest is located in Uldaman, outside of the instance.|
C Amulet of Secrets|QID|722|QO|1|Z|230; Uldaman|FACTION|Alliance|LVL|37|N|Hammertoe's Amulet. No exact spot on the wiki. Comes from Magregan Deepshadow. Magregan Deepshadow is a Dark Iron dwarf found just outside the Uldaman instance.|
C Power in Uldaman|QID|1956|QO|1|Z|230; Uldaman|C|Mage|LVL|35|N|Obsidian Power Source. No exact spot on the wiki. Comes from Obsidian Sentinel. The wiki lists Obsidian Sentinel at Echomok Cavern, Uldaman.|
T The Lost Dwarves|QID|2398|M|20.6,56.0|Z|1418; Badlands|FACTION|Alliance|LVL|35|N|To Baelog.|
A The Hidden Chamber|QID|2240|PRE|2398|M|20.6,56.0|Z|1418; Badlands|FACTION|Alliance|LVL|35|N|From Baelog.|
C The Hidden Chamber|QID|2240|QO|1|Z|230; Uldaman|FACTION|Alliance|LVL|35|N|Explore the Hidden Chamber. Inside Uldaman.|
C Lore for a Price|QID|2199|QO|1|L|2842 5|Z|230; Uldaman|FACTION|Alliance|LVL|37|N|Silver Bar (5). Inside Uldaman.|
C Uldaman Reagent Run|QID|17|QO|1|L|8047 12|Z|230; Uldaman|FACTION|Alliance|LVL|38|N|Magenta Fungus Cap (12). No exact spot on the wiki. Alchemists can learn to make Restorative Potion from Ghak Healtouch by completing the follow-up quest.|
C Reclaimed Treasures|QID|1360|QO|1|Z|230; Uldaman|FACTION|Alliance|LVL|33|N|Krom Stoutarm's Treasure. No exact spot on the wiki. Get Krom Stoutarm's treasured possession from his chest in the North Common Hall of Uldaman, and bring it to him in Ironforge.|
T A Sign of Hope|QID|721|Z|230; Uldaman|FACTION|Alliance|LVL|35|N|To Hammertoe Grez. No coordinates on the wiki; the quest is in Uldaman.|
T Power Stones|QID|2418|M|46.4,56.9|Z|1418; Badlands|LVL|30|N|To Rigglefuzz. (location: Blizzard map data for Valley of Fangs; Rigglefuzz's own page has no point)|
T Agmond's Fate|QID|704|M|65.0,65.0|Z|1432; Loch Modan|FACTION|Alliance|LVL|35|N|To Prospector Ironband.|
T Solution to Doom|QID|709|M|51.0,77.0|Z|1418; Badlands|LVL|32|N|To Theldurin the Lost. (location: wiki revision 3429432)|
T Amulet of Secrets|QID|722|Z|230; Uldaman|FACTION|Alliance|LVL|37|N|To Hammertoe Grez. No coordinates on the wiki; the quest is in Uldaman.|
T Power in Uldaman|QID|1956|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|To Tabetha. (location: wiki revision 1587198)|
T Lore for a Price|QID|2199|M|36.0,4.0|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|To Talvash del Kissel.|
T Uldaman Reagent Run|QID|17|M|37.0,49.0|Z|1432; Loch Modan|FACTION|Alliance|LVL|38|N|To Ghak Healtouch.|
T Reclaimed Treasures|QID|1360|M|74.2,9.4|Z|1455; Ironforge|FACTION|Alliance|LVL|33|N|To Krom Stoutarm. No exact spot on the wiki. Krom Stoutarm is a dwarf warlock and quest giver located in the Library in the Hall of Explorers in Ironforge. (location: cmangos/tbc-db spawn of npc 6294)|
T The Hidden Chamber|QID|2240|M|74.6,11.7|Z|1455; Ironforge|FACTION|Alliance|LVL|35|N|To Prospector Stormpike. No exact spot on the wiki. Prospector Stormpike is a dwarf located in the Library in the Hall of Explorers in Ironforge. (location: cmangos/tbc-db spawn of npc 1356)|
A Back to Uldaman|QID|2200|PRE|2199|M|36.0,4.0|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|From Talvash del Kissel.|
C Back to Uldaman|QID|2200|QO|1|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|Talvash's Phial of Scrying No coordinates on the wiki; the quest is in Ironforge.|
T Back to Uldaman|QID|2200|M|53.3,63.8|Z|230; Uldaman|FACTION|Alliance|LVL|37|N|To Remains of a Paladin. No coordinates on the wiki; the quest is in Uldaman. (location: cmangos/tbc-db spawn of npc 6912)|
A Prospect of Faith|QID|723|PRE|722|M|37.9,10.6|Z|1418; Badlands|FACTION|Alliance|LVL|37|N|From Hammertoe Grez. No exact spot on the wiki. Hammertoe Grez is a dwarf quest giver located in the outermost part of Uldaman. (location: cmangos/tbc-db spawn of npc 2909)|
D Enter Uldaman again|M|35.2,10.3|Z|1418; Badlands|N|The entrance to Uldaman (The Maker's Terrace, Badlands). (location: Blizzard Map table, where a ghost returns to the instance)|
A Find the Gems|QID|2201|PRE|2200|M|53.3,63.8|Z|230; Uldaman|FACTION|Alliance|LVL|38|N|From Remains of a Paladin. No coordinates on the wiki; the quest is in Uldaman. (location: cmangos/tbc-db spawn of npc 6912)|
C Find the Gems|QID|2201|QO|1|U|7668|Z|230; Uldaman|FACTION|Alliance|LVL|38|N|The ruby has been stashed in a barricaded Shadowforge area. Inside Uldaman.|
C Find the Gems|QID|2201|QO|2|Z|230; Uldaman|FACTION|Alliance|LVL|38|N|The topaz has been hidden in an urn in one of the Trogg areas, near some Alliance dwarves. Inside Uldaman.|
C Find the Gems|QID|2201|QO|3|Z|230; Uldaman|FACTION|Alliance|LVL|38|N|The sapphire has been claimed by Grimlok, the trogg leader. Inside Uldaman.|
C Find the Gems|QID|2201|QO|4|Z|230; Uldaman|FACTION|Alliance|LVL|38|N|Shattered Necklace Ruby. No exact spot on the wiki. Comes from Shadowforge Cache. The Shadowforge Cache is located at Dig Three in Uldaman.|
C Find the Gems|QID|2201|QO|5|Z|230; Uldaman|FACTION|Alliance|LVL|38|N|Shattered Necklace Sapphire. No exact spot on the wiki. Comes from Grimlok. Grimlok is a trogg mini-boss found in the Stone Vault in Uldaman.|
C Find the Gems|QID|2201|QO|6|Z|230; Uldaman|FACTION|Alliance|LVL|38|N|Shattered Necklace Topaz. No exact spot on the wiki. Comes from Conspicuous Urn. The Conspicuous Urn is located in Dig Two of Uldaman.|
T Prospect of Faith|QID|723|M|53.0,43.0|Z|1418; Badlands|FACTION|Alliance|LVL|37|N|To Prospector Ryedol.|
T Find the Gems|QID|2201|Z|230; Uldaman|FACTION|Alliance|LVL|38|N|To Talvash's Scrying Bowl. No coordinates on the wiki; the quest is in Uldaman.|
A Prospect of Faith|QID|724|PRE|723|M|53.0,43.0|Z|1418; Badlands|FACTION|Alliance|LVL|35|N|From Prospector Ryedol.|
A Restoring the Necklace|QID|2204|PRE|2201|Z|230; Uldaman|FACTION|Alliance|LVL|38|N|From Talvash's Scrying Bowl. No coordinates on the wiki; the quest is in Uldaman.|
D Enter Uldaman a third time|M|35.2,10.3|Z|1418; Badlands|N|The entrance to Uldaman (The Maker's Terrace, Badlands). (location: Blizzard Map table, where a ghost returns to the instance)|
C Restoring the Necklace|QID|2204|QO|1|Z|230; Uldaman|FACTION|Alliance|LVL|38|N|Shattered Necklace Power Source. Inside Uldaman.|
T Prospect of Faith|QID|724|M|77.5,11.8|Z|1455; Ironforge|FACTION|Alliance|LVL|35|N|To Historian Karnik. No exact spot on the wiki. Historian Karnik is a dwarf quest giver located within the Library in the Hall of Explorers in Ironforge. (location: cmangos/tbc-db spawn of npc 2916)|
T Restoring the Necklace|QID|2204|M|36.0,4.0|Z|1455; Ironforge|FACTION|Alliance|LVL|38|N|To Talvash del Kissel.|
A Passing Word of a Threat|QID|725|PRE|724|M|77.5,11.8|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|From Historian Karnik. No exact spot on the wiki. Historian Karnik is a dwarf quest giver located within the Library in the Hall of Explorers in Ironforge. (location: cmangos/tbc-db spawn of npc 2916)|
T Passing Word of a Threat|QID|725|M|77.3,9.7|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|To Advisor Belgrum. (location: server spawn data and community quest database agree)|
A Passing Word of a Threat|QID|726|PRE|725|M|77.3,9.7|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|From Advisor Belgrum. (location: server spawn data and community quest database agree)|
T Passing Word of a Threat|QID|726|M|77.5,11.8|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|To Historian Karnik. No exact spot on the wiki. Historian Karnik is a dwarf quest giver located within the Library in the Hall of Explorers in Ironforge. (location: cmangos/tbc-db spawn of npc 2916)|
A An Ambassador of Evil|QID|762|PRE|726|M|77.5,11.8|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|From Historian Karnik. No exact spot on the wiki. Historian Karnik is a dwarf quest giver located within the Library in the Hall of Explorers in Ironforge. (location: cmangos/tbc-db spawn of npc 2916)|
C An Ambassador of Evil|QID|762|QO|1|M|40.6,24.6|Z|1418; Badlands|FACTION|Alliance|LVL|37|N|Ambassador Infernus' Bracer (location: the wiki's Angor Fortress page; Ambassador Infernus's own page has no point)|
T An Ambassador of Evil|QID|762|M|77.3,9.7|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|To Advisor Belgrum. (location: server spawn data and community quest database agree)|
A Restoring the Necklace|QID|2361|PRE|2204|M|36.0,4.0|Z|1455; Ironforge|FACTION|Alliance|LVL|37|N|From Talvash del Kissel.|
A The Lost Tablets of Will|QID|1139|PRE|762|M|77.3,9.7|Z|1455; Ironforge|FACTION|Alliance|LVL|38|N|From Advisor Belgrum. (location: server spawn data and community quest database agree)|
D Enter Uldaman a fourth time|M|35.2,10.3|Z|1418; Badlands|N|The entrance to Uldaman (The Maker's Terrace, Badlands). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Lost Tablets of Will|QID|1139|QO|1|Z|230; Uldaman|FACTION|Alliance|LVL|38|N|Tablet of Will. No exact spot on the wiki. The Tablet of Will is located in Dig Three of Uldaman.|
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
T The Platinum Discs|QID|2279|M|69.9,18.5|Z|1455; Ironforge|FACTION|Alliance|LVL|40|N|To High Explorer Magellas. No coordinates on the wiki; the quest is in Ironforge. (location: cmangos/tbc-db spawn of npc 5387)|
]==] })
R({ id="dungeon:tbc:uldaman:Horde", name="Uldaman (Horde)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1418, faction="Horde", minlevel=36, maxlevel=44, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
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
A Power Stones|QID|2418|M|46.4,56.9|Z|1418; Badlands|LVL|30|N|From Rigglefuzz. (location: Blizzard map data for Valley of Fangs; Rigglefuzz's own page has no point)|
A Solution to Doom|QID|709|M|51.0,77.0|Z|1418; Badlands|LVL|32|N|From Theldurin the Lost. (location: wiki revision 3429432)|
A Power in Uldaman|QID|1956|PRE|1955|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|From Tabetha. (location: wiki revision 1587198)|
A Necklace Recovery|QID|2283|M|62.0,33.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|37|N|From Dran Droffers. (location: the wiki's Drag page; Dran Droffers's own page has no point)|
A Uldaman Reagent Run|QID|2202|PRE|2258|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|36|N|From Jarkal Mossmeld. (location: Blizzard map data for Kargath; Jarkal Mossmeld's own page has no point)|
A Reclaimed Treasures|QID|2342|M|62.3,48.6|Z|1458; Undercity|FACTION|Horde|LVL|33|N|From Patrick Garrett. No exact spot on the wiki. Patrick Garrett is a Forsaken quest giver located in the Trade Quarter in the Undercity. (location: cmangos/tbc-db spawn of npc 5651)|
A Find the Gems and Power Source|QID|2339|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|37|N|From Jarkal Mossmeld. (location: Blizzard map data for Kargath; Jarkal Mossmeld's own page has no point)|
A Deliver the Gems|QID|2340|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|37|N|From Jarkal Mossmeld. (location: Blizzard map data for Kargath; Jarkal Mossmeld's own page has no point)|
D Enter Uldaman|M|35.2,10.3|Z|1418; Badlands|N|The entrance to Uldaman (The Maker's Terrace, Badlands). (location: Blizzard Map table, where a ghost returns to the instance)|
A The Platinum Discs|QID|2278|M|38.8,7.1|Z|230; Uldaman|N|From Discs of Norgannon. No coordinates on the wiki; the quest is in Uldaman. (location: cmangos/tbc-db spawn of object 131474)|
C The Platinum Discs|QID|2278|QO|1|Z|230; Uldaman|N|Learn what lore that the stone watcher has to offer. Inside Uldaman.|
T The Platinum Discs|QID|2278|M|38.8,7.1|Z|230; Uldaman|N|To Discs of Norgannon. No coordinates on the wiki; the quest is in Uldaman. (location: cmangos/tbc-db spawn of object 131474)|
C Power Stones|QID|2418|QO|1|L|8009 8|Z|230; Uldaman|LVL|30|N|Dentrium Power Stone (8). No exact spot on the wiki. Any dwarf inside or directly outside Uldaman will drop 1 of each stone.|
C Power Stones|QID|2418|QO|2|L|8052 8|Z|230; Uldaman|LVL|30|N|An'Alleum Power Stone (8). No exact spot on the wiki. Any dwarf inside or directly outside Uldaman will drop 1 of each stone.|
C Solution to Doom|QID|709|QO|1|Z|230; Uldaman|LVL|32|N|Tablet of Ryun'eh. No exact spot on the wiki. Comes from Ancient Chest. The Ancient Chest is located in Uldaman, outside of the instance.|
C Power in Uldaman|QID|1956|QO|1|Z|230; Uldaman|C|Mage|LVL|35|N|Obsidian Power Source. No exact spot on the wiki. Comes from Obsidian Sentinel. The wiki lists Obsidian Sentinel at Echomok Cavern, Uldaman.|
C Necklace Recovery|QID|2283|QO|1|M|42.5,10.8|Z|1418; Badlands|FACTION|Horde|LVL|37|N|Shattered Necklace|
C Uldaman Reagent Run|QID|2202|QO|1|L|8047 12|Z|230; Uldaman|FACTION|Horde|LVL|36|N|Magenta Fungus Cap (12). Inside Uldaman.|
C Reclaimed Treasures|QID|2342|QO|1|M|53.0,61.0|Z|1418; Badlands|FACTION|Horde|LVL|33|N|Garrett Family Treasure|
C Find the Gems and Power Source|QID|2339|QO|1|U|7668|Z|230; Uldaman|FACTION|Horde|LVL|37|N|Shattered Necklace Ruby. No exact spot on the wiki. Comes from Shadowforge Cache. The Shadowforge Cache is located at Dig Three in Uldaman.|
C Find the Gems and Power Source|QID|2339|QO|2|Z|230; Uldaman|FACTION|Horde|LVL|37|N|Shattered Necklace Sapphire. No exact spot on the wiki. Comes from Grimlok. Grimlok is a trogg mini-boss found in the Stone Vault in Uldaman.|
C Find the Gems and Power Source|QID|2339|QO|3|Z|230; Uldaman|FACTION|Horde|LVL|37|N|Shattered Necklace Topaz. No exact spot on the wiki. Comes from Conspicuous Urn. The Conspicuous Urn is located in Dig Two of Uldaman.|
C Find the Gems and Power Source|QID|2339|QO|4|Z|230; Uldaman|FACTION|Horde|LVL|37|N|Shattered Necklace Power Source. Inside Uldaman.|
A The Platinum Discs|QID|2280|PRE|2278|M|38.8,7.1|Z|230; Uldaman|FACTION|Horde|LVL|42|N|From The Discs of Norgannon. No coordinates on the wiki; the quest is in Uldaman. (location: cmangos/tbc-db spawn of object 131474)|
T Power Stones|QID|2418|M|46.4,56.9|Z|1418; Badlands|LVL|30|N|To Rigglefuzz. (location: Blizzard map data for Valley of Fangs; Rigglefuzz's own page has no point)|
T Solution to Doom|QID|709|M|51.0,77.0|Z|1418; Badlands|LVL|32|N|To Theldurin the Lost. (location: wiki revision 3429432)|
T Power in Uldaman|QID|1956|M|46.0,57.0|Z|1445; Dustwallow Marsh|C|Mage|LVL|35|N|To Tabetha. (location: wiki revision 1587198)|
T Necklace Recovery|QID|2283|M|62.0,33.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|37|N|To Dran Droffers. (location: the wiki's Drag page; Dran Droffers's own page has no point)|
T Uldaman Reagent Run|QID|2202|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|36|N|To Jarkal Mossmeld. (location: Blizzard map data for Kargath; Jarkal Mossmeld's own page has no point)|
T Reclaimed Treasures|QID|2342|M|62.3,48.6|Z|1458; Undercity|FACTION|Horde|LVL|33|N|To Patrick Garrett. No exact spot on the wiki. Patrick Garrett is a Forsaken quest giver located in the Trade Quarter in the Undercity. (location: cmangos/tbc-db spawn of npc 5651)|
T Find the Gems and Power Source|QID|2339|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|37|N|To Jarkal Mossmeld. (location: Blizzard map data for Kargath; Jarkal Mossmeld's own page has no point)|
T Deliver the Gems|QID|2340|M|62.0,33.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|37|N|To Dran Droffers. (location: the wiki's Drag page; Dran Droffers's own page has no point)|
T The Platinum Discs|QID|2280|M|34.4,46.9|Z|1456; Thunder Bluff|FACTION|Horde|LVL|42|N|To Sage Truthseeker. No exact spot on the wiki. Sage Truthseeker is a tauren located on the lower rise in Thunder Bluff. (location: cmangos/tbc-db spawn of npc 3978)|
A Necklace Recovery, Take 2|QID|2284|PRE|2283|M|62.0,33.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|37|N|From Dran Droffers. (location: the wiki's Drag page; Dran Droffers's own page has no point)|
D Enter Uldaman again|M|35.2,10.3|Z|1418; Badlands|N|The entrance to Uldaman (The Maker's Terrace, Badlands). (location: Blizzard Map table, where a ghost returns to the instance)|
T Necklace Recovery, Take 2|QID|2284|M|53.3,63.8|Z|230; Uldaman|FACTION|Horde|LVL|37|N|To Remains of a Paladin. No coordinates on the wiki; the quest is in Uldaman. (location: cmangos/tbc-db spawn of npc 6912)|
A Translating the Journal|QID|2318|PRE|2284|M|53.3,63.8|Z|230; Uldaman|FACTION|Horde|LVL|39|N|From Remains of a Paladin. No coordinates on the wiki; the quest is in Uldaman. (location: cmangos/tbc-db spawn of npc 6912)|
C Translating the Journal|QID|2318|QO|1|Z|230; Uldaman|FACTION|Horde|LVL|39|N|Untranslated Journal. No exact spot on the wiki. Jarkal Mossmeld is on the second floor of the Inn in Kargath.|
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
A The Platinum Discs|QID|2440|PRE|2280|M|34.4,46.9|Z|1456; Thunder Bluff|FACTION|Horde|LVL|40|N|From Sage Truthseeker. No exact spot on the wiki. Sage Truthseeker is a tauren located on the lower rise in Thunder Bluff. (location: cmangos/tbc-db spawn of npc 3978)|
T The Platinum Discs|QID|2440|M|46.6,33.2|Z|1456; Thunder Bluff|FACTION|Horde|LVL|40|N|To Bena Winterhoof. No exact spot on the wiki. Bena Winterhoof is a tauren alchemy trainer located on the middle rise in Thunder Bluff. (location: cmangos/tbc-db spawn of npc 3009)|
]==] })
R({ id="dungeon:tbc:maraudon:Alliance", name="Maraudon (Alliance)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1443, faction="Alliance", minlevel=40, maxlevel=52, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C What Tomorrow Brings|QID|8286|QO|1|Z|1451; Silithus|LVL|60|N|Discover the Brood of Nozdormu No coordinates on the wiki; the quest is in Silithus.|
T What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Only One May Rise|QID|8288|PRE|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C Only One May Rise|QID|8288|QO|1|M|48.5,57.5|Z|287; Blackwing Lair|LVL|60|N|Head of the Broodlord Lashlayer|
T Only One May Rise|QID|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A The Path of the Righteous|QID|8301|PRE|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C The Path of the Righteous|QID|8301|QO|1|L|20384 200|U|20402|M|27.9,61.8|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|Silithid Carapace Fragment (200) No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 11727, drops item 20384)|
T The Path of the Righteous|QID|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Anachronos|QID|8303|PRE|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
T Anachronos|QID|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Anachronos.|
A Long Forgotten Memories|QID|8305|PRE|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|From Anachronos.|
C Long Forgotten Memories|QID|8305|LVL|60|FACTION|Alliance|N|Locate the Crystalline Tear in Silithus and gaze into its depths.|
T Long Forgotten Memories|QID|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|To Crystalline Tear.|
A A Pawn on the Eternal Board|QID|8519|PRE|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|From Crystalline Tear.|
C A Pawn on the Eternal Board|QID|8519|QO|1|M|29.0,92.1|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|The War of the Shifting Sands No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of quest area 8519)|
T A Pawn on the Eternal Board|QID|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Anachronos.|
A The Charge of the Dragonflights|QID|8555|PRE|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|From Anachronos.|
T The Charge of the Dragonflights|QID|8555|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Anachronos.|
A Azuregos's Magical Ledger|QID|8575|PRE|8555|U|20949|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|Starts from the item Magical Ledger. No coordinates on the wiki; the quest is in Tanaris.|
T Azuregos's Magical Ledger|QID|8575|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Narain Soothfancy.|
A Translating the Ledger|QID|8576|PRE|8575|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|From Narain Soothfancy.|
T Translating the Ledger|QID|8576|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Narain Soothfancy.|
A Never Ask Me About My Business|QID|8584|PRE|8576|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|From Narain Soothfancy.|
C Never Ask Me About My Business|QID|8584|LVL|60|FACTION|Alliance|N|Narain Soothfancy in Tanaris wants you to speak with Dirge Quikcleave in Gadgetzan.|
T Never Ask Me About My Business|QID|8584|M|51.0,27.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Dirge Quikcleave. (location: the wiki's Gadgetzan page; Dirge Quikcleave's own page has no point)|
A The Isle of Dread!|QID|8585|PRE|8584|M|51.0,27.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|From Dirge Quikcleave. (location: the wiki's Gadgetzan page; Dirge Quikcleave's own page has no point)|
C The Isle of Dread!|QID|8585|QO|1|M|29.7,79.2|Z|1444; Feralas|LVL|60|FACTION|Alliance|N|Lakmaeran's Carcass|
C The Isle of Dread!|QID|8585|QO|2|M|27.7,73.9|Z|1444; Feralas|LVL|60|FACTION|Alliance|N|Chimaerok Tenderloin x20|
T The Isle of Dread!|QID|8585|M|51.0,27.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Dirge Quikcleave. (location: the wiki's Gadgetzan page; Dirge Quikcleave's own page has no point)|
A Shadowshard Fragments|QID|7070|M|66.4,49.3|Z|1445; Dustwallow Marsh|FACTION|Alliance|LVL|39|N|From Archmage Tervosh. (location: the wiki's Theramore Isle page; Archmage Tervosh's own page has no point) (location: server spawn data and community quest database agree)|
A Twisted Evils|QID|7028|M|62.0,40.0|Z|1443; Desolace|LVL|41|N|From Willow.|
A Vyletongue Corruption|QID|7041|M|64.9,9.4|Z|1443; Desolace|FACTION|Alliance|LVL|41|N|From Talendria. (location: Blizzard map data for Nijel's Point; Talendria's own page has no point)|
A The Pariah's Instructions|QID|7067|M|46.4,86.6|Z|1443; Desolace|LVL|39|N|From Centaur Pariah.|
A Legends of Maraudon|QID|7044|M|32.1,64.0|Z|1443; Desolace|LVL|41|N|From Cavindra. (location: server spawn data and community quest database agree)|
A Corruption of Earth and Seed|QID|7065|M|63.8,10.6|Z|1443; Desolace|FACTION|Alliance|LVL|45|N|From Keeper Marandis.|
A Dirge's Kickin' Chimaerok Chops|QID|8586|PRE|8585|M|51.0,27.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|From Dirge Quikcleave. (location: the wiki's Gadgetzan page; Dirge Quikcleave's own page has no point)|
A The Hero of the Day|QID|8799|M|33.0,66.5|Z|1455; Ironforge|LVL|40|N|From Wulmort Jinglepocket.|
C Dirge's Kickin' Chimaerok Chops|QID|8586|QO|1|L|9061 20|M|28.7,68.7|Z|1418; Badlands|LVL|60|FACTION|Alliance|N|Goblin Rocket Fuel (20) No coordinates on the wiki; the quest is in Badlands. (location: community quest database spawn of npc 14224, drops item 9061)|
C The Hero of the Day|QID|8799|QO|2|Z|1455; Ironforge|LVL|40|N|Required money: 5 No coordinates on the wiki; the quest is in Ironforge.|
D Enter Maraudon|M|29.1,62.9|Z|1443; Desolace|N|The entrance to Maraudon (Valley of Spears, Desolace). (location: Blizzard Map table, where a ghost returns to the instance)|
C Shadowshard Fragments|QID|7070|QO|1|L|17756 10|Z|280; Maraudon|FACTION|Alliance|LVL|39|N|Shadowshard Fragment (10). No exact spot on the wiki. Comes from Shadowshard Rumbler. Shadowshard Rumblers are earth elementals located in the upper Wicked Tunnels in Desolace.|
C Twisted Evils|QID|7028|QO|1|L|17684 15|Z|280; Maraudon|LVL|41|N|Theradric Crystal Carving (15). No exact spot on the wiki. Willow (the quest giver and finisher) can be found in Kormek's Hut, NE of the Kodo Graveyard, outside of the walled area on the map.|
C Vyletongue Corruption|QID|7041|QO|1|U|17693|Z|280; Maraudon|FACTION|Alliance|LVL|41|N|Vylestem Vines healed (8). Inside Maraudon.|
C Vyletongue Corruption|QID|7041|QO|2|Z|280; Maraudon|FACTION|Alliance|LVL|41|N|Filled Cerulean Vial. Inside Maraudon.|
C The Pariah's Instructions|QID|7067|QO|1|U|17781|Z|280; Maraudon|LVL|39|N|Amulet of Union. Inside Maraudon.|
C The Pariah's Instructions|QID|7067|QO|2|Z|280; Maraudon|LVL|39|N|Amulet of Spirits. No exact spot on the wiki. Comes from The Nameless Prophet. The Nameless Prophet is a centaur located in the tunnels outside Maraudon in Desolace.|
C Legends of Maraudon|QID|7044|QO|1|Z|280; Maraudon|LVL|41|N|Celebrian Diamond. Inside Maraudon.|
C Legends of Maraudon|QID|7044|QO|2|Z|280; Maraudon|LVL|41|N|Celebrian Rod. Inside Maraudon.|
T Legends of Maraudon|QID|7044|Z|280; Maraudon|LVL|41|N|To Celebras the Redeemed. Inside Maraudon.|
A The Scepter of Celebras|QID|7046|PRE|7044|Z|280; Maraudon|LVL|41|N|From Celebras the Redeemed. Inside Maraudon.|
C The Scepter of Celebras|QID|7046|QO|1|Z|280; Maraudon|LVL|41|N|Create the Scepter of Celebras. Inside Maraudon.|
T The Scepter of Celebras|QID|7046|Z|280; Maraudon|LVL|41|N|To Celebras the Redeemed. Inside Maraudon.|
C Corruption of Earth and Seed|QID|7065|QO|1|T|Princess Theradras (tactics)|Z|280; Maraudon|FACTION|Alliance|LVL|45|N|Princess Theradras slain. Inside Maraudon.|
A Seeds of Life|QID|7066|Z|280; Maraudon|LVL|39|N|From Zaetar's Spirit. No exact spot on the wiki. Zaetar's Spirit can be found at Zaetar's Grave in Maraudon.|
C Dirge's Kickin' Chimaerok Chops|QID|8586|QO|2|L|8150 20|Z|280; Maraudon|LVL|60|FACTION|Alliance|N|Deeprock Salt (20). Inside Maraudon.|
C The Hero of the Day|QID|8799|QO|1|Z|280; Maraudon|LVL|40|N|Deeprock Salt. Inside Maraudon.|
T Shadowshard Fragments|QID|7070|M|66.4,49.3|Z|1445; Dustwallow Marsh|FACTION|Alliance|LVL|39|N|To Archmage Tervosh. (location: the wiki's Theramore Isle page; Archmage Tervosh's own page has no point) (location: server spawn data and community quest database agree)|
T Twisted Evils|QID|7028|M|62.0,40.0|Z|1443; Desolace|LVL|41|N|To Willow.|
T Vyletongue Corruption|QID|7041|M|64.9,9.4|Z|1443; Desolace|FACTION|Alliance|LVL|41|N|To Talendria. (location: Blizzard map data for Nijel's Point; Talendria's own page has no point)|
T The Pariah's Instructions|QID|7067|M|46.4,86.6|Z|1443; Desolace|LVL|39|N|To Centaur Pariah.|
T Corruption of Earth and Seed|QID|7065|M|63.8,10.6|Z|1443; Desolace|FACTION|Alliance|LVL|45|N|To Keeper Marandis.|
T Dirge's Kickin' Chimaerok Chops|QID|8586|M|51.0,27.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Dirge Quikcleave. (location: the wiki's Gadgetzan page; Dirge Quikcleave's own page has no point)|
T The Hero of the Day|QID|8799|M|37.4,70.2|Z|1455; Ironforge|LVL|40|N|To Holly Preserver. No coordinates on the wiki; the quest is in Ironforge. (location: cmangos/tbc-db spawn of object 180715)|
T Seeds of Life|QID|7066|M|36.2,41.8|Z|1450; Moonglade|LVL|39|N|To Keeper Remulos.|
A Return to Narain|QID|8587|PRE|8586|M|51.0,27.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|From Dirge Quikcleave. (location: the wiki's Gadgetzan page; Dirge Quikcleave's own page has no point)|
T Return to Narain|QID|8587|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Narain Soothfancy.|
]==] })
R({ id="dungeon:tbc:maraudon:Horde", name="Maraudon (Horde)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1443, faction="Horde", minlevel=40, maxlevel=52, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C What Tomorrow Brings|QID|8286|QO|1|Z|1451; Silithus|LVL|60|N|Discover the Brood of Nozdormu No coordinates on the wiki; the quest is in Silithus.|
T What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Only One May Rise|QID|8288|PRE|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C Only One May Rise|QID|8288|QO|1|M|48.5,57.5|Z|287; Blackwing Lair|LVL|60|N|Head of the Broodlord Lashlayer|
T Only One May Rise|QID|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A The Path of the Righteous|QID|8301|PRE|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Horde|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C The Path of the Righteous|QID|8301|QO|1|L|20384 200|U|20402|M|27.9,61.8|Z|1451; Silithus|LVL|60|FACTION|Horde|N|Silithid Carapace Fragment (200) No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 11727, drops item 20384)|
T The Path of the Righteous|QID|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Horde|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Anachronos|QID|8303|PRE|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Horde|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
T Anachronos|QID|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Anachronos.|
A Long Forgotten Memories|QID|8305|PRE|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|From Anachronos.|
C Long Forgotten Memories|QID|8305|LVL|60|FACTION|Horde|N|Locate the Crystalline Tear in Silithus and gaze into its depths.|
T Long Forgotten Memories|QID|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|FACTION|Horde|N|To Crystalline Tear.|
A A Pawn on the Eternal Board|QID|8519|PRE|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|FACTION|Horde|N|From Crystalline Tear.|
C A Pawn on the Eternal Board|QID|8519|QO|1|M|29.0,92.1|Z|1451; Silithus|LVL|60|FACTION|Horde|N|The War of the Shifting Sands No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of quest area 8519)|
T A Pawn on the Eternal Board|QID|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Anachronos.|
A The Charge of the Dragonflights|QID|8555|PRE|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|From Anachronos.|
T The Charge of the Dragonflights|QID|8555|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Anachronos.|
A Azuregos's Magical Ledger|QID|8575|PRE|8555|U|20949|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|Starts from the item Magical Ledger. No coordinates on the wiki; the quest is in Tanaris.|
T Azuregos's Magical Ledger|QID|8575|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Narain Soothfancy.|
A Translating the Ledger|QID|8576|PRE|8575|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|From Narain Soothfancy.|
T Translating the Ledger|QID|8576|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Narain Soothfancy.|
A Never Ask Me About My Business|QID|8584|PRE|8576|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|From Narain Soothfancy.|
C Never Ask Me About My Business|QID|8584|LVL|60|FACTION|Horde|N|Narain Soothfancy in Tanaris wants you to speak with Dirge Quikcleave in Gadgetzan.|
T Never Ask Me About My Business|QID|8584|M|51.0,27.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Dirge Quikcleave. (location: the wiki's Gadgetzan page; Dirge Quikcleave's own page has no point)|
A The Isle of Dread!|QID|8585|PRE|8584|M|51.0,27.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|From Dirge Quikcleave. (location: the wiki's Gadgetzan page; Dirge Quikcleave's own page has no point)|
C The Isle of Dread!|QID|8585|QO|1|M|29.7,79.2|Z|1444; Feralas|LVL|60|FACTION|Horde|N|Lakmaeran's Carcass|
C The Isle of Dread!|QID|8585|QO|2|M|27.7,73.9|Z|1444; Feralas|LVL|60|FACTION|Horde|N|Chimaerok Tenderloin x20|
T The Isle of Dread!|QID|8585|M|51.0,27.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Dirge Quikcleave. (location: the wiki's Gadgetzan page; Dirge Quikcleave's own page has no point)|
A Shadowshard Fragments|QID|7068|M|39.2,86.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|39|N|From Uthel'nay. No exact spot on the wiki. Uthel'nay is a jungle troll mage trainer located in the Valley of Spirits in Orgrimmar. (location: cmangos/tbc-db spawn of npc 7311)|
A Twisted Evils|QID|7028|M|62.0,40.0|Z|1443; Desolace|LVL|41|N|From Willow.|
A Vyletongue Corruption|QID|7029|M|26.0,75.0|Z|1443; Desolace|FACTION|Horde|LVL|41|N|From Vark Battlescar. (location: the wiki's Shadowprey Village page; Vark Battlescar's own page has no point)|
A The Pariah's Instructions|QID|7067|M|46.4,86.6|Z|1443; Desolace|LVL|39|N|From Centaur Pariah.|
A Legends of Maraudon|QID|7044|M|32.1,64.0|Z|1443; Desolace|LVL|41|N|From Cavindra. (location: server spawn data and community quest database agree)|
A Corruption of Earth and Seed|QID|7064|M|26.0,77.0|Z|1443; Desolace|FACTION|Horde|LVL|45|N|From Selendra.|
A Dirge's Kickin' Chimaerok Chops|QID|8586|PRE|8585|M|51.0,27.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|From Dirge Quikcleave. (location: the wiki's Gadgetzan page; Dirge Quikcleave's own page has no point)|
A The Hero of the Day|QID|8799|M|33.0,66.5|Z|1455; Ironforge|LVL|40|N|From Wulmort Jinglepocket.|
C Dirge's Kickin' Chimaerok Chops|QID|8586|QO|1|L|9061 20|M|28.7,68.7|Z|1418; Badlands|LVL|60|FACTION|Horde|N|Goblin Rocket Fuel (20) No coordinates on the wiki; the quest is in Badlands. (location: community quest database spawn of npc 14224, drops item 9061)|
C The Hero of the Day|QID|8799|QO|2|Z|1455; Ironforge|LVL|40|N|Required money: 5 No coordinates on the wiki; the quest is in Ironforge.|
D Enter Maraudon|M|29.1,62.9|Z|1443; Desolace|N|The entrance to Maraudon (Valley of Spears, Desolace). (location: Blizzard Map table, where a ghost returns to the instance)|
C Shadowshard Fragments|QID|7068|QO|1|L|17756 10|Z|280; Maraudon|FACTION|Horde|LVL|39|N|Shadowshard Fragment (10). No exact spot on the wiki. Comes from Shadowshard Rumbler. Shadowshard Rumblers are earth elementals located in the upper Wicked Tunnels in Desolace.|
C Twisted Evils|QID|7028|QO|1|L|17684 15|Z|280; Maraudon|LVL|41|N|Theradric Crystal Carving (15). No exact spot on the wiki. Willow (the quest giver and finisher) can be found in Kormek's Hut, NE of the Kodo Graveyard, outside of the walled area on the map.|
C Vyletongue Corruption|QID|7029|QO|1|U|17693|Z|280; Maraudon|FACTION|Horde|LVL|41|N|Vylestem Vines healed (8). Inside Maraudon.|
C Vyletongue Corruption|QID|7029|QO|2|Z|280; Maraudon|FACTION|Horde|LVL|41|N|Filled Cerulean Vial. Inside Maraudon.|
C The Pariah's Instructions|QID|7067|QO|1|U|17781|Z|280; Maraudon|LVL|39|N|Amulet of Union. Inside Maraudon.|
C The Pariah's Instructions|QID|7067|QO|2|Z|280; Maraudon|LVL|39|N|Amulet of Spirits. No exact spot on the wiki. Comes from The Nameless Prophet. The Nameless Prophet is a centaur located in the tunnels outside Maraudon in Desolace.|
C Legends of Maraudon|QID|7044|QO|1|Z|280; Maraudon|LVL|41|N|Celebrian Diamond. Inside Maraudon.|
C Legends of Maraudon|QID|7044|QO|2|Z|280; Maraudon|LVL|41|N|Celebrian Rod. Inside Maraudon.|
T Legends of Maraudon|QID|7044|Z|280; Maraudon|LVL|41|N|To Celebras the Redeemed. Inside Maraudon.|
A The Scepter of Celebras|QID|7046|PRE|7044|Z|280; Maraudon|LVL|41|N|From Celebras the Redeemed. Inside Maraudon.|
C The Scepter of Celebras|QID|7046|QO|1|Z|280; Maraudon|LVL|41|N|Create the Scepter of Celebras. Inside Maraudon.|
T The Scepter of Celebras|QID|7046|Z|280; Maraudon|LVL|41|N|To Celebras the Redeemed. Inside Maraudon.|
C Corruption of Earth and Seed|QID|7064|QO|1|T|Princess Theradras (tactics)|Z|280; Maraudon|FACTION|Horde|LVL|45|N|Princess Theradras slain. Inside Maraudon.|
A Seeds of Life|QID|7066|Z|280; Maraudon|LVL|39|N|From Zaetar's Spirit. No exact spot on the wiki. Zaetar's Spirit can be found at Zaetar's Grave in Maraudon.|
C Dirge's Kickin' Chimaerok Chops|QID|8586|QO|2|L|8150 20|Z|280; Maraudon|LVL|60|FACTION|Horde|N|Deeprock Salt (20). Inside Maraudon.|
C The Hero of the Day|QID|8799|QO|1|Z|280; Maraudon|LVL|40|N|Deeprock Salt. Inside Maraudon.|
T Shadowshard Fragments|QID|7068|M|39.2,86.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|39|N|To Uthel'nay. No exact spot on the wiki. Uthel'nay is a jungle troll mage trainer located in the Valley of Spirits in Orgrimmar. (location: cmangos/tbc-db spawn of npc 7311)|
T Twisted Evils|QID|7028|M|62.0,40.0|Z|1443; Desolace|LVL|41|N|To Willow.|
T Vyletongue Corruption|QID|7029|M|26.0,75.0|Z|1443; Desolace|FACTION|Horde|LVL|41|N|To Vark Battlescar. (location: the wiki's Shadowprey Village page; Vark Battlescar's own page has no point)|
T The Pariah's Instructions|QID|7067|M|46.4,86.6|Z|1443; Desolace|LVL|39|N|To Centaur Pariah.|
T Corruption of Earth and Seed|QID|7064|M|26.0,77.0|Z|1443; Desolace|FACTION|Horde|LVL|45|N|To Selendra.|
T Dirge's Kickin' Chimaerok Chops|QID|8586|M|51.0,27.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Dirge Quikcleave. (location: the wiki's Gadgetzan page; Dirge Quikcleave's own page has no point)|
T The Hero of the Day|QID|8799|M|37.4,70.2|Z|1455; Ironforge|LVL|40|N|To Holly Preserver. No coordinates on the wiki; the quest is in Ironforge. (location: cmangos/tbc-db spawn of object 180715)|
T Seeds of Life|QID|7066|M|36.2,41.8|Z|1450; Moonglade|LVL|39|N|To Keeper Remulos.|
A Return to Narain|QID|8587|PRE|8586|M|51.0,27.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|From Dirge Quikcleave. (location: the wiki's Gadgetzan page; Dirge Quikcleave's own page has no point)|
T Return to Narain|QID|8587|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Narain Soothfancy.|
]==] })
R({ id="dungeon:tbc:zul-farrak:Alliance", name="Zul'Farrak (Alliance)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1446, faction="Alliance", minlevel=42, maxlevel=50, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Screecher Spirits|QID|3520|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
C Screecher Spirits|QID|3520|QO|1|U|10699|M|46.8,48.5|Z|1444; Feralas|LVL|40|N|Screecher Spirits Collected (3). No exact spot on the wiki. Find and defeat vale screechers in southern and central Feralas, then wave my bramble over their fallen bodies. (location: community quest database spawn of npc 8612)|
T Screecher Spirits|QID|3520|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
A Witherbark Cages|QID|2988|M|14.7,50.5|Z|1425; The Hinterlands|FACTION|Alliance|LVL|40|N|From Gryphon Master Talonaxe. (location: Blizzard map data for Aerie Peak; Gryphon Master Talonaxe's own page has no point)|
C Witherbark Cages|QID|2988|QO|1|M|23.2,58.6|Z|1425; The Hinterlands|FACTION|Alliance|LVL|40|N|Check First Cage (location: wiki revision 1577774)|
C Witherbark Cages|QID|2988|QO|2|M|23.1,58.6|Z|1425; The Hinterlands|FACTION|Alliance|LVL|40|N|Check Second Cage (location: wiki revision 2787247)|
C Witherbark Cages|QID|2988|QO|3|M|32.0,57.5|Z|1425; The Hinterlands|FACTION|Alliance|LVL|40|N|Check Third Cage (location: wiki revision 150376)|
T Witherbark Cages|QID|2988|M|14.7,50.5|Z|1425; The Hinterlands|FACTION|Alliance|LVL|40|N|To Gryphon Master Talonaxe. (location: Blizzard map data for Aerie Peak; Gryphon Master Talonaxe's own page has no point)|
A The Brassbolts Brothers|QID|2769|M|67.0,46.0|Z|1455; Ironforge|FACTION|Alliance|LVL|40|N|From Klockmort Spannerspan.|
T The Brassbolts Brothers|QID|2769|M|78.1,77.1|Z|1441; Thousand Needles|FACTION|Alliance|LVL|40|N|To Wizzle Brassbolts. No exact spot on the wiki. Speak with Wizzle Brassbolts in the Shimmering Flats. (location: cmangos/tbc-db spawn of npc 4453)|
A The Altar of Zul|QID|2989|PRE|2988|M|14.7,50.5|Z|1425; The Hinterlands|FACTION|Alliance|LVL|40|N|From Gryphon Master Talonaxe. (location: Blizzard map data for Aerie Peak; Gryphon Master Talonaxe's own page has no point)|
C The Altar of Zul|QID|2989|QO|1|M|49.0,68.0|Z|1425; The Hinterlands|FACTION|Alliance|LVL|40|N|Search the Altar of Zul|
T The Altar of Zul|QID|2989|M|14.7,50.5|Z|1425; The Hinterlands|FACTION|Alliance|LVL|40|N|To Gryphon Master Talonaxe. (location: Blizzard map data for Aerie Peak; Gryphon Master Talonaxe's own page has no point)|
A Thadius Grimshade|QID|2990|PRE|2989|M|14.7,50.5|Z|1425; The Hinterlands|FACTION|Alliance|LVL|40|N|From Gryphon Master Talonaxe. (location: Blizzard map data for Aerie Peak; Gryphon Master Talonaxe's own page has no point)|
T Thadius Grimshade|QID|2990|M|65.0,19.0|Z|1419; Blasted Lands|FACTION|Alliance|LVL|40|N|To Thadius Grimshade. (location: the wiki's Nethergarde Keep page; Thadius Grimshade's own page has no point)|
A Tran'rek|QID|2864|M|26.9,77.2|Z|1434; Stranglethorn Vale|LVL|40|N|From Krazek. (location: Blizzard map data for Nesingwary's Expedition; Krazek's own page has no point) (location: server spawn data and community quest database agree)|
A Troll Temper|QID|3042|M|51.0,27.0|Z|1446; Tanaris|LVL|40|N|From Trenton Lighthammer. (location: the wiki's Gadgetzan page; Trenton Lighthammer's own page has no point)|
A Tabetha's Task|QID|2861|M|46.6,62.6|Z|1947; The Exodar|LVL|40|N|From Bati.|
A Divino-matic Rod|QID|2768|M|51.0,27.0|Z|1446; Tanaris|LVL|40|N|From Chief Engineer Bilgewhizzle. (location: the wiki's Gadgetzan page; Chief Engineer Bilgewhizzle's own page has no point)|
A Nekrum's Medallion|QID|2991|PRE|2990|M|65.0,19.0|Z|1419; Blasted Lands|FACTION|Alliance|LVL|40|N|From Thadius Grimshade. (location: the wiki's Nethergarde Keep page; Thadius Grimshade's own page has no point)|
A The Prophecy of Mosh'aru|QID|3527|PRE|3520|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
A Gahz'rilla|QID|2770|PRE|2769|M|78.1,77.1|Z|1441; Thousand Needles|LVL|40|N|From Wizzle Brassbolts. No coordinates on the wiki; the quest is in Thousand Needles. (location: cmangos/tbc-db spawn of npc 4453)|
D Enter Zul'Farrak|M|38.7,19.9|Z|1446; Tanaris|N|The entrance to Zul'Farrak (Sandsorrow Watch, Tanaris). (location: Blizzard Map table, where a ghost returns to the instance)|
T Tran'rek|QID|2864|M|51.6,26.8|Z|1446; Tanaris|LVL|40|N|To Tran'rek. (location: Blizzard map data for Zul'Farrak; Tran'rek's own page has no point) (location: server spawn data and community quest database agree)|
A Scarab Shells|QID|2865|PRE|2864|M|51.6,26.8|Z|1446; Tanaris|LVL|40|N|From Tran'rek. (location: Blizzard map data for Zul'Farrak; Tran'rek's own page has no point) (location: server spawn data and community quest database agree)|
C Scarab Shells|QID|2865|QO|1|L|9238 5|Z|219; Zul'Farrak|LVL|40|N|Uncracked Scarab Shell (5). Inside Zul'Farrak.|
C Troll Temper|QID|3042|QO|1|L|9523 20|Z|219; Zul'Farrak|LVL|40|N|Troll Temper (20). Inside Zul'Farrak.|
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
T Gahz'rilla|QID|2770|M|78.1,77.1|Z|1441; Thousand Needles|LVL|40|N|To Wizzle Brassbolts. No exact spot on the wiki. Bring Gahz'rilla's Electrified Scale to Wizzle Brassbolts in the Shimmering Flats. (location: cmangos/tbc-db spawn of npc 4453)|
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
R({ id="dungeon:tbc:zul-farrak:Horde", name="Zul'Farrak (Horde)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1446, faction="Horde", minlevel=42, maxlevel=50, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Venom Bottles|QID|2933|M|23.5,58.8|Z|1425; The Hinterlands|FACTION|Horde|LVL|40|N|From Venom Bottle. No coordinates on the wiki; the quest is in The Hinterlands. (location: cmangos/tbc-db spawn of object 142702)|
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
A Tabetha's Task|QID|2861|M|46.6,62.6|Z|1947; The Exodar|LVL|40|N|From Bati.|
A Divino-matic Rod|QID|2768|M|51.0,27.0|Z|1446; Tanaris|LVL|40|N|From Chief Engineer Bilgewhizzle. (location: the wiki's Gadgetzan page; Chief Engineer Bilgewhizzle's own page has no point)|
A The Prophecy of Mosh'aru|QID|3527|PRE|3520|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
A Gahz'rilla|QID|2770|PRE|2769|M|78.1,77.1|Z|1441; Thousand Needles|LVL|40|N|From Wizzle Brassbolts. No coordinates on the wiki; the quest is in Thousand Needles. (location: cmangos/tbc-db spawn of npc 4453)|
D Enter Zul'Farrak|M|38.7,19.9|Z|1446; Tanaris|N|The entrance to Zul'Farrak (Sandsorrow Watch, Tanaris). (location: Blizzard Map table, where a ghost returns to the instance)|
T Tran'rek|QID|2864|M|51.6,26.8|Z|1446; Tanaris|LVL|40|N|To Tran'rek. (location: Blizzard map data for Zul'Farrak; Tran'rek's own page has no point) (location: server spawn data and community quest database agree)|
A Scarab Shells|QID|2865|PRE|2864|M|51.6,26.8|Z|1446; Tanaris|LVL|40|N|From Tran'rek. (location: Blizzard map data for Zul'Farrak; Tran'rek's own page has no point) (location: server spawn data and community quest database agree)|
C Scarab Shells|QID|2865|QO|1|L|9238 5|Z|219; Zul'Farrak|LVL|40|N|Uncracked Scarab Shell (5). Inside Zul'Farrak.|
C The Spider God|QID|2936|QO|1|Z|219; Zul'Farrak|FACTION|Horde|LVL|40|N|Find the Spider God's name. Inside Zul'Farrak.|
C Troll Temper|QID|3042|QO|1|L|9523 20|Z|219; Zul'Farrak|LVL|40|N|Troll Temper (20). Inside Zul'Farrak.|
C Divino-matic Rod|QID|2768|QO|1|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|Divino-Matic Rod (location: Blizzard map data for Zul'Farrak; Sergeant Bly's own page has no point)|
C The Prophecy of Mosh'aru|QID|3527|QO|1|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|First Mosh'aru Tablet (location: Blizzard map data for Zul'Farrak; Theka the Martyr's own page has no point)|
C The Prophecy of Mosh'aru|QID|3527|QO|2|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|Second Mosh'aru Tablet (location: Blizzard map data for Zul'Farrak; Hydromancer Velratha's own page has no point)|
C Gahz'rilla|QID|2770|QO|1|M|37.4,12.7|Z|1446; Tanaris|LVL|40|N|Gahz'rilla's Electrified Scale (location: Blizzard map data for Zul'Farrak; Gahz'rilla's own page has no point)|
T The Spider God|QID|2936|M|56.0,75.0|Z|1411; Durotar|FACTION|Horde|LVL|40|N|To Master Gadrin. (location: wiki revision 2595223)|
T Troll Temper|QID|3042|M|51.0,27.0|Z|1446; Tanaris|LVL|40|N|To Trenton Lighthammer. (location: the wiki's Gadgetzan page; Trenton Lighthammer's own page has no point)|
T Tabetha's Task|QID|2861|M|46.0,57.0|Z|1445; Dustwallow Marsh|LVL|40|N|To Tabetha. (location: wiki revision 1587198)|
T Divino-matic Rod|QID|2768|M|51.0,27.0|Z|1446; Tanaris|LVL|40|N|To Chief Engineer Bilgewhizzle. (location: the wiki's Gadgetzan page; Chief Engineer Bilgewhizzle's own page has no point)|
T The Prophecy of Mosh'aru|QID|3527|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
T Gahz'rilla|QID|2770|M|78.1,77.1|Z|1441; Thousand Needles|LVL|40|N|To Wizzle Brassbolts. No exact spot on the wiki. Bring Gahz'rilla's Electrified Scale to Wizzle Brassbolts in the Shimmering Flats. (location: cmangos/tbc-db spawn of npc 4453)|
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
R({ id="dungeon:tbc:temple-of-atal-hakkar:Alliance", name="Temple of Atal'Hakkar (Alliance)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1435, faction="Alliance", minlevel=45, maxlevel=54, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Rhapsody Shindigger|QID|1451|M|14.7,50.5|Z|1425; The Hinterlands|FACTION|Alliance|LVL|38|N|From Gryphon Master Talonaxe. (location: Blizzard map data for Aerie Peak; Gryphon Master Talonaxe's own page has no point)|
T Rhapsody Shindigger|QID|1451|M|25.0,47.0|Z|1425; The Hinterlands|FACTION|Alliance|LVL|38|N|To Rhapsody Shindigger.|
A Rhapsody's Kalimdor Kocktail|QID|1452|PRE|1451|M|25.0,47.0|Z|1425; The Hinterlands|FACTION|Alliance|LVL|38|N|From Rhapsody Shindigger.|
C Rhapsody's Kalimdor Kocktail|QID|1452|QO|1|L|6257 3|M|40.2,65.3|Z|1446; Tanaris|FACTION|Alliance|LVL|38|N|Roc Gizzard (3)|
C Rhapsody's Kalimdor Kocktail|QID|1452|QO|2|L|6258 3|M|78.0,45.4|Z|1444; Feralas|FACTION|Alliance|LVL|38|N|Ironfur Liver (3) No coordinates on the wiki; the quest is in Feralas. (location: community quest database spawn of npc 5268, drops item 6258)|
C Rhapsody's Kalimdor Kocktail|QID|1452|QO|3|L|6259 3|M|43.9,23.8|Z|1444; Feralas|FACTION|Alliance|LVL|38|N|Groddoc Liver (3) No coordinates on the wiki; the quest is in Feralas. (location: community quest database spawn of npc 5262, drops item 6259)|
T Rhapsody's Kalimdor Kocktail|QID|1452|M|25.0,47.0|Z|1425; The Hinterlands|FACTION|Alliance|LVL|38|N|To Rhapsody Shindigger.|
A Rhapsody's Tale|QID|1469|PRE|1452|M|25.0,47.0|Z|1425; The Hinterlands|FACTION|Alliance|LVL|41|N|From Rhapsody Shindigger.|
T Rhapsody's Tale|QID|1469|M|64.3,20.6|Z|1453; Stormwind City|FACTION|Alliance|LVL|41|N|To Brohann Caskbelly. No exact spot on the wiki. Brohann Caskbelly is a dwarf quest giver located in the Dwarven District of Stormwind City. (location: cmangos/tbc-db spawn of npc 5384)|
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
A Muigin and Larion|QID|4141|M|43.0,9.5|Z|1449; Un'Goro Crater|FACTION|Alliance|LVL|47|N|From Muigin.|
C Muigin and Larion|QID|4141|QO|1|L|11316 15|M|42.1,61.7|Z|1449; Un'Goro Crater|FACTION|Alliance|LVL|47|N|Bloodpetal (item) (15)|
T Muigin and Larion|QID|4141|M|43.0,9.5|Z|1449; Un'Goro Crater|FACTION|Alliance|LVL|47|N|To Muigin.|
A A Visit to Gregan|QID|4142|PRE|4141|M|43.0,9.5|Z|1449; Un'Goro Crater|FACTION|Alliance|LVL|47|N|From Muigin.|
T A Visit to Gregan|QID|4142|M|45.0,25.0|Z|1444; Feralas|FACTION|Alliance|LVL|47|N|To Gregan Brewspewer.|
A The Hunter's Charm|QID|8151|M|66.7,17.8|Z|1454; Orgrimmar|C|Hunter|LVL|50|N|From Holt Thunderhorn.|
T The Hunter's Charm|QID|8151|M|42.4,42.7|Z|1447; Azshara|C|Hunter|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
A Courser Antlers|QID|8153|PRE|8151|M|42.4,42.7|Z|1447; Azshara|C|Hunter|LVL|50|N|From Ogtinc. (location: wiki revision 4096011)|
C Courser Antlers|QID|8153|QO|1|L|20017 2|M|39.2,69.2;59.2,28.7;39.2,69.2|Z|1447; Azshara|C|Hunter|LVL|50|N|Perfect Courser Antler (2)|
T Courser Antlers|QID|8153|M|42.4,42.7|Z|1447; Azshara|C|Hunter|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
A Wavethrashing|QID|8231|PRE|8153|M|42.4,42.7|Z|1447; Azshara|C|Hunter|LVL|50|N|From Ogtinc. (location: wiki revision 4096011)|
C Wavethrashing|QID|8231|QO|1|L|20087 6|M|68.6,88.3|Z|1447; Azshara|C|Hunter|LVL|50|N|Wavethrasher Scales (6). No exact spot on the wiki. Comes from Young Wavethrasher. Young Wavethrashers are hydras that live off the coast of northern Azshara. (location: community quest database spawn of npc 6349, drops item 20087)|
T Wavethrashing|QID|8231|M|42.4,42.7|Z|1447; Azshara|C|Hunter|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
A A Simple Request|QID|8233|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|From Rogue Trainer. No coordinates on the wiki; the quest is in Hillsbrad Foothills.|
T A Simple Request|QID|8233|M|84.3,17.7|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|To Lord Jorach Ravenholdt.|
A Sealed Azure Bag|QID|8234|PRE|8233|M|84.3,17.7|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|From Lord Jorach Ravenholdt.|
C Sealed Azure Bag|QID|8234|QO|1|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|Sealed Azure Bag. No exact spot on the wiki. Retrieve the Sealed Azure Bag from the Timbermaw Shaman in Azshara.|
T Sealed Azure Bag|QID|8234|M|29.2,40.2|Z|1447; Azshara|C|Rogue|LVL|50|N|To Archmage Xylem. (location: server spawn data and community quest database agree)|
A Encoded Fragments|QID|8235|PRE|8234|M|29.2,40.2|Z|1447; Azshara|C|Rogue|LVL|50|N|From Archmage Xylem. (location: server spawn data and community quest database agree)|
C Encoded Fragments|QID|8235|QO|1|L|20023 10|M|50.8,75.6|Z|1447; Azshara|C|Rogue|LVL|50|N|Encoded Fragment (10). No exact spot on the wiki. The Encoded Fragments only dropped off the Forest Ooze creatures in Northeast and Southern Azshara. You'll find them in northeast Azshara. (location: community quest database spawn of npc 8761, drops item 20023)|
T Encoded Fragments|QID|8235|M|29.2,40.2|Z|1447; Azshara|C|Rogue|LVL|50|N|To Archmage Xylem. (location: server spawn data and community quest database agree)|
A Magic Dust|QID|8251|M|29.2,40.2|Z|1447; Azshara|C|Mage|LVL|50|N|From Archmage Xylem. (location: server spawn data and community quest database agree)|
C Magic Dust|QID|8251|QO|1|L|20028 10|M|57.0,25.0|Z|1447; Azshara|C|Mage|LVL|50|N|Glittering Dust (10) (location: the wiki's Thalassian Base Camp page; Blood Elf Surveyor's own page has no point)|
T Magic Dust|QID|8251|M|29.2,40.2|Z|1447; Azshara|C|Mage|LVL|50|N|To Archmage Xylem. (location: server spawn data and community quest database agree)|
A The Siren's Coral|QID|8252|PRE|8251|M|29.2,40.2|Z|1447; Azshara|C|Mage|LVL|50|N|From Archmage Xylem. (location: server spawn data and community quest database agree)|
C The Siren's Coral|QID|8252|QO|1|L|20029 6|M|36.7,54.3|Z|1447; Azshara|C|Mage|LVL|50|N|Enchanted Coral (6) (location: Blizzard map data for Ruins of Eldarath; Spitelash Siren's own page has no point)|
T The Siren's Coral|QID|8252|M|29.2,40.2|Z|1447; Azshara|C|Mage|LVL|50|N|To Archmage Xylem. (location: server spawn data and community quest database agree)|
A Cenarion Aid|QID|8254|Z|1447; Azshara|C|Priest|LVL|50|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Azshara.|
T Cenarion Aid|QID|8254|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
A Of Coursers We Know|QID|8255|PRE|8254|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|From Ogtinc. (location: wiki revision 4096011)|
C Of Coursers We Know|QID|8255|QO|1|L|20027 4|M|39.2,69.2;59.2,28.7;39.2,69.2|Z|1447; Azshara|C|Priest|LVL|50|N|Healthy Courser Gland (4)|
T Of Coursers We Know|QID|8255|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
A The Ichor of Undeath|QID|8256|PRE|8255|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|From Ogtinc. (location: wiki revision 4096011)|
C The Ichor of Undeath|QID|8256|QO|1|M|17.3,70.7|Z|1447; Azshara|C|Priest|LVL|50|N|Ichor of Undeath. No exact spot on the wiki. The Ichor drop from Lingering Highborne ghosts that wander the Ruins of Eldarath, as well as the Shadowsong Shrine to the west. (location: community quest database spawn of npc 6116, drops item 7972)|
T The Ichor of Undeath|QID|8256|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
A Chillwind Camp|QID|8415|M|51.6,43.2|Z|1957; Isle of Quel'Danas|FACTION|Alliance|C|Paladin|LVL|50|N|From Lord Grayson Shadowbreaker.|
T Chillwind Camp|QID|8415|M|42.7,84.0|Z|1422; Western Plaguelands|FACTION|Alliance|C|Paladin|LVL|50|N|To Commander Ashlam Valorfist. No exact spot on the wiki. The wiki lists Commander Ashlam Valorfist at Chillwind Camp, Western Plaguelands. (location: cmangos/tbc-db spawn of npc 10838)|
A Dispelling Evil|QID|8414|PRE|8415|M|42.7,84.0|Z|1422; Western Plaguelands|FACTION|Alliance|C|Paladin|LVL|50|N|From Commander Ashlam Valorfist. No exact spot on the wiki. The wiki lists Commander Ashlam Valorfist at Chillwind Camp, Western Plaguelands. (location: cmangos/tbc-db spawn of npc 10838)|
C Dispelling Evil|QID|8414|QO|1|L|12840 20|M|30.8,16.2|Z|1423; Eastern Plaguelands|FACTION|Alliance|C|Paladin|LVL|50|N|Minion's Scourgestone (20)|
T Dispelling Evil|QID|8414|M|52.0,83.0|Z|1422; Western Plaguelands|FACTION|Alliance|C|Paladin|LVL|50|N|To High Priest Thel'danis. (location: the wiki's Uther's Tomb page; High Priest Thel'danis's own page has no point)|
A Inert Scourgestones|QID|8416|PRE|8414|M|52.0,83.0|Z|1422; Western Plaguelands|FACTION|Alliance|C|Paladin|LVL|50|N|From High Priest Thel'danis. (location: the wiki's Uther's Tomb page; High Priest Thel'danis's own page has no point)|
T Inert Scourgestones|QID|8416|M|42.7,84.0|Z|1422; Western Plaguelands|FACTION|Alliance|C|Paladin|LVL|50|N|To Commander Ashlam Valorfist. No exact spot on the wiki. The wiki lists Commander Ashlam Valorfist at Chillwind Camp, Western Plaguelands. (location: cmangos/tbc-db spawn of npc 10838)|
A A Troubled Spirit|QID|8417|M|55.6,82.3|Z|1947; The Exodar|C|Warrior|LVL|50|N|From Behomat. No exact spot on the wiki. Behomat is a draenei warrior trainer located at the Ring of Arms in the Trader's Tier in the Exodar. (location: cmangos/tbc-db spawn of npc 17120)|
T A Troubled Spirit|QID|8417|M|34.0,66.0|Z|1435; Swamp of Sorrows|C|Warrior|LVL|50|N|To Fallen Hero of the Horde.|
A An Imp's Request|QID|8419|M|48.6,55.6|Z|1435; Swamp of Sorrows|C|Warlock|LVL|50|N|From Warlock trainer. No coordinates on the wiki; the quest is in Swamp of Sorrows. (location: cmangos/tbc-db spawn of npc 988)|
C An Imp's Request|QID|8419|QO|1|M|14.0,34.0|Z|1435; Swamp of Sorrows|C|Warlock|LVL|50|N|Felcloth|
T An Imp's Request|QID|8419|M|41.0,45.0|Z|1448; Felwood|C|Warlock|LVL|50|N|To Impsy. (location: wiki revision 255575)|
A The Wrong Stuff|QID|8421|PRE|8419|M|41.0,45.0|Z|1448; Felwood|C|Warlock|LVL|50|N|From Impsy. (location: wiki revision 255575)|
C The Wrong Stuff|QID|8421|QO|1|L|20613 10|M|51.0,24.9|Z|1448; Felwood|C|Warlock|LVL|50|N|Rotting Wood (10) No coordinates on the wiki; the quest is in Felwood. (location: community quest database spawn of npc 7139, drops item 20613)|
C The Wrong Stuff|QID|8421|QO|2|L|20614 4|M|33.3,48.2|Z|1448; Felwood|C|Warlock|LVL|50|N|Bloodvenom Essence (4)|
T The Wrong Stuff|QID|8421|M|41.0,45.0|Z|1448; Felwood|C|Warlock|LVL|50|N|To Impsy. (location: wiki revision 255575)|
A Warrior Kinship|QID|8423|PRE|8417|M|34.0,66.0|Z|1435; Swamp of Sorrows|C|Warrior|LVL|50|N|From Fallen Hero of the Horde.|
C Warrior Kinship|QID|8423|QO|1|T|Helboar (mob)|M|53.6,50.5|Z|1419; Blasted Lands|C|Warrior|LVL|50|N|Helboar slain (7) No coordinates on the wiki; the quest is in Blasted Lands. (location: cmangos/tbc-db spawn of npc 5993)|
T Warrior Kinship|QID|8423|M|34.0,66.0|Z|1435; Swamp of Sorrows|C|Warrior|LVL|50|N|To Fallen Hero of the Horde.|
A War on the Shadowsworn|QID|8424|PRE|8423|M|34.0,66.0|Z|1435; Swamp of Sorrows|C|Warrior|LVL|50|N|From Fallen Hero of the Horde.|
C War on the Shadowsworn|QID|8424|QO|1|T|Shadowsworn Adept|M|67.9,31.5|Z|1419; Blasted Lands|C|Warrior|LVL|50|N|Shadowsworn Adept slain (20)|
C War on the Shadowsworn|QID|8424|QO|2|T|Shadowsworn Cultist|M|67.9,31.5|Z|1419; Blasted Lands|C|Warrior|LVL|50|N|Shadowsworn Cultist slain (10)|
C War on the Shadowsworn|QID|8424|QO|3|T|Shadowsworn Thug|M|67.5,31.7|Z|1419; Blasted Lands|C|Warrior|LVL|50|N|Shadowsworn Thug slain (20)|
T War on the Shadowsworn|QID|8424|M|34.0,66.0|Z|1435; Swamp of Sorrows|C|Warrior|LVL|50|N|To Fallen Hero of the Horde.|
A Torwa Pathfinder|QID|9063|M|34.7,7.3|Z|1457; Darnassus|C|Druid|LVL|50|N|From Denatharion.|
T Torwa Pathfinder|QID|9063|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|To Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9619)|
A Bloodpetal Poison|QID|9052|PRE|9063|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|From Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9619)|
C Bloodpetal Poison|QID|9052|QO|1|L|22435 8|M|47.9,84.1|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|Gorishi Sting (8). No exact spot on the wiki. Comes from Gorishi Wasp. Gorishi Wasps are silithid wasps found at the Slithering Scar in Un'Goro Crater. (location: community quest database spawn of npc 6553, drops item 22435)|
C Bloodpetal Poison|QID|9052|QO|2|L|22434 8|M|44.6,42.5|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|Bloodcap (8) No coordinates on the wiki; the quest is in Un'Goro Crater. (location: community quest database spawn of object 164958, drops item 22434)|
T Bloodpetal Poison|QID|9052|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|To Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9619)|
A Toxic Test|QID|9051|PRE|9052|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|From Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9619)|
C Toxic Test|QID|9051|QO|1|U|22432|C|Druid|M|34.6,22.4|Z|1449; Un'Goro Crater|LVL|50|N|Devilsaur stabbed with barb No coordinates on the wiki. (location: community quest database spawn of npc 6498)|
T Toxic Test|QID|9051|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|To Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9619)|
A What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C What Tomorrow Brings|QID|8286|QO|1|Z|1451; Silithus|LVL|60|N|Discover the Brood of Nozdormu No coordinates on the wiki; the quest is in Silithus.|
T What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Only One May Rise|QID|8288|PRE|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C Only One May Rise|QID|8288|QO|1|M|48.5,57.5|Z|287; Blackwing Lair|LVL|60|N|Head of the Broodlord Lashlayer|
T Only One May Rise|QID|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A The Path of the Righteous|QID|8301|PRE|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C The Path of the Righteous|QID|8301|QO|1|L|20384 200|U|20402|M|27.9,61.8|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|Silithid Carapace Fragment (200) No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 11727, drops item 20384)|
T The Path of the Righteous|QID|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Anachronos|QID|8303|PRE|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
T Anachronos|QID|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Anachronos.|
A Long Forgotten Memories|QID|8305|PRE|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|From Anachronos.|
C Long Forgotten Memories|QID|8305|LVL|60|FACTION|Alliance|N|Locate the Crystalline Tear in Silithus and gaze into its depths.|
T Long Forgotten Memories|QID|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|To Crystalline Tear.|
A A Pawn on the Eternal Board|QID|8519|PRE|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|From Crystalline Tear.|
C A Pawn on the Eternal Board|QID|8519|QO|1|M|29.0,92.1|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|The War of the Shifting Sands No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of quest area 8519)|
T A Pawn on the Eternal Board|QID|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Anachronos.|
A The Charge of the Dragonflights|QID|8555|PRE|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|From Anachronos.|
T The Charge of the Dragonflights|QID|8555|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Anachronos.|
A Into The Temple of Atal'Hakkar|QID|1475|PRE|1469|M|64.3,20.6|Z|1453; Stormwind City|FACTION|Alliance|LVL|39|N|From Brohann Caskbelly. No exact spot on the wiki. Brohann Caskbelly is a dwarf quest giver located in the Dwarven District of Stormwind City. (location: cmangos/tbc-db spawn of npc 5384)|
A Haze of Evil|QID|4143|PRE|4142|M|45.0,25.0|Z|1444; Feralas|FACTION|Alliance|LVL|47|N|From Gregan Brewspewer.|
A The Green Drake|QID|8232|PRE|8231|M|42.4,42.7|Z|1447; Azshara|C|Hunter|LVL|50|N|From Ogtinc. (location: wiki revision 4096011)|
A The Azure Key|QID|8236|PRE|8235|M|29.2,40.2|Z|1447; Azshara|C|Rogue|LVL|50|N|From Archmage Xylem. (location: server spawn data and community quest database agree)|
A Destroy Morphaz|QID|8253|PRE|8252|M|29.2,40.2|Z|1447; Azshara|C|Mage|LVL|50|N|From Archmage Xylem. (location: server spawn data and community quest database agree)|
A Blood of Morphaz|QID|8257|PRE|8256|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|From Ogtinc. (location: wiki revision 4096011)|
A Forging the Mightstone|QID|8418|PRE|8416|M|42.7,84.0|Z|1422; Western Plaguelands|FACTION|Alliance|C|Paladin|LVL|50|N|From Commander Ashlam Valorfist. No exact spot on the wiki. The wiki lists Commander Ashlam Valorfist at Chillwind Camp, Western Plaguelands. (location: cmangos/tbc-db spawn of npc 10838)|
A Trolls of a Feather|QID|8422|PRE|8421|M|41.0,45.0|Z|1448; Felwood|C|Warlock|LVL|50|N|From Impsy. (location: wiki revision 255575)|
A Voodoo Feathers|QID|8425|PRE|8424|M|34.0,66.0|Z|1435; Swamp of Sorrows|C|Warrior|LVL|50|N|From Fallen Hero of the Horde.|
A A Better Ingredient|QID|9053|PRE|9051|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|From Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9619)|
A Jammal'an the Prophet|QID|1446|M|33.0,75.0|Z|1425; The Hinterlands|LVL|38|N|From Atal'ai Exile. (location: wiki revision 2361000)|
A The God Hakkar|QID|3528|PRE|4787|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
A The Essence of Eranikus|QID|3373|U|10454|Z|220; The Temple of Atal'Hakkar|LVL|48|N|Starts from the item Essence of Eranikus. (zone only: the wiki's Essence of Eranikus page names where it drops, with no point)|
A Eranikus, Tyrant of the Dream|QID|8733|PRE|8555|M|27.4,44.6|Z|1438; Teldrassil|LVL|60|FACTION|Alliance|N|From Malfurion Stormrage.|
D Enter Temple of Atal'Hakkar|M|76.9,43.9|Z|1435; Swamp of Sorrows|N|The entrance to Temple of Atal'Hakkar (Pool of Tears, Swamp of Sorrows). (location: Blizzard Map table, where a ghost returns to the instance)|
C Into The Temple of Atal'Hakkar|QID|1475|QO|1|L|6288 10|Z|220; The Temple of Atal'Hakkar|FACTION|Alliance|LVL|39|N|Atal'ai Tablet (10). Inside Temple of Atal'Hakkar.|
C Haze of Evil|QID|4143|QO|1|L|11318 5|Z|220; The Temple of Atal'Hakkar|FACTION|Alliance|LVL|47|N|Atal'ai Haze (5). No exact spot on the wiki. Comes from Deep Lurker. Deep Lurkers are elite bog beasts found in the Sunken Temple.|
C The Green Drake|QID|8232|QO|1|Z|220; The Temple of Atal'Hakkar|C|Hunter|LVL|50|N|Tooth of Morphaz. No exact spot on the wiki. Morphaz dwells deep in Temple of Atal'Hakkar, the entrance to which lies in Swamp of Sorrows.|
C The Azure Key|QID|8236|QO|1|Z|220; The Temple of Atal'Hakkar|C|Rogue|LVL|50|N|Azure Key. No exact spot on the wiki. The drake has made its home deep in the Temple of Atal'Hakkar, the entrance to which lies in the Swamp of Sorrows.|
C Destroy Morphaz|QID|8253|QO|1|Z|220; The Temple of Atal'Hakkar|C|Mage|LVL|50|N|Arcane Shard. Inside Temple of Atal'Hakkar.|
C Blood of Morphaz|QID|8257|QO|1|Z|220; The Temple of Atal'Hakkar|C|Priest|LVL|50|N|Blood of Morphaz. No exact spot on the wiki. The entrance to the sunken temple can be found in the Swamp of Sorrows.|
C Forging the Mightstone|QID|8418|QO|1|L|20606 2|Z|220; The Temple of Atal'Hakkar|FACTION|Alliance|C|Paladin|LVL|50|N|Amber Voodoo Feather (2). Inside Temple of Atal'Hakkar.|
C Forging the Mightstone|QID|8418|QO|2|L|20607 2|Z|220; The Temple of Atal'Hakkar|FACTION|Alliance|C|Paladin|LVL|50|N|Blue Voodoo Feather (2). Inside Temple of Atal'Hakkar.|
C Forging the Mightstone|QID|8418|QO|3|L|20608 2|Z|220; The Temple of Atal'Hakkar|FACTION|Alliance|C|Paladin|LVL|50|N|Green Voodoo Feather (2). Inside Temple of Atal'Hakkar.|
C Trolls of a Feather|QID|8422|QO|1|L|20606 2|Z|220; The Temple of Atal'Hakkar|C|Warlock|LVL|50|N|Amber Voodoo Feather (2). No exact spot on the wiki. Bring a total of 6 Voodoo Feathers from the trolls in Sunken Temple.|
C Trolls of a Feather|QID|8422|QO|2|L|20607 2|Z|220; The Temple of Atal'Hakkar|C|Warlock|LVL|50|N|Blue Voodoo Feather (2). No exact spot on the wiki. Bring a total of 6 Voodoo Feathers from the trolls in Sunken Temple.|
C Trolls of a Feather|QID|8422|QO|3|L|20608 2|Z|220; The Temple of Atal'Hakkar|C|Warlock|LVL|50|N|Green Voodoo Feather (2). No exact spot on the wiki. Bring a total of 6 Voodoo Feathers from the trolls in Sunken Temple.|
C Voodoo Feathers|QID|8425|QO|1|L|20606 2|Z|220; The Temple of Atal'Hakkar|C|Warrior|LVL|50|N|Amber Voodoo Feather (2). No exact spot on the wiki. Fallen Hero of the Horde in Swamp of Sorrows wants you to kill the 6 Troll minibosses in the Sunken Temple and bring him the Voodoo Feathers that they drop.|
C Voodoo Feathers|QID|8425|QO|2|L|20607 2|Z|220; The Temple of Atal'Hakkar|C|Warrior|LVL|50|N|Blue Voodoo Feather (2). No exact spot on the wiki. Fallen Hero of the Horde in Swamp of Sorrows wants you to kill the 6 Troll minibosses in the Sunken Temple and bring him the Voodoo Feathers that they drop.|
C Voodoo Feathers|QID|8425|QO|3|L|20608 2|Z|220; The Temple of Atal'Hakkar|C|Warrior|LVL|50|N|Green Voodoo Feather (2). No exact spot on the wiki. Fallen Hero of the Horde in Swamp of Sorrows wants you to kill the 6 Troll minibosses in the Sunken Temple and bring him the Voodoo Feathers that they drop.|
C A Better Ingredient|QID|9053|QO|1|Z|220; The Temple of Atal'Hakkar|C|Druid|LVL|50|N|Putrid Vine. Inside Temple of Atal'Hakkar.|
C Jammal'an the Prophet|QID|1446|QO|1|Z|220; The Temple of Atal'Hakkar|LVL|38|N|Head of Jammal'an. No exact spot on the wiki. Comes from Jammal'an the Prophet. The wiki lists Jammal'an the Prophet at Lair of the Chosen, The Temple of Atal'Hakkar, Swamp of Sorrows.|
C The God Hakkar|QID|3528|QO|1|U|10465|Z|220; The Temple of Atal'Hakkar|LVL|40|N|Filled Egg of Hakkar. Inside Temple of Atal'Hakkar.|
C The Essence of Eranikus|QID|3373|LVL|48|Z|220; The Temple of Atal'Hakkar|N|Place the Essence of Eranikus in the Essence Font located in this lair in the Sunken Temple.|
T The Essence of Eranikus|QID|3373|M|71.2,81.8|Z|220; The Temple of Atal'Hakkar|LVL|48|N|To Essence Font. No exact spot on the wiki. Place the Essence of Eranikus in the Essence Font located in this lair in the Sunken Temple. (location: cmangos/tbc-db spawn of object 148512)|
T Into The Temple of Atal'Hakkar|QID|1475|M|64.3,20.6|Z|1453; Stormwind City|FACTION|Alliance|LVL|39|N|To Brohann Caskbelly. No exact spot on the wiki. Brohann Caskbelly is a dwarf quest giver located in the Dwarven District of Stormwind City. (location: cmangos/tbc-db spawn of npc 5384)|
T Haze of Evil|QID|4143|M|43.0,9.5|Z|1449; Un'Goro Crater|FACTION|Alliance|LVL|47|N|To Muigin.|
T The Green Drake|QID|8232|M|42.4,42.7|Z|1447; Azshara|C|Hunter|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
T The Azure Key|QID|8236|M|84.3,17.7|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|To Lord Jorach Ravenholdt.|
T Destroy Morphaz|QID|8253|M|29.2,40.2|Z|1447; Azshara|C|Mage|LVL|50|N|To Archmage Xylem. (location: server spawn data and community quest database agree)|
T Blood of Morphaz|QID|8257|M|51.0,80.0|Z|1448; Felwood|C|Priest|LVL|50|N|To Greta Mosshoof. (location: the wiki's Emerald Sanctuary page; Greta Mosshoof's own page has no point)|
T Forging the Mightstone|QID|8418|M|42.7,84.0|Z|1422; Western Plaguelands|FACTION|Alliance|C|Paladin|LVL|50|N|To Commander Ashlam Valorfist. No exact spot on the wiki. The wiki lists Commander Ashlam Valorfist at Chillwind Camp, Western Plaguelands. (location: cmangos/tbc-db spawn of npc 10838)|
T Trolls of a Feather|QID|8422|M|41.0,45.0|Z|1448; Felwood|C|Warlock|LVL|50|N|To Impsy. (location: wiki revision 255575)|
T Voodoo Feathers|QID|8425|M|34.0,66.0|Z|1435; Swamp of Sorrows|C|Warrior|LVL|50|N|To Fallen Hero of the Horde.|
T A Better Ingredient|QID|9053|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|To Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9619)|
T Jammal'an the Prophet|QID|1446|M|33.0,75.0|Z|1425; The Hinterlands|LVL|38|N|To Atal'ai Exile. (location: wiki revision 2361000)|
T The God Hakkar|QID|3528|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
T Eranikus, Tyrant of the Dream|QID|8733|M|37.0,48.0|Z|1438; Teldrassil|LVL|60|FACTION|Alliance|N|To Forest Wisp.|
A The Essence of Eranikus|QID|3374|PRE|3373|U|10589|M|13.6,71.6|Z|1435; Swamp of Sorrows|LVL|50|N|From Oathstone of Ysera's Dragonflight; the item Oathstone of Ysera's Dragonflight starts it too. (point: the wiki's Lord Itharius page)|
C The Essence of Eranikus|QID|3374|QO|1|M|13.6,71.6|Z|1435; Swamp of Sorrows|LVL|50|N|Oathstone of Ysera's Dragonflight|
D Enter Temple of Atal'Hakkar again|M|76.9,43.9|Z|1435; Swamp of Sorrows|N|The entrance to Temple of Atal'Hakkar (Pool of Tears, Swamp of Sorrows). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Essence of Eranikus|QID|3374|QO|2|Z|220; The Temple of Atal'Hakkar|LVL|50|N|Chained Essence of Eranikus. Inside Temple of Atal'Hakkar.|
T The Essence of Eranikus|QID|3374|M|13.6,71.6|Z|1435; Swamp of Sorrows|LVL|50|N|To Itharius.|
A Bloodpetal Sprouts|QID|4144|PRE|4143|M|43.0,9.5|Z|1449; Un'Goro Crater|FACTION|Alliance|LVL|47|N|From Muigin.|
C Bloodpetal Sprouts|QID|4144|QO|1|L|11315 3|M|32.4,42.0|Z|1449; Un'Goro Crater|FACTION|Alliance|LVL|47|N|Bloodpetal Sprout (3) No coordinates on the wiki; the quest is in Un'Goro Crater. (location: community quest database spawn of npc 9167, drops item 11315)|
T Bloodpetal Sprouts|QID|4144|M|43.0,9.5|Z|1449; Un'Goro Crater|FACTION|Alliance|LVL|47|N|To Muigin.|
A In Eranikus' Own Words|QID|3512|PRE|3374|M|13.6,71.6|Z|1435; Swamp of Sorrows|LVL|50|N|From Itharius.|
T In Eranikus' Own Words|QID|3512|M|67.0,27.0|Z|1452; Winterspring|LVL|50|N|To Umbranse the Spiritspeaker.|
A The Lost Tablets of Mosh'aru|QID|5065|PRE|3528|M|66.9,24.0|Z|1446; Tanaris|LVL|46|N|From Prospector Ironboot. (location: wiki revision 4955158)|
C The Lost Tablets of Mosh'aru|QID|5065|QO|1|M|66.0,9.0|Z|1423; Eastern Plaguelands|LVL|46|N|Third Mosh'aru Tablet|
C The Lost Tablets of Mosh'aru|QID|5065|QO|2|M|67.0,11.0|Z|1423; Eastern Plaguelands|LVL|46|N|Fourth Mosh'aru Tablet|
T The Lost Tablets of Mosh'aru|QID|5065|M|66.9,24.0|Z|1446; Tanaris|LVL|46|N|To Prospector Ironboot. (location: wiki revision 4955158)|
A Tyrande and Remulos|QID|8734|PRE|8733|M|37.0,48.0|Z|1438; Teldrassil|LVL|60|N|From Forest Wisp.|
T Tyrande and Remulos|QID|8734|M|36.2,41.8|Z|1450; Moonglade|LVL|60|N|To Keeper Remulos.|
]==] })
R({ id="dungeon:tbc:temple-of-atal-hakkar:Horde", name="Temple of Atal'Hakkar (Horde)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1435, faction="Horde", minlevel=45, maxlevel=54, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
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
A Larion and Muigin|QID|4145|M|45.5,8.7|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|From Larion. No exact spot on the wiki. Larion is a dwarf located at Marshal's Refuge in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9118)|
C Larion and Muigin|QID|4145|QO|1|T|Bloodpetal Lasher|M|53.4,35.9|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|Bloodpetal Lasher slain (5)|
C Larion and Muigin|QID|4145|QO|2|T|Bloodpetal Trapper|M|23.2,57.9|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|Bloodpetal Trapper slain (5)|
C Larion and Muigin|QID|4145|QO|3|T|Bloodpetal Flayer|M|42.1,61.7|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|Bloodpetal Flayer slain (5)|
C Larion and Muigin|QID|4145|QO|4|T|Bloodpetal Thresher|M|67.2,34.8|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|Bloodpetal Thresher slain (5). No exact spot on the wiki. Bloodpetal Threshers are bloodpetals found in north-eastern Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 6511)|
T Larion and Muigin|QID|4145|M|45.5,8.7|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|To Larion. No exact spot on the wiki. Larion is a dwarf located at Marshal's Refuge in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9118)|
A Marvon's Workshop|QID|4147|PRE|4145|M|45.5,8.7|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|From Larion. No exact spot on the wiki. Larion is a dwarf located at Marshal's Refuge in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9118)|
T Marvon's Workshop|QID|4147|M|62.0,39.0|Z|1413; The Barrens|FACTION|Horde|LVL|47|N|To Liv Rizzlefix. (location: wiki revision 4169006)|
A The Hunter's Charm|QID|8151|M|66.7,17.8|Z|1454; Orgrimmar|C|Hunter|LVL|50|N|From Holt Thunderhorn.|
T The Hunter's Charm|QID|8151|M|42.4,42.7|Z|1447; Azshara|C|Hunter|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
A Courser Antlers|QID|8153|PRE|8151|M|42.4,42.7|Z|1447; Azshara|C|Hunter|LVL|50|N|From Ogtinc. (location: wiki revision 4096011)|
C Courser Antlers|QID|8153|QO|1|L|20017 2|M|39.2,69.2;59.2,28.7;39.2,69.2|Z|1447; Azshara|C|Hunter|LVL|50|N|Perfect Courser Antler (2)|
T Courser Antlers|QID|8153|M|42.4,42.7|Z|1447; Azshara|C|Hunter|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
A Wavethrashing|QID|8231|PRE|8153|M|42.4,42.7|Z|1447; Azshara|C|Hunter|LVL|50|N|From Ogtinc. (location: wiki revision 4096011)|
C Wavethrashing|QID|8231|QO|1|L|20087 6|M|68.6,88.3|Z|1447; Azshara|C|Hunter|LVL|50|N|Wavethrasher Scales (6). No exact spot on the wiki. Comes from Young Wavethrasher. Young Wavethrashers are hydras that live off the coast of northern Azshara. (location: community quest database spawn of npc 6349, drops item 20087)|
T Wavethrashing|QID|8231|M|42.4,42.7|Z|1447; Azshara|C|Hunter|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
A A Simple Request|QID|8233|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|From Rogue Trainer. No coordinates on the wiki; the quest is in Hillsbrad Foothills.|
T A Simple Request|QID|8233|M|84.3,17.7|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|To Lord Jorach Ravenholdt.|
A Sealed Azure Bag|QID|8234|PRE|8233|M|84.3,17.7|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|From Lord Jorach Ravenholdt.|
C Sealed Azure Bag|QID|8234|QO|1|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|Sealed Azure Bag. No exact spot on the wiki. Retrieve the Sealed Azure Bag from the Timbermaw Shaman in Azshara.|
T Sealed Azure Bag|QID|8234|M|29.2,40.2|Z|1447; Azshara|C|Rogue|LVL|50|N|To Archmage Xylem. (location: server spawn data and community quest database agree)|
A Encoded Fragments|QID|8235|PRE|8234|M|29.2,40.2|Z|1447; Azshara|C|Rogue|LVL|50|N|From Archmage Xylem. (location: server spawn data and community quest database agree)|
C Encoded Fragments|QID|8235|QO|1|L|20023 10|M|50.8,75.6|Z|1447; Azshara|C|Rogue|LVL|50|N|Encoded Fragment (10). No exact spot on the wiki. The Encoded Fragments only dropped off the Forest Ooze creatures in Northeast and Southern Azshara. You'll find them in northeast Azshara. (location: community quest database spawn of npc 8761, drops item 20023)|
T Encoded Fragments|QID|8235|M|29.2,40.2|Z|1447; Azshara|C|Rogue|LVL|50|N|To Archmage Xylem. (location: server spawn data and community quest database agree)|
A Magic Dust|QID|8251|M|29.2,40.2|Z|1447; Azshara|C|Mage|LVL|50|N|From Archmage Xylem. (location: server spawn data and community quest database agree)|
C Magic Dust|QID|8251|QO|1|L|20028 10|M|57.0,25.0|Z|1447; Azshara|C|Mage|LVL|50|N|Glittering Dust (10) (location: the wiki's Thalassian Base Camp page; Blood Elf Surveyor's own page has no point)|
T Magic Dust|QID|8251|M|29.2,40.2|Z|1447; Azshara|C|Mage|LVL|50|N|To Archmage Xylem. (location: server spawn data and community quest database agree)|
A The Siren's Coral|QID|8252|PRE|8251|M|29.2,40.2|Z|1447; Azshara|C|Mage|LVL|50|N|From Archmage Xylem. (location: server spawn data and community quest database agree)|
C The Siren's Coral|QID|8252|QO|1|L|20029 6|M|36.7,54.3|Z|1447; Azshara|C|Mage|LVL|50|N|Enchanted Coral (6) (location: Blizzard map data for Ruins of Eldarath; Spitelash Siren's own page has no point)|
T The Siren's Coral|QID|8252|M|29.2,40.2|Z|1447; Azshara|C|Mage|LVL|50|N|To Archmage Xylem. (location: server spawn data and community quest database agree)|
A Cenarion Aid|QID|8254|Z|1447; Azshara|C|Priest|LVL|50|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Azshara.|
T Cenarion Aid|QID|8254|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
A Of Coursers We Know|QID|8255|PRE|8254|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|From Ogtinc. (location: wiki revision 4096011)|
C Of Coursers We Know|QID|8255|QO|1|L|20027 4|M|39.2,69.2;59.2,28.7;39.2,69.2|Z|1447; Azshara|C|Priest|LVL|50|N|Healthy Courser Gland (4)|
T Of Coursers We Know|QID|8255|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
A The Ichor of Undeath|QID|8256|PRE|8255|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|From Ogtinc. (location: wiki revision 4096011)|
C The Ichor of Undeath|QID|8256|QO|1|M|17.3,70.7|Z|1447; Azshara|C|Priest|LVL|50|N|Ichor of Undeath. No exact spot on the wiki. The Ichor drop from Lingering Highborne ghosts that wander the Ruins of Eldarath, as well as the Shadowsong Shrine to the west. (location: community quest database spawn of npc 6116, drops item 7972)|
T The Ichor of Undeath|QID|8256|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
A Elemental Mastery|QID|8410|M|38.8,36.4|Z|1454; Orgrimmar|FACTION|Horde|C|Shaman|LVL|50|N|From Searn Firewarder. No exact spot on the wiki. The wiki lists Searn Firewarder at Grommash Hold. (location: cmangos/tbc-db spawn of npc 3344)|
C Elemental Mastery|QID|8410|QO|1|Z|1424; Hillsbrad Foothills|FACTION|Horde|C|Shaman|LVL|50|N|Elemental Air. No exact spot on the wiki. If you prefer to farm them yourself, the best and closest location is the elementals near the Circles of Binding in the Arathi Highlands.|
C Elemental Mastery|QID|8410|QO|2|Z|1424; Hillsbrad Foothills|FACTION|Horde|C|Shaman|LVL|50|N|Elemental Fire. No exact spot on the wiki. If you prefer to farm them yourself, the best and closest location is the elementals near the Circles of Binding in the Arathi Highlands.|
C Elemental Mastery|QID|8410|QO|3|Z|1424; Hillsbrad Foothills|FACTION|Horde|C|Shaman|LVL|50|N|Elemental Earth. No exact spot on the wiki. If you prefer to farm them yourself, the best and closest location is the elementals near the Circles of Binding in the Arathi Highlands.|
C Elemental Mastery|QID|8410|QO|4|M|79.9,25.6|Z|1447; Azshara|FACTION|Horde|C|Shaman|LVL|50|N|Elemental Water. No exact spot on the wiki. If you prefer to farm them yourself, the best and closest location is the elementals near the Circles of Binding in the Arathi Highlands. (location: community quest database spawn of npc 14462, drops item 7067)|
T Elemental Mastery|QID|8410|M|79.2,6.8|Z|1424; Hillsbrad Foothills|FACTION|Horde|C|Shaman|LVL|50|N|To Bath'rah the Windwatcher.|
A Spirit Totem|QID|8412|PRE|8410|M|79.2,6.8|Z|1424; Hillsbrad Foothills|FACTION|Horde|C|Shaman|LVL|50|N|From Bath'rah the Windwatcher.|
C Spirit Totem|QID|8412|QO|1|L|20610 8|M|59.0,51.6|Z|1422; Western Plaguelands|FACTION|Horde|C|Shaman|LVL|50|N|Bloodshot Spider Eye (8) No coordinates on the wiki; the quest is in Western Plaguelands. (location: community quest database spawn of npc 1824, drops item 20610)|
C Spirit Totem|QID|8412|QO|2|L|20611 8|M|59.0,51.6|Z|1422; Western Plaguelands|FACTION|Horde|C|Shaman|LVL|50|N|Thick Black Claw (8) No coordinates on the wiki; the quest is in Western Plaguelands. (location: community quest database spawn of npc 1816, drops item 20611)|
T Spirit Totem|QID|8412|M|79.2,6.8|Z|1424; Hillsbrad Foothills|FACTION|Horde|C|Shaman|LVL|50|N|To Bath'rah the Windwatcher.|
A A Troubled Spirit|QID|8417|M|55.6,82.3|Z|1947; The Exodar|C|Warrior|LVL|50|N|From Behomat. No exact spot on the wiki. Behomat is a draenei warrior trainer located at the Ring of Arms in the Trader's Tier in the Exodar. (location: cmangos/tbc-db spawn of npc 17120)|
T A Troubled Spirit|QID|8417|M|34.0,66.0|Z|1435; Swamp of Sorrows|C|Warrior|LVL|50|N|To Fallen Hero of the Horde.|
A An Imp's Request|QID|8419|M|48.6,55.6|Z|1435; Swamp of Sorrows|C|Warlock|LVL|50|N|From Warlock trainer. No coordinates on the wiki; the quest is in Swamp of Sorrows. (location: cmangos/tbc-db spawn of npc 988)|
C An Imp's Request|QID|8419|QO|1|M|14.0,34.0|Z|1435; Swamp of Sorrows|C|Warlock|LVL|50|N|Felcloth|
T An Imp's Request|QID|8419|M|41.0,45.0|Z|1448; Felwood|C|Warlock|LVL|50|N|To Impsy. (location: wiki revision 255575)|
A The Wrong Stuff|QID|8421|PRE|8419|M|41.0,45.0|Z|1448; Felwood|C|Warlock|LVL|50|N|From Impsy. (location: wiki revision 255575)|
C The Wrong Stuff|QID|8421|QO|1|L|20613 10|M|51.0,24.9|Z|1448; Felwood|C|Warlock|LVL|50|N|Rotting Wood (10) No coordinates on the wiki; the quest is in Felwood. (location: community quest database spawn of npc 7139, drops item 20613)|
C The Wrong Stuff|QID|8421|QO|2|L|20614 4|M|33.3,48.2|Z|1448; Felwood|C|Warlock|LVL|50|N|Bloodvenom Essence (4)|
T The Wrong Stuff|QID|8421|M|41.0,45.0|Z|1448; Felwood|C|Warlock|LVL|50|N|To Impsy. (location: wiki revision 255575)|
A Warrior Kinship|QID|8423|PRE|8417|M|34.0,66.0|Z|1435; Swamp of Sorrows|C|Warrior|LVL|50|N|From Fallen Hero of the Horde.|
C Warrior Kinship|QID|8423|QO|1|T|Helboar (mob)|M|53.6,50.5|Z|1419; Blasted Lands|C|Warrior|LVL|50|N|Helboar slain (7) No coordinates on the wiki; the quest is in Blasted Lands. (location: cmangos/tbc-db spawn of npc 5993)|
T Warrior Kinship|QID|8423|M|34.0,66.0|Z|1435; Swamp of Sorrows|C|Warrior|LVL|50|N|To Fallen Hero of the Horde.|
A War on the Shadowsworn|QID|8424|PRE|8423|M|34.0,66.0|Z|1435; Swamp of Sorrows|C|Warrior|LVL|50|N|From Fallen Hero of the Horde.|
C War on the Shadowsworn|QID|8424|QO|1|T|Shadowsworn Adept|M|67.9,31.5|Z|1419; Blasted Lands|C|Warrior|LVL|50|N|Shadowsworn Adept slain (20)|
C War on the Shadowsworn|QID|8424|QO|2|T|Shadowsworn Cultist|M|67.9,31.5|Z|1419; Blasted Lands|C|Warrior|LVL|50|N|Shadowsworn Cultist slain (10)|
C War on the Shadowsworn|QID|8424|QO|3|T|Shadowsworn Thug|M|67.5,31.7|Z|1419; Blasted Lands|C|Warrior|LVL|50|N|Shadowsworn Thug slain (20)|
T War on the Shadowsworn|QID|8424|M|34.0,66.0|Z|1435; Swamp of Sorrows|C|Warrior|LVL|50|N|To Fallen Hero of the Horde.|
A Torwa Pathfinder|QID|9063|M|34.7,7.3|Z|1457; Darnassus|C|Druid|LVL|50|N|From Denatharion.|
T Torwa Pathfinder|QID|9063|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|To Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9619)|
A Bloodpetal Poison|QID|9052|PRE|9063|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|From Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9619)|
C Bloodpetal Poison|QID|9052|QO|1|L|22435 8|M|47.9,84.1|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|Gorishi Sting (8). No exact spot on the wiki. Comes from Gorishi Wasp. Gorishi Wasps are silithid wasps found at the Slithering Scar in Un'Goro Crater. (location: community quest database spawn of npc 6553, drops item 22435)|
C Bloodpetal Poison|QID|9052|QO|2|L|22434 8|M|44.6,42.5|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|Bloodcap (8) No coordinates on the wiki; the quest is in Un'Goro Crater. (location: community quest database spawn of object 164958, drops item 22434)|
T Bloodpetal Poison|QID|9052|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|To Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9619)|
A Toxic Test|QID|9051|PRE|9052|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|From Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9619)|
C Toxic Test|QID|9051|QO|1|U|22432|C|Druid|M|34.6,22.4|Z|1449; Un'Goro Crater|LVL|50|N|Devilsaur stabbed with barb No coordinates on the wiki. (location: community quest database spawn of npc 6498)|
T Toxic Test|QID|9051|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|To Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9619)|
A What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C What Tomorrow Brings|QID|8286|QO|1|Z|1451; Silithus|LVL|60|N|Discover the Brood of Nozdormu No coordinates on the wiki; the quest is in Silithus.|
T What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Only One May Rise|QID|8288|PRE|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C Only One May Rise|QID|8288|QO|1|M|48.5,57.5|Z|287; Blackwing Lair|LVL|60|N|Head of the Broodlord Lashlayer|
T Only One May Rise|QID|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A The Path of the Righteous|QID|8301|PRE|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Horde|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C The Path of the Righteous|QID|8301|QO|1|L|20384 200|U|20402|M|27.9,61.8|Z|1451; Silithus|LVL|60|FACTION|Horde|N|Silithid Carapace Fragment (200) No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 11727, drops item 20384)|
T The Path of the Righteous|QID|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Horde|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Anachronos|QID|8303|PRE|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Horde|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
T Anachronos|QID|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Anachronos.|
A Long Forgotten Memories|QID|8305|PRE|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|From Anachronos.|
C Long Forgotten Memories|QID|8305|LVL|60|FACTION|Horde|N|Locate the Crystalline Tear in Silithus and gaze into its depths.|
T Long Forgotten Memories|QID|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|FACTION|Horde|N|To Crystalline Tear.|
A A Pawn on the Eternal Board|QID|8519|PRE|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|FACTION|Horde|N|From Crystalline Tear.|
C A Pawn on the Eternal Board|QID|8519|QO|1|M|29.0,92.1|Z|1451; Silithus|LVL|60|FACTION|Horde|N|The War of the Shifting Sands No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of quest area 8519)|
T A Pawn on the Eternal Board|QID|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Anachronos.|
A The Charge of the Dragonflights|QID|8555|PRE|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|From Anachronos.|
T The Charge of the Dragonflights|QID|8555|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Anachronos.|
A Pool of Tears|QID|1424|M|47.7,55.0|Z|1435; Swamp of Sorrows|FACTION|Horde|LVL|38|N|From Fel'zerul. (location: Blizzard map data for Stonard; Fel'zerul's own page has no point)|
A The Sunken Temple|QID|3380|M|74.4,43.4|Z|1444; Feralas|FACTION|Horde|LVL|46|N|From Witch Doctor Uzer'i.|
A Zapper Fuel|QID|4146|PRE|4147|M|62.0,39.0|Z|1413; The Barrens|FACTION|Horde|LVL|47|N|From Liv Rizzlefix. (location: wiki revision 4169006)|
A The Green Drake|QID|8232|PRE|8231|M|42.4,42.7|Z|1447; Azshara|C|Hunter|LVL|50|N|From Ogtinc. (location: wiki revision 4096011)|
A The Azure Key|QID|8236|PRE|8235|M|29.2,40.2|Z|1447; Azshara|C|Rogue|LVL|50|N|From Archmage Xylem. (location: server spawn data and community quest database agree)|
A Destroy Morphaz|QID|8253|PRE|8252|M|29.2,40.2|Z|1447; Azshara|C|Mage|LVL|50|N|From Archmage Xylem. (location: server spawn data and community quest database agree)|
A Blood of Morphaz|QID|8257|PRE|8256|M|42.4,42.7|Z|1447; Azshara|C|Priest|LVL|50|N|From Ogtinc. (location: wiki revision 4096011)|
A Da Voodoo|QID|8413|PRE|8412|M|79.2,6.8|Z|1424; Hillsbrad Foothills|FACTION|Horde|C|Shaman|LVL|50|N|From Bath'rah the Windwatcher.|
A Trolls of a Feather|QID|8422|PRE|8421|M|41.0,45.0|Z|1448; Felwood|C|Warlock|LVL|50|N|From Impsy. (location: wiki revision 255575)|
A Voodoo Feathers|QID|8425|PRE|8424|M|34.0,66.0|Z|1435; Swamp of Sorrows|C|Warrior|LVL|50|N|From Fallen Hero of the Horde.|
A A Better Ingredient|QID|9053|PRE|9051|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|From Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9619)|
A Jammal'an the Prophet|QID|1446|M|33.0,75.0|Z|1425; The Hinterlands|LVL|38|N|From Atal'ai Exile. (location: wiki revision 2361000)|
A The God Hakkar|QID|3528|PRE|4787|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|From Yeh'kinya.|
A The Essence of Eranikus|QID|3373|U|10454|Z|220; The Temple of Atal'Hakkar|LVL|48|N|Starts from the item Essence of Eranikus. (zone only: the wiki's Essence of Eranikus page names where it drops, with no point)|
A Eranikus, Tyrant of the Dream|QID|8733|PRE|8555|M|27.4,44.6|Z|1438; Teldrassil|LVL|60|FACTION|Horde|N|From Malfurion Stormrage.|
D Enter Temple of Atal'Hakkar|M|76.9,43.9|Z|1435; Swamp of Sorrows|N|The entrance to Temple of Atal'Hakkar (Pool of Tears, Swamp of Sorrows). (location: Blizzard Map table, where a ghost returns to the instance)|
C Pool of Tears|QID|1424|QO|1|L|6175 5|Z|220; The Temple of Atal'Hakkar|FACTION|Horde|LVL|38|N|Atal'ai Artifact (5). No exact spot on the wiki. Atal'ai Artifacts are found in the Pool of Tears, the body of water surrounding the Temple of Atal'Hakkar in the Swamp of Sorrows.|
C Zapper Fuel|QID|4146|QO|1|U|11319|Z|220; The Temple of Atal'Hakkar|FACTION|Horde|LVL|47|N|Atal'ai Haze. No exact spot on the wiki. Comes from Deep Lurker. Deep Lurkers are elite bog beasts found in the Sunken Temple.|
C The Green Drake|QID|8232|QO|1|Z|220; The Temple of Atal'Hakkar|C|Hunter|LVL|50|N|Tooth of Morphaz. No exact spot on the wiki. Morphaz dwells deep in Temple of Atal'Hakkar, the entrance to which lies in Swamp of Sorrows.|
C The Azure Key|QID|8236|QO|1|Z|220; The Temple of Atal'Hakkar|C|Rogue|LVL|50|N|Azure Key. No exact spot on the wiki. The drake has made its home deep in the Temple of Atal'Hakkar, the entrance to which lies in the Swamp of Sorrows.|
C Destroy Morphaz|QID|8253|QO|1|Z|220; The Temple of Atal'Hakkar|C|Mage|LVL|50|N|Arcane Shard. Inside Temple of Atal'Hakkar.|
C Blood of Morphaz|QID|8257|QO|1|Z|220; The Temple of Atal'Hakkar|C|Priest|LVL|50|N|Blood of Morphaz. No exact spot on the wiki. The entrance to the sunken temple can be found in the Swamp of Sorrows.|
C Da Voodoo|QID|8413|QO|1|L|20606 2|Z|220; The Temple of Atal'Hakkar|FACTION|Horde|C|Shaman|LVL|50|N|Amber Voodoo Feather (2). Inside Temple of Atal'Hakkar.|
C Da Voodoo|QID|8413|QO|2|L|20607 2|Z|220; The Temple of Atal'Hakkar|FACTION|Horde|C|Shaman|LVL|50|N|Blue Voodoo Feather (2). Inside Temple of Atal'Hakkar.|
C Da Voodoo|QID|8413|QO|3|L|20608 2|Z|220; The Temple of Atal'Hakkar|FACTION|Horde|C|Shaman|LVL|50|N|Green Voodoo Feather (2). Inside Temple of Atal'Hakkar.|
C Trolls of a Feather|QID|8422|QO|1|L|20606 2|Z|220; The Temple of Atal'Hakkar|C|Warlock|LVL|50|N|Amber Voodoo Feather (2). No exact spot on the wiki. Bring a total of 6 Voodoo Feathers from the trolls in Sunken Temple.|
C Trolls of a Feather|QID|8422|QO|2|L|20607 2|Z|220; The Temple of Atal'Hakkar|C|Warlock|LVL|50|N|Blue Voodoo Feather (2). No exact spot on the wiki. Bring a total of 6 Voodoo Feathers from the trolls in Sunken Temple.|
C Trolls of a Feather|QID|8422|QO|3|L|20608 2|Z|220; The Temple of Atal'Hakkar|C|Warlock|LVL|50|N|Green Voodoo Feather (2). No exact spot on the wiki. Bring a total of 6 Voodoo Feathers from the trolls in Sunken Temple.|
C Voodoo Feathers|QID|8425|QO|1|L|20606 2|Z|220; The Temple of Atal'Hakkar|C|Warrior|LVL|50|N|Amber Voodoo Feather (2). No exact spot on the wiki. Fallen Hero of the Horde in Swamp of Sorrows wants you to kill the 6 Troll minibosses in the Sunken Temple and bring him the Voodoo Feathers that they drop.|
C Voodoo Feathers|QID|8425|QO|2|L|20607 2|Z|220; The Temple of Atal'Hakkar|C|Warrior|LVL|50|N|Blue Voodoo Feather (2). No exact spot on the wiki. Fallen Hero of the Horde in Swamp of Sorrows wants you to kill the 6 Troll minibosses in the Sunken Temple and bring him the Voodoo Feathers that they drop.|
C Voodoo Feathers|QID|8425|QO|3|L|20608 2|Z|220; The Temple of Atal'Hakkar|C|Warrior|LVL|50|N|Green Voodoo Feather (2). No exact spot on the wiki. Fallen Hero of the Horde in Swamp of Sorrows wants you to kill the 6 Troll minibosses in the Sunken Temple and bring him the Voodoo Feathers that they drop.|
C A Better Ingredient|QID|9053|QO|1|Z|220; The Temple of Atal'Hakkar|C|Druid|LVL|50|N|Putrid Vine. Inside Temple of Atal'Hakkar.|
C Jammal'an the Prophet|QID|1446|QO|1|Z|220; The Temple of Atal'Hakkar|LVL|38|N|Head of Jammal'an. No exact spot on the wiki. Comes from Jammal'an the Prophet. The wiki lists Jammal'an the Prophet at Lair of the Chosen, The Temple of Atal'Hakkar, Swamp of Sorrows.|
C The God Hakkar|QID|3528|QO|1|U|10465|Z|220; The Temple of Atal'Hakkar|LVL|40|N|Filled Egg of Hakkar. Inside Temple of Atal'Hakkar.|
C The Essence of Eranikus|QID|3373|LVL|48|Z|220; The Temple of Atal'Hakkar|N|Place the Essence of Eranikus in the Essence Font located in this lair in the Sunken Temple.|
T The Essence of Eranikus|QID|3373|M|71.2,81.8|Z|220; The Temple of Atal'Hakkar|LVL|48|N|To Essence Font. No exact spot on the wiki. Place the Essence of Eranikus in the Essence Font located in this lair in the Sunken Temple. (location: cmangos/tbc-db spawn of object 148512)|
T Pool of Tears|QID|1424|M|47.7,55.0|Z|1435; Swamp of Sorrows|FACTION|Horde|LVL|38|N|To Fel'zerul. (location: Blizzard map data for Stonard; Fel'zerul's own page has no point)|
T The Sunken Temple|QID|3380|M|52.7,45.9|Z|1446; Tanaris|FACTION|Horde|LVL|46|N|To Marvon Rivetseeker.|
T Zapper Fuel|QID|4146|M|45.5,8.7|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|To Larion. No exact spot on the wiki. Larion is a dwarf located at Marshal's Refuge in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9118)|
T The Green Drake|QID|8232|M|42.4,42.7|Z|1447; Azshara|C|Hunter|LVL|50|N|To Ogtinc. (location: wiki revision 4096011)|
T The Azure Key|QID|8236|M|84.3,17.7|Z|1424; Hillsbrad Foothills|C|Rogue|LVL|50|N|To Lord Jorach Ravenholdt.|
T Destroy Morphaz|QID|8253|M|29.2,40.2|Z|1447; Azshara|C|Mage|LVL|50|N|To Archmage Xylem. (location: server spawn data and community quest database agree)|
T Blood of Morphaz|QID|8257|M|51.0,80.0|Z|1448; Felwood|C|Priest|LVL|50|N|To Greta Mosshoof. (location: the wiki's Emerald Sanctuary page; Greta Mosshoof's own page has no point)|
T Da Voodoo|QID|8413|M|79.2,6.8|Z|1424; Hillsbrad Foothills|FACTION|Horde|C|Shaman|LVL|50|N|To Bath'rah the Windwatcher.|
T Trolls of a Feather|QID|8422|M|41.0,45.0|Z|1448; Felwood|C|Warlock|LVL|50|N|To Impsy. (location: wiki revision 255575)|
T Voodoo Feathers|QID|8425|M|34.0,66.0|Z|1435; Swamp of Sorrows|C|Warrior|LVL|50|N|To Fallen Hero of the Horde.|
T A Better Ingredient|QID|9053|M|71.6,76.0|Z|1449; Un'Goro Crater|C|Druid|LVL|50|N|To Torwa Pathfinder. No exact spot on the wiki. Torwa Pathfinder is a tauren quest giver located near the bottom of the ramp leading to Tanaris in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9619)|
T Jammal'an the Prophet|QID|1446|M|33.0,75.0|Z|1425; The Hinterlands|LVL|38|N|To Atal'ai Exile. (location: wiki revision 2361000)|
T The God Hakkar|QID|3528|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
T Eranikus, Tyrant of the Dream|QID|8733|M|37.0,48.0|Z|1438; Teldrassil|LVL|60|FACTION|Horde|N|To Forest Wisp.|
A The Atal'ai Exile|QID|1429|PRE|1424|M|47.7,55.0|Z|1435; Swamp of Sorrows|FACTION|Horde|LVL|38|N|From Fel'zerul. (location: Blizzard map data for Stonard; Fel'zerul's own page has no point)|
T The Atal'ai Exile|QID|1429|M|33.0,75.0|Z|1425; The Hinterlands|FACTION|Horde|LVL|38|N|To Atal'ai Exile. (location: wiki revision 2361000)|
A Return to Fel'Zerul|QID|1444|PRE|1429|M|33.0,75.0|Z|1425; The Hinterlands|FACTION|Horde|LVL|38|N|From Atal'ai Exile. (location: wiki revision 2361000)|
T Return to Fel'Zerul|QID|1444|M|47.7,55.0|Z|1435; Swamp of Sorrows|FACTION|Horde|LVL|38|N|To Fel'zerul. (location: Blizzard map data for Stonard; Fel'zerul's own page has no point)|
A The Temple of Atal'Hakkar|QID|1445|PRE|1444|M|47.7,55.0|Z|1435; Swamp of Sorrows|FACTION|Horde|LVL|40|N|From Fel'zerul. (location: Blizzard map data for Stonard; Fel'zerul's own page has no point)|
A The Essence of Eranikus|QID|3374|PRE|3373|U|10589|M|13.6,71.6|Z|1435; Swamp of Sorrows|LVL|50|N|From Oathstone of Ysera's Dragonflight; the item Oathstone of Ysera's Dragonflight starts it too. (point: the wiki's Lord Itharius page)|
C The Essence of Eranikus|QID|3374|QO|1|M|13.6,71.6|Z|1435; Swamp of Sorrows|LVL|50|N|Oathstone of Ysera's Dragonflight|
D Enter Temple of Atal'Hakkar again|M|76.9,43.9|Z|1435; Swamp of Sorrows|N|The entrance to Temple of Atal'Hakkar (Pool of Tears, Swamp of Sorrows). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Temple of Atal'Hakkar|QID|1445|QO|1|L|6181 20|Z|220; The Temple of Atal'Hakkar|FACTION|Horde|LVL|40|N|Fetish of Hakkar (20). Inside Temple of Atal'Hakkar.|
C The Essence of Eranikus|QID|3374|QO|2|Z|220; The Temple of Atal'Hakkar|LVL|50|N|Chained Essence of Eranikus. Inside Temple of Atal'Hakkar.|
T The Temple of Atal'Hakkar|QID|1445|M|47.7,55.0|Z|1435; Swamp of Sorrows|FACTION|Horde|LVL|40|N|To Fel'zerul. (location: Blizzard map data for Stonard; Fel'zerul's own page has no point)|
T The Essence of Eranikus|QID|3374|M|13.6,71.6|Z|1435; Swamp of Sorrows|LVL|50|N|To Itharius.|
A The Stone Circle|QID|3444|PRE|3380;3445|M|52.0,45.0|Z|1446; Tanaris|LVL|46|N|From Marvon Rivetseeker. (location: wiki revision 5359868)|
C The Stone Circle|QID|3444|QO|1|M|62.5,38.5|Z|1413; The Barrens|LVL|46|N|Stone Circle|
T The Stone Circle|QID|3444|M|52.0,45.0|Z|1446; Tanaris|LVL|46|N|To Marvon Rivetseeker. (location: wiki revision 5359868)|
A Bloodpetal Zapper|QID|4148|PRE|4146|M|45.5,8.7|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|From Larion. No exact spot on the wiki. Larion is a dwarf located at Marshal's Refuge in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9118)|
C Bloodpetal Zapper|QID|4148|M|32.4,42.0|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|For the zapper to work, it needs a sample of the target creature. Head out into the crater and collect a Bloodpetal Sprout. Then I can calibrate it to work on Muigin's little frien (location: community quest database spawn of npc 9167, drops item 11315)|
T Bloodpetal Zapper|QID|4148|M|45.5,8.7|Z|1449; Un'Goro Crater|FACTION|Horde|LVL|47|N|To Larion. No exact spot on the wiki. Larion is a dwarf located at Marshal's Refuge in the Un'Goro Crater. (location: cmangos/tbc-db spawn of npc 9118)|
A In Eranikus' Own Words|QID|3512|PRE|3374|M|13.6,71.6|Z|1435; Swamp of Sorrows|LVL|50|N|From Itharius.|
T In Eranikus' Own Words|QID|3512|M|67.0,27.0|Z|1452; Winterspring|LVL|50|N|To Umbranse the Spiritspeaker.|
A The Lost Tablets of Mosh'aru|QID|5065|PRE|3528|M|66.9,24.0|Z|1446; Tanaris|LVL|46|N|From Prospector Ironboot. (location: wiki revision 4955158)|
C The Lost Tablets of Mosh'aru|QID|5065|QO|1|M|66.0,9.0|Z|1423; Eastern Plaguelands|LVL|46|N|Third Mosh'aru Tablet|
C The Lost Tablets of Mosh'aru|QID|5065|QO|2|M|67.0,11.0|Z|1423; Eastern Plaguelands|LVL|46|N|Fourth Mosh'aru Tablet|
T The Lost Tablets of Mosh'aru|QID|5065|M|66.9,24.0|Z|1446; Tanaris|LVL|46|N|To Prospector Ironboot. (location: wiki revision 4955158)|
A Tyrande and Remulos|QID|8734|PRE|8733|M|37.0,48.0|Z|1438; Teldrassil|LVL|60|N|From Forest Wisp.|
T Tyrande and Remulos|QID|8734|M|36.2,41.8|Z|1450; Moonglade|LVL|60|N|To Keeper Remulos.|
]==] })
R({ id="dungeon:tbc:blackrock-depths:Alliance", name="The Blackrock Depths (Alliance)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1428, faction="Alliance", minlevel=48, maxlevel=60, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Overmaster Pyron|QID|4262|M|83.0,68.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Jalinda Sprig.|
C Overmaster Pyron|QID|4262|QO|1|T|Overmaster Pyron|M|21.3,13.4|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Overmaster Pyron slain. No exact spot on the wiki. The wiki lists Overmaster Pyron at Grinding Quarry, Blackrock Mountain. (location: cmangos/tbc-db spawn of npc 9026)|
T Overmaster Pyron|QID|4262|M|83.0,68.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Jalinda Sprig.|
A Broodling Essence|QID|4726|M|37.0,79.2|Z|242; Blackrock Depths|LVL|50|N|From Tinkee Steamboil.|
C Broodling Essence|QID|4726|QO|1|L|12283 8|U|12284|M|63.8,57.3|Z|1428; Burning Steppes|LVL|50|N|Broodling Essence (8) No coordinates on the wiki; the quest is in Burning Steppes. (location: community quest database spawn of object 175264, drops item 12283)|
T Broodling Essence|QID|4726|M|37.0,79.2|Z|242; Blackrock Depths|LVL|50|N|To Tinkee Steamboil.|
A The Smoldering Ruins of Thaurissan|QID|3702|M|38.4,55.3|Z|1455; Ironforge|FACTION|Alliance|LVL|50|N|From Royal Historian Archesonus. No exact spot on the wiki. Royal Historian Archesonus is a dwarf located in the High Seat in Ironforge. (location: cmangos/tbc-db spawn of npc 8879)|
C The Smoldering Ruins of Thaurissan|QID|3702|M|38.4,55.3|Z|1455; Ironforge|FACTION|Alliance|LVL|50|N|Listen to Royal Historian Archesonus recant the history of Thaurissan. (location: community quest database spawn of npc 8879)|
T The Smoldering Ruins of Thaurissan|QID|3702|M|38.4,55.3|Z|1455; Ironforge|FACTION|Alliance|LVL|50|N|To Royal Historian Archesonus. No exact spot on the wiki. Royal Historian Archesonus is a dwarf located in the High Seat in Ironforge. (location: cmangos/tbc-db spawn of npc 8879)|
A The Smoldering Ruins of Thaurissan|QID|3701|PRE|3702|M|38.4,55.3|Z|1455; Ironforge|FACTION|Alliance|LVL|50|N|From Royal Historian Archesonus. No exact spot on the wiki. Royal Historian Archesonus is a dwarf located in the High Seat in Ironforge. (location: cmangos/tbc-db spawn of npc 8879)|
C The Smoldering Ruins of Thaurissan|QID|3701|QO|1|Z|1455; Ironforge|FACTION|Alliance|LVL|50|N|Information Recovered (12). No exact spot on the wiki. Venture to the smoldering ruins of Thaurissan in the Burning Steppes and gather as much information as possible.|
T The Smoldering Ruins of Thaurissan|QID|3701|M|38.4,55.3|Z|1455; Ironforge|FACTION|Alliance|LVL|50|N|To Royal Historian Archesonus. No exact spot on the wiki. Royal Historian Archesonus is a dwarf located in the High Seat in Ironforge. (location: cmangos/tbc-db spawn of npc 8879)|
A Dragonkin Menace|QID|4182|M|85.8,68.9|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Helendis Riverhorn.|
C Dragonkin Menace|QID|4182|QO|1|T|Black Broodling|M|87.8,33.4|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Black Broodling slain (15) (location: server spawn data and community quest database agree)|
C Dragonkin Menace|QID|4182|QO|2|T|Black Dragonspawn|M|87.2,39.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Black Dragonspawn slain (10) No coordinates on the wiki; the quest is in Burning Steppes. (location: cmangos/tbc-db spawn of npc 7040)|
C Dragonkin Menace|QID|4182|QO|3|T|Black Wyrmkin|M|54.4,58.5|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Black Wyrmkin slain (4)|
C Dragonkin Menace|QID|4182|QO|4|T|Black Drake (Burning Steppes)|M|90.3,44.1|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Black Drake slain|
T Dragonkin Menace|QID|4182|M|85.8,68.9|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Helendis Riverhorn.|
A The True Masters|QID|4183|PRE|4182|M|85.8,68.9|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Helendis Riverhorn.|
T The True Masters|QID|4183|M|30.0,44.4|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|48|N|To Magistrate Solomon. No exact spot on the wiki. Magistrate Solomon is a human quest giver located in the Lakeshire Town Hall in the Redridge Mountains. (location: cmangos/tbc-db spawn of npc 344)|
A The True Masters|QID|4184|PRE|4183|M|30.0,44.4|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|48|N|From Magistrate Solomon. No exact spot on the wiki. Magistrate Solomon is a human quest giver located in the Lakeshire Town Hall in the Redridge Mountains. (location: cmangos/tbc-db spawn of npc 344)|
T The True Masters|QID|4184|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Highlord Bolvar Fordragon. No exact spot on the wiki. Travel to Stormwind and deliver Solomon's Plea to Highlord Bolvar Fordragon.|
A The True Masters|QID|4185|PRE|4184|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Highlord Bolvar Fordragon. No coordinates on the wiki; the quest is in Burning Steppes.|
C The True Masters|QID|4185|QO|1|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Advice from Lady Prestor No coordinates on the wiki; the quest is in Burning Steppes.|
T The True Masters|QID|4185|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Highlord Bolvar Fordragon. No coordinates on the wiki; the quest is in Burning Steppes.|
A The True Masters|QID|4186|PRE|4185|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Highlord Bolvar Fordragon. No coordinates on the wiki; the quest is in Burning Steppes.|
T The True Masters|QID|4186|M|30.0,44.4|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|48|N|To Magistrate Solomon. No exact spot on the wiki. Magistrate Solomon is a human quest giver located in the Lakeshire Town Hall in the Redridge Mountains. (location: cmangos/tbc-db spawn of npc 344)|
A The True Masters|QID|4223|PRE|4186|M|30.0,44.4|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|48|N|From Magistrate Solomon. No exact spot on the wiki. Magistrate Solomon is a human quest giver located in the Lakeshire Town Hall in the Redridge Mountains. (location: cmangos/tbc-db spawn of npc 344)|
T The True Masters|QID|4223|M|84.7,69.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/tbc-db spawn of npc 9560)|
A The True Masters|QID|4224|PRE|4223|M|84.7,69.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/tbc-db spawn of npc 9560)|
C The True Masters|QID|4224|QO|1|M|65.0,23.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Ragged John's Story. No exact spot on the wiki. Ragged John is found at Flame Crest, along the northern border of the Burning Steppes. We are in the middle of Blackrock Mountain when the filthy animals attacked. (location: community quest database spawn of npc 9563)|
T The True Masters|QID|4224|M|84.7,69.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/tbc-db spawn of npc 9560)|
A Felnok Steelspring|QID|4808|PRE|4726|M|37.0,79.2|Z|242; Blackrock Depths|LVL|50|N|From Tinkee Steamboil.|
T Felnok Steelspring|QID|4808|M|62.0,39.0|Z|1452; Winterspring|LVL|50|N|To Felnok Steelspring. (location: wiki revision 3266493)|
A Return to Tinkee|QID|4810|PRE|4808|M|62.0,39.0|Z|1452; Winterspring|LVL|52|N|From Felnok Steelspring. (location: wiki revision 3266493)|
T Return to Tinkee|QID|4810|M|37.0,79.2|Z|242; Blackrock Depths|LVL|52|N|To Tinkee Steamboil.|
A Tinkee Steamboil|QID|4907|PRE|4810|M|62.0,39.0|Z|1452; Winterspring|LVL|57|N|From Felnok Steelspring. (location: wiki revision 3266493)|
T Tinkee Steamboil|QID|4907|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|To Tinkee Steamboil.|
A Just Compensation|QID|8926|PRE|8978|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
T Just Compensation|QID|8926|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|To Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
A In Search of Anthion|QID|8929|PRE|8926|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
C In Search of Anthion|QID|8929|FACTION|Alliance|LVL|58|N|Use the Extra-Dimensional Ghost Revealer at the entrance to Stratholme and speak with the ghost of Anthion Harmon.|
T In Search of Anthion|QID|8929|M|30.9,17.1|Z|1423; Eastern Plaguelands|FACTION|Alliance|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A Dead Man's Plea|QID|8945|PRE|8929;8930|Z|317; Stratholme|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands.|
C Dead Man's Plea|QID|8945|QO|1|Z|317; Stratholme|LVL|58|N|Ysida Freed No coordinates on the wiki; the quest is in Stratholme.|
T Dead Man's Plea|QID|8945|Z|317; Stratholme|LVL|58|N|To Ysida Harmon. No coordinates on the wiki; the quest is in Stratholme.|
A Proof of Life|QID|8946|PRE|8945|Z|1423; Eastern Plaguelands|LVL|58|N|From Ysida Harmon. No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Proof of Life|QID|8946|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A Anthion's Parting Words|QID|8951|M|30.9,17.1|Z|1423; Eastern Plaguelands|FACTION|Alliance|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
T Anthion's Parting Words|QID|8951|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|To Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
A Bodley's Unfortunate Fate|QID|8960|PRE|8951;8952;8953;8954;8955;8956;8957;8958;10496|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
T Bodley's Unfortunate Fate|QID|8960|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Spectral Chalice|QID|4083|Z|242; Blackrock Depths|N|From Spectral Chalice. No exact spot on the wiki. The Spectral Chalice is located in Summoners' Tomb in the Blackrock Depths.|
A A Binding Contract|QID|7604|U|18628|Z|242; Blackrock Depths|N|Starts from the item Thorium Brotherhood Contract. No coordinates on the wiki; the quest is in Blackrock Depths.|
A Dark Iron Legacy|QID|3801|Z|242; Blackrock Depths|LVL|48|N|From Franclorn Forgewright. No coordinates on the wiki; the quest is in Blackrock Depths.|
A Yuka Screwspigot|QID|4324|M|67.0,24.0|Z|1446; Tanaris|LVL|48|N|From Yorba Screwspigot. (location: wiki revision 1806155)|
A Ragnar Thunderbrew|QID|4128|M|65.0,19.0|Z|1419; Blasted Lands|FACTION|Alliance|LVL|50|N|From Enohar Thunderbrew. (location: the wiki's Nethergarde Keep page; Enohar Thunderbrew's own page has no point)|
A Incendius!|QID|4263|PRE|4262|M|83.0,68.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|49|N|From Jalinda Sprig.|
A The Good Stuff|QID|4286|M|84.6,68.6|Z|1428; Burning Steppes|FACTION|Alliance|LVL|50|N|From Oralius.|
A Anthion's Strange Request|QID|8947|PRE|8946|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Anthion's Strange Request|QID|8947|QO|2|L|12810 20|Z|1423; Eastern Plaguelands|LVL|58|N|Enchanted Leather (20) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Anthion's Strange Request|QID|8947|QO|3|L|14342 3|M|56.0,37.2|Z|1452; Winterspring|LVL|58|N|Mooncloth (3)|
C Anthion's Strange Request|QID|8947|QO|4|L|15407 4|Z|1423; Eastern Plaguelands|LVL|58|N|Cured Rugged Hide (4) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Three Kings of Flame|QID|8961|QO|2|Z|250; Blackrock Spire|LVL|58|N|Ember of Emberseer No coordinates on the wiki; the quest is in Blackrock Spire.|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
D Enter The Blackrock Depths|M|22.6,7.5|Z|1428; Burning Steppes|N|The entrance to The Blackrock Depths (The Masonary, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Spectral Chalice|QID|4083|QO|1|L|7910 2|Z|242; Blackrock Depths|N|Star Ruby (2). Inside The Blackrock Depths.|
C The Spectral Chalice|QID|4083|QO|2|L|3577 20|Z|242; Blackrock Depths|N|Gold Bar (20). Inside The Blackrock Depths.|
C The Spectral Chalice|QID|4083|QO|3|L|6037 10|Z|242; Blackrock Depths|N|Truesilver Bar (10). Inside The Blackrock Depths.|
C A Binding Contract|QID|7604|QO|1|U|18628|Z|242; Blackrock Depths|N|Sulfuron Ingot. Inside The Blackrock Depths.|
T A Binding Contract|QID|7604|M|50.3,29.2|Z|242; Blackrock Depths|N|To Lokhtos Darkbargainer. No exact spot on the wiki. Lokhtos Darkbargainer is a Dark Iron dwarf found in the Grim Guzzler, a tavern in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 12944)|
T Yuka Screwspigot|QID|4324|M|65.4,23.8|Z|1428; Burning Steppes|LVL|48|N|To Yuka Screwspigot. (location: the wiki's Flame Crest page; Yuka Screwspigot's own page has no point)|
A Ribbly Screwspigot|QID|4136|PRE|4324|M|65.4,23.8|Z|1428; Burning Steppes|LVL|48|N|From Yuka Screwspigot. (location: the wiki's Flame Crest page; Yuka Screwspigot's own page has no point)|
C Ribbly Screwspigot|QID|4136|QO|1|Z|242; Blackrock Depths|LVL|48|N|Ribbly's Head. Inside The Blackrock Depths.|
A The Love Potion|QID|4201|M|50.5,33.3|Z|242; Blackrock Depths|LVL|50|N|From Mistress Nagmara. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9500)|
C The Love Potion|QID|4201|QO|1|M|17.3,25.8|Z|1447; Azshara|LVL|50|N|Gromsblood x4|
C The Love Potion|QID|4201|QO|2|M|13.5,73.4|Z|1447; Azshara|LVL|50|N|Giant Silver Vein x10|
C The Love Potion|QID|4201|QO|3|M|32.0,49.6|Z|1449; Un'Goro Crater|LVL|50|N|Nagmara's Filled Vial No coordinates on the wiki; the quest is in Un'Goro Crater. (location: community quest database spawn of object 165678, drops item 11413)|
T The Love Potion|QID|4201|M|50.5,33.3|Z|242; Blackrock Depths|LVL|50|N|To Mistress Nagmara. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9500)|
A Marshal Windsor|QID|4241|PRE|4224|Z|242; Blackrock Depths|FACTION|Alliance|LVL|48|N|From Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes.|
T Marshal Windsor|QID|4241|M|53.1,92.8|Z|242; Blackrock Depths|FACTION|Alliance|LVL|48|N|To Marshal Windsor. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9023)|
A Abandoned Hope|QID|4242|PRE|4241|M|53.1,92.8|Z|242; Blackrock Depths|FACTION|Alliance|LVL|50|N|From Marshal Windsor. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9023)|
T Abandoned Hope|QID|4242|Z|242; Blackrock Depths|FACTION|Alliance|LVL|50|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes.|
A The Heart of the Mountain|QID|4123|M|36.0,81.0|Z|242; Blackrock Depths|LVL|50|N|From Maxwort Uberglint.|
C The Heart of the Mountain|QID|4123|QO|1|Z|242; Blackrock Depths|LVL|50|N|The Heart of the Mountain. Inside The Blackrock Depths.|
T The Heart of the Mountain|QID|4123|M|36.0,81.0|Z|242; Blackrock Depths|LVL|50|N|To Maxwort Uberglint.|
C Incendius!|QID|4263|QO|1|T|Lord Incendius|M|56.1,31.3|Z|242; Blackrock Depths|FACTION|Alliance|LVL|49|N|Lord Incendius slain No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9017)|
C The Good Stuff|QID|4286|QO|1|L|11468 20|Z|242; Blackrock Depths|FACTION|Alliance|LVL|50|N|Dark Iron Fanny Pack (20). Inside The Blackrock Depths.|
A Kharan Mighthammer|QID|4341|PRE|3701|Z|242; Blackrock Depths|FACTION|Alliance|LVL|50|N|From King Magni Bronzebeard. Inside The Blackrock Depths.|
T Kharan Mighthammer|QID|4341|M|52.1,81.9|Z|242; Blackrock Depths|FACTION|Alliance|LVL|50|N|To Kharan Mighthammer. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9021)|
A Kharan's Tale|QID|4342|PRE|4341|M|52.1,81.9|Z|242; Blackrock Depths|FACTION|Alliance|LVL|51|N|From Kharan Mighthammer. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9021)|
C Kharan's Tale|QID|4342|QO|1|Z|242; Blackrock Depths|FACTION|Alliance|LVL|51|N|Kharan's Tale. Inside The Blackrock Depths.|
T Kharan's Tale|QID|4342|M|52.1,81.9|Z|242; Blackrock Depths|FACTION|Alliance|LVL|51|N|To Kharan Mighthammer. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9021)|
A The Bearer of Bad News|QID|4361|PRE|4342|M|52.1,81.9|Z|242; Blackrock Depths|FACTION|Alliance|LVL|51|N|From Kharan Mighthammer. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9021)|
T The Bearer of Bad News|QID|4361|Z|242; Blackrock Depths|FACTION|Alliance|LVL|51|N|To King Magni Bronzebeard. Inside The Blackrock Depths.|
A The Fate of the Kingdom|QID|4362|PRE|4361|Z|242; Blackrock Depths|FACTION|Alliance|LVL|52|N|From King Magni Bronzebeard. Inside The Blackrock Depths.|
C The Fate of the Kingdom|QID|4362|QO|1|Z|242; Blackrock Depths|FACTION|Alliance|LVL|52|N|Emperor Dagran Thaurissan slain. Inside The Blackrock Depths.|
T The Fate of the Kingdom|QID|4362|M|39.6,56.8|Z|1455; Ironforge|FACTION|Alliance|LVL|52|N|To Princess Moira Bronzebeard.|
A The Princess's Surprise|QID|4363|PRE|4362|M|39.6,56.8|Z|1455; Ironforge|FACTION|Alliance|LVL|52|N|From Princess Moira Bronzebeard.|
T The Princess's Surprise|QID|4363|Z|242; Blackrock Depths|FACTION|Alliance|LVL|52|N|To King Magni Bronzebeard. Inside The Blackrock Depths.|
A Egg Freezing|QID|4734|PRE|4907|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|From Tinkee Steamboil.|
C Egg Freezing|QID|4734|QO|1|U|12286|Z|242; Blackrock Depths|LVL|57|N|Test the Eggscilliscope Prototype. No exact spot on the wiki. Use the Eggscilloscope Prototype on an egg in the Rookery.|
T Egg Freezing|QID|4734|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|To Tinkee Steamboil.|
A Egg Collection|QID|4735|PRE|4734|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|From Tinkee Steamboil.|
C Egg Collection|QID|4735|QO|1|U|12287|Z|242; Blackrock Depths|LVL|57|N|Collected Dragon Egg (8). Inside The Blackrock Depths.|
T Egg Collection|QID|4735|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|To Tinkee Steamboil.|
C Anthion's Strange Request|QID|8947|QO|1|L|11371 3|Z|242; Blackrock Depths|LVL|58|N|Dark Iron Bar (3). Inside The Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|1|Z|242; Blackrock Depths|LVL|58|N|Incendicite of Incendius. Inside The Blackrock Depths.|
T The Spectral Chalice|QID|4083|Z|242; Blackrock Depths|N|To Spectral Chalice. No exact spot on the wiki. The Spectral Chalice is located in Summoners' Tomb in the Blackrock Depths.|
T Dark Iron Legacy|QID|3801|Z|242; Blackrock Depths|LVL|48|N|To Franclorn Forgewright. No coordinates on the wiki; the quest is in Blackrock Depths.|
T Ragnar Thunderbrew|QID|4128|M|46.8,52.5|Z|1426; Dun Morogh|FACTION|Alliance|LVL|50|N|To Ragnar Thunderbrew.|
T Incendius!|QID|4263|M|83.0,68.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|49|N|To Jalinda Sprig.|
T The Good Stuff|QID|4286|M|84.6,68.6|Z|1428; Burning Steppes|FACTION|Alliance|LVL|50|N|To Oralius.|
T Anthion's Strange Request|QID|8947|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
T Ribbly Screwspigot|QID|4136|M|65.4,23.8|Z|1428; Burning Steppes|LVL|48|N|To Yuka Screwspigot. (location: the wiki's Flame Crest page; Yuka Screwspigot's own page has no point)|
A Anthion's Old Friend|QID|8948|PRE|8947|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
T Anthion's Old Friend|QID|8948|Z|234; Dire Maul|LVL|58|N|To Falrin Treeshaper. No coordinates on the wiki; the quest is in Dire Maul.|
A Falrin's Vendetta|QID|8949|PRE|8948|Z|234; Dire Maul|LVL|58|N|From Falrin Treeshaper. No coordinates on the wiki; the quest is in Dire Maul.|
C Falrin's Vendetta|QID|8949|QO|1|L|21982 25|Z|234; Dire Maul|LVL|58|N|Ogre Warbeads (25) No coordinates on the wiki; the quest is in Dire Maul.|
T Falrin's Vendetta|QID|8949|Z|234; Dire Maul|LVL|58|N|To Falrin Treeshaper. No exact spot on the wiki. Collect 25 Ogre Warbeads from Ogres inside Dire Maul or Blackrock Spire and return to Falrin Treeshaper inside the Athenaeum in Dire Maul.|
A The Instigator's Enchantment|QID|8950|PRE|8949|Z|234; Dire Maul|LVL|58|N|From Falrin Treeshaper. No coordinates on the wiki; the quest is in Dire Maul.|
C The Instigator's Enchantment|QID|8950|QO|1|M|58.9,41.9|Z|1444; Feralas|LVL|58|N|Jeering Spectre's Essence (location: Blizzard map data for Dire Maul; Eldreth Phantasm's own page has no point)|
C The Instigator's Enchantment|QID|8950|QO|2|L|20520 4|M|31.8,31.8|Z|1423; Eastern Plaguelands|LVL|58|N|Dark Rune (4) (location: the wiki's Plaguewood page; Dark Summoner (Eastern Plaguelands)'s own page has no point)|
C The Instigator's Enchantment|QID|8950|QO|3|L|14344 8|Z|234; Dire Maul|LVL|58|N|Large Brilliant Shard (8) No coordinates on the wiki; the quest is in Dire Maul.|
T The Instigator's Enchantment|QID|8950|Z|234; Dire Maul|LVL|58|N|To Falrin Treeshaper. No exact spot on the wiki. Bring the following to Falrin Treeshaper inside Dire Maul: 1 Jeering Spectre's Essence, 4 Dark Runes and 8 Large Brilliant Shards.|
A Dark Iron Legacy|QID|3802|PRE|3801|Z|242; Blackrock Depths|LVL|48|N|From Franclorn Forgewright. No coordinates on the wiki; the quest is in Blackrock Depths.|
A Hurley Blackbreath|QID|4126|PRE|4128|M|46.8,52.5|Z|1426; Dun Morogh|FACTION|Alliance|LVL|50|N|From Ragnar Thunderbrew.|
A A Crumpled Up Note|QID|4264|PRE|4242|U|11446|Z|242; Blackrock Depths|FACTION|Alliance|LVL|50|N|Starts from the item A Crumpled Up Note. (zone only: the wiki's A Crumpled Up Note page names where it drops, with no point)|
D Enter The Blackrock Depths again|M|22.6,7.5|Z|1428; Burning Steppes|N|The entrance to The Blackrock Depths (The Masonary, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C Dark Iron Legacy|QID|3802|LVL|48|Z|242; Blackrock Depths|N|Slay Fineous Darkvire and recover the great hammer, :Ironfel. Take Ironfel to the Shrine of Thaurissan and place it on the statue of Franclorn Forgewright.|
T Dark Iron Legacy|QID|3802|M|54.1,70.5|Z|242; Blackrock Depths|LVL|48|N|To Monument of Franclorn Forgewright. No exact spot on the wiki. The Monument of Franclorn Forgewright is located in the Shrine of Thaurissan in Blackrock Depths. (location: cmangos/tbc-db spawn of object 164689)|
C Hurley Blackbreath|QID|4126|QO|1|Z|242; Blackrock Depths|FACTION|Alliance|LVL|50|N|Lost Thunderbrew Recipe. Inside The Blackrock Depths.|
C A Crumpled Up Note|QID|4264|FACTION|Alliance|Z|242; Blackrock Depths|LVL|50|N|You may have just stumbled on to something that Marshal Windsor would be interested in seeing. There may be hope, after all.|
T A Crumpled Up Note|QID|4264|M|53.1,92.8|Z|242; Blackrock Depths|FACTION|Alliance|LVL|50|N|To Marshal Windsor. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9023)|
A A Shred of Hope|QID|4282|PRE|4264|M|53.1,92.8|Z|242; Blackrock Depths|FACTION|Alliance|LVL|52|N|From Marshal Windsor. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9023)|
C A Shred of Hope|QID|4282|QO|1|Z|242; Blackrock Depths|FACTION|Alliance|LVL|52|N|Marshal Windsor's Lost Information (from General Angerforge). Inside The Blackrock Depths.|
C A Shred of Hope|QID|4282|QO|2|Z|242; Blackrock Depths|FACTION|Alliance|LVL|52|N|Marshal Windsor's Lost Information (from Golem Lord Argelmach). Inside The Blackrock Depths.|
T A Shred of Hope|QID|4282|M|53.1,92.8|Z|242; Blackrock Depths|FACTION|Alliance|LVL|52|N|To Marshal Windsor. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9023)|
A Jail Break!|QID|4322|PRE|4282|M|53.1,92.8|Z|242; Blackrock Depths|FACTION|Alliance|LVL|52|N|From Marshal Windsor. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9023)|
C Jail Break!|QID|4322|QO|1|Z|242; Blackrock Depths|FACTION|Alliance|LVL|52|N|Jail Break! No exact spot on the wiki. There are several mobs inside the closet, as well as further mobs that ambush you outside the closet.|
T Jail Break!|QID|4322|Z|242; Blackrock Depths|FACTION|Alliance|LVL|52|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes.|
A The Challenge|QID|9015|PRE|8950|Z|242; Blackrock Depths|LVL|58|FACTION|Alliance|N|From Falrin Treeshaper. Inside The Blackrock Depths.|
C The Challenge|QID|9015|QO|1|U|21986|Z|242; Blackrock Depths|LVL|58|FACTION|Alliance|N|Theldren's Team Defeated. Inside The Blackrock Depths.|
C The Challenge|QID|9015|QO|2|Z|242; Blackrock Depths|LVL|58|FACTION|Alliance|N|Top Piece of Lord Valthalak's Amulet. Inside The Blackrock Depths.|
T Hurley Blackbreath|QID|4126|M|46.8,52.5|Z|1426; Dun Morogh|FACTION|Alliance|LVL|50|N|To Ragnar Thunderbrew.|
T The Challenge|QID|9015|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|FACTION|Alliance|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A Leonid Barthalomew|QID|5522|PRE|4735|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|From Tinkee Steamboil.|
T Leonid Barthalomew|QID|5522|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Stormwind Rendezvous|QID|6402|PRE|4322|Z|242; Blackrock Depths|FACTION|Alliance|LVL|51|N|From Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes.|
T Stormwind Rendezvous|QID|6402|Z|242; Blackrock Depths|FACTION|Alliance|LVL|51|N|To Reginald Windsor. No coordinates on the wiki; the quest is in Blackrock Depths.|
A Components of Importance|QID|8962|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8962|QO|1|M|57.4,83.4|Z|1451; Silithus|LVL|58|N|Druidical Remains. No exact spot on the wiki. Comes from Hive'Regal Spitfire. Hive'Regal Spitfires are silithid wasps found in Hive'Regal in Silithus. (location: community quest database spawn of npc 11733, drops item 22226)|
T Components of Importance|QID|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8963|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8963|QO|1|M|59.9,52.8|Z|1452; Winterspring|LVL|58|N|Starbreeze Village Relic|
T Components of Importance|QID|8963|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8965|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8965|QO|1|M|0.0,69.4|Z|1424; Hillsbrad Foothills|LVL|58|N|Soul Ashes of the Banished|
T Components of Importance|QID|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:tbc:blackrock-depths:Horde", name="The Blackrock Depths (Horde)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1428, faction="Horde", minlevel=48, maxlevel=60, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Disharmony of Flame|QID|3906|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|48|N|From Thunderheart. (location: Blizzard map data for Kargath; Thunderheart's own page has no point)|
C Disharmony of Flame|QID|3906|QO|1|M|25.4,80.1|Z|1427; Searing Gorge|FACTION|Horde|LVL|48|N|slain. No exact spot on the wiki. Travel to Blackrock Mountain, through the Chasm of Flame, into the quarry. (location: cmangos/tbc-db spawn of npc 9026)|
T Disharmony of Flame|QID|3906|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|48|N|To Thunderheart. (location: Blizzard map data for Kargath; Thunderheart's own page has no point)|
A Broodling Essence|QID|4726|M|37.0,79.2|Z|242; Blackrock Depths|LVL|50|N|From Tinkee Steamboil.|
C Broodling Essence|QID|4726|QO|1|L|12283 8|U|12284|M|63.8,57.3|Z|1428; Burning Steppes|LVL|50|N|Broodling Essence (8) No coordinates on the wiki; the quest is in Burning Steppes. (location: community quest database spawn of object 175264, drops item 12283)|
T Broodling Essence|QID|4726|M|37.0,79.2|Z|242; Blackrock Depths|LVL|50|N|To Tinkee Steamboil.|
A The Rise of the Machines|QID|4061|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|52|N|From Hierophant Theodora Mulvadania. (location: Blizzard map data for Kargath; Hierophant Theodora Mulvadania's own page has no point)|
C The Rise of the Machines|QID|4061|QO|1|L|11266 10|M|65.1,34.4|Z|1428; Burning Steppes|FACTION|Horde|LVL|52|N|Fractured Elemental Shard (10) (location: Blizzard map data for Ruins of Thaurissan; War Reaver's own page has no point)|
T The Rise of the Machines|QID|4061|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|52|N|To Hierophant Theodora Mulvadania. (location: Blizzard map data for Kargath; Hierophant Theodora Mulvadania's own page has no point)|
A The Rise of the Machines|QID|4062|PRE|4061|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|52|N|From Hierophant Theodora Mulvadania. (location: Blizzard map data for Kargath; Hierophant Theodora Mulvadania's own page has no point)|
T The Rise of the Machines|QID|4062|M|25.8,44.4|Z|1418; Badlands|FACTION|Horde|LVL|52|N|To Lotwil Veriatus. (location: wiki revision 2218492)|
A Felnok Steelspring|QID|4808|PRE|4726|M|37.0,79.2|Z|242; Blackrock Depths|LVL|50|N|From Tinkee Steamboil.|
T Felnok Steelspring|QID|4808|M|62.0,39.0|Z|1452; Winterspring|LVL|50|N|To Felnok Steelspring. (location: wiki revision 3266493)|
A Return to Tinkee|QID|4810|PRE|4808|M|62.0,39.0|Z|1452; Winterspring|LVL|52|N|From Felnok Steelspring. (location: wiki revision 3266493)|
T Return to Tinkee|QID|4810|M|37.0,79.2|Z|242; Blackrock Depths|LVL|52|N|To Tinkee Steamboil.|
A Tinkee Steamboil|QID|4907|PRE|4810|M|62.0,39.0|Z|1452; Winterspring|LVL|57|N|From Felnok Steelspring. (location: wiki revision 3266493)|
T Tinkee Steamboil|QID|4907|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|To Tinkee Steamboil.|
A An Earnest Proposition|QID|8913|M|34.8,38.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar.|
C An Earnest Proposition|QID|8913|QO|1|L|22381 15|M|38.4,55.6|Z|1451; Silithus|FACTION|Horde|LVL|58|N|Silithus Venom Sample (15) No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 11736, drops item 22381)|
C An Earnest Proposition|QID|8913|QO|2|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Dungeon Set 1 Bracers No coordinates on the wiki; the quest is in Orgrimmar.|
C An Earnest Proposition|QID|8913|QO|3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Required money: 20 No coordinates on the wiki; the quest is in Orgrimmar.|
T An Earnest Proposition|QID|8913|M|34.8,38.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar.|
A A Supernatural Device|QID|8923|PRE|8913;8914;8915;8916;8917;8918;8919;8920;10493|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
T A Supernatural Device|QID|8923|M|51.0,27.0|Z|1446; Tanaris|FACTION|Horde|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A The Ectoplasmic Distiller|QID|8921|PRE|8922;8923|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C The Ectoplasmic Distiller|QID|8921|QO|1|Z|1446; Tanaris|LVL|58|N|Delicate Arcanite Converter No coordinates on the wiki; the quest is in Tanaris.|
C The Ectoplasmic Distiller|QID|8921|QO|2|L|16203 4|Z|1446; Tanaris|LVL|58|N|Greater Eternal Essence (4) No coordinates on the wiki; the quest is in Tanaris.|
C The Ectoplasmic Distiller|QID|8921|QO|3|L|13423 10|M|49.0,47.0;38.0,72.3|Z|1941; Eversong Woods|LVL|58|N|Stonescale Oil (10)|
C The Ectoplasmic Distiller|QID|8921|QO|4|L|22338 25|M|60.1,40.4|Z|1428; Burning Steppes|LVL|58|N|Volcanic Ash (25). No exact spot on the wiki. Volcanic Ash can be found in the Burning Steppes, mostly between Blackrock Mountain and Flame Crest. (location: community quest database spawn of object 181098, drops item 22338)|
C The Ectoplasmic Distiller|QID|8921|QO|5|Z|1446; Tanaris|LVL|58|N|Required money: 40 No coordinates on the wiki; the quest is in Tanaris.|
T The Ectoplasmic Distiller|QID|8921|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A Hunting for Ectoplasm|QID|8924|PRE|8921|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C Hunting for Ectoplasm|QID|8924|QO|1|L|21937 12|U|21946|M|51.4,37.3|Z|1451; Silithus|LVL|58|N|Scorched Ectoplasm (12)|
C Hunting for Ectoplasm|QID|8924|QO|2|L|21936 12|M|53.1,43.4|Z|1452; Winterspring|LVL|58|N|Frozen Ectoplasm (12) (location: Blizzard map data for Lake Kel'Theril; Anguished Highborne's own page has no point)|
C Hunting for Ectoplasm|QID|8924|QO|3|L|21935 12|M|86.0,39.1|Z|1423; Eastern Plaguelands|LVL|58|N|Stable Ectoplasm (12) (location: the wiki's Noxious Glade page; Death Singer's own page has no point)|
T Hunting for Ectoplasm|QID|8924|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A A Portable Power Source|QID|8925|PRE|8924|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C A Portable Power Source|QID|8925|QO|1|M|35.7,56.2|Z|1428; Burning Steppes|LVL|58|N|Magma Core (Classic)|
T A Portable Power Source|QID|8925|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A A Shifty Merchant|QID|8928|PRE|8925|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C A Shifty Merchant|QID|8928|QO|1|Z|1452; Winterspring|LVL|58|N|Fel Elemental Rod. No exact spot on the wiki. Search for an imp inside a cave at the entrance of Darkwhisper Gorge in southern Winterspring, purchase a Fel Elemental Rod and return to Mux Manascrambler in Gadgetzan.|
T A Shifty Merchant|QID|8928|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A Return to Mokvar|QID|8978|PRE|8928|M|51.0,27.0|Z|1446; Tanaris|FACTION|Horde|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
T Return to Mokvar|QID|8978|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
A Just Compensation|QID|8927|PRE|8978|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
T Just Compensation|QID|8927|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
A In Search of Anthion|QID|8930|PRE|8927|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
C In Search of Anthion|QID|8930|FACTION|Horde|LVL|58|N|Use the Extra-Dimensional Ghost Revealer at the entrance to Stratholme and speak with the ghost of Anthion Harmon.|
T In Search of Anthion|QID|8930|M|30.9,17.1|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A Dead Man's Plea|QID|8945|PRE|8929;8930|Z|317; Stratholme|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands.|
C Dead Man's Plea|QID|8945|QO|1|Z|317; Stratholme|LVL|58|N|Ysida Freed No coordinates on the wiki; the quest is in Stratholme.|
T Dead Man's Plea|QID|8945|Z|317; Stratholme|LVL|58|N|To Ysida Harmon. No coordinates on the wiki; the quest is in Stratholme.|
A Proof of Life|QID|8946|PRE|8945|Z|1423; Eastern Plaguelands|LVL|58|N|From Ysida Harmon. No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Proof of Life|QID|8946|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A Anthion's Parting Words|QID|9016|M|30.9,17.1|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
T Anthion's Parting Words|QID|9016|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
A Bodley's Unfortunate Fate|QID|9032|PRE|9016;9017;9018;9019;9020;9021;9022;9023;10497|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
T Bodley's Unfortunate Fate|QID|9032|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Horde|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Spectral Chalice|QID|4083|Z|242; Blackrock Depths|N|From Spectral Chalice. No exact spot on the wiki. The Spectral Chalice is located in Summoners' Tomb in the Blackrock Depths.|
A A Binding Contract|QID|7604|U|18628|Z|242; Blackrock Depths|N|Starts from the item Thorium Brotherhood Contract. No coordinates on the wiki; the quest is in Blackrock Depths.|
A Dark Iron Legacy|QID|3801|Z|242; Blackrock Depths|LVL|48|N|From Franclorn Forgewright. No coordinates on the wiki; the quest is in Blackrock Depths.|
A Commander Gor'shak|QID|3981|PRE|3906|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|48|N|From Galamav the Marksman. (location: Blizzard map data for Kargath; Galamav the Marksman's own page has no point)|
A KILL ON SIGHT: Dark Iron Dwarves|QID|4081|M|3.8,47.5|Z|1418; Badlands|FACTION|Horde|LVL|48|N|From WANTED.|
A Yuka Screwspigot|QID|4324|M|67.0,24.0|Z|1446; Tanaris|LVL|48|N|From Yorba Screwspigot. (location: wiki revision 1806155)|
A KILL ON SIGHT: High Ranking Dark Iron Officials|QID|4082|M|4.0,46.9|Z|1418; Badlands|FACTION|Horde|LVL|49|N|From KILL ON SIGHT.|
A The Last Element|QID|7201|PRE|3906|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|48|N|From Shadowmage Vivian Lagrave. (location: Blizzard map data for Kargath; Shadowmage Vivian Lagrave's own page has no point)|
A Vivian Lagrave|QID|4133|M|50.0,68.0;50.1,68.0|Z|1458; Undercity|FACTION|Horde|LVL|50|N|From Apothecary Zinge.|
A Disharmony of Fire|QID|3907|PRE|3906|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|48|N|From Thunderheart. (location: Blizzard map data for Kargath; Thunderheart's own page has no point)|
A The Rise of the Machines|QID|4063|PRE|4062|M|25.8,44.4|Z|1418; Badlands|FACTION|Horde|LVL|52|N|From Lotwil Veriatus. (location: wiki revision 2218492)|
A Operation: Death to Angerforge|QID|4132|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|54|N|From Warlord Goretooth. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
A Anthion's Strange Request|QID|8947|PRE|8946|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Anthion's Strange Request|QID|8947|QO|2|L|12810 20|Z|1423; Eastern Plaguelands|LVL|58|N|Enchanted Leather (20) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Anthion's Strange Request|QID|8947|QO|3|L|14342 3|M|56.0,37.2|Z|1452; Winterspring|LVL|58|N|Mooncloth (3)|
C Anthion's Strange Request|QID|8947|QO|4|L|15407 4|Z|1423; Eastern Plaguelands|LVL|58|N|Cured Rugged Hide (4) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Three Kings of Flame|QID|8961|QO|2|Z|250; Blackrock Spire|LVL|58|N|Ember of Emberseer No coordinates on the wiki; the quest is in Blackrock Spire.|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
D Enter The Blackrock Depths|M|22.6,7.5|Z|1428; Burning Steppes|N|The entrance to The Blackrock Depths (The Masonary, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Spectral Chalice|QID|4083|QO|1|L|7910 2|Z|242; Blackrock Depths|N|Star Ruby (2). Inside The Blackrock Depths.|
C The Spectral Chalice|QID|4083|QO|2|L|3577 20|Z|242; Blackrock Depths|N|Gold Bar (20). Inside The Blackrock Depths.|
C The Spectral Chalice|QID|4083|QO|3|L|6037 10|Z|242; Blackrock Depths|N|Truesilver Bar (10). Inside The Blackrock Depths.|
C A Binding Contract|QID|7604|QO|1|U|18628|Z|242; Blackrock Depths|N|Sulfuron Ingot. Inside The Blackrock Depths.|
T A Binding Contract|QID|7604|M|50.3,29.2|Z|242; Blackrock Depths|N|To Lokhtos Darkbargainer. No exact spot on the wiki. Lokhtos Darkbargainer is a Dark Iron dwarf found in the Grim Guzzler, a tavern in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 12944)|
T Commander Gor'shak|QID|3981|M|49.8,86.8|Z|242; Blackrock Depths|FACTION|Horde|LVL|48|N|To Commander Gor'shak. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9020)|
C KILL ON SIGHT: Dark Iron Dwarves|QID|4081|QO|1|T|Anvilrage Warden|M|45.9,60.4|Z|242; Blackrock Depths|FACTION|Horde|LVL|48|N|Anvilrage Warden slain (10) No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 8891)|
C KILL ON SIGHT: Dark Iron Dwarves|QID|4081|QO|2|T|Anvilrage Guardsman|M|45.4,80.4|Z|242; Blackrock Depths|FACTION|Horde|LVL|48|N|Anvilrage Guardsman slain (15) No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 8890)|
C KILL ON SIGHT: Dark Iron Dwarves|QID|4081|QO|3|T|Anvilrage Footman|M|45.9,59.6|Z|242; Blackrock Depths|FACTION|Horde|LVL|48|N|Anvilrage Footman slain (5) No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 8892)|
T Yuka Screwspigot|QID|4324|M|65.4,23.8|Z|1428; Burning Steppes|LVL|48|N|To Yuka Screwspigot. (location: the wiki's Flame Crest page; Yuka Screwspigot's own page has no point)|
A Ribbly Screwspigot|QID|4136|PRE|4324|M|65.4,23.8|Z|1428; Burning Steppes|LVL|48|N|From Yuka Screwspigot. (location: the wiki's Flame Crest page; Yuka Screwspigot's own page has no point)|
C Ribbly Screwspigot|QID|4136|QO|1|Z|242; Blackrock Depths|LVL|48|N|Ribbly's Head. Inside The Blackrock Depths.|
A What Is Going On?|QID|3982|PRE|3981|M|49.8,86.8|Z|242; Blackrock Depths|FACTION|Horde|LVL|51|N|From Commander Gor'shak. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9020)|
C What Is Going On?|QID|3982|QO|1|Z|242; Blackrock Depths|FACTION|Horde|LVL|51|N|Survive the Onslaught. Inside The Blackrock Depths.|
T What Is Going On?|QID|3982|M|49.8,86.8|Z|242; Blackrock Depths|FACTION|Horde|LVL|51|N|To Commander Gor'shak. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9020)|
A What Is Going On?|QID|4001|PRE|3982|M|49.8,86.8|Z|242; Blackrock Depths|FACTION|Horde|LVL|49|N|From Commander Gor'shak. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9020)|
C What Is Going On?|QID|4001|QO|1|Z|242; Blackrock Depths|FACTION|Horde|LVL|49|N|Information Gathered from Kharan. Inside The Blackrock Depths.|
T What Is Going On?|QID|4001|Z|242; Blackrock Depths|FACTION|Horde|LVL|49|N|To Thrall. No exact spot on the wiki. Take that information to Thrall in Orgrimmar.|
A The Eastern Kingdoms|QID|4002|PRE|4001|Z|242; Blackrock Depths|FACTION|Horde|LVL|50|N|From Thrall. Inside The Blackrock Depths.|
T The Eastern Kingdoms|QID|4002|Z|242; Blackrock Depths|FACTION|Horde|LVL|50|N|To Thrall. Inside The Blackrock Depths.|
C KILL ON SIGHT: High Ranking Dark Iron Officials|QID|4082|QO|1|T|Anvilrage Soldier|M|38.8,59.5|Z|242; Blackrock Depths|FACTION|Horde|LVL|49|N|Anvilrage Soldier slain (10) No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 8894)|
C KILL ON SIGHT: High Ranking Dark Iron Officials|QID|4082|QO|2|T|Anvilrage Medic|M|39.1,55.7|Z|242; Blackrock Depths|FACTION|Horde|LVL|49|N|Anvilrage Medic slain (10) No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 8893)|
C KILL ON SIGHT: High Ranking Dark Iron Officials|QID|4082|QO|3|T|Anvilrage Officer|M|39.6,54.9|Z|242; Blackrock Depths|FACTION|Horde|LVL|49|N|Anvilrage Officer slain (10) No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 8895)|
T KILL ON SIGHT: High Ranking Dark Iron Officials|QID|4082|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|49|N|To Warlord Goretooth. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
A The Love Potion|QID|4201|M|50.5,33.3|Z|242; Blackrock Depths|LVL|50|N|From Mistress Nagmara. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9500)|
C The Love Potion|QID|4201|QO|1|M|17.3,25.8|Z|1447; Azshara|LVL|50|N|Gromsblood x4|
C The Love Potion|QID|4201|QO|2|M|13.5,73.4|Z|1447; Azshara|LVL|50|N|Giant Silver Vein x10|
C The Love Potion|QID|4201|QO|3|M|32.0,49.6|Z|1449; Un'Goro Crater|LVL|50|N|Nagmara's Filled Vial No coordinates on the wiki; the quest is in Un'Goro Crater. (location: community quest database spawn of object 165678, drops item 11413)|
T The Love Potion|QID|4201|M|50.5,33.3|Z|242; Blackrock Depths|LVL|50|N|To Mistress Nagmara. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9500)|
C The Last Element|QID|7201|QO|1|L|11129 10|Z|242; Blackrock Depths|FACTION|Horde|LVL|48|N|Essence of the Elements (10). Inside The Blackrock Depths.|
A The Heart of the Mountain|QID|4123|M|36.0,81.0|Z|242; Blackrock Depths|LVL|50|N|From Maxwort Uberglint.|
C The Heart of the Mountain|QID|4123|QO|1|Z|242; Blackrock Depths|LVL|50|N|The Heart of the Mountain. Inside The Blackrock Depths.|
T The Heart of the Mountain|QID|4123|M|36.0,81.0|Z|242; Blackrock Depths|LVL|50|N|To Maxwort Uberglint.|
T Vivian Lagrave|QID|4133|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|50|N|To Shadowmage Vivian Lagrave. (location: Blizzard map data for Kargath; Shadowmage Vivian Lagrave's own page has no point)|
A Lost Thunderbrew Recipe|QID|4134|PRE|4133|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|50|N|From Shadowmage Vivian Lagrave. (location: Blizzard map data for Kargath; Shadowmage Vivian Lagrave's own page has no point)|
C Lost Thunderbrew Recipe|QID|4134|QO|1|Z|242; Blackrock Depths|FACTION|Horde|LVL|50|N|Lost Thunderbrew Recipe. Inside The Blackrock Depths.|
C Disharmony of Fire|QID|3907|QO|1|T|Lord Incendius|M|56.1,31.3|Z|242; Blackrock Depths|FACTION|Horde|LVL|48|N|Lord Incendius slain No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9017)|
C Disharmony of Fire|QID|3907|QO|2|M|56.1,31.3|Z|242; Blackrock Depths|FACTION|Horde|LVL|48|N|Tablet of Kurniya No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9017)|
C The Rise of the Machines|QID|4063|QO|1|Z|242; Blackrock Depths|FACTION|Horde|LVL|52|N|Head of Argelmach. Inside The Blackrock Depths.|
C The Rise of the Machines|QID|4063|QO|2|L|11269 10|Z|242; Blackrock Depths|FACTION|Horde|LVL|52|N|Intact Elemental Core (10). No exact spot on the wiki. Comes from Wrath Hammer Construct. Wrath Hammer Constructs are golems found in the Manufactory in Blackrock Depths.|
A Grark Lorkrub|QID|4122|PRE|4082|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|52|N|From Lexlort. (location: Blizzard map data for Kargath; Lexlort's own page has no point)|
C Operation: Death to Angerforge|QID|4132|QO|1|T|General Angerforge|M|35.6,57.0|Z|242; Blackrock Depths|FACTION|Horde|LVL|54|N|General Angerforge slain. No exact spot on the wiki. General Angerforge is a Dark Iron dwarf mini-boss located in the West Garrison within the instance Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9033)|
A The Royal Rescue|QID|4003|PRE|4002|Z|242; Blackrock Depths|FACTION|Horde|LVL|49|N|From Thrall. Inside The Blackrock Depths.|
C The Royal Rescue|QID|4003|QO|1|T|Dagran Thaurissan|Z|242; Blackrock Depths|FACTION|Horde|LVL|49|N|Emperor Dagran Thaurissan slain. Inside The Blackrock Depths.|
T The Royal Rescue|QID|4003|M|39.6,56.8|Z|1455; Ironforge|FACTION|Horde|LVL|49|N|To Princess Moira Bronzebeard.|
A The Princess Saved?|QID|4004|PRE|4003|M|39.6,56.8|Z|1455; Ironforge|FACTION|Horde|LVL|51|N|From Princess Moira Bronzebeard.|
T The Princess Saved?|QID|4004|Z|242; Blackrock Depths|FACTION|Horde|LVL|51|N|To Thrall. Inside The Blackrock Depths.|
A Egg Freezing|QID|4734|PRE|4907|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|From Tinkee Steamboil.|
C Egg Freezing|QID|4734|QO|1|U|12286|Z|242; Blackrock Depths|LVL|57|N|Test the Eggscilliscope Prototype. No exact spot on the wiki. Use the Eggscilloscope Prototype on an egg in the Rookery.|
T Egg Freezing|QID|4734|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|To Tinkee Steamboil.|
A Egg Collection|QID|4735|PRE|4734|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|From Tinkee Steamboil.|
C Egg Collection|QID|4735|QO|1|U|12287|Z|242; Blackrock Depths|LVL|57|N|Collected Dragon Egg (8). Inside The Blackrock Depths.|
T Egg Collection|QID|4735|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|To Tinkee Steamboil.|
C Anthion's Strange Request|QID|8947|QO|1|L|11371 3|Z|242; Blackrock Depths|LVL|58|N|Dark Iron Bar (3). Inside The Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|1|Z|242; Blackrock Depths|LVL|58|N|Incendicite of Incendius. Inside The Blackrock Depths.|
T The Spectral Chalice|QID|4083|Z|242; Blackrock Depths|N|To Spectral Chalice. No exact spot on the wiki. The Spectral Chalice is located in Summoners' Tomb in the Blackrock Depths.|
T Dark Iron Legacy|QID|3801|Z|242; Blackrock Depths|LVL|48|N|To Franclorn Forgewright. No coordinates on the wiki; the quest is in Blackrock Depths.|
T KILL ON SIGHT: Dark Iron Dwarves|QID|4081|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|48|N|To Warlord Goretooth. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
T The Last Element|QID|7201|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|48|N|To Shadowmage Vivian Lagrave. (location: Blizzard map data for Kargath; Shadowmage Vivian Lagrave's own page has no point)|
T Disharmony of Fire|QID|3907|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|48|N|To Thunderheart. (location: Blizzard map data for Kargath; Thunderheart's own page has no point)|
T The Rise of the Machines|QID|4063|M|25.8,44.4|Z|1418; Badlands|FACTION|Horde|LVL|52|N|To Lotwil Veriatus. (location: wiki revision 2218492)|
T Operation: Death to Angerforge|QID|4132|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|54|N|To Warlord Goretooth. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
T Anthion's Strange Request|QID|8947|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
T Ribbly Screwspigot|QID|4136|M|65.4,23.8|Z|1428; Burning Steppes|LVL|48|N|To Yuka Screwspigot. (location: the wiki's Flame Crest page; Yuka Screwspigot's own page has no point)|
T Lost Thunderbrew Recipe|QID|4134|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|50|N|To Shadowmage Vivian Lagrave. (location: Blizzard map data for Kargath; Shadowmage Vivian Lagrave's own page has no point)|
T Grark Lorkrub|QID|4122|M|40.1,34.1|Z|1428; Burning Steppes|FACTION|Horde|LVL|52|N|To Grark Lorkrub.|
A Anthion's Old Friend|QID|8948|PRE|8947|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
T Anthion's Old Friend|QID|8948|Z|234; Dire Maul|LVL|58|N|To Falrin Treeshaper. No coordinates on the wiki; the quest is in Dire Maul.|
A Falrin's Vendetta|QID|8949|PRE|8948|Z|234; Dire Maul|LVL|58|N|From Falrin Treeshaper. No coordinates on the wiki; the quest is in Dire Maul.|
C Falrin's Vendetta|QID|8949|QO|1|L|21982 25|Z|234; Dire Maul|LVL|58|N|Ogre Warbeads (25) No coordinates on the wiki; the quest is in Dire Maul.|
T Falrin's Vendetta|QID|8949|Z|234; Dire Maul|LVL|58|N|To Falrin Treeshaper. No exact spot on the wiki. Collect 25 Ogre Warbeads from Ogres inside Dire Maul or Blackrock Spire and return to Falrin Treeshaper inside the Athenaeum in Dire Maul.|
A The Instigator's Enchantment|QID|8950|PRE|8949|Z|234; Dire Maul|LVL|58|N|From Falrin Treeshaper. No coordinates on the wiki; the quest is in Dire Maul.|
C The Instigator's Enchantment|QID|8950|QO|1|M|58.9,41.9|Z|1444; Feralas|LVL|58|N|Jeering Spectre's Essence (location: Blizzard map data for Dire Maul; Eldreth Phantasm's own page has no point)|
C The Instigator's Enchantment|QID|8950|QO|2|L|20520 4|M|31.8,31.8|Z|1423; Eastern Plaguelands|LVL|58|N|Dark Rune (4) (location: the wiki's Plaguewood page; Dark Summoner (Eastern Plaguelands)'s own page has no point)|
C The Instigator's Enchantment|QID|8950|QO|3|L|14344 8|Z|234; Dire Maul|LVL|58|N|Large Brilliant Shard (8) No coordinates on the wiki; the quest is in Dire Maul.|
T The Instigator's Enchantment|QID|8950|Z|234; Dire Maul|LVL|58|N|To Falrin Treeshaper. No exact spot on the wiki. Bring the following to Falrin Treeshaper inside Dire Maul: 1 Jeering Spectre's Essence, 4 Dark Runes and 8 Large Brilliant Shards.|
A Dark Iron Legacy|QID|3802|PRE|3801|Z|242; Blackrock Depths|LVL|48|N|From Franclorn Forgewright. No coordinates on the wiki; the quest is in Blackrock Depths.|
D Enter The Blackrock Depths again|M|22.6,7.5|Z|1428; Burning Steppes|N|The entrance to The Blackrock Depths (The Masonary, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C Dark Iron Legacy|QID|3802|LVL|48|Z|242; Blackrock Depths|N|Slay Fineous Darkvire and recover the great hammer, :Ironfel. Take Ironfel to the Shrine of Thaurissan and place it on the statue of Franclorn Forgewright.|
T Dark Iron Legacy|QID|3802|M|54.1,70.5|Z|242; Blackrock Depths|LVL|48|N|To Monument of Franclorn Forgewright. No exact spot on the wiki. The Monument of Franclorn Forgewright is located in the Shrine of Thaurissan in Blackrock Depths. (location: cmangos/tbc-db spawn of object 164689)|
A The Challenge|QID|9015|PRE|8950|Z|242; Blackrock Depths|LVL|58|FACTION|Horde|N|From Falrin Treeshaper. Inside The Blackrock Depths.|
C The Challenge|QID|9015|QO|1|U|21986|Z|242; Blackrock Depths|LVL|58|FACTION|Horde|N|Theldren's Team Defeated. Inside The Blackrock Depths.|
C The Challenge|QID|9015|QO|2|Z|242; Blackrock Depths|LVL|58|FACTION|Horde|N|Top Piece of Lord Valthalak's Amulet. Inside The Blackrock Depths.|
T The Challenge|QID|9015|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|FACTION|Horde|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A Precarious Predicament|QID|4121|PRE|4122|M|40.1,34.1|Z|1428; Burning Steppes|FACTION|Horde|LVL|54|N|From Grark Lorkrub.|
C Precarious Predicament|QID|4121|QO|1|M|25.7,27.1|Z|1428; Burning Steppes|FACTION|Horde|LVL|54|N|Prisoner Transport No coordinates on the wiki; the quest is in Burning Steppes. (location: community quest database spawn of quest area 4121)|
C Precarious Predicament|QID|4121|QO|2|M|25.7,27.1|Z|1428; Burning Steppes|FACTION|Horde|LVL|54|N|Thorium Shackles No coordinates on the wiki; the quest is in Burning Steppes. (location: community quest database spawn of quest area 4121)|
T Precarious Predicament|QID|4121|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|54|N|To Lexlort. (location: Blizzard map data for Kargath; Lexlort's own page has no point)|
A Leonid Barthalomew|QID|5522|PRE|4735|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|From Tinkee Steamboil.|
T Leonid Barthalomew|QID|5522|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Components of Importance|QID|8962|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8962|QO|1|M|57.4,83.4|Z|1451; Silithus|LVL|58|N|Druidical Remains. No exact spot on the wiki. Comes from Hive'Regal Spitfire. Hive'Regal Spitfires are silithid wasps found in Hive'Regal in Silithus. (location: community quest database spawn of npc 11733, drops item 22226)|
T Components of Importance|QID|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8963|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8963|QO|1|M|59.9,52.8|Z|1452; Winterspring|LVL|58|N|Starbreeze Village Relic|
T Components of Importance|QID|8963|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8965|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8965|QO|1|M|0.0,69.4|Z|1424; Hillsbrad Foothills|LVL|58|N|Soul Ashes of the Banished|
T Components of Importance|QID|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:tbc:lower-blackrock-spire:Alliance", name="Lower Blackrock Spire (Alliance)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1428, faction="Alliance", minlevel=53, maxlevel=61, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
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
C The God Hakkar|QID|3528|QO|1|U|10465|Z|220; The Temple of Atal'Hakkar|LVL|40|N|Filled Egg of Hakkar No coordinates on the wiki; the quest is in The Temple of Atal'Hakkar.|
T The God Hakkar|QID|3528|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
A The Lost Tablets of Mosh'aru|QID|5065|PRE|3528|M|66.9,24.0|Z|1446; Tanaris|LVL|46|N|From Prospector Ironboot. (location: wiki revision 4955158)|
C The Lost Tablets of Mosh'aru|QID|5065|QO|1|M|66.0,9.0|Z|1423; Eastern Plaguelands|LVL|46|N|Third Mosh'aru Tablet|
C The Lost Tablets of Mosh'aru|QID|5065|QO|2|M|67.0,11.0|Z|1423; Eastern Plaguelands|LVL|46|N|Fourth Mosh'aru Tablet|
T The Lost Tablets of Mosh'aru|QID|5065|M|66.9,24.0|Z|1446; Tanaris|LVL|46|N|To Prospector Ironboot. (location: wiki revision 4955158)|
A Mayara Brightwing|QID|4766|M|74.0,30.2|Z|1453; Stormwind City|FACTION|Alliance|LVL|57|N|From Count Remington Ridgewell. (location: server spawn data and community quest database agree)|
T Mayara Brightwing|QID|4766|M|46.7,65.9|Z|242; Blackrock Depths|FACTION|Alliance|LVL|57|N|To Mayara Brightwing.|
A Anthion's Parting Words|QID|8951|M|30.9,17.1|Z|1423; Eastern Plaguelands|FACTION|Alliance|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
T Anthion's Parting Words|QID|8951|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|To Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
A Bodley's Unfortunate Fate|QID|8960|PRE|8951;8952;8953;8954;8955;8956;8957;8958;10496|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
T Bodley's Unfortunate Fate|QID|8960|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|242; Blackrock Depths|LVL|58|N|Incendicite of Incendius No coordinates on the wiki; the quest is in Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|Z|250; Blackrock Spire|LVL|58|N|Ember of Emberseer No coordinates on the wiki; the quest is in Blackrock Spire.|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8962|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8962|QO|1|M|57.4,83.4|Z|1451; Silithus|LVL|58|N|Druidical Remains. No exact spot on the wiki. Comes from Hive'Regal Spitfire. Hive'Regal Spitfires are silithid wasps found in Hive'Regal in Silithus. (location: community quest database spawn of npc 11733, drops item 22226)|
T Components of Importance|QID|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Final Tablets|QID|4788|PRE|5065|M|66.9,24.0|Z|1446; Tanaris|LVL|55|N|From Prospector Ironboot. (location: wiki revision 4955158)|
A En-Ay-Es-Tee-Why|QID|4862|M|65.4,23.8|Z|1428; Burning Steppes|LVL|55|N|From Kibler. (location: the wiki's Flame Crest page; Kibler's own page has no point)|
A Seal of Ascension|QID|4742|LVL|57|N|From Vaelan. No coordinates on the wiki.|
A Doomrigger's Clasp|QID|4764|PRE|4766|M|46.7,65.9|Z|242; Blackrock Depths|FACTION|Alliance|LVL|57|N|From Mayara Brightwing.|
A General Drakkisath's Command|QID|5089|U|12780|Z|250; Blackrock Spire|FACTION|Alliance|LVL|55|N|Starts from the item General Drakkisath's Command. (zone only: the wiki's General Drakkisath's Command page names where it drops, with no point)|
A Snakestone of the Shadow Huntress|QID|5306|M|61.0,37.0|Z|1452; Winterspring|LVL|50|N|From Kilram. (location: wiki revision 1304108)|
A The Left Piece of Lord Valthalak's Amulet|QID|8966|PRE|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Lower Blackrock Spire|M|33.0,25.2|Z|1428; Burning Steppes|N|The entrance to Lower Blackrock Spire (Inside Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Final Tablets|QID|4788|QO|1|Z|250; Blackrock Spire|LVL|55|N|Fifth Mosh'aru Tablet. Inside Lower Blackrock Spire.|
C The Final Tablets|QID|4788|QO|2|Z|250; Blackrock Spire|LVL|55|N|Sixth Mosh'aru Tablet. Inside Lower Blackrock Spire.|
C En-Ay-Es-Tee-Why|QID|4862|QO|1|Z|250; Blackrock Spire|L|12530 15|LVL|55|N|Spire Spider Egg (15). No exact spot on the wiki. The Spire Spider Egg is located in Lower Blackrock Spire.|
A Bijou's Belongings|QID|5001|M|63.3,53.4|Z|250; Blackrock Spire|FACTION|Alliance|LVL|55|N|From Bijou. No exact spot on the wiki. Bijou is a goblin found in Tazz'Alor in Lower Blackrock Spire. (location: cmangos/tbc-db spawn of npc 10257)|
C Bijou's Belongings|QID|5001|QO|1|Z|250; Blackrock Spire|FACTION|Alliance|LVL|55|N|Bijou's Belongings. No exact spot on the wiki. Bijou's Belongings can appear in multiple places in Lower Blackrock Spire.|
T Bijou's Belongings|QID|5001|M|63.3,53.4|Z|250; Blackrock Spire|FACTION|Alliance|LVL|55|N|To Bijou. No exact spot on the wiki. Bijou is a goblin found in Tazz'Alor in Lower Blackrock Spire. (location: cmangos/tbc-db spawn of npc 10257)|
A Message to Maxwell|QID|5002|PRE|5001|M|63.3,53.4|Z|250; Blackrock Spire|FACTION|Alliance|LVL|57|N|From Bijou. No exact spot on the wiki. Bijou is a goblin found in Tazz'Alor in Lower Blackrock Spire. (location: cmangos/tbc-db spawn of npc 10257)|
C Seal of Ascension|QID|4742|QO|1|Z|250; Blackrock Spire|LVL|57|N|Unadorned Seal of Ascension. Inside Lower Blackrock Spire.|
C Seal of Ascension|QID|4742|QO|2|Z|250; Blackrock Spire|LVL|57|N|Gemstone of Smolderthorn. No exact spot on the wiki. Comes from War Master Voone. War Master Voone is a forest troll mini-boss found in Tazz'Alor in Lower Blackrock Spire.|
C Seal of Ascension|QID|4742|QO|3|Z|250; Blackrock Spire|LVL|57|N|Gemstone of Spirestone. No exact spot on the wiki. Comes from Highlord Omokk. Highlord Omokk is an ogre mini-boss found in Mok'Doom within Lower Blackrock Spire.|
C Seal of Ascension|QID|4742|QO|4|Z|250; Blackrock Spire|LVL|57|N|Gemstone of Bloodaxe. Inside Lower Blackrock Spire.|
C Doomrigger's Clasp|QID|4764|QO|1|Z|250; Blackrock Spire|FACTION|Alliance|LVL|57|N|Doomrigger's Clasp. Inside Lower Blackrock Spire.|
A Urok Doomhowl|QID|4867|M|43.2,44.0|Z|250; Blackrock Spire|LVL|55|N|From Warosh. No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 10799)|
C Urok Doomhowl|QID|4867|QO|1|Z|250; Blackrock Spire|U|12730|LVL|55|N|Warosh's Mojo. Inside Lower Blackrock Spire.|
T Urok Doomhowl|QID|4867|M|43.2,44.0|Z|250; Blackrock Spire|LVL|55|N|To Warosh the Redeemed. No exact spot on the wiki. Warosh the Redeemed can be found within Hordemar City in Lower Blackrock Spire. (location: cmangos/tbc-db spawn of npc 10799)|
C Snakestone of the Shadow Huntress|QID|5306|QO|1|Z|250; Blackrock Spire|LVL|50|N|Vosh'gajin's Snakestone. No exact spot on the wiki. Comes from Shadow Hunter Vosh'gajin. Shadow Hunter Vosh'gajin is an elite forest troll shadow hunter mini-boss located in Tazz'Alor in Lower Blackrock Spire.|
C The Left Piece of Lord Valthalak's Amulet|QID|8966|QO|1|T|Mor Grayhoof|U|22049|Z|250; Blackrock Spire|LVL|58|N|Mor Grayhoof slain. Inside Lower Blackrock Spire.|
C The Left Piece of Lord Valthalak's Amulet|QID|8966|QO|2|M|27.0,8.0|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
T The Final Tablets|QID|4788|M|66.9,24.0|Z|1446; Tanaris|LVL|55|N|To Prospector Ironboot. (location: wiki revision 4955158)|
T En-Ay-Es-Tee-Why|QID|4862|M|65.4,23.8|Z|1428; Burning Steppes|LVL|55|N|To Kibler. (location: the wiki's Flame Crest page; Kibler's own page has no point)|
T Seal of Ascension|QID|4742|LVL|57|N|To Vaelan. No coordinates on the wiki.|
T Doomrigger's Clasp|QID|4764|M|46.7,65.9|Z|242; Blackrock Depths|FACTION|Alliance|LVL|57|N|To Mayara Brightwing.|
T General Drakkisath's Command|QID|5089|Z|242; Blackrock Depths|FACTION|Alliance|LVL|55|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes.|
T Snakestone of the Shadow Huntress|QID|5306|M|61.0,37.0|Z|1452; Winterspring|LVL|50|N|To Kilram. (location: wiki revision 1304108)|
T The Left Piece of Lord Valthalak's Amulet|QID|8966|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
T Message to Maxwell|QID|5002|Z|242; Blackrock Depths|FACTION|Alliance|LVL|57|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes.|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8986|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8986|QO|1|M|57.4,83.4|Z|1451; Silithus|LVL|58|FACTION|Alliance|N|Druidical Remains. No exact spot on the wiki. Comes from Hive'Regal Spitfire. Hive'Regal Spitfires are silithid wasps found in Hive'Regal in Silithus. (location: community quest database spawn of npc 11733, drops item 22226)|
T More Components of Importance|QID|8986|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Seal of Ascension|QID|4743|PRE|4742|LVL|60|N|From Vaelan. No coordinates on the wiki.|
A Maxwell's Mission|QID|5081|PRE|5002|Z|242; Blackrock Depths|FACTION|Alliance|LVL|55|N|From Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes.|
A General Drakkisath's Demise|QID|5102|PRE|5089|Z|242; Blackrock Depths|FACTION|Alliance|LVL|55|N|From Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes.|
A The Right Piece of Lord Valthalak's Amulet|QID|8989|PRE|8986|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Lower Blackrock Spire again|M|33.0,25.2|Z|1428; Burning Steppes|N|The entrance to Lower Blackrock Spire (Inside Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C Seal of Ascension|QID|4743|QO|1|U|12339|M|56.4,87.8|Z|1445; Dustwallow Marsh|LVL|60|N|Forged Seal of Ascension No coordinates on the wiki; the quest is in Dustwallow Marsh. (location: community quest database spawn of object 175322, drops item 12324)|
C Maxwell's Mission|QID|5081|QO|1|T|Highlord Omokk|M|52.9,53.2|Z|250; Blackrock Spire|FACTION|Alliance|LVL|55|N|Highlord Omokk slain. No exact spot on the wiki. Highlord Omokk is an ogre mini-boss found in Mok'Doom within Lower Blackrock Spire. (location: cmangos/tbc-db spawn of npc 9237)|
C Maxwell's Mission|QID|5081|QO|2|T|War Master Voone|M|35.1,55.3|Z|250; Blackrock Spire|FACTION|Alliance|LVL|55|N|War Master Voone slain. No exact spot on the wiki. War Master Voone is a forest troll mini-boss found in Tazz'Alor in Lower Blackrock Spire. (location: cmangos/tbc-db spawn of npc 9196)|
C Maxwell's Mission|QID|5081|QO|3|T|Overlord Wyrmthalak|M|56.0,55.3|Z|250; Blackrock Spire|FACTION|Alliance|LVL|55|N|Overlord Wyrmthalak slain No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 9568)|
C General Drakkisath's Demise|QID|5102|QO|1|T|General Drakkisath|M|33.4,45.6|Z|250; Blackrock Spire|FACTION|Alliance|LVL|55|N|General Drakkisath slain. No exact spot on the wiki. The wiki lists General Drakkisath at The Spire Throne, Upper Blackrock Spire. (location: cmangos/tbc-db spawn of npc 10363)|
C The Right Piece of Lord Valthalak's Amulet|QID|8989|QO|1|Z|250; Blackrock Spire|T|Mor Grayhoof|U|22049|LVL|58|FACTION|Alliance|N|Mor Grayhoof slain. Inside Lower Blackrock Spire.|
C The Right Piece of Lord Valthalak's Amulet|QID|8989|QO|2|Z|250; Blackrock Spire|LVL|58|FACTION|Alliance|N|Lord Valthalak's Amulet. Inside Lower Blackrock Spire.|
T Seal of Ascension|QID|4743|LVL|60|N|To Vaelan. No coordinates on the wiki.|
T Maxwell's Mission|QID|5081|Z|242; Blackrock Depths|FACTION|Alliance|LVL|55|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes.|
T General Drakkisath's Demise|QID|5102|Z|242; Blackrock Depths|FACTION|Alliance|LVL|55|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes.|
T The Right Piece of Lord Valthalak's Amulet|QID|8989|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Confront Yeh'kinya|QID|8181|PRE|4788|M|66.9,24.0|Z|1446; Tanaris|LVL|59|N|From Prospector Ironboot. (location: wiki revision 4955158)|
T Confront Yeh'kinya|QID|8181|M|67.0,22.4|Z|1446; Tanaris|LVL|59|N|To Yeh'kinya.|
A Delivery to Ridgewell|QID|4765|PRE|4764|M|46.7,65.9|Z|242; Blackrock Depths|FACTION|Alliance|LVL|57|N|From Mayara Brightwing.|
T Delivery to Ridgewell|QID|4765|M|74.0,30.2|Z|1453; Stormwind City|FACTION|Alliance|LVL|57|N|To Count Remington Ridgewell. (location: server spawn data and community quest database agree)|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|FACTION|Alliance|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|FACTION|Alliance|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:tbc:lower-blackrock-spire:Horde", name="Lower Blackrock Spire (Horde)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1428, faction="Horde", minlevel=53, maxlevel=61, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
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
C The God Hakkar|QID|3528|QO|1|U|10465|Z|220; The Temple of Atal'Hakkar|LVL|40|N|Filled Egg of Hakkar No coordinates on the wiki; the quest is in The Temple of Atal'Hakkar.|
T The God Hakkar|QID|3528|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
A The Lost Tablets of Mosh'aru|QID|5065|PRE|3528|M|66.9,24.0|Z|1446; Tanaris|LVL|46|N|From Prospector Ironboot. (location: wiki revision 4955158)|
C The Lost Tablets of Mosh'aru|QID|5065|QO|1|M|66.0,9.0|Z|1423; Eastern Plaguelands|LVL|46|N|Third Mosh'aru Tablet|
C The Lost Tablets of Mosh'aru|QID|5065|QO|2|M|67.0,11.0|Z|1423; Eastern Plaguelands|LVL|46|N|Fourth Mosh'aru Tablet|
T The Lost Tablets of Mosh'aru|QID|5065|M|66.9,24.0|Z|1446; Tanaris|LVL|46|N|To Prospector Ironboot. (location: wiki revision 4955158)|
A Anthion's Parting Words|QID|9016|M|30.9,17.1|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
T Anthion's Parting Words|QID|9016|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
A Bodley's Unfortunate Fate|QID|9032|PRE|9016;9017;9018;9019;9020;9021;9022;9023;10497|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
T Bodley's Unfortunate Fate|QID|9032|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Horde|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|242; Blackrock Depths|LVL|58|N|Incendicite of Incendius No coordinates on the wiki; the quest is in Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|Z|250; Blackrock Spire|LVL|58|N|Ember of Emberseer No coordinates on the wiki; the quest is in Blackrock Spire.|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8962|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8962|QO|1|M|57.4,83.4|Z|1451; Silithus|LVL|58|N|Druidical Remains. No exact spot on the wiki. Comes from Hive'Regal Spitfire. Hive'Regal Spitfires are silithid wasps found in Hive'Regal in Silithus. (location: community quest database spawn of npc 11733, drops item 22226)|
T Components of Importance|QID|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Final Tablets|QID|4788|PRE|5065|M|66.9,24.0|Z|1446; Tanaris|LVL|55|N|From Prospector Ironboot. (location: wiki revision 4955158)|
A The Pack Mistress|QID|4724|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|55|N|From Galamav the Marksman. (location: Blizzard map data for Kargath; Galamav the Marksman's own page has no point)|
A En-Ay-Es-Tee-Why|QID|4862|M|65.4,23.8|Z|1428; Burning Steppes|LVL|55|N|From Kibler. (location: the wiki's Flame Crest page; Kibler's own page has no point)|
A Operative Bijou|QID|4981|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|55|N|From Lexlort. (location: Blizzard map data for Kargath; Lexlort's own page has no point)|
A Seal of Ascension|QID|4742|LVL|57|N|From Vaelan. No coordinates on the wiki.|
A Warlord's Command|QID|4903|U|12563|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|55|N|Starts from the item Warlord Goretooth's Command. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
A Snakestone of the Shadow Huntress|QID|5306|M|61.0,37.0|Z|1452; Winterspring|LVL|50|N|From Kilram. (location: wiki revision 1304108)|
A The Left Piece of Lord Valthalak's Amulet|QID|8966|PRE|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Lower Blackrock Spire|M|33.0,25.2|Z|1428; Burning Steppes|N|The entrance to Lower Blackrock Spire (Inside Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Final Tablets|QID|4788|QO|1|Z|250; Blackrock Spire|LVL|55|N|Fifth Mosh'aru Tablet. Inside Lower Blackrock Spire.|
C The Final Tablets|QID|4788|QO|2|Z|250; Blackrock Spire|LVL|55|N|Sixth Mosh'aru Tablet. Inside Lower Blackrock Spire.|
C The Pack Mistress|QID|4724|M|39.3,84.3|Z|250; Blackrock Spire|FACTION|Horde|LVL|55|N|Slay Halycon, pack mistress of the Bloodaxe worg. (location: cmangos/tbc-db spawn of npc 10220)|
C En-Ay-Es-Tee-Why|QID|4862|QO|1|Z|250; Blackrock Spire|L|12530 15|LVL|55|N|Spire Spider Egg (15). No exact spot on the wiki. The Spire Spider Egg is located in Lower Blackrock Spire.|
T Operative Bijou|QID|4981|M|63.3,53.4|Z|250; Blackrock Spire|FACTION|Horde|LVL|55|N|To Bijou. No exact spot on the wiki. Bijou is a goblin found in Tazz'Alor in Lower Blackrock Spire. (location: cmangos/tbc-db spawn of npc 10257)|
A Bijou's Belongings|QID|4982|PRE|4981|M|63.3,53.4|Z|250; Blackrock Spire|FACTION|Horde|LVL|55|N|From Bijou. No exact spot on the wiki. Bijou is a goblin found in Tazz'Alor in Lower Blackrock Spire. (location: cmangos/tbc-db spawn of npc 10257)|
C Bijou's Belongings|QID|4982|QO|1|Z|250; Blackrock Spire|FACTION|Horde|LVL|55|N|Bijou's Belongings. No exact spot on the wiki. Bijou's Belongings can appear in multiple places in Lower Blackrock Spire.|
T Bijou's Belongings|QID|4982|M|63.3,53.4|Z|250; Blackrock Spire|FACTION|Horde|LVL|55|N|To Bijou. No exact spot on the wiki. Bijou is a goblin found in Tazz'Alor in Lower Blackrock Spire. (location: cmangos/tbc-db spawn of npc 10257)|
A Bijou's Reconnaissance Report|QID|4983|PRE|4982|M|63.3,53.4|Z|250; Blackrock Spire|FACTION|Horde|LVL|56|N|From Bijou. No exact spot on the wiki. Bijou is a goblin found in Tazz'Alor in Lower Blackrock Spire. (location: cmangos/tbc-db spawn of npc 10257)|
C Seal of Ascension|QID|4742|QO|1|Z|250; Blackrock Spire|LVL|57|N|Unadorned Seal of Ascension. Inside Lower Blackrock Spire.|
C Seal of Ascension|QID|4742|QO|2|Z|250; Blackrock Spire|LVL|57|N|Gemstone of Smolderthorn. No exact spot on the wiki. Comes from War Master Voone. War Master Voone is a forest troll mini-boss found in Tazz'Alor in Lower Blackrock Spire.|
C Seal of Ascension|QID|4742|QO|3|Z|250; Blackrock Spire|LVL|57|N|Gemstone of Spirestone. No exact spot on the wiki. Comes from Highlord Omokk. Highlord Omokk is an ogre mini-boss found in Mok'Doom within Lower Blackrock Spire.|
C Seal of Ascension|QID|4742|QO|4|Z|250; Blackrock Spire|LVL|57|N|Gemstone of Bloodaxe. Inside Lower Blackrock Spire.|
A Urok Doomhowl|QID|4867|M|43.2,44.0|Z|250; Blackrock Spire|LVL|55|N|From Warosh. No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 10799)|
C Urok Doomhowl|QID|4867|QO|1|Z|250; Blackrock Spire|U|12730|LVL|55|N|Warosh's Mojo. Inside Lower Blackrock Spire.|
T Urok Doomhowl|QID|4867|M|43.2,44.0|Z|250; Blackrock Spire|LVL|55|N|To Warosh the Redeemed. No exact spot on the wiki. Warosh the Redeemed can be found within Hordemar City in Lower Blackrock Spire. (location: cmangos/tbc-db spawn of npc 10799)|
C Warlord's Command|QID|4903|QO|1|T|Overlord Wyrmthalak|M|56.0,55.3|Z|250; Blackrock Spire|FACTION|Horde|LVL|55|N|Overlord Wyrmthalak slain No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 9568)|
C Warlord's Command|QID|4903|QO|2|T|Highlord Omokk|M|35.1,55.3|Z|250; Blackrock Spire|FACTION|Horde|LVL|55|N|Highlord Omokk slain. No exact spot on the wiki. Highlord Omokk is an ogre mini-boss found in Mok'Doom within Lower Blackrock Spire. (location: cmangos/tbc-db spawn of npc 9196)|
C Warlord's Command|QID|4903|QO|3|T|War Master Voone|M|52.9,53.2|Z|250; Blackrock Spire|FACTION|Horde|LVL|55|N|War Master Voone slain. No exact spot on the wiki. War Master Voone is a forest troll mini-boss found in Tazz'Alor in Lower Blackrock Spire. (location: cmangos/tbc-db spawn of npc 9237)|
C Warlord's Command|QID|4903|QO|4|M|56.0,55.3|Z|250; Blackrock Spire|FACTION|Horde|LVL|55|N|Important Blackrock Documents. No exact spot on the wiki. Comes from Highlord Omokk. Highlord Omokk is an ogre mini-boss found in Mok'Doom within Lower Blackrock Spire. (location: cmangos/tbc-db spawn of npc 9568)|
C Snakestone of the Shadow Huntress|QID|5306|QO|1|Z|250; Blackrock Spire|LVL|50|N|Vosh'gajin's Snakestone. No exact spot on the wiki. Comes from Shadow Hunter Vosh'gajin. Shadow Hunter Vosh'gajin is an elite forest troll shadow hunter mini-boss located in Tazz'Alor in Lower Blackrock Spire.|
C The Left Piece of Lord Valthalak's Amulet|QID|8966|QO|1|T|Mor Grayhoof|U|22049|Z|250; Blackrock Spire|LVL|58|N|Mor Grayhoof slain. Inside Lower Blackrock Spire.|
C The Left Piece of Lord Valthalak's Amulet|QID|8966|QO|2|M|27.0,8.0|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
T The Final Tablets|QID|4788|M|66.9,24.0|Z|1446; Tanaris|LVL|55|N|To Prospector Ironboot. (location: wiki revision 4955158)|
T The Pack Mistress|QID|4724|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|55|N|To Galamav the Marksman. (location: Blizzard map data for Kargath; Galamav the Marksman's own page has no point)|
T En-Ay-Es-Tee-Why|QID|4862|M|65.4,23.8|Z|1428; Burning Steppes|LVL|55|N|To Kibler. (location: the wiki's Flame Crest page; Kibler's own page has no point)|
T Seal of Ascension|QID|4742|LVL|57|N|To Vaelan. No coordinates on the wiki.|
T Warlord's Command|QID|4903|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|55|N|To Warlord Goretooth. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
T Snakestone of the Shadow Huntress|QID|5306|M|61.0,37.0|Z|1452; Winterspring|LVL|50|N|To Kilram. (location: wiki revision 1304108)|
T The Left Piece of Lord Valthalak's Amulet|QID|8966|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
T Bijou's Reconnaissance Report|QID|4983|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|56|N|To Lexlort. (location: Blizzard map data for Kargath; Lexlort's own page has no point)|
A Eitrigg's Wisdom|QID|4941|PRE|4903|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|55|N|From Warlord Goretooth. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
T Eitrigg's Wisdom|QID|4941|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|55|N|To Thrall. No exact spot on the wiki. You recall having seen Eitrigg in Thrall's chamber. (location: cmangos/tbc-db spawn of npc 4949)|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8986|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8986|QO|1|M|57.4,83.4|Z|1451; Silithus|LVL|58|FACTION|Horde|N|Druidical Remains. No exact spot on the wiki. Comes from Hive'Regal Spitfire. Hive'Regal Spitfires are silithid wasps found in Hive'Regal in Silithus. (location: community quest database spawn of npc 11733, drops item 22226)|
T More Components of Importance|QID|8986|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Seal of Ascension|QID|4743|PRE|4742|LVL|60|N|From Vaelan. No coordinates on the wiki.|
A For The Horde!|QID|4974|PRE|4941|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|55|N|From Thrall. No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 4949)|
A The Right Piece of Lord Valthalak's Amulet|QID|8989|PRE|8986|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Lower Blackrock Spire again|M|33.0,25.2|Z|1428; Burning Steppes|N|The entrance to Lower Blackrock Spire (Inside Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C Seal of Ascension|QID|4743|QO|1|U|12339|M|56.4,87.8|Z|1445; Dustwallow Marsh|LVL|60|N|Forged Seal of Ascension No coordinates on the wiki; the quest is in Dustwallow Marsh. (location: community quest database spawn of object 175322, drops item 12324)|
C For The Horde!|QID|4974|QO|1|Z|250; Blackrock Spire|FACTION|Horde|LVL|55|N|Head of Rend Blackhand. No exact spot on the wiki. Comes from Rend Blackhand. The wiki lists Rend Blackhand at Blackrock Stadium, Upper Blackrock Spire.|
C The Right Piece of Lord Valthalak's Amulet|QID|8989|QO|1|Z|250; Blackrock Spire|T|Mor Grayhoof|U|22049|LVL|58|FACTION|Horde|N|Mor Grayhoof slain. Inside Lower Blackrock Spire.|
C The Right Piece of Lord Valthalak's Amulet|QID|8989|QO|2|Z|250; Blackrock Spire|LVL|58|FACTION|Horde|N|Lord Valthalak's Amulet. Inside Lower Blackrock Spire.|
T Seal of Ascension|QID|4743|LVL|60|N|To Vaelan. No coordinates on the wiki.|
T For The Horde!|QID|4974|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|55|N|To Thrall. No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 4949)|
T The Right Piece of Lord Valthalak's Amulet|QID|8989|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Confront Yeh'kinya|QID|8181|PRE|4788|M|66.9,24.0|Z|1446; Tanaris|LVL|59|N|From Prospector Ironboot. (location: wiki revision 4955158)|
T Confront Yeh'kinya|QID|8181|M|67.0,22.4|Z|1446; Tanaris|LVL|59|N|To Yeh'kinya.|
A What the Wind Carries|QID|6566|PRE|4974|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|56|N|From Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 4949)|
C What the Wind Carries|QID|6566|M|31.8,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|56|N|Listen to Thrall speak. No exact spot on the wiki. It would appear as if the influence of the Black Dragonflight had extended beyond the borders of the Burning Steppes and into the kingdom of Stormwind itself! (location: community quest database spawn of quest area 6566)|
T What the Wind Carries|QID|6566|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|56|N|To Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 4949)|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|FACTION|Horde|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|FACTION|Horde|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:tbc:upper-blackrock-spire:Alliance", name="Upper Blackrock Spire (Alliance)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1428, faction="Alliance", minlevel=53, maxlevel=61, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Dragonkin Menace|QID|4182|M|85.8,68.9|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Helendis Riverhorn.|
C Dragonkin Menace|QID|4182|QO|1|T|Black Broodling|M|87.8,33.4|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Black Broodling slain (15) (location: server spawn data and community quest database agree)|
C Dragonkin Menace|QID|4182|QO|2|T|Black Dragonspawn|M|87.2,39.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Black Dragonspawn slain (10) No coordinates on the wiki; the quest is in Burning Steppes. (location: cmangos/tbc-db spawn of npc 7040)|
C Dragonkin Menace|QID|4182|QO|3|T|Black Wyrmkin|M|54.4,58.5|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Black Wyrmkin slain (4)|
C Dragonkin Menace|QID|4182|QO|4|T|Black Drake (Burning Steppes)|M|90.3,44.1|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Black Drake slain|
T Dragonkin Menace|QID|4182|M|85.8,68.9|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Helendis Riverhorn.|
A The True Masters|QID|4183|PRE|4182|M|85.8,68.9|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Helendis Riverhorn.|
T The True Masters|QID|4183|M|30.0,44.4|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|48|N|To Magistrate Solomon. No exact spot on the wiki. Magistrate Solomon is a human quest giver located in the Lakeshire Town Hall in the Redridge Mountains. (location: cmangos/tbc-db spawn of npc 344)|
A The True Masters|QID|4184|PRE|4183|M|30.0,44.4|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|48|N|From Magistrate Solomon. No exact spot on the wiki. Magistrate Solomon is a human quest giver located in the Lakeshire Town Hall in the Redridge Mountains. (location: cmangos/tbc-db spawn of npc 344)|
T The True Masters|QID|4184|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Highlord Bolvar Fordragon. No exact spot on the wiki. Travel to Stormwind and deliver Solomon's Plea to Highlord Bolvar Fordragon.|
A The True Masters|QID|4185|PRE|4184|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Highlord Bolvar Fordragon. No coordinates on the wiki; the quest is in Burning Steppes.|
C The True Masters|QID|4185|QO|1|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Advice from Lady Prestor No coordinates on the wiki; the quest is in Burning Steppes.|
T The True Masters|QID|4185|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Highlord Bolvar Fordragon. No coordinates on the wiki; the quest is in Burning Steppes.|
A The True Masters|QID|4186|PRE|4185|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Highlord Bolvar Fordragon. No coordinates on the wiki; the quest is in Burning Steppes.|
T The True Masters|QID|4186|M|30.0,44.4|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|48|N|To Magistrate Solomon. No exact spot on the wiki. Magistrate Solomon is a human quest giver located in the Lakeshire Town Hall in the Redridge Mountains. (location: cmangos/tbc-db spawn of npc 344)|
A The True Masters|QID|4223|PRE|4186|M|30.0,44.4|Z|1433; Redridge Mountains|FACTION|Alliance|LVL|48|N|From Magistrate Solomon. No exact spot on the wiki. Magistrate Solomon is a human quest giver located in the Lakeshire Town Hall in the Redridge Mountains. (location: cmangos/tbc-db spawn of npc 344)|
T The True Masters|QID|4223|M|84.7,69.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/tbc-db spawn of npc 9560)|
A The True Masters|QID|4224|PRE|4223|M|84.7,69.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|From Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/tbc-db spawn of npc 9560)|
C The True Masters|QID|4224|QO|1|M|65.0,23.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|Ragged John's Story. No exact spot on the wiki. Ragged John is found at Flame Crest, along the northern border of the Burning Steppes. We are in the middle of Blackrock Mountain when the filthy animals attacked. (location: community quest database spawn of npc 9563)|
T The True Masters|QID|4224|M|84.7,69.0|Z|1428; Burning Steppes|FACTION|Alliance|LVL|48|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes. (location: cmangos/tbc-db spawn of npc 9560)|
A Marshal Windsor|QID|4241|PRE|4224|Z|242; Blackrock Depths|FACTION|Alliance|LVL|48|N|From Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes.|
T Marshal Windsor|QID|4241|M|53.1,92.8|Z|242; Blackrock Depths|FACTION|Alliance|LVL|48|N|To Marshal Windsor. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9023)|
A Abandoned Hope|QID|4242|PRE|4241|M|53.1,92.8|Z|242; Blackrock Depths|FACTION|Alliance|LVL|50|N|From Marshal Windsor. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9023)|
T Abandoned Hope|QID|4242|Z|242; Blackrock Depths|FACTION|Alliance|LVL|50|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes.|
A A Crumpled Up Note|QID|4264|PRE|4242|U|11446|Z|242; Blackrock Depths|FACTION|Alliance|LVL|50|N|Starts from the item A Crumpled Up Note. (zone only: the wiki's A Crumpled Up Note page names where it drops, with no point)|
C A Crumpled Up Note|QID|4264|FACTION|Alliance|LVL|50|N|You may have just stumbled on to something that Marshal Windsor would be interested in seeing. There may be hope, after all.|
T A Crumpled Up Note|QID|4264|M|53.1,92.8|Z|242; Blackrock Depths|FACTION|Alliance|LVL|50|N|To Marshal Windsor. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9023)|
A A Shred of Hope|QID|4282|PRE|4264|M|53.1,92.8|Z|242; Blackrock Depths|FACTION|Alliance|LVL|52|N|From Marshal Windsor. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9023)|
C A Shred of Hope|QID|4282|QO|1|Z|242; Blackrock Depths|FACTION|Alliance|LVL|52|N|Marshal Windsor's Lost Information (from General Angerforge) No coordinates on the wiki; the quest is in Blackrock Depths.|
C A Shred of Hope|QID|4282|QO|2|Z|242; Blackrock Depths|FACTION|Alliance|LVL|52|N|Marshal Windsor's Lost Information (from Golem Lord Argelmach) No coordinates on the wiki; the quest is in Blackrock Depths.|
T A Shred of Hope|QID|4282|M|53.1,92.8|Z|242; Blackrock Depths|FACTION|Alliance|LVL|52|N|To Marshal Windsor. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9023)|
A Jail Break!|QID|4322|PRE|4282|M|53.1,92.8|Z|242; Blackrock Depths|FACTION|Alliance|LVL|52|N|From Marshal Windsor. No coordinates on the wiki; the quest is in Blackrock Depths. (location: cmangos/tbc-db spawn of npc 9023)|
C Jail Break!|QID|4322|QO|1|Z|242; Blackrock Depths|FACTION|Alliance|LVL|52|N|Jail Break! No exact spot on the wiki. There are several mobs inside the closet, as well as further mobs that ambush you outside the closet.|
T Jail Break!|QID|4322|Z|242; Blackrock Depths|FACTION|Alliance|LVL|52|N|To Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes.|
A Seal of Ascension|QID|4742|LVL|57|N|From Vaelan. No coordinates on the wiki.|
C Seal of Ascension|QID|4742|QO|1|LVL|57|N|Unadorned Seal of Ascension No coordinates on the wiki.|
C Seal of Ascension|QID|4742|QO|2|LVL|57|N|Gemstone of Smolderthorn. No exact spot on the wiki. Comes from War Master Voone. War Master Voone is a forest troll mini-boss found in Tazz'Alor in Lower Blackrock Spire.|
C Seal of Ascension|QID|4742|QO|3|LVL|57|N|Gemstone of Spirestone. No exact spot on the wiki. Comes from Highlord Omokk. Highlord Omokk is an ogre mini-boss found in Mok'Doom within Lower Blackrock Spire.|
C Seal of Ascension|QID|4742|QO|4|LVL|57|N|Gemstone of Bloodaxe No coordinates on the wiki.|
T Seal of Ascension|QID|4742|LVL|57|N|To Vaelan. No coordinates on the wiki.|
A Seal of Ascension|QID|4743|PRE|4742|LVL|60|N|From Vaelan. No coordinates on the wiki.|
C Seal of Ascension|QID|4743|QO|1|U|12339|M|56.4,87.8|Z|1445; Dustwallow Marsh|LVL|60|N|Forged Seal of Ascension No coordinates on the wiki; the quest is in Dustwallow Marsh. (location: community quest database spawn of object 175322, drops item 12324)|
T Seal of Ascension|QID|4743|LVL|60|N|To Vaelan. No coordinates on the wiki.|
A Stormwind Rendezvous|QID|6402|PRE|4322|Z|242; Blackrock Depths|FACTION|Alliance|LVL|51|N|From Marshal Maxwell. No exact spot on the wiki. The wiki lists Marshal Maxwell at Morgan's Vigil, Burning Steppes.|
T Stormwind Rendezvous|QID|6402|Z|242; Blackrock Depths|FACTION|Alliance|LVL|51|N|To Reginald Windsor. No coordinates on the wiki; the quest is in Blackrock Depths.|
A The Great Masquerade|QID|6403|PRE|6402|Z|242; Blackrock Depths|FACTION|Alliance|LVL|51|N|From Reginald Windsor. No coordinates on the wiki; the quest is in Blackrock Depths.|
C The Great Masquerade|QID|6403|QO|1|M|77.6,18.6|Z|1453; Stormwind City|FACTION|Alliance|LVL|51|N|Reginald's March No coordinates on the wiki; the quest is in Stormwind City. (location: community quest database spawn of quest area 6403)|
T The Great Masquerade|QID|6403|M|78.2,18.0|Z|1453; Stormwind City|FACTION|Alliance|LVL|51|N|To Highlord Bolvar Fordragon. No coordinates on the wiki; the quest is in Stormwind City. (location: cmangos/tbc-db spawn of npc 1748)|
A The Dragon's Eye|QID|6501|PRE|6403|M|78.2,18.0|Z|1453; Stormwind City|FACTION|Alliance|LVL|51|N|From Highlord Bolvar Fordragon. No coordinates on the wiki; the quest is in Stormwind City. (location: cmangos/tbc-db spawn of npc 1748)|
C The Dragon's Eye|QID|6501|FACTION|Alliance|LVL|51|N|You must search the world for a being capable of restoring the power to the Fragment of the Dragon's Eye. The only information you possess about such a being is that they exist.|
T The Dragon's Eye|QID|6501|M|59.7,49.8|Z|1452; Winterspring|FACTION|Alliance|LVL|51|N|To Haleh.|
A Anthion's Parting Words|QID|8951|M|30.9,17.1|Z|1423; Eastern Plaguelands|FACTION|Alliance|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
T Anthion's Parting Words|QID|8951|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|To Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
A Bodley's Unfortunate Fate|QID|8960|PRE|8951;8952;8953;8954;8955;8956;8957;8958;10496|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
T Bodley's Unfortunate Fate|QID|8960|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|242; Blackrock Depths|LVL|58|N|Incendicite of Incendius No coordinates on the wiki; the quest is in Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|Z|250; Blackrock Spire|LVL|58|N|Ember of Emberseer No coordinates on the wiki; the quest is in Blackrock Spire.|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8962|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8962|QO|1|M|57.4,83.4|Z|1451; Silithus|LVL|58|N|Druidical Remains. No exact spot on the wiki. Comes from Hive'Regal Spitfire. Hive'Regal Spitfires are silithid wasps found in Hive'Regal in Silithus. (location: community quest database spawn of npc 11733, drops item 22226)|
T Components of Importance|QID|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Left Piece of Lord Valthalak's Amulet|QID|8966|PRE|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C The Left Piece of Lord Valthalak's Amulet|QID|8966|QO|1|T|Mor Grayhoof|U|22049|Z|1423; Eastern Plaguelands|LVL|58|N|Mor Grayhoof slain No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C The Left Piece of Lord Valthalak's Amulet|QID|8966|QO|2|M|27.0,8.0|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
T The Left Piece of Lord Valthalak's Amulet|QID|8966|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8986|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8986|QO|1|M|57.4,83.4|Z|1451; Silithus|LVL|58|FACTION|Alliance|N|Druidical Remains. No exact spot on the wiki. Comes from Hive'Regal Spitfire. Hive'Regal Spitfires are silithid wasps found in Hive'Regal in Silithus. (location: community quest database spawn of npc 11733, drops item 22226)|
T More Components of Importance|QID|8986|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Right Piece of Lord Valthalak's Amulet|QID|8989|PRE|8986|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C The Right Piece of Lord Valthalak's Amulet|QID|8989|QO|1|T|Mor Grayhoof|U|22049|LVL|58|FACTION|Alliance|N|Mor Grayhoof slain No coordinates on the wiki.|
C The Right Piece of Lord Valthalak's Amulet|QID|8989|QO|2|LVL|58|FACTION|Alliance|N|Lord Valthalak's Amulet No coordinates on the wiki.|
T The Right Piece of Lord Valthalak's Amulet|QID|8989|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|FACTION|Alliance|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|FACTION|Alliance|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Drakefire Amulet|QID|6502|PRE|6501|M|59.7,49.8|Z|1452; Winterspring|FACTION|Alliance|LVL|52|N|From Haleh.|
A Mea Culpa, Lord Valthalak|QID|8995|PRE|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Upper Blackrock Spire|M|33.0,25.2|Z|1428; Burning Steppes|N|The entrance to Upper Blackrock Spire (Inside Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C Drakefire Amulet|QID|6502|QO|1|Z|250; Blackrock Spire|FACTION|Alliance|LVL|52|N|Blood of the Black Dragon Champion. No exact spot on the wiki. Comes from General Drakkisath. The wiki lists General Drakkisath at The Spire Throne, Upper Blackrock Spire.|
C Mea Culpa, Lord Valthalak|QID|8995|QO|1|Z|250; Blackrock Spire|T|Lord Valthalak|U|22056|LVL|58|FACTION|Alliance|N|Lord Valthalak slain. No exact spot on the wiki. The wiki lists Lord Valthalak at Furnace, Upper Blackrock Spire.|
C Mea Culpa, Lord Valthalak|QID|8995|QO|2|Z|250; Blackrock Spire|LVL|58|FACTION|Alliance|N|Lord Valthalak's Amulet. Inside Upper Blackrock Spire.|
T Drakefire Amulet|QID|6502|M|59.7,49.8|Z|1452; Winterspring|FACTION|Alliance|LVL|52|N|To Haleh.|
T Mea Culpa, Lord Valthalak|QID|8995|Z|250; Blackrock Spire|LVL|58|FACTION|Alliance|N|To Spirit of Lord Valthalak. No coordinates on the wiki; the quest is in Blackrock Spire.|
A Return to Bodley|QID|8996|PRE|8995|Z|250; Blackrock Spire|LVL|58|FACTION|Alliance|N|From Spirit of Lord Valthalak. No coordinates on the wiki; the quest is in Blackrock Spire.|
C Return to Bodley|QID|8996|QO|1|LVL|58|FACTION|Alliance|N|Brazier of Beckoning (Lord Valthalak) No coordinates on the wiki.|
T Return to Bodley|QID|8996|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:tbc:upper-blackrock-spire:Horde", name="Upper Blackrock Spire (Horde)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1428, faction="Horde", minlevel=53, maxlevel=61, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Seal of Ascension|QID|4742|LVL|57|N|From Vaelan. No coordinates on the wiki.|
C Seal of Ascension|QID|4742|QO|1|LVL|57|N|Unadorned Seal of Ascension No coordinates on the wiki.|
C Seal of Ascension|QID|4742|QO|2|LVL|57|N|Gemstone of Smolderthorn. No exact spot on the wiki. Comes from War Master Voone. War Master Voone is a forest troll mini-boss found in Tazz'Alor in Lower Blackrock Spire.|
C Seal of Ascension|QID|4742|QO|3|LVL|57|N|Gemstone of Spirestone. No exact spot on the wiki. Comes from Highlord Omokk. Highlord Omokk is an ogre mini-boss found in Mok'Doom within Lower Blackrock Spire.|
C Seal of Ascension|QID|4742|QO|4|LVL|57|N|Gemstone of Bloodaxe No coordinates on the wiki.|
T Seal of Ascension|QID|4742|LVL|57|N|To Vaelan. No coordinates on the wiki.|
A Seal of Ascension|QID|4743|PRE|4742|LVL|60|N|From Vaelan. No coordinates on the wiki.|
C Seal of Ascension|QID|4743|QO|1|U|12339|M|56.4,87.8|Z|1445; Dustwallow Marsh|LVL|60|N|Forged Seal of Ascension No coordinates on the wiki; the quest is in Dustwallow Marsh. (location: community quest database spawn of object 175322, drops item 12324)|
T Seal of Ascension|QID|4743|LVL|60|N|To Vaelan. No coordinates on the wiki.|
A Warlord's Command|QID|4903|U|12563|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|55|N|Starts from the item Warlord Goretooth's Command. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
C Warlord's Command|QID|4903|QO|1|T|Overlord Wyrmthalak|M|56.0,55.3|Z|250; Blackrock Spire|FACTION|Horde|LVL|55|N|Overlord Wyrmthalak slain No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 9568)|
C Warlord's Command|QID|4903|QO|2|T|Highlord Omokk|M|35.1,55.3|Z|250; Blackrock Spire|FACTION|Horde|LVL|55|N|Highlord Omokk slain. No exact spot on the wiki. Highlord Omokk is an ogre mini-boss found in Mok'Doom within Lower Blackrock Spire. (location: cmangos/tbc-db spawn of npc 9196)|
C Warlord's Command|QID|4903|QO|3|T|War Master Voone|M|52.9,53.2|Z|250; Blackrock Spire|FACTION|Horde|LVL|55|N|War Master Voone slain. No exact spot on the wiki. War Master Voone is a forest troll mini-boss found in Tazz'Alor in Lower Blackrock Spire. (location: cmangos/tbc-db spawn of npc 9237)|
C Warlord's Command|QID|4903|QO|4|M|56.0,55.3|Z|250; Blackrock Spire|FACTION|Horde|LVL|55|N|Important Blackrock Documents. No exact spot on the wiki. Comes from Highlord Omokk. Highlord Omokk is an ogre mini-boss found in Mok'Doom within Lower Blackrock Spire. (location: cmangos/tbc-db spawn of npc 9568)|
T Warlord's Command|QID|4903|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|55|N|To Warlord Goretooth. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
A Eitrigg's Wisdom|QID|4941|PRE|4903|M|8.7,47.5|Z|1418; Badlands|FACTION|Horde|LVL|55|N|From Warlord Goretooth. (location: Blizzard map data for Kargath; Warlord Goretooth's own page has no point)|
T Eitrigg's Wisdom|QID|4941|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|55|N|To Thrall. No exact spot on the wiki. You recall having seen Eitrigg in Thrall's chamber. (location: cmangos/tbc-db spawn of npc 4949)|
A For The Horde!|QID|4974|PRE|4941|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|55|N|From Thrall. No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 4949)|
C For The Horde!|QID|4974|QO|1|Z|250; Blackrock Spire|FACTION|Horde|LVL|55|N|Head of Rend Blackhand. No exact spot on the wiki. Comes from Rend Blackhand. The wiki lists Rend Blackhand at Blackrock Stadium, Upper Blackrock Spire.|
T For The Horde!|QID|4974|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|55|N|To Thrall. No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 4949)|
A What the Wind Carries|QID|6566|PRE|4974|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|56|N|From Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 4949)|
C What the Wind Carries|QID|6566|M|31.8,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|56|N|Listen to Thrall speak. No exact spot on the wiki. It would appear as if the influence of the Black Dragonflight had extended beyond the borders of the Burning Steppes and into the kingdom of Stormwind itself! (location: community quest database spawn of quest area 6566)|
T What the Wind Carries|QID|6566|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|56|N|To Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 4949)|
A The Champion of the Horde|QID|6567|PRE|6566|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|55|N|From Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 4949)|
T The Champion of the Horde|QID|6567|M|51.8,58.4|Z|1949; Blade's Edge Mountains|FACTION|Horde|LVL|55|N|To Rexxar.|
A Mistress of Deception|QID|6568|PRE|6567|M|51.8,58.4|Z|1949; Blade's Edge Mountains|FACTION|Horde|LVL|55|N|From Rexxar.|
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
A Anthion's Parting Words|QID|9016|M|30.9,17.1|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
T Anthion's Parting Words|QID|9016|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
A Bodley's Unfortunate Fate|QID|9032|PRE|9016;9017;9018;9019;9020;9021;9022;9023;10497|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
T Bodley's Unfortunate Fate|QID|9032|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Horde|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|242; Blackrock Depths|LVL|58|N|Incendicite of Incendius No coordinates on the wiki; the quest is in Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|Z|250; Blackrock Spire|LVL|58|N|Ember of Emberseer No coordinates on the wiki; the quest is in Blackrock Spire.|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8962|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8962|QO|1|M|57.4,83.4|Z|1451; Silithus|LVL|58|N|Druidical Remains. No exact spot on the wiki. Comes from Hive'Regal Spitfire. Hive'Regal Spitfires are silithid wasps found in Hive'Regal in Silithus. (location: community quest database spawn of npc 11733, drops item 22226)|
T Components of Importance|QID|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Left Piece of Lord Valthalak's Amulet|QID|8966|PRE|8962|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C The Left Piece of Lord Valthalak's Amulet|QID|8966|QO|1|T|Mor Grayhoof|U|22049|Z|1423; Eastern Plaguelands|LVL|58|N|Mor Grayhoof slain No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C The Left Piece of Lord Valthalak's Amulet|QID|8966|QO|2|M|27.0,8.0|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
T The Left Piece of Lord Valthalak's Amulet|QID|8966|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8986|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8986|QO|1|M|57.4,83.4|Z|1451; Silithus|LVL|58|FACTION|Horde|N|Druidical Remains. No exact spot on the wiki. Comes from Hive'Regal Spitfire. Hive'Regal Spitfires are silithid wasps found in Hive'Regal in Silithus. (location: community quest database spawn of npc 11733, drops item 22226)|
T More Components of Importance|QID|8986|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Right Piece of Lord Valthalak's Amulet|QID|8989|PRE|8986|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C The Right Piece of Lord Valthalak's Amulet|QID|8989|QO|1|T|Mor Grayhoof|U|22049|LVL|58|FACTION|Horde|N|Mor Grayhoof slain No coordinates on the wiki.|
C The Right Piece of Lord Valthalak's Amulet|QID|8989|QO|2|LVL|58|FACTION|Horde|N|Lord Valthalak's Amulet No coordinates on the wiki.|
T The Right Piece of Lord Valthalak's Amulet|QID|8989|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|FACTION|Horde|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|FACTION|Horde|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Blood of the Black Dragon Champion|QID|6602|PRE|6601|M|25.6,70.0|Z|1443; Desolace|FACTION|Horde|LVL|56|N|From Rokaro.|
A Mea Culpa, Lord Valthalak|QID|8995|PRE|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Upper Blackrock Spire|M|33.0,25.2|Z|1428; Burning Steppes|N|The entrance to Upper Blackrock Spire (Inside Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C Blood of the Black Dragon Champion|QID|6602|QO|1|Z|250; Blackrock Spire|FACTION|Horde|LVL|56|N|Blood of the Black Dragon Champion. No exact spot on the wiki. Comes from General Drakkisath. The wiki lists General Drakkisath at The Spire Throne, Upper Blackrock Spire.|
C Mea Culpa, Lord Valthalak|QID|8995|QO|1|Z|250; Blackrock Spire|T|Lord Valthalak|U|22056|LVL|58|FACTION|Horde|N|Lord Valthalak slain. No exact spot on the wiki. The wiki lists Lord Valthalak at Furnace, Upper Blackrock Spire.|
C Mea Culpa, Lord Valthalak|QID|8995|QO|2|Z|250; Blackrock Spire|LVL|58|FACTION|Horde|N|Lord Valthalak's Amulet. Inside Upper Blackrock Spire.|
T Blood of the Black Dragon Champion|QID|6602|M|25.6,70.0|Z|1443; Desolace|FACTION|Horde|LVL|56|N|To Rokaro.|
T Mea Culpa, Lord Valthalak|QID|8995|Z|250; Blackrock Spire|LVL|58|FACTION|Horde|N|To Spirit of Lord Valthalak. No coordinates on the wiki; the quest is in Blackrock Spire.|
A Return to Bodley|QID|8996|PRE|8995|Z|250; Blackrock Spire|LVL|58|FACTION|Horde|N|From Spirit of Lord Valthalak. No coordinates on the wiki; the quest is in Blackrock Spire.|
C Return to Bodley|QID|8996|QO|1|LVL|58|FACTION|Horde|N|Brazier of Beckoning (Lord Valthalak) No coordinates on the wiki.|
T Return to Bodley|QID|8996|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:tbc:dire-maul:Alliance", name="Dire Maul (Alliance)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1444, faction="Alliance", minlevel=54, maxlevel=61, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Just Compensation|QID|8926|PRE|8978|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
T Just Compensation|QID|8926|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|To Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
A In Search of Anthion|QID|8929|PRE|8926|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
C In Search of Anthion|QID|8929|FACTION|Alliance|LVL|58|N|Use the Extra-Dimensional Ghost Revealer at the entrance to Stratholme and speak with the ghost of Anthion Harmon.|
T In Search of Anthion|QID|8929|M|30.9,17.1|Z|1423; Eastern Plaguelands|FACTION|Alliance|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A Dead Man's Plea|QID|8945|PRE|8929;8930|Z|317; Stratholme|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands.|
C Dead Man's Plea|QID|8945|QO|1|Z|317; Stratholme|LVL|58|N|Ysida Freed No coordinates on the wiki; the quest is in Stratholme.|
T Dead Man's Plea|QID|8945|Z|317; Stratholme|LVL|58|N|To Ysida Harmon. No coordinates on the wiki; the quest is in Stratholme.|
A Proof of Life|QID|8946|PRE|8945|Z|1423; Eastern Plaguelands|LVL|58|N|From Ysida Harmon. No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Proof of Life|QID|8946|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A Anthion's Strange Request|QID|8947|PRE|8946|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
C Anthion's Strange Request|QID|8947|QO|1|L|11371 3|Z|242; Blackrock Depths|LVL|58|N|Dark Iron Bar (3) No coordinates on the wiki; the quest is in Blackrock Depths.|
C Anthion's Strange Request|QID|8947|QO|2|L|12810 20|Z|1423; Eastern Plaguelands|LVL|58|N|Enchanted Leather (20) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Anthion's Strange Request|QID|8947|QO|3|L|14342 3|M|56.0,37.2|Z|1452; Winterspring|LVL|58|N|Mooncloth (3)|
C Anthion's Strange Request|QID|8947|QO|4|L|15407 4|Z|1423; Eastern Plaguelands|LVL|58|N|Cured Rugged Hide (4) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Anthion's Strange Request|QID|8947|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A Anthion's Parting Words|QID|8951|M|30.9,17.1|Z|1423; Eastern Plaguelands|FACTION|Alliance|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
T Anthion's Parting Words|QID|8951|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|To Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
A Bodley's Unfortunate Fate|QID|8960|PRE|8951;8952;8953;8954;8955;8956;8957;8958;10496|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
T Bodley's Unfortunate Fate|QID|8960|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|242; Blackrock Depths|LVL|58|N|Incendicite of Incendius No coordinates on the wiki; the quest is in Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|Z|250; Blackrock Spire|LVL|58|N|Ember of Emberseer No coordinates on the wiki; the quest is in Blackrock Spire.|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8963|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8963|QO|1|M|59.9,52.8|Z|1452; Winterspring|LVL|58|N|Starbreeze Village Relic|
T Components of Importance|QID|8963|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Feathermoon Stronghold|QID|7494|M|55.9,81.4|Z|1455; Ironforge|FACTION|Alliance|LVL|54|N|From Courier Hammerfall. No coordinates on the wiki; the quest is in Ironforge. (location: cmangos/tbc-db spawn of npc 10877)|
A Pusillin and the Elder Azj'Tordin|QID|7441|M|76.0,37.0|Z|1444; Feralas|LVL|54|N|From Azj'Tordin. (location: wiki revision 2919265)|
A The Madness Within|QID|7461|M|58.9,41.9|Z|1444; Feralas|LVL|56|N|From Shen'dralar Ancient. (location: Blizzard map data for Dire Maul; Shen'dralar Ancient's own page has no point)|
A Elven Legends|QID|7482|M|31.0,44.0|Z|1444; Feralas|FACTION|Alliance|LVL|54|N|From Scholar Runethorn. (location: the wiki's Feathermoon Stronghold (Classic) page; Scholar Runethorn's own page has no point)|
A Garona: A Study on Stealth and Treachery|QID|7498|U|18356|Z|234; Dire Maul|C|Rogue|LVL|54|N|Starts from the item Garona: A Study on Stealth and Treachery. No coordinates on the wiki; the quest is in Dire Maul.|
A Codex of Defense|QID|7499|U|18357|Z|234; Dire Maul|C|Warrior|LVL|54|N|Starts from the item Codex of Defense. (zone only: the wiki's Codex of Defense page names where it drops, with no point)|
A The Arcanist's Cookbook|QID|7500|U|18358|Z|234; Dire Maul|C|Mage|LVL|54|N|Starts from the item The Arcanist's Cookbook. (zone only: the wiki's The Arcanist's Cookbook page names where it drops, with no point)|
A The Light and How To Swing It|QID|7501|U|18359|Z|234; Dire Maul|C|Paladin|LVL|54|N|Starts from the item The Light and How to Swing It. (zone only: the wiki's The Light and How to Swing It page names where it drops, with no point)|
A Harnessing Shadows|QID|7502|U|18360|Z|234; Dire Maul|C|Warlock|LVL|54|N|Starts from the item Harnessing Shadows. (zone only: the wiki's Harnessing Shadows page names where it drops, with no point)|
A The Greatest Race of Hunters|QID|7503|U|18361|Z|234; Dire Maul|C|Hunter|LVL|54|N|Starts from the item The Greatest Race of Hunters. (zone only: the wiki's The Greatest Race of Hunters page names where it drops, with no point)|
A Holy Bologna: What the Light Won't Tell You|QID|7504|U|18362|Z|234; Dire Maul|C|Priest|LVL|54|N|Starts from the item Holy Bologna: What the Light Won't Tell You. (zone only: the wiki's Holy Bologna: What the Light Won't Tell You page names where it drops, with no point)|
A Frost Shock and You|QID|7505|U|18363|Z|234; Dire Maul|C|Shaman|LVL|54|N|Starts from the item Frost Shock and You. (zone only: the wiki's Frost Shock and You page names where it drops, with no point)|
A The Emerald Dream...|QID|7506|U|18364|Z|234; Dire Maul|C|Druid|LVL|54|N|Starts from the item The Emerald Dream. (zone only: the wiki's The Emerald Dream page names where it drops, with no point)|
A Nostro's Compendium|QID|7507|U|18401|Z|234; Dire Maul|LVL|60|N|Starts from the item Nostro's Compendium of Dragon Slaying. (zone only: the wiki's Nostro's Compendium of Dragon Slaying page names where it drops, with no point)|
A The Prison's Bindings|QID|7581|M|34.0,50.0|Z|1419; Blasted Lands|C|Warlock|LVL|60|N|From Daio the Decrepit.|
A Unfinished Gordok Business|QID|7703|Z|234; Dire Maul|LVL|56|N|From Captain Kromcrush. No exact spot on the wiki. Captain Kromcrush is an ogre mini-boss found in the Gordok Commons of Dire Maul.|
A Anthion's Old Friend|QID|8948|PRE|8947|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A The Left Piece of Lord Valthalak's Amulet|QID|8967|PRE|8963|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Savage Flora|QID|9136|M|81.2,59.0|Z|1423; Eastern Plaguelands|LVL|55|N|From Rayne.|
D Enter Dire Maul|M|62.0,33.3|Z|1444; Feralas|N|The entrance to Dire Maul (High Wilderness, Feralas). (location: Blizzard Map table, where a ghost returns to the instance)|
A Free Knot!|QID|5525|Z|234; Dire Maul|N|From Knot Thimblejack. No exact spot on the wiki. Knot Thimblejack is a goblin quest giver located in the Halls of Destruction in Dire Maul North, where he is being held by the Gordok ogres.|
C Free Knot!|QID|5525|QO|1|Z|234; Dire Maul|N|Gordok Shackle Key. Inside Dire Maul.|
T Free Knot!|QID|5525|Z|234; Dire Maul|N|To Knot Thimblejack. No exact spot on the wiki. Knot Thimblejack is a goblin quest giver located in the Halls of Destruction in Dire Maul North, where he is being held by the Gordok ogres.|
C Pusillin and the Elder Azj'Tordin|QID|7441|QO|1|Z|234; Dire Maul|LVL|54|N|Book of Incantations. No exact spot on the wiki. Comes from Pusillin. The wiki lists Pusillin at Dire Maul East.|
A The Gordok Ogre Suit|QID|5518|Z|234; Dire Maul|LVL|56|N|From Knot Thimblejack. No exact spot on the wiki. Knot Thimblejack is a goblin quest giver located in the Halls of Destruction in Dire Maul North, where he is being held by the Gordok ogres.|
C The Gordok Ogre Suit|QID|5518|QO|1|Z|234; Dire Maul|LVL|56|N|Bolt of Runecloth x4. No exact spot on the wiki. He is currently chained inside the Gordok wing of Dire Maul.|
C The Gordok Ogre Suit|QID|5518|QO|2|Z|234; Dire Maul|LVL|56|N|Rugged Leather x8. No exact spot on the wiki. He is currently chained inside the Gordok wing of Dire Maul.|
C The Gordok Ogre Suit|QID|5518|QO|3|Z|234; Dire Maul|LVL|56|N|Rune Thread x2. No exact spot on the wiki. He is currently chained inside the Gordok wing of Dire Maul.|
C The Gordok Ogre Suit|QID|5518|QO|4|Z|234; Dire Maul|LVL|56|N|Ogre Tannin. No exact spot on the wiki. Comes from Guard Slip'kik. Guard Slip'kik is an ogre mini-boss found in the Gordok Commons of Dire Maul.|
T The Gordok Ogre Suit|QID|5518|Z|234; Dire Maul|LVL|56|N|To Knot Thimblejack. No exact spot on the wiki. Knot Thimblejack is a goblin quest giver located in the Halls of Destruction in Dire Maul North, where he is being held by the Gordok ogres.|
C The Madness Within|QID|7461|QO|1|T|Prince Tortheldrin|Z|234; Dire Maul|LVL|56|N|Prince Tortheldrin slain. No exact spot on the wiki. Prince Tortheldrin is an elite night elf found in the Capital Gardens of Dire Maul.|
C The Madness Within|QID|7461|QO|2|T|Immol'thar|Z|234; Dire Maul|LVL|56|N|Immol'thar slain. No exact spot on the wiki. Immol'thar is an elite void terror found in the Capital Gardens of Dire Maul.|
T The Madness Within|QID|7461|M|58.9,41.9|Z|1444; Feralas|LVL|56|N|To Shen'dralar Ancient. (location: Blizzard map data for Dire Maul; Shen'dralar Ancient's own page has no point)|
A Arcane Refreshment|QID|7463|Z|234; Dire Maul|C|Mage|LVL|60|N|From Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings.|
C Arcane Refreshment|QID|7463|QO|1|Z|234; Dire Maul|C|Mage|LVL|60|N|Hydrospawn Essence. No exact spot on the wiki. Lorekeeper Lydros is located in the The Athenaeum in Dire Maul, more commonly known as the "library" in Dire Maul north. Hydrospawn is a boss located in Dire Maul East.|
T Arcane Refreshment|QID|7463|Z|234; Dire Maul|C|Mage|LVL|60|N|To Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings.|
C Elven Legends|QID|7482|QO|1|Z|234; Dire Maul|FACTION|Alliance|LVL|54|N|Master Telmius Dreamseeker Found. Inside Dire Maul.|
T Garona: A Study on Stealth and Treachery|QID|7498|Z|234; Dire Maul|C|Rogue|LVL|54|N|To Lorekeeper Kildrath. No exact spot on the wiki. Lorekeeper Kildrath is a night elf found in the Athenaeum in Dire Maul.|
T Codex of Defense|QID|7499|Z|234; Dire Maul|C|Warrior|LVL|54|N|To Lorekeeper Kildrath. No exact spot on the wiki. Lorekeeper Kildrath is a night elf found in the Athenaeum in Dire Maul.|
T The Arcanist's Cookbook|QID|7500|Z|234; Dire Maul|C|Mage|LVL|54|N|To Lorekeeper Kildrath. No exact spot on the wiki. Lorekeeper Kildrath is a night elf found in the Athenaeum in Dire Maul.|
T The Light and How To Swing It|QID|7501|Z|234; Dire Maul|C|Paladin|LVL|54|N|To Lorekeeper Mykos. No exact spot on the wiki. Lorekeeper Mykos is a night elf located in the Athenaeum in Dire Maul.|
T Harnessing Shadows|QID|7502|Z|234; Dire Maul|C|Warlock|LVL|54|N|To Lorekeeper Mykos. No exact spot on the wiki. Lorekeeper Mykos is a night elf located in the Athenaeum in Dire Maul.|
T The Greatest Race of Hunters|QID|7503|Z|234; Dire Maul|C|Hunter|LVL|54|N|To Lorekeeper Mykos. No exact spot on the wiki. Lorekeeper Mykos is a night elf located in the Athenaeum in Dire Maul.|
T Holy Bologna: What the Light Won't Tell You|QID|7504|Z|234; Dire Maul|C|Priest|LVL|54|N|To Lorekeeper Javon. No exact spot on the wiki. Lorekeeper Javon is a night elf located in the Athenaeum in Dire Maul.|
T Frost Shock and You|QID|7505|Z|234; Dire Maul|C|Shaman|LVL|54|N|To Lorekeeper Javon. No exact spot on the wiki. Lorekeeper Javon is a night elf located in the Athenaeum in Dire Maul.|
T The Emerald Dream...|QID|7506|Z|234; Dire Maul|C|Druid|LVL|54|N|To Lorekeeper Javon. No exact spot on the wiki. Lorekeeper Javon is a night elf located in the Athenaeum in Dire Maul.|
T Nostro's Compendium|QID|7507|Z|234; Dire Maul|LVL|60|N|To Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings.|
C The Prison's Bindings|QID|7581|QO|1|L|18603 15|Z|234; Dire Maul|C|Warlock|LVL|60|N|Satyr Blood (15). Inside Dire Maul.|
C Unfinished Gordok Business|QID|7703|QO|1|Z|234; Dire Maul|LVL|56|N|Gauntlet of Gordok Might. Inside Dire Maul.|
A The Treasure of the Shen'dralar|QID|7877|PRE|7461|M|58.9,41.9|Z|1444; Feralas|LVL|56|N|From Shen'dralar Ancient. (location: Blizzard map data for Dire Maul; Shen'dralar Ancient's own page has no point)|
T Anthion's Old Friend|QID|8948|Z|234; Dire Maul|LVL|58|N|To Falrin Treeshaper. Inside Dire Maul.|
A Falrin's Vendetta|QID|8949|PRE|8948|Z|234; Dire Maul|LVL|58|N|From Falrin Treeshaper. Inside Dire Maul.|
C Falrin's Vendetta|QID|8949|QO|1|L|21982 25|Z|234; Dire Maul|LVL|58|N|Ogre Warbeads (25). Inside Dire Maul.|
T Falrin's Vendetta|QID|8949|Z|234; Dire Maul|LVL|58|N|To Falrin Treeshaper. No exact spot on the wiki. Collect 25 Ogre Warbeads from Ogres inside Dire Maul or Blackrock Spire and return to Falrin Treeshaper inside the Athenaeum in Dire Maul.|
A The Instigator's Enchantment|QID|8950|PRE|8949|Z|234; Dire Maul|LVL|58|N|From Falrin Treeshaper. Inside Dire Maul.|
C The Instigator's Enchantment|QID|8950|QO|1|M|58.9,41.9|Z|1444; Feralas|LVL|58|N|Jeering Spectre's Essence (location: Blizzard map data for Dire Maul; Eldreth Phantasm's own page has no point)|
C The Instigator's Enchantment|QID|8950|QO|2|L|20520 4|M|31.8,31.8|Z|1423; Eastern Plaguelands|LVL|58|N|Dark Rune (4) (location: the wiki's Plaguewood page; Dark Summoner (Eastern Plaguelands)'s own page has no point)|
C The Instigator's Enchantment|QID|8950|QO|3|L|14344 8|Z|234; Dire Maul|LVL|58|N|Large Brilliant Shard (8). Inside Dire Maul.|
T The Instigator's Enchantment|QID|8950|Z|234; Dire Maul|LVL|58|N|To Falrin Treeshaper. No exact spot on the wiki. Bring the following to Falrin Treeshaper inside Dire Maul: 1 Jeering Spectre's Essence, 4 Dark Runes and 8 Large Brilliant Shards.|
C The Left Piece of Lord Valthalak's Amulet|QID|8967|QO|1|T|Isalien|U|22050|Z|234; Dire Maul|LVL|58|N|Isalien slain. Inside Dire Maul.|
C The Left Piece of Lord Valthalak's Amulet|QID|8967|QO|2|M|27.0,8.0|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
C Savage Flora|QID|9136|QO|1|L|22529 30|Z|234; Dire Maul|LVL|55|N|Savage Frond#Classic (30). Inside Dire Maul.|
T Feathermoon Stronghold|QID|7494|Z|234; Dire Maul|FACTION|Alliance|LVL|54|N|To Latronicus Moonspear. No exact spot on the wiki. The wiki lists Latronicus Moonspear at Feralas.|
T Pusillin and the Elder Azj'Tordin|QID|7441|M|76.0,37.0|Z|1444; Feralas|LVL|54|N|To Azj'Tordin. (location: wiki revision 2919265)|
T Elven Legends|QID|7482|M|31.0,44.0|Z|1444; Feralas|FACTION|Alliance|LVL|54|N|To Scholar Runethorn. (location: the wiki's Feathermoon Stronghold (Classic) page; Scholar Runethorn's own page has no point)|
T The Prison's Bindings|QID|7581|M|34.0,50.0|Z|1419; Blasted Lands|C|Warlock|LVL|60|N|To Daio the Decrepit.|
T Unfinished Gordok Business|QID|7703|Z|234; Dire Maul|LVL|56|N|To Captain Kromcrush. No exact spot on the wiki. Captain Kromcrush is an ogre mini-boss found in the Gordok Commons of Dire Maul.|
T The Left Piece of Lord Valthalak's Amulet|QID|8967|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
T Savage Flora|QID|9136|M|81.2,59.0|Z|1423; Eastern Plaguelands|LVL|55|N|To Rayne.|
T The Treasure of the Shen'dralar|QID|7877|Z|234; Dire Maul|LVL|56|N|To Treasure of the Shen'dralar. No exact spot on the wiki. The Treasure of the Shen'dralar is located in the Athenaeum (library) of Dire Maul west.|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8985|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8985|QO|1|M|59.9,52.8|Z|1452; Winterspring|LVL|58|FACTION|Alliance|N|Starbreeze Village Relic|
T More Components of Importance|QID|8985|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Lethtendris's Web|QID|7488|PRE|7494|Z|234; Dire Maul|FACTION|Alliance|LVL|54|N|From Latronicus Moonspear. No exact spot on the wiki. The wiki lists Latronicus Moonspear at Feralas.|
A The Forging of Quel'Serrar|QID|7508|PRE|7507|U|18513|Z|234; Dire Maul|LVL|60|N|Starts from the item A Dull and Flat Elven Blade. (zone only: the wiki's A Dull and Flat Elven Blade page names where it drops, with no point)|
A The Right Piece of Lord Valthalak's Amulet|QID|8990|PRE|8985|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Dire Maul again|M|62.0,33.3|Z|1444; Feralas|N|The entrance to Dire Maul (High Wilderness, Feralas). (location: Blizzard Map table, where a ghost returns to the instance)|
C Lethtendris's Web|QID|7488|QO|1|Z|234; Dire Maul|FACTION|Alliance|LVL|54|N|Lethtendris' Web. Inside Dire Maul.|
T The Forging of Quel'Serrar|QID|7508|Z|234; Dire Maul|LVL|60|N|To Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings.|
A The Forging of Quel'Serrar|QID|7509|PRE|7508|Z|234; Dire Maul|LVL|60|N|From Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings.|
C The Forging of Quel'Serrar|QID|7509|QO|1|U|18489|Z|234; Dire Maul|LVL|60|N|Treated Ancient Blade. No exact spot on the wiki. Comes from Onyxia. The wiki lists Onyxia at Onyxia's Lair, Dustwallow Marsh.|
T The Forging of Quel'Serrar|QID|7509|Z|234; Dire Maul|LVL|60|N|To Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings.|
C The Right Piece of Lord Valthalak's Amulet|QID|8990|QO|1|T|Isalien|U|22050|Z|234; Dire Maul|LVL|58|FACTION|Alliance|N|Isalien slain. Inside Dire Maul.|
C The Right Piece of Lord Valthalak's Amulet|QID|8990|QO|2|Z|234; Dire Maul|LVL|58|FACTION|Alliance|N|Lord Valthalak's Amulet. Inside Dire Maul.|
T Lethtendris's Web|QID|7488|Z|234; Dire Maul|FACTION|Alliance|LVL|54|N|To Latronicus Moonspear. No exact spot on the wiki. The wiki lists Latronicus Moonspear at Feralas.|
T The Right Piece of Lord Valthalak's Amulet|QID|8990|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|FACTION|Alliance|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|FACTION|Alliance|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Challenge|QID|9015|PRE|8950|Z|242; Blackrock Depths|LVL|58|FACTION|Alliance|N|From Falrin Treeshaper. No coordinates on the wiki; the quest is in Blackrock Depths.|
C The Challenge|QID|9015|QO|1|U|21986|Z|242; Blackrock Depths|LVL|58|FACTION|Alliance|N|Theldren's Team Defeated No coordinates on the wiki; the quest is in Blackrock Depths.|
C The Challenge|QID|9015|QO|2|Z|242; Blackrock Depths|LVL|58|FACTION|Alliance|N|Top Piece of Lord Valthalak's Amulet No coordinates on the wiki; the quest is in Blackrock Depths.|
T The Challenge|QID|9015|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|FACTION|Alliance|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
]==] })
R({ id="dungeon:tbc:dire-maul:Horde", name="Dire Maul (Horde)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1444, faction="Horde", minlevel=54, maxlevel=61, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Camp Mojache|QID|7492|M|48.2,66.1|Z|1454; Orgrimmar|FACTION|Horde|LVL|54|N|From Warcaller Gorlach. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 10880)|
T Camp Mojache|QID|7492|M|76.2,43.8|Z|1444; Feralas|FACTION|Horde|LVL|54|N|To Talo Thornhoof. No exact spot on the wiki. Speak with Talo Thornhoof at Camp Mojache in Feralas. (location: cmangos/tbc-db spawn of npc 7776)|
A An Earnest Proposition|QID|8913|M|34.8,38.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar.|
C An Earnest Proposition|QID|8913|QO|1|L|22381 15|M|38.4,55.6|Z|1451; Silithus|FACTION|Horde|LVL|58|N|Silithus Venom Sample (15) No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 11736, drops item 22381)|
C An Earnest Proposition|QID|8913|QO|2|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Dungeon Set 1 Bracers No coordinates on the wiki; the quest is in Orgrimmar.|
C An Earnest Proposition|QID|8913|QO|3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Required money: 20 No coordinates on the wiki; the quest is in Orgrimmar.|
T An Earnest Proposition|QID|8913|M|34.8,38.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar.|
A A Supernatural Device|QID|8923|PRE|8913;8914;8915;8916;8917;8918;8919;8920;10493|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
T A Supernatural Device|QID|8923|M|51.0,27.0|Z|1446; Tanaris|FACTION|Horde|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A The Ectoplasmic Distiller|QID|8921|PRE|8922;8923|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C The Ectoplasmic Distiller|QID|8921|QO|1|Z|1446; Tanaris|LVL|58|N|Delicate Arcanite Converter No coordinates on the wiki; the quest is in Tanaris.|
C The Ectoplasmic Distiller|QID|8921|QO|2|L|16203 4|Z|1446; Tanaris|LVL|58|N|Greater Eternal Essence (4) No coordinates on the wiki; the quest is in Tanaris.|
C The Ectoplasmic Distiller|QID|8921|QO|3|L|13423 10|M|49.0,47.0;38.0,72.3|Z|1941; Eversong Woods|LVL|58|N|Stonescale Oil (10)|
C The Ectoplasmic Distiller|QID|8921|QO|4|L|22338 25|M|60.1,40.4|Z|1428; Burning Steppes|LVL|58|N|Volcanic Ash (25). No exact spot on the wiki. Volcanic Ash can be found in the Burning Steppes, mostly between Blackrock Mountain and Flame Crest. (location: community quest database spawn of object 181098, drops item 22338)|
C The Ectoplasmic Distiller|QID|8921|QO|5|Z|1446; Tanaris|LVL|58|N|Required money: 40 No coordinates on the wiki; the quest is in Tanaris.|
T The Ectoplasmic Distiller|QID|8921|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A Hunting for Ectoplasm|QID|8924|PRE|8921|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C Hunting for Ectoplasm|QID|8924|QO|1|L|21937 12|U|21946|M|51.4,37.3|Z|1451; Silithus|LVL|58|N|Scorched Ectoplasm (12)|
C Hunting for Ectoplasm|QID|8924|QO|2|L|21936 12|M|53.1,43.4|Z|1452; Winterspring|LVL|58|N|Frozen Ectoplasm (12) (location: Blizzard map data for Lake Kel'Theril; Anguished Highborne's own page has no point)|
C Hunting for Ectoplasm|QID|8924|QO|3|L|21935 12|M|86.0,39.1|Z|1423; Eastern Plaguelands|LVL|58|N|Stable Ectoplasm (12) (location: the wiki's Noxious Glade page; Death Singer's own page has no point)|
T Hunting for Ectoplasm|QID|8924|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A A Portable Power Source|QID|8925|PRE|8924|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C A Portable Power Source|QID|8925|QO|1|M|35.7,56.2|Z|1428; Burning Steppes|LVL|58|N|Magma Core (Classic)|
T A Portable Power Source|QID|8925|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A A Shifty Merchant|QID|8928|PRE|8925|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C A Shifty Merchant|QID|8928|QO|1|Z|1452; Winterspring|LVL|58|N|Fel Elemental Rod. No exact spot on the wiki. Search for an imp inside a cave at the entrance of Darkwhisper Gorge in southern Winterspring, purchase a Fel Elemental Rod and return to Mux Manascrambler in Gadgetzan.|
T A Shifty Merchant|QID|8928|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A Return to Mokvar|QID|8978|PRE|8928|M|51.0,27.0|Z|1446; Tanaris|FACTION|Horde|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
T Return to Mokvar|QID|8978|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
A Just Compensation|QID|8927|PRE|8978|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
T Just Compensation|QID|8927|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
A In Search of Anthion|QID|8930|PRE|8927|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
C In Search of Anthion|QID|8930|FACTION|Horde|LVL|58|N|Use the Extra-Dimensional Ghost Revealer at the entrance to Stratholme and speak with the ghost of Anthion Harmon.|
T In Search of Anthion|QID|8930|M|30.9,17.1|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A Dead Man's Plea|QID|8945|PRE|8929;8930|Z|317; Stratholme|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands.|
C Dead Man's Plea|QID|8945|QO|1|Z|317; Stratholme|LVL|58|N|Ysida Freed No coordinates on the wiki; the quest is in Stratholme.|
T Dead Man's Plea|QID|8945|Z|317; Stratholme|LVL|58|N|To Ysida Harmon. No coordinates on the wiki; the quest is in Stratholme.|
A Proof of Life|QID|8946|PRE|8945|Z|1423; Eastern Plaguelands|LVL|58|N|From Ysida Harmon. No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Proof of Life|QID|8946|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A Anthion's Strange Request|QID|8947|PRE|8946|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
C Anthion's Strange Request|QID|8947|QO|1|L|11371 3|Z|242; Blackrock Depths|LVL|58|N|Dark Iron Bar (3) No coordinates on the wiki; the quest is in Blackrock Depths.|
C Anthion's Strange Request|QID|8947|QO|2|L|12810 20|Z|1423; Eastern Plaguelands|LVL|58|N|Enchanted Leather (20) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Anthion's Strange Request|QID|8947|QO|3|L|14342 3|M|56.0,37.2|Z|1452; Winterspring|LVL|58|N|Mooncloth (3)|
C Anthion's Strange Request|QID|8947|QO|4|L|15407 4|Z|1423; Eastern Plaguelands|LVL|58|N|Cured Rugged Hide (4) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Anthion's Strange Request|QID|8947|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A Anthion's Parting Words|QID|9016|M|30.9,17.1|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
T Anthion's Parting Words|QID|9016|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
A Bodley's Unfortunate Fate|QID|9032|PRE|9016;9017;9018;9019;9020;9021;9022;9023;10497|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
T Bodley's Unfortunate Fate|QID|9032|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Horde|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|242; Blackrock Depths|LVL|58|N|Incendicite of Incendius No coordinates on the wiki; the quest is in Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|Z|250; Blackrock Spire|LVL|58|N|Ember of Emberseer No coordinates on the wiki; the quest is in Blackrock Spire.|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8963|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8963|QO|1|M|59.9,52.8|Z|1452; Winterspring|LVL|58|N|Starbreeze Village Relic|
T Components of Importance|QID|8963|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Lethtendris's Web|QID|7489|PRE|7492|Z|234; Dire Maul|FACTION|Horde|LVL|54|N|From Talo Thornhoof. No coordinates on the wiki; the quest is in Dire Maul.|
A Pusillin and the Elder Azj'Tordin|QID|7441|M|76.0,37.0|Z|1444; Feralas|LVL|54|N|From Azj'Tordin. (location: wiki revision 2919265)|
A The Madness Within|QID|7461|M|58.9,41.9|Z|1444; Feralas|LVL|56|N|From Shen'dralar Ancient. (location: Blizzard map data for Dire Maul; Shen'dralar Ancient's own page has no point)|
A Elven Legends|QID|7481|M|74.4,44.0|Z|1444; Feralas|FACTION|Horde|LVL|54|N|From Sage Korolusk. (location: the wiki's Camp Mojache page; Sage Korolusk's own page has no point) (location: server spawn data and community quest database agree)|
A Garona: A Study on Stealth and Treachery|QID|7498|U|18356|Z|234; Dire Maul|C|Rogue|LVL|54|N|Starts from the item Garona: A Study on Stealth and Treachery. No coordinates on the wiki; the quest is in Dire Maul.|
A Codex of Defense|QID|7499|U|18357|Z|234; Dire Maul|C|Warrior|LVL|54|N|Starts from the item Codex of Defense. (zone only: the wiki's Codex of Defense page names where it drops, with no point)|
A The Arcanist's Cookbook|QID|7500|U|18358|Z|234; Dire Maul|C|Mage|LVL|54|N|Starts from the item The Arcanist's Cookbook. (zone only: the wiki's The Arcanist's Cookbook page names where it drops, with no point)|
A The Light and How To Swing It|QID|7501|U|18359|Z|234; Dire Maul|C|Paladin|LVL|54|N|Starts from the item The Light and How to Swing It. (zone only: the wiki's The Light and How to Swing It page names where it drops, with no point)|
A Harnessing Shadows|QID|7502|U|18360|Z|234; Dire Maul|C|Warlock|LVL|54|N|Starts from the item Harnessing Shadows. (zone only: the wiki's Harnessing Shadows page names where it drops, with no point)|
A The Greatest Race of Hunters|QID|7503|U|18361|Z|234; Dire Maul|C|Hunter|LVL|54|N|Starts from the item The Greatest Race of Hunters. (zone only: the wiki's The Greatest Race of Hunters page names where it drops, with no point)|
A Holy Bologna: What the Light Won't Tell You|QID|7504|U|18362|Z|234; Dire Maul|C|Priest|LVL|54|N|Starts from the item Holy Bologna: What the Light Won't Tell You. (zone only: the wiki's Holy Bologna: What the Light Won't Tell You page names where it drops, with no point)|
A Frost Shock and You|QID|7505|U|18363|Z|234; Dire Maul|C|Shaman|LVL|54|N|Starts from the item Frost Shock and You. (zone only: the wiki's Frost Shock and You page names where it drops, with no point)|
A The Emerald Dream...|QID|7506|U|18364|Z|234; Dire Maul|C|Druid|LVL|54|N|Starts from the item The Emerald Dream. (zone only: the wiki's The Emerald Dream page names where it drops, with no point)|
A Nostro's Compendium|QID|7507|U|18401|Z|234; Dire Maul|LVL|60|N|Starts from the item Nostro's Compendium of Dragon Slaying. (zone only: the wiki's Nostro's Compendium of Dragon Slaying page names where it drops, with no point)|
A The Prison's Bindings|QID|7581|M|34.0,50.0|Z|1419; Blasted Lands|C|Warlock|LVL|60|N|From Daio the Decrepit.|
A Unfinished Gordok Business|QID|7703|Z|234; Dire Maul|LVL|56|N|From Captain Kromcrush. No exact spot on the wiki. Captain Kromcrush is an ogre mini-boss found in the Gordok Commons of Dire Maul.|
A Anthion's Old Friend|QID|8948|PRE|8947|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A The Left Piece of Lord Valthalak's Amulet|QID|8967|PRE|8963|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Savage Flora|QID|9136|M|81.2,59.0|Z|1423; Eastern Plaguelands|LVL|55|N|From Rayne.|
D Enter Dire Maul|M|62.0,33.3|Z|1444; Feralas|N|The entrance to Dire Maul (High Wilderness, Feralas). (location: Blizzard Map table, where a ghost returns to the instance)|
A Free Knot!|QID|5525|Z|234; Dire Maul|N|From Knot Thimblejack. No exact spot on the wiki. Knot Thimblejack is a goblin quest giver located in the Halls of Destruction in Dire Maul North, where he is being held by the Gordok ogres.|
C Free Knot!|QID|5525|QO|1|Z|234; Dire Maul|N|Gordok Shackle Key. Inside Dire Maul.|
T Free Knot!|QID|5525|Z|234; Dire Maul|N|To Knot Thimblejack. No exact spot on the wiki. Knot Thimblejack is a goblin quest giver located in the Halls of Destruction in Dire Maul North, where he is being held by the Gordok ogres.|
C Lethtendris's Web|QID|7489|QO|1|Z|234; Dire Maul|FACTION|Horde|LVL|54|N|Lethtendris' Web. Inside Dire Maul.|
C Pusillin and the Elder Azj'Tordin|QID|7441|QO|1|Z|234; Dire Maul|LVL|54|N|Book of Incantations. No exact spot on the wiki. Comes from Pusillin. The wiki lists Pusillin at Dire Maul East.|
A The Gordok Ogre Suit|QID|5518|Z|234; Dire Maul|LVL|56|N|From Knot Thimblejack. No exact spot on the wiki. Knot Thimblejack is a goblin quest giver located in the Halls of Destruction in Dire Maul North, where he is being held by the Gordok ogres.|
C The Gordok Ogre Suit|QID|5518|QO|1|Z|234; Dire Maul|LVL|56|N|Bolt of Runecloth x4. No exact spot on the wiki. He is currently chained inside the Gordok wing of Dire Maul.|
C The Gordok Ogre Suit|QID|5518|QO|2|Z|234; Dire Maul|LVL|56|N|Rugged Leather x8. No exact spot on the wiki. He is currently chained inside the Gordok wing of Dire Maul.|
C The Gordok Ogre Suit|QID|5518|QO|3|Z|234; Dire Maul|LVL|56|N|Rune Thread x2. No exact spot on the wiki. He is currently chained inside the Gordok wing of Dire Maul.|
C The Gordok Ogre Suit|QID|5518|QO|4|Z|234; Dire Maul|LVL|56|N|Ogre Tannin. No exact spot on the wiki. Comes from Guard Slip'kik. Guard Slip'kik is an ogre mini-boss found in the Gordok Commons of Dire Maul.|
T The Gordok Ogre Suit|QID|5518|Z|234; Dire Maul|LVL|56|N|To Knot Thimblejack. No exact spot on the wiki. Knot Thimblejack is a goblin quest giver located in the Halls of Destruction in Dire Maul North, where he is being held by the Gordok ogres.|
C The Madness Within|QID|7461|QO|1|T|Prince Tortheldrin|Z|234; Dire Maul|LVL|56|N|Prince Tortheldrin slain. No exact spot on the wiki. Prince Tortheldrin is an elite night elf found in the Capital Gardens of Dire Maul.|
C The Madness Within|QID|7461|QO|2|T|Immol'thar|Z|234; Dire Maul|LVL|56|N|Immol'thar slain. No exact spot on the wiki. Immol'thar is an elite void terror found in the Capital Gardens of Dire Maul.|
T The Madness Within|QID|7461|M|58.9,41.9|Z|1444; Feralas|LVL|56|N|To Shen'dralar Ancient. (location: Blizzard map data for Dire Maul; Shen'dralar Ancient's own page has no point)|
A Arcane Refreshment|QID|7463|Z|234; Dire Maul|C|Mage|LVL|60|N|From Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings.|
C Arcane Refreshment|QID|7463|QO|1|Z|234; Dire Maul|C|Mage|LVL|60|N|Hydrospawn Essence. No exact spot on the wiki. Lorekeeper Lydros is located in the The Athenaeum in Dire Maul, more commonly known as the "library" in Dire Maul north. Hydrospawn is a boss located in Dire Maul East.|
T Arcane Refreshment|QID|7463|Z|234; Dire Maul|C|Mage|LVL|60|N|To Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings.|
C Elven Legends|QID|7481|QO|1|Z|234; Dire Maul|FACTION|Horde|LVL|54|N|Master Telmius Dreamseeker Found. Inside Dire Maul.|
T Garona: A Study on Stealth and Treachery|QID|7498|Z|234; Dire Maul|C|Rogue|LVL|54|N|To Lorekeeper Kildrath. No exact spot on the wiki. Lorekeeper Kildrath is a night elf found in the Athenaeum in Dire Maul.|
T Codex of Defense|QID|7499|Z|234; Dire Maul|C|Warrior|LVL|54|N|To Lorekeeper Kildrath. No exact spot on the wiki. Lorekeeper Kildrath is a night elf found in the Athenaeum in Dire Maul.|
T The Arcanist's Cookbook|QID|7500|Z|234; Dire Maul|C|Mage|LVL|54|N|To Lorekeeper Kildrath. No exact spot on the wiki. Lorekeeper Kildrath is a night elf found in the Athenaeum in Dire Maul.|
T The Light and How To Swing It|QID|7501|Z|234; Dire Maul|C|Paladin|LVL|54|N|To Lorekeeper Mykos. No exact spot on the wiki. Lorekeeper Mykos is a night elf located in the Athenaeum in Dire Maul.|
T Harnessing Shadows|QID|7502|Z|234; Dire Maul|C|Warlock|LVL|54|N|To Lorekeeper Mykos. No exact spot on the wiki. Lorekeeper Mykos is a night elf located in the Athenaeum in Dire Maul.|
T The Greatest Race of Hunters|QID|7503|Z|234; Dire Maul|C|Hunter|LVL|54|N|To Lorekeeper Mykos. No exact spot on the wiki. Lorekeeper Mykos is a night elf located in the Athenaeum in Dire Maul.|
T Holy Bologna: What the Light Won't Tell You|QID|7504|Z|234; Dire Maul|C|Priest|LVL|54|N|To Lorekeeper Javon. No exact spot on the wiki. Lorekeeper Javon is a night elf located in the Athenaeum in Dire Maul.|
T Frost Shock and You|QID|7505|Z|234; Dire Maul|C|Shaman|LVL|54|N|To Lorekeeper Javon. No exact spot on the wiki. Lorekeeper Javon is a night elf located in the Athenaeum in Dire Maul.|
T The Emerald Dream...|QID|7506|Z|234; Dire Maul|C|Druid|LVL|54|N|To Lorekeeper Javon. No exact spot on the wiki. Lorekeeper Javon is a night elf located in the Athenaeum in Dire Maul.|
T Nostro's Compendium|QID|7507|Z|234; Dire Maul|LVL|60|N|To Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings.|
C The Prison's Bindings|QID|7581|QO|1|L|18603 15|Z|234; Dire Maul|C|Warlock|LVL|60|N|Satyr Blood (15). Inside Dire Maul.|
C Unfinished Gordok Business|QID|7703|QO|1|Z|234; Dire Maul|LVL|56|N|Gauntlet of Gordok Might. Inside Dire Maul.|
A The Treasure of the Shen'dralar|QID|7877|PRE|7461|M|58.9,41.9|Z|1444; Feralas|LVL|56|N|From Shen'dralar Ancient. (location: Blizzard map data for Dire Maul; Shen'dralar Ancient's own page has no point)|
T Anthion's Old Friend|QID|8948|Z|234; Dire Maul|LVL|58|N|To Falrin Treeshaper. Inside Dire Maul.|
A Falrin's Vendetta|QID|8949|PRE|8948|Z|234; Dire Maul|LVL|58|N|From Falrin Treeshaper. Inside Dire Maul.|
C Falrin's Vendetta|QID|8949|QO|1|L|21982 25|Z|234; Dire Maul|LVL|58|N|Ogre Warbeads (25). Inside Dire Maul.|
T Falrin's Vendetta|QID|8949|Z|234; Dire Maul|LVL|58|N|To Falrin Treeshaper. No exact spot on the wiki. Collect 25 Ogre Warbeads from Ogres inside Dire Maul or Blackrock Spire and return to Falrin Treeshaper inside the Athenaeum in Dire Maul.|
A The Instigator's Enchantment|QID|8950|PRE|8949|Z|234; Dire Maul|LVL|58|N|From Falrin Treeshaper. Inside Dire Maul.|
C The Instigator's Enchantment|QID|8950|QO|1|M|58.9,41.9|Z|1444; Feralas|LVL|58|N|Jeering Spectre's Essence (location: Blizzard map data for Dire Maul; Eldreth Phantasm's own page has no point)|
C The Instigator's Enchantment|QID|8950|QO|2|L|20520 4|M|31.8,31.8|Z|1423; Eastern Plaguelands|LVL|58|N|Dark Rune (4) (location: the wiki's Plaguewood page; Dark Summoner (Eastern Plaguelands)'s own page has no point)|
C The Instigator's Enchantment|QID|8950|QO|3|L|14344 8|Z|234; Dire Maul|LVL|58|N|Large Brilliant Shard (8). Inside Dire Maul.|
T The Instigator's Enchantment|QID|8950|Z|234; Dire Maul|LVL|58|N|To Falrin Treeshaper. No exact spot on the wiki. Bring the following to Falrin Treeshaper inside Dire Maul: 1 Jeering Spectre's Essence, 4 Dark Runes and 8 Large Brilliant Shards.|
C The Left Piece of Lord Valthalak's Amulet|QID|8967|QO|1|T|Isalien|U|22050|Z|234; Dire Maul|LVL|58|N|Isalien slain. Inside Dire Maul.|
C The Left Piece of Lord Valthalak's Amulet|QID|8967|QO|2|M|27.0,8.0|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
C Savage Flora|QID|9136|QO|1|L|22529 30|Z|234; Dire Maul|LVL|55|N|Savage Frond#Classic (30). Inside Dire Maul.|
T Lethtendris's Web|QID|7489|Z|234; Dire Maul|FACTION|Horde|LVL|54|N|To Talo Thornhoof. No exact spot on the wiki. Bring Lethtendris's Web to Talo Thornhoof at Camp Mojache in Feralas.|
T Pusillin and the Elder Azj'Tordin|QID|7441|M|76.0,37.0|Z|1444; Feralas|LVL|54|N|To Azj'Tordin. (location: wiki revision 2919265)|
T Elven Legends|QID|7481|M|74.4,44.0|Z|1444; Feralas|FACTION|Horde|LVL|54|N|To Sage Korolusk. (location: the wiki's Camp Mojache page; Sage Korolusk's own page has no point) (location: server spawn data and community quest database agree)|
T The Prison's Bindings|QID|7581|M|34.0,50.0|Z|1419; Blasted Lands|C|Warlock|LVL|60|N|To Daio the Decrepit.|
T Unfinished Gordok Business|QID|7703|Z|234; Dire Maul|LVL|56|N|To Captain Kromcrush. No exact spot on the wiki. Captain Kromcrush is an ogre mini-boss found in the Gordok Commons of Dire Maul.|
T The Left Piece of Lord Valthalak's Amulet|QID|8967|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
T Savage Flora|QID|9136|M|81.2,59.0|Z|1423; Eastern Plaguelands|LVL|55|N|To Rayne.|
T The Treasure of the Shen'dralar|QID|7877|Z|234; Dire Maul|LVL|56|N|To Treasure of the Shen'dralar. No exact spot on the wiki. The Treasure of the Shen'dralar is located in the Athenaeum (library) of Dire Maul west.|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8985|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8985|QO|1|M|59.9,52.8|Z|1452; Winterspring|LVL|58|FACTION|Horde|N|Starbreeze Village Relic|
T More Components of Importance|QID|8985|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Forging of Quel'Serrar|QID|7508|PRE|7507|U|18513|Z|234; Dire Maul|LVL|60|N|Starts from the item A Dull and Flat Elven Blade. (zone only: the wiki's A Dull and Flat Elven Blade page names where it drops, with no point)|
A The Right Piece of Lord Valthalak's Amulet|QID|8990|PRE|8985|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Dire Maul again|M|62.0,33.3|Z|1444; Feralas|N|The entrance to Dire Maul (High Wilderness, Feralas). (location: Blizzard Map table, where a ghost returns to the instance)|
T The Forging of Quel'Serrar|QID|7508|Z|234; Dire Maul|LVL|60|N|To Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings.|
A The Forging of Quel'Serrar|QID|7509|PRE|7508|Z|234; Dire Maul|LVL|60|N|From Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings.|
C The Forging of Quel'Serrar|QID|7509|QO|1|U|18489|Z|234; Dire Maul|LVL|60|N|Treated Ancient Blade. No exact spot on the wiki. Comes from Onyxia. The wiki lists Onyxia at Onyxia's Lair, Dustwallow Marsh.|
T The Forging of Quel'Serrar|QID|7509|Z|234; Dire Maul|LVL|60|N|To Lorekeeper Lydros. No exact spot on the wiki. Lorekeeper Lydros is a night elf found in the Athenaeum of Dire Maul West, which can be accessed from the West or North wings.|
C The Right Piece of Lord Valthalak's Amulet|QID|8990|QO|1|T|Isalien|U|22050|Z|234; Dire Maul|LVL|58|FACTION|Horde|N|Isalien slain. Inside Dire Maul.|
C The Right Piece of Lord Valthalak's Amulet|QID|8990|QO|2|Z|234; Dire Maul|LVL|58|FACTION|Horde|N|Lord Valthalak's Amulet. Inside Dire Maul.|
T The Right Piece of Lord Valthalak's Amulet|QID|8990|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|FACTION|Horde|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|FACTION|Horde|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Challenge|QID|9015|PRE|8950|Z|242; Blackrock Depths|LVL|58|FACTION|Horde|N|From Falrin Treeshaper. No coordinates on the wiki; the quest is in Blackrock Depths.|
C The Challenge|QID|9015|QO|1|U|21986|Z|242; Blackrock Depths|LVL|58|FACTION|Horde|N|Theldren's Team Defeated No coordinates on the wiki; the quest is in Blackrock Depths.|
C The Challenge|QID|9015|QO|2|Z|242; Blackrock Depths|LVL|58|FACTION|Horde|N|Top Piece of Lord Valthalak's Amulet No coordinates on the wiki; the quest is in Blackrock Depths.|
T The Challenge|QID|9015|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|FACTION|Horde|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
]==] })
R({ id="dungeon:tbc:scholomance:Alliance", name="Scholomance (Alliance)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1422, faction="Alliance", minlevel=56, maxlevel=61, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A A Call to Arms: The Plaguelands!|QID|5066|M|55.0,47.0|Z|1947; The Exodar|FACTION|Alliance|LVL|50|N|From Herald Moonstalker.|
T A Call to Arms: The Plaguelands!|QID|5066|M|42.7,84.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|To Commander Ashlam Valorfist. No exact spot on the wiki. The wiki lists Commander Ashlam Valorfist at Chillwind Camp, Western Plaguelands. (location: cmangos/tbc-db spawn of npc 10838)|
A Broodling Essence|QID|4726|M|37.0,79.2|Z|242; Blackrock Depths|LVL|50|N|From Tinkee Steamboil.|
C Broodling Essence|QID|4726|QO|1|L|12283 8|U|12284|M|63.8,57.3|Z|1428; Burning Steppes|LVL|50|N|Broodling Essence (8) No coordinates on the wiki; the quest is in Burning Steppes. (location: community quest database spawn of object 175264, drops item 12283)|
T Broodling Essence|QID|4726|M|37.0,79.2|Z|242; Blackrock Depths|LVL|50|N|To Tinkee Steamboil.|
A Clear the Way|QID|5092|PRE|5066;5090;5091;10373|M|42.7,84.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|From Commander Ashlam Valorfist. No exact spot on the wiki. The wiki lists Commander Ashlam Valorfist at Chillwind Camp, Western Plaguelands. (location: cmangos/tbc-db spawn of npc 10838)|
C Clear the Way|QID|5092|QO|1|T|Skeletal Flayer|M|38.6,57.1|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|Skeletal Flayers slain (10). No exact spot on the wiki. Skeletal Flayers are skeletal warriors found in the Sorrow Hill Crypt in the Western Plaguelands during Ambushed!. (location: cmangos/tbc-db spawn of npc 1783)|
C Clear the Way|QID|5092|QO|2|T|Slavering Ghoul|M|49.9,76.7|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|Slavering Ghouls slain (10). No exact spot on the wiki. Kill 10 Skeletal Flayers and 10 Slavering Ghouls in Sorrow Hill. (location: cmangos/tbc-db spawn of npc 1791)|
T Clear the Way|QID|5092|M|42.7,84.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|To Commander Ashlam Valorfist. No exact spot on the wiki. The wiki lists Commander Ashlam Valorfist at Chillwind Camp, Western Plaguelands. (location: cmangos/tbc-db spawn of npc 10838)|
A Felnok Steelspring|QID|4808|PRE|4726|M|37.0,79.2|Z|242; Blackrock Depths|LVL|50|N|From Tinkee Steamboil.|
T Felnok Steelspring|QID|4808|M|62.0,39.0|Z|1452; Winterspring|LVL|50|N|To Felnok Steelspring. (location: wiki revision 3266493)|
A Return to Tinkee|QID|4810|PRE|4808|M|62.0,39.0|Z|1452; Winterspring|LVL|52|N|From Felnok Steelspring. (location: wiki revision 3266493)|
T Return to Tinkee|QID|4810|M|37.0,79.2|Z|242; Blackrock Depths|LVL|52|N|To Tinkee Steamboil.|
A All Along the Watchtowers|QID|5097|PRE|5092|M|42.7,84.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|From Commander Ashlam Valorfist. No exact spot on the wiki. The wiki lists Commander Ashlam Valorfist at Chillwind Camp, Western Plaguelands. (location: cmangos/tbc-db spawn of npc 10838)|
C All Along the Watchtowers|QID|5097|QO|1|U|12815|M|40.0,71.6|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|Tower One marked. No exact spot on the wiki. Using the Beacon Torch, mark each tower in Andorhal; you will need to stand in the doorway of the tower to successfully mark it. (location: cmangos/tbc-db spawn of npc 10902)|
C All Along the Watchtowers|QID|5097|QO|2|M|42.3,66.2|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|Tower Two marked. No exact spot on the wiki. Using the Beacon Torch, mark each tower in Andorhal; you will need to stand in the doorway of the tower to successfully mark it. (location: cmangos/tbc-db spawn of npc 10903)|
C All Along the Watchtowers|QID|5097|QO|3|M|44.3,63.3|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|Tower Three marked. No exact spot on the wiki. Using the Beacon Torch, mark each tower in Andorhal; you will need to stand in the doorway of the tower to successfully mark it. (location: cmangos/tbc-db spawn of npc 10904)|
C All Along the Watchtowers|QID|5097|QO|4|M|46.6,71.1|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|Tower Four marked. No exact spot on the wiki. Using the Beacon Torch, mark each tower in Andorhal; you will need to stand in the doorway of the tower to successfully mark it. (location: cmangos/tbc-db spawn of npc 10905)|
T All Along the Watchtowers|QID|5097|M|42.7,84.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|50|N|To Commander Ashlam Valorfist. No exact spot on the wiki. The wiki lists Commander Ashlam Valorfist at Chillwind Camp, Western Plaguelands. (location: cmangos/tbc-db spawn of npc 10838)|
A Scholomance|QID|5533|PRE|5097|M|42.7,84.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|From Commander Ashlam Valorfist. No exact spot on the wiki. The wiki lists Commander Ashlam Valorfist at Chillwind Camp, Western Plaguelands. (location: cmangos/tbc-db spawn of npc 10838)|
T Scholomance|QID|5533|M|42.7,83.8|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|To Alchemist Arbington. No exact spot on the wiki. Alchemist Arbington is a human quest giver located at Chillwind Camp in the Western Plaguelands. (location: cmangos/tbc-db spawn of npc 11056)|
A Skeletal Fragments|QID|5537|PRE|5533|M|42.7,83.8|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|From Alchemist Arbington. No exact spot on the wiki. Alchemist Arbington is a human quest giver located at Chillwind Camp in the Western Plaguelands. (location: cmangos/tbc-db spawn of npc 11056)|
C Skeletal Fragments|QID|5537|QO|1|L|14619 15|M|40.1,57.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|Skeletal Fragments (15)|
T Skeletal Fragments|QID|5537|M|42.7,83.8|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|To Alchemist Arbington. No exact spot on the wiki. Alchemist Arbington is a human quest giver located at Chillwind Camp in the Western Plaguelands. (location: cmangos/tbc-db spawn of npc 11056)|
A Mold Rhymes With...|QID|5538|PRE|5537|M|42.7,83.8|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|From Alchemist Arbington. No exact spot on the wiki. Alchemist Arbington is a human quest giver located at Chillwind Camp in the Western Plaguelands. (location: cmangos/tbc-db spawn of npc 11056)|
C Mold Rhymes With...|QID|5538|QO|1|U|14628|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|Required: 15 No coordinates on the wiki; the quest is in Western Plaguelands.|
T Mold Rhymes With...|QID|5538|M|51.5,28.8|Z|1446; Tanaris|FACTION|Alliance|LVL|55|N|To Krinkle Goodsteel.|
A Fire Plume Forged|QID|5801|PRE|5538|M|51.5,28.8|Z|1446; Tanaris|FACTION|Alliance|LVL|55|N|From Krinkle Goodsteel.|
C Fire Plume Forged|QID|5801|QO|1|Z|1446; Tanaris|FACTION|Alliance|LVL|55|N|Unfinished Skeleton Key. No exact spot on the wiki. You must be on the shore of the lava lake that is in front of Blazerunner's cave.|
T Fire Plume Forged|QID|5801|M|42.7,83.8|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|To Alchemist Arbington. No exact spot on the wiki. Alchemist Arbington is a human quest giver located at Chillwind Camp in the Western Plaguelands. (location: cmangos/tbc-db spawn of npc 11056)|
A Tinkee Steamboil|QID|4907|PRE|4810|M|62.0,39.0|Z|1452; Winterspring|LVL|57|N|From Felnok Steelspring. (location: wiki revision 3266493)|
T Tinkee Steamboil|QID|4907|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|To Tinkee Steamboil.|
A Egg Freezing|QID|4734|PRE|4907|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|From Tinkee Steamboil.|
C Egg Freezing|QID|4734|QO|1|U|12286|Z|242; Blackrock Depths|LVL|57|N|Test the Eggscilliscope Prototype. No exact spot on the wiki. Use the Eggscilloscope Prototype on an egg in the Rookery.|
T Egg Freezing|QID|4734|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|To Tinkee Steamboil.|
A Egg Collection|QID|4735|PRE|4734|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|From Tinkee Steamboil.|
C Egg Collection|QID|4735|QO|1|U|12287|Z|242; Blackrock Depths|LVL|57|N|Collected Dragon Egg (8) No coordinates on the wiki; the quest is in Blackrock Depths.|
T Egg Collection|QID|4735|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|To Tinkee Steamboil.|
A Leonid Barthalomew|QID|5522|PRE|4735|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|From Tinkee Steamboil.|
T Leonid Barthalomew|QID|5522|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Araj's Scarab|QID|5803|PRE|5801|M|42.7,83.8|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|From Alchemist Arbington. No exact spot on the wiki. Alchemist Arbington is a human quest giver located at Chillwind Camp in the Western Plaguelands. (location: cmangos/tbc-db spawn of npc 11056)|
C Araj's Scarab|QID|5803|QO|1|M|44.0,69.0|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|Araj's Scarab|
T Araj's Scarab|QID|5803|M|42.7,83.8|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|To Alchemist Arbington. No exact spot on the wiki. Alchemist Arbington is a human quest giver located at Chillwind Camp in the Western Plaguelands. (location: cmangos/tbc-db spawn of npc 11056)|
A The Key to Scholomance|QID|5505|PRE|5803|M|42.7,83.8|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|From Alchemist Arbington. No exact spot on the wiki. Alchemist Arbington is a human quest giver located at Chillwind Camp in the Western Plaguelands. (location: cmangos/tbc-db spawn of npc 11056)|
T The Key to Scholomance|QID|5505|M|42.7,83.8|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|55|N|To Alchemist Arbington. No exact spot on the wiki. Alchemist Arbington is a human quest giver located at Chillwind Camp in the Western Plaguelands. (location: cmangos/tbc-db spawn of npc 11056)|
A Anthion's Parting Words|QID|8951|M|30.9,17.1|Z|1423; Eastern Plaguelands|FACTION|Alliance|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
T Anthion's Parting Words|QID|8951|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|To Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
A Bodley's Unfortunate Fate|QID|8960|PRE|8951;8952;8953;8954;8955;8956;8957;8958;10496|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
T Bodley's Unfortunate Fate|QID|8960|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|242; Blackrock Depths|LVL|58|N|Incendicite of Incendius No coordinates on the wiki; the quest is in Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|Z|250; Blackrock Spire|LVL|58|N|Ember of Emberseer No coordinates on the wiki; the quest is in Blackrock Spire.|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8965|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8965|QO|1|M|0.0,69.4|Z|1424; Hillsbrad Foothills|LVL|58|N|Soul Ashes of the Banished|
T Components of Importance|QID|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Plagued Hatchlings|QID|5529|M|81.5,59.7|Z|1423; Eastern Plaguelands|LVL|55|N|From Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/tbc-db spawn of npc 11035)|
A Barov Family Fortune|QID|5343|M|43.6,83.6|Z|1420; Tirisfal Glades|FACTION|Alliance|LVL|52|N|From Weldon Barov.|
A Doctor Theolen Krastinov, the Butcher|QID|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
A Betina Bigglezink|QID|5531|PRE|5522|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|From Leonid Barthalomew the Revered.|
A The Left Piece of Lord Valthalak's Amulet|QID|8969|PRE|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Scholomance|M|69.1,73.0|Z|1422; Western Plaguelands|N|The entrance to Scholomance (Caer Darrow, Western Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
C Plagued Hatchlings|QID|5529|QO|1|T|Plagued Hatchling|M|36.9,44.5|Z|1422; Western Plaguelands|LVL|55|N|Plagued Hatchling slain (20). No exact spot on the wiki. Plagued Hatchlings are plagued whelps that can be found in the Great Ossuary in Scholomance. (location: cmangos/tbc-db spawn of npc 10678)|
C Barov Family Fortune|QID|5343|QO|1|Z|306; ScholomanceOLD|FACTION|Alliance|LVL|52|N|The Deed to Brill. No exact spot on the wiki. The Deed to Brill is located in the Laboratory room of Scholomance (halfway down and to the right).|
C Barov Family Fortune|QID|5343|QO|2|Z|306; ScholomanceOLD|FACTION|Alliance|LVL|52|N|The Deed to Caer Darrow. No exact spot on the wiki. The Deed to Caer Darrow is located in Scholomance in the Barov Family Vault next to Lord Alexei Barov.|
C Barov Family Fortune|QID|5343|QO|3|Z|306; ScholomanceOLD|FACTION|Alliance|LVL|52|N|The Deed to Southshore. No exact spot on the wiki. The Deed to Southshore is located in The Reliquary room of Scholomance (in the northeast corner on a table).|
C Barov Family Fortune|QID|5343|QO|4|Z|306; ScholomanceOLD|FACTION|Alliance|LVL|52|N|The Deed to Tarren Mill. No exact spot on the wiki. The Deed to Tarren Mill is located in Scholomance in the room immediately following the Chamber of Summoning (on a table at the far right end).|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|1|T|Doctor Theolen Krastinov (Classic)|M|85.2,29.8|Z|1422; Western Plaguelands|LVL|55|N|Doctor Theolen Krastinov slain. No exact spot on the wiki. The wiki lists Doctor Theolen Krastinov at Hall of the Damned, Scholomance. (location: cmangos/tbc-db spawn of npc 11261)|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|2|M|81.1,25.7|Z|1422; Western Plaguelands|LVL|55|N|Remains of Eva Sarkhoff Burned. No exact spot on the wiki. The Remains of Eva Sarkhoff can be found in Scholomance. (location: cmangos/tbc-db spawn of object 176544)|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|3|M|82.5,34.6|Z|1422; Western Plaguelands|LVL|55|N|Remains of Lucien Sarkhoff Burned. No exact spot on the wiki. The Remains of Lucien Sarkhoff can be found in Scholomance. (location: cmangos/tbc-db spawn of object 176545)|
T Doctor Theolen Krastinov, the Butcher|QID|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|To Eva Sarkhoff. (location: wiki revision 3500398)|
A Krastinov's Bag of Horrors|QID|5515|PRE|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
C Krastinov's Bag of Horrors|QID|5515|QO|1|Z|306; ScholomanceOLD|LVL|55|N|Krastinov's Bag of Horrors (quest item). No exact spot on the wiki. Comes from Jandice Barov. Jandice Barov is a human ghost mini-boss found in Scholomance.|
T Krastinov's Bag of Horrors|QID|5515|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|To Eva Sarkhoff. (location: wiki revision 3500398)|
A Kirtonos the Herald|QID|5384|PRE|5515|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
C Kirtonos the Herald|QID|5384|QO|1|T|Kirtonos the Herald (tactics)|U|13523|M|62.9,57.3|Z|1422; Western Plaguelands|LVL|55|N|Kirtonos the Herald slain (location: Blizzard map data for Gahrron's Withering; Kirtonos the Herald's own page has no point)|
C The Left Piece of Lord Valthalak's Amulet|QID|8969|QO|1|T|Kormok|U|22052|Z|306; ScholomanceOLD|LVL|58|N|Kormok slain. No exact spot on the wiki. Kormok is an ogre necromancer boss found in Scholomance.|
C The Left Piece of Lord Valthalak's Amulet|QID|8969|QO|2|M|27.0,8.0|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
T Plagued Hatchlings|QID|5529|M|81.5,59.7|Z|1423; Eastern Plaguelands|LVL|55|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/tbc-db spawn of npc 11035)|
T Barov Family Fortune|QID|5343|M|43.6,83.6|Z|1420; Tirisfal Glades|FACTION|Alliance|LVL|52|N|To Weldon Barov.|
T Betina Bigglezink|QID|5531|M|81.5,59.7|Z|1423; Eastern Plaguelands|LVL|57|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/tbc-db spawn of npc 11035)|
T The Left Piece of Lord Valthalak's Amulet|QID|8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
T Kirtonos the Herald|QID|5384|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|To Eva Sarkhoff. (location: wiki revision 3500398)|
A The Human, Ras Frostwhisper|QID|5461|PRE|5384|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|From Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
C The Human, Ras Frostwhisper|QID|5461|QO|1|Z|1422; Western Plaguelands|LVL|57|N|Keepsake of Remembrance No coordinates on the wiki; the quest is in Western Plaguelands.|
T The Human, Ras Frostwhisper|QID|5461|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|To Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
A The Dying, Ras Frostwhisper|QID|5462|PRE|5461|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|From Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
T The Dying, Ras Frostwhisper|QID|5462|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Menethil's Gift|QID|5463|PRE|5462|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|From Leonid Barthalomew the Revered.|
T Menethil's Gift|QID|5463|Z|317; Stratholme|LVL|57|N|To Menethil's Gift. No coordinates on the wiki; the quest is in Stratholme.|
A Menethil's Gift|QID|5464|PRE|5463|M|38.6,20.4|Z|1423; Eastern Plaguelands|LVL|57|N|From Menethil's Gift. No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: cmangos/tbc-db spawn of object 176631)|
T Menethil's Gift|QID|5464|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Soulbound Keepsake|QID|5465|PRE|5464|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|From Leonid Barthalomew the Revered.|
T Soulbound Keepsake|QID|5465|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|To Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8988|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8988|QO|1|M|0.0,69.4|Z|1424; Hillsbrad Foothills|LVL|58|FACTION|Alliance|N|Soul Ashes of the Banished|
T More Components of Importance|QID|8988|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Lich, Ras Frostwhisper|QID|5466|PRE|5465|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|From Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
A Dawn's Gambit|QID|4771|PRE|5531|M|81.5,59.7|Z|1423; Eastern Plaguelands|LVL|57|N|From Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/tbc-db spawn of npc 11035)|
A The Right Piece of Lord Valthalak's Amulet|QID|8992|PRE|8988|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Scholomance again|M|69.1,73.0|Z|1422; Western Plaguelands|N|The entrance to Scholomance (Caer Darrow, Western Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Lich, Ras Frostwhisper|QID|5466|QO|1|U|13624|Z|306; ScholomanceOLD|LVL|57|N|Human Head of Ras Frostwhisper. No exact spot on the wiki. Comes from Ras Frostwhisper. The wiki lists Ras Frostwhisper at Laboratory, Scholomance.|
C Dawn's Gambit|QID|4771|QO|1|T|Vectus|U|12368|M|48.6,40.7|Z|1422; Western Plaguelands|LVL|57|N|Vectus slain. No exact spot on the wiki. The wiki lists Vectus at Viewing Room, Scholomance. (location: cmangos/tbc-db spawn of npc 10432)|
C Dawn's Gambit|QID|4771|QO|2|M|48.6,40.7|Z|309; ScholomanceOLD|LVL|57|N|Place Dawn's Gambit. No exact spot on the wiki. Place Dawn's Gambit in the Viewing Room of the Scholomance. (location: cmangos/tbc-db spawn of npc 10432)|
C The Right Piece of Lord Valthalak's Amulet|QID|8992|QO|1|T|Kormok|U|22052|Z|306; ScholomanceOLD|LVL|58|FACTION|Alliance|N|Kormok slain. No exact spot on the wiki. Kormok is an ogre necromancer boss found in Scholomance.|
C The Right Piece of Lord Valthalak's Amulet|QID|8992|QO|2|Z|306; ScholomanceOLD|LVL|58|FACTION|Alliance|N|Lord Valthalak's Amulet. Inside Scholomance.|
T The Lich, Ras Frostwhisper|QID|5466|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|To Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
T Dawn's Gambit|QID|4771|M|81.5,59.7|Z|1423; Eastern Plaguelands|LVL|57|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/tbc-db spawn of npc 11035)|
T The Right Piece of Lord Valthalak's Amulet|QID|8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Last Barov|QID|5344|PRE|5343|M|43.6,83.6|Z|1420; Tirisfal Glades|FACTION|Alliance|LVL|58|N|From Weldon Barov.|
C The Last Barov|QID|5344|QO|1|M|83.0,71.6|Z|1420; Tirisfal Glades|FACTION|Alliance|LVL|58|N|Head of Alexi Barov|
C The Last Barov|QID|5344|QO|2|Z|1422; Western Plaguelands|FACTION|Alliance|LVL|58|N|Suggested Players [3] No coordinates on the wiki; the quest is in Western Plaguelands.|
T The Last Barov|QID|5344|M|43.6,83.6|Z|1420; Tirisfal Glades|FACTION|Alliance|LVL|58|N|To Weldon Barov.|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|FACTION|Alliance|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|FACTION|Alliance|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:tbc:scholomance:Horde", name="Scholomance (Horde)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1422, faction="Horde", minlevel=56, maxlevel=61, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A A Call to Arms: The Plaguelands!|QID|5093|M|59.6,65.6|Z|1954; Silvermoon City|FACTION|Horde|LVL|50|N|From Warcaller Gorlach.|
T A Call to Arms: The Plaguelands!|QID|5093|M|83.1,68.9|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|50|N|To High Executor Derrington. No exact spot on the wiki. High Executor Derrington is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/tbc-db spawn of npc 10837)|
A Broodling Essence|QID|4726|M|37.0,79.2|Z|242; Blackrock Depths|LVL|50|N|From Tinkee Steamboil.|
C Broodling Essence|QID|4726|QO|1|L|12283 8|U|12284|M|63.8,57.3|Z|1428; Burning Steppes|LVL|50|N|Broodling Essence (8) No coordinates on the wiki; the quest is in Burning Steppes. (location: community quest database spawn of object 175264, drops item 12283)|
T Broodling Essence|QID|4726|M|37.0,79.2|Z|242; Blackrock Depths|LVL|50|N|To Tinkee Steamboil.|
A Scarlet Diversions|QID|5096|PRE|5093;5094;5095;10374|M|83.1,68.9|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|50|N|From High Executor Derrington. No exact spot on the wiki. High Executor Derrington is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/tbc-db spawn of npc 10837)|
C Scarlet Diversions|QID|5096|QO|1|U|12807|M|40.7,52.0|Z|1422; Western Plaguelands|FACTION|Horde|LVL|50|N|Destroy the command tent and plant the Scourge banner in the camp. No exact spot on the wiki. Once the tent has burned down, you can plant the Scourge Banner in the middle of the camp. (location: community quest database spawn of quest area 5096)|
T Scarlet Diversions|QID|5096|M|83.1,68.9|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|50|N|To High Executor Derrington. No exact spot on the wiki. High Executor Derrington is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/tbc-db spawn of npc 10837)|
A Felnok Steelspring|QID|4808|PRE|4726|M|37.0,79.2|Z|242; Blackrock Depths|LVL|50|N|From Tinkee Steamboil.|
T Felnok Steelspring|QID|4808|M|62.0,39.0|Z|1452; Winterspring|LVL|50|N|To Felnok Steelspring. (location: wiki revision 3266493)|
A Return to Tinkee|QID|4810|PRE|4808|M|62.0,39.0|Z|1452; Winterspring|LVL|52|N|From Felnok Steelspring. (location: wiki revision 3266493)|
T Return to Tinkee|QID|4810|M|37.0,79.2|Z|242; Blackrock Depths|LVL|52|N|To Tinkee Steamboil.|
A All Along the Watchtowers|QID|5098|PRE|5096|M|83.1,68.9|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|50|N|From High Executor Derrington. No exact spot on the wiki. High Executor Derrington is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/tbc-db spawn of npc 10837)|
C All Along the Watchtowers|QID|5098|QO|1|U|12815|M|40.0,71.6|Z|1422; Western Plaguelands|FACTION|Horde|LVL|50|N|Tower One marked. No exact spot on the wiki. Using the Beacon Torch, mark each tower in Andorhal; you will need to stand in the doorway of the tower to successfully mark it. (location: cmangos/tbc-db spawn of npc 10902)|
C All Along the Watchtowers|QID|5098|QO|2|M|42.3,66.2|Z|1422; Western Plaguelands|FACTION|Horde|LVL|50|N|Tower Two marked. No exact spot on the wiki. Using the Beacon Torch, mark each tower in Andorhal; you will need to stand in the doorway of the tower to successfully mark it. (location: cmangos/tbc-db spawn of npc 10903)|
C All Along the Watchtowers|QID|5098|QO|3|M|44.3,63.3|Z|1422; Western Plaguelands|FACTION|Horde|LVL|50|N|Tower Three marked. No exact spot on the wiki. Using the Beacon Torch, mark each tower in Andorhal; you will need to stand in the doorway of the tower to successfully mark it. (location: cmangos/tbc-db spawn of npc 10904)|
C All Along the Watchtowers|QID|5098|QO|4|M|46.6,71.1|Z|1422; Western Plaguelands|FACTION|Horde|LVL|50|N|Tower Four marked. No exact spot on the wiki. Using the Beacon Torch, mark each tower in Andorhal; you will need to stand in the doorway of the tower to successfully mark it. (location: cmangos/tbc-db spawn of npc 10905)|
T All Along the Watchtowers|QID|5098|M|83.1,68.9|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|50|N|To High Executor Derrington. No exact spot on the wiki. High Executor Derrington is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/tbc-db spawn of npc 10837)|
A Scholomance|QID|838|PRE|5098|M|83.1,68.9|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|From High Executor Derrington. No exact spot on the wiki. High Executor Derrington is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/tbc-db spawn of npc 10837)|
T Scholomance|QID|838|M|83.3,69.2|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|To Apothecary Dithers. No exact spot on the wiki. Apothecary Dithers is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/tbc-db spawn of npc 11057)|
A Skeletal Fragments|QID|964|PRE|838|M|83.3,69.2|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|From Apothecary Dithers. No exact spot on the wiki. Apothecary Dithers is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/tbc-db spawn of npc 11057)|
C Skeletal Fragments|QID|964|QO|1|L|14619 15|M|40.1,57.0|Z|1422; Western Plaguelands|FACTION|Horde|LVL|55|N|Skeletal Fragments (15)|
T Skeletal Fragments|QID|964|M|83.3,69.2|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|To Apothecary Dithers. No exact spot on the wiki. Apothecary Dithers is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/tbc-db spawn of npc 11057)|
A Mold Rhymes With...|QID|5514|PRE|964|M|83.3,69.2|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|From Apothecary Dithers. No exact spot on the wiki. Apothecary Dithers is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/tbc-db spawn of npc 11057)|
C Mold Rhymes With...|QID|5514|QO|1|U|14628|Z|1422; Western Plaguelands|FACTION|Horde|LVL|55|N|Required Money: 15 No coordinates on the wiki; the quest is in Western Plaguelands.|
T Mold Rhymes With...|QID|5514|M|51.5,28.8|Z|1446; Tanaris|FACTION|Horde|LVL|55|N|To Krinkle Goodsteel.|
A Fire Plume Forged|QID|5802|PRE|5514|M|51.5,28.8|Z|1446; Tanaris|FACTION|Horde|LVL|55|N|From Krinkle Goodsteel.|
C Fire Plume Forged|QID|5802|QO|1|U|14644|Z|1446; Tanaris|FACTION|Horde|LVL|55|N|Unfinished Skeleton Key. No exact spot on the wiki. You must be on the shore of the lava lake that is in front of Blazerunner's cave.|
T Fire Plume Forged|QID|5802|M|83.3,69.2|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|To Apothecary Dithers. No exact spot on the wiki. Apothecary Dithers is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/tbc-db spawn of npc 11057)|
A Tinkee Steamboil|QID|4907|PRE|4810|M|62.0,39.0|Z|1452; Winterspring|LVL|57|N|From Felnok Steelspring. (location: wiki revision 3266493)|
T Tinkee Steamboil|QID|4907|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|To Tinkee Steamboil.|
A Egg Freezing|QID|4734|PRE|4907|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|From Tinkee Steamboil.|
C Egg Freezing|QID|4734|QO|1|U|12286|Z|242; Blackrock Depths|LVL|57|N|Test the Eggscilliscope Prototype. No exact spot on the wiki. Use the Eggscilloscope Prototype on an egg in the Rookery.|
T Egg Freezing|QID|4734|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|To Tinkee Steamboil.|
A Egg Collection|QID|4735|PRE|4734|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|From Tinkee Steamboil.|
C Egg Collection|QID|4735|QO|1|U|12287|Z|242; Blackrock Depths|LVL|57|N|Collected Dragon Egg (8) No coordinates on the wiki; the quest is in Blackrock Depths.|
T Egg Collection|QID|4735|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|To Tinkee Steamboil.|
A Leonid Barthalomew|QID|5522|PRE|4735|M|37.0,79.2|Z|242; Blackrock Depths|LVL|57|N|From Tinkee Steamboil.|
T Leonid Barthalomew|QID|5522|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Araj's Scarab|QID|5804|PRE|5802|M|83.3,69.2|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|From Apothecary Dithers. No exact spot on the wiki. Apothecary Dithers is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/tbc-db spawn of npc 11057)|
C Araj's Scarab|QID|5804|QO|1|M|44.0,69.0|Z|1422; Western Plaguelands|FACTION|Horde|LVL|55|N|Araj's Scarab|
T Araj's Scarab|QID|5804|M|83.3,69.2|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|To Apothecary Dithers. No exact spot on the wiki. Apothecary Dithers is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/tbc-db spawn of npc 11057)|
A The Key to Scholomance|QID|5511|PRE|5804|M|83.1,68.9|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|From Apothecary Dithers. No exact spot on the wiki. Apothecary Dithers is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/tbc-db spawn of npc 10837)|
T The Key to Scholomance|QID|5511|M|83.1,68.9|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|55|N|To Apothecary Dithers. No exact spot on the wiki. Apothecary Dithers is a Forsaken quest giver located at the Bulwark in Tirisfal Glades. (location: cmangos/tbc-db spawn of npc 10837)|
A Material Assistance|QID|7667|M|38.7,35.9|Z|1454; Orgrimmar|FACTION|Horde|C|Shaman|LVL|58|N|From Sagorne Creststrider. No exact spot on the wiki. The wiki lists Sagorne Creststrider at Grommash Hold. (location: cmangos/tbc-db spawn of npc 13417)|
C Material Assistance|QID|7667|QO|1|M|50.0,81.6|Z|1449; Un'Goro Crater|FACTION|Horde|C|Shaman|LVL|58|N|Azerothian Diamond|
C Material Assistance|QID|7667|QO|2|M|30.8,16.2|Z|1423; Eastern Plaguelands|FACTION|Horde|C|Shaman|LVL|58|N|Pristine Black Diamond|
T Material Assistance|QID|7667|M|38.7,35.9|Z|1454; Orgrimmar|FACTION|Horde|C|Shaman|LVL|58|N|To Sagorne Creststrider. No exact spot on the wiki. The wiki lists Sagorne Creststrider at Grommash Hold. (location: cmangos/tbc-db spawn of npc 13417)|
A Anthion's Parting Words|QID|9016|M|30.9,17.1|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
T Anthion's Parting Words|QID|9016|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
A Bodley's Unfortunate Fate|QID|9032|PRE|9016;9017;9018;9019;9020;9021;9022;9023;10497|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
T Bodley's Unfortunate Fate|QID|9032|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Horde|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|242; Blackrock Depths|LVL|58|N|Incendicite of Incendius No coordinates on the wiki; the quest is in Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|Z|250; Blackrock Spire|LVL|58|N|Ember of Emberseer No coordinates on the wiki; the quest is in Blackrock Spire.|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8965|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8965|QO|1|M|0.0,69.4|Z|1424; Hillsbrad Foothills|LVL|58|N|Soul Ashes of the Banished|
T Components of Importance|QID|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Plagued Hatchlings|QID|5529|M|81.5,59.7|Z|1423; Eastern Plaguelands|LVL|55|N|From Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/tbc-db spawn of npc 11035)|
A Barov Family Fortune|QID|5341|M|83.0,71.6|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|52|N|From Alexi Barov.|
A Doctor Theolen Krastinov, the Butcher|QID|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
A Betina Bigglezink|QID|5531|PRE|5522|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|From Leonid Barthalomew the Revered.|
A The Darkreaver Menace|QID|7668|PRE|7667|M|38.7,35.9|Z|1454; Orgrimmar|FACTION|Horde|C|Shaman|LVL|58|N|From Sagorne Creststrider. No exact spot on the wiki. The wiki lists Sagorne Creststrider at Grommash Hold. (location: community quest database spawn of npc 13417)|
A The Left Piece of Lord Valthalak's Amulet|QID|8969|PRE|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Scholomance|M|69.1,73.0|Z|1422; Western Plaguelands|N|The entrance to Scholomance (Caer Darrow, Western Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
C Plagued Hatchlings|QID|5529|QO|1|T|Plagued Hatchling|M|36.9,44.5|Z|1422; Western Plaguelands|LVL|55|N|Plagued Hatchling slain (20). No exact spot on the wiki. Plagued Hatchlings are plagued whelps that can be found in the Great Ossuary in Scholomance. (location: cmangos/tbc-db spawn of npc 10678)|
C Barov Family Fortune|QID|5341|QO|1|Z|306; ScholomanceOLD|FACTION|Horde|LVL|52|N|The Deed to Brill. No exact spot on the wiki. The Deed to Brill is located in the Laboratory room of Scholomance (halfway down and to the right).|
C Barov Family Fortune|QID|5341|QO|2|Z|306; ScholomanceOLD|FACTION|Horde|LVL|52|N|The Deed to Caer Darrow. No exact spot on the wiki. The Deed to Caer Darrow is located in Scholomance in the Barov Family Vault next to Lord Alexei Barov.|
C Barov Family Fortune|QID|5341|QO|3|Z|306; ScholomanceOLD|FACTION|Horde|LVL|52|N|The Deed to Southshore. No exact spot on the wiki. The Deed to Southshore is located in The Reliquary room of Scholomance (in the northeast corner on a table).|
C Barov Family Fortune|QID|5341|QO|4|Z|306; ScholomanceOLD|FACTION|Horde|LVL|52|N|The Deed to Tarren Mill. No exact spot on the wiki. The Deed to Tarren Mill is located in Scholomance in the room immediately following the Chamber of Summoning (on a table at the far right end).|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|1|T|Doctor Theolen Krastinov (Classic)|M|85.2,29.8|Z|1422; Western Plaguelands|LVL|55|N|Doctor Theolen Krastinov slain. No exact spot on the wiki. The wiki lists Doctor Theolen Krastinov at Hall of the Damned, Scholomance. (location: cmangos/tbc-db spawn of npc 11261)|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|2|M|81.1,25.7|Z|1422; Western Plaguelands|LVL|55|N|Remains of Eva Sarkhoff Burned. No exact spot on the wiki. The Remains of Eva Sarkhoff can be found in Scholomance. (location: cmangos/tbc-db spawn of object 176544)|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|3|M|82.5,34.6|Z|1422; Western Plaguelands|LVL|55|N|Remains of Lucien Sarkhoff Burned. No exact spot on the wiki. The Remains of Lucien Sarkhoff can be found in Scholomance. (location: cmangos/tbc-db spawn of object 176545)|
T Doctor Theolen Krastinov, the Butcher|QID|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|To Eva Sarkhoff. (location: wiki revision 3500398)|
A Krastinov's Bag of Horrors|QID|5515|PRE|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
C Krastinov's Bag of Horrors|QID|5515|QO|1|Z|306; ScholomanceOLD|LVL|55|N|Krastinov's Bag of Horrors (quest item). No exact spot on the wiki. Comes from Jandice Barov. Jandice Barov is a human ghost mini-boss found in Scholomance.|
T Krastinov's Bag of Horrors|QID|5515|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|To Eva Sarkhoff. (location: wiki revision 3500398)|
A Kirtonos the Herald|QID|5384|PRE|5515|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
C Kirtonos the Herald|QID|5384|QO|1|T|Kirtonos the Herald (tactics)|U|13523|M|62.9,57.3|Z|1422; Western Plaguelands|LVL|55|N|Kirtonos the Herald slain (location: Blizzard map data for Gahrron's Withering; Kirtonos the Herald's own page has no point)|
C The Darkreaver Menace|QID|7668|QO|1|U|18746|Z|306; ScholomanceOLD|FACTION|Horde|C|Shaman|LVL|58|N|Darkreaver's Head. No exact spot on the wiki. Comes from Death Knight Darkreaver. The wiki lists Death Knight Darkreaver at Scholomance.|
C The Left Piece of Lord Valthalak's Amulet|QID|8969|QO|1|T|Kormok|U|22052|Z|306; ScholomanceOLD|LVL|58|N|Kormok slain. No exact spot on the wiki. Kormok is an ogre necromancer boss found in Scholomance.|
C The Left Piece of Lord Valthalak's Amulet|QID|8969|QO|2|M|27.0,8.0|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
T Plagued Hatchlings|QID|5529|M|81.5,59.7|Z|1423; Eastern Plaguelands|LVL|55|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/tbc-db spawn of npc 11035)|
T Barov Family Fortune|QID|5341|M|83.0,71.6|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|52|N|To Alexi Barov.|
T Betina Bigglezink|QID|5531|M|81.5,59.7|Z|1423; Eastern Plaguelands|LVL|57|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/tbc-db spawn of npc 11035)|
T The Darkreaver Menace|QID|7668|M|38.7,35.9|Z|1454; Orgrimmar|FACTION|Horde|C|Shaman|LVL|58|N|To Sagorne Creststrider. No exact spot on the wiki. The wiki lists Sagorne Creststrider at Grommash Hold. (location: community quest database spawn of npc 13417)|
T The Left Piece of Lord Valthalak's Amulet|QID|8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
T Kirtonos the Herald|QID|5384|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|To Eva Sarkhoff. (location: wiki revision 3500398)|
A The Human, Ras Frostwhisper|QID|5461|PRE|5384|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|From Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
C The Human, Ras Frostwhisper|QID|5461|QO|1|Z|1422; Western Plaguelands|LVL|57|N|Keepsake of Remembrance No coordinates on the wiki; the quest is in Western Plaguelands.|
T The Human, Ras Frostwhisper|QID|5461|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|To Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
A The Dying, Ras Frostwhisper|QID|5462|PRE|5461|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|From Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
T The Dying, Ras Frostwhisper|QID|5462|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Menethil's Gift|QID|5463|PRE|5462|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|From Leonid Barthalomew the Revered.|
T Menethil's Gift|QID|5463|Z|317; Stratholme|LVL|57|N|To Menethil's Gift. No coordinates on the wiki; the quest is in Stratholme.|
A Menethil's Gift|QID|5464|PRE|5463|M|38.6,20.4|Z|1423; Eastern Plaguelands|LVL|57|N|From Menethil's Gift. No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: cmangos/tbc-db spawn of object 176631)|
T Menethil's Gift|QID|5464|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Soulbound Keepsake|QID|5465|PRE|5464|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|From Leonid Barthalomew the Revered.|
T Soulbound Keepsake|QID|5465|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|To Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8988|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8988|QO|1|M|0.0,69.4|Z|1424; Hillsbrad Foothills|LVL|58|FACTION|Horde|N|Soul Ashes of the Banished|
T More Components of Importance|QID|8988|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Lich, Ras Frostwhisper|QID|5466|PRE|5465|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|From Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
A Dawn's Gambit|QID|4771|PRE|5531|M|81.5,59.7|Z|1423; Eastern Plaguelands|LVL|57|N|From Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/tbc-db spawn of npc 11035)|
A The Right Piece of Lord Valthalak's Amulet|QID|8992|PRE|8988|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Scholomance again|M|69.1,73.0|Z|1422; Western Plaguelands|N|The entrance to Scholomance (Caer Darrow, Western Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Lich, Ras Frostwhisper|QID|5466|QO|1|U|13624|Z|306; ScholomanceOLD|LVL|57|N|Human Head of Ras Frostwhisper. No exact spot on the wiki. Comes from Ras Frostwhisper. The wiki lists Ras Frostwhisper at Laboratory, Scholomance.|
C Dawn's Gambit|QID|4771|QO|1|T|Vectus|U|12368|M|48.6,40.7|Z|1422; Western Plaguelands|LVL|57|N|Vectus slain. No exact spot on the wiki. The wiki lists Vectus at Viewing Room, Scholomance. (location: cmangos/tbc-db spawn of npc 10432)|
C Dawn's Gambit|QID|4771|QO|2|M|48.6,40.7|Z|309; ScholomanceOLD|LVL|57|N|Place Dawn's Gambit. No exact spot on the wiki. Place Dawn's Gambit in the Viewing Room of the Scholomance. (location: cmangos/tbc-db spawn of npc 10432)|
C The Right Piece of Lord Valthalak's Amulet|QID|8992|QO|1|T|Kormok|U|22052|Z|306; ScholomanceOLD|LVL|58|FACTION|Horde|N|Kormok slain. No exact spot on the wiki. Kormok is an ogre necromancer boss found in Scholomance.|
C The Right Piece of Lord Valthalak's Amulet|QID|8992|QO|2|Z|306; ScholomanceOLD|LVL|58|FACTION|Horde|N|Lord Valthalak's Amulet. Inside Scholomance.|
T The Lich, Ras Frostwhisper|QID|5466|M|68.9,75.2|Z|1422; Western Plaguelands|LVL|57|N|To Magistrate Marduke. (location: Blizzard map data for Caer Darrow; Magistrate Marduke's own page has no point)|
T Dawn's Gambit|QID|4771|M|81.5,59.7|Z|1423; Eastern Plaguelands|LVL|57|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel. (location: cmangos/tbc-db spawn of npc 11035)|
T The Right Piece of Lord Valthalak's Amulet|QID|8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Last Barov|QID|5342|PRE|5341|M|83.0,71.6|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|52|N|From Alexi Barov.|
C The Last Barov|QID|5342|QO|1|M|43.6,83.6|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|52|N|Head of Weldon Barov|
C The Last Barov|QID|5342|QO|2|M|43.5,83.7|Z|1422; Western Plaguelands|FACTION|Horde|LVL|52|N|Suggested Players [3] No coordinates on the wiki; the quest is in Western Plaguelands. (location: community quest database spawn of npc 11023, drops item 13469)|
T The Last Barov|QID|5342|M|83.0,71.6|Z|1420; Tirisfal Glades|FACTION|Horde|LVL|52|N|To Alexi Barov.|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|FACTION|Horde|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|FACTION|Horde|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:tbc:stratholme:Alliance", name="Stratholme (Alliance)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1423, faction="Alliance", minlevel=56, maxlevel=61, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A The Restless Souls|QID|5281|M|79.5,63.7|Z|1423; Eastern Plaguelands|LVL|55|N|From Caretaker Alen.|
T The Restless Souls|QID|5281|M|14.5,33.7|Z|1423; Eastern Plaguelands|LVL|55|N|To Egan.|
A Doctor Theolen Krastinov, the Butcher|QID|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|1|T|Doctor Theolen Krastinov (Classic)|M|85.2,29.8|Z|1422; Western Plaguelands|LVL|55|N|Doctor Theolen Krastinov slain. No exact spot on the wiki. The wiki lists Doctor Theolen Krastinov at Hall of the Damned, Scholomance. (location: cmangos/tbc-db spawn of npc 11261)|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|2|M|81.1,25.7|Z|1422; Western Plaguelands|LVL|55|N|Remains of Eva Sarkhoff Burned. No exact spot on the wiki. The Remains of Eva Sarkhoff can be found in Scholomance. (location: cmangos/tbc-db spawn of object 176544)|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|3|M|82.5,34.6|Z|1422; Western Plaguelands|LVL|55|N|Remains of Lucien Sarkhoff Burned. No exact spot on the wiki. The Remains of Lucien Sarkhoff can be found in Scholomance. (location: cmangos/tbc-db spawn of object 176545)|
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
A Just Compensation|QID|8926|PRE|8978|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
T Just Compensation|QID|8926|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|To Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
A In Search of Anthion|QID|8929|PRE|8926|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
C In Search of Anthion|QID|8929|FACTION|Alliance|LVL|58|N|Use the Extra-Dimensional Ghost Revealer at the entrance to Stratholme and speak with the ghost of Anthion Harmon.|
T In Search of Anthion|QID|8929|M|30.9,17.1|Z|1423; Eastern Plaguelands|FACTION|Alliance|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A Anthion's Parting Words|QID|8951|M|30.9,17.1|Z|1423; Eastern Plaguelands|FACTION|Alliance|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
T Anthion's Parting Words|QID|8951|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|To Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
A Bodley's Unfortunate Fate|QID|8960|PRE|8951;8952;8953;8954;8955;8956;8957;8958;10496|M|43.5,52.6|Z|1455; Ironforge|FACTION|Alliance|LVL|58|N|From Deliana. No exact spot on the wiki. Deliana is a human quest giver located in the High Seat in the Great Forge in Ironforge. (location: cmangos/tbc-db spawn of npc 16013)|
T Bodley's Unfortunate Fate|QID|8960|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Alliance|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|242; Blackrock Depths|LVL|58|N|Incendicite of Incendius No coordinates on the wiki; the quest is in Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|Z|250; Blackrock Spire|LVL|58|N|Ember of Emberseer No coordinates on the wiki; the quest is in Blackrock Spire.|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8965|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8965|QO|1|M|0.0,69.4|Z|1424; Hillsbrad Foothills|LVL|58|N|Soul Ashes of the Banished|
T Components of Importance|QID|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Flesh Does Not Lie|QID|5212|Z|317; Stratholme|LVL|55|N|From Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel.|
A The Great Ezra Grimm|QID|5214|M|82.1,58.4|Z|1423; Eastern Plaguelands|LVL|55|N|From Smokey LaRue. (location: Blizzard map data for Light's Hope Chapel; Smokey LaRue's own page has no point)|
A Houses of the Holy|QID|5243|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|55|N|From Leonid Barthalomew the Revered.|
A The Archivist|QID|5251|M|81.4,59.8|Z|1423; Eastern Plaguelands|LVL|55|N|From Duke Nicholas Zverenhoff. (location: server spawn data and community quest database agree)|
A The Restless Souls|QID|5282|PRE|5281|M|14.5,33.7|Z|1423; Eastern Plaguelands|LVL|50|N|From Egan.|
A Menethil's Gift|QID|5463|PRE|5462|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|From Leonid Barthalomew the Revered.|
A Dead Man's Plea|QID|8945|PRE|8929;8930|Z|317; Stratholme|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands.|
A The Left Piece of Lord Valthalak's Amulet|QID|8968|PRE|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Stratholme|M|30.8,15.8|Z|1423; Eastern Plaguelands|N|The entrance to Stratholme (Plaguewood, Eastern Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
A Aurius' Reckoning|QID|5125|Z|317; Stratholme|LVL|55|N|From Aurius. No exact spot on the wiki. The wiki lists Aurius Rivendare at The Slaughter House, Stratholme.|
T Aurius' Reckoning|QID|5125|Z|317; Stratholme|LVL|55|N|To Aurius. No exact spot on the wiki. The wiki lists Aurius Rivendare at The Slaughter House, Stratholme.|
C The Flesh Does Not Lie|QID|5212|QO|1|L|13174 10|Z|317; Stratholme|LVL|55|N|Plagued Flesh Sample (10). Inside Stratholme.|
C The Great Ezra Grimm|QID|5214|QO|1|M|30.8,12.0|Z|1423; Eastern Plaguelands|LVL|55|N|Grimm's Premium Tobacco|
C Houses of the Holy|QID|5243|QO|1|L|13180 5|M|30.8,16.2|Z|1423; Eastern Plaguelands|LVL|55|N|Stratholme Holy Water (5)|
C The Archivist|QID|5251|QO|1|T|Archivist Galford|M|27.1,75.1|Z|317; Stratholme|LVL|55|N|Archivist Galford slain No coordinates on the wiki; the quest is in Stratholme. (location: cmangos/tbc-db spawn of npc 10811)|
C The Archivist|QID|5251|QO|2|M|27.6,74.9|Z|317; Stratholme|LVL|55|N|Archive Burned No coordinates on the wiki; the quest is in Stratholme. (location: cmangos/tbc-db spawn of object 176245)|
C The Restless Souls|QID|5282|QO|1|U|13289|Z|317; Stratholme|LVL|50|N|Souls Freed (15). Inside Stratholme.|
C Dead Man's Plea|QID|8945|QO|1|Z|317; Stratholme|LVL|58|N|Ysida Freed. Inside Stratholme.|
T Dead Man's Plea|QID|8945|Z|317; Stratholme|LVL|58|N|To Ysida Harmon. Inside Stratholme.|
C The Left Piece of Lord Valthalak's Amulet|QID|8968|QO|1|T|Jarien|U|22051|M|31.2,15.3|Z|1423; Eastern Plaguelands|LVL|58|N|Jarien slain (location: Blizzard map data for Stratholme; Jarien and Sothos's own page has no point)|
C The Left Piece of Lord Valthalak's Amulet|QID|8968|QO|2|T|Sothos|M|31.2,15.3|Z|1423; Eastern Plaguelands|LVL|58|N|Sothos slain (location: Blizzard map data for Stratholme; Jarien and Sothos's own page has no point)|
C The Left Piece of Lord Valthalak's Amulet|QID|8968|QO|3|M|27.0,8.0|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
T The Flesh Does Not Lie|QID|5212|Z|317; Stratholme|LVL|55|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel.|
T The Great Ezra Grimm|QID|5214|M|82.1,58.4|Z|1423; Eastern Plaguelands|LVL|55|N|To Smokey LaRue. (location: Blizzard map data for Light's Hope Chapel; Smokey LaRue's own page has no point)|
T Houses of the Holy|QID|5243|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|55|N|To Leonid Barthalomew the Revered.|
T The Archivist|QID|5251|M|81.4,59.8|Z|1423; Eastern Plaguelands|LVL|55|N|To Duke Nicholas Zverenhoff. (location: server spawn data and community quest database agree)|
T The Restless Souls|QID|5282|M|14.5,33.7|Z|1423; Eastern Plaguelands|LVL|50|N|To Egan.|
T Menethil's Gift|QID|5463|Z|317; Stratholme|LVL|57|N|To Menethil's Gift. No coordinates on the wiki; the quest is in Stratholme.|
T The Left Piece of Lord Valthalak's Amulet|QID|8968|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8987|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8987|QO|1|M|84.9,81.8|Z|1423; Eastern Plaguelands|LVL|58|FACTION|Alliance|N|Brilliant Sword of Zealotry|
T More Components of Importance|QID|8987|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Active Agent|QID|5213|PRE|5212|Z|317; Stratholme|LVL|55|N|From Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel.|
A The Truth Comes Crashing Down|QID|5262|PRE|5251|U|13250|M|27.0,8.0|Z|1423; Eastern Plaguelands|LVL|55|N|From Head of Balnazzar; the item Head of Balnazzar starts it too. (point: the wiki's Stratholme (Classic) page)|
A The Right Piece of Lord Valthalak's Amulet|QID|8991|PRE|8987|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Stratholme again|M|30.8,15.8|Z|1423; Eastern Plaguelands|N|The entrance to Stratholme (Plaguewood, Eastern Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Active Agent|QID|5213|QO|1|M|30.8,16.2|Z|1423; Eastern Plaguelands|LVL|55|N|Scourge Data|
C The Right Piece of Lord Valthalak's Amulet|QID|8991|QO|1|T|Jarien|U|22051|M|31.2,15.3|Z|1423; Eastern Plaguelands|LVL|58|FACTION|Alliance|N|Jarien slain (location: Blizzard map data for Stratholme; Jarien and Sothos's own page has no point)|
C The Right Piece of Lord Valthalak's Amulet|QID|8991|QO|2|T|Sothos|M|31.2,15.3|Z|1423; Eastern Plaguelands|LVL|58|FACTION|Alliance|N|Sothos slain (location: Blizzard map data for Stratholme; Jarien and Sothos's own page has no point)|
C The Right Piece of Lord Valthalak's Amulet|QID|8991|QO|3|Z|317; Stratholme|LVL|58|FACTION|Alliance|N|Lord Valthalak's Amulet. Inside Stratholme.|
T The Active Agent|QID|5213|Z|317; Stratholme|LVL|55|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel.|
T The Truth Comes Crashing Down|QID|5262|M|81.4,59.8|Z|1423; Eastern Plaguelands|LVL|55|N|To Duke Nicholas Zverenhoff. (location: server spawn data and community quest database agree)|
T The Right Piece of Lord Valthalak's Amulet|QID|8991|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Above and Beyond|QID|5263|PRE|5262|M|81.4,59.8|Z|1423; Eastern Plaguelands|LVL|55|N|From Duke Nicholas Zverenhoff. (location: server spawn data and community quest database agree)|
D Enter Stratholme a third time|M|30.8,15.8|Z|1423; Eastern Plaguelands|N|The entrance to Stratholme (Plaguewood, Eastern Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
C Above and Beyond|QID|5263|QO|1|M|27.0,8.0|Z|1423; Eastern Plaguelands|LVL|55|N|Head of Baron Rivendare|
T Above and Beyond|QID|5263|M|81.4,59.8|Z|1423; Eastern Plaguelands|LVL|55|N|To Duke Nicholas Zverenhoff. (location: server spawn data and community quest database agree)|
A Lord Maxwell Tyrosus|QID|5264|PRE|5263|M|81.4,59.8|Z|1423; Eastern Plaguelands|LVL|55|N|From Duke Nicholas Zverenhoff. (location: server spawn data and community quest database agree)|
T Lord Maxwell Tyrosus|QID|5264|M|81.6,58.0|Z|1423; Eastern Plaguelands|LVL|55|N|To Lord Maxwell Tyrosus.|
A Menethil's Gift|QID|5464|PRE|5463|M|38.6,20.4|Z|1423; Eastern Plaguelands|LVL|57|N|From Menethil's Gift. No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: cmangos/tbc-db spawn of object 176631)|
T Menethil's Gift|QID|5464|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Proof of Life|QID|8946|PRE|8945|Z|1423; Eastern Plaguelands|LVL|58|N|From Ysida Harmon. No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Proof of Life|QID|8946|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|FACTION|Alliance|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|FACTION|Alliance|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Alliance|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:tbc:stratholme:Horde", name="Stratholme (Horde)", type="Dungeons", folder="Classic Dungeons", folderOrder=0, instance="Dungeon", zone=1423, faction="Horde", minlevel=56, maxlevel=61, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A The Champion of the Banshee Queen|QID|5961|M|58.1,91.8|Z|1458; Undercity|FACTION|Horde|LVL|54|N|From Lady Sylvanas Windrunner. No coordinates on the wiki; the quest is in Undercity. (location: cmangos/tbc-db spawn of npc 10181)|
T The Champion of the Banshee Queen|QID|5961|Z|1458; Undercity|FACTION|Horde|LVL|54|N|To Nathanos Blightcaller. No exact spot on the wiki. Speak with Nathanos Blightcaller in the Eastern Plaguelands.|
A To Kill With Purpose|QID|6022|PRE|5961|M|26.5,74.7|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|54|N|From Nathanos Blightcaller. No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 11878)|
C To Kill With Purpose|QID|6022|QO|1|U|15454|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|54|N|Coagulated Rot. No exact spot on the wiki. You kill with purpose while you remain on my stead.|
T To Kill With Purpose|QID|6022|M|26.5,74.7|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|54|N|To Nathanos Blightcaller. No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 11878)|
A The Restless Souls|QID|5281|M|79.5,63.7|Z|1423; Eastern Plaguelands|LVL|55|N|From Caretaker Alen.|
T The Restless Souls|QID|5281|M|14.5,33.7|Z|1423; Eastern Plaguelands|LVL|55|N|To Egan.|
A Doctor Theolen Krastinov, the Butcher|QID|5382|M|70.0,73.0|Z|1422; Western Plaguelands|LVL|55|N|From Eva Sarkhoff. (location: wiki revision 3500398)|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|1|T|Doctor Theolen Krastinov (Classic)|M|85.2,29.8|Z|1422; Western Plaguelands|LVL|55|N|Doctor Theolen Krastinov slain. No exact spot on the wiki. The wiki lists Doctor Theolen Krastinov at Hall of the Damned, Scholomance. (location: cmangos/tbc-db spawn of npc 11261)|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|2|M|81.1,25.7|Z|1422; Western Plaguelands|LVL|55|N|Remains of Eva Sarkhoff Burned. No exact spot on the wiki. The Remains of Eva Sarkhoff can be found in Scholomance. (location: cmangos/tbc-db spawn of object 176544)|
C Doctor Theolen Krastinov, the Butcher|QID|5382|QO|3|M|82.5,34.6|Z|1422; Western Plaguelands|LVL|55|N|Remains of Lucien Sarkhoff Burned. No exact spot on the wiki. The Remains of Lucien Sarkhoff can be found in Scholomance. (location: cmangos/tbc-db spawn of object 176545)|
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
A Duskwing, Oh How I Hate Thee...|QID|6135|PRE|6022;6042;6133|M|26.5,74.7|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|56|N|From Nathanos Blightcaller. No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 11878)|
C Duskwing, Oh How I Hate Thee...|QID|6135|QO|1|M|30.8,69.8|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|56|N|Patch of Duskwing's Fur. No exact spot on the wiki. It is said that Duskwing roams the countryside to the north of Marris Stead. (location: community quest database spawn of npc 11897, drops item 15850)|
T Duskwing, Oh How I Hate Thee...|QID|6135|M|26.5,74.7|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|56|N|To Nathanos Blightcaller. No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 11878)|
A An Earnest Proposition|QID|8913|M|34.8,38.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar.|
C An Earnest Proposition|QID|8913|QO|1|L|22381 15|M|38.4,55.6|Z|1451; Silithus|FACTION|Horde|LVL|58|N|Silithus Venom Sample (15) No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 11736, drops item 22381)|
C An Earnest Proposition|QID|8913|QO|2|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Dungeon Set 1 Bracers No coordinates on the wiki; the quest is in Orgrimmar.|
C An Earnest Proposition|QID|8913|QO|3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Required money: 20 No coordinates on the wiki; the quest is in Orgrimmar.|
T An Earnest Proposition|QID|8913|M|34.8,38.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar.|
A A Supernatural Device|QID|8923|PRE|8913;8914;8915;8916;8917;8918;8919;8920;10493|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
T A Supernatural Device|QID|8923|M|51.0,27.0|Z|1446; Tanaris|FACTION|Horde|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A The Ectoplasmic Distiller|QID|8921|PRE|8922;8923|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C The Ectoplasmic Distiller|QID|8921|QO|1|Z|1446; Tanaris|LVL|58|N|Delicate Arcanite Converter No coordinates on the wiki; the quest is in Tanaris.|
C The Ectoplasmic Distiller|QID|8921|QO|2|L|16203 4|Z|1446; Tanaris|LVL|58|N|Greater Eternal Essence (4) No coordinates on the wiki; the quest is in Tanaris.|
C The Ectoplasmic Distiller|QID|8921|QO|3|L|13423 10|M|49.0,47.0;38.0,72.3|Z|1941; Eversong Woods|LVL|58|N|Stonescale Oil (10)|
C The Ectoplasmic Distiller|QID|8921|QO|4|L|22338 25|M|60.1,40.4|Z|1428; Burning Steppes|LVL|58|N|Volcanic Ash (25). No exact spot on the wiki. Volcanic Ash can be found in the Burning Steppes, mostly between Blackrock Mountain and Flame Crest. (location: community quest database spawn of object 181098, drops item 22338)|
C The Ectoplasmic Distiller|QID|8921|QO|5|Z|1446; Tanaris|LVL|58|N|Required money: 40 No coordinates on the wiki; the quest is in Tanaris.|
T The Ectoplasmic Distiller|QID|8921|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A Hunting for Ectoplasm|QID|8924|PRE|8921|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C Hunting for Ectoplasm|QID|8924|QO|1|L|21937 12|U|21946|M|51.4,37.3|Z|1451; Silithus|LVL|58|N|Scorched Ectoplasm (12)|
C Hunting for Ectoplasm|QID|8924|QO|2|L|21936 12|M|53.1,43.4|Z|1452; Winterspring|LVL|58|N|Frozen Ectoplasm (12) (location: Blizzard map data for Lake Kel'Theril; Anguished Highborne's own page has no point)|
C Hunting for Ectoplasm|QID|8924|QO|3|L|21935 12|M|86.0,39.1|Z|1423; Eastern Plaguelands|LVL|58|N|Stable Ectoplasm (12) (location: the wiki's Noxious Glade page; Death Singer's own page has no point)|
T Hunting for Ectoplasm|QID|8924|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A A Portable Power Source|QID|8925|PRE|8924|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C A Portable Power Source|QID|8925|QO|1|M|35.7,56.2|Z|1428; Burning Steppes|LVL|58|N|Magma Core (Classic)|
T A Portable Power Source|QID|8925|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A A Shifty Merchant|QID|8928|PRE|8925|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
C A Shifty Merchant|QID|8928|QO|1|Z|1452; Winterspring|LVL|58|N|Fel Elemental Rod. No exact spot on the wiki. Search for an imp inside a cave at the entrance of Darkwhisper Gorge in southern Winterspring, purchase a Fel Elemental Rod and return to Mux Manascrambler in Gadgetzan.|
T A Shifty Merchant|QID|8928|M|51.0,27.0|Z|1446; Tanaris|LVL|58|N|To Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
A Return to Mokvar|QID|8978|PRE|8928|M|51.0,27.0|Z|1446; Tanaris|FACTION|Horde|LVL|58|N|From Mux Manascrambler. (location: the wiki's Gadgetzan page; Mux Manascrambler's own page has no point)|
T Return to Mokvar|QID|8978|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
A Just Compensation|QID|8927|PRE|8978|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
T Just Compensation|QID|8927|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
A In Search of Anthion|QID|8930|PRE|8927|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
C In Search of Anthion|QID|8930|FACTION|Horde|LVL|58|N|Use the Extra-Dimensional Ghost Revealer at the entrance to Stratholme and speak with the ghost of Anthion Harmon.|
T In Search of Anthion|QID|8930|M|30.9,17.1|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A Anthion's Parting Words|QID|9016|M|30.9,17.1|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
T Anthion's Parting Words|QID|9016|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|To Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
A Bodley's Unfortunate Fate|QID|9032|PRE|9016;9017;9018;9019;9020;9021;9022;9023;10497|M|34.9,38.3|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|From Mokvar. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 16012)|
T Bodley's Unfortunate Fate|QID|9032|M|29.9,31.8|Z|1428; Burning Steppes|FACTION|Horde|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Three Kings of Flame|QID|8961|PRE|8960;9032|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Three Kings of Flame|QID|8961|QO|1|Z|242; Blackrock Depths|LVL|58|N|Incendicite of Incendius No coordinates on the wiki; the quest is in Blackrock Depths.|
C Three Kings of Flame|QID|8961|QO|2|Z|250; Blackrock Spire|LVL|58|N|Ember of Emberseer No coordinates on the wiki; the quest is in Blackrock Spire.|
C Three Kings of Flame|QID|8961|QO|3|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Cinder of Cynders No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 15206, drops item 21989)|
C Three Kings of Flame|QID|8961|QO|4|M|24.7,32.6|Z|1451; Silithus|LVL|58|N|Hallowed Brazier No coordinates on the wiki. (location: community quest database spawn of npc 15206, drops item 21989)|
T Three Kings of Flame|QID|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Components of Importance|QID|8965|PRE|8961|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Components of Importance|QID|8965|QO|1|M|0.0,69.4|Z|1424; Hillsbrad Foothills|LVL|58|N|Soul Ashes of the Banished|
T Components of Importance|QID|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Flesh Does Not Lie|QID|5212|Z|317; Stratholme|LVL|55|N|From Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel.|
A The Great Ezra Grimm|QID|5214|M|82.1,58.4|Z|1423; Eastern Plaguelands|LVL|55|N|From Smokey LaRue. (location: Blizzard map data for Light's Hope Chapel; Smokey LaRue's own page has no point)|
A Houses of the Holy|QID|5243|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|55|N|From Leonid Barthalomew the Revered.|
A The Archivist|QID|5251|M|81.4,59.8|Z|1423; Eastern Plaguelands|LVL|55|N|From Duke Nicholas Zverenhoff. (location: server spawn data and community quest database agree)|
A The Restless Souls|QID|5282|PRE|5281|M|14.5,33.7|Z|1423; Eastern Plaguelands|LVL|50|N|From Egan.|
A Menethil's Gift|QID|5463|PRE|5462|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|From Leonid Barthalomew the Revered.|
A Dead Man's Plea|QID|8945|PRE|8929;8930|Z|317; Stratholme|LVL|58|N|From Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands.|
A The Left Piece of Lord Valthalak's Amulet|QID|8968|PRE|8965|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Stratholme|M|30.8,15.8|Z|1423; Eastern Plaguelands|N|The entrance to Stratholme (Plaguewood, Eastern Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
A Aurius' Reckoning|QID|5125|Z|317; Stratholme|LVL|55|N|From Aurius. No exact spot on the wiki. The wiki lists Aurius Rivendare at The Slaughter House, Stratholme.|
T Aurius' Reckoning|QID|5125|Z|317; Stratholme|LVL|55|N|To Aurius. No exact spot on the wiki. The wiki lists Aurius Rivendare at The Slaughter House, Stratholme.|
C The Flesh Does Not Lie|QID|5212|QO|1|L|13174 10|Z|317; Stratholme|LVL|55|N|Plagued Flesh Sample (10). Inside Stratholme.|
C The Great Ezra Grimm|QID|5214|QO|1|M|30.8,12.0|Z|1423; Eastern Plaguelands|LVL|55|N|Grimm's Premium Tobacco|
C Houses of the Holy|QID|5243|QO|1|L|13180 5|M|30.8,16.2|Z|1423; Eastern Plaguelands|LVL|55|N|Stratholme Holy Water (5)|
C The Archivist|QID|5251|QO|1|T|Archivist Galford|M|27.1,75.1|Z|317; Stratholme|LVL|55|N|Archivist Galford slain No coordinates on the wiki; the quest is in Stratholme. (location: cmangos/tbc-db spawn of npc 10811)|
C The Archivist|QID|5251|QO|2|M|27.6,74.9|Z|317; Stratholme|LVL|55|N|Archive Burned No coordinates on the wiki; the quest is in Stratholme. (location: cmangos/tbc-db spawn of object 176245)|
C The Restless Souls|QID|5282|QO|1|U|13289|Z|317; Stratholme|LVL|50|N|Souls Freed (15). Inside Stratholme.|
A Ramstein|QID|6163|PRE|6135;6136|Z|317; Stratholme|FACTION|Horde|LVL|56|N|From Nathanos Blightcaller. Inside Stratholme.|
C Ramstein|QID|6163|QO|1|M|27.0,8.0|Z|1423; Eastern Plaguelands|FACTION|Horde|LVL|56|N|Head of Ramstein the Gorger|
T Ramstein|QID|6163|Z|317; Stratholme|FACTION|Horde|LVL|56|N|To Nathanos Blightcaller. Inside Stratholme.|
C Dead Man's Plea|QID|8945|QO|1|Z|317; Stratholme|LVL|58|N|Ysida Freed. Inside Stratholme.|
T Dead Man's Plea|QID|8945|Z|317; Stratholme|LVL|58|N|To Ysida Harmon. Inside Stratholme.|
C The Left Piece of Lord Valthalak's Amulet|QID|8968|QO|1|T|Jarien|U|22051|M|31.2,15.3|Z|1423; Eastern Plaguelands|LVL|58|N|Jarien slain (location: Blizzard map data for Stratholme; Jarien and Sothos's own page has no point)|
C The Left Piece of Lord Valthalak's Amulet|QID|8968|QO|2|T|Sothos|M|31.2,15.3|Z|1423; Eastern Plaguelands|LVL|58|N|Sothos slain (location: Blizzard map data for Stratholme; Jarien and Sothos's own page has no point)|
C The Left Piece of Lord Valthalak's Amulet|QID|8968|QO|3|M|27.0,8.0|Z|1423; Eastern Plaguelands|LVL|58|N|Left Piece of Lord Valthalak's Amulet|
T The Flesh Does Not Lie|QID|5212|Z|317; Stratholme|LVL|55|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel.|
T The Great Ezra Grimm|QID|5214|M|82.1,58.4|Z|1423; Eastern Plaguelands|LVL|55|N|To Smokey LaRue. (location: Blizzard map data for Light's Hope Chapel; Smokey LaRue's own page has no point)|
T Houses of the Holy|QID|5243|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|55|N|To Leonid Barthalomew the Revered.|
T The Archivist|QID|5251|M|81.4,59.8|Z|1423; Eastern Plaguelands|LVL|55|N|To Duke Nicholas Zverenhoff. (location: server spawn data and community quest database agree)|
T The Restless Souls|QID|5282|M|14.5,33.7|Z|1423; Eastern Plaguelands|LVL|50|N|To Egan.|
T Menethil's Gift|QID|5463|Z|317; Stratholme|LVL|57|N|To Menethil's Gift. No coordinates on the wiki; the quest is in Stratholme.|
T The Left Piece of Lord Valthalak's Amulet|QID|8968|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A I See Alcaz Island In Your Future...|QID|8970|PRE|8966;8967;8968;8969|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C I See Alcaz Island In Your Future...|QID|8970|QO|1|L|22094 20|U|21984|M|56.0,50.0|Z|1445; Dustwallow Marsh|LVL|58|N|Bloodkelp (20)|
T I See Alcaz Island In Your Future...|QID|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A More Components of Importance|QID|8987|PRE|8970|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C More Components of Importance|QID|8987|QO|1|M|84.9,81.8|Z|1423; Eastern Plaguelands|LVL|58|FACTION|Horde|N|Brilliant Sword of Zealotry|
T More Components of Importance|QID|8987|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A The Active Agent|QID|5213|PRE|5212|Z|317; Stratholme|LVL|55|N|From Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel.|
A The Truth Comes Crashing Down|QID|5262|PRE|5251|U|13250|M|27.0,8.0|Z|1423; Eastern Plaguelands|LVL|55|N|From Head of Balnazzar; the item Head of Balnazzar starts it too. (point: the wiki's Stratholme (Classic) page)|
A The Right Piece of Lord Valthalak's Amulet|QID|8991|PRE|8987|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
D Enter Stratholme again|M|30.8,15.8|Z|1423; Eastern Plaguelands|N|The entrance to Stratholme (Plaguewood, Eastern Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Active Agent|QID|5213|QO|1|M|30.8,16.2|Z|1423; Eastern Plaguelands|LVL|55|N|Scourge Data|
C The Right Piece of Lord Valthalak's Amulet|QID|8991|QO|1|T|Jarien|U|22051|M|31.2,15.3|Z|1423; Eastern Plaguelands|LVL|58|FACTION|Horde|N|Jarien slain (location: Blizzard map data for Stratholme; Jarien and Sothos's own page has no point)|
C The Right Piece of Lord Valthalak's Amulet|QID|8991|QO|2|T|Sothos|M|31.2,15.3|Z|1423; Eastern Plaguelands|LVL|58|FACTION|Horde|N|Sothos slain (location: Blizzard map data for Stratholme; Jarien and Sothos's own page has no point)|
C The Right Piece of Lord Valthalak's Amulet|QID|8991|QO|3|Z|317; Stratholme|LVL|58|FACTION|Horde|N|Lord Valthalak's Amulet. Inside Stratholme.|
T The Active Agent|QID|5213|Z|317; Stratholme|LVL|55|N|To Betina Bigglezink. No exact spot on the wiki. The wiki lists Betina Bigglezink at Light's Hope Chapel.|
T The Truth Comes Crashing Down|QID|5262|M|81.4,59.8|Z|1423; Eastern Plaguelands|LVL|55|N|To Duke Nicholas Zverenhoff. (location: server spawn data and community quest database agree)|
T The Right Piece of Lord Valthalak's Amulet|QID|8991|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
A Above and Beyond|QID|5263|PRE|5262|M|81.4,59.8|Z|1423; Eastern Plaguelands|LVL|55|N|From Duke Nicholas Zverenhoff. (location: server spawn data and community quest database agree)|
D Enter Stratholme a third time|M|30.8,15.8|Z|1423; Eastern Plaguelands|N|The entrance to Stratholme (Plaguewood, Eastern Plaguelands). (location: Blizzard Map table, where a ghost returns to the instance)|
C Above and Beyond|QID|5263|QO|1|M|27.0,8.0|Z|1423; Eastern Plaguelands|LVL|55|N|Head of Baron Rivendare|
T Above and Beyond|QID|5263|M|81.4,59.8|Z|1423; Eastern Plaguelands|LVL|55|N|To Duke Nicholas Zverenhoff. (location: server spawn data and community quest database agree)|
A Lord Maxwell Tyrosus|QID|5264|PRE|5263|M|81.4,59.8|Z|1423; Eastern Plaguelands|LVL|55|N|From Duke Nicholas Zverenhoff. (location: server spawn data and community quest database agree)|
T Lord Maxwell Tyrosus|QID|5264|M|81.6,58.0|Z|1423; Eastern Plaguelands|LVL|55|N|To Lord Maxwell Tyrosus.|
A Menethil's Gift|QID|5464|PRE|5463|M|38.6,20.4|Z|1423; Eastern Plaguelands|LVL|57|N|From Menethil's Gift. No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: cmangos/tbc-db spawn of object 176631)|
T Menethil's Gift|QID|5464|M|22.0,44.7|Z|1420; Tirisfal Glades|LVL|57|N|To Leonid Barthalomew the Revered.|
A Proof of Life|QID|8946|PRE|8945|Z|1423; Eastern Plaguelands|LVL|58|N|From Ysida Harmon. No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Proof of Life|QID|8946|M|30.9,17.1|Z|1423; Eastern Plaguelands|LVL|58|N|To Anthion Harmon. No exact spot on the wiki. Anthion Harmon is a human ghost quest giver located outside Stratholme in the Eastern Plaguelands. (location: cmangos/tbc-db spawn of npc 16016)|
A Final Preparations|QID|8994|PRE|8989;8990;8991;8992|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|From Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
C Final Preparations|QID|8994|QO|1|L|22138 40|U|22048|LVL|58|FACTION|Horde|N|Blackrock Bracer (40). No exact spot on the wiki. The bracers drop off the orcs in both Lower Blackrock Spire and Upper Blackrock Spire. The drop rate is higher for the orcs in Upper Blackrock Spire.|
C Final Preparations|QID|8994|QO|2|LVL|58|FACTION|Horde|N|Flask of Supreme Power No coordinates on the wiki.|
T Final Preparations|QID|8994|M|29.9,31.8|Z|1428; Burning Steppes|LVL|58|FACTION|Horde|N|To Bodley. (location: Blizzard map data for Blackrock Mountain; Bodley's own page has no point)|
]==] })
R({ id="dungeon:tbc:zul-gurub", name="Zul'Gurub", type="Dungeons", folder="Classic Raids", folderOrder=1, instance="Raid", zone=1434, minlevel=56, maxlevel=70, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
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
C The God Hakkar|QID|3528|QO|1|U|10465|Z|220; The Temple of Atal'Hakkar|LVL|40|N|Filled Egg of Hakkar No coordinates on the wiki; the quest is in The Temple of Atal'Hakkar.|
T The God Hakkar|QID|3528|M|67.0,22.4|Z|1446; Tanaris|LVL|40|N|To Yeh'kinya.|
A The Lost Tablets of Mosh'aru|QID|5065|PRE|3528|M|66.9,24.0|Z|1446; Tanaris|LVL|46|N|From Prospector Ironboot. (location: wiki revision 4955158)|
C The Lost Tablets of Mosh'aru|QID|5065|QO|1|M|66.0,9.0|Z|1423; Eastern Plaguelands|LVL|46|N|Third Mosh'aru Tablet|
C The Lost Tablets of Mosh'aru|QID|5065|QO|2|M|67.0,11.0|Z|1423; Eastern Plaguelands|LVL|46|N|Fourth Mosh'aru Tablet|
T The Lost Tablets of Mosh'aru|QID|5065|M|66.9,24.0|Z|1446; Tanaris|LVL|46|N|To Prospector Ironboot. (location: wiki revision 4955158)|
A The Final Tablets|QID|4788|PRE|5065|M|66.9,24.0|Z|1446; Tanaris|LVL|55|N|From Prospector Ironboot. (location: wiki revision 4955158)|
C The Final Tablets|QID|4788|QO|1|Z|250; Blackrock Spire|LVL|55|N|Fifth Mosh'aru Tablet No coordinates on the wiki; the quest is in Blackrock Spire.|
C The Final Tablets|QID|4788|QO|2|Z|250; Blackrock Spire|LVL|55|N|Sixth Mosh'aru Tablet No coordinates on the wiki; the quest is in Blackrock Spire.|
T The Final Tablets|QID|4788|M|66.9,24.0|Z|1446; Tanaris|LVL|55|N|To Prospector Ironboot. (location: wiki revision 4955158)|
A Confront Yeh'kinya|QID|8181|PRE|4788|M|66.9,24.0|Z|1446; Tanaris|LVL|59|N|From Prospector Ironboot. (location: wiki revision 4955158)|
A The Eye of Zuldazar|QID|8049|Z|233; Zul'Gurub|LVL|60|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Paragons of Power: The Augur's Bracers|QID|8056|Z|233; Zul'Gurub|LVL|58|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Paragons of Power: The Haruspex's Bracers|QID|8057|Z|233; Zul'Gurub|C|Druid|LVL|58|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Paragons of Power: The Demoniac's Wraps|QID|8059|Z|233; Zul'Gurub|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Paragons of Power: The Illusionist's Wraps|QID|8060|Z|233; Zul'Gurub|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Paragons of Power: The Confessor's Wraps|QID|8061|Z|233; Zul'Gurub|C|Priest|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Paragons of Power: The Predator's Bracers|QID|8062|Z|233; Zul'Gurub|LVL|58|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
A Paragons of Power: The Madcap's Bracers|QID|8063|Z|233; Zul'Gurub|LVL|58|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
A Paragons of Power: The Haruspex's Belt|QID|8064|Z|233; Zul'Gurub|LVL|58|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Paragons of Power: The Haruspex's Tunic|QID|8065|Z|233; Zul'Gurub|LVL|58|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Paragons of Power: The Predator's Belt|QID|8066|Z|233; Zul'Gurub|LVL|58|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
A Paragons of Power: The Predator's Mantle|QID|8067|Z|233; Zul'Gurub|LVL|60|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
A Paragons of Power: The Illusionist's Mantle|QID|8068|Z|233; Zul'Gurub|LVL|60|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Paragons of Power: The Illusionist's Robes|QID|8069|Z|233; Zul'Gurub|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Paragons of Power: The Confessor's Bindings|QID|8070|Z|233; Zul'Gurub|C|Priest|LVL|60|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Paragons of Power: The Confessor's Mantle|QID|8071|Z|233; Zul'Gurub|C|Priest|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Paragons of Power: The Madcap's Mantle|QID|8072|Z|233; Zul'Gurub|LVL|58|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
A Paragons of Power: The Madcap's Tunic|QID|8073|Z|233; Zul'Gurub|LVL|58|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
A Paragons of Power: The Augur's Belt|QID|8074|Z|233; Zul'Gurub|LVL|60|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Paragons of Power: The Augur's Hauberk|QID|8075|Z|233; Zul'Gurub|LVL|58|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Paragons of Power: The Demoniac's Mantle|QID|8076|Z|233; Zul'Gurub|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Paragons of Power: The Demoniac's Robes|QID|8077|Z|233; Zul'Gurub|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A The Pebble of Kajaro|QID|8101|Z|233; Zul'Gurub|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A The Pebble of Kajaro|QID|8102|Z|233; Zul'Gurub|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A The Pebble of Kajaro|QID|8103|Z|233; Zul'Gurub|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A The Jewel of Kajaro|QID|8104|Z|233; Zul'Gurub|LVL|60|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Kezan's Taint|QID|8106|Z|233; Zul'Gurub|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Enchanted South Seas Kelp|QID|8110|Z|233; Zul'Gurub|LVL|60|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Enchanted South Seas Kelp|QID|8111|Z|233; Zul'Gurub|LVL|60|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Enchanted South Seas Kelp|QID|8112|Z|233; Zul'Gurub|LVL|60|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Pristine Enchanted South Seas Kelp|QID|8113|Z|233; Zul'Gurub|LVL|60|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Vision of Voodress|QID|8116|Z|233; Zul'Gurub|LVL|60|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Vision of Voodress|QID|8117|Z|233; Zul'Gurub|LVL|60|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Vision of Voodress|QID|8118|Z|233; Zul'Gurub|LVL|60|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
A The Unmarred Vision of Voodress|QID|8119|Z|233; Zul'Gurub|LVL|60|N|From Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Zandalarian Shadow Talisman|QID|8141|Z|233; Zul'Gurub|LVL|60|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
A Zandalarian Shadow Talisman|QID|8142|Z|233; Zul'Gurub|LVL|60|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
A Zandalarian Shadow Talisman|QID|8143|Z|233; Zul'Gurub|LVL|60|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
A Zandalarian Shadow Mastery Talisman|QID|8144|Z|233; Zul'Gurub|LVL|60|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
A The Maelstrom's Tendril|QID|8145|Z|233; Zul'Gurub|LVL|60|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
A The Maelstrom's Tendril|QID|8146|Z|233; Zul'Gurub|LVL|60|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
A The Maelstrom's Tendril|QID|8147|Z|233; Zul'Gurub|LVL|60|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
A Maelstrom's Wrath|QID|8148|Z|233; Zul'Gurub|LVL|60|N|From Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
A The Heart of Hakkar|QID|8183|U|19802|Z|233; Zul'Gurub|LVL|60|N|Starts from the item Heart of Hakkar. (zone only: the wiki's Heart of Hakkar page names where it drops, with no point)|
A A Collection of Heads|QID|8201|Z|233; Zul'Gurub|LVL|58|N|From Exzhal. No coordinates on the wiki; the quest is in Zul'Gurub.|
A A Bijou for Zanza|QID|8240|Z|233; Zul'Gurub|LVL|58|N|From Vinchaxa. No exact spot on the wiki. Vinchaxa is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
D Enter Zul'Gurub|M|54.0,17.6|Z|1434; Stranglethorn Vale|N|The entrance to Zul'Gurub (Northeastern Stranglethorn Vale). (location: Blizzard Map table, where a ghost returns to the instance)|
A Strength of Mount Mugamba|QID|8041|Z|233; Zul'Gurub|LVL|60|N|From Jin'rokh the Breaker. Inside Zul'Gurub.|
T Strength of Mount Mugamba|QID|8041|Z|233; Zul'Gurub|LVL|60|N|To Jin'rokh the Breaker. Inside Zul'Gurub.|
A Strength of Mount Mugamba|QID|8042|Z|233; Zul'Gurub|LVL|60|N|From Jin'rokh the Breaker. Inside Zul'Gurub.|
T Strength of Mount Mugamba|QID|8042|Z|233; Zul'Gurub|LVL|60|N|To Jin'rokh the Breaker. Inside Zul'Gurub.|
A Strength of Mount Mugamba|QID|8043|Z|233; Zul'Gurub|LVL|60|N|From Jin'rokh the Breaker. Inside Zul'Gurub.|
T Strength of Mount Mugamba|QID|8043|Z|233; Zul'Gurub|LVL|60|N|To Jin'rokh the Breaker. Inside Zul'Gurub.|
A The Rage of Mugamba|QID|8044|Z|233; Zul'Gurub|LVL|60|N|From Jin'rokh the Breaker. Inside Zul'Gurub.|
T The Rage of Mugamba|QID|8044|Z|233; Zul'Gurub|LVL|60|N|To Jin'rokh the Breaker. Inside Zul'Gurub.|
A The Heathen's Brand|QID|8045|Z|233; Zul'Gurub|LVL|60|N|From Jin'rokh the Breaker. Inside Zul'Gurub.|
T The Heathen's Brand|QID|8045|Z|233; Zul'Gurub|LVL|60|N|To Jin'rokh the Breaker. Inside Zul'Gurub.|
A The Heathen's Brand|QID|8046|Z|233; Zul'Gurub|LVL|60|N|From Jin'rokh the Breaker. Inside Zul'Gurub.|
T The Heathen's Brand|QID|8046|Z|233; Zul'Gurub|LVL|60|N|To Jin'rokh the Breaker. Inside Zul'Gurub.|
A The Heathen's Brand|QID|8047|Z|233; Zul'Gurub|LVL|60|N|From Jin'rokh the Breaker. Inside Zul'Gurub.|
T The Heathen's Brand|QID|8047|Z|233; Zul'Gurub|LVL|60|N|To Jin'rokh the Breaker. Inside Zul'Gurub.|
A The Hero's Brand|QID|8048|Z|233; Zul'Gurub|LVL|60|N|From Jin'rokh the Breaker. Inside Zul'Gurub.|
T The Hero's Brand|QID|8048|Z|233; Zul'Gurub|LVL|60|N|To Jin'rokh the Breaker. Inside Zul'Gurub.|
A Paragons of Power: The Freethinker's Armguards|QID|8053|Z|233; Zul'Gurub|LVL|58|N|From Jin'rokh the Breaker. Inside Zul'Gurub.|
C Paragons of Power: The Freethinker's Armguards|QID|8053|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Bindings (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Freethinker's Armguards|QID|8053|QO|2|Z|233; Zul'Gurub|LVL|58|N|Zandalar Tribe (). Inside Zul'Gurub.|
T Paragons of Power: The Freethinker's Armguards|QID|8053|Z|233; Zul'Gurub|LVL|58|N|To Jin'rokh the Breaker. No exact spot on the wiki. Jin'rokh the Breaker is located on Yojamba Isle, Stranglethorn Vale.|
A Paragons of Power: The Freethinker's Belt|QID|8054|Z|233; Zul'Gurub|LVL|60|N|From Jin'rokh the Breaker. Inside Zul'Gurub.|
C Paragons of Power: The Freethinker's Belt|QID|8054|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|60|N|Primal Hakkari Shawl (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Freethinker's Belt|QID|8054|QO|2|Z|233; Zul'Gurub|LVL|60|N|with Zandalar Tribe. Inside Zul'Gurub.|
T Paragons of Power: The Freethinker's Belt|QID|8054|Z|233; Zul'Gurub|LVL|60|N|To Jin'rokh the Breaker. No exact spot on the wiki. Jin'rokh the Breaker is located on Yojamba Isle, Stranglethorn Vale.|
A Paragons of Power: The Freethinker's Breastplate|QID|8055|Z|233; Zul'Gurub|LVL|60|N|From Jin'rokh the Breaker. Inside Zul'Gurub.|
C Paragons of Power: The Freethinker's Breastplate|QID|8055|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|60|N|Primal Hakkari Tabard (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Freethinker's Breastplate|QID|8055|QO|2|Z|233; Zul'Gurub|LVL|60|N|Zandalar Tribe (Revered). Inside Zul'Gurub.|
T Paragons of Power: The Freethinker's Breastplate|QID|8055|Z|233; Zul'Gurub|LVL|60|N|To Jin'rokh the Breaker. No exact spot on the wiki. Jin'rokh the Breaker is located on Yojamba Isle, Stranglethorn Vale.|
C Paragons of Power: The Augur's Bracers|QID|8056|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Armsplint (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Augur's Bracers|QID|8056|QO|2|Z|233; Zul'Gurub|LVL|58|N|Zandalar Tribe (Friendly). Inside Zul'Gurub.|
C Paragons of Power: The Haruspex's Bracers|QID|8057|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|C|Druid|LVL|58|N|Primal Hakkari Stanchion (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Haruspex's Bracers|QID|8057|QO|2|Z|233; Zul'Gurub|C|Druid|LVL|58|N|Zandalar Tribe (). Inside Zul'Gurub.|
A Paragons of Power: The Vindicator's Armguards|QID|8058|Z|233; Zul'Gurub|LVL|58|N|From Jin'rokh the Breaker. Inside Zul'Gurub.|
C Paragons of Power: The Vindicator's Armguards|QID|8058|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Armsplint (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Vindicator's Armguards|QID|8058|QO|2|Z|233; Zul'Gurub|LVL|58|N|Zandalar Tribe (). Inside Zul'Gurub.|
T Paragons of Power: The Vindicator's Armguards|QID|8058|Z|233; Zul'Gurub|LVL|58|N|To Jin'rokh the Breaker. No exact spot on the wiki. Jin'rokh the Breaker is located on Yojamba Isle, Stranglethorn Vale.|
C Paragons of Power: The Demoniac's Wraps|QID|8059|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Stanchion (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Demoniac's Wraps|QID|8059|QO|2|Z|233; Zul'Gurub|LVL|58|N|Zandalar Tribe (Friendly). Inside Zul'Gurub.|
C Paragons of Power: The Illusionist's Wraps|QID|8060|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Bindings (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Illusionist's Wraps|QID|8060|QO|2|Z|233; Zul'Gurub|LVL|58|N|Zandalar Tribe (Friendly). Inside Zul'Gurub.|
C Paragons of Power: The Confessor's Wraps|QID|8061|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|C|Priest|LVL|58|N|Primal Hakkari Stanchion (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Confessor's Wraps|QID|8061|QO|2|Z|233; Zul'Gurub|C|Priest|LVL|58|N|Zandalar Tribe (). Inside Zul'Gurub.|
C Paragons of Power: The Predator's Bracers|QID|8062|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Bindings (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Predator's Bracers|QID|8062|QO|2|Z|233; Zul'Gurub|LVL|58|N|Zandalar Tribe (Friendly). Inside Zul'Gurub.|
C Paragons of Power: The Madcap's Bracers|QID|8063|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Armsplint (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Madcap's Bracers|QID|8063|QO|2|Z|233; Zul'Gurub|LVL|58|N|Zandalar Tribe (Friendly). Inside Zul'Gurub.|
C Paragons of Power: The Haruspex's Belt|QID|8064|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Sash (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Haruspex's Belt|QID|8064|QO|2|Z|233; Zul'Gurub|LVL|58|N|Zandalar Tribe (). Inside Zul'Gurub.|
C Paragons of Power: The Haruspex's Tunic|QID|8065|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Tabard (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Haruspex's Tunic|QID|8065|QO|2|Z|233; Zul'Gurub|LVL|58|N|Zandalar Tribe (Revered). Inside Zul'Gurub.|
C Paragons of Power: The Predator's Belt|QID|8066|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Shawl (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Predator's Belt|QID|8066|QO|2|Z|233; Zul'Gurub|LVL|58|N|Zandalar Tribe (Honored). Inside Zul'Gurub.|
C Paragons of Power: The Predator's Mantle|QID|8067|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|60|N|Primal Hakkari Aegis (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Predator's Mantle|QID|8067|QO|2|Z|233; Zul'Gurub|LVL|60|N|with Zandalar Tribe. Inside Zul'Gurub.|
C Paragons of Power: The Illusionist's Mantle|QID|8068|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|60|N|Primal Hakkari Shawl (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Illusionist's Mantle|QID|8068|QO|2|Z|233; Zul'Gurub|LVL|60|N|with Zandalar Tribe. Inside Zul'Gurub.|
C Paragons of Power: The Illusionist's Robes|QID|8069|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Kossack (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Illusionist's Robes|QID|8069|QO|2|Z|233; Zul'Gurub|LVL|58|N|Zandalar Tribe (Revered). Inside Zul'Gurub.|
C Paragons of Power: The Confessor's Bindings|QID|8070|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|C|Priest|LVL|60|N|Primal Hakkari Sash (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Confessor's Bindings|QID|8070|QO|2|Z|233; Zul'Gurub|C|Priest|LVL|60|N|Zandalar Tribe (). Inside Zul'Gurub.|
C Paragons of Power: The Confessor's Mantle|QID|8071|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|C|Priest|LVL|58|N|Primal Hakkari Aegis (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Confessor's Mantle|QID|8071|QO|2|Z|233; Zul'Gurub|C|Priest|LVL|58|N|Zandalar Tribe (Revered). Inside Zul'Gurub.|
C Paragons of Power: The Madcap's Mantle|QID|8072|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Girdle (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Madcap's Mantle|QID|8072|QO|2|Z|233; Zul'Gurub|LVL|58|N|Zandalar Tribe (Honored). Inside Zul'Gurub.|
C Paragons of Power: The Madcap's Tunic|QID|8073|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Aegis (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Madcap's Tunic|QID|8073|QO|2|Z|233; Zul'Gurub|LVL|58|N|Zandalar Tribe (). Inside Zul'Gurub.|
C Paragons of Power: The Augur's Belt|QID|8074|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|60|N|Primal Hakkari Girdle (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Augur's Belt|QID|8074|QO|2|Z|233; Zul'Gurub|LVL|60|N|with Zandalar Tribe. Inside Zul'Gurub.|
C Paragons of Power: The Augur's Hauberk|QID|8075|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Tabard (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Augur's Hauberk|QID|8075|QO|2|Z|233; Zul'Gurub|LVL|58|N|Zandalar Tribe (Revered). Inside Zul'Gurub.|
C Paragons of Power: The Demoniac's Mantle|QID|8076|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Sash (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Demoniac's Mantle|QID|8076|QO|2|Z|233; Zul'Gurub|LVL|58|N|Zandalar Tribe (Honored). Inside Zul'Gurub.|
C Paragons of Power: The Demoniac's Robes|QID|8077|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Kossack (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Demoniac's Robes|QID|8077|QO|2|Z|233; Zul'Gurub|LVL|58|N|Zandalar Tribe (Revered). Inside Zul'Gurub.|
A Paragons of Power: The Vindicator's Belt|QID|8078|Z|233; Zul'Gurub|LVL|58|N|From Jin'rokh the Breaker. Inside Zul'Gurub.|
C Paragons of Power: The Vindicator's Belt|QID|8078|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|58|N|Primal Hakkari Girdle (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Vindicator's Belt|QID|8078|QO|2|Z|233; Zul'Gurub|LVL|58|N|Zandalar Tribe (Honored). Inside Zul'Gurub.|
T Paragons of Power: The Vindicator's Belt|QID|8078|Z|233; Zul'Gurub|LVL|58|N|To Jin'rokh the Breaker. No exact spot on the wiki. Jin'rokh the Breaker is located on Yojamba Isle, Stranglethorn Vale.|
A Paragons of Power: The Vindicator's Breastplate|QID|8079|Z|233; Zul'Gurub|LVL|60|N|From Jin'rokh the Breaker. Inside Zul'Gurub.|
C Paragons of Power: The Vindicator's Breastplate|QID|8079|QO|1|M|59.9,18.7|Z|1434; Stranglethorn Vale|LVL|60|N|Primal Hakkari Kossack (location: Blizzard map data for Zul'Gurub; High Priestess Jeklik (tactics)'s own page has no point)|
C Paragons of Power: The Vindicator's Breastplate|QID|8079|QO|2|Z|233; Zul'Gurub|LVL|60|N|with Zandalar Tribe. Inside Zul'Gurub.|
T Paragons of Power: The Vindicator's Breastplate|QID|8079|Z|233; Zul'Gurub|LVL|60|N|To Jin'rokh the Breaker. No exact spot on the wiki. Jin'rokh the Breaker is located on Yojamba Isle, Stranglethorn Vale.|
C The Pebble of Kajaro|QID|8102|QO|1|Z|233; Zul'Gurub|LVL|58|N|Pebble of Kajaro (Friendly). Inside Zul'Gurub.|
C The Pebble of Kajaro|QID|8103|QO|1|Z|233; Zul'Gurub|LVL|58|N|Pebble of Kajaro (Honored) - the honored version of the necklace. Inside Zul'Gurub.|
C The Jewel of Kajaro|QID|8104|QO|1|Z|233; Zul'Gurub|LVL|60|N|Pebble of Kajaro (Revered). Inside Zul'Gurub.|
C Maelstrom's Wrath|QID|8148|QO|1|Z|233; Zul'Gurub|LVL|60|N|Maelstrom's Tendril (revered). Inside Zul'Gurub.|
C A Collection of Heads|QID|8201|QO|1|U|19883|Z|233; Zul'Gurub|LVL|58|N|Gurubashi Head Collection. Inside Zul'Gurub.|
A Nat's Measuring Tape|QID|8227|M|57.4,31.1|Z|233; Zul'Gurub|LVL|59|N|From Battered Tackle Box. No exact spot on the wiki. Battered Tackle Box is located at Pagle's Pointe in Zul'Gurub. (location: cmangos/tbc-db spawn of object 180366)|
C A Bijou for Zanza|QID|8240|LVL|58|Z|233; Zul'Gurub|N|Destroy any one of the Hakkari Bijous found in Zul'Gurub at the Altar of Zanza on Yojamba Isle. When done, speak with Vinchaxa nearby.|
T Confront Yeh'kinya|QID|8181|M|67.0,22.4|Z|1446; Tanaris|LVL|59|N|To Yeh'kinya.|
T The Eye of Zuldazar|QID|8049|Z|233; Zul'Gurub|LVL|60|N|To Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
T Paragons of Power: The Augur's Bracers|QID|8056|Z|233; Zul'Gurub|LVL|58|N|To Maywiki of Zuldazar. No exact spot on the wiki. Maywiki of Zuldazar is located on Yojamba Isle, Stranglethorn Vale.|
T Paragons of Power: The Haruspex's Bracers|QID|8057|Z|233; Zul'Gurub|C|Druid|LVL|58|N|To Maywiki of Zuldazar. No exact spot on the wiki. Maywiki of Zuldazar is located on Yojamba Isle, Stranglethorn Vale.|
T Paragons of Power: The Demoniac's Wraps|QID|8059|Z|233; Zul'Gurub|LVL|58|N|To Al'tabim the All-Seeing. No exact spot on the wiki. Al'tabim the All-Seeing is located on Yojamba Isle, Stranglethorn Vale.|
T Paragons of Power: The Illusionist's Wraps|QID|8060|Z|233; Zul'Gurub|LVL|58|N|To Al'tabim the All-Seeing. No exact spot on the wiki. Al'tabim the All-Seeing is located on Yojamba Isle, Stranglethorn Vale.|
T Paragons of Power: The Confessor's Wraps|QID|8061|Z|233; Zul'Gurub|C|Priest|LVL|58|N|To Al'tabim the All-Seeing. No exact spot on the wiki. Al'tabim the All-Seeing is located on Yojamba Isle, Stranglethorn Vale.|
T Paragons of Power: The Predator's Bracers|QID|8062|Z|233; Zul'Gurub|LVL|58|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
T Paragons of Power: The Madcap's Bracers|QID|8063|Z|233; Zul'Gurub|LVL|58|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
T Paragons of Power: The Haruspex's Belt|QID|8064|Z|233; Zul'Gurub|LVL|58|N|To Maywiki of Zuldazar. No exact spot on the wiki. Maywiki of Zuldazar is located on Yojamba Isle, Stranglethorn Vale.|
T Paragons of Power: The Haruspex's Tunic|QID|8065|Z|233; Zul'Gurub|LVL|58|N|To Maywiki of Zuldazar. No exact spot on the wiki. Maywiki of Zuldazar is located on Yojamba Isle, Stranglethorn Vale.|
T Paragons of Power: The Predator's Belt|QID|8066|Z|233; Zul'Gurub|LVL|58|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
T Paragons of Power: The Predator's Mantle|QID|8067|Z|233; Zul'Gurub|LVL|60|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
T Paragons of Power: The Illusionist's Mantle|QID|8068|Z|233; Zul'Gurub|LVL|60|N|To Al'tabim the All-Seeing. No exact spot on the wiki. Al'tabim the All-Seeing is located on Yojamba Isle, Stranglethorn Vale.|
T Paragons of Power: The Illusionist's Robes|QID|8069|Z|233; Zul'Gurub|LVL|58|N|To Al'tabim the All-Seeing. No exact spot on the wiki. Al'tabim the All-Seeing is located on Yojamba Isle, Stranglethorn Vale.|
T Paragons of Power: The Confessor's Bindings|QID|8070|Z|233; Zul'Gurub|C|Priest|LVL|60|N|To Al'tabim the All-Seeing. No exact spot on the wiki. Al'tabim the All-Seeing is located on Yojamba Isle, Stranglethorn Vale.|
T Paragons of Power: The Confessor's Mantle|QID|8071|Z|233; Zul'Gurub|C|Priest|LVL|58|N|To Al'tabim the All-Seeing. No exact spot on the wiki. Al'tabim the All-Seeing is located on Yojamba Isle, Stranglethorn Vale.|
T Paragons of Power: The Madcap's Mantle|QID|8072|Z|233; Zul'Gurub|LVL|58|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
T Paragons of Power: The Madcap's Tunic|QID|8073|Z|233; Zul'Gurub|LVL|58|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
T Paragons of Power: The Augur's Belt|QID|8074|Z|233; Zul'Gurub|LVL|60|N|To Maywiki of Zuldazar. No exact spot on the wiki. Maywiki of Zuldazar is located on Yojamba Isle, Stranglethorn Vale.|
T Paragons of Power: The Augur's Hauberk|QID|8075|Z|233; Zul'Gurub|LVL|58|N|To Maywiki of Zuldazar. No exact spot on the wiki. Maywiki of Zuldazar is located on Yojamba Isle, Stranglethorn Vale.|
T Paragons of Power: The Demoniac's Mantle|QID|8076|Z|233; Zul'Gurub|LVL|58|N|To Al'tabim the All-Seeing. No exact spot on the wiki. Al'tabim the All-Seeing is located on Yojamba Isle, Stranglethorn Vale.|
T Paragons of Power: The Demoniac's Robes|QID|8077|Z|233; Zul'Gurub|LVL|58|N|To Al'tabim the All-Seeing. No exact spot on the wiki. Al'tabim the All-Seeing is located on Yojamba Isle, Stranglethorn Vale.|
T The Pebble of Kajaro|QID|8101|Z|233; Zul'Gurub|LVL|58|N|To Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
T The Pebble of Kajaro|QID|8102|Z|233; Zul'Gurub|LVL|58|N|To Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
T The Pebble of Kajaro|QID|8103|Z|233; Zul'Gurub|LVL|58|N|To Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
T The Jewel of Kajaro|QID|8104|Z|233; Zul'Gurub|LVL|60|N|To Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
T Kezan's Taint|QID|8106|Z|233; Zul'Gurub|LVL|58|N|To Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
T Enchanted South Seas Kelp|QID|8110|Z|233; Zul'Gurub|LVL|60|N|To Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
T Enchanted South Seas Kelp|QID|8111|Z|233; Zul'Gurub|LVL|60|N|To Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
T Enchanted South Seas Kelp|QID|8112|Z|233; Zul'Gurub|LVL|60|N|To Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
T Pristine Enchanted South Seas Kelp|QID|8113|Z|233; Zul'Gurub|LVL|60|N|To Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
T Vision of Voodress|QID|8116|Z|233; Zul'Gurub|LVL|60|N|To Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
T Vision of Voodress|QID|8117|Z|233; Zul'Gurub|LVL|60|N|To Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
T Vision of Voodress|QID|8118|Z|233; Zul'Gurub|LVL|60|N|To Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
T The Unmarred Vision of Voodress|QID|8119|Z|233; Zul'Gurub|LVL|60|N|To Maywiki of Zuldazar. No coordinates on the wiki; the quest is in Zul'Gurub.|
T Zandalarian Shadow Talisman|QID|8141|Z|233; Zul'Gurub|LVL|60|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
T Zandalarian Shadow Talisman|QID|8142|Z|233; Zul'Gurub|LVL|60|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
T Zandalarian Shadow Talisman|QID|8143|Z|233; Zul'Gurub|LVL|60|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
T Zandalarian Shadow Mastery Talisman|QID|8144|Z|233; Zul'Gurub|LVL|60|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
T The Maelstrom's Tendril|QID|8145|Z|233; Zul'Gurub|LVL|60|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
T The Maelstrom's Tendril|QID|8146|Z|233; Zul'Gurub|LVL|60|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
T The Maelstrom's Tendril|QID|8147|Z|233; Zul'Gurub|LVL|60|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
T Maelstrom's Wrath|QID|8148|Z|233; Zul'Gurub|LVL|60|N|To Falthir the Sightless. No exact spot on the wiki. Falthir the Sightless is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
T The Heart of Hakkar|QID|8183|M|14.0,15.4|Z|1434; Stranglethorn Vale|LVL|60|N|To Molthor. (location: wiki revision 5191168)|
T A Collection of Heads|QID|8201|Z|233; Zul'Gurub|LVL|58|N|To Exzhal. No exact spot on the wiki. String 5 Channeler's Heads, then return the Collection of Troll Heads to Exzhal on Yojamba Isle.|
T A Bijou for Zanza|QID|8240|Z|233; Zul'Gurub|LVL|58|N|To Vinchaxa. No exact spot on the wiki. Vinchaxa is a Zandalari troll quest giver located on Yojamba Isle in Stranglethorn Vale.|
T Nat's Measuring Tape|QID|8227|M|59.0,60.0|Z|1445; Dustwallow Marsh|LVL|59|N|To Nat Pagle. (location: wiki revision 433882)|
A The Eye of Zuldazar|QID|8050|PRE|8049|Z|233; Zul'Gurub|LVL|60|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Kezan's Taint|QID|8107|PRE|8106|Z|233; Zul'Gurub|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
T The Eye of Zuldazar|QID|8050|Z|233; Zul'Gurub|LVL|60|N|To Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
T Kezan's Taint|QID|8107|Z|233; Zul'Gurub|LVL|58|N|To Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A The Eye of Zuldazar|QID|8051|PRE|8050|Z|233; Zul'Gurub|LVL|60|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Kezan's Taint|QID|8108|PRE|8107|Z|233; Zul'Gurub|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
T The Eye of Zuldazar|QID|8051|Z|233; Zul'Gurub|LVL|60|N|To Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
T Kezan's Taint|QID|8108|Z|233; Zul'Gurub|LVL|58|N|To Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A The All-Seeing Eye of Zuldazar|QID|8052|PRE|8051|Z|233; Zul'Gurub|LVL|60|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A Kezan's Unstoppable Taint|QID|8109|PRE|8108|Z|233; Zul'Gurub|LVL|58|N|From Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
D Enter Zul'Gurub again|M|54.0,17.6|Z|1434; Stranglethorn Vale|N|The entrance to Zul'Gurub (Northeastern Stranglethorn Vale). (location: Blizzard Map table, where a ghost returns to the instance)|
C The All-Seeing Eye of Zuldazar|QID|8052|QO|1|Z|233; Zul'Gurub|LVL|60|N|The Eye of Zuldazar (Revered). Inside Zul'Gurub.|
T The All-Seeing Eye of Zuldazar|QID|8052|Z|233; Zul'Gurub|LVL|60|N|To Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
T Kezan's Unstoppable Taint|QID|8109|Z|233; Zul'Gurub|LVL|58|N|To Al'tabim the All-Seeing. No coordinates on the wiki; the quest is in Zul'Gurub.|
A The Hand of Rastakhan|QID|8182|PRE|8181|M|66.9,24.0|Z|1446; Tanaris|LVL|40|N|From Prospector Ironboot. (location: wiki revision 4955158)|
T The Hand of Rastakhan|QID|8182|M|14.0,15.4|Z|1434; Stranglethorn Vale|LVL|40|N|To Molthor. (location: wiki revision 5191168)|
]==] })
R({ id="dungeon:tbc:blackwing-lair:Alliance", name="Blackwing Lair (Alliance)", type="Dungeons", folder="Classic Raids", folderOrder=1, instance="Raid", zone=1428, faction="Alliance", minlevel=60, maxlevel=70, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Mor'zul Bloodbringer|QID|7562|M|25.7,77.7|Z|1453; Stormwind City|C|Warlock|LVL|60|N|From Spackle Thornberry. No exact spot on the wiki. Spackle Thornberry is a gnome warlock located in the cellar of the Slaughtered Lamb pub in the Mage Quarter in Stormwind City. (location: cmangos/tbc-db spawn of npc 5520)|
T Mor'zul Bloodbringer|QID|7562|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|To Mor'zul Bloodbringer.|
A Rage of Blood|QID|7563|PRE|7562|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|58|N|From Mor'zul Bloodbringer.|
C Rage of Blood|QID|7563|QO|1|L|18590 30|M|28.4,38.4|Z|1452; Winterspring|C|Warlock|LVL|58|N|Raging Beast's Blood (30)|
T Rage of Blood|QID|7563|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|58|N|To Mor'zul Bloodbringer.|
A Wildeyes|QID|7564|PRE|7563|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|58|N|From Mor'zul Bloodbringer.|
T Wildeyes|QID|7564|M|17.3,29.9|Z|1428; Burning Steppes|C|Warlock|LVL|58|N|To Gorzeeki Wildeyes. (location: the wiki's Altar of Storms (Burning Steppes) page; Gorzeeki Wildeyes's own page has no point)|
A What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C What Tomorrow Brings|QID|8286|QO|1|Z|1451; Silithus|LVL|60|N|Discover the Brood of Nozdormu No coordinates on the wiki; the quest is in Silithus.|
T What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Breastplate of the Chromatic Flight|QID|5166|M|39.4,66.7|Z|1422; Western Plaguelands|LVL|57|N|From Catalogue of the Wayward.|
A Legplates of the Chromatic Defier|QID|5167|M|39.4,66.7|Z|1422; Western Plaguelands|LVL|59|N|From Catalogue of the Wayward.|
A Doomsday Candle|QID|7628|PRE|7564|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|From Mor'zul Bloodbringer.|
A Only One May Rise|QID|8288|PRE|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A The Good News and The Bad News|QID|8728|M|65.3,18.6|Z|1446; Tanaris|LVL|60|N|From Narain Soothfancy.|
C Breastplate of the Chromatic Flight|QID|5166|QO|1|M|53.0,64.2|Z|1422; Western Plaguelands|LVL|57|N|Chromatic Carapace. No exact spot on the wiki. Comes from Gyth. The wiki lists Gyth at Hall of Blackhand, Upper Blackrock Spire. (location: community quest database spawn of object 176213, drops item 12938)|
C Breastplate of the Chromatic Flight|QID|5166|QO|3|L|12938 10|M|53.0,64.2|Z|1422; Western Plaguelands|LVL|57|N|Blood of Heroes (10) No coordinates on the wiki; the quest is in Western Plaguelands. (location: community quest database spawn of object 176213, drops item 12938)|
C Breastplate of the Chromatic Flight|QID|5166|QO|4|L|12735 10|M|30.8,16.2|Z|1423; Eastern Plaguelands|LVL|57|N|Frayed Abomination Stitching#Classic (10)|
C Legplates of the Chromatic Defier|QID|5167|QO|1|M|53.0,64.2|Z|1422; Western Plaguelands|LVL|59|N|Chromatic Carapace. No exact spot on the wiki. Comes from Gyth. The wiki lists Gyth at Hall of Blackhand, Upper Blackrock Spire. (location: community quest database spawn of object 176213, drops item 12938)|
C Legplates of the Chromatic Defier|QID|5167|QO|3|L|12938 10|M|53.0,64.2|Z|1422; Western Plaguelands|LVL|59|N|Blood of Heroes (10) No coordinates on the wiki; the quest is in Western Plaguelands. (location: community quest database spawn of object 176213, drops item 12938)|
C Legplates of the Chromatic Defier|QID|5167|QO|4|L|12753 5|M|53.0,64.2|Z|1422; Western Plaguelands|LVL|59|N|Skin of Shadow (5). No exact spot on the wiki. Comes from The Ravenian. The Ravenian is an elite wight mini-boss found in Scholomance. (location: community quest database spawn of object 176213, drops item 12938)|
C The Good News and The Bad News|QID|8728|QO|1|L|12360 20|M|50.0,26.0|Z|1446; Tanaris|LVL|60|N|Arcanite Bar (20)|
C The Good News and The Bad News|QID|8728|QO|2|L|12361 10|M|50.0,81.6|Z|1449; Un'Goro Crater|LVL|60|N|Blue Sapphire (10)|
C The Good News and The Bad News|QID|8728|QO|3|L|12800 10|M|50.0,81.6|Z|1449; Un'Goro Crater|LVL|60|N|Azerothian Diamond (10)|
D Enter Blackwing Lair|M|32.5,32.4|Z|1428; Burning Steppes|N|The entrance to Blackwing Lair (Upper Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
A The Lord of Blackrock|QID|7781|U|19003|M|75.8,88.7|Z|287; Blackwing Lair|FACTION|Alliance|N|From Head of Nefarian; the item Head of Nefarian starts it too. (point: the wiki's Nefarian (tactics) page)|
C Breastplate of the Chromatic Flight|QID|5166|QO|2|L|12607 10|M|47.6,64.7|Z|287; Blackwing Lair|LVL|57|N|Brilliant Chromatic Scale (10)|
C Legplates of the Chromatic Defier|QID|5167|QO|2|L|12607 10|M|47.6,64.7|Z|287; Blackwing Lair|LVL|59|N|Brilliant Chromatic Scale (10)|
C Doomsday Candle|QID|7628|QO|1|L|15416 3|Z|287; Blackwing Lair|C|Warlock|LVL|60|N|Black Dragonscale (3). Inside Blackwing Lair.|
C Only One May Rise|QID|8288|QO|1|M|48.5,57.5|Z|287; Blackwing Lair|LVL|60|N|Head of the Broodlord Lashlayer|
C The Good News and The Bad News|QID|8728|QO|4|L|18562 10|M|30.4,44.9|Z|287; Blackwing Lair|LVL|60|N|Elementium Ingot (10)|
T Breastplate of the Chromatic Flight|QID|5166|M|39.5,66.9|Z|1422; Western Plaguelands|LVL|57|N|To Jeziba.|
T Legplates of the Chromatic Defier|QID|5167|M|39.5,66.9|Z|1422; Western Plaguelands|LVL|59|N|To Jeziba.|
T Doomsday Candle|QID|7628|M|17.3,29.9|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|To Gorzeeki Wildeyes. (location: the wiki's Altar of Storms (Burning Steppes) page; Gorzeeki Wildeyes's own page has no point)|
T Only One May Rise|QID|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
T The Good News and The Bad News|QID|8728|M|65.3,18.6|Z|1446; Tanaris|LVL|60|N|To Narain Soothfancy.|
T The Lord of Blackrock|QID|7781|M|78.2,18.0|Z|1453; Stormwind City|FACTION|Alliance|N|To Grand Admiral Jes-Tereth. (location: server spawn data and community quest database agree)|
A The Path of the Righteous|QID|8301|PRE|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C The Path of the Righteous|QID|8301|QO|1|L|20384 200|U|20402|M|27.9,61.8|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|Silithid Carapace Fragment (200) No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 11727, drops item 20384)|
T The Path of the Righteous|QID|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Anachronos|QID|8303|PRE|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
T Anachronos|QID|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Anachronos.|
A Long Forgotten Memories|QID|8305|PRE|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|From Anachronos.|
C Long Forgotten Memories|QID|8305|LVL|60|FACTION|Alliance|N|Locate the Crystalline Tear in Silithus and gaze into its depths.|
T Long Forgotten Memories|QID|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|To Crystalline Tear.|
A A Pawn on the Eternal Board|QID|8519|PRE|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|From Crystalline Tear.|
C A Pawn on the Eternal Board|QID|8519|QO|1|M|29.0,92.1|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|The War of the Shifting Sands No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of quest area 8519)|
T A Pawn on the Eternal Board|QID|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Anachronos.|
A The Charge of the Dragonflights|QID|8555|PRE|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|From Anachronos.|
T The Charge of the Dragonflights|QID|8555|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Anachronos.|
D Enter Blackwing Lair again|M|32.5,32.4|Z|1428; Burning Steppes|N|The entrance to Blackwing Lair (Upper Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
A Nefarius's Corruption|QID|8730|PRE|8555|M|34.5,27.8|Z|287; Blackwing Lair|LVL|60|FACTION|Alliance|N|From Vaelastrasz the Corrupt.|
C Nefarius's Corruption|QID|8730|QO|1|Z|287; Blackwing Lair|LVL|60|FACTION|Alliance|N|Red Scepter Shard. Inside Blackwing Lair.|
T Nefarius's Corruption|QID|8730|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Anachronos.|
A The Lord of Blackrock|QID|7782|PRE|7781|M|78.2,18.0|Z|1453; Stormwind City|FACTION|Alliance|N|From Grand Admiral Jes-Tereth. (location: server spawn data and community quest database agree)|
C The Lord of Blackrock|QID|7782|FACTION|Alliance|N|Venture to the Valley of Heroes in Stormwind City and speak with Field Marshal Stonebridge.|
T The Lord of Blackrock|QID|7782|M|66.8,72.5|Z|1453; Stormwind City|FACTION|Alliance|N|To Field Marshal Stonebridge.|
A Arcanite|QID|7630|PRE|7626;7627;7628|M|17.3,29.9|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|From Gorzeeki Wildeyes. (location: the wiki's Altar of Storms (Burning Steppes) page; Gorzeeki Wildeyes's own page has no point)|
C Arcanite|QID|7630|QO|1|M|50.0,26.0|Z|1446; Tanaris|C|Warlock|LVL|60|N|Arcanite Bar|
T Arcanite|QID|7630|M|17.3,29.9|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|To Gorzeeki Wildeyes. (location: the wiki's Altar of Storms (Burning Steppes) page; Gorzeeki Wildeyes's own page has no point)|
A The Wrath of Neptulon|QID|8729|PRE|8728|M|65.3,18.6|Z|1446; Tanaris|LVL|60|N|From Narain Soothfancy.|
C The Wrath of Neptulon|QID|8729|QO|1|U|21136|M|65.0,55.0|Z|1447; Azshara|LVL|60|N|Blue Scepter Shard|
T The Wrath of Neptulon|QID|8729|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
]==] })
R({ id="dungeon:tbc:blackwing-lair:Horde", name="Blackwing Lair (Horde)", type="Dungeons", folder="Classic Raids", folderOrder=1, instance="Raid", zone=1428, faction="Horde", minlevel=60, maxlevel=70, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Mor'zul Bloodbringer|QID|7562|M|25.7,77.7|Z|1453; Stormwind City|C|Warlock|LVL|60|N|From Spackle Thornberry. No exact spot on the wiki. Spackle Thornberry is a gnome warlock located in the cellar of the Slaughtered Lamb pub in the Mage Quarter in Stormwind City. (location: cmangos/tbc-db spawn of npc 5520)|
T Mor'zul Bloodbringer|QID|7562|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|To Mor'zul Bloodbringer.|
A Rage of Blood|QID|7563|PRE|7562|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|58|N|From Mor'zul Bloodbringer.|
C Rage of Blood|QID|7563|QO|1|L|18590 30|M|28.4,38.4|Z|1452; Winterspring|C|Warlock|LVL|58|N|Raging Beast's Blood (30)|
T Rage of Blood|QID|7563|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|58|N|To Mor'zul Bloodbringer.|
A Wildeyes|QID|7564|PRE|7563|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|58|N|From Mor'zul Bloodbringer.|
T Wildeyes|QID|7564|M|17.3,29.9|Z|1428; Burning Steppes|C|Warlock|LVL|58|N|To Gorzeeki Wildeyes. (location: the wiki's Altar of Storms (Burning Steppes) page; Gorzeeki Wildeyes's own page has no point)|
A What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C What Tomorrow Brings|QID|8286|QO|1|Z|1451; Silithus|LVL|60|N|Discover the Brood of Nozdormu No coordinates on the wiki; the quest is in Silithus.|
T What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Breastplate of the Chromatic Flight|QID|5166|M|39.4,66.7|Z|1422; Western Plaguelands|LVL|57|N|From Catalogue of the Wayward.|
A Legplates of the Chromatic Defier|QID|5167|M|39.4,66.7|Z|1422; Western Plaguelands|LVL|59|N|From Catalogue of the Wayward.|
A Doomsday Candle|QID|7628|PRE|7564|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|From Mor'zul Bloodbringer.|
A Only One May Rise|QID|8288|PRE|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A The Good News and The Bad News|QID|8728|M|65.3,18.6|Z|1446; Tanaris|LVL|60|N|From Narain Soothfancy.|
C Breastplate of the Chromatic Flight|QID|5166|QO|1|M|53.0,64.2|Z|1422; Western Plaguelands|LVL|57|N|Chromatic Carapace. No exact spot on the wiki. Comes from Gyth. The wiki lists Gyth at Hall of Blackhand, Upper Blackrock Spire. (location: community quest database spawn of object 176213, drops item 12938)|
C Breastplate of the Chromatic Flight|QID|5166|QO|3|L|12938 10|M|53.0,64.2|Z|1422; Western Plaguelands|LVL|57|N|Blood of Heroes (10) No coordinates on the wiki; the quest is in Western Plaguelands. (location: community quest database spawn of object 176213, drops item 12938)|
C Breastplate of the Chromatic Flight|QID|5166|QO|4|L|12735 10|M|30.8,16.2|Z|1423; Eastern Plaguelands|LVL|57|N|Frayed Abomination Stitching#Classic (10)|
C Legplates of the Chromatic Defier|QID|5167|QO|1|M|53.0,64.2|Z|1422; Western Plaguelands|LVL|59|N|Chromatic Carapace. No exact spot on the wiki. Comes from Gyth. The wiki lists Gyth at Hall of Blackhand, Upper Blackrock Spire. (location: community quest database spawn of object 176213, drops item 12938)|
C Legplates of the Chromatic Defier|QID|5167|QO|3|L|12938 10|M|53.0,64.2|Z|1422; Western Plaguelands|LVL|59|N|Blood of Heroes (10) No coordinates on the wiki; the quest is in Western Plaguelands. (location: community quest database spawn of object 176213, drops item 12938)|
C Legplates of the Chromatic Defier|QID|5167|QO|4|L|12753 5|M|53.0,64.2|Z|1422; Western Plaguelands|LVL|59|N|Skin of Shadow (5). No exact spot on the wiki. Comes from The Ravenian. The Ravenian is an elite wight mini-boss found in Scholomance. (location: community quest database spawn of object 176213, drops item 12938)|
C The Good News and The Bad News|QID|8728|QO|1|L|12360 20|M|50.0,26.0|Z|1446; Tanaris|LVL|60|N|Arcanite Bar (20)|
C The Good News and The Bad News|QID|8728|QO|2|L|12361 10|M|50.0,81.6|Z|1449; Un'Goro Crater|LVL|60|N|Blue Sapphire (10)|
C The Good News and The Bad News|QID|8728|QO|3|L|12800 10|M|50.0,81.6|Z|1449; Un'Goro Crater|LVL|60|N|Azerothian Diamond (10)|
D Enter Blackwing Lair|M|32.5,32.4|Z|1428; Burning Steppes|N|The entrance to Blackwing Lair (Upper Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
A The Lord of Blackrock|QID|7783|U|19002|M|75.8,88.7|Z|287; Blackwing Lair|FACTION|Horde|N|From Head of Nefarian#Horde; the item Head of Nefarian starts it too. (point: the wiki's Nefarian (tactics) page)|
C Breastplate of the Chromatic Flight|QID|5166|QO|2|L|12607 10|M|47.6,64.7|Z|287; Blackwing Lair|LVL|57|N|Brilliant Chromatic Scale (10)|
C Legplates of the Chromatic Defier|QID|5167|QO|2|L|12607 10|M|47.6,64.7|Z|287; Blackwing Lair|LVL|59|N|Brilliant Chromatic Scale (10)|
C Doomsday Candle|QID|7628|QO|1|L|15416 3|Z|287; Blackwing Lair|C|Warlock|LVL|60|N|Black Dragonscale (3). Inside Blackwing Lair.|
C Only One May Rise|QID|8288|QO|1|M|48.5,57.5|Z|287; Blackwing Lair|LVL|60|N|Head of the Broodlord Lashlayer|
C The Good News and The Bad News|QID|8728|QO|4|L|18562 10|M|30.4,44.9|Z|287; Blackwing Lair|LVL|60|N|Elementium Ingot (10)|
T Breastplate of the Chromatic Flight|QID|5166|M|39.5,66.9|Z|1422; Western Plaguelands|LVL|57|N|To Jeziba.|
T Legplates of the Chromatic Defier|QID|5167|M|39.5,66.9|Z|1422; Western Plaguelands|LVL|59|N|To Jeziba.|
T Doomsday Candle|QID|7628|M|17.3,29.9|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|To Gorzeeki Wildeyes. (location: the wiki's Altar of Storms (Burning Steppes) page; Gorzeeki Wildeyes's own page has no point)|
T Only One May Rise|QID|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
T The Good News and The Bad News|QID|8728|M|65.3,18.6|Z|1446; Tanaris|LVL|60|N|To Narain Soothfancy.|
T The Lord of Blackrock|QID|7783|M|78.8,32.8;48.3,66.8;34.5,77.2|Z|1454; Orgrimmar|FACTION|Horde|N|To Eitrigg.|
A The Path of the Righteous|QID|8301|PRE|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Horde|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C The Path of the Righteous|QID|8301|QO|1|L|20384 200|U|20402|M|27.9,61.8|Z|1451; Silithus|LVL|60|FACTION|Horde|N|Silithid Carapace Fragment (200) No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 11727, drops item 20384)|
T The Path of the Righteous|QID|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Horde|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Anachronos|QID|8303|PRE|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Horde|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
T Anachronos|QID|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Anachronos.|
A Long Forgotten Memories|QID|8305|PRE|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|From Anachronos.|
C Long Forgotten Memories|QID|8305|LVL|60|FACTION|Horde|N|Locate the Crystalline Tear in Silithus and gaze into its depths.|
T Long Forgotten Memories|QID|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|FACTION|Horde|N|To Crystalline Tear.|
A A Pawn on the Eternal Board|QID|8519|PRE|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|FACTION|Horde|N|From Crystalline Tear.|
C A Pawn on the Eternal Board|QID|8519|QO|1|M|29.0,92.1|Z|1451; Silithus|LVL|60|FACTION|Horde|N|The War of the Shifting Sands No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of quest area 8519)|
T A Pawn on the Eternal Board|QID|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Anachronos.|
A The Charge of the Dragonflights|QID|8555|PRE|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|From Anachronos.|
T The Charge of the Dragonflights|QID|8555|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Anachronos.|
D Enter Blackwing Lair again|M|32.5,32.4|Z|1428; Burning Steppes|N|The entrance to Blackwing Lair (Upper Blackrock Spire, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
A Nefarius's Corruption|QID|8730|PRE|8555|M|34.5,27.8|Z|287; Blackwing Lair|LVL|60|FACTION|Horde|N|From Vaelastrasz the Corrupt.|
C Nefarius's Corruption|QID|8730|QO|1|Z|287; Blackwing Lair|LVL|60|FACTION|Horde|N|Red Scepter Shard. Inside Blackwing Lair.|
T Nefarius's Corruption|QID|8730|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Anachronos.|
A The Lord of Blackrock|QID|7784|PRE|7783|M|31.7,37.8;48.3,66.8;34.5,77.2|Z|1454; Orgrimmar|FACTION|Horde|N|From Eitrigg. (location: server spawn data and community quest database agree)|
T The Lord of Blackrock|QID|7784|M|51.0,75.7|Z|1454; Orgrimmar|FACTION|Horde|N|To Overlord Natoj. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 14720)|
A Arcanite|QID|7630|PRE|7626;7627;7628|M|17.3,29.9|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|From Gorzeeki Wildeyes. (location: the wiki's Altar of Storms (Burning Steppes) page; Gorzeeki Wildeyes's own page has no point)|
C Arcanite|QID|7630|QO|1|M|50.0,26.0|Z|1446; Tanaris|C|Warlock|LVL|60|N|Arcanite Bar|
T Arcanite|QID|7630|M|17.3,29.9|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|To Gorzeeki Wildeyes. (location: the wiki's Altar of Storms (Burning Steppes) page; Gorzeeki Wildeyes's own page has no point)|
A The Wrath of Neptulon|QID|8729|PRE|8728|M|65.3,18.6|Z|1446; Tanaris|LVL|60|N|From Narain Soothfancy.|
C The Wrath of Neptulon|QID|8729|QO|1|U|21136|M|65.0,55.0|Z|1447; Azshara|LVL|60|N|Blue Scepter Shard|
T The Wrath of Neptulon|QID|8729|M|65.2,50.0|Z|1446; Tanaris|LVL|60|N|To Anachronos.|
]==] })
R({ id="dungeon:tbc:molten-core:Alliance", name="Molten Core (Alliance)", type="Dungeons", folder="Classic Raids", folderOrder=1, instance="Raid", zone=1428, faction="Alliance", minlevel=60, maxlevel=70, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Examine the Vessel|QID|7785|U|19016|M|21.7,8.6|Z|1451; Silithus|N|Starts from the item Vessel of Rebirth. No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 14347, drops item 19016)|
C Examine the Vessel|QID|7785|N|Examine the Vessel of Rebirth and return it to Highlord Demitrian.|
T Examine the Vessel|QID|7785|M|21.7,8.7|Z|1451; Silithus|N|To Highlord Demitrian.|
A Poisoned Water|QID|6804|M|79.0,74.0|Z|1447; Azshara|LVL|56|N|From Duke Hydraxis. (location: wiki revision 3078386)|
C Poisoned Water|QID|6804|QO|1|L|17309 12|U|17310|M|50.5,48.5|Z|1423; Eastern Plaguelands|LVL|56|N|Discordant Bracers (12) (location: the wiki's Blackwood Lake page; Blighted Horror (Eastern Plaguelands)'s own page has no point)|
T Poisoned Water|QID|6804|M|79.0,74.0|Z|1447; Azshara|LVL|56|N|To Duke Hydraxis. (location: wiki revision 3078386)|
A Mor'zul Bloodbringer|QID|7562|M|25.7,77.7|Z|1453; Stormwind City|C|Warlock|LVL|60|N|From Spackle Thornberry. No exact spot on the wiki. Spackle Thornberry is a gnome warlock located in the cellar of the Slaughtered Lamb pub in the Mage Quarter in Stormwind City. (location: cmangos/tbc-db spawn of npc 5520)|
T Mor'zul Bloodbringer|QID|7562|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|To Mor'zul Bloodbringer.|
A Rage of Blood|QID|7563|PRE|7562|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|58|N|From Mor'zul Bloodbringer.|
C Rage of Blood|QID|7563|QO|1|L|18590 30|M|28.4,38.4|Z|1452; Winterspring|C|Warlock|LVL|58|N|Raging Beast's Blood (30)|
T Rage of Blood|QID|7563|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|58|N|To Mor'zul Bloodbringer.|
A Wildeyes|QID|7564|PRE|7563|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|58|N|From Mor'zul Bloodbringer.|
T Wildeyes|QID|7564|M|17.3,29.9|Z|1428; Burning Steppes|C|Warlock|LVL|58|N|To Gorzeeki Wildeyes. (location: the wiki's Altar of Storms (Burning Steppes) page; Gorzeeki Wildeyes's own page has no point)|
A Hot Fiery Death|QID|5103|Z|1452; Winterspring|LVL|55|N|From Human Remains. No coordinates on the wiki; the quest is in Winterspring.|
C Hot Fiery Death|QID|5103|LVL|55|N|Someone in this world must know what to do with these gauntlets. Good luck!|
T Hot Fiery Death|QID|5103|M|61.0,39.0|Z|1452; Winterspring|LVL|55|N|To Malyfous Darkhammer.|
A Eye of the Emberseer|QID|6821|PRE|6804;6805|M|79.0,74.0|Z|1447; Azshara|LVL|55|N|From Duke Hydraxis. (location: wiki revision 3078386)|
C Eye of the Emberseer|QID|6821|QO|1|Z|1447; Azshara|LVL|55|N|Eye of the Emberseer No coordinates on the wiki; the quest is in Azshara.|
T Eye of the Emberseer|QID|6821|M|79.0,74.0|Z|1447; Azshara|LVL|55|N|To Duke Hydraxis. (location: wiki revision 3078386)|
A What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C What Tomorrow Brings|QID|8286|QO|1|Z|1451; Silithus|LVL|60|N|Discover the Brood of Nozdormu No coordinates on the wiki; the quest is in Silithus.|
T What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Only One May Rise|QID|8288|PRE|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C Only One May Rise|QID|8288|QO|1|M|48.5,57.5|Z|287; Blackwing Lair|LVL|60|N|Head of the Broodlord Lashlayer|
T Only One May Rise|QID|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A The Path of the Righteous|QID|8301|PRE|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C The Path of the Righteous|QID|8301|QO|1|L|20384 200|U|20402|M|27.9,61.8|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|Silithid Carapace Fragment (200) No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 11727, drops item 20384)|
T The Path of the Righteous|QID|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Anachronos|QID|8303|PRE|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
T Anachronos|QID|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Anachronos.|
A Long Forgotten Memories|QID|8305|PRE|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|From Anachronos.|
C Long Forgotten Memories|QID|8305|LVL|60|FACTION|Alliance|N|Locate the Crystalline Tear in Silithus and gaze into its depths.|
T Long Forgotten Memories|QID|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|To Crystalline Tear.|
A A Pawn on the Eternal Board|QID|8519|PRE|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|From Crystalline Tear.|
C A Pawn on the Eternal Board|QID|8519|QO|1|M|29.0,92.1|Z|1451; Silithus|LVL|60|FACTION|Alliance|N|The War of the Shifting Sands No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of quest area 8519)|
T A Pawn on the Eternal Board|QID|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Anachronos.|
A The Charge of the Dragonflights|QID|8555|PRE|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|From Anachronos.|
T The Charge of the Dragonflights|QID|8555|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Anachronos.|
A Azuregos's Magical Ledger|QID|8575|PRE|8555|U|20949|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|Starts from the item Magical Ledger. No coordinates on the wiki; the quest is in Tanaris.|
T Azuregos's Magical Ledger|QID|8575|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Narain Soothfancy.|
A Translating the Ledger|QID|8576|PRE|8575|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|From Narain Soothfancy.|
T Translating the Ledger|QID|8576|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Narain Soothfancy.|
A Stewvul, Ex-B.F.F.|QID|8577|PRE|8576|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|From Narain Soothfancy.|
C Stewvul, Ex-B.F.F.|QID|8577|LVL|60|FACTION|Alliance|N|Narain Soothfancy wants you to find his ex-best friend forever (BFF), Stewvul, and take back the scrying goggles that Stewvul stole from him.|
T Stewvul, Ex-B.F.F.|QID|8577|M|46.2,86.6|Z|1421; Silverpine Forest|LVL|60|FACTION|Alliance|N|To Inconspicuous Crate.|
A Attunement to the Core|QID|7487|M|29.9,31.8|Z|1428; Burning Steppes|N|From Lothos Riftwaker. (location: Blizzard map data for Blackrock Mountain; Lothos Riftwaker's own page has no point)|
A Thunderaan the Windseeker|QID|7786|PRE|7785|M|21.7,8.7|Z|1451; Silithus|N|From Highlord Demitrian.|
A Fiery Plate Gauntlets|QID|5124|PRE|5103|M|61.0,39.0|Z|1452; Winterspring|LVL|55|N|From Malyfous Darkhammer.|
A The Molten Core|QID|6822|PRE|6821|M|79.0,74.0|Z|1447; Azshara|LVL|60|N|From Duke Hydraxis. (location: wiki revision 3078386)|
A Wheel of the Black March|QID|7627|PRE|7564|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|From Mor'zul Bloodbringer.|
A Scrying Goggles? No Problem!|QID|8578|PRE|8577|M|46.2,86.6|Z|1421; Silverpine Forest|LVL|60|FACTION|Alliance|N|From Inconspicuous Crate.|
C Thunderaan the Windseeker|QID|7786|QO|1|Z|1451; Silithus|N|Enchanted Elementium Bar x10 No coordinates on the wiki; the quest is in Silithus.|
C Fiery Plate Gauntlets|QID|5124|QO|1|M|56.9,44.6|Z|1452; Winterspring|LVL|55|N|Unfired Plate Gauntlets No coordinates on the wiki; the quest is in Winterspring. (location: community quest database spawn of object 2047, drops item 7910)|
C Fiery Plate Gauntlets|QID|5124|QO|2|L|12655 6|M|56.9,44.6|Z|1452; Winterspring|LVL|55|N|Enchanted Thorium Bar (6) No coordinates on the wiki; the quest is in Winterspring. (location: community quest database spawn of object 2047, drops item 7910)|
C Fiery Plate Gauntlets|QID|5124|QO|4|L|7910 4|M|56.9,44.6|Z|1452; Winterspring|LVL|55|N|Star Ruby (4) No coordinates on the wiki; the quest is in Winterspring. (location: community quest database spawn of object 2047, drops item 7910)|
C Wheel of the Black March|QID|7627|QO|2|L|14344 6|M|64.3,43.3|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|Large Brilliant Shard (6) No coordinates on the wiki; the quest is in Burning Steppes. (location: community quest database spawn of object 165658, drops item 11370)|
D Enter Molten Core|M|26.3,24.6|Z|1428; Burning Steppes|N|The entrance to Molten Core (Inside Blackrock Depths, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C Attunement to the Core|QID|7487|QO|1|Z|232; Molten Core|N|Core Fragment. No exact spot on the wiki. Follow this ledge north around the cavern, passing one island, keeping out of the lava where possible, until the ledge angles up out of the lava and ends.|
C Thunderaan the Windseeker|QID|7786|QO|2|Z|232; Molten Core|N|Essence of the Firelord. No exact spot on the wiki. Comes from Ragnaros. Ragnaros is a boss found in Ragnaros' Lair of the Molten Core.|
C Thunderaan the Windseeker|QID|7786|QO|3|Z|232; Molten Core|N|Bindings of the Windseeker. No exact spot on the wiki. Comes from Garr. Garr is a lava elemental boss found in Molten Core between Gehennas and Baron Geddon, and guarding the Rune of Blaz.|
C Thunderaan the Windseeker|QID|7786|QO|4|Z|232; Molten Core|N|Bindings of the Windseeker#Right. No exact spot on the wiki. Comes from Garr. Garr is a lava elemental boss found in Molten Core between Gehennas and Baron Geddon, and guarding the Rune of Blaz.|
C Fiery Plate Gauntlets|QID|5124|QO|3|L|7078 2|Z|232; Molten Core|LVL|55|N|Essence of Fire (2). Inside Molten Core.|
C The Molten Core|QID|6822|QO|1|T|Molten Giant|M|35.0,39.7|Z|232; Molten Core|LVL|60|N|Molten Giant slain No coordinates on the wiki; the quest is in Molten Core. (location: cmangos/tbc-db spawn of npc 11658)|
C The Molten Core|QID|6822|QO|2|T|Firelord (mob)|M|39.3,52.2|Z|232; Molten Core|LVL|60|N|Firelord slain No coordinates on the wiki; the quest is in Molten Core. (location: cmangos/tbc-db spawn of npc 11668)|
C The Molten Core|QID|6822|QO|3|T|Ancient Core Hound (Molten Core)|M|51.1,86.1|Z|232; Molten Core|LVL|60|N|Ancient Core Hound slain No coordinates on the wiki; the quest is in Molten Core. (location: cmangos/tbc-db spawn of npc 11673)|
C The Molten Core|QID|6822|QO|4|T|Lava Surger|M|53.5,34.3|Z|232; Molten Core|LVL|60|N|Lava Surger slain No coordinates on the wiki; the quest is in Molten Core. (location: cmangos/tbc-db spawn of npc 12101)|
C Wheel of the Black March|QID|7627|QO|1|L|11370 25|Z|232; Molten Core|C|Warlock|LVL|60|N|Dark Iron Ore (25). No exact spot on the wiki. Comes from Dark Iron Deposit. Dark Iron Deposit is a mining mineral node found only in the Blackrock Depths dungeon and in the Molten Core raid.|
C Scrying Goggles? No Problem!|QID|8578|QO|1|Z|232; Molten Core|LVL|60|FACTION|Alliance|N|Narain's Scrying Goggles. Inside Molten Core.|
T Attunement to the Core|QID|7487|M|29.9,31.8|Z|1428; Burning Steppes|N|To Lothos Riftwaker. (location: Blizzard map data for Blackrock Mountain; Lothos Riftwaker's own page has no point)|
T Thunderaan the Windseeker|QID|7786|M|21.7,8.7|Z|1451; Silithus|N|To Highlord Demitrian.|
T Fiery Plate Gauntlets|QID|5124|M|61.0,39.0|Z|1452; Winterspring|LVL|55|N|To Malyfous Darkhammer.|
T The Molten Core|QID|6822|M|79.0,74.0|Z|1447; Azshara|LVL|60|N|To Duke Hydraxis. (location: wiki revision 3078386)|
T Wheel of the Black March|QID|7627|M|17.3,29.9|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|To Gorzeeki Wildeyes. (location: the wiki's Altar of Storms (Burning Steppes) page; Gorzeeki Wildeyes's own page has no point)|
T Scrying Goggles? No Problem!|QID|8578|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Alliance|N|To Narain Soothfancy.|
A Agent of Hydraxis|QID|6823|PRE|6822|M|79.0,74.0|Z|1447; Azshara|LVL|60|N|From Duke Hydraxis. (location: wiki revision 3078386)|
C Agent of Hydraxis|QID|6823|QO|1|M|87.8,78.2|Z|1447; Azshara|LVL|60|N|Hydraxian Waterlords ()|
T Agent of Hydraxis|QID|6823|M|79.0,74.0|Z|1447; Azshara|LVL|60|N|To Duke Hydraxis. (location: wiki revision 3078386)|
A Hands of the Enemy|QID|6824|PRE|6823|M|79.0,74.0|Z|1447; Azshara|LVL|60|N|From Duke Hydraxis. (location: wiki revision 3078386)|
D Enter Molten Core again|M|26.3,24.6|Z|1428; Burning Steppes|N|The entrance to Molten Core (Inside Blackrock Depths, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C Hands of the Enemy|QID|6824|QO|1|Z|232; Molten Core|LVL|60|N|Hand of Shazzrah. Inside Molten Core.|
C Hands of the Enemy|QID|6824|QO|2|Z|232; Molten Core|LVL|60|N|Hand of Lucifron. No exact spot on the wiki. Comes from Lucifron. The wiki lists Lucifron at Magmadar Cavern, Molten Core.|
C Hands of the Enemy|QID|6824|QO|3|Z|232; Molten Core|LVL|60|N|Hand of Gehennas. Inside Molten Core.|
C Hands of the Enemy|QID|6824|QO|4|Z|232; Molten Core|LVL|60|N|Hand of Sulfuron. Inside Molten Core.|
T Hands of the Enemy|QID|6824|M|79.0,74.0|Z|1447; Azshara|LVL|60|N|To Duke Hydraxis. (location: wiki revision 3078386)|
A Rise, Thunderfury!|QID|7787|PRE|7786|U|19018|M|24.5,13.8|Z|1451; Silithus|N|From Dormant Wind Kissed Blade; the item Dormant Wind Kissed Blade starts it too. (point: the wiki's Crystal Vale page)|
C Rise, Thunderfury!|QID|7787|N|Present the Dormant Wind Kissed Blade to Highlord Demitrian.|
T Rise, Thunderfury!|QID|7787|M|21.7,8.7|Z|1451; Silithus|N|To Highlord Demitrian.|
A A Hero's Reward|QID|7486|PRE|6824|M|79.0,74.0|Z|1447; Azshara|LVL|55|N|From Duke Hydraxis. (location: wiki revision 3078386)|
C A Hero's Reward|QID|7486|LVL|55|N|Claim your reward from Hydraxis' Coffer. No exact spot on the wiki. The coffer is located underwater on the south side of the island. Under the surf at the southern base of this island, you will find a coffer.|
T A Hero's Reward|QID|7486|M|79.2,74.8|Z|1447; Azshara|LVL|55|N|To Hydraxis' Coffer.|
A Arcanite|QID|7630|PRE|7626;7627;7628|M|17.3,29.9|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|From Gorzeeki Wildeyes. (location: the wiki's Altar of Storms (Burning Steppes) page; Gorzeeki Wildeyes's own page has no point)|
C Arcanite|QID|7630|QO|1|M|50.0,26.0|Z|1446; Tanaris|C|Warlock|LVL|60|N|Arcanite Bar|
T Arcanite|QID|7630|M|17.3,29.9|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|To Gorzeeki Wildeyes. (location: the wiki's Altar of Storms (Burning Steppes) page; Gorzeeki Wildeyes's own page has no point)|
]==] })
R({ id="dungeon:tbc:molten-core:Horde", name="Molten Core (Horde)", type="Dungeons", folder="Classic Raids", folderOrder=1, instance="Raid", zone=1428, faction="Horde", minlevel=60, maxlevel=70, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Examine the Vessel|QID|7785|U|19016|M|21.7,8.6|Z|1451; Silithus|N|Starts from the item Vessel of Rebirth. No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 14347, drops item 19016)|
C Examine the Vessel|QID|7785|N|Examine the Vessel of Rebirth and return it to Highlord Demitrian.|
T Examine the Vessel|QID|7785|M|21.7,8.7|Z|1451; Silithus|N|To Highlord Demitrian.|
A Poisoned Water|QID|6804|M|79.0,74.0|Z|1447; Azshara|LVL|56|N|From Duke Hydraxis. (location: wiki revision 3078386)|
C Poisoned Water|QID|6804|QO|1|L|17309 12|U|17310|M|50.5,48.5|Z|1423; Eastern Plaguelands|LVL|56|N|Discordant Bracers (12) (location: the wiki's Blackwood Lake page; Blighted Horror (Eastern Plaguelands)'s own page has no point)|
T Poisoned Water|QID|6804|M|79.0,74.0|Z|1447; Azshara|LVL|56|N|To Duke Hydraxis. (location: wiki revision 3078386)|
A Mor'zul Bloodbringer|QID|7562|M|25.7,77.7|Z|1453; Stormwind City|C|Warlock|LVL|60|N|From Spackle Thornberry. No exact spot on the wiki. Spackle Thornberry is a gnome warlock located in the cellar of the Slaughtered Lamb pub in the Mage Quarter in Stormwind City. (location: cmangos/tbc-db spawn of npc 5520)|
T Mor'zul Bloodbringer|QID|7562|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|To Mor'zul Bloodbringer.|
A Rage of Blood|QID|7563|PRE|7562|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|58|N|From Mor'zul Bloodbringer.|
C Rage of Blood|QID|7563|QO|1|L|18590 30|M|28.4,38.4|Z|1452; Winterspring|C|Warlock|LVL|58|N|Raging Beast's Blood (30)|
T Rage of Blood|QID|7563|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|58|N|To Mor'zul Bloodbringer.|
A Wildeyes|QID|7564|PRE|7563|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|58|N|From Mor'zul Bloodbringer.|
T Wildeyes|QID|7564|M|17.3,29.9|Z|1428; Burning Steppes|C|Warlock|LVL|58|N|To Gorzeeki Wildeyes. (location: the wiki's Altar of Storms (Burning Steppes) page; Gorzeeki Wildeyes's own page has no point)|
A Hot Fiery Death|QID|5103|Z|1452; Winterspring|LVL|55|N|From Human Remains. No coordinates on the wiki; the quest is in Winterspring.|
C Hot Fiery Death|QID|5103|LVL|55|N|Someone in this world must know what to do with these gauntlets. Good luck!|
T Hot Fiery Death|QID|5103|M|61.0,39.0|Z|1452; Winterspring|LVL|55|N|To Malyfous Darkhammer.|
A Eye of the Emberseer|QID|6821|PRE|6804;6805|M|79.0,74.0|Z|1447; Azshara|LVL|55|N|From Duke Hydraxis. (location: wiki revision 3078386)|
C Eye of the Emberseer|QID|6821|QO|1|Z|1447; Azshara|LVL|55|N|Eye of the Emberseer No coordinates on the wiki; the quest is in Azshara.|
T Eye of the Emberseer|QID|6821|M|79.0,74.0|Z|1447; Azshara|LVL|55|N|To Duke Hydraxis. (location: wiki revision 3078386)|
A What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C What Tomorrow Brings|QID|8286|QO|1|Z|1451; Silithus|LVL|60|N|Discover the Brood of Nozdormu No coordinates on the wiki; the quest is in Silithus.|
T What Tomorrow Brings|QID|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Only One May Rise|QID|8288|PRE|8286|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C Only One May Rise|QID|8288|QO|1|M|48.5,57.5|Z|287; Blackwing Lair|LVL|60|N|Head of the Broodlord Lashlayer|
T Only One May Rise|QID|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A The Path of the Righteous|QID|8301|PRE|8288|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Horde|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
C The Path of the Righteous|QID|8301|QO|1|L|20384 200|U|20402|M|27.9,61.8|Z|1451; Silithus|LVL|60|FACTION|Horde|N|Silithid Carapace Fragment (200) No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of npc 11727, drops item 20384)|
T The Path of the Righteous|QID|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Horde|N|To Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
A Anachronos|QID|8303|PRE|8301|M|50.1,35.9|Z|1451; Silithus|LVL|60|FACTION|Horde|N|From Baristolth of the Shifting Sands. (location: the wiki's Cenarion Hold page; Baristolth of the Shifting Sands's own page has no point)|
T Anachronos|QID|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Anachronos.|
A Long Forgotten Memories|QID|8305|PRE|8303|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|From Anachronos.|
C Long Forgotten Memories|QID|8305|LVL|60|FACTION|Horde|N|Locate the Crystalline Tear in Silithus and gaze into its depths.|
T Long Forgotten Memories|QID|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|FACTION|Horde|N|To Crystalline Tear.|
A A Pawn on the Eternal Board|QID|8519|PRE|8305|M|28.7,89.1|Z|1451; Silithus|LVL|60|FACTION|Horde|N|From Crystalline Tear.|
C A Pawn on the Eternal Board|QID|8519|QO|1|M|29.0,92.1|Z|1451; Silithus|LVL|60|FACTION|Horde|N|The War of the Shifting Sands No coordinates on the wiki; the quest is in Silithus. (location: community quest database spawn of quest area 8519)|
T A Pawn on the Eternal Board|QID|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Anachronos.|
A The Charge of the Dragonflights|QID|8555|PRE|8519|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|From Anachronos.|
T The Charge of the Dragonflights|QID|8555|M|65.2,50.0|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Anachronos.|
A Azuregos's Magical Ledger|QID|8575|PRE|8555|U|20949|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|Starts from the item Magical Ledger. No coordinates on the wiki; the quest is in Tanaris.|
T Azuregos's Magical Ledger|QID|8575|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Narain Soothfancy.|
A Translating the Ledger|QID|8576|PRE|8575|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|From Narain Soothfancy.|
T Translating the Ledger|QID|8576|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Narain Soothfancy.|
A Stewvul, Ex-B.F.F.|QID|8577|PRE|8576|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|From Narain Soothfancy.|
C Stewvul, Ex-B.F.F.|QID|8577|LVL|60|FACTION|Horde|N|Narain Soothfancy wants you to find his ex-best friend forever (BFF), Stewvul, and take back the scrying goggles that Stewvul stole from him.|
T Stewvul, Ex-B.F.F.|QID|8577|M|46.2,86.6|Z|1421; Silverpine Forest|LVL|60|FACTION|Horde|N|To Inconspicuous Crate.|
A Attunement to the Core|QID|7487|M|29.9,31.8|Z|1428; Burning Steppes|N|From Lothos Riftwaker. (location: Blizzard map data for Blackrock Mountain; Lothos Riftwaker's own page has no point)|
A Thunderaan the Windseeker|QID|7786|PRE|7785|M|21.7,8.7|Z|1451; Silithus|N|From Highlord Demitrian.|
A Fiery Plate Gauntlets|QID|5124|PRE|5103|M|61.0,39.0|Z|1452; Winterspring|LVL|55|N|From Malyfous Darkhammer.|
A The Molten Core|QID|6822|PRE|6821|M|79.0,74.0|Z|1447; Azshara|LVL|60|N|From Duke Hydraxis. (location: wiki revision 3078386)|
A Wheel of the Black March|QID|7627|PRE|7564|M|12.6,31.6|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|From Mor'zul Bloodbringer.|
A Scrying Goggles? No Problem!|QID|8578|PRE|8577|M|46.2,86.6|Z|1421; Silverpine Forest|LVL|60|FACTION|Horde|N|From Inconspicuous Crate.|
C Thunderaan the Windseeker|QID|7786|QO|1|Z|1451; Silithus|N|Enchanted Elementium Bar x10 No coordinates on the wiki; the quest is in Silithus.|
C Fiery Plate Gauntlets|QID|5124|QO|1|M|56.9,44.6|Z|1452; Winterspring|LVL|55|N|Unfired Plate Gauntlets No coordinates on the wiki; the quest is in Winterspring. (location: community quest database spawn of object 2047, drops item 7910)|
C Fiery Plate Gauntlets|QID|5124|QO|2|L|12655 6|M|56.9,44.6|Z|1452; Winterspring|LVL|55|N|Enchanted Thorium Bar (6) No coordinates on the wiki; the quest is in Winterspring. (location: community quest database spawn of object 2047, drops item 7910)|
C Fiery Plate Gauntlets|QID|5124|QO|4|L|7910 4|M|56.9,44.6|Z|1452; Winterspring|LVL|55|N|Star Ruby (4) No coordinates on the wiki; the quest is in Winterspring. (location: community quest database spawn of object 2047, drops item 7910)|
C Wheel of the Black March|QID|7627|QO|2|L|14344 6|M|64.3,43.3|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|Large Brilliant Shard (6) No coordinates on the wiki; the quest is in Burning Steppes. (location: community quest database spawn of object 165658, drops item 11370)|
D Enter Molten Core|M|26.3,24.6|Z|1428; Burning Steppes|N|The entrance to Molten Core (Inside Blackrock Depths, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C Attunement to the Core|QID|7487|QO|1|Z|232; Molten Core|N|Core Fragment. No exact spot on the wiki. Follow this ledge north around the cavern, passing one island, keeping out of the lava where possible, until the ledge angles up out of the lava and ends.|
C Thunderaan the Windseeker|QID|7786|QO|2|Z|232; Molten Core|N|Essence of the Firelord. No exact spot on the wiki. Comes from Ragnaros. Ragnaros is a boss found in Ragnaros' Lair of the Molten Core.|
C Thunderaan the Windseeker|QID|7786|QO|3|Z|232; Molten Core|N|Bindings of the Windseeker. No exact spot on the wiki. Comes from Garr. Garr is a lava elemental boss found in Molten Core between Gehennas and Baron Geddon, and guarding the Rune of Blaz.|
C Thunderaan the Windseeker|QID|7786|QO|4|Z|232; Molten Core|N|Bindings of the Windseeker#Right. No exact spot on the wiki. Comes from Garr. Garr is a lava elemental boss found in Molten Core between Gehennas and Baron Geddon, and guarding the Rune of Blaz.|
C Fiery Plate Gauntlets|QID|5124|QO|3|L|7078 2|Z|232; Molten Core|LVL|55|N|Essence of Fire (2). Inside Molten Core.|
C The Molten Core|QID|6822|QO|1|T|Molten Giant|M|35.0,39.7|Z|232; Molten Core|LVL|60|N|Molten Giant slain No coordinates on the wiki; the quest is in Molten Core. (location: cmangos/tbc-db spawn of npc 11658)|
C The Molten Core|QID|6822|QO|2|T|Firelord (mob)|M|39.3,52.2|Z|232; Molten Core|LVL|60|N|Firelord slain No coordinates on the wiki; the quest is in Molten Core. (location: cmangos/tbc-db spawn of npc 11668)|
C The Molten Core|QID|6822|QO|3|T|Ancient Core Hound (Molten Core)|M|51.1,86.1|Z|232; Molten Core|LVL|60|N|Ancient Core Hound slain No coordinates on the wiki; the quest is in Molten Core. (location: cmangos/tbc-db spawn of npc 11673)|
C The Molten Core|QID|6822|QO|4|T|Lava Surger|M|53.5,34.3|Z|232; Molten Core|LVL|60|N|Lava Surger slain No coordinates on the wiki; the quest is in Molten Core. (location: cmangos/tbc-db spawn of npc 12101)|
C Wheel of the Black March|QID|7627|QO|1|L|11370 25|Z|232; Molten Core|C|Warlock|LVL|60|N|Dark Iron Ore (25). No exact spot on the wiki. Comes from Dark Iron Deposit. Dark Iron Deposit is a mining mineral node found only in the Blackrock Depths dungeon and in the Molten Core raid.|
C Scrying Goggles? No Problem!|QID|8578|QO|1|Z|232; Molten Core|LVL|60|FACTION|Horde|N|Narain's Scrying Goggles. Inside Molten Core.|
T Attunement to the Core|QID|7487|M|29.9,31.8|Z|1428; Burning Steppes|N|To Lothos Riftwaker. (location: Blizzard map data for Blackrock Mountain; Lothos Riftwaker's own page has no point)|
T Thunderaan the Windseeker|QID|7786|M|21.7,8.7|Z|1451; Silithus|N|To Highlord Demitrian.|
T Fiery Plate Gauntlets|QID|5124|M|61.0,39.0|Z|1452; Winterspring|LVL|55|N|To Malyfous Darkhammer.|
T The Molten Core|QID|6822|M|79.0,74.0|Z|1447; Azshara|LVL|60|N|To Duke Hydraxis. (location: wiki revision 3078386)|
T Wheel of the Black March|QID|7627|M|17.3,29.9|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|To Gorzeeki Wildeyes. (location: the wiki's Altar of Storms (Burning Steppes) page; Gorzeeki Wildeyes's own page has no point)|
T Scrying Goggles? No Problem!|QID|8578|M|65.3,18.6|Z|1446; Tanaris|LVL|60|FACTION|Horde|N|To Narain Soothfancy.|
A Agent of Hydraxis|QID|6823|PRE|6822|M|79.0,74.0|Z|1447; Azshara|LVL|60|N|From Duke Hydraxis. (location: wiki revision 3078386)|
C Agent of Hydraxis|QID|6823|QO|1|M|87.8,78.2|Z|1447; Azshara|LVL|60|N|Hydraxian Waterlords ()|
T Agent of Hydraxis|QID|6823|M|79.0,74.0|Z|1447; Azshara|LVL|60|N|To Duke Hydraxis. (location: wiki revision 3078386)|
A Hands of the Enemy|QID|6824|PRE|6823|M|79.0,74.0|Z|1447; Azshara|LVL|60|N|From Duke Hydraxis. (location: wiki revision 3078386)|
D Enter Molten Core again|M|26.3,24.6|Z|1428; Burning Steppes|N|The entrance to Molten Core (Inside Blackrock Depths, Blackrock Mountain). (location: Blizzard Map table, where a ghost returns to the instance)|
C Hands of the Enemy|QID|6824|QO|1|Z|232; Molten Core|LVL|60|N|Hand of Shazzrah. Inside Molten Core.|
C Hands of the Enemy|QID|6824|QO|2|Z|232; Molten Core|LVL|60|N|Hand of Lucifron. No exact spot on the wiki. Comes from Lucifron. The wiki lists Lucifron at Magmadar Cavern, Molten Core.|
C Hands of the Enemy|QID|6824|QO|3|Z|232; Molten Core|LVL|60|N|Hand of Gehennas. Inside Molten Core.|
C Hands of the Enemy|QID|6824|QO|4|Z|232; Molten Core|LVL|60|N|Hand of Sulfuron. Inside Molten Core.|
T Hands of the Enemy|QID|6824|M|79.0,74.0|Z|1447; Azshara|LVL|60|N|To Duke Hydraxis. (location: wiki revision 3078386)|
A Rise, Thunderfury!|QID|7787|PRE|7786|U|19018|M|24.5,13.8|Z|1451; Silithus|N|From Dormant Wind Kissed Blade; the item Dormant Wind Kissed Blade starts it too. (point: the wiki's Crystal Vale page)|
C Rise, Thunderfury!|QID|7787|N|Present the Dormant Wind Kissed Blade to Highlord Demitrian.|
T Rise, Thunderfury!|QID|7787|M|21.7,8.7|Z|1451; Silithus|N|To Highlord Demitrian.|
A A Hero's Reward|QID|7486|PRE|6824|M|79.0,74.0|Z|1447; Azshara|LVL|55|N|From Duke Hydraxis. (location: wiki revision 3078386)|
C A Hero's Reward|QID|7486|LVL|55|N|Claim your reward from Hydraxis' Coffer. No exact spot on the wiki. The coffer is located underwater on the south side of the island. Under the surf at the southern base of this island, you will find a coffer.|
T A Hero's Reward|QID|7486|M|79.2,74.8|Z|1447; Azshara|LVL|55|N|To Hydraxis' Coffer.|
A Arcanite|QID|7630|PRE|7626;7627;7628|M|17.3,29.9|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|From Gorzeeki Wildeyes. (location: the wiki's Altar of Storms (Burning Steppes) page; Gorzeeki Wildeyes's own page has no point)|
C Arcanite|QID|7630|QO|1|M|50.0,26.0|Z|1446; Tanaris|C|Warlock|LVL|60|N|Arcanite Bar|
T Arcanite|QID|7630|M|17.3,29.9|Z|1428; Burning Steppes|C|Warlock|LVL|60|N|To Gorzeeki Wildeyes. (location: the wiki's Altar of Storms (Burning Steppes) page; Gorzeeki Wildeyes's own page has no point)|
]==] })
R({ id="dungeon:tbc:naxxramas", name="Naxxramas", type="Dungeons", folder="Classic Raids", folderOrder=1, instance="Raid", zone=1423, minlevel=60, maxlevel=70, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A The Dread Citadel - Naxxramas|QID|9121|M|81.6,58.2|Z|1423; Eastern Plaguelands|LVL|60|N|From Archmage Angela Dosantos.|
C The Dread Citadel - Naxxramas|QID|9121|QO|1|L|12363 5|M|50.0,81.6|Z|1449; Un'Goro Crater|LVL|60|N|Arcane Crystal (5)|
C The Dread Citadel - Naxxramas|QID|9121|QO|2|M|30.8,16.2|Z|1423; Eastern Plaguelands|LVL|60|N|Righteous Orb|
C The Dread Citadel - Naxxramas|QID|9121|QO|3|L|20725 2|M|58.9,38.2|Z|1423; Eastern Plaguelands|LVL|60|N|Nexus Crystal (2) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 12337, drops item 12811)|
C The Dread Citadel - Naxxramas|QID|9121|QO|4|M|58.5,61.0|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 60 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of object 175404, drops item 12363)|
C The Dread Citadel - Naxxramas|QID|9121|QO|5|M|58.5,61.0|Z|1423; Eastern Plaguelands|LVL|60|N|Argent Dawn (Honored) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of object 175404, drops item 12363)|
C The Dread Citadel - Naxxramas|QID|9121|QO|6|M|58.5,61.0|Z|1423; Eastern Plaguelands|LVL|60|N|Arcane Crystal (2) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of object 175404, drops item 12363)|
C The Dread Citadel - Naxxramas|QID|9121|QO|7|M|58.5,61.0|Z|1423; Eastern Plaguelands|LVL|60|N|Nexus Crystal No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of object 175404, drops item 12363)|
C The Dread Citadel - Naxxramas|QID|9121|QO|8|M|58.5,61.0|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 30 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of object 175404, drops item 12363)|
C The Dread Citadel - Naxxramas|QID|9121|QO|9|M|58.5,61.0|Z|1423; Eastern Plaguelands|LVL|60|N|Argent Dawn (Revered) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of object 175404, drops item 12363)|
C The Dread Citadel - Naxxramas|QID|9121|QO|10|M|58.5,61.0|Z|1423; Eastern Plaguelands|LVL|60|N|Argent Dawn (Exalted) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of object 175404, drops item 12363)|
T The Dread Citadel - Naxxramas|QID|9121|M|81.6,58.2|Z|1423; Eastern Plaguelands|LVL|60|N|To Archmage Angela Dosantos.|
A Echoes of War|QID|9033|PRE|9121|M|81.6,58.2|Z|1423; Eastern Plaguelands|LVL|60|N|From Commander Eligor Dawnbringer.|
A The Fall of Kel'Thuzad|QID|9120|U|22520|Z|1423; Eastern Plaguelands|LVL|60|N|Starts from the item The Phylactery of Kel'Thuzad. (zone only: the wiki's The Phylactery of Kel'Thuzad page names where it drops, with no point)|
A Omarion's Handbook|QID|9233|U|22719|M|82.1,58.4|Z|1423; Eastern Plaguelands|LVL|60|N|Starts from the item Omarion's Handbook. (location: Blizzard map data for Light's Hope Chapel; Master Craftsman Omarion's own page has no point)|
A Icebane Gauntlets|QID|9234|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Icebane Bracers|QID|9235|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Glacial Cloak|QID|9237|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Glacial Wrists|QID|9238|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Glacial Gloves|QID|9239|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Glacial Vest|QID|9240|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Polar Bracers|QID|9241|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Polar Gloves|QID|9242|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Polar Tunic|QID|9243|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Icy Scale Bracers|QID|9244|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Icy Scale Gauntlets|QID|9245|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
A Icy Scale Breastplate|QID|9246|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
D Enter Naxxramas|Z|1423; Eastern Plaguelands|N|No exact spot for the entrance on the wiki. The wiki lists it at Plaguewood, Eastern Plaguelands.|
C Echoes of War|QID|9033|QO|1|T|Deathknight Captain|Z|1423; Eastern Plaguelands|LVL|60|N|Deathknight Captain slain (8) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Echoes of War|QID|9033|QO|2|T|Venom Stalker|Z|1423; Eastern Plaguelands|LVL|60|N|Venom Stalker slain (3) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Echoes of War|QID|9033|QO|3|T|Living Monstrosity|Z|1423; Eastern Plaguelands|LVL|60|N|Living Monstrosity slain (5) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
C Echoes of War|QID|9033|QO|4|T|Stoneskin Gargoyle|Z|1423; Eastern Plaguelands|LVL|60|N|Stoneskin Gargoyle slain (5) No coordinates on the wiki; the quest is in Eastern Plaguelands.|
T Echoes of War|QID|9033|M|81.6,58.2|Z|1423; Eastern Plaguelands|LVL|60|N|To Commander Eligor Dawnbringer.|
A The Fate of Ramaladni|QID|9229|PRE|9033|M|81.6,58.0|Z|1423; Eastern Plaguelands|LVL|60|N|From Korfax, Champion of the Light.|
C The Fate of Ramaladni|QID|9229|QO|1|Z|1423; Eastern Plaguelands|LVL|60|N|Fate of Ramaladni. No exact spot on the wiki. And so it would be that Ramaladni, the spirit of retribution, would enter Naxxramas to exact vengeance... and never return. Enter Naxxramas and find what became of Ramaladni.|
T The Fate of Ramaladni|QID|9229|M|81.6,58.0|Z|1423; Eastern Plaguelands|LVL|60|N|To Korfax, Champion of the Light.|
A Ramaladni's Icy Grasp|QID|9230|PRE|9229|M|81.6,58.0|Z|1423; Eastern Plaguelands|LVL|60|N|From Korfax, Champion of the Light.|
C Ramaladni's Icy Grasp|QID|9230|QO|1|M|50.0,26.0|Z|1446; Tanaris|LVL|60|N|Arcanite Bar|
C Ramaladni's Icy Grasp|QID|9230|QO|2|M|50.0,81.6|Z|1449; Un'Goro Crater|LVL|60|N|Blue Sapphire|
C Ramaladni's Icy Grasp|QID|9230|QO|3|M|77.6,47.0|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune. No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8532, drops item 12361)|
A The Only Song I Know...|QID|9232|PRE|9033|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
C The Only Song I Know...|QID|9232|QO|1|L|22682 2|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (2). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C The Only Song I Know...|QID|9232|QO|2|L|7080 2|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (2) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C The Only Song I Know...|QID|9232|QO|3|L|12361 2|M|50.0,81.6|Z|1449; Un'Goro Crater|LVL|60|N|Blue Sapphire (2)|
C The Only Song I Know...|QID|9232|QO|4|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 30 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Gauntlets|QID|9234|QO|1|L|22682 5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (5). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Gauntlets|QID|9234|QO|2|L|12359 12|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Thorium Bar (12) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Gauntlets|QID|9234|QO|3|L|12360 2|M|50.0,26.0|Z|1446; Tanaris|LVL|60|N|Arcanite Bar (2)|
C Icebane Gauntlets|QID|9234|QO|4|L|7080 2|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (2) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Gauntlets|QID|9234|QO|5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 200 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Bracers|QID|9235|QO|1|L|22682 4|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (4). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Bracers|QID|9235|QO|2|L|12359 12|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Thorium Bar (12) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Bracers|QID|9235|QO|3|L|12360 2|M|50.0,26.0|Z|1446; Tanaris|LVL|60|N|Arcanite Bar (2)|
C Icebane Bracers|QID|9235|QO|4|L|7080 2|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (2) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Bracers|QID|9235|QO|5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 200 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
A Icebane Breastplate|QID|9236|PRE|9033|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|From Craftsman Wilhelm.|
C Icebane Breastplate|QID|9236|QO|1|L|22682 8|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (8). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Breastplate|QID|9236|QO|2|L|12359 16|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Thorium Bar (16) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Breastplate|QID|9236|QO|3|L|12360 2|M|50.0,26.0|Z|1446; Tanaris|LVL|60|N|Arcanite Bar (2)|
C Icebane Breastplate|QID|9236|QO|4|L|7080 4|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (4) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Breastplate|QID|9236|QO|5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Argent Dawn (Exalted) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icebane Breastplate|QID|9236|QO|6|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 300 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Cloak|QID|9237|QO|1|L|22682 5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (5). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Cloak|QID|9237|QO|2|L|14048 4|Z|1446; Tanaris|LVL|60|N|Bolt of Runecloth (4) No coordinates on the wiki; the quest is in Tanaris.|
C Glacial Cloak|QID|9237|QO|3|L|7080 2|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (2) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Cloak|QID|9237|QO|4|L|14227 4|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Ironweb Spider Silk (4) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Cloak|QID|9237|QO|5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Argent Dawn (Exalted) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Cloak|QID|9237|QO|6|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 200 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Wrists|QID|9238|QO|1|L|22682 4|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (4). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Wrists|QID|9238|QO|2|L|14048 2|Z|1446; Tanaris|LVL|60|N|Bolt of Runecloth (2) No coordinates on the wiki; the quest is in Tanaris.|
C Glacial Wrists|QID|9238|QO|3|L|7080 2|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (2) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Wrists|QID|9238|QO|4|L|14227 2|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Ironweb Spider Silk (2) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Wrists|QID|9238|QO|5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 200 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Gloves|QID|9239|QO|1|L|7080 4|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (4) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Gloves|QID|9239|QO|2|L|14048 4|Z|1446; Tanaris|LVL|60|N|Bolt of Runecloth (4) No coordinates on the wiki; the quest is in Tanaris.|
C Glacial Gloves|QID|9239|QO|3|L|14227 2|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Ironweb Spider Silk (2) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Gloves|QID|9239|QO|4|L|22682 5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (5). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Gloves|QID|9239|QO|5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 200 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Vest|QID|9240|QO|1|L|22682 8|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (8). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Vest|QID|9240|QO|2|L|14048 8|Z|1446; Tanaris|LVL|60|N|Bolt of Runecloth (8) No coordinates on the wiki; the quest is in Tanaris.|
C Glacial Vest|QID|9240|QO|3|L|7080 6|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (6) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Vest|QID|9240|QO|4|L|14227 4|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Ironweb Spider Silk (4) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Vest|QID|9240|QO|5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Argent Dawn (Exalted) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Glacial Vest|QID|9240|QO|6|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 300 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Bracers|QID|9241|QO|1|L|22682 4|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (4). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Bracers|QID|9241|QO|2|L|12810 12|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Enchanted Leather (12) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Bracers|QID|9241|QO|3|L|7080 3|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (3) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Bracers|QID|9241|QO|4|L|15407 3|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Cured Rugged Hide (3) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Bracers|QID|9241|QO|5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 200 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Gloves|QID|9242|QO|1|L|22682 5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (5). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Gloves|QID|9242|QO|2|L|12810 12|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Enchanted Leather (12) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Gloves|QID|9242|QO|3|L|7080 3|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (3) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Gloves|QID|9242|QO|4|L|15407 3|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Cured Rugged Hide (3) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Gloves|QID|9242|QO|5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 200 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Tunic|QID|9243|QO|1|L|22682 8|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (8). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Tunic|QID|9243|QO|2|L|12810 16|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Enchanted Leather (16) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Tunic|QID|9243|QO|3|L|7080 5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (5) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Tunic|QID|9243|QO|4|L|15407 5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Cured Rugged Hide (5) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Tunic|QID|9243|QO|5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Argent Dawn (Exalted) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Polar Tunic|QID|9243|QO|6|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 300 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Bracers|QID|9244|QO|1|L|22682 4|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (4). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Bracers|QID|9244|QO|2|L|15408 16|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Heavy Scorpid Scale (16) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Bracers|QID|9244|QO|3|L|7080 5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (5) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Bracers|QID|9244|QO|4|L|15407 3|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Cured Rugged Hide (3) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Bracers|QID|9244|QO|5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Required Money: 200 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Gauntlets|QID|9245|QO|1|L|22682 5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (5). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Gauntlets|QID|9245|QO|2|L|15408 16|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Heavy Scorpid Scale (16) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Gauntlets|QID|9245|QO|3|L|7080 5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (5) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Gauntlets|QID|9245|QO|4|L|15407 3|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Cured Rugged Hide (3) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Gauntlets|QID|9245|QO|5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Required Money: 200 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Breastplate|QID|9246|QO|1|L|22682 8|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Frozen Rune (8). No exact spot on the wiki. Frozen Rune is a high level consumable found within Naxxramas. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Breastplate|QID|9246|QO|2|L|15408 24|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Heavy Scorpid Scale (24) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Breastplate|QID|9246|QO|3|L|7080 7|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Essence of Water (7) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Breastplate|QID|9246|QO|4|L|15407 5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Cured Rugged Hide (5) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Breastplate|QID|9246|QO|5|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Argent Dawn (Exalted) No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
C Icy Scale Breastplate|QID|9246|QO|6|M|61.7,79.6|Z|1423; Eastern Plaguelands|LVL|60|N|Required money: 300 No coordinates on the wiki; the quest is in Eastern Plaguelands. (location: community quest database spawn of npc 8520, drops item 7080)|
T The Fall of Kel'Thuzad|QID|9120|M|82.1,58.4|Z|1423; Eastern Plaguelands|LVL|60|N|To Father Inigo Montoy. (location: Blizzard map data for Light's Hope Chapel; Inigo Montoy's own page has no point)|
T Omarion's Handbook|QID|9233|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Icebane Gauntlets|QID|9234|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Icebane Bracers|QID|9235|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Glacial Cloak|QID|9237|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Glacial Wrists|QID|9238|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Glacial Gloves|QID|9239|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Glacial Vest|QID|9240|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Polar Bracers|QID|9241|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Polar Gloves|QID|9242|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Polar Tunic|QID|9243|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Icy Scale Bracers|QID|9244|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Icy Scale Gauntlets|QID|9245|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Icy Scale Breastplate|QID|9246|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Ramaladni's Icy Grasp|QID|9230|M|81.6,58.0|Z|1423; Eastern Plaguelands|LVL|60|N|To Korfax, Champion of the Light.|
T The Only Song I Know...|QID|9232|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
T Icebane Breastplate|QID|9236|M|81.0,59.5|Z|1423; Eastern Plaguelands|LVL|60|N|To Craftsman Wilhelm.|
]==] })
R({ id="dungeon:tbc:onyxia-s-lair:Alliance", name="Onyxia's Lair (Alliance)", type="Dungeons", folder="Classic Raids", folderOrder=1, instance="Raid", zone=1445, faction="Alliance", minlevel=60, maxlevel=70, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Victory for the Alliance|QID|7495|U|18423|Z|248; Onyxia's Lair|FACTION|Alliance|LVL|60|N|Starts from the item Head of Onyxia (Classic). (zone only: the wiki's Head of Onyxia (Classic) page names where it drops, with no point)|
D Enter Onyxia's Lair|M|52.9,77.7|Z|1445; Dustwallow Marsh|N|The entrance to Onyxia's Lair (Wyrmbog, Dustwallow Marsh). (location: Blizzard Map table, where a ghost returns to the instance)|
T Victory for the Alliance|QID|7495|Z|248; Onyxia's Lair|FACTION|Alliance|LVL|60|N|To King Varian Wrynn. No exact spot on the wiki. Take the Head of Onyxia to King Varian Wrynn in Stormwind.|
A Celebrating Good Times|QID|7496|PRE|7495|M|34.7,21.6|Z|1429; Elwynn Forest|FACTION|Alliance|LVL|60|N|From King Varian Wrynn. No coordinates on the wiki; the quest is in Elwynn Forest. (location: cmangos/tbc-db spawn of npc 1748)|
T Celebrating Good Times|QID|7496|M|61.9,78.3|Z|1453; Stormwind City|FACTION|Alliance|LVL|60|N|To Major Mattingly.|
]==] })
R({ id="dungeon:tbc:onyxia-s-lair:Horde", name="Onyxia's Lair (Horde)", type="Dungeons", folder="Classic Raids", folderOrder=1, instance="Raid", zone=1445, faction="Horde", minlevel=60, maxlevel=70, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Victory for the Horde|QID|7490|U|18422|Z|248; Onyxia's Lair|FACTION|Horde|LVL|60|N|Starts from the item Head of Onyxia (Classic). (zone only: the wiki's Head of Onyxia (Classic) page names where it drops, with no point)|
D Enter Onyxia's Lair|M|52.9,77.7|Z|1445; Dustwallow Marsh|N|The entrance to Onyxia's Lair (Wyrmbog, Dustwallow Marsh). (location: Blizzard Map table, where a ghost returns to the instance)|
T Victory for the Horde|QID|7490|Z|248; Onyxia's Lair|FACTION|Horde|LVL|60|N|To Thrall. No exact spot on the wiki. Take the Head of Onyxia to Thrall in Orgrimmar.|
A For All To See|QID|7491|PRE|7490|M|31.7,37.8|Z|1454; Orgrimmar|FACTION|Horde|LVL|60|N|From Thrall. No coordinates on the wiki; the quest is in Orgrimmar. (location: cmangos/tbc-db spawn of npc 4949)|
T For All To See|QID|7491|M|51.7,75.5|Z|1454; Orgrimmar|FACTION|Horde|LVL|60|N|To Overlord Runthak. (location: wiki revision 2923215) (location: server spawn data and community quest database agree)|
]==] })
R({ id="dungeon:tbc:ruins-of-ahn-qiraj", name="Ruins of Ahn'Qiraj", type="Dungeons", folder="Classic Raids", folderOrder=1, instance="Raid", zone=1451, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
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
A The Fall of Ossirian|QID|8791|U|21220|Z|247; Ruins of Ahn'Qiraj|N|Starts from the item Head of Ossirian the Unscarred. (zone only: the wiki's Head of Ossirian the Unscarred page names where it drops, with no point)|
C Shroud of Unspoken Names|QID|8694|QO|5|Z|1451; Silithus|C|Warlock|N|Cenarion Circle (Revered) No coordinates on the wiki; the quest is in Silithus.|
C Gavel of Infinite Wisdom|QID|8705|QO|5|C|Priest|N|Cenarion Circle (Exalted) No coordinates on the wiki.|
D Enter Ruins of Ahn'Qiraj|M|29.0,92.8|Z|1451; Silithus|N|The entrance to Ruins of Ahn'Qiraj (Ahn'Qiraj: The Fallen Kingdom). (location: Blizzard Map table, where a ghost returns to the instance)|
C Signet of Unyielding Strength|QID|8556|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Warrior|N|Qiraji Magisterial Ring. Inside Ruins of Ahn'Qiraj.|
C Signet of Unyielding Strength|QID|8556|QO|2|L|20868 2|Z|247; Ruins of Ahn'Qiraj|C|Warrior|N|Lambent Idol (2). Inside Ruins of Ahn'Qiraj.|
C Signet of Unyielding Strength|QID|8556|QO|3|L|20861 5|Z|247; Ruins of Ahn'Qiraj|C|Warrior|N|Bronze Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Signet of Unyielding Strength|QID|8556|QO|4|L|20865 5|Z|247; Ruins of Ahn'Qiraj|C|Warrior|N|Ivory Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Signet of Unyielding Strength|QID|8556|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Warrior|N|Cenarion Circle (Honored). Inside Ruins of Ahn'Qiraj.|
C Drape of Unyielding Strength|QID|8557|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Warrior|N|Qiraji Martial Drape. Inside Ruins of Ahn'Qiraj.|
C Drape of Unyielding Strength|QID|8557|QO|2|L|20867 2|M|59.7,28.2;61.1,50.3;40.8,32.2;41.6,46.0|Z|247; Ruins of Ahn'Qiraj|C|Warrior|N|Onyx Idol (2)|
C Drape of Unyielding Strength|QID|8557|QO|3|L|20860 5|Z|247; Ruins of Ahn'Qiraj|C|Warrior|N|Silver Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Drape of Unyielding Strength|QID|8557|QO|4|L|20864 5|Z|247; Ruins of Ahn'Qiraj|C|Warrior|N|Bone Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Drape of Unyielding Strength|QID|8557|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Warrior|N|Cenarion Circle (Revered). Inside Ruins of Ahn'Qiraj.|
C Sickle of Unyielding Strength|QID|8558|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Warrior|N|Qiraji Spiked Hilt. Inside Ruins of Ahn'Qiraj.|
C Sickle of Unyielding Strength|QID|8558|QO|2|L|20873 2|M|59.7,28.2;61.1,50.3;40.8,32.2;41.6,46.0|Z|247; Ruins of Ahn'Qiraj|C|Warrior|N|Alabaster Idol (2)|
C Sickle of Unyielding Strength|QID|8558|QO|3|L|20862 5|Z|247; Ruins of Ahn'Qiraj|C|Warrior|N|Crystal Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Sickle of Unyielding Strength|QID|8558|QO|4|L|20858 5|Z|247; Ruins of Ahn'Qiraj|C|Warrior|N|Stone Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Sickle of Unyielding Strength|QID|8558|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Warrior|N|Cenarion Circle (Exalted). Inside Ruins of Ahn'Qiraj.|
C Shroud of Infinite Wisdom|QID|8689|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Priest|N|Qiraji Martial Drape. Inside Ruins of Ahn'Qiraj.|
C Shroud of Infinite Wisdom|QID|8689|QO|2|L|20870 2|M|59.7,28.2;61.1,50.3;40.8,32.2;41.6,46.0|Z|247; Ruins of Ahn'Qiraj|C|Priest|N|Jasper Idol (2)|
C Shroud of Infinite Wisdom|QID|8689|QO|3|L|20859 5|Z|247; Ruins of Ahn'Qiraj|C|Priest|N|Gold Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Shroud of Infinite Wisdom|QID|8689|QO|4|L|20863 5|Z|247; Ruins of Ahn'Qiraj|C|Priest|N|Clay Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Shroud of Infinite Wisdom|QID|8689|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Priest|N|Cenarion Circle (Revered). Inside Ruins of Ahn'Qiraj.|
C Cloak of the Gathering Storm|QID|8690|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Shaman|N|Qiraji Regal Drape. Inside Ruins of Ahn'Qiraj.|
C Cloak of the Gathering Storm|QID|8690|QO|2|L|20871 2|Z|247; Ruins of Ahn'Qiraj|C|Shaman|N|Obsidian Idol (2). Inside Ruins of Ahn'Qiraj.|
C Cloak of the Gathering Storm|QID|8690|QO|3|L|20859 5|Z|247; Ruins of Ahn'Qiraj|C|Shaman|N|Gold Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Cloak of the Gathering Storm|QID|8690|QO|4|L|20863 5|Z|247; Ruins of Ahn'Qiraj|C|Shaman|N|Clay Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Cloak of the Gathering Storm|QID|8690|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Shaman|N|Cenarion Circle (Revered). Inside Ruins of Ahn'Qiraj.|
C Drape of Vaulted Secrets|QID|8691|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Mage|N|Qiraji Martial Drape. Inside Ruins of Ahn'Qiraj.|
C Drape of Vaulted Secrets|QID|8691|QO|2|M|59.7,28.2;61.1,50.3;40.8,32.2;41.6,46.0|Z|247; Ruins of Ahn'Qiraj|C|Mage|N|Alabaster Idol x2|
C Drape of Vaulted Secrets|QID|8691|QO|3|Z|247; Ruins of Ahn'Qiraj|C|Mage|N|Stone Scarab x5. Inside Ruins of Ahn'Qiraj.|
C Drape of Vaulted Secrets|QID|8691|QO|4|Z|247; Ruins of Ahn'Qiraj|C|Mage|N|Crystal Scarab x5. Inside Ruins of Ahn'Qiraj.|
C Drape of Vaulted Secrets|QID|8691|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Mage|N|Cenarion Circle (Revered). Inside Ruins of Ahn'Qiraj.|
C Cloak of Unending Life|QID|8692|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Druid|N|Qiraji Regal Drape. Inside Ruins of Ahn'Qiraj.|
C Cloak of Unending Life|QID|8692|QO|2|L|20872 2|M|59.7,28.2;61.1,50.3;40.8,32.2;41.6,46.0|Z|247; Ruins of Ahn'Qiraj|C|Druid|N|Vermillion Idol (2)|
C Cloak of Unending Life|QID|8692|QO|3|L|20860 5|Z|247; Ruins of Ahn'Qiraj|C|Druid|N|Silver Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Cloak of Unending Life|QID|8692|QO|4|L|20864 5|Z|247; Ruins of Ahn'Qiraj|C|Druid|N|Bone Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Cloak of Unending Life|QID|8692|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Druid|N|Cenarion Circle (Revered). Inside Ruins of Ahn'Qiraj.|
C Cloak of Veiled Shadows|QID|8693|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Rogue|N|Qiraji Martial Drape. Inside Ruins of Ahn'Qiraj.|
C Cloak of Veiled Shadows|QID|8693|QO|2|L|20866 2|M|59.7,28.2;61.1,50.3;40.8,32.2;41.6,46.0|Z|247; Ruins of Ahn'Qiraj|C|Rogue|N|Azure Idol (2)|
C Cloak of Veiled Shadows|QID|8693|QO|3|L|20861 5|Z|247; Ruins of Ahn'Qiraj|C|Rogue|N|Bronze Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Cloak of Veiled Shadows|QID|8693|QO|4|L|20865 5|Z|247; Ruins of Ahn'Qiraj|C|Rogue|N|Ivory Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Cloak of Veiled Shadows|QID|8693|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Rogue|N|Cenarion Circle (Revered). Inside Ruins of Ahn'Qiraj.|
C Shroud of Unspoken Names|QID|8694|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Warlock|N|Qiraji Regal Drape. Inside Ruins of Ahn'Qiraj.|
C Shroud of Unspoken Names|QID|8694|QO|2|L|20869 2|M|59.7,28.2;61.1,50.3;40.8,32.2;41.6,46.0|Z|247; Ruins of Ahn'Qiraj|C|Warlock|N|Amber Idol (2)|
C Shroud of Unspoken Names|QID|8694|QO|3|L|20865 5|Z|247; Ruins of Ahn'Qiraj|C|Warlock|N|Ivory Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Shroud of Unspoken Names|QID|8694|QO|4|L|20861 5|Z|247; Ruins of Ahn'Qiraj|C|Warlock|N|Bronze Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Cape of Eternal Justice|QID|8695|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Paladin|N|Qiraji Regal Drape. Inside Ruins of Ahn'Qiraj.|
C Cape of Eternal Justice|QID|8695|QO|2|L|20871 2|Z|247; Ruins of Ahn'Qiraj|C|Paladin|N|Obsidian Idol (2). Inside Ruins of Ahn'Qiraj.|
C Cape of Eternal Justice|QID|8695|QO|3|L|20859 5|Z|247; Ruins of Ahn'Qiraj|C|Paladin|N|Gold Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Cape of Eternal Justice|QID|8695|QO|4|L|20863 5|Z|247; Ruins of Ahn'Qiraj|C|Paladin|N|Clay Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Cape of Eternal Justice|QID|8695|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Paladin|N|Cenarion Circle (Revered). Inside Ruins of Ahn'Qiraj.|
C Cloak of the Unseen Path|QID|8696|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Hunter|N|Qiraji Regal Drape. Inside Ruins of Ahn'Qiraj.|
C Cloak of the Unseen Path|QID|8696|QO|2|L|20868 2|Z|247; Ruins of Ahn'Qiraj|C|Hunter|N|Lambent Idol (2). Inside Ruins of Ahn'Qiraj.|
C Cloak of the Unseen Path|QID|8696|QO|3|L|20858 5|Z|247; Ruins of Ahn'Qiraj|C|Hunter|N|Stone Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Cloak of the Unseen Path|QID|8696|QO|4|L|20862 5|Z|247; Ruins of Ahn'Qiraj|C|Hunter|N|Crystal Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Cloak of the Unseen Path|QID|8696|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Hunter|N|Cenarion Circle. Inside Ruins of Ahn'Qiraj.|
C Ring of Infinite Wisdom|QID|8697|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Priest|N|Qiraji Ceremonial Ring. Inside Ruins of Ahn'Qiraj.|
C Ring of Infinite Wisdom|QID|8697|QO|2|L|20871 2|Z|247; Ruins of Ahn'Qiraj|C|Priest|N|Obsidian Idol (2). Inside Ruins of Ahn'Qiraj.|
C Ring of Infinite Wisdom|QID|8697|QO|3|L|20860 5|Z|247; Ruins of Ahn'Qiraj|C|Priest|N|Silver Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Ring of Infinite Wisdom|QID|8697|QO|4|L|20864 5|Z|247; Ruins of Ahn'Qiraj|C|Priest|N|Bone Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Ring of Infinite Wisdom|QID|8697|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Priest|N|Cenarion Circle (Honored). Inside Ruins of Ahn'Qiraj.|
C Ring of the Gathering Storm|QID|8698|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Shaman|N|Qiraji Magisterial Ring. Inside Ruins of Ahn'Qiraj.|
C Ring of the Gathering Storm|QID|8698|QO|2|L|20872 2|M|59.7,28.2;61.1,50.3;40.8,32.2;41.6,46.0|Z|247; Ruins of Ahn'Qiraj|C|Shaman|N|Vermillion Idol (2)|
C Ring of the Gathering Storm|QID|8698|QO|3|L|20860 5|Z|247; Ruins of Ahn'Qiraj|C|Shaman|N|Silver Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Ring of the Gathering Storm|QID|8698|QO|4|L|20864 5|Z|247; Ruins of Ahn'Qiraj|C|Shaman|N|Bone Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Ring of the Gathering Storm|QID|8698|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Shaman|N|Cenarion Circle (Honored). Inside Ruins of Ahn'Qiraj.|
C Band of Vaulted Secrets|QID|8699|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Mage|N|Qiraji Magisterial Ring. Inside Ruins of Ahn'Qiraj.|
C Band of Vaulted Secrets|QID|8699|QO|2|L|20866 2|M|59.7,28.2;61.1,50.3;40.8,32.2;41.6,46.0|Z|247; Ruins of Ahn'Qiraj|C|Mage|N|Azure Idol (2)|
C Band of Vaulted Secrets|QID|8699|QO|3|L|20859 5|Z|247; Ruins of Ahn'Qiraj|C|Mage|N|Gold Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Band of Vaulted Secrets|QID|8699|QO|4|L|20863 5|Z|247; Ruins of Ahn'Qiraj|C|Mage|N|Clay Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Band of Vaulted Secrets|QID|8699|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Mage|N|Cenarion Circle (Honored). Inside Ruins of Ahn'Qiraj.|
C Band of Veiled Shadows|QID|8701|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Rogue|N|Qiraji Ceremonial Ring. Inside Ruins of Ahn'Qiraj.|
C Band of Veiled Shadows|QID|8701|QO|2|L|20867 2|M|59.7,28.2;61.1,50.3;40.8,32.2;41.6,46.0|Z|247; Ruins of Ahn'Qiraj|C|Rogue|N|Onyx Idol (2)|
C Band of Veiled Shadows|QID|8701|QO|3|L|20858 5|Z|247; Ruins of Ahn'Qiraj|C|Rogue|N|Stone Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Band of Veiled Shadows|QID|8701|QO|4|L|20862 5|Z|247; Ruins of Ahn'Qiraj|C|Rogue|N|Crystal Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Band of Veiled Shadows|QID|8701|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Rogue|N|Cenarion Circle (Honored). Inside Ruins of Ahn'Qiraj.|
C Ring of Unspoken Names|QID|8702|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Warlock|N|Qiraji Ceremonial Ring. Inside Ruins of Ahn'Qiraj.|
C Ring of Unspoken Names|QID|8702|QO|2|L|20870 2|M|59.7,28.2;61.1,50.3;40.8,32.2;41.6,46.0|Z|247; Ruins of Ahn'Qiraj|C|Warlock|N|Jasper Idol (2)|
C Ring of Unspoken Names|QID|8702|QO|3|L|20858 5|Z|247; Ruins of Ahn'Qiraj|C|Warlock|N|Stone Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Ring of Unspoken Names|QID|8702|QO|4|L|20862 5|Z|247; Ruins of Ahn'Qiraj|C|Warlock|N|Crystal Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Ring of Unspoken Names|QID|8702|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Warlock|N|Cenarion Circle (Honored). Inside Ruins of Ahn'Qiraj.|
C Ring of Eternal Justice|QID|8703|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Paladin|N|Qiraji Magisterial Ring. Inside Ruins of Ahn'Qiraj.|
C Ring of Eternal Justice|QID|8703|QO|2|L|20872 2|M|59.7,28.2;61.1,50.3;40.8,32.2;41.6,46.0|Z|247; Ruins of Ahn'Qiraj|C|Paladin|N|Vermillion Idol (2)|
C Ring of Eternal Justice|QID|8703|QO|3|L|20860 5|Z|247; Ruins of Ahn'Qiraj|C|Paladin|N|Silver Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Ring of Eternal Justice|QID|8703|QO|4|L|20864 5|Z|247; Ruins of Ahn'Qiraj|C|Paladin|N|Bone Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Ring of Eternal Justice|QID|8703|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Paladin|N|Cenarion Circle (Honored). Inside Ruins of Ahn'Qiraj.|
C Signet of the Unseen Path|QID|8704|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Hunter|N|Qiraji Ceremonial Ring. Inside Ruins of Ahn'Qiraj.|
C Signet of the Unseen Path|QID|8704|QO|2|L|20869 2|M|59.7,28.2;61.1,50.3;40.8,32.2;41.6,46.0|Z|247; Ruins of Ahn'Qiraj|C|Hunter|N|Amber Idol (2)|
C Signet of the Unseen Path|QID|8704|QO|3|L|20859 5|Z|247; Ruins of Ahn'Qiraj|C|Hunter|N|Gold Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Signet of the Unseen Path|QID|8704|QO|4|L|20863 5|Z|247; Ruins of Ahn'Qiraj|C|Hunter|N|Clay Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Signet of the Unseen Path|QID|8704|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Hunter|N|Cenarion Circle (Honored). Inside Ruins of Ahn'Qiraj.|
C Gavel of Infinite Wisdom|QID|8705|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Priest|N|Qiraji Ornate Hilt. Inside Ruins of Ahn'Qiraj.|
C Gavel of Infinite Wisdom|QID|8705|QO|2|L|20868 2|Z|247; Ruins of Ahn'Qiraj|C|Priest|N|Lambent Idol (2). Inside Ruins of Ahn'Qiraj.|
C Gavel of Infinite Wisdom|QID|8705|QO|3|L|20861 5|Z|247; Ruins of Ahn'Qiraj|C|Priest|N|Bronze Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Gavel of Infinite Wisdom|QID|8705|QO|4|L|20865 5|Z|247; Ruins of Ahn'Qiraj|C|Priest|N|Ivory Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Hammer of the Gathering Storm|QID|8706|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Shaman|N|Qiraji Spiked Hilt. Inside Ruins of Ahn'Qiraj.|
C Hammer of the Gathering Storm|QID|8706|QO|2|L|20869 2|M|59.7,28.2;61.1,50.3;40.8,32.2;41.6,46.0|Z|247; Ruins of Ahn'Qiraj|C|Shaman|N|Amber Idol (2)|
C Hammer of the Gathering Storm|QID|8706|QO|3|L|20865 5|Z|247; Ruins of Ahn'Qiraj|C|Shaman|N|Ivory Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Hammer of the Gathering Storm|QID|8706|QO|4|L|20861 5|Z|247; Ruins of Ahn'Qiraj|C|Shaman|N|Bronze Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Hammer of the Gathering Storm|QID|8706|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Shaman|N|Cenarion Circle (Exalted). Inside Ruins of Ahn'Qiraj.|
C Blade of Vaulted Secrets|QID|8707|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Mage|N|Qiraji Ornate Hilt. Inside Ruins of Ahn'Qiraj.|
C Blade of Vaulted Secrets|QID|8707|QO|2|L|20871 2|Z|247; Ruins of Ahn'Qiraj|C|Mage|N|Obsidian Idol (2). Inside Ruins of Ahn'Qiraj.|
C Blade of Vaulted Secrets|QID|8707|QO|3|L|20860 5|Z|247; Ruins of Ahn'Qiraj|C|Mage|N|Silver Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Blade of Vaulted Secrets|QID|8707|QO|4|L|20864 5|Z|247; Ruins of Ahn'Qiraj|C|Mage|N|Bone Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Blade of Vaulted Secrets|QID|8707|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Mage|N|Cenarion Circle (Exalted). Inside Ruins of Ahn'Qiraj.|
C Mace of Unending Life|QID|8708|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Druid|N|Qiraji Ornate Hilt. Inside Ruins of Ahn'Qiraj.|
C Mace of Unending Life|QID|8708|QO|2|L|20870 2|M|59.7,28.2;61.1,50.3;40.8,32.2;41.6,46.0|Z|247; Ruins of Ahn'Qiraj|C|Druid|N|Jasper Idol (2)|
C Mace of Unending Life|QID|8708|QO|3|L|20862 5|Z|247; Ruins of Ahn'Qiraj|C|Druid|N|Crystal Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Mace of Unending Life|QID|8708|QO|4|L|20858 5|Z|247; Ruins of Ahn'Qiraj|C|Druid|N|Stone Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Mace of Unending Life|QID|8708|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Druid|N|Cenarion Circle (Exalted). Inside Ruins of Ahn'Qiraj.|
C Dagger of Veiled Shadows|QID|8709|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Rogue|N|Qiraji Spiked Hilt. Inside Ruins of Ahn'Qiraj.|
C Dagger of Veiled Shadows|QID|8709|QO|2|L|20872 2|M|59.7,28.2;61.1,50.3;40.8,32.2;41.6,46.0|Z|247; Ruins of Ahn'Qiraj|C|Rogue|N|Vermillion Idol (2)|
C Dagger of Veiled Shadows|QID|8709|QO|3|L|20859 5|Z|247; Ruins of Ahn'Qiraj|C|Rogue|N|Gold Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Dagger of Veiled Shadows|QID|8709|QO|4|L|20863 5|Z|247; Ruins of Ahn'Qiraj|C|Rogue|N|Clay Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Dagger of Veiled Shadows|QID|8709|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Rogue|N|Cenarion Circle (Exalted). Inside Ruins of Ahn'Qiraj.|
C Kris of Unspoken Names|QID|8710|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Warlock|N|Qiraji Ornate Hilt. Inside Ruins of Ahn'Qiraj.|
C Kris of Unspoken Names|QID|8710|QO|2|L|20867 2|M|59.7,28.2;61.1,50.3;40.8,32.2;41.6,46.0|Z|247; Ruins of Ahn'Qiraj|C|Warlock|N|Onyx Idol (2)|
C Kris of Unspoken Names|QID|8710|QO|3|L|20859 5|Z|247; Ruins of Ahn'Qiraj|C|Warlock|N|Gold Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Kris of Unspoken Names|QID|8710|QO|4|L|20863 5|Z|247; Ruins of Ahn'Qiraj|C|Warlock|N|Clay Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Kris of Unspoken Names|QID|8710|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Warlock|N|Cenarion Circle (Exalted). Inside Ruins of Ahn'Qiraj.|
C Blade of Eternal Justice|QID|8711|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Paladin|N|Qiraji Spiked Hilt. Inside Ruins of Ahn'Qiraj.|
C Blade of Eternal Justice|QID|8711|QO|2|L|20869 2|M|59.7,28.2;61.1,50.3;40.8,32.2;41.6,46.0|Z|247; Ruins of Ahn'Qiraj|C|Paladin|N|Amber Idol (2)|
C Blade of Eternal Justice|QID|8711|QO|3|L|20861 5|Z|247; Ruins of Ahn'Qiraj|C|Paladin|N|Bronze Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Blade of Eternal Justice|QID|8711|QO|4|L|20865 5|Z|247; Ruins of Ahn'Qiraj|C|Paladin|N|Ivory Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Blade of Eternal Justice|QID|8711|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Paladin|N|Cenarion Circle (Exalted). Inside Ruins of Ahn'Qiraj.|
C Scythe of the Unseen Path|QID|8712|QO|1|Z|247; Ruins of Ahn'Qiraj|C|Hunter|N|Qiraji Spiked Hilt. Inside Ruins of Ahn'Qiraj.|
C Scythe of the Unseen Path|QID|8712|QO|2|L|20866 2|M|59.7,28.2;61.1,50.3;40.8,32.2;41.6,46.0|Z|247; Ruins of Ahn'Qiraj|C|Hunter|N|Azure Idol (2)|
C Scythe of the Unseen Path|QID|8712|QO|3|L|20860 5|Z|247; Ruins of Ahn'Qiraj|C|Hunter|N|Silver Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Scythe of the Unseen Path|QID|8712|QO|4|L|20864 5|Z|247; Ruins of Ahn'Qiraj|C|Hunter|N|Bone Scarab (5). Inside Ruins of Ahn'Qiraj.|
C Scythe of the Unseen Path|QID|8712|QO|5|Z|247; Ruins of Ahn'Qiraj|C|Hunter|N|Cenarion Circle. Inside Ruins of Ahn'Qiraj.|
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
R({ id="dungeon:tbc:temple-of-ahn-qiraj", name="Temple of Ahn'Qiraj", type="Dungeons", folder="Classic Raids", folderOrder=1, instance="Raid", zone=1451, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A C'Thun's Legacy|QID|8801|U|21221|N|Starts from the item Eye of C'Thun. No coordinates on the wiki.|
D Enter Temple of Ahn'Qiraj|M|29.0,92.7|Z|1451; Silithus|N|The entrance to Temple of Ahn'Qiraj (Ahn'Qiraj: The Fallen Kingdom). (location: Blizzard Map table, where a ghost returns to the instance)|
A Mortal Champions|QID|8579|N|From Kandrostrasz. Inside Temple of Ahn'Qiraj.|Z|319; Ahn'Qiraj|
C Mortal Champions|QID|8579|QO|1|Z|319; Ahn'Qiraj|N|Qiraji Lord's Insignia. No exact spot on the wiki. Comes from C'Thun. C'Thun is the final boss in the Temple of Ahn'Qiraj.|
T Mortal Champions|QID|8579|N|To Kandrostrasz. Inside Temple of Ahn'Qiraj.|Z|319; Ahn'Qiraj|
T C'Thun's Legacy|QID|8801|M|32.2,54.1|Z|319; Ahn'Qiraj|N|To Caelestrasz. No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 15379)|
A The Savior of Kalimdor|QID|8802|PRE|8801|M|32.2,54.1|Z|319; Ahn'Qiraj|N|From Caelastrasz. Inside Temple of Ahn'Qiraj. (location: cmangos/tbc-db spawn of npc 15379)|
T The Savior of Kalimdor|QID|8802|M|63.9,53.3|Z|1446; Tanaris|N|To Anachronos.|
]==] })
R({ id="dungeon:tbc:hellfire-ramparts:Alliance", name="Hellfire Ramparts (Alliance)", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1944, faction="Alliance", minlevel=59, maxlevel=67, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A WANTED: Nazan's Riding Crop|QID|11354|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A Dark Tidings|QID|9587|U|23890|Z|347; Hellfire Ramparts|FACTION|Alliance|LVL|59|N|Starts from the item Ominous Letter. (zone only: the wiki's Ominous Letter page names where it drops, with no point)|
D Enter Hellfire Ramparts|M|47.9,53.5|Z|1944; Hellfire Peninsula|N|The entrance to Hellfire Ramparts (Hellfire Citadel, Hellfire Peninsula). (location: Blizzard Map table, where a ghost returns to the instance)|
C WANTED: Nazan's Riding Crop|QID|11354|QO|1|Z|347; Hellfire Ramparts|N|Nazan's Riding Crop. No exact spot on the wiki. If you want the finder's fee that I offer in return, find them flying above the Ramparts at Hellfire Citadel and return with the dragon's riding crop.|
A Weaken the Ramparts|QID|9575|Z|347; Hellfire Ramparts|FACTION|Alliance|LVL|59|N|From Lieutenant Chadwick. Inside Hellfire Ramparts.|
C Weaken the Ramparts|QID|9575|QO|1|Z|347; Hellfire Ramparts|FACTION|Alliance|LVL|59|N|Gargolmar's Hand. Inside Hellfire Ramparts.|
C Weaken the Ramparts|QID|9575|QO|2|Z|347; Hellfire Ramparts|FACTION|Alliance|LVL|59|N|Omor's Hoof. Inside Hellfire Ramparts.|
C Weaken the Ramparts|QID|9575|QO|3|Z|347; Hellfire Ramparts|FACTION|Alliance|LVL|59|N|Nazan's Head. Inside Hellfire Ramparts.|
T WANTED: Nazan's Riding Crop|QID|11354|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T Dark Tidings|QID|9587|M|56.6,66.6|Z|1944; Hellfire Peninsula|FACTION|Alliance|LVL|59|N|To Force Commander Danath Trollbane.|
T Weaken the Ramparts|QID|9575|Z|347; Hellfire Ramparts|FACTION|Alliance|LVL|59|N|To Gunny. No exact spot on the wiki. The wiki lists Gunny at Honor Hold, Hellfire Peninsula.|
A The Blood is Life|QID|9589|PRE|9587|Z|261; The Blood Furnace|FACTION|Alliance|LVL|59|N|From Gunny. No exact spot on the wiki. The wiki lists Gunny at Honor Hold, Hellfire Peninsula.|
C The Blood is Life|QID|9589|QO|1|L|23894 10|M|46.1,51.7;45.0,61.0|Z|1944; Hellfire Peninsula|FACTION|Alliance|LVL|59|N|Fel Orc Blood Vial (10)|
T The Blood is Life|QID|9589|Z|261; The Blood Furnace|FACTION|Alliance|LVL|59|N|To Gunny. No exact spot on the wiki. The wiki lists Gunny at Honor Hold, Hellfire Peninsula.|
A Heart of Rage|QID|9607|PRE|9575|Z|261; The Blood Furnace|FACTION|Alliance|LVL|59|N|From Gunny. No exact spot on the wiki. The wiki lists Gunny at Honor Hold, Hellfire Peninsula.|
C Heart of Rage|QID|9607|QO|1|M|46.1,51.7;45.0,61.0|Z|1944; Hellfire Peninsula|FACTION|Alliance|LVL|59|N|Fully Investigate The Blood Furnace|
T Heart of Rage|QID|9607|M|56.6,66.6|Z|1944; Hellfire Peninsula|FACTION|Alliance|LVL|59|N|To Force Commander Danath Trollbane.|
]==] })
R({ id="dungeon:tbc:hellfire-ramparts:Horde", name="Hellfire Ramparts (Horde)", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1944, faction="Horde", minlevel=59, maxlevel=67, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A A New Beginning|QID|64046|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Orgrimmar.|
T A New Beginning|QID|64046|M|48.0,45.9|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Turn in. No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of npc 3324)|
A Tools for Survival|QID|64048|PRE|64046|M|48.0,45.9|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of npc 3324)|
C Tools for Survival|QID|64048|QO|1|M|40.5,19.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Open the Survival Kit No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of object 410002)|
C Tools for Survival|QID|64048|QO|2|M|39.5,19.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Equip a Weapon No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of object 410003)|
T Tools for Survival|QID|64048|M|48.0,45.9|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Turn in. No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of npc 3324)|
A Combat Training|QID|64050|PRE|64048|M|48.0,45.9|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of npc 3324)|
C Combat Training|QID|64050|QO|1|M|40.0,19.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Train a Spell. No exact spot on the wiki. You can find trainers all around Azeroth, and in capital cities such as here in Orgrimmar, Thunder Bluff, or the Undercity. (location: community quest database spawn of object 410006)|
T Combat Training|QID|64050|M|48.0,45.9|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Turn in. No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of npc 3324)|
A Talented|QID|64052|PRE|64050|M|48.0,45.9|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of npc 3324)|
C Talented|QID|64052|QO|1|M|40.0,19.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|5 Talent Points Allocated No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of object 410008)|
T Talented|QID|64052|M|48.0,45.9|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Turn in. No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of npc 3324)|
A The Dark Portal|QID|64063|PRE|64052|Z|1419; Blasted Lands|FACTION|Horde|LVL|58|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Blasted Lands.|
C The Dark Portal|QID|64063|QO|1|M|50.0,12.0|Z|1411; Durotar|FACTION|Horde|LVL|58|N|Visit Snurk Bucksquick, the Zeppelin Master (location: wiki revision 2591973)|
C The Dark Portal|QID|64063|QO|2|M|31.9,28.6|Z|1434; Stranglethorn Vale|FACTION|Horde|LVL|58|N|Speak to Thysta at Grom'gol Base Camp (location: the wiki's Grom'gol Base Camp page; Thysta's own page has no point)|
T The Dark Portal|QID|64063|M|58.1,56.0|Z|1419; Blasted Lands|FACTION|Horde|LVL|58|N|To Warlord Dar'toon. No coordinates on the wiki; the quest is in Blasted Lands. (location: community quest database spawn of npc 19254)|
A Through the Dark Portal|QID|9407|PRE|64063|M|58.1,56.0|Z|1419; Blasted Lands|FACTION|Horde|LVL|58|N|From Warlord Dar'toon. No coordinates on the wiki; the quest is in Blasted Lands. (location: cmangos/tbc-db spawn of npc 19254)|
T Through the Dark Portal|QID|9407|M|87.4,49.8|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|58|N|To Lieutenant General Orion. No exact spot on the wiki. Lieutenant General Orion is an orc quest giver located at the Stair of Destiny in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19253)|
A Arrival in Outland|QID|10120|PRE|9407|M|87.4,49.8|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From Lieutenant General Orion. No exact spot on the wiki. Lieutenant General Orion is an orc quest giver located at the Stair of Destiny in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19253)|
C Arrival in Outland|QID|10120|FACTION|Horde|N|Lieutenant General Orion at the Dark Portal in Hellfire Peninsula wants you to bring Orion's Report to Vlagga Freyfeather.|
T Arrival in Outland|QID|10120|M|87.3,48.1|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To Vlagga Freyfeather. No exact spot on the wiki. Vlagga Freyfeather is an orc flight master located at the Stair of Destiny in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 18930)|
A Journey to Thrallmar|QID|10289|PRE|10120|M|87.3,48.1|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From Vlagga Freyfeather. No exact spot on the wiki. Vlagga Freyfeather is an orc flight master located at the Stair of Destiny in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 18930)|
T Journey to Thrallmar|QID|10289|M|53.0,39.0|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To General Krakork. (location: the wiki's Thrallmar page; General Krakork's own page has no point)|
A Report to Nazgrel|QID|10291|PRE|10289|M|53.0,39.0|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From General Krakork. (location: the wiki's Thrallmar page; General Krakork's own page has no point)|
C Report to Nazgrel|QID|10291|FACTION|Horde|N|General Krakork in Thrallmar wants you to speak with Nazgrel.|
T Report to Nazgrel|QID|10291|M|55.0,36.0|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To Nazgrel.|
A Eradicate the Burning Legion|QID|10121|PRE|10291|M|55.0,36.0|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From Nazgrel.|
T Eradicate the Burning Legion|QID|10121|M|58.1,41.3|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To Sergeant Shatterskull. No exact spot on the wiki. Sergeant Shatterskull is one of Nazgrel's most trusted warriors stationed at the Supply Caravan just outside of Thrallmar in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19256)|
A Felspark Ravine|QID|10123|PRE|10121|M|58.1,41.3|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From Sergeant Shatterskull. No exact spot on the wiki. Sergeant Shatterskull is one of Nazgrel's most trusted warriors stationed at the Supply Caravan just outside of Thrallmar in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19256)|
C Felspark Ravine|QID|10123|QO|1|T|Dreadcaller|M|67.1,36.2|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Dreadcaller slain. No exact spot on the wiki. Dreadcallers are nathrezim found at Felspark Ravine and the Path of Anguish which send Infernal Invaders to attack Thrallmar in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19434)|
C Felspark Ravine|QID|10123|QO|2|T|Flamewaker Imp|M|66.3,36.6|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Flamewaker Imp slain (4). No exact spot on the wiki. Flamewaker Imps are fel imps found at the Felspark Ravine and Path of Anguish in Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19136)|
C Felspark Ravine|QID|10123|QO|3|T|Infernal Warbringer|M|66.9,55.0|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Infernal Warbringer slain (6) (location: wiki revision 3854480) (location: server spawn data and community quest database agree)|
T Felspark Ravine|QID|10123|M|58.1,41.3|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To Sergeant Shatterskull. No exact spot on the wiki. Sergeant Shatterskull is one of Nazgrel's most trusted warriors stationed at the Supply Caravan just outside of Thrallmar in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19256)|
A Forward Base: Reaver's Fall|QID|10124|PRE|10123|M|58.1,41.3|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From Sergeant Shatterskull. No exact spot on the wiki. Sergeant Shatterskull is one of Nazgrel's most trusted warriors stationed at the Supply Caravan just outside of Thrallmar in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19256)|
T Forward Base: Reaver's Fall|QID|10124|M|65.9,43.7|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To Forward Commander To'arch.|
A Disrupt Their Reinforcements|QID|10208|PRE|10124|M|65.9,43.7|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From Forward Commander To'arch.|
C Disrupt Their Reinforcements|QID|10208|QO|1|U|28478|M|70.8,45.5|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Disrupt Port Xilus No coordinates on the wiki; the quest is in Hellfire Peninsula. (location: cmangos/tbc-db spawn of object 184290)|
C Disrupt Their Reinforcements|QID|10208|QO|2|M|74.0,38.7|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Disrupt Port Kruul No coordinates on the wiki; the quest is in Hellfire Peninsula. (location: cmangos/tbc-db spawn of object 184289)|
T Disrupt Their Reinforcements|QID|10208|M|65.9,43.7|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To Forward Commander To'arch.|
A Mission: Gateways Murketh and Shaadraz|QID|10129|PRE|10208|M|65.9,43.7|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From Forward Commander To'arch.|
C Mission: Gateways Murketh and Shaadraz|QID|10129|QO|1|T|Gateway Murketh|U|28038|M|78.0,47.2|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Gateway Murketh Destroyed No coordinates on the wiki; the quest is in Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19291)|
C Mission: Gateways Murketh and Shaadraz|QID|10129|QO|2|T|Gateway Shaadraz|M|77.7,51.9|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Gateway Shaadraz Destroyed No coordinates on the wiki; the quest is in Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19292)|
T Mission: Gateways Murketh and Shaadraz|QID|10129|M|65.9,43.7|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To Forward Commander To'arch.|
A Mission: The Abyssal Shelf|QID|10162|PRE|10129|M|65.9,43.7|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From Forward Commander To'arch.|
C Mission: The Abyssal Shelf|QID|10162|QO|1|T|Gan'arg Peon|U|28132|M|70.0,12.2|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Gan'arg Peon slain (20) (location: wiki revision 5063360)|
C Mission: The Abyssal Shelf|QID|10162|QO|2|T|Mo'arg Overseer|M|69.9,11.9|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Mo'arg Overseer slain (5)|
C Mission: The Abyssal Shelf|QID|10162|QO|3|T|Fel Cannon (Hellfire Peninsula)|M|72.8,18.2|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Fel Cannon Destroyed (5). No exact spot on the wiki. Fel Cannons are fel cannons found at the Abyssal Shelf in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19399)|
T Mission: The Abyssal Shelf|QID|10162|M|65.9,43.7|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To Forward Commander To'arch.|
A Return to Thrallmar|QID|10388|PRE|10162|M|65.9,43.7|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From Forward Commander To'arch.|
T Return to Thrallmar|QID|10388|M|55.0,36.0|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To Nazgrel.|
A WANTED: Nazan's Riding Crop|QID|11354|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A Weaken the Ramparts|QID|9572|PRE|10388|M|55.0,36.0|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|59|N|From Stone Guard Stok'ton. (location: wiki revision 1617476)|
A Dark Tidings|QID|9588|U|23892|Z|347; Hellfire Ramparts|FACTION|Horde|LVL|59|N|Starts from the item Ominous Letter. (zone only: the wiki's Ominous Letter page names where it drops, with no point)|
D Enter Hellfire Ramparts|M|47.9,53.5|Z|1944; Hellfire Peninsula|N|The entrance to Hellfire Ramparts (Hellfire Citadel, Hellfire Peninsula). (location: Blizzard Map table, where a ghost returns to the instance)|
C WANTED: Nazan's Riding Crop|QID|11354|QO|1|Z|347; Hellfire Ramparts|N|Nazan's Riding Crop. No exact spot on the wiki. If you want the finder's fee that I offer in return, find them flying above the Ramparts at Hellfire Citadel and return with the dragon's riding crop.|
C Weaken the Ramparts|QID|9572|QO|1|Z|347; Hellfire Ramparts|FACTION|Horde|LVL|59|N|Gargolmar's Hand. Inside Hellfire Ramparts.|
C Weaken the Ramparts|QID|9572|QO|2|Z|347; Hellfire Ramparts|FACTION|Horde|LVL|59|N|Omor's Hoof. Inside Hellfire Ramparts.|
C Weaken the Ramparts|QID|9572|QO|3|Z|347; Hellfire Ramparts|FACTION|Horde|LVL|59|N|Nazan's Head. Inside Hellfire Ramparts.|
T WANTED: Nazan's Riding Crop|QID|11354|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T Weaken the Ramparts|QID|9572|M|54.9,36.1|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|59|N|To Caza'rez. (location: wiki revision 2576933)|
T Dark Tidings|QID|9588|M|55.0,36.0|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|59|N|To Nazgrel.|
A The Blood is Life|QID|9590|PRE|9588|M|54.9,36.1|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|59|N|From Caza'rez. (location: wiki revision 2576933)|
C The Blood is Life|QID|9590|QO|1|L|23894 10|M|46.1,51.7;45.0,61.0|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|59|N|Fel Orc Blood Vial (10)|
T The Blood is Life|QID|9590|M|54.9,36.1|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|59|N|To Caza'rez. (location: wiki revision 2576933)|
A Heart of Rage|QID|9608|PRE|9572|M|54.9,36.1|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|59|N|From Caza'rez. (location: wiki revision 2576933)|
C Heart of Rage|QID|9608|QO|1|M|46.1,51.7;45.0,61.0|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|59|N|Fully Investigate The Blood Furnace|
T Heart of Rage|QID|9608|M|55.0,36.0|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|59|N|To Nazgrel.|
]==] })
R({ id="dungeon:tbc:blood-furnace:Alliance", name="Blood Furnace (Alliance)", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1944, faction="Alliance", minlevel=60, maxlevel=68, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Weaken the Ramparts|QID|9575|Z|347; Hellfire Ramparts|FACTION|Alliance|LVL|59|N|From Lieutenant Chadwick. No coordinates on the wiki; the quest is in Hellfire Ramparts.|
C Weaken the Ramparts|QID|9575|QO|1|Z|347; Hellfire Ramparts|FACTION|Alliance|LVL|59|N|Gargolmar's Hand No coordinates on the wiki; the quest is in Hellfire Ramparts.|
C Weaken the Ramparts|QID|9575|QO|2|Z|347; Hellfire Ramparts|FACTION|Alliance|LVL|59|N|Omor's Hoof No coordinates on the wiki; the quest is in Hellfire Ramparts.|
C Weaken the Ramparts|QID|9575|QO|3|Z|347; Hellfire Ramparts|FACTION|Alliance|LVL|59|N|Nazan's Head No coordinates on the wiki; the quest is in Hellfire Ramparts.|
T Weaken the Ramparts|QID|9575|Z|347; Hellfire Ramparts|FACTION|Alliance|LVL|59|N|To Gunny. No exact spot on the wiki. The wiki lists Gunny at Honor Hold, Hellfire Peninsula.|
A Dark Tidings|QID|9587|U|23890|Z|347; Hellfire Ramparts|FACTION|Alliance|LVL|59|N|Starts from the item Ominous Letter. (zone only: the wiki's Ominous Letter page names where it drops, with no point)|
T Dark Tidings|QID|9587|M|56.6,66.6|Z|1944; Hellfire Peninsula|FACTION|Alliance|LVL|59|N|To Force Commander Danath Trollbane.|
A WANTED: Keli'dan's Feathered Stave|QID|11362|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
D Enter Blood Furnace|M|46.1,51.7|Z|1944; Hellfire Peninsula|N|The entrance to Blood Furnace (Hellfire Citadel, Hellfire Peninsula). (location: Warcraft Wiki, Blood Furnace)|
C WANTED: Keli'dan's Feathered Stave|QID|11362|QO|1|M|46.1,51.7;45.0,61.0|Z|1944; Hellfire Peninsula|N|Keli'dan's Feathered Stave|
A The Blood is Life|QID|9589|PRE|9587|Z|261; The Blood Furnace|FACTION|Alliance|LVL|59|N|From Gunny. No exact spot on the wiki. The wiki lists Gunny at Honor Hold, Hellfire Peninsula.|
C The Blood is Life|QID|9589|QO|1|L|23894 10|M|46.1,51.7;45.0,61.0|Z|1944; Hellfire Peninsula|FACTION|Alliance|LVL|59|N|Fel Orc Blood Vial (10)|
T The Blood is Life|QID|9589|Z|261; The Blood Furnace|FACTION|Alliance|LVL|59|N|To Gunny. No exact spot on the wiki. The wiki lists Gunny at Honor Hold, Hellfire Peninsula.|
A Heart of Rage|QID|9607|PRE|9575|Z|261; The Blood Furnace|FACTION|Alliance|LVL|59|N|From Gunny. No exact spot on the wiki. The wiki lists Gunny at Honor Hold, Hellfire Peninsula.|
C Heart of Rage|QID|9607|QO|1|M|46.1,51.7;45.0,61.0|Z|1944; Hellfire Peninsula|FACTION|Alliance|LVL|59|N|Fully Investigate The Blood Furnace|
T WANTED: Keli'dan's Feathered Stave|QID|11362|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T Heart of Rage|QID|9607|M|56.6,66.6|Z|1944; Hellfire Peninsula|FACTION|Alliance|LVL|59|N|To Force Commander Danath Trollbane.|
]==] })
R({ id="dungeon:tbc:blood-furnace:Horde", name="Blood Furnace (Horde)", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1944, faction="Horde", minlevel=60, maxlevel=68, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A A New Beginning|QID|64046|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Orgrimmar.|
T A New Beginning|QID|64046|M|48.0,45.9|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Turn in. No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of npc 3324)|
A Tools for Survival|QID|64048|PRE|64046|M|48.0,45.9|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of npc 3324)|
C Tools for Survival|QID|64048|QO|1|M|40.5,19.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Open the Survival Kit No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of object 410002)|
C Tools for Survival|QID|64048|QO|2|M|39.5,19.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Equip a Weapon No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of object 410003)|
T Tools for Survival|QID|64048|M|48.0,45.9|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Turn in. No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of npc 3324)|
A Combat Training|QID|64050|PRE|64048|M|48.0,45.9|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of npc 3324)|
C Combat Training|QID|64050|QO|1|M|40.0,19.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Train a Spell. No exact spot on the wiki. You can find trainers all around Azeroth, and in capital cities such as here in Orgrimmar, Thunder Bluff, or the Undercity. (location: community quest database spawn of object 410006)|
T Combat Training|QID|64050|M|48.0,45.9|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Turn in. No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of npc 3324)|
A Talented|QID|64052|PRE|64050|M|48.0,45.9|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of npc 3324)|
C Talented|QID|64052|QO|1|M|40.0,19.0|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|5 Talent Points Allocated No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of object 410008)|
T Talented|QID|64052|M|48.0,45.9|Z|1454; Orgrimmar|FACTION|Horde|LVL|58|N|Turn in. No coordinates on the wiki; the quest is in Orgrimmar. (location: community quest database spawn of npc 3324)|
A The Dark Portal|QID|64063|PRE|64052|Z|1419; Blasted Lands|FACTION|Horde|LVL|58|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Blasted Lands.|
C The Dark Portal|QID|64063|QO|1|M|50.0,12.0|Z|1411; Durotar|FACTION|Horde|LVL|58|N|Visit Snurk Bucksquick, the Zeppelin Master (location: wiki revision 2591973)|
C The Dark Portal|QID|64063|QO|2|M|31.9,28.6|Z|1434; Stranglethorn Vale|FACTION|Horde|LVL|58|N|Speak to Thysta at Grom'gol Base Camp (location: the wiki's Grom'gol Base Camp page; Thysta's own page has no point)|
T The Dark Portal|QID|64063|M|58.1,56.0|Z|1419; Blasted Lands|FACTION|Horde|LVL|58|N|To Warlord Dar'toon. No coordinates on the wiki; the quest is in Blasted Lands. (location: community quest database spawn of npc 19254)|
A Through the Dark Portal|QID|9407|PRE|64063|M|58.1,56.0|Z|1419; Blasted Lands|FACTION|Horde|LVL|58|N|From Warlord Dar'toon. No coordinates on the wiki; the quest is in Blasted Lands. (location: cmangos/tbc-db spawn of npc 19254)|
T Through the Dark Portal|QID|9407|M|87.4,49.8|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|58|N|To Lieutenant General Orion. No exact spot on the wiki. Lieutenant General Orion is an orc quest giver located at the Stair of Destiny in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19253)|
A Arrival in Outland|QID|10120|PRE|9407|M|87.4,49.8|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From Lieutenant General Orion. No exact spot on the wiki. Lieutenant General Orion is an orc quest giver located at the Stair of Destiny in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19253)|
C Arrival in Outland|QID|10120|FACTION|Horde|N|Lieutenant General Orion at the Dark Portal in Hellfire Peninsula wants you to bring Orion's Report to Vlagga Freyfeather.|
T Arrival in Outland|QID|10120|M|87.3,48.1|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To Vlagga Freyfeather. No exact spot on the wiki. Vlagga Freyfeather is an orc flight master located at the Stair of Destiny in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 18930)|
A Journey to Thrallmar|QID|10289|PRE|10120|M|87.3,48.1|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From Vlagga Freyfeather. No exact spot on the wiki. Vlagga Freyfeather is an orc flight master located at the Stair of Destiny in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 18930)|
T Journey to Thrallmar|QID|10289|M|53.0,39.0|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To General Krakork. (location: the wiki's Thrallmar page; General Krakork's own page has no point)|
A Report to Nazgrel|QID|10291|PRE|10289|M|53.0,39.0|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From General Krakork. (location: the wiki's Thrallmar page; General Krakork's own page has no point)|
C Report to Nazgrel|QID|10291|FACTION|Horde|N|General Krakork in Thrallmar wants you to speak with Nazgrel.|
T Report to Nazgrel|QID|10291|M|55.0,36.0|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To Nazgrel.|
A Eradicate the Burning Legion|QID|10121|PRE|10291|M|55.0,36.0|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From Nazgrel.|
T Eradicate the Burning Legion|QID|10121|M|58.1,41.3|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To Sergeant Shatterskull. No exact spot on the wiki. Sergeant Shatterskull is one of Nazgrel's most trusted warriors stationed at the Supply Caravan just outside of Thrallmar in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19256)|
A Felspark Ravine|QID|10123|PRE|10121|M|58.1,41.3|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From Sergeant Shatterskull. No exact spot on the wiki. Sergeant Shatterskull is one of Nazgrel's most trusted warriors stationed at the Supply Caravan just outside of Thrallmar in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19256)|
C Felspark Ravine|QID|10123|QO|1|T|Dreadcaller|M|67.1,36.2|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Dreadcaller slain. No exact spot on the wiki. Dreadcallers are nathrezim found at Felspark Ravine and the Path of Anguish which send Infernal Invaders to attack Thrallmar in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19434)|
C Felspark Ravine|QID|10123|QO|2|T|Flamewaker Imp|M|66.3,36.6|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Flamewaker Imp slain (4). No exact spot on the wiki. Flamewaker Imps are fel imps found at the Felspark Ravine and Path of Anguish in Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19136)|
C Felspark Ravine|QID|10123|QO|3|T|Infernal Warbringer|M|66.9,55.0|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Infernal Warbringer slain (6) (location: wiki revision 3854480) (location: server spawn data and community quest database agree)|
T Felspark Ravine|QID|10123|M|58.1,41.3|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To Sergeant Shatterskull. No exact spot on the wiki. Sergeant Shatterskull is one of Nazgrel's most trusted warriors stationed at the Supply Caravan just outside of Thrallmar in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19256)|
A Forward Base: Reaver's Fall|QID|10124|PRE|10123|M|58.1,41.3|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From Sergeant Shatterskull. No exact spot on the wiki. Sergeant Shatterskull is one of Nazgrel's most trusted warriors stationed at the Supply Caravan just outside of Thrallmar in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19256)|
T Forward Base: Reaver's Fall|QID|10124|M|65.9,43.7|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To Forward Commander To'arch.|
A Disrupt Their Reinforcements|QID|10208|PRE|10124|M|65.9,43.7|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From Forward Commander To'arch.|
C Disrupt Their Reinforcements|QID|10208|QO|1|U|28478|M|70.8,45.5|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Disrupt Port Xilus No coordinates on the wiki; the quest is in Hellfire Peninsula. (location: cmangos/tbc-db spawn of object 184290)|
C Disrupt Their Reinforcements|QID|10208|QO|2|M|74.0,38.7|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Disrupt Port Kruul No coordinates on the wiki; the quest is in Hellfire Peninsula. (location: cmangos/tbc-db spawn of object 184289)|
T Disrupt Their Reinforcements|QID|10208|M|65.9,43.7|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To Forward Commander To'arch.|
A Mission: Gateways Murketh and Shaadraz|QID|10129|PRE|10208|M|65.9,43.7|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From Forward Commander To'arch.|
C Mission: Gateways Murketh and Shaadraz|QID|10129|QO|1|T|Gateway Murketh|U|28038|M|78.0,47.2|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Gateway Murketh Destroyed No coordinates on the wiki; the quest is in Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19291)|
C Mission: Gateways Murketh and Shaadraz|QID|10129|QO|2|T|Gateway Shaadraz|M|77.7,51.9|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Gateway Shaadraz Destroyed No coordinates on the wiki; the quest is in Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19292)|
T Mission: Gateways Murketh and Shaadraz|QID|10129|M|65.9,43.7|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To Forward Commander To'arch.|
A Mission: The Abyssal Shelf|QID|10162|PRE|10129|M|65.9,43.7|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From Forward Commander To'arch.|
C Mission: The Abyssal Shelf|QID|10162|QO|1|T|Gan'arg Peon|U|28132|M|70.0,12.2|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Gan'arg Peon slain (20) (location: wiki revision 5063360)|
C Mission: The Abyssal Shelf|QID|10162|QO|2|T|Mo'arg Overseer|M|69.9,11.9|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Mo'arg Overseer slain (5)|
C Mission: The Abyssal Shelf|QID|10162|QO|3|T|Fel Cannon (Hellfire Peninsula)|M|72.8,18.2|Z|1944; Hellfire Peninsula|FACTION|Horde|N|Fel Cannon Destroyed (5). No exact spot on the wiki. Fel Cannons are fel cannons found at the Abyssal Shelf in the Hellfire Peninsula. (location: cmangos/tbc-db spawn of npc 19399)|
T Mission: The Abyssal Shelf|QID|10162|M|65.9,43.7|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To Forward Commander To'arch.|
A Return to Thrallmar|QID|10388|PRE|10162|M|65.9,43.7|Z|1944; Hellfire Peninsula|FACTION|Horde|N|From Forward Commander To'arch.|
T Return to Thrallmar|QID|10388|M|55.0,36.0|Z|1944; Hellfire Peninsula|FACTION|Horde|N|To Nazgrel.|
A Weaken the Ramparts|QID|9572|PRE|10388|M|55.0,36.0|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|59|N|From Stone Guard Stok'ton. (location: wiki revision 1617476)|
C Weaken the Ramparts|QID|9572|QO|1|Z|347; Hellfire Ramparts|FACTION|Horde|LVL|59|N|Gargolmar's Hand No coordinates on the wiki; the quest is in Hellfire Ramparts.|
C Weaken the Ramparts|QID|9572|QO|2|Z|347; Hellfire Ramparts|FACTION|Horde|LVL|59|N|Omor's Hoof No coordinates on the wiki; the quest is in Hellfire Ramparts.|
C Weaken the Ramparts|QID|9572|QO|3|Z|347; Hellfire Ramparts|FACTION|Horde|LVL|59|N|Nazan's Head No coordinates on the wiki; the quest is in Hellfire Ramparts.|
T Weaken the Ramparts|QID|9572|M|54.9,36.1|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|59|N|To Caza'rez. (location: wiki revision 2576933)|
A Dark Tidings|QID|9588|U|23892|Z|347; Hellfire Ramparts|FACTION|Horde|LVL|59|N|Starts from the item Ominous Letter. (zone only: the wiki's Ominous Letter page names where it drops, with no point)|
T Dark Tidings|QID|9588|M|55.0,36.0|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|59|N|To Nazgrel.|
A WANTED: Keli'dan's Feathered Stave|QID|11362|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A The Blood is Life|QID|9590|PRE|9588|M|54.9,36.1|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|59|N|From Caza'rez. (location: wiki revision 2576933)|
A Heart of Rage|QID|9608|PRE|9572|M|54.9,36.1|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|59|N|From Caza'rez. (location: wiki revision 2576933)|
D Enter Blood Furnace|M|46.1,51.7|Z|1944; Hellfire Peninsula|N|The entrance to Blood Furnace (Hellfire Citadel, Hellfire Peninsula). (location: Warcraft Wiki, Blood Furnace)|
C WANTED: Keli'dan's Feathered Stave|QID|11362|QO|1|M|46.1,51.7;45.0,61.0|Z|1944; Hellfire Peninsula|N|Keli'dan's Feathered Stave|
C The Blood is Life|QID|9590|QO|1|L|23894 10|M|46.1,51.7;45.0,61.0|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|59|N|Fel Orc Blood Vial (10)|
C Heart of Rage|QID|9608|QO|1|M|46.1,51.7;45.0,61.0|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|59|N|Fully Investigate The Blood Furnace|
T WANTED: Keli'dan's Feathered Stave|QID|11362|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T The Blood is Life|QID|9590|M|54.9,36.1|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|59|N|To Caza'rez. (location: wiki revision 2576933)|
T Heart of Rage|QID|9608|M|55.0,36.0|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|59|N|To Nazgrel.|
]==] })
R({ id="dungeon:tbc:slave-pens", name="Slave Pens", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1946, minlevel=61, maxlevel=69, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Morthis Whisperwing|QID|10955|M|52.0,40.0|Z|1450; Moonglade|C|Druid|LVL|70|N|From Loganaar.|
T Morthis Whisperwing|QID|10955|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|To Morthis Whisperwing.|
A WANTED: The Heart of Quagmirran|QID|11368|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A The Ward of Wakening|QID|10961|PRE|10955|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|From Morthis Whisperwing.|
C The Ward of Wakening|QID|10961|QO|1|L|31950 10|M|61.9,68.7|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|Bogblossom (10). No exact spot on the wiki. Bogblossoms are located on top of the giant mushrooms in Zangarmarsh. (location: community quest database spawn of object 181800, drops item 22786)|
C The Ward of Wakening|QID|10961|QO|3|L|22786 10|M|61.9,68.7|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|Dreaming Glory (10). No exact spot on the wiki. Dreaming Glory is an herb that can be gathered with Herbalism (315). (location: community quest database spawn of object 181800, drops item 22786)|
D Enter Slave Pens|M|49.0,35.6|Z|1946; Zangarmarsh|N|The entrance to Slave Pens (Coilfang Reservoir, Zangarmarsh). (location: Blizzard Map table, where a ghost returns to the instance)|
A The Mark of Vashj|QID|10900|M|57.6,84.0|Z|265; The Slave Pens|N|From Skar'this the Heretic. No coordinates on the wiki; the quest is in The Slave Pens. (location: cmangos/tbc-db spawn of npc 22421)|
T The Mark of Vashj|QID|10900|M|57.6,84.0|Z|265; The Slave Pens|N|To Skar'this the Heretic. No coordinates on the wiki; the quest is in The Slave Pens. (location: cmangos/tbc-db spawn of npc 22421)|
C WANTED: The Heart of Quagmirran|QID|11368|QO|1|Z|265; The Slave Pens|N|The Heart of Quagmirran. Inside Slave Pens.|
C The Ward of Wakening|QID|10961|QO|2|L|22790 10|Z|265; The Slave Pens|C|Druid|LVL|70|N|Ancient Lichen (10). No exact spot on the wiki. Ancient Lichen is an herb that can be gathered with Herbalism (340).|
T WANTED: The Heart of Quagmirran|QID|11368|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T The Ward of Wakening|QID|10961|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|To Morthis Whisperwing.|
A Waking the Sleeper|QID|10964|PRE|10961|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|From Morthis Whisperwing.|
C Waking the Sleeper|QID|10964|C|Druid|LVL|70|N|Use the Ward of Waking to help Clintar Dreamwalker emerge from the Emerald Dream. When he is conscious, speak to him. No exact spot on the wiki. Take the ward with you and travel to Moonglade, to the Stormrage Barrow Dens.|
T Waking the Sleeper|QID|10964|M|75.4,67.0|Z|1450; Moonglade|C|Druid|LVL|70|N|To Clintar Dreamwalker.|
]==] })
R({ id="dungeon:tbc:underbog", name="Underbog", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1946, minlevel=62, maxlevel=70, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Warning the Cenarion Circle|QID|9724|M|78.0,62.0|Z|1946; Zangarmarsh|N|From Ysiel Windsinger.|
T Warning the Cenarion Circle|QID|9724|M|16.0,52.0|Z|1944; Hellfire Peninsula|N|To Amythiel Mistwalker. (location: the wiki's Cenarion Post page; Amythiel Mistwalker's own page has no point)|
A Return to the Marsh|QID|9732|PRE|9724|M|16.0,52.0|Z|1944; Hellfire Peninsula|N|From Amythiel Mistwalker. (location: the wiki's Cenarion Post page; Amythiel Mistwalker's own page has no point)|
T Return to the Marsh|QID|9732|M|78.0,62.0|Z|1946; Zangarmarsh|N|To Ysiel Windsinger.|
A Failed Incursion|QID|9876|PRE|9732|M|78.0,62.0|Z|1946; Zangarmarsh|LVL|62|N|From Ysiel Windsinger.|
C Failed Incursion|QID|9876|LVL|62|N|Ysiel Windsinger wants you to look for signs of Cenarion Expedition Druids near the entrance to Coilfang Reservoir. No exact spot on the wiki. You will have to swim "into" the drain in the middle of Serpent Lake.|
T Failed Incursion|QID|9876|M|50.3,40.8|Z|1946; Zangarmarsh|LVL|62|N|To Watcher Jhang. (location: Blizzard map data for Coilfang Reservoir; Watcher Jhang's own page has no point)|
A WANTED: A Black Stalker Egg|QID|11369|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A Bring Me A Shrubbery!|QID|9715|M|19.7,50.8|Z|1946; Zangarmarsh|LVL|63|N|From Gzhun'tt. (location: the wiki's Sporeggar (town) page; Gzhun'tt's own page has no point)|
A Stalk the Stalker|QID|9719|M|19.7,50.8|Z|1946; Zangarmarsh|LVL|63|N|From Khn'nix. (location: the wiki's Sporeggar (town) page; Khn'nix's own page has no point)|
A Lost in Action|QID|9738|PRE|9876|M|50.3,40.8|Z|1946; Zangarmarsh|LVL|62|N|From Watcher Jhang. (location: Blizzard map data for Coilfang Reservoir; Watcher Jhang's own page has no point)|
C Lost in Action|QID|9738|QO|2|M|95.9,66.4|Z|265; The Slave Pens|LVL|62|N|Naturalist Bite Discovered. No exact spot on the wiki. Weeder Greenthumb & Naturalist Bite can be found in the Slave Pens--Weeder on a ramp above the Betrayer, and Bite in a cage just before Quagmirran. (location: cmangos/tbc-db spawn of npc 17893)|
C Lost in Action|QID|9738|QO|3|M|48.9,83.6|Z|265; The Slave Pens|LVL|62|N|Weeder Greenthumb Discovered. No exact spot on the wiki. Weeder Greenthumb & Naturalist Bite can be found in the Slave Pens--Weeder on a ramp above the Betrayer, and Bite in a cage just before Quagmirran. (location: cmangos/tbc-db spawn of npc 17890)|
D Enter Underbog|M|53.8,34.9|Z|1946; Zangarmarsh|N|The entrance to Underbog (Coilfang Reservoir, Zangarmarsh). (location: Blizzard Map table, where a ghost returns to the instance)|
C WANTED: A Black Stalker Egg|QID|11369|QO|1|Z|262; The Underbog|N|Black Stalker Egg. Inside Underbog.|
C Bring Me A Shrubbery!|QID|9715|QO|1|L|24246 5|Z|262; The Underbog|LVL|63|N|Sanguine Hibiscus (5). Inside Underbog.|
A Oh, It's On!|QID|9717|Z|262; The Underbog|LVL|63|N|From T'shu. No exact spot on the wiki. T'shu is a sporeling quest giver located just inside the entrance to the Underbog.|
C Oh, It's On!|QID|9717|QO|1|M|71.5,86.9|Z|262; The Underbog|LVL|63|N|Underspore Frond No coordinates on the wiki; the quest is in The Underbog. (location: community database objective 1 of quest 9717)|
T Oh, It's On!|QID|9717|Z|262; The Underbog|LVL|63|N|To T'shu. No exact spot on the wiki. T'shu is a sporeling quest giver located just inside the entrance to the Underbog.|
C Stalk the Stalker|QID|9719|QO|1|Z|262; The Underbog|LVL|63|N|Brain of the Black Stalker. Inside Underbog.|
C Lost in Action|QID|9738|QO|1|M|67.4,21.3|Z|262; The Underbog|LVL|62|N|Earthbinder Rayge Discovered No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 17885)|
C Lost in Action|QID|9738|QO|4|M|67.4,21.3|Z|262; The Underbog|LVL|62|N|Windcaller Claw Discovered No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 17885)|
T WANTED: A Black Stalker Egg|QID|11369|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T Bring Me A Shrubbery!|QID|9715|M|19.7,50.8|Z|1946; Zangarmarsh|LVL|63|N|To Gzhun'tt. (location: the wiki's Sporeggar (town) page; Gzhun'tt's own page has no point)|
T Stalk the Stalker|QID|9719|M|19.7,50.8|Z|1946; Zangarmarsh|LVL|63|N|To Khn'nix. (location: the wiki's Sporeggar (town) page; Khn'nix's own page has no point)|
T Lost in Action|QID|9738|M|50.3,40.8|Z|1946; Zangarmarsh|LVL|62|N|To Watcher Jhang. (location: Blizzard map data for Coilfang Reservoir; Watcher Jhang's own page has no point)|
]==] })
R({ id="dungeon:tbc:mana-tombs", name="Mana-Tombs", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1952, minlevel=63, maxlevel=71, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A WANTED: Shaffar's Wondrous Pendant|QID|11373|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A Undercutting the Competition|QID|10165|M|39.6,65.7|Z|1952; Terokkar Forest|LVL|64|N|From Nexus-Prince Haramad. (location: Blizzard map data for Auchindoun (shared map overlay); Nexus-Prince Haramad's own page has no point)|
D Enter Mana-Tombs|M|39.6,58.0|Z|1952; Terokkar Forest|N|The entrance to Mana-Tombs (Auchindoun, Terokkar Forest). (location: Blizzard Map table, where a ghost returns to the instance)|
C WANTED: Shaffar's Wondrous Pendant|QID|11373|QO|1|Z|272; Mana-Tombs|N|Shaffar's Wondrous Amulet. No exact spot on the wiki. Comes from Nexus-Prince Shaffar. The wiki lists Nexus-Prince Shaffar at Mana-Tombs, Auchindoun.|
C Undercutting the Competition|QID|10165|QO|1|Z|272; Mana-Tombs|LVL|64|N|Shaffar's Wrappings. No exact spot on the wiki. Comes from Nexus-Prince Shaffar. The wiki lists Nexus-Prince Shaffar at Mana-Tombs, Auchindoun.|
A Safety Is Job One|QID|10216|Z|272; Mana-Tombs|LVL|64|N|From Artificer Morphalius. No exact spot on the wiki. Artificer Morphalius is an ethereal quest giver located inside the entrance of the Mana-Tombs in Auchindoun.|
C Safety Is Job One|QID|10216|QO|1|T|Ethereal Crypt Raider|M|41.0,28.0|Z|272; Mana-Tombs|LVL|64|N|Ethereal Crypt Raider slain (10) No coordinates on the wiki; the quest is in Mana-Tombs. (location: cmangos/tbc-db spawn of npc 18311)|
C Safety Is Job One|QID|10216|QO|2|T|Nexus Stalker|M|54.5,82.9|Z|272; Mana-Tombs|LVL|64|N|Nexus Stalker slain (5) No coordinates on the wiki; the quest is in Mana-Tombs. (location: cmangos/tbc-db spawn of npc 18314)|
C Safety Is Job One|QID|10216|QO|3|T|Ethereal Sorcerer|M|56.5,29.4|Z|272; Mana-Tombs|LVL|64|N|Ethereal Sorcerer slain (5) No coordinates on the wiki; the quest is in Mana-Tombs. (location: cmangos/tbc-db spawn of npc 18313)|
C Safety Is Job One|QID|10216|QO|4|T|Ethereal Spellbinder|M|32.7,74.9|Z|272; Mana-Tombs|LVL|64|N|Ethereal Spellbinder slain (5) No coordinates on the wiki; the quest is in Mana-Tombs. (location: cmangos/tbc-db spawn of npc 18312)|
T Safety Is Job One|QID|10216|M|41.5,81.1|Z|272; Mana-Tombs|LVL|64|N|To Ethereal Transporter Control Panel. No coordinates on the wiki; the quest is in Mana-Tombs. (location: cmangos/tbc-db spawn of object 183877)|
A Someone Else's Hard Work Pays Off|QID|10218|PRE|10216|Z|272; Mana-Tombs|LVL|64|N|From Cryo-Engineer Sha'heen. Inside Mana-Tombs.|
C Someone Else's Hard Work Pays Off|QID|10218|QO|1|Z|272; Mana-Tombs|LVL|64|N|Escort Cryo-Engineer Sha'heen. No exact spot on the wiki. Once the mobs are down, Cryo-Engineer Sha'heen walks north into the next room.|
T WANTED: Shaffar's Wondrous Pendant|QID|11373|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T Undercutting the Competition|QID|10165|M|39.6,65.7|Z|1952; Terokkar Forest|LVL|64|N|To Nexus-Prince Haramad. (location: Blizzard map data for Auchindoun (shared map overlay); Nexus-Prince Haramad's own page has no point)|
T Someone Else's Hard Work Pays Off|QID|10218|M|39.6,65.7|Z|1952; Terokkar Forest|LVL|64|N|To Nexus-Prince Haramad. (location: Blizzard map data for Auchindoun (shared map overlay); Nexus-Prince Haramad's own page has no point)|
]==] })
R({ id="dungeon:tbc:auchenai-crypts:Alliance", name="Auchenai Crypts (Alliance)", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1952, faction="Alliance", minlevel=64, maxlevel=72, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A I See Dead Draenei|QID|10227|M|35.1,65.1|Z|1952; Terokkar Forest|N|From Ha'lei. No exact spot on the wiki. Ha'lei is a draenei quest giver located at the entrance to the Auchenai Crypts in Terokkar Forest. (location: cmangos/tbc-db spawn of npc 19697)|
T I See Dead Draenei|QID|10227|Z|256; Auchenai Crypts|N|To Ramdor the Mad. No exact spot on the wiki. Ramdor the Mad is a draenei quest giver located at the Auchenai Crypts entrance in Terokkar Forest.|
A Ezekiel|QID|10228|PRE|10227|Z|256; Auchenai Crypts|N|From Ramdor the Mad. No exact spot on the wiki. Ramdor the Mad is a draenei quest giver located at the Auchenai Crypts entrance in Terokkar Forest.|
T Ezekiel|QID|10228|M|49.1,35.9|Z|1955; Shattrath City|N|To Ezekiel. No exact spot on the wiki. Ezekiel is a draenei quest giver found walking around the outdoor portion of the Terrace of Light in Shattrath City. (location: cmangos/tbc-db spawn of npc 19715)|
A What Book? I Don't See Any Book.|QID|10231|PRE|10228|M|49.1,35.9|Z|1955; Shattrath City|N|From Ezekiel. No exact spot on the wiki. Ezekiel is a draenei quest giver found walking around the outdoor portion of the Terrace of Light in Shattrath City. (location: cmangos/tbc-db spawn of npc 19715)|
C What Book? I Don't See Any Book.|QID|10231|QO|1|M|43.6,29.8|Z|1955; Shattrath City|N|Beat Down "Dirty" Larry and Get Information No coordinates on the wiki; the quest is in Shattrath City. (location: community quest database spawn of npc 19720)|
C What Book? I Don't See Any Book.|QID|10231|QO|2|M|43.6,29.8|Z|1955; Shattrath City|N|Suggested Players [3] No coordinates on the wiki; the quest is in Shattrath City. (location: community quest database spawn of npc 19720)|
T What Book? I Don't See Any Book.|QID|10231|M|43.6,29.8|Z|1955; Shattrath City|N|To "Dirty" Larry. No exact spot on the wiki. "Dirty" Larry is a human quest giver located alongside "Epic" Malone and "Creepjack" in the Lower City of Shattrath City. (location: cmangos/tbc-db spawn of npc 19720)|
A The Master's Grand Design?|QID|10251|PRE|10231|M|43.6,29.8|Z|1955; Shattrath City|N|From "Dirty" Larry. No exact spot on the wiki. "Dirty" Larry is a human quest giver located alongside "Epic" Malone and "Creepjack" in the Lower City of Shattrath City. (location: cmangos/tbc-db spawn of npc 19720)|
T The Master's Grand Design?|QID|10251|M|49.8,55.9|Z|1951; Nagrand|N|To Nitrin the Learned. (location: Blizzard map data for Abandoned Armory (shared map overlay); Nitrin the Learned's own page has no point)|
A Vision of the Dead|QID|10252|PRE|10251|M|49.8,55.9|Z|1951; Nagrand|N|From Nitrin the Learned. (location: Blizzard map data for Abandoned Armory (shared map overlay); Nitrin the Learned's own page has no point)|
C Vision of the Dead|QID|10252|QO|1|U|28664|M|24.3,42.1|Z|1951; Nagrand|N|Mountain Gronn Eyeball. No exact spot on the wiki. Comes from Mountain Gronn. Mountain Gronn are lesser gronn found in western Nagrand. (location: community quest database spawn of npc 19201, drops item 28665)|
C Vision of the Dead|QID|10252|QO|2|M|32.9,25.9|Z|1951; Nagrand|N|Flawless Greater Windroc Beak No coordinates on the wiki; the quest is in Nagrand. (location: community quest database spawn of npc 17129, drops item 28667)|
C Vision of the Dead|QID|10252|QO|3|M|32.1,63.1|Z|1951; Nagrand|N|Aged Clefthoof Blubber. No exact spot on the wiki. Aged Clefthooves can also be found around the back of Oshu'Gun, on the route where Durn patrols. (location: community quest database spawn of npc 17133, drops item 28668)|
T Vision of the Dead|QID|10252|M|49.8,55.9|Z|1951; Nagrand|N|To Nitrin the Learned. (location: Blizzard map data for Abandoned Armory (shared map overlay); Nitrin the Learned's own page has no point)|
A Levixus the Soul Caller|QID|10253|PRE|10252|M|49.8,55.9|Z|1951; Nagrand|N|From Nitrin the Learned. (location: Blizzard map data for Abandoned Armory (shared map overlay); Nitrin the Learned's own page has no point)|
A WANTED: The Exarch's Soul Gem|QID|11374|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
D Enter Auchenai Crypts|M|35.7,65.7|Z|1952; Terokkar Forest|N|The entrance to Auchenai Crypts (Auchindoun, Terokkar Forest). (location: Blizzard Map table, where a ghost returns to the instance)|
C Levixus the Soul Caller|QID|10253|QO|1|T|The Book of the Dead|M|39.6,71.6|Z|1952; Terokkar Forest|N|The Book of the Dead|
T Levixus the Soul Caller|QID|10253|Z|256; Auchenai Crypts|N|To Ramdor the Mad. No exact spot on the wiki. Ramdor the Mad is a draenei quest giver located at the Auchenai Crypts entrance in Terokkar Forest.|
C WANTED: The Exarch's Soul Gem|QID|11374|QO|1|Z|256; Auchenai Crypts|N|The Exarch's Soul Gem. Inside Auchenai Crypts.|
A Everything Will Be Alright|QID|10164|PRE|10253|M|35.0,65.2;37.2,61.9|Z|1952; Terokkar Forest|LVL|64|N|From Greatfather Aldrimus.|
C Everything Will Be Alright|QID|10164|QO|1|T|Exarch Maladaar (tactics)|M|96.4,58.2|Z|256; Auchenai Crypts|LVL|64|N|Exarch Maladaar slain No coordinates on the wiki; the quest is in Auchenai Crypts. (location: cmangos/tbc-db spawn of npc 18373)|
T WANTED: The Exarch's Soul Gem|QID|11374|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T Everything Will Be Alright|QID|10164|M|35.0,65.2;37.2,61.9|Z|1952; Terokkar Forest|LVL|64|N|To Greatfather Aldrimus.|
]==] })
R({ id="dungeon:tbc:auchenai-crypts:Horde", name="Auchenai Crypts (Horde)", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1952, faction="Horde", minlevel=64, maxlevel=72, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A A Visit with the Greatmother|QID|10044|M|55.4,37.6|Z|1951; Nagrand|FACTION|Horde|N|From Garrosh. No exact spot on the wiki. The wiki lists Garrosh Hellscream at Theramore Isle. (location: cmangos/tbc-db spawn of npc 18063)|
C A Visit with the Greatmother|QID|10044|QO|1|M|56.7,34.3|Z|1951; Nagrand|FACTION|Horde|N|Listen to Greatmother Geyah No coordinates on the wiki; the quest is in Nagrand. (location: community quest database spawn of npc 18141)|
T A Visit with the Greatmother|QID|10044|M|56.7,34.3|Z|1951; Nagrand|FACTION|Horde|N|To Greatmother Geyah.|
A Material Components|QID|10045|PRE|10044|M|56.7,34.3|Z|1951; Nagrand|FACTION|Horde|N|From Greatmother Geyah.|
C Material Components|QID|10045|QO|1|U|25866|M|37.1,34.2|Z|1952; Terokkar Forest|FACTION|Horde|N|Olemba Root|
C Material Components|QID|10045|QO|2|M|20.1,9.9|Z|1946; Zangarmarsh|FACTION|Horde|N|Marshberry|
C Material Components|QID|10045|QO|3|M|56.3,55.3;57.6,52.8;62.2,55.6|Z|1951; Nagrand|FACTION|Horde|N|Telaari Frond (location: wiki revision 5210770)|
C Material Components|QID|10045|QO|4|M|48.7,67.3|Z|1949; Blade's Edge Mountains|FACTION|Horde|N|Dragonspine|
T Material Components|QID|10045|M|56.7,34.3|Z|1951; Nagrand|FACTION|Horde|N|To Greatmother Geyah.|
A To Meet Mother Kashur|QID|10081|PRE|10045|M|56.7,34.3|Z|1951; Nagrand|FACTION|Horde|N|From Greatmother Geyah.|
C To Meet Mother Kashur|QID|10081|FACTION|Horde|N|Greatmother Geyah wants you to speak with Mother Kashur. Mother Kashur is located at (26,60) in Nagrand. You will find her a great ways to the southwest, at the Ancestral Grounds.|
T To Meet Mother Kashur|QID|10081|M|26.1,60.6|Z|1951; Nagrand|FACTION|Horde|N|To Mother Kashur. No coordinates on the wiki; the quest is in Nagrand. (location: cmangos/tbc-db spawn of npc 18687)|
A The Agitated Ancestors|QID|10082|PRE|10081|M|26.1,60.6|Z|1951; Nagrand|FACTION|Horde|N|From Mother Kashur. No coordinates on the wiki; the quest is in Nagrand. (location: cmangos/tbc-db spawn of npc 18687)|
C The Agitated Ancestors|QID|10082|QO|1|T|Agitated Orc Spirit|M|26.0,60.0|Z|1951; Nagrand|FACTION|Horde|N|Agitated Orc Spirit slain (8) (location: the wiki's Ancestral Grounds page; Agitated Orc Spirit's own page has no point)|
T The Agitated Ancestors|QID|10082|M|26.1,60.6|Z|1951; Nagrand|FACTION|Horde|N|To Mother Kashur. No coordinates on the wiki; the quest is in Nagrand. (location: cmangos/tbc-db spawn of npc 18687)|
A A Visit With the Ancestors|QID|10085|PRE|10082|M|26.1,60.6|Z|1951; Nagrand|FACTION|Horde|N|From Mother Kashur. No coordinates on the wiki; the quest is in Nagrand. (location: cmangos/tbc-db spawn of npc 18687)|
C A Visit With the Ancestors|QID|10085|QO|1|M|32.2,43.0|Z|1951; Nagrand|FACTION|Horde|N|Visit Sunspring Post No coordinates on the wiki; the quest is in Nagrand. (location: cmangos/tbc-db spawn of npc 18840)|
C A Visit With the Ancestors|QID|10085|QO|2|M|46.8,23.2|Z|1951; Nagrand|FACTION|Horde|N|Visit Laughing Skull Clan Ruins No coordinates on the wiki; the quest is in Nagrand. (location: cmangos/tbc-db spawn of npc 18841)|
C A Visit With the Ancestors|QID|10085|QO|3|M|55.5,37.5|Z|1951; Nagrand|FACTION|Horde|N|Visit Garadar No coordinates on the wiki; the quest is in Nagrand. (location: cmangos/tbc-db spawn of npc 18842)|
C A Visit With the Ancestors|QID|10085|QO|4|M|77.8,89.8|Z|1951; Nagrand|FACTION|Horde|N|Visit Bleeding Hollow Clan Ruins No coordinates on the wiki; the quest is in Nagrand. (location: cmangos/tbc-db spawn of npc 18843)|
T A Visit With the Ancestors|QID|10085|M|26.1,60.6|Z|1951; Nagrand|FACTION|Horde|N|To Mother Kashur. No exact spot on the wiki. Mother Kashur at the Ancestral Grounds in Nagrand has asked that you visit Sunspring Post, Laughing Skull Ruins, Garadar and Bleeding Hollow Ruins. (location: cmangos/tbc-db spawn of npc 18687)|
A When Spirits Speak|QID|10101|PRE|10085|M|26.1,60.6|Z|1951; Nagrand|FACTION|Horde|N|From Mother Kashur. (location: server spawn data and community quest database agree)|
C When Spirits Speak|QID|10101|FACTION|Horde|N|Mother Kashur at the Ancestral Grounds in Nagrand has asked that you seek out the vision you had. Find K'ure in Oshu'gun.|
T When Spirits Speak|QID|10101|M|36.1,71.3|Z|1951; Nagrand|FACTION|Horde|N|To K'ure. (location: Blizzard map data for Oshu'gun; K'ure's own page has no point)|
A A Secret Revealed|QID|10102|PRE|10101|M|36.1,71.3|Z|1951; Nagrand|FACTION|Horde|N|From K'ure. (location: Blizzard map data for Oshu'gun; K'ure's own page has no point)|
T A Secret Revealed|QID|10102|M|54.0,44.8|Z|1955; Shattrath City|FACTION|Horde|N|To A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
A I See Dead Draenei|QID|10227|M|35.1,65.1|Z|1952; Terokkar Forest|N|From Ha'lei. No exact spot on the wiki. Ha'lei is a draenei quest giver located at the entrance to the Auchenai Crypts in Terokkar Forest. (location: cmangos/tbc-db spawn of npc 19697)|
T I See Dead Draenei|QID|10227|Z|256; Auchenai Crypts|N|To Ramdor the Mad. No exact spot on the wiki. Ramdor the Mad is a draenei quest giver located at the Auchenai Crypts entrance in Terokkar Forest.|
A Ezekiel|QID|10228|PRE|10227|Z|256; Auchenai Crypts|N|From Ramdor the Mad. No exact spot on the wiki. Ramdor the Mad is a draenei quest giver located at the Auchenai Crypts entrance in Terokkar Forest.|
T Ezekiel|QID|10228|M|49.1,35.9|Z|1955; Shattrath City|N|To Ezekiel. No exact spot on the wiki. Ezekiel is a draenei quest giver found walking around the outdoor portion of the Terrace of Light in Shattrath City. (location: cmangos/tbc-db spawn of npc 19715)|
A What Book? I Don't See Any Book.|QID|10231|PRE|10228|M|49.1,35.9|Z|1955; Shattrath City|N|From Ezekiel. No exact spot on the wiki. Ezekiel is a draenei quest giver found walking around the outdoor portion of the Terrace of Light in Shattrath City. (location: cmangos/tbc-db spawn of npc 19715)|
C What Book? I Don't See Any Book.|QID|10231|QO|1|M|43.6,29.8|Z|1955; Shattrath City|N|Beat Down "Dirty" Larry and Get Information No coordinates on the wiki; the quest is in Shattrath City. (location: community quest database spawn of npc 19720)|
C What Book? I Don't See Any Book.|QID|10231|QO|2|M|43.6,29.8|Z|1955; Shattrath City|N|Suggested Players [3] No coordinates on the wiki; the quest is in Shattrath City. (location: community quest database spawn of npc 19720)|
T What Book? I Don't See Any Book.|QID|10231|M|43.6,29.8|Z|1955; Shattrath City|N|To "Dirty" Larry. No exact spot on the wiki. "Dirty" Larry is a human quest giver located alongside "Epic" Malone and "Creepjack" in the Lower City of Shattrath City. (location: cmangos/tbc-db spawn of npc 19720)|
A The Master's Grand Design?|QID|10251|PRE|10231|M|43.6,29.8|Z|1955; Shattrath City|N|From "Dirty" Larry. No exact spot on the wiki. "Dirty" Larry is a human quest giver located alongside "Epic" Malone and "Creepjack" in the Lower City of Shattrath City. (location: cmangos/tbc-db spawn of npc 19720)|
T The Master's Grand Design?|QID|10251|M|49.8,55.9|Z|1951; Nagrand|N|To Nitrin the Learned. (location: Blizzard map data for Abandoned Armory (shared map overlay); Nitrin the Learned's own page has no point)|
A Vision of the Dead|QID|10252|PRE|10251|M|49.8,55.9|Z|1951; Nagrand|N|From Nitrin the Learned. (location: Blizzard map data for Abandoned Armory (shared map overlay); Nitrin the Learned's own page has no point)|
C Vision of the Dead|QID|10252|QO|1|U|28664|M|24.3,42.1|Z|1951; Nagrand|N|Mountain Gronn Eyeball. No exact spot on the wiki. Comes from Mountain Gronn. Mountain Gronn are lesser gronn found in western Nagrand. (location: community quest database spawn of npc 19201, drops item 28665)|
C Vision of the Dead|QID|10252|QO|2|M|32.9,25.9|Z|1951; Nagrand|N|Flawless Greater Windroc Beak No coordinates on the wiki; the quest is in Nagrand. (location: community quest database spawn of npc 17129, drops item 28667)|
C Vision of the Dead|QID|10252|QO|3|M|32.1,63.1|Z|1951; Nagrand|N|Aged Clefthoof Blubber. No exact spot on the wiki. Aged Clefthooves can also be found around the back of Oshu'Gun, on the route where Durn patrols. (location: community quest database spawn of npc 17133, drops item 28668)|
T Vision of the Dead|QID|10252|M|49.8,55.9|Z|1951; Nagrand|N|To Nitrin the Learned. (location: Blizzard map data for Abandoned Armory (shared map overlay); Nitrin the Learned's own page has no point)|
A Auchindoun...|QID|10167|PRE|10102|M|54.0,44.8|Z|1955; Shattrath City|FACTION|Horde|N|From A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
A Levixus the Soul Caller|QID|10253|PRE|10252|M|49.8,55.9|Z|1951; Nagrand|N|From Nitrin the Learned. (location: Blizzard map data for Abandoned Armory (shared map overlay); Nitrin the Learned's own page has no point)|
A WANTED: The Exarch's Soul Gem|QID|11374|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
D Enter Auchenai Crypts|M|35.7,65.7|Z|1952; Terokkar Forest|N|The entrance to Auchenai Crypts (Auchindoun, Terokkar Forest). (location: Blizzard Map table, where a ghost returns to the instance)|
C Auchindoun...|QID|10167|QO|1|T|Exarch Maladaar (tactics)|M|96.4,58.2|Z|256; Auchenai Crypts|FACTION|Horde|N|Exarch Maladaar slain No coordinates on the wiki; the quest is in Auchenai Crypts. (location: cmangos/tbc-db spawn of npc 18373)|
C Levixus the Soul Caller|QID|10253|QO|1|T|The Book of the Dead|M|39.6,71.6|Z|1952; Terokkar Forest|N|The Book of the Dead|
T Levixus the Soul Caller|QID|10253|Z|256; Auchenai Crypts|N|To Ramdor the Mad. No exact spot on the wiki. Ramdor the Mad is a draenei quest giver located at the Auchenai Crypts entrance in Terokkar Forest.|
C WANTED: The Exarch's Soul Gem|QID|11374|QO|1|Z|256; Auchenai Crypts|N|The Exarch's Soul Gem. Inside Auchenai Crypts.|
A Everything Will Be Alright|QID|10164|PRE|10253|M|35.0,65.2;37.2,61.9|Z|1952; Terokkar Forest|LVL|64|N|From Greatfather Aldrimus.|
C Everything Will Be Alright|QID|10164|QO|1|T|Exarch Maladaar (tactics)|M|96.4,58.2|Z|256; Auchenai Crypts|LVL|64|N|Exarch Maladaar slain No coordinates on the wiki; the quest is in Auchenai Crypts. (location: cmangos/tbc-db spawn of npc 18373)|
T Auchindoun...|QID|10167|M|39.4,66.1|Z|1952; Terokkar Forest|FACTION|Horde|N|To D'ore.|
T WANTED: The Exarch's Soul Gem|QID|11374|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T Everything Will Be Alright|QID|10164|M|35.0,65.2;37.2,61.9|Z|1952; Terokkar Forest|LVL|64|N|To Greatfather Aldrimus.|
A What the Soul Sees|QID|10168|PRE|10167|M|39.4,66.1|Z|1952; Terokkar Forest|FACTION|Horde|N|From D'ore.|
C What the Soul Sees|QID|10168|FACTION|Horde|N|Locate a Soul Mirror (quest item) somewhere in the Auchenai Crypts and use it to call forth a Darkened Spirit from Ancient Orc Ancestors in Nagrand. Destroy 15 Darkened Spirits so |
T What the Soul Sees|QID|10168|M|26.1,60.6|Z|1951; Nagrand|FACTION|Horde|N|To Mother Kashur. No exact spot on the wiki. Return to Mother Kashur at the Ancestral Grounds when this task is complete. (location: cmangos/tbc-db spawn of npc 18687)|
]==] })
R({ id="dungeon:tbc:escape-from-durnholde-keep", name="The Escape from Durnholde Keep", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1446, minlevel=66, maxlevel=73, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A To The Master's Lair|QID|10279|M|64.1,49.4|Z|1446; Tanaris|N|From Steward of Time. (location: Blizzard map data for Caverns of Time; Steward of Time's own page has no point)|
A WANTED: The Epoch Hunter's Head|QID|11378|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A Nice Hat...|QID|12513|M|53.9,28.9|Z|1446; Tanaris|N|From Don Carlos. No exact spot on the wiki. Don Carlos is a human quest giver found outside Gadgetzan in Tanaris next to the stabled horses. (location: community quest database spawn of npc 28126)|
D Enter The Escape from Durnholde Keep|M|55.7,52.9|Z|1446; Tanaris|N|The entrance to The Escape from Durnholde Keep (Caverns of Time, Tanaris). (location: Blizzard Map table, where a ghost returns to the instance)|
C WANTED: The Epoch Hunter's Head|QID|11378|QO|1|Z|274; Old Hillsbrad Foothills|N|Epoch Hunter's Head. Inside The Escape from Durnholde Keep.|
C Nice Hat...|QID|12513|QO|1|Z|274; Old Hillsbrad Foothills|N|Don Carlos' Hat. No exact spot on the wiki. Don Carlos has inadvertently challenged you to defeat his younger self in Old Hillsbrad.|
T To The Master's Lair|QID|10279|M|64.1,49.4|Z|1446; Tanaris|N|To Andormu. (location: Blizzard map data for Caverns of Time; Andormu's own page has no point)|
T WANTED: The Epoch Hunter's Head|QID|11378|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T Nice Hat...|QID|12513|M|53.9,28.9|Z|1446; Tanaris|N|To Don Carlos. No exact spot on the wiki. Don Carlos is a human quest giver found outside Gadgetzan in Tanaris next to the stabled horses. (location: community quest database spawn of npc 28126)|
A The Caverns of Time|QID|10277|PRE|10279|M|64.1,49.4|Z|1446; Tanaris|N|From Andormu. (location: Blizzard map data for Caverns of Time; Andormu's own page has no point)|
D Enter The Escape from Durnholde Keep again|M|55.7,52.9|Z|1446; Tanaris|N|The entrance to The Escape from Durnholde Keep (Caverns of Time, Tanaris). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Caverns of Time|QID|10277|QO|1|Z|274; Old Hillsbrad Foothills|N|Caverns of Time Explained. Inside The Escape from Durnholde Keep.|
T The Caverns of Time|QID|10277|M|64.1,49.4|Z|1446; Tanaris|N|To Andormu. (location: Blizzard map data for Caverns of Time; Andormu's own page has no point)|
A Old Hillsbrad|QID|10282|PRE|10277|M|64.1,49.4|Z|1446; Tanaris|N|From Andormu. (location: Blizzard map data for Caverns of Time; Andormu's own page has no point)|
D Enter The Escape from Durnholde Keep a third time|M|55.7,52.9|Z|1446; Tanaris|N|The entrance to The Escape from Durnholde Keep (Caverns of Time, Tanaris). (location: Blizzard Map table, where a ghost returns to the instance)|
C Old Hillsbrad|QID|10282|N|Andormu at the Caverns of Time has asked that you venture to Old Hillsbrad and speak with Erozion.|Z|274; Old Hillsbrad Foothills|
T Old Hillsbrad|QID|10282|M|29.1,48.4|Z|274; Old Hillsbrad Foothills|N|To Erozion. No exact spot on the wiki. Erozion is a bronze dragon quest giver located just outside the leading into Old Hillsbrad Foothills. (location: cmangos/tbc-db spawn of npc 18723)|
A Taretha's Diversion|QID|10283|PRE|10282|M|29.1,48.4|Z|274; Old Hillsbrad Foothills|LVL|66|N|From Erozion. No exact spot on the wiki. Erozion is a bronze dragon quest giver located just outside the leading into Old Hillsbrad Foothills. (location: cmangos/tbc-db spawn of npc 18723)|
C Taretha's Diversion|QID|10283|QO|1|U|25853|M|75.4,65.9|Z|274; Old Hillsbrad Foothills|LVL|66|N|Internment Lodges Set Ablaze No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 20155)|
T Taretha's Diversion|QID|10283|M|74.4,57.6|Z|274; Old Hillsbrad Foothills|LVL|66|N|To Thrall. No exact spot on the wiki. Speak to Thrall in the basement prison of Durnholde Keep when you have the Internment Lodges Set Ablaze. (location: cmangos/tbc-db spawn of npc 17876)|
A Escape from Durnholde|QID|10284|PRE|10283|M|74.4,57.6|Z|274; Old Hillsbrad Foothills|LVL|66|N|From Thrall. No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 17876)|
C Escape from Durnholde|QID|10284|QO|1|M|50.2,32.5|Z|274; Old Hillsbrad Foothills|LVL|66|N|Thrall's Destiny Fulfilled No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 20156)|
T Escape from Durnholde|QID|10284|M|29.1,48.4|Z|274; Old Hillsbrad Foothills|LVL|66|N|To Erozion. No exact spot on the wiki. Erozion is a bronze dragon quest giver located just outside the leading into Old Hillsbrad Foothills. (location: cmangos/tbc-db spawn of npc 18723)|
A Return to Andormu|QID|10285|PRE|10284|M|29.1,48.4|Z|274; Old Hillsbrad Foothills|LVL|66|N|From Erozion. No exact spot on the wiki. Erozion is a bronze dragon quest giver located just outside the leading into Old Hillsbrad Foothills. (location: cmangos/tbc-db spawn of npc 18723)|
T Return to Andormu|QID|10285|M|64.1,49.4|Z|1446; Tanaris|LVL|66|N|To Andormu. (location: Blizzard map data for Caverns of Time; Andormu's own page has no point)|
]==] })
R({ id="dungeon:tbc:sethekk-halls:Alliance", name="Sethekk Halls (Alliance)", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1952, faction="Alliance", minlevel=66, maxlevel=74, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Morthis Whisperwing|QID|10955|M|52.0,40.0|Z|1450; Moonglade|C|Druid|LVL|70|N|From Loganaar.|
T Morthis Whisperwing|QID|10955|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|To Morthis Whisperwing.|
A The Ward of Wakening|QID|10961|PRE|10955|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|From Morthis Whisperwing.|
C The Ward of Wakening|QID|10961|QO|1|L|31950 10|M|61.9,68.7|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|Bogblossom (10). No exact spot on the wiki. Bogblossoms are located on top of the giant mushrooms in Zangarmarsh. (location: community quest database spawn of object 181800, drops item 22786)|
C The Ward of Wakening|QID|10961|QO|2|L|22790 10|Z|265; The Slave Pens|C|Druid|LVL|70|N|Ancient Lichen (10). No exact spot on the wiki. Ancient Lichen is an herb that can be gathered with Herbalism (340).|
C The Ward of Wakening|QID|10961|QO|3|L|22786 10|M|61.9,68.7|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|Dreaming Glory (10). No exact spot on the wiki. Dreaming Glory is an herb that can be gathered with Herbalism (315). (location: community quest database spawn of object 181800, drops item 22786)|
T The Ward of Wakening|QID|10961|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|To Morthis Whisperwing.|
A Waking the Sleeper|QID|10964|PRE|10961|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|From Morthis Whisperwing.|
C Waking the Sleeper|QID|10964|C|Druid|LVL|70|N|Use the Ward of Waking to help Clintar Dreamwalker emerge from the Emerald Dream. When he is conscious, speak to him. No exact spot on the wiki. Take the ward with you and travel to Moonglade, to the Stormrage Barrow Dens.|
T Waking the Sleeper|QID|10964|M|75.4,67.0|Z|1450; Moonglade|C|Druid|LVL|70|N|To Clintar Dreamwalker.|
A No Mere Dream|QID|10965|PRE|10964|M|75.4,67.0|Z|1450; Moonglade|C|Druid|LVL|70|N|From Clintar Dreamwalker.|
C No Mere Dream|QID|10965|QO|1|M|75.4,67.0|Z|1450; Moonglade|C|Druid|LVL|70|N|Assist Clintar in gathering the relics. No exact spot on the wiki. I cannot extricate myself fully from the Emerald Dream to help you, but a fragment of my spirit will guide you in your search for the relics. (location: cmangos/tbc-db spawn of npc 22916)|
T No Mere Dream|QID|10965|M|72.5,63.3|Z|1450; Moonglade|C|Druid|LVL|70|N|To Dreamwarden Lurosa. No exact spot on the wiki. Dreamwarden Lurosa is a night elf dreamwarden located at the Stormrage Barrow Dens in Moonglade. (location: cmangos/tbc-db spawn of npc 22837)|
A Return to Morthis Whisperwing|QID|10978|PRE|10965|M|72.5,63.3|Z|1450; Moonglade|C|Druid|LVL|70|N|From Dreamwarden Lurosa. No exact spot on the wiki. Dreamwarden Lurosa is a night elf dreamwarden located at the Stormrage Barrow Dens in Moonglade. (location: cmangos/tbc-db spawn of npc 22837)|
T Return to Morthis Whisperwing|QID|10978|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|To Morthis Whisperwing.|
A To the Evergrove|QID|10979|PRE|10978|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|From Morthis Whisperwing.|
T To the Evergrove|QID|10979|M|61.0,38.0|Z|1949; Blade's Edge Mountains|C|Druid|LVL|70|N|To Arthorn Windsong.|
A The Book of the Raven|QID|10980|PRE|10979|M|61.6,38.4|Z|1949; Blade's Edge Mountains|C|Druid|LVL|70|N|From Arthorn Windsong.|
C The Book of the Raven|QID|10980|QO|1|U|32244|M|29.5,59.7|Z|1949; Blade's Edge Mountains|C|Druid|LVL|70|N|Learn about the Book of the Raven No coordinates on the wiki; the quest is in Blade's Edge Mountains. (location: cmangos/tbc-db spawn of npc 22932)|
T The Book of the Raven|QID|10980|M|61.6,38.4|Z|1949; Blade's Edge Mountains|C|Druid|LVL|70|N|To Arthorn Windsong.|
A Eyes in the Sky|QID|10986|PRE|10980|M|61.6,38.4|Z|1949; Blade's Edge Mountains|C|Druid|LVL|70|N|From Arthorn Windsong.|
T Eyes in the Sky|QID|10986|M|20.0,35.0|Z|1951; Nagrand|C|Druid|LVL|70|N|To Watcher Elaira.|
A To Catch A Sparrowhawk|QID|10987|PRE|10986|M|20.0,35.0|Z|1951; Nagrand|C|Druid|LVL|70|N|From Watcher Elaira.|
C To Catch A Sparrowhawk|QID|10987|QO|1|U|32321|M|12.0,40.0;18.2,30.2|Z|1951; Nagrand|C|Druid|LVL|70|N|Captive Sparrowhawk (location: the wiki's Twilight Ridge page; Wild Sparrowhawk's own page has no point)|
T To Catch A Sparrowhawk|QID|10987|M|20.0,35.0|Z|1951; Nagrand|C|Druid|LVL|70|N|To Watcher Elaira.|
A The Raven Stones|QID|10988|PRE|10987|M|20.0,35.0|Z|1951; Nagrand|C|Druid|LVL|70|N|From Watcher Elaira.|
C The Raven Stones|QID|10988|QO|1|L|32313 8|U|32315|M|70.0,80.5|Z|1952; Terokkar Forest|C|Druid|LVL|70|N|Raven Stone (8). No exact spot on the wiki. Comes from Raven Stone Fragment. The Raven Stone Fragment can be found in Terokkar Forest when using the Cenarion Sparrowhawk Whistle in Skettis. (location: community quest database spawn of object 185541, drops item 32313)|
T The Raven Stones|QID|10988|M|61.6,38.4|Z|1949; Blade's Edge Mountains|C|Druid|LVL|70|N|To Arthorn Windsong.|
A The Eagle's Essence|QID|10990|PRE|10988|M|61.6,38.4|Z|1949; Blade's Edge Mountains|C|Druid|LVL|70|FACTION|Alliance|N|From Arthorn Windsong.|
C The Eagle's Essence|QID|10990|QO|1|U|32657|M|46.6,45.1|Z|1952; Terokkar Forest|C|Druid|LVL|70|FACTION|Alliance|N|Essence of the Eagle|
T The Eagle's Essence|QID|10990|M|32.8,12.3|Z|1952; Terokkar Forest|C|Druid|LVL|70|FACTION|Alliance|N|To Arthorn's Sparrowhawk.|
A The Falcon's Essence|QID|10991|PRE|10990|M|32.8,12.3|Z|1952; Terokkar Forest|C|Druid|LVL|70|N|From Arthorn's Sparrowhawk.|
C The Falcon's Essence|QID|10991|QO|1|U|32657|M|60.7,60.1|Z|1952; Terokkar Forest|C|Druid|LVL|70|N|Essence of the Falcon|
T The Falcon's Essence|QID|10991|M|32.8,12.3|Z|1952; Terokkar Forest|C|Druid|LVL|70|N|To Arthorn's Sparrowhawk.|
A The Hawk's Essence|QID|10992|PRE|10991|M|32.8,12.3|Z|1952; Terokkar Forest|C|Druid|LVL|70|N|From Arthorn's Sparrowhawk.|
C The Hawk's Essence|QID|10992|QO|1|U|32657|M|45.0,93.0|Z|1952; Terokkar Forest|C|Druid|LVL|70|N|Essence of the Hawk|
T The Hawk's Essence|QID|10992|M|61.6,38.4|Z|1949; Blade's Edge Mountains|C|Druid|LVL|70|N|To Arthorn Windsong.|
A Return to Cenarion Refuge|QID|10993|PRE|10992|M|61.6,38.4|Z|1949; Blade's Edge Mountains|C|Druid|LVL|70|N|From Arthorn Windsong.|
T Return to Cenarion Refuge|QID|10993|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|To Morthis Whisperwing.|
A Chasing the Moonstone|QID|10994|PRE|10993|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|From Morthis Whisperwing.|
C Chasing the Moonstone|QID|10994|QO|1|M|14.2,47.8|Z|1447; Azshara|C|Druid|LVL|70|N|Southfury Moonstone|
T Chasing the Moonstone|QID|10994|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|To Morthis Whisperwing.|
A Can't Stay Away|QID|10180|M|58.0,15.2|Z|1955; Shattrath City|N|From Oloraak. No exact spot on the wiki. Oloraak is an arakkoa fish vendor located in the Lower City of Shattrath City. (location: cmangos/tbc-db spawn of npc 19045)|
A WANTED: The Headfeathers of Ikiss|QID|11372|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A Vanquish the Raven God|QID|11001|PRE|10994|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|From Morthis Whisperwing.|
C Vanquish the Raven God|QID|11001|QO|2|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|Essence-Infused Moonstone. No exact spot on the wiki. This quest must be completed in Heroic dungeon difficulty.|
D Enter Sethekk Halls|M|44.8,65.6|Z|1952; Terokkar Forest|N|The entrance to Sethekk Halls (Auchindoun, Terokkar Forest). (location: Blizzard Map table, where a ghost returns to the instance)|
T Can't Stay Away|QID|10180|Z|258; Sethekk Halls|N|To Isfar. No exact spot on the wiki. Isfar is an arakkoa quest giver located inside the Sethekk Halls in Auchindoun.|
C WANTED: The Headfeathers of Ikiss|QID|11372|QO|1|Z|258; Sethekk Halls|N|The Headfeathers of Ikiss. Inside Sethekk Halls.|
A Brother Against Brother|QID|10097|Z|258; Sethekk Halls|LVL|65|N|From Isfar. No exact spot on the wiki. Isfar is an arakkoa quest giver located inside the Sethekk Halls in Auchindoun.|
C Brother Against Brother|QID|10097|QO|1|T|Darkweaver Syth|M|48.6,67.9|Z|258; Sethekk Halls|LVL|65|N|Darkweaver Syth slain No coordinates on the wiki; the quest is in Sethekk Halls. (location: cmangos/tbc-db spawn of npc 18472)|
C Brother Against Brother|QID|10097|QO|2|M|51.0,71.3|Z|258; Sethekk Halls|LVL|65|N|Free Lakka No coordinates on the wiki; the quest is in Sethekk Halls. (location: cmangos/tbc-db spawn of npc 18956)|
T Brother Against Brother|QID|10097|Z|258; Sethekk Halls|LVL|65|N|To Isfar. No exact spot on the wiki. Isfar is an arakkoa quest giver located inside the Sethekk Halls in Auchindoun.|
A Terokk's Legacy|QID|10098|Z|258; Sethekk Halls|LVL|65|N|From Isfar. No exact spot on the wiki. Isfar is an arakkoa quest giver located inside the Sethekk Halls in Auchindoun.|
C Terokk's Legacy|QID|10098|QO|1|U|32888|Z|258; Sethekk Halls|LVL|65|N|The Saga of Terokk. No exact spot on the wiki. The Saga of Terokk can be found within a runic circle just outside of the room where Talon King Ikiss resides in the Sethekk Halls on Heroic mode.|
C Terokk's Legacy|QID|10098|QO|2|Z|258; Sethekk Halls|LVL|65|N|Terokk's Mask (quest item). Inside Sethekk Halls.|
C Terokk's Legacy|QID|10098|QO|3|Z|258; Sethekk Halls|LVL|65|N|Terokk's Quill (quest item). Inside Sethekk Halls.|
T Terokk's Legacy|QID|10098|Z|258; Sethekk Halls|LVL|65|N|To Isfar. No exact spot on the wiki. Isfar is an arakkoa quest giver located inside the Sethekk Halls in Auchindoun.|
C Vanquish the Raven God|QID|11001|QO|1|T|Anzu (tactics)|U|32462|Z|258; Sethekk Halls|C|Druid|LVL|70|N|Anzu slain. No exact spot on the wiki. The wiki lists Anzu at Sethekk Halls (heroic), Auchindoun.|
T WANTED: The Headfeathers of Ikiss|QID|11372|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T Vanquish the Raven God|QID|11001|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|To Morthis Whisperwing.|
A Eternal Vigilance|QID|11011|PRE|11001|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|From Morthis Whisperwing.|
T Eternal Vigilance|QID|11011|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|To Morthis Whisperwing.|
]==] })
R({ id="dungeon:tbc:sethekk-halls:Horde", name="Sethekk Halls (Horde)", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1952, faction="Horde", minlevel=66, maxlevel=74, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Morthis Whisperwing|QID|10955|M|52.0,40.0|Z|1450; Moonglade|C|Druid|LVL|70|N|From Loganaar.|
T Morthis Whisperwing|QID|10955|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|To Morthis Whisperwing.|
A The Ward of Wakening|QID|10961|PRE|10955|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|From Morthis Whisperwing.|
C The Ward of Wakening|QID|10961|QO|1|L|31950 10|M|61.9,68.7|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|Bogblossom (10). No exact spot on the wiki. Bogblossoms are located on top of the giant mushrooms in Zangarmarsh. (location: community quest database spawn of object 181800, drops item 22786)|
C The Ward of Wakening|QID|10961|QO|2|L|22790 10|Z|265; The Slave Pens|C|Druid|LVL|70|N|Ancient Lichen (10). No exact spot on the wiki. Ancient Lichen is an herb that can be gathered with Herbalism (340).|
C The Ward of Wakening|QID|10961|QO|3|L|22786 10|M|61.9,68.7|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|Dreaming Glory (10). No exact spot on the wiki. Dreaming Glory is an herb that can be gathered with Herbalism (315). (location: community quest database spawn of object 181800, drops item 22786)|
T The Ward of Wakening|QID|10961|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|To Morthis Whisperwing.|
A Waking the Sleeper|QID|10964|PRE|10961|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|From Morthis Whisperwing.|
C Waking the Sleeper|QID|10964|C|Druid|LVL|70|N|Use the Ward of Waking to help Clintar Dreamwalker emerge from the Emerald Dream. When he is conscious, speak to him. No exact spot on the wiki. Take the ward with you and travel to Moonglade, to the Stormrage Barrow Dens.|
T Waking the Sleeper|QID|10964|M|75.4,67.0|Z|1450; Moonglade|C|Druid|LVL|70|N|To Clintar Dreamwalker.|
A No Mere Dream|QID|10965|PRE|10964|M|75.4,67.0|Z|1450; Moonglade|C|Druid|LVL|70|N|From Clintar Dreamwalker.|
C No Mere Dream|QID|10965|QO|1|M|75.4,67.0|Z|1450; Moonglade|C|Druid|LVL|70|N|Assist Clintar in gathering the relics. No exact spot on the wiki. I cannot extricate myself fully from the Emerald Dream to help you, but a fragment of my spirit will guide you in your search for the relics. (location: cmangos/tbc-db spawn of npc 22916)|
T No Mere Dream|QID|10965|M|72.5,63.3|Z|1450; Moonglade|C|Druid|LVL|70|N|To Dreamwarden Lurosa. No exact spot on the wiki. Dreamwarden Lurosa is a night elf dreamwarden located at the Stormrage Barrow Dens in Moonglade. (location: cmangos/tbc-db spawn of npc 22837)|
A Return to Morthis Whisperwing|QID|10978|PRE|10965|M|72.5,63.3|Z|1450; Moonglade|C|Druid|LVL|70|N|From Dreamwarden Lurosa. No exact spot on the wiki. Dreamwarden Lurosa is a night elf dreamwarden located at the Stormrage Barrow Dens in Moonglade. (location: cmangos/tbc-db spawn of npc 22837)|
T Return to Morthis Whisperwing|QID|10978|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|To Morthis Whisperwing.|
A To the Evergrove|QID|10979|PRE|10978|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|From Morthis Whisperwing.|
T To the Evergrove|QID|10979|M|61.0,38.0|Z|1949; Blade's Edge Mountains|C|Druid|LVL|70|N|To Arthorn Windsong.|
A The Book of the Raven|QID|10980|PRE|10979|M|61.6,38.4|Z|1949; Blade's Edge Mountains|C|Druid|LVL|70|N|From Arthorn Windsong.|
C The Book of the Raven|QID|10980|QO|1|U|32244|M|29.5,59.7|Z|1949; Blade's Edge Mountains|C|Druid|LVL|70|N|Learn about the Book of the Raven No coordinates on the wiki; the quest is in Blade's Edge Mountains. (location: cmangos/tbc-db spawn of npc 22932)|
T The Book of the Raven|QID|10980|M|61.6,38.4|Z|1949; Blade's Edge Mountains|C|Druid|LVL|70|N|To Arthorn Windsong.|
A Eyes in the Sky|QID|10986|PRE|10980|M|61.6,38.4|Z|1949; Blade's Edge Mountains|C|Druid|LVL|70|N|From Arthorn Windsong.|
T Eyes in the Sky|QID|10986|M|20.0,35.0|Z|1951; Nagrand|C|Druid|LVL|70|N|To Watcher Elaira.|
A To Catch A Sparrowhawk|QID|10987|PRE|10986|M|20.0,35.0|Z|1951; Nagrand|C|Druid|LVL|70|N|From Watcher Elaira.|
C To Catch A Sparrowhawk|QID|10987|QO|1|U|32321|M|12.0,40.0;18.2,30.2|Z|1951; Nagrand|C|Druid|LVL|70|N|Captive Sparrowhawk (location: the wiki's Twilight Ridge page; Wild Sparrowhawk's own page has no point)|
T To Catch A Sparrowhawk|QID|10987|M|20.0,35.0|Z|1951; Nagrand|C|Druid|LVL|70|N|To Watcher Elaira.|
A The Raven Stones|QID|10988|PRE|10987|M|20.0,35.0|Z|1951; Nagrand|C|Druid|LVL|70|N|From Watcher Elaira.|
C The Raven Stones|QID|10988|QO|1|L|32313 8|U|32315|M|70.0,80.5|Z|1952; Terokkar Forest|C|Druid|LVL|70|N|Raven Stone (8). No exact spot on the wiki. Comes from Raven Stone Fragment. The Raven Stone Fragment can be found in Terokkar Forest when using the Cenarion Sparrowhawk Whistle in Skettis. (location: community quest database spawn of object 185541, drops item 32313)|
T The Raven Stones|QID|10988|M|61.6,38.4|Z|1949; Blade's Edge Mountains|C|Druid|LVL|70|N|To Arthorn Windsong.|
A The Eagle's Essence|QID|10990|PRE|10988|M|61.6,38.4|Z|1949; Blade's Edge Mountains|C|Druid|LVL|70|FACTION|Horde|N|From Arthorn Windsong.|
C The Eagle's Essence|QID|10990|QO|1|U|32657|M|46.6,45.1|Z|1952; Terokkar Forest|C|Druid|LVL|70|FACTION|Horde|N|Essence of the Eagle|
T The Eagle's Essence|QID|10990|M|32.8,12.3|Z|1952; Terokkar Forest|C|Druid|LVL|70|FACTION|Horde|N|To Arthorn's Sparrowhawk.|
A The Falcon's Essence|QID|10991|PRE|10990|M|32.8,12.3|Z|1952; Terokkar Forest|C|Druid|LVL|70|N|From Arthorn's Sparrowhawk.|
C The Falcon's Essence|QID|10991|QO|1|U|32657|M|60.7,60.1|Z|1952; Terokkar Forest|C|Druid|LVL|70|N|Essence of the Falcon|
T The Falcon's Essence|QID|10991|M|32.8,12.3|Z|1952; Terokkar Forest|C|Druid|LVL|70|N|To Arthorn's Sparrowhawk.|
A The Hawk's Essence|QID|10992|PRE|10991|M|32.8,12.3|Z|1952; Terokkar Forest|C|Druid|LVL|70|N|From Arthorn's Sparrowhawk.|
C The Hawk's Essence|QID|10992|QO|1|U|32657|M|45.0,93.0|Z|1952; Terokkar Forest|C|Druid|LVL|70|N|Essence of the Hawk|
T The Hawk's Essence|QID|10992|M|61.6,38.4|Z|1949; Blade's Edge Mountains|C|Druid|LVL|70|N|To Arthorn Windsong.|
A Return to Cenarion Refuge|QID|10993|PRE|10992|M|61.6,38.4|Z|1949; Blade's Edge Mountains|C|Druid|LVL|70|N|From Arthorn Windsong.|
T Return to Cenarion Refuge|QID|10993|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|To Morthis Whisperwing.|
A Chasing the Moonstone|QID|10994|PRE|10993|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|From Morthis Whisperwing.|
C Chasing the Moonstone|QID|10994|QO|1|M|14.2,47.8|Z|1447; Azshara|C|Druid|LVL|70|N|Southfury Moonstone|
T Chasing the Moonstone|QID|10994|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|To Morthis Whisperwing.|
A Can't Stay Away|QID|10180|M|58.0,15.2|Z|1955; Shattrath City|N|From Oloraak. No exact spot on the wiki. Oloraak is an arakkoa fish vendor located in the Lower City of Shattrath City. (location: cmangos/tbc-db spawn of npc 19045)|
A WANTED: The Headfeathers of Ikiss|QID|11372|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A Vanquish the Raven God|QID|11001|PRE|10994|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|From Morthis Whisperwing.|
C Vanquish the Raven God|QID|11001|QO|2|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|Essence-Infused Moonstone. No exact spot on the wiki. This quest must be completed in Heroic dungeon difficulty.|
D Enter Sethekk Halls|M|44.8,65.6|Z|1952; Terokkar Forest|N|The entrance to Sethekk Halls (Auchindoun, Terokkar Forest). (location: Blizzard Map table, where a ghost returns to the instance)|
T Can't Stay Away|QID|10180|Z|258; Sethekk Halls|N|To Isfar. No exact spot on the wiki. Isfar is an arakkoa quest giver located inside the Sethekk Halls in Auchindoun.|
C WANTED: The Headfeathers of Ikiss|QID|11372|QO|1|Z|258; Sethekk Halls|N|The Headfeathers of Ikiss. Inside Sethekk Halls.|
A Brother Against Brother|QID|10097|Z|258; Sethekk Halls|LVL|65|N|From Isfar. No exact spot on the wiki. Isfar is an arakkoa quest giver located inside the Sethekk Halls in Auchindoun.|
C Brother Against Brother|QID|10097|QO|1|T|Darkweaver Syth|M|48.6,67.9|Z|258; Sethekk Halls|LVL|65|N|Darkweaver Syth slain No coordinates on the wiki; the quest is in Sethekk Halls. (location: cmangos/tbc-db spawn of npc 18472)|
C Brother Against Brother|QID|10097|QO|2|M|51.0,71.3|Z|258; Sethekk Halls|LVL|65|N|Free Lakka No coordinates on the wiki; the quest is in Sethekk Halls. (location: cmangos/tbc-db spawn of npc 18956)|
T Brother Against Brother|QID|10097|Z|258; Sethekk Halls|LVL|65|N|To Isfar. No exact spot on the wiki. Isfar is an arakkoa quest giver located inside the Sethekk Halls in Auchindoun.|
A Terokk's Legacy|QID|10098|Z|258; Sethekk Halls|LVL|65|N|From Isfar. No exact spot on the wiki. Isfar is an arakkoa quest giver located inside the Sethekk Halls in Auchindoun.|
C Terokk's Legacy|QID|10098|QO|1|U|32888|Z|258; Sethekk Halls|LVL|65|N|The Saga of Terokk. No exact spot on the wiki. The Saga of Terokk can be found within a runic circle just outside of the room where Talon King Ikiss resides in the Sethekk Halls on Heroic mode.|
C Terokk's Legacy|QID|10098|QO|2|Z|258; Sethekk Halls|LVL|65|N|Terokk's Mask (quest item). Inside Sethekk Halls.|
C Terokk's Legacy|QID|10098|QO|3|Z|258; Sethekk Halls|LVL|65|N|Terokk's Quill (quest item). Inside Sethekk Halls.|
T Terokk's Legacy|QID|10098|Z|258; Sethekk Halls|LVL|65|N|To Isfar. No exact spot on the wiki. Isfar is an arakkoa quest giver located inside the Sethekk Halls in Auchindoun.|
C Vanquish the Raven God|QID|11001|QO|1|T|Anzu (tactics)|U|32462|Z|258; Sethekk Halls|C|Druid|LVL|70|N|Anzu slain. No exact spot on the wiki. The wiki lists Anzu at Sethekk Halls (heroic), Auchindoun.|
T WANTED: The Headfeathers of Ikiss|QID|11372|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T Vanquish the Raven God|QID|11001|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|To Morthis Whisperwing.|
A Eternal Vigilance|QID|11011|PRE|11001|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|From Morthis Whisperwing.|
T Eternal Vigilance|QID|11011|M|80.2,65.0|Z|1946; Zangarmarsh|C|Druid|LVL|70|N|To Morthis Whisperwing.|
]==] })
R({ id="dungeon:tbc:black-morass", name="The Black Morass", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1446, minlevel=68, maxlevel=77, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Master of Elixirs|QID|10906|M|54.8,64.7|Z|1944; Hellfire Peninsula|LVL|68|N|From Alchemist Gribble. (location: Blizzard map data for Honor Hold (shared map overlay); Alchemist Gribble's own page has no point)|
T Master of Elixirs|QID|10906|M|45.0,21.0|Z|1955; Shattrath City|LVL|68|N|To Lorokeem.|
A Archmage Alturus|QID|11216|M|75.3,33.5|Z|1955; Shattrath City|LVL|68|N|From Apprentice Tasserel. No exact spot on the wiki. Apprentice Tasserel is a human quest giver located in the World's End Tavern of Shattrath City's Lower City. (location: cmangos/tbc-db spawn of npc 23948)|
T Archmage Alturus|QID|11216|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A Arcane Disturbances|QID|9824|PRE|11216|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
C Arcane Disturbances|QID|9824|QO|1|Z|350; Karazhan|LVL|68|N|Underground Well Reading: 0/1. No exact spot on the wiki. Use the Violet Scrying Crystal near underground sources of water in the Master's Cellar and return to Archmage Alturus outside of Karazhan.|
C Arcane Disturbances|QID|9824|QO|2|Z|350; Karazhan|LVL|68|N|Underground Pond Reading: 0/1. No exact spot on the wiki. Use the Violet Scrying Crystal near underground sources of water in the Master's Cellar and return to Archmage Alturus outside of Karazhan.|
C Arcane Disturbances|QID|9824|QO|3|Z|350; Karazhan|LVL|68|N|Violet Scrying Crystal: 0/1. No exact spot on the wiki. Use the Violet Scrying Crystal near underground sources of water in the Master's Cellar and return to Archmage Alturus outside of Karazhan.|
T Arcane Disturbances|QID|9824|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A The Contact from Dalaran|QID|9826|PRE|9824;9825|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
T The Contact from Dalaran|QID|9826|M|15.7,54.5|Z|1416; Alterac Mountains|LVL|68|N|To Archmage Cedric. (location: wiki revision 2462054)|
A Khadgar|QID|9829|PRE|9826|M|15.7,54.5|Z|1416; Alterac Mountains|LVL|68|N|From Archmage Cedric. (location: wiki revision 2462054)|
T Khadgar|QID|9829|M|54.7,44.3|Z|1955; Shattrath City|LVL|68|N|To Khadgar. No exact spot on the wiki. Deliver Alturus's Report to Khadgar in Shattrath City in Terokkar Forest. (location: cmangos/tbc-db spawn of npc 18166)|
A Entry Into Karazhan|QID|9831|PRE|9829|Z|260; Shadow Labyrinth|LVL|68|N|From Khadgar. No coordinates on the wiki; the quest is in Shadow Labyrinth.|
C Entry Into Karazhan|QID|9831|QO|1|Z|260; Shadow Labyrinth|LVL|68|N|First Key Fragment. No exact spot on the wiki. Comes from Grandmaster Vorpil. The wiki lists Grandmaster Vorpil at Shadow Labyrinth, Auchindoun.|
T Entry Into Karazhan|QID|9831|Z|260; Shadow Labyrinth|LVL|68|N|To Khadgar. No exact spot on the wiki. Khadgar wants you to enter the Shadow Labyrinth at Auchindoun and retrieve the First Key Fragment from an Arcane Container hidden there.|
A The Second and Third Fragments|QID|9832|PRE|9831|M|54.7,44.3|Z|1955; Shattrath City|LVL|68|N|From Khadgar. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18166)|
C The Second and Third Fragments|QID|9832|QO|1|Z|263; The Steamvault|LVL|68|N|Second Key Fragment No coordinates on the wiki; the quest is in The Steamvault.|
C The Second and Third Fragments|QID|9832|QO|2|Z|269; The Arcatraz|LVL|68|N|Third Key Fragment No coordinates on the wiki; the quest is in The Arcatraz.|
T The Second and Third Fragments|QID|9832|M|54.7,44.3|Z|1955; Shattrath City|LVL|68|N|To Khadgar. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18166)|
A The Black Morass|QID|10296|M|64.1,49.4|Z|1446; Tanaris|N|From Andormu. (location: Blizzard map data for Caverns of Time; Andormu's own page has no point)|
A WANTED: Aeonus's Hourglass|QID|11382|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A WANTED: Rift Lords|QID|11383|M|75.5,37.2|Z|1955; Shattrath City|N|From Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
A Master of Elixirs|QID|10902|PRE|10906|M|45.0,21.0|Z|1955; Shattrath City|LVL|68|N|From Lorokeem.|
C Master of Elixirs|QID|10902|QO|2|L|22834 5|Z|1955; Shattrath City|LVL|68|N|Elixir of Major Defense (5) No coordinates on the wiki; the quest is in Shattrath City.|
C Master of Elixirs|QID|10902|QO|3|L|28104 5|Z|1955; Shattrath City|LVL|68|N|Elixir of Mastery (5) No coordinates on the wiki; the quest is in Shattrath City.|
C Master of Elixirs|QID|10902|QO|4|L|22831 5|Z|1955; Shattrath City|LVL|68|N|Elixir of Major Agility (5) No coordinates on the wiki; the quest is in Shattrath City.|
D Enter The Black Morass|M|57.6,62.5|Z|1446; Tanaris|N|The entrance to The Black Morass (Caverns of Time, Tanaris). (location: Blizzard Map table, where a ghost returns to the instance)|
C WANTED: Aeonus's Hourglass|QID|11382|QO|1|Z|273; The Black Morass|N|Aeonus' Hourglass. Inside The Black Morass.|
C WANTED: Rift Lords|QID|11383|QO|1|T|Rift Lord|Z|273; The Black Morass|N|Rift Lord slain (4). No exact spot on the wiki. Travel to the Black Morass through the Caverns of Time and the way shall be made clear.|
A The Master's Touch|QID|9836|PRE|9832|Z|273; The Black Morass|LVL|68|N|From Khadgar. Inside The Black Morass.|
C The Master's Touch|QID|9836|QO|1|U|24489|Z|273; The Black Morass|LVL|68|N|Master's Touch. Inside The Black Morass.|
T The Master's Touch|QID|9836|M|48.8,72.6|Z|273; The Black Morass|LVL|68|N|To Medivh.|
C Master of Elixirs|QID|10902|QO|1|L|31753 10|Z|273; The Black Morass|LVL|68|N|Essence of Infinity (10). Inside The Black Morass.|
T The Black Morass|QID|10296|M|64.1,49.4|Z|1446; Tanaris|N|To Sa'at. (location: Blizzard map data for Caverns of Time; Sa'at's own page has no point)|
T WANTED: Aeonus's Hourglass|QID|11382|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T WANTED: Rift Lords|QID|11383|M|75.5,37.2|Z|1955; Shattrath City|N|To Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
T Master of Elixirs|QID|10902|M|45.0,21.0|Z|1955; Shattrath City|LVL|68|N|To Lorokeem.|
A The Opening of the Dark Portal|QID|10297|PRE|10296|M|64.1,49.4|Z|1446; Tanaris|LVL|66|N|From Sa'at. (location: Blizzard map data for Caverns of Time; Sa'at's own page has no point)|
C The Opening of the Dark Portal|QID|10297|QO|1|U|24289|LVL|66|N|The Dark Portal Opened. No exact spot on the wiki. Sa'at inside the Black Morass of the Caverns of Time has tasked you with defending Medivh until he succeeds in opening the Dark Portal.|
T The Opening of the Dark Portal|QID|10297|M|64.1,49.4|Z|1446; Tanaris|LVL|66|N|To Sa'at. (location: Blizzard map data for Caverns of Time; Sa'at's own page has no point)|
A Hero of the Brood|QID|10298|PRE|10297|M|64.1,49.4|Z|1446; Tanaris|LVL|66|N|From Sa'at. (location: Blizzard map data for Caverns of Time; Sa'at's own page has no point)|
T Hero of the Brood|QID|10298|M|64.1,49.4|Z|1446; Tanaris|LVL|66|N|To Andormu. (location: Blizzard map data for Caverns of Time; Andormu's own page has no point)|
A Return to Khadgar|QID|9837|PRE|9836|M|48.8,72.6|Z|273; The Black Morass|LVL|69|N|From Medivh.|
T Return to Khadgar|QID|9837|M|54.7,44.3|Z|1955; Shattrath City|LVL|69|N|To Khadgar. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18166)|
]==] })
R({ id="dungeon:tbc:mechanar:Alliance", name="The Mechanar (Alliance)", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1953, faction="Alliance", minlevel=68, maxlevel=77, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Illidari-Bane Shard|QID|10621|U|30756|M|20.4,34.4|Z|1948; Shadowmoon Valley|FACTION|Alliance|N|From Illidari-Bane Shard; the item Illidari-Bane Shard starts it too. (point: the wiki's Overseer Ripsaw page)|
T Illidari-Bane Shard|QID|10621|M|37.0,55.0|Z|1948; Shadowmoon Valley|FACTION|Alliance|N|To Ordinn Thunderfist.|
A Capture the Weapons|QID|10626|PRE|10621|M|37.0,55.0|Z|1948; Shadowmoon Valley|FACTION|Alliance|N|From Ordinn Thunderfist.|
C Capture the Weapons|QID|10626|QO|1|M|23.0,38.0|Z|1948; Shadowmoon Valley|FACTION|Alliance|N|Morgroron's Glaive (location: the wiki's Legion Hold page; Morgroron's own page has no point)|
C Capture the Weapons|QID|10626|QO|2|M|23.0,38.0|Z|1948; Shadowmoon Valley|FACTION|Alliance|N|Makazradon's Glaive (location: the wiki's Legion Hold page; Makazradon's own page has no point)|
T Capture the Weapons|QID|10626|M|37.0,55.0|Z|1948; Shadowmoon Valley|FACTION|Alliance|N|To Ordinn Thunderfist.|
A The Hermit Smith|QID|10662|PRE|10626|M|37.0,55.0|Z|1948; Shadowmoon Valley|FACTION|Alliance|N|From Ordinn Thunderfist.|
T The Hermit Smith|QID|10662|M|78.0,39.0|Z|1952; Terokkar Forest|FACTION|Alliance|N|To David Wayne.|
A Additional Materials|QID|10664|PRE|10662;10663|M|78.0,39.0|Z|1952; Terokkar Forest|N|From David Wayne.|
C Additional Materials|QID|10664|QO|1|M|40.3,41.8|Z|1948; Shadowmoon Valley|N|Adamantite Frame No coordinates on the wiki; the quest is in Shadowmoon Valley. (location: community quest database spawn of object 181802, drops item 23793)|
C Additional Materials|QID|10664|QO|2|L|23793 4|M|67.2,67.6|Z|1955; Shattrath City|N|Heavy Knothide Leather (4)|
C Additional Materials|QID|10664|QO|3|M|64.0,70.0|Z|1955; Shattrath City|N|Demon Warding Totem|
T Additional Materials|QID|10664|M|78.0,39.0|Z|1952; Terokkar Forest|N|To David Wayne.|
A Fresh from the Mechanar|QID|10665|PRE|10664|M|78.0,39.0|Z|1952; Terokkar Forest|N|From David Wayne.|
A WANTED: Pathaleon's Projector|QID|11386|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A WANTED: Tempest-Forge Destroyers|QID|11387|M|75.5,37.2|Z|1955; Shattrath City|N|From Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
D Enter The Mechanar|Z|1953; Netherstorm|N|No exact spot for the entrance on the wiki. The wiki lists it at Tempest Keep, Netherstorm.|
C Fresh from the Mechanar|QID|10665|QO|1|Z|267; The Mechanar|N|Overcharged Manacell. Inside The Mechanar.|
C WANTED: Pathaleon's Projector|QID|11386|QO|1|Z|267; The Mechanar|N|Pathaleon's Projector. No exact spot on the wiki. He can be found within the Mechanar at Tempest Keep.|
C WANTED: Tempest-Forge Destroyers|QID|11387|QO|1|T|Tempest-Forge Destroyer|M|44.9,12.9|Z|267; The Mechanar|N|Tempest-Forge Destroyer slain (5). No exact spot on the wiki. Go to Tempest Keep, find the tempest-forge destroyers and destroy them. (location: cmangos/tbc-db spawn of npc 19735)|
T Fresh from the Mechanar|QID|10665|M|78.0,39.0|Z|1952; Terokkar Forest|N|To David Wayne.|
T WANTED: Pathaleon's Projector|QID|11386|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T WANTED: Tempest-Forge Destroyers|QID|11387|M|75.5,37.2|Z|1955; Shattrath City|N|To Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
]==] })
R({ id="dungeon:tbc:mechanar:Horde", name="The Mechanar (Horde)", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1953, faction="Horde", minlevel=68, maxlevel=77, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Illidari-Bane Shard|QID|10623|U|30579|M|20.4,34.4|Z|1948; Shadowmoon Valley|FACTION|Horde|N|From Illidari-Bane Shard; the item Illidari-Bane Shard starts it too. (point: the wiki's Overseer Ripsaw page)|
T Illidari-Bane Shard|QID|10623|M|29.0,27.0|Z|1948; Shadowmoon Valley|FACTION|Horde|N|To Grokom Deatheye. (location: the wiki's Shadowmoon Village page; Grokom Deatheye's own page has no point)|
A Capture the Weapons|QID|10627|PRE|10623|M|29.0,27.0|Z|1948; Shadowmoon Valley|FACTION|Horde|N|From Grokom Deatheye. (location: the wiki's Shadowmoon Village page; Grokom Deatheye's own page has no point)|
C Capture the Weapons|QID|10627|QO|1|M|23.0,38.0|Z|1948; Shadowmoon Valley|FACTION|Horde|N|Morgroron's Glaive (location: the wiki's Legion Hold page; Morgroron's own page has no point)|
C Capture the Weapons|QID|10627|QO|2|M|23.0,38.0|Z|1948; Shadowmoon Valley|FACTION|Horde|N|Makazradon's Glaive (location: the wiki's Legion Hold page; Makazradon's own page has no point)|
T Capture the Weapons|QID|10627|M|29.0,27.0|Z|1948; Shadowmoon Valley|FACTION|Horde|N|To Grokom Deatheye. (location: the wiki's Shadowmoon Village page; Grokom Deatheye's own page has no point)|
A The Hermit Smith|QID|10663|PRE|10627|M|29.0,27.0|Z|1948; Shadowmoon Valley|FACTION|Horde|N|From Grokom Deatheye. (location: the wiki's Shadowmoon Village page; Grokom Deatheye's own page has no point)|
T The Hermit Smith|QID|10663|M|78.0,39.0|Z|1952; Terokkar Forest|FACTION|Horde|N|To David Wayne.|
A Additional Materials|QID|10664|PRE|10662;10663|M|78.0,39.0|Z|1952; Terokkar Forest|N|From David Wayne.|
C Additional Materials|QID|10664|QO|1|M|40.3,41.8|Z|1948; Shadowmoon Valley|N|Adamantite Frame No coordinates on the wiki; the quest is in Shadowmoon Valley. (location: community quest database spawn of object 181802, drops item 23793)|
C Additional Materials|QID|10664|QO|2|L|23793 4|M|67.2,67.6|Z|1955; Shattrath City|N|Heavy Knothide Leather (4)|
C Additional Materials|QID|10664|QO|3|M|64.0,70.0|Z|1955; Shattrath City|N|Demon Warding Totem|
T Additional Materials|QID|10664|M|78.0,39.0|Z|1952; Terokkar Forest|N|To David Wayne.|
A Fresh from the Mechanar|QID|10665|PRE|10664|M|78.0,39.0|Z|1952; Terokkar Forest|N|From David Wayne.|
A WANTED: Pathaleon's Projector|QID|11386|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A WANTED: Tempest-Forge Destroyers|QID|11387|M|75.5,37.2|Z|1955; Shattrath City|N|From Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
D Enter The Mechanar|Z|1953; Netherstorm|N|No exact spot for the entrance on the wiki. The wiki lists it at Tempest Keep, Netherstorm.|
C Fresh from the Mechanar|QID|10665|QO|1|Z|267; The Mechanar|N|Overcharged Manacell. Inside The Mechanar.|
C WANTED: Pathaleon's Projector|QID|11386|QO|1|Z|267; The Mechanar|N|Pathaleon's Projector. No exact spot on the wiki. He can be found within the Mechanar at Tempest Keep.|
C WANTED: Tempest-Forge Destroyers|QID|11387|QO|1|T|Tempest-Forge Destroyer|M|44.9,12.9|Z|267; The Mechanar|N|Tempest-Forge Destroyer slain (5). No exact spot on the wiki. Go to Tempest Keep, find the tempest-forge destroyers and destroy them. (location: cmangos/tbc-db spawn of npc 19735)|
T Fresh from the Mechanar|QID|10665|M|78.0,39.0|Z|1952; Terokkar Forest|N|To David Wayne.|
T WANTED: Pathaleon's Projector|QID|11386|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T WANTED: Tempest-Forge Destroyers|QID|11387|M|75.5,37.2|Z|1955; Shattrath City|N|To Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
]==] })
R({ id="dungeon:tbc:magisters-terrace", name="Magisters' Terrace", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1957, minlevel=69, maxlevel=77, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Crisis at the Sunwell|QID|11481|M|30.0,34.0|Z|1955; Shattrath City|N|From Adyen the Lightwarden.|
C Crisis at the Sunwell|QID|11481|N|Adyen the Lightwarden on the Aldor Rise in Shattrath City has requested that you travel to Sunwell Plateau and speak with Larethor.|
T Crisis at the Sunwell|QID|11481|M|47.4,30.6|Z|1957; Isle of Quel'Danas|N|To Captain Theris Dawnhearth.|
A WANTED: The Signet Ring of Prince Kael'thas|QID|11499|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A WANTED: Sisters of Torment|QID|11500|M|75.5,37.2|Z|1955; Shattrath City|N|From Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
A Magisters' Terrace|QID|11488|PRE|11481;11482|M|47.1,30.0|Z|1957; Isle of Quel'Danas|LVL|70|N|From Exarch Larethor.|
D Enter Magisters' Terrace|M|61.3,31.0|Z|1957; Isle of Quel'Danas|N|The entrance to Magisters' Terrace (Isle of Quel'Danas). (location: Blizzard Map table, where a ghost returns to the instance)|
A The Scryer's Scryer|QID|11490|N|From Tyrith. No exact spot on the wiki. Tyrith is a blood elf found inside the Halls of Theory in the Magisters' Terrace. Inside Magisters' Terrace; the point is the entrance.|M|61.3,31.0|Z|1957; Isle of Quel'Danas|
C The Scryer's Scryer|QID|11490|QO|1|M|61.3,31.0|Z|1957; Isle of Quel'Danas|N|Scrying Orb Activated. No exact spot on the wiki. Tyrith wants you to use the orb on the balcony in Magisters' Terrace. Inside Magisters' Terrace; the point is the entrance.|
C WANTED: The Signet Ring of Prince Kael'thas|QID|11499|QO|1|M|61.3,31.0|Z|1957; Isle of Quel'Danas|N|The Signet Ring of Prince Kael'thas. No exact spot on the wiki. Comes from Kael'thas Sunstrider. The wiki lists Kael'thas Sunstrider at Grand Magister's Asylum, Magisters' Terrace. Inside Magisters' Terrace; the point is the entrance.|
C WANTED: Sisters of Torment|QID|11500|QO|1|T|Sister of Torment|M|57.9,25.1|Z|1957; Isle of Quel'Danas|N|Sister of Torment slain (4) (location: Blizzard map data for Magisters' Terrace; Sister of Torment's own page has no point)|
C Magisters' Terrace|QID|11488|LVL|70|M|61.3,31.0|Z|1957; Isle of Quel'Danas|N|Exarch Larethor at the Shattered Sun Staging Area wants you to search Magisters' Terrace and find Tyrith, a blood elf spy. Inside Magisters' Terrace; the point is the entrance.|
T Magisters' Terrace|QID|11488|LVL|70|M|61.3,31.0|Z|1957; Isle of Quel'Danas|N|To Tyrith. No exact spot on the wiki. Tyrith is a blood elf found inside the Halls of Theory in the Magisters' Terrace. Inside Magisters' Terrace; the point is the entrance.|
T WANTED: The Signet Ring of Prince Kael'thas|QID|11499|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T WANTED: Sisters of Torment|QID|11500|M|75.5,37.2|Z|1955; Shattrath City|N|To Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
T The Scryer's Scryer|QID|11490|M|62.1,55.5|Z|1447; Azshara|N|To Kalec.|
]==] })
R({ id="dungeon:tbc:shadow-labyrinth:Alliance", name="Shadow Labyrinth (Alliance)", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1952, faction="Alliance", minlevel=69, maxlevel=77, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Karabor Training Grounds|QID|10587|M|61.2,29.2|Z|1948; Shadowmoon Valley|N|From Exarch Onaala. No exact spot on the wiki. Exarch Onaala is a draenei located at the Altar of Sha'tar in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21860)|
C Karabor Training Grounds|QID|10587|QO|1|M|68.7,53.0|Z|1948; Shadowmoon Valley|N|8x Sunfury Glaive. No exact spot on the wiki. Comes from Demon Hunter Supplicant. The wiki lists Demon Hunter Supplicant at Ruins of Karabor, Shadowmoon Valley. (location: community quest database spawn of npc 21179, drops item 30679)|
T Karabor Training Grounds|QID|10587|M|61.2,29.2|Z|1948; Shadowmoon Valley|N|To Exarch Onaala. No exact spot on the wiki. Exarch Onaala is a draenei located at the Altar of Sha'tar in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21860)|
A Illidari-Bane Shard|QID|10621|U|30756|M|20.4,34.4|Z|1948; Shadowmoon Valley|FACTION|Alliance|N|From Illidari-Bane Shard; the item Illidari-Bane Shard starts it too. (point: the wiki's Overseer Ripsaw page)|
T Illidari-Bane Shard|QID|10621|M|37.0,55.0|Z|1948; Shadowmoon Valley|FACTION|Alliance|N|To Ordinn Thunderfist.|
A Capture the Weapons|QID|10626|PRE|10621|M|37.0,55.0|Z|1948; Shadowmoon Valley|FACTION|Alliance|N|From Ordinn Thunderfist.|
C Capture the Weapons|QID|10626|QO|1|M|23.0,38.0|Z|1948; Shadowmoon Valley|FACTION|Alliance|N|Morgroron's Glaive (location: the wiki's Legion Hold page; Morgroron's own page has no point)|
C Capture the Weapons|QID|10626|QO|2|M|23.0,38.0|Z|1948; Shadowmoon Valley|FACTION|Alliance|N|Makazradon's Glaive (location: the wiki's Legion Hold page; Makazradon's own page has no point)|
T Capture the Weapons|QID|10626|M|37.0,55.0|Z|1948; Shadowmoon Valley|FACTION|Alliance|N|To Ordinn Thunderfist.|
A A Necessary Distraction|QID|10637|PRE|10587|M|61.2,29.2|Z|1948; Shadowmoon Valley|N|From Exarch Onaala. No exact spot on the wiki. Exarch Onaala is a draenei located at the Altar of Sha'tar in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21860)|
C A Necessary Distraction|QID|10637|QO|1|M|69.8,51.4|Z|1948; Shadowmoon Valley|N|Azaloth Freed. No exact spot on the wiki. The wiki lists Azaloth at Ruins of Karabor, Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21892)|
T A Necessary Distraction|QID|10637|M|61.2,29.2|Z|1948; Shadowmoon Valley|N|To Exarch Onaala. No exact spot on the wiki. Exarch Onaala is a draenei located at the Altar of Sha'tar in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21860)|
A Altruis|QID|10640|PRE|10637|M|61.2,29.2|Z|1948; Shadowmoon Valley|N|From Exarch Onaala. No exact spot on the wiki. Exarch Onaala is a draenei located at the Altar of Sha'tar in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21860)|
T Altruis|QID|10640|M|27.0,43.0|Z|1948; Shadowmoon Valley|N|To Altruis the Sufferer.|
A Against the Legion|QID|10641|PRE|10640;10689|M|27.0,43.0|Z|1951; Nagrand|N|From Altruis the Sufferer. (location: wiki revision 1625134)|
C Against the Legion|QID|10641|QO|1|T|Avatar of Sathal|M|39.8,18.3|Z|1953; Netherstorm|N|Avatar of Sathal Slain (location: Blizzard map data for Forge Base: Gehenna (shared map overlay); Avatar of Sathal's own page has no point)|
T Against the Legion|QID|10641|M|27.0,43.0|Z|1951; Nagrand|N|To Altruis the Sufferer. (location: wiki revision 1625134)|
A Illidan's Pupil|QID|10646|PRE|10641;10668;10669|M|27.0,43.0|Z|1951; Nagrand|N|From Altruis the Sufferer. (location: wiki revision 1625134)|
C Illidan's Pupil|QID|10646|M|27.3,43.1|Z|1951; Nagrand|N|Listen to Altruis's story. (location: community quest database spawn of npc 18417)|
T Illidan's Pupil|QID|10646|M|27.0,43.0|Z|1951; Nagrand|N|To Altruis the Sufferer. (location: wiki revision 1625134)|
A The Hermit Smith|QID|10662|PRE|10626|M|37.0,55.0|Z|1948; Shadowmoon Valley|FACTION|Alliance|N|From Ordinn Thunderfist.|
T The Hermit Smith|QID|10662|M|78.0,39.0|Z|1952; Terokkar Forest|FACTION|Alliance|N|To David Wayne.|
A Additional Materials|QID|10664|PRE|10662;10663|M|78.0,39.0|Z|1952; Terokkar Forest|N|From David Wayne.|
C Additional Materials|QID|10664|QO|1|M|40.3,41.8|Z|1948; Shadowmoon Valley|N|Adamantite Frame No coordinates on the wiki; the quest is in Shadowmoon Valley. (location: community quest database spawn of object 181802, drops item 23793)|
C Additional Materials|QID|10664|QO|2|L|23793 4|M|67.2,67.6|Z|1955; Shattrath City|N|Heavy Knothide Leather (4)|
C Additional Materials|QID|10664|QO|3|M|64.0,70.0|Z|1955; Shattrath City|N|Demon Warding Totem|
T Additional Materials|QID|10664|M|78.0,39.0|Z|1952; Terokkar Forest|N|To David Wayne.|
A Archmage Alturus|QID|11216|M|75.3,33.5|Z|1955; Shattrath City|LVL|68|N|From Apprentice Tasserel. No exact spot on the wiki. Apprentice Tasserel is a human quest giver located in the World's End Tavern of Shattrath City's Lower City. (location: cmangos/tbc-db spawn of npc 23948)|
T Archmage Alturus|QID|11216|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A Arcane Disturbances|QID|9824|PRE|11216|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
C Arcane Disturbances|QID|9824|QO|1|Z|350; Karazhan|LVL|68|N|Underground Well Reading: 0/1. No exact spot on the wiki. Use the Violet Scrying Crystal near underground sources of water in the Master's Cellar and return to Archmage Alturus outside of Karazhan.|
C Arcane Disturbances|QID|9824|QO|2|Z|350; Karazhan|LVL|68|N|Underground Pond Reading: 0/1. No exact spot on the wiki. Use the Violet Scrying Crystal near underground sources of water in the Master's Cellar and return to Archmage Alturus outside of Karazhan.|
C Arcane Disturbances|QID|9824|QO|3|Z|350; Karazhan|LVL|68|N|Violet Scrying Crystal: 0/1. No exact spot on the wiki. Use the Violet Scrying Crystal near underground sources of water in the Master's Cellar and return to Archmage Alturus outside of Karazhan.|
T Arcane Disturbances|QID|9824|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A The Contact from Dalaran|QID|9826|PRE|9824;9825|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
T The Contact from Dalaran|QID|9826|M|15.7,54.5|Z|1416; Alterac Mountains|LVL|68|N|To Archmage Cedric. (location: wiki revision 2462054)|
A Khadgar|QID|9829|PRE|9826|M|15.7,54.5|Z|1416; Alterac Mountains|LVL|68|N|From Archmage Cedric. (location: wiki revision 2462054)|
T Khadgar|QID|9829|M|54.7,44.3|Z|1955; Shattrath City|LVL|68|N|To Khadgar. No exact spot on the wiki. Deliver Alturus's Report to Khadgar in Shattrath City in Terokkar Forest. (location: cmangos/tbc-db spawn of npc 18166)|
A The Book of Fel Names|QID|10649|PRE|10646|M|27.0,43.0|Z|1951; Nagrand|N|From Altruis the Sufferer. (location: wiki revision 1625134)|
A The Lexicon Demonica|QID|10666|PRE|10664|M|78.0,39.0|Z|1952; Terokkar Forest|N|From David Wayne.|
A WANTED: Murmur's Whisper|QID|11375|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A WANTED: Malicious Instructors|QID|11376|M|75.5,37.2|Z|1955; Shattrath City|N|From Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
A Entry Into Karazhan|QID|9831|PRE|9829|Z|260; Shadow Labyrinth|LVL|68|N|From Khadgar. No coordinates on the wiki; the quest is in Shadow Labyrinth.|
A Trouble at Auchindoun|QID|10177|M|50.4,45.4|Z|1955; Shattrath City|LVL|70|N|From Spymistress Mehlisah Highcrown.|
D Enter Shadow Labyrinth|M|39.6,73.4|Z|1952; Terokkar Forest|N|The entrance to Shadow Labyrinth (Auchindoun, Terokkar Forest). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Book of Fel Names|QID|10649|QO|1|Z|260; Shadow Labyrinth|N|Book of Fel Names. No exact spot on the wiki. Comes from Blackheart the Inciter. The wiki lists Blackheart the Inciter at Shadow Labyrinth, Auchindoun.|
C The Lexicon Demonica|QID|10666|QO|1|Z|260; Shadow Labyrinth|N|Lexicon Demonica. No exact spot on the wiki. Comes from Grandmaster Vorpil. The wiki lists Grandmaster Vorpil at Shadow Labyrinth, Auchindoun.|
C WANTED: Murmur's Whisper|QID|11375|QO|1|Z|260; Shadow Labyrinth|N|Murmur's Whisper. No exact spot on the wiki. Will you journey to the Shadow Labyrinth within Auchindoun and retrieve it for me?|
C WANTED: Malicious Instructors|QID|11376|QO|1|T|Malicious Instructor|M|28.4,58.0|Z|260; Shadow Labyrinth|N|Malicious Instructor slain (3) No coordinates on the wiki; the quest is in Shadow Labyrinth. (location: cmangos/tbc-db spawn of npc 18848)|
C Entry Into Karazhan|QID|9831|QO|1|Z|260; Shadow Labyrinth|LVL|68|N|First Key Fragment. No exact spot on the wiki. Comes from Grandmaster Vorpil. The wiki lists Grandmaster Vorpil at Shadow Labyrinth, Auchindoun.|
T Trouble at Auchindoun|QID|10177|Z|260; Shadow Labyrinth|LVL|70|N|To Field Commander Mahfuun. No exact spot on the wiki. Field Commander Mahfuun is a Broken quest giver located inside Shadow Labyrinth.|
A The Codex of Blood|QID|10094|PRE|10177|Z|260; Shadow Labyrinth|LVL|70|N|From Field Commander Mahfuun. No exact spot on the wiki. Field Commander Mahfuun is a Broken quest giver located inside Shadow Labyrinth.|
C The Codex of Blood|QID|10094|LVL|70|Z|260; Shadow Labyrinth|N|Read from the Codex of Blood in the Shadow Labyrinth of Auchindoun.|
T The Codex of Blood|QID|10094|M|53.3,58.8|Z|260; Shadow Labyrinth|LVL|70|N|To The Codex of Blood. No coordinates on the wiki; the quest is in Shadow Labyrinth. (location: cmangos/tbc-db spawn of object 182947)|
A Into the Heart of the Labyrinth|QID|10095|PRE|10094|M|53.3,58.8|Z|260; Shadow Labyrinth|LVL|68|N|From The Codex of Blood. No coordinates on the wiki; the quest is in Shadow Labyrinth. (location: cmangos/tbc-db spawn of object 182947)|
C Into the Heart of the Labyrinth|QID|10095|QO|1|T|Murmur|M|81.1,39.3|Z|260; Shadow Labyrinth|LVL|68|N|Murmur slain. No exact spot on the wiki. Destroy Murmur and inform Spymistress Mehlisah Highcrown at the Terrace of Light in Shattrath City of the events that have transpired inside the Shadow Labyrinth. (location: cmangos/tbc-db spawn of npc 18708)|
A Find Spy To'gun|QID|10178|Z|260; Shadow Labyrinth|LVL|70|N|From Spy Grik'tha. No exact spot on the wiki. Spy Grik'tha is an orc quest giver located inside Shadow Labyrinth.|
C Find Spy To'gun|QID|10178|LVL|70|Z|260; Shadow Labyrinth|N|Locate Spy To'gun in the Shadow Labyrinth of Auchindoun.|
T Find Spy To'gun|QID|10178|M|17.2,22.1|Z|260; Shadow Labyrinth|LVL|70|N|To Spy To'gun. No coordinates on the wiki; the quest is in Shadow Labyrinth. (location: cmangos/tbc-db spawn of npc 18891)|
A The Soul Devices|QID|10091|PRE|10178|M|17.2,22.1|Z|260; Shadow Labyrinth|LVL|68|N|From Spy To'gun. No coordinates on the wiki; the quest is in Shadow Labyrinth. (location: cmangos/tbc-db spawn of npc 18891)|
C The Soul Devices|QID|10091|QO|1|L|27480 5|Z|260; Shadow Labyrinth|LVL|68|N|Soul Device (5). Inside Shadow Labyrinth.|
T The Book of Fel Names|QID|10649|M|27.0,43.0|Z|1951; Nagrand|N|To Altruis the Sufferer. (location: wiki revision 1625134)|
T The Lexicon Demonica|QID|10666|M|78.0,39.0|Z|1952; Terokkar Forest|N|To David Wayne.|
T WANTED: Murmur's Whisper|QID|11375|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T WANTED: Malicious Instructors|QID|11376|M|75.5,37.2|Z|1955; Shattrath City|N|To Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
T Entry Into Karazhan|QID|9831|Z|260; Shadow Labyrinth|LVL|68|N|To Khadgar. No exact spot on the wiki. Khadgar wants you to enter the Shadow Labyrinth at Auchindoun and retrieve the First Key Fragment from an Arcane Container hidden there.|
T Into the Heart of the Labyrinth|QID|10095|M|50.4,45.4|Z|1955; Shattrath City|LVL|68|N|To Spymistress Mehlisah Highcrown.|
T The Soul Devices|QID|10091|M|50.4,45.4|Z|1955; Shattrath City|LVL|68|N|To Spymistress Mehlisah Highcrown.|
A Return to the Aldor|QID|10650|PRE|10649|M|27.0,43.0|Z|1951; Nagrand|N|From Altruis the Sufferer. (location: wiki revision 1625134)|
T Return to the Aldor|QID|10650|Z|1951; Nagrand|N|To Exarch Onaala. No exact spot on the wiki. Speak with Exarch Onaala at the Altar of Sha'tar in Shadowmoon Valley.|
A Return to the Scryers|QID|10691|PRE|10649|M|27.0,43.0|Z|1951; Nagrand|N|From Altruis the Sufferer. (location: wiki revision 1625134)|
T Return to the Scryers|QID|10691|M|55.8,58.2|Z|1948; Shadowmoon Valley|N|To Larissa Sunstrike.|
A The Second and Third Fragments|QID|9832|PRE|9831|M|54.7,44.3|Z|1955; Shattrath City|LVL|68|N|From Khadgar. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18166)|
C The Second and Third Fragments|QID|9832|QO|1|Z|263; The Steamvault|LVL|68|N|Second Key Fragment No coordinates on the wiki; the quest is in The Steamvault.|
C The Second and Third Fragments|QID|9832|QO|2|Z|269; The Arcatraz|LVL|68|N|Third Key Fragment No coordinates on the wiki; the quest is in The Arcatraz.|
T The Second and Third Fragments|QID|9832|M|54.7,44.3|Z|1955; Shattrath City|LVL|68|N|To Khadgar. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18166)|
]==] })
R({ id="dungeon:tbc:shadow-labyrinth:Horde", name="Shadow Labyrinth (Horde)", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1952, faction="Horde", minlevel=69, maxlevel=77, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Karabor Training Grounds|QID|10587|M|61.2,29.2|Z|1948; Shadowmoon Valley|N|From Exarch Onaala. No exact spot on the wiki. Exarch Onaala is a draenei located at the Altar of Sha'tar in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21860)|
C Karabor Training Grounds|QID|10587|QO|1|M|68.7,53.0|Z|1948; Shadowmoon Valley|N|8x Sunfury Glaive. No exact spot on the wiki. Comes from Demon Hunter Supplicant. The wiki lists Demon Hunter Supplicant at Ruins of Karabor, Shadowmoon Valley. (location: community quest database spawn of npc 21179, drops item 30679)|
T Karabor Training Grounds|QID|10587|M|61.2,29.2|Z|1948; Shadowmoon Valley|N|To Exarch Onaala. No exact spot on the wiki. Exarch Onaala is a draenei located at the Altar of Sha'tar in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21860)|
A Illidari-Bane Shard|QID|10623|U|30579|M|20.4,34.4|Z|1948; Shadowmoon Valley|FACTION|Horde|N|From Illidari-Bane Shard; the item Illidari-Bane Shard starts it too. (point: the wiki's Overseer Ripsaw page)|
T Illidari-Bane Shard|QID|10623|M|29.0,27.0|Z|1948; Shadowmoon Valley|FACTION|Horde|N|To Grokom Deatheye. (location: the wiki's Shadowmoon Village page; Grokom Deatheye's own page has no point)|
A Capture the Weapons|QID|10627|PRE|10623|M|29.0,27.0|Z|1948; Shadowmoon Valley|FACTION|Horde|N|From Grokom Deatheye. (location: the wiki's Shadowmoon Village page; Grokom Deatheye's own page has no point)|
C Capture the Weapons|QID|10627|QO|1|M|23.0,38.0|Z|1948; Shadowmoon Valley|FACTION|Horde|N|Morgroron's Glaive (location: the wiki's Legion Hold page; Morgroron's own page has no point)|
C Capture the Weapons|QID|10627|QO|2|M|23.0,38.0|Z|1948; Shadowmoon Valley|FACTION|Horde|N|Makazradon's Glaive (location: the wiki's Legion Hold page; Makazradon's own page has no point)|
T Capture the Weapons|QID|10627|M|29.0,27.0|Z|1948; Shadowmoon Valley|FACTION|Horde|N|To Grokom Deatheye. (location: the wiki's Shadowmoon Village page; Grokom Deatheye's own page has no point)|
A A Necessary Distraction|QID|10637|PRE|10587|M|61.2,29.2|Z|1948; Shadowmoon Valley|N|From Exarch Onaala. No exact spot on the wiki. Exarch Onaala is a draenei located at the Altar of Sha'tar in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21860)|
C A Necessary Distraction|QID|10637|QO|1|M|69.8,51.4|Z|1948; Shadowmoon Valley|N|Azaloth Freed. No exact spot on the wiki. The wiki lists Azaloth at Ruins of Karabor, Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21892)|
T A Necessary Distraction|QID|10637|M|61.2,29.2|Z|1948; Shadowmoon Valley|N|To Exarch Onaala. No exact spot on the wiki. Exarch Onaala is a draenei located at the Altar of Sha'tar in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21860)|
A Altruis|QID|10640|PRE|10637|M|61.2,29.2|Z|1948; Shadowmoon Valley|N|From Exarch Onaala. No exact spot on the wiki. Exarch Onaala is a draenei located at the Altar of Sha'tar in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21860)|
T Altruis|QID|10640|M|27.0,43.0|Z|1948; Shadowmoon Valley|N|To Altruis the Sufferer.|
A Against the Legion|QID|10641|PRE|10640;10689|M|27.0,43.0|Z|1951; Nagrand|N|From Altruis the Sufferer. (location: wiki revision 1625134)|
C Against the Legion|QID|10641|QO|1|T|Avatar of Sathal|M|39.8,18.3|Z|1953; Netherstorm|N|Avatar of Sathal Slain (location: Blizzard map data for Forge Base: Gehenna (shared map overlay); Avatar of Sathal's own page has no point)|
T Against the Legion|QID|10641|M|27.0,43.0|Z|1951; Nagrand|N|To Altruis the Sufferer. (location: wiki revision 1625134)|
A Illidan's Pupil|QID|10646|PRE|10641;10668;10669|M|27.0,43.0|Z|1951; Nagrand|N|From Altruis the Sufferer. (location: wiki revision 1625134)|
C Illidan's Pupil|QID|10646|M|27.3,43.1|Z|1951; Nagrand|N|Listen to Altruis's story. (location: community quest database spawn of npc 18417)|
T Illidan's Pupil|QID|10646|M|27.0,43.0|Z|1951; Nagrand|N|To Altruis the Sufferer. (location: wiki revision 1625134)|
A The Hermit Smith|QID|10663|PRE|10627|M|29.0,27.0|Z|1948; Shadowmoon Valley|FACTION|Horde|N|From Grokom Deatheye. (location: the wiki's Shadowmoon Village page; Grokom Deatheye's own page has no point)|
T The Hermit Smith|QID|10663|M|78.0,39.0|Z|1952; Terokkar Forest|FACTION|Horde|N|To David Wayne.|
A Additional Materials|QID|10664|PRE|10662;10663|M|78.0,39.0|Z|1952; Terokkar Forest|N|From David Wayne.|
C Additional Materials|QID|10664|QO|1|M|40.3,41.8|Z|1948; Shadowmoon Valley|N|Adamantite Frame No coordinates on the wiki; the quest is in Shadowmoon Valley. (location: community quest database spawn of object 181802, drops item 23793)|
C Additional Materials|QID|10664|QO|2|L|23793 4|M|67.2,67.6|Z|1955; Shattrath City|N|Heavy Knothide Leather (4)|
C Additional Materials|QID|10664|QO|3|M|64.0,70.0|Z|1955; Shattrath City|N|Demon Warding Totem|
T Additional Materials|QID|10664|M|78.0,39.0|Z|1952; Terokkar Forest|N|To David Wayne.|
A Archmage Alturus|QID|11216|M|75.3,33.5|Z|1955; Shattrath City|LVL|68|N|From Apprentice Tasserel. No exact spot on the wiki. Apprentice Tasserel is a human quest giver located in the World's End Tavern of Shattrath City's Lower City. (location: cmangos/tbc-db spawn of npc 23948)|
T Archmage Alturus|QID|11216|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A Arcane Disturbances|QID|9824|PRE|11216|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
C Arcane Disturbances|QID|9824|QO|1|Z|350; Karazhan|LVL|68|N|Underground Well Reading: 0/1. No exact spot on the wiki. Use the Violet Scrying Crystal near underground sources of water in the Master's Cellar and return to Archmage Alturus outside of Karazhan.|
C Arcane Disturbances|QID|9824|QO|2|Z|350; Karazhan|LVL|68|N|Underground Pond Reading: 0/1. No exact spot on the wiki. Use the Violet Scrying Crystal near underground sources of water in the Master's Cellar and return to Archmage Alturus outside of Karazhan.|
C Arcane Disturbances|QID|9824|QO|3|Z|350; Karazhan|LVL|68|N|Violet Scrying Crystal: 0/1. No exact spot on the wiki. Use the Violet Scrying Crystal near underground sources of water in the Master's Cellar and return to Archmage Alturus outside of Karazhan.|
T Arcane Disturbances|QID|9824|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A The Contact from Dalaran|QID|9826|PRE|9824;9825|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
T The Contact from Dalaran|QID|9826|M|15.7,54.5|Z|1416; Alterac Mountains|LVL|68|N|To Archmage Cedric. (location: wiki revision 2462054)|
A Khadgar|QID|9829|PRE|9826|M|15.7,54.5|Z|1416; Alterac Mountains|LVL|68|N|From Archmage Cedric. (location: wiki revision 2462054)|
T Khadgar|QID|9829|M|54.7,44.3|Z|1955; Shattrath City|LVL|68|N|To Khadgar. No exact spot on the wiki. Deliver Alturus's Report to Khadgar in Shattrath City in Terokkar Forest. (location: cmangos/tbc-db spawn of npc 18166)|
A The Book of Fel Names|QID|10649|PRE|10646|M|27.0,43.0|Z|1951; Nagrand|N|From Altruis the Sufferer. (location: wiki revision 1625134)|
A The Lexicon Demonica|QID|10666|PRE|10664|M|78.0,39.0|Z|1952; Terokkar Forest|N|From David Wayne.|
A WANTED: Murmur's Whisper|QID|11375|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A WANTED: Malicious Instructors|QID|11376|M|75.5,37.2|Z|1955; Shattrath City|N|From Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
A Entry Into Karazhan|QID|9831|PRE|9829|Z|260; Shadow Labyrinth|LVL|68|N|From Khadgar. No coordinates on the wiki; the quest is in Shadow Labyrinth.|
A Trouble at Auchindoun|QID|10177|M|50.4,45.4|Z|1955; Shattrath City|LVL|70|N|From Spymistress Mehlisah Highcrown.|
D Enter Shadow Labyrinth|M|39.6,73.4|Z|1952; Terokkar Forest|N|The entrance to Shadow Labyrinth (Auchindoun, Terokkar Forest). (location: Blizzard Map table, where a ghost returns to the instance)|
C The Book of Fel Names|QID|10649|QO|1|Z|260; Shadow Labyrinth|N|Book of Fel Names. No exact spot on the wiki. Comes from Blackheart the Inciter. The wiki lists Blackheart the Inciter at Shadow Labyrinth, Auchindoun.|
C The Lexicon Demonica|QID|10666|QO|1|Z|260; Shadow Labyrinth|N|Lexicon Demonica. No exact spot on the wiki. Comes from Grandmaster Vorpil. The wiki lists Grandmaster Vorpil at Shadow Labyrinth, Auchindoun.|
C WANTED: Murmur's Whisper|QID|11375|QO|1|Z|260; Shadow Labyrinth|N|Murmur's Whisper. No exact spot on the wiki. Will you journey to the Shadow Labyrinth within Auchindoun and retrieve it for me?|
C WANTED: Malicious Instructors|QID|11376|QO|1|T|Malicious Instructor|M|28.4,58.0|Z|260; Shadow Labyrinth|N|Malicious Instructor slain (3) No coordinates on the wiki; the quest is in Shadow Labyrinth. (location: cmangos/tbc-db spawn of npc 18848)|
C Entry Into Karazhan|QID|9831|QO|1|Z|260; Shadow Labyrinth|LVL|68|N|First Key Fragment. No exact spot on the wiki. Comes from Grandmaster Vorpil. The wiki lists Grandmaster Vorpil at Shadow Labyrinth, Auchindoun.|
T Trouble at Auchindoun|QID|10177|Z|260; Shadow Labyrinth|LVL|70|N|To Field Commander Mahfuun. No exact spot on the wiki. Field Commander Mahfuun is a Broken quest giver located inside Shadow Labyrinth.|
A The Codex of Blood|QID|10094|PRE|10177|Z|260; Shadow Labyrinth|LVL|70|N|From Field Commander Mahfuun. No exact spot on the wiki. Field Commander Mahfuun is a Broken quest giver located inside Shadow Labyrinth.|
C The Codex of Blood|QID|10094|LVL|70|Z|260; Shadow Labyrinth|N|Read from the Codex of Blood in the Shadow Labyrinth of Auchindoun.|
T The Codex of Blood|QID|10094|M|53.3,58.8|Z|260; Shadow Labyrinth|LVL|70|N|To The Codex of Blood. No coordinates on the wiki; the quest is in Shadow Labyrinth. (location: cmangos/tbc-db spawn of object 182947)|
A Into the Heart of the Labyrinth|QID|10095|PRE|10094|M|53.3,58.8|Z|260; Shadow Labyrinth|LVL|68|N|From The Codex of Blood. No coordinates on the wiki; the quest is in Shadow Labyrinth. (location: cmangos/tbc-db spawn of object 182947)|
C Into the Heart of the Labyrinth|QID|10095|QO|1|T|Murmur|M|81.1,39.3|Z|260; Shadow Labyrinth|LVL|68|N|Murmur slain. No exact spot on the wiki. Destroy Murmur and inform Spymistress Mehlisah Highcrown at the Terrace of Light in Shattrath City of the events that have transpired inside the Shadow Labyrinth. (location: cmangos/tbc-db spawn of npc 18708)|
A Find Spy To'gun|QID|10178|Z|260; Shadow Labyrinth|LVL|70|N|From Spy Grik'tha. No exact spot on the wiki. Spy Grik'tha is an orc quest giver located inside Shadow Labyrinth.|
C Find Spy To'gun|QID|10178|LVL|70|Z|260; Shadow Labyrinth|N|Locate Spy To'gun in the Shadow Labyrinth of Auchindoun.|
T Find Spy To'gun|QID|10178|M|17.2,22.1|Z|260; Shadow Labyrinth|LVL|70|N|To Spy To'gun. No coordinates on the wiki; the quest is in Shadow Labyrinth. (location: cmangos/tbc-db spawn of npc 18891)|
A The Soul Devices|QID|10091|PRE|10178|M|17.2,22.1|Z|260; Shadow Labyrinth|LVL|68|N|From Spy To'gun. No coordinates on the wiki; the quest is in Shadow Labyrinth. (location: cmangos/tbc-db spawn of npc 18891)|
C The Soul Devices|QID|10091|QO|1|L|27480 5|Z|260; Shadow Labyrinth|LVL|68|N|Soul Device (5). Inside Shadow Labyrinth.|
T The Book of Fel Names|QID|10649|M|27.0,43.0|Z|1951; Nagrand|N|To Altruis the Sufferer. (location: wiki revision 1625134)|
T The Lexicon Demonica|QID|10666|M|78.0,39.0|Z|1952; Terokkar Forest|N|To David Wayne.|
T WANTED: Murmur's Whisper|QID|11375|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T WANTED: Malicious Instructors|QID|11376|M|75.5,37.2|Z|1955; Shattrath City|N|To Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
T Entry Into Karazhan|QID|9831|Z|260; Shadow Labyrinth|LVL|68|N|To Khadgar. No exact spot on the wiki. Khadgar wants you to enter the Shadow Labyrinth at Auchindoun and retrieve the First Key Fragment from an Arcane Container hidden there.|
T Into the Heart of the Labyrinth|QID|10095|M|50.4,45.4|Z|1955; Shattrath City|LVL|68|N|To Spymistress Mehlisah Highcrown.|
T The Soul Devices|QID|10091|M|50.4,45.4|Z|1955; Shattrath City|LVL|68|N|To Spymistress Mehlisah Highcrown.|
A Return to the Aldor|QID|10650|PRE|10649|M|27.0,43.0|Z|1951; Nagrand|N|From Altruis the Sufferer. (location: wiki revision 1625134)|
T Return to the Aldor|QID|10650|Z|1951; Nagrand|N|To Exarch Onaala. No exact spot on the wiki. Speak with Exarch Onaala at the Altar of Sha'tar in Shadowmoon Valley.|
A Return to the Scryers|QID|10691|PRE|10649|M|27.0,43.0|Z|1951; Nagrand|N|From Altruis the Sufferer. (location: wiki revision 1625134)|
T Return to the Scryers|QID|10691|M|55.8,58.2|Z|1948; Shadowmoon Valley|N|To Larissa Sunstrike.|
A The Second and Third Fragments|QID|9832|PRE|9831|M|54.7,44.3|Z|1955; Shattrath City|LVL|68|N|From Khadgar. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18166)|
C The Second and Third Fragments|QID|9832|QO|1|Z|263; The Steamvault|LVL|68|N|Second Key Fragment No coordinates on the wiki; the quest is in The Steamvault.|
C The Second and Third Fragments|QID|9832|QO|2|Z|269; The Arcatraz|LVL|68|N|Third Key Fragment No coordinates on the wiki; the quest is in The Arcatraz.|
T The Second and Third Fragments|QID|9832|M|54.7,44.3|Z|1955; Shattrath City|LVL|68|N|To Khadgar. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18166)|
]==] })
R({ id="dungeon:tbc:shattered-halls:Alliance", name="Shattered Halls (Alliance)", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1944, faction="Alliance", minlevel=69, maxlevel=77, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A The Cipher of Damnation - Grom'tor's Charge|QID|10522|M|44.6,23.7|Z|1948; Shadowmoon Valley|N|From Grom'tor, Son of Oronok. No exact spot on the wiki. Grom'tor, Son of Oronok is an orc quest giver located in the northern part of Coilskar Point in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21291)|
C The Cipher of Damnation - Grom'tor's Charge|QID|10522|QO|1|M|46.7,26.9|Z|1948; Shadowmoon Valley|N|First Fragment of the Cipher of Damnation. No exact spot on the wiki. Comes from Coilskar Chest. Coilskar Chests can be found in Coilskar Point and Coilskar Cistern of Shadowmoon Valley. (location: community quest database spawn of object 184716, drops item 30428)|
T The Cipher of Damnation - Grom'tor's Charge|QID|10522|M|44.6,23.7|Z|1948; Shadowmoon Valley|N|To Grom'tor, Son of Oronok. No exact spot on the wiki. Grom'tor, Son of Oronok is an orc quest giver located in the northern part of Coilskar Point in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21291)|
A The Cipher of Damnation - The First Fragment Recovered|QID|10523|PRE|10522|M|44.6,23.7|Z|1948; Shadowmoon Valley|N|From Grom'tor, Son of Oronok. No exact spot on the wiki. Grom'tor, Son of Oronok is an orc quest giver located in the northern part of Coilskar Point in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21291)|
T The Cipher of Damnation - The First Fragment Recovered|QID|10523|M|52.0,23.0|Z|1948; Shadowmoon Valley|N|To Oronok Torn-heart.|
A The Cipher of Damnation|QID|10588|PRE|10523;10541|M|52.0,23.0|Z|1948; Shadowmoon Valley|N|From Oronok Torn-heart.|
C The Cipher of Damnation|QID|10588|QO|1|T|Cyrukh the Firelord|U|30657|M|43.2,46.2|Z|1948; Shadowmoon Valley|N|Cyrukh the Firelord slain. No exact spot on the wiki. Cyrukh the Firelord is an elemental fury found in the Altar of Damnation in Shadowmoon Valley. (location: community quest database spawn of npc 21181)|
C The Cipher of Damnation|QID|10588|QO|2|M|43.2,46.2|Z|1948; Shadowmoon Valley|N|Suggested players: 5. No exact spot on the wiki. Use The Cipher of Damnation at The Altar of Damnation to summon Cyrukh the Firelord. (location: community quest database spawn of npc 21181)|
T The Cipher of Damnation|QID|10588|M|42.2,45.1|Z|1948; Shadowmoon Valley|N|To Earthmender Torlok. No exact spot on the wiki. Earthmender Torlock is an orc located at the Altar of Damnation in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21024)|
A The Tempest Key|QID|10883|PRE|10588|M|54.7,44.3|Z|1955; Shattrath City|N|From Khadgar. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18166)|
T The Tempest Key|QID|10883|M|54.0,44.8|Z|1955; Shattrath City|N|To A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
A Tear of the Earthmother|QID|10670|M|78.0,39.0|Z|1952; Terokkar Forest|N|From David Wayne.|
A Trial of the Naaru: Mercy|QID|10884|PRE|10883|M|54.0,44.8|Z|1955; Shattrath City|N|From A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
A WANTED: Bladefist's Seal|QID|11363|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A WANTED: Shattered Hand Centurions|QID|11364|M|75.5,37.2|Z|1955; Shattrath City|N|From Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
A Turning the Tide|QID|9492|M|56.6,66.6|Z|1944; Hellfire Peninsula|FACTION|Alliance|LVL|67|N|From Force Commander Danath Trollbane.|
A Pride of the Fel Horde|QID|9493|M|54.8,64.7|Z|1944; Hellfire Peninsula|FACTION|Alliance|LVL|66|N|From Field Commander Romus. (location: Blizzard map data for Honor Hold (shared map overlay); Field Commander Romus's own page has no point)|
A Fel Embers|QID|9494|M|54.0,66.0|Z|1944; Hellfire Peninsula|FACTION|Alliance|LVL|67|N|From Magus Zabraxis.|
A Imprisoned in the Citadel|QID|9524|Z|246; The Shattered Halls|FACTION|Alliance|LVL|70|N|From Randy Whizzlesprocket. No coordinates on the wiki; the quest is in The Shattered Halls.|
D Enter Shattered Halls|M|47.9,51.9|Z|1944; Hellfire Peninsula|N|The entrance to Shattered Halls (Hellfire Citadel, Hellfire Peninsula). (location: Blizzard Map table, where a ghost returns to the instance)|
C Tear of the Earthmother|QID|10670|QO|1|Z|246; The Shattered Halls|N|Tear of the Earthmother. Inside Shattered Halls.|
C Trial of the Naaru: Mercy|QID|10884|QO|1|Z|246; The Shattered Halls|N|Unused Axe of the Executioner. No exact spot on the wiki. This quest must be completed in Heroic dungeon difficulty.|
C WANTED: Bladefist's Seal|QID|11363|QO|1|M|47.2,53.0|Z|1944; Hellfire Peninsula|N|Bladefist's Seal (location: Blizzard map data for Hellfire Citadel (shared map overlay); Warchief Kargath Bladefist's own page has no point)|
C WANTED: Shattered Hand Centurions|QID|11364|QO|1|T|Shattered Hand Centurion|M|37.3,8.8|Z|246; The Shattered Halls|N|Shattered Hand Centurion slain (4). No exact spot on the wiki. You will find them within the Shattered Halls of Hellfire Citadel. (location: cmangos/tbc-db spawn of npc 17465)|
C Turning the Tide|QID|9492|QO|1|M|47.2,53.0|Z|1944; Hellfire Peninsula|FACTION|Alliance|LVL|67|N|Warchief Kargath's Fist (location: Blizzard map data for Hellfire Citadel (shared map overlay); Warchief Kargath Bladefist's own page has no point)|
C Pride of the Fel Horde|QID|9493|QO|1|T|Shattered Hand Legionnaire|M|41.8,77.2|Z|246; The Shattered Halls|FACTION|Alliance|LVL|66|N|Shattered Hand Legionnaire slain (8) No coordinates on the wiki; the quest is in The Shattered Halls. (location: cmangos/tbc-db spawn of npc 16700)|
C Pride of the Fel Horde|QID|9493|QO|2|T|Shattered Hand Centurion|M|37.3,8.8|Z|246; The Shattered Halls|FACTION|Alliance|LVL|66|N|Shattered Hand Centurion slain (4) No coordinates on the wiki; the quest is in The Shattered Halls. (location: cmangos/tbc-db spawn of npc 17465)|
C Pride of the Fel Horde|QID|9493|QO|3|T|Shattered Hand Champion|M|54.3,23.8|Z|246; The Shattered Halls|FACTION|Alliance|LVL|66|N|Shattered Hand Champion slain (4) No coordinates on the wiki; the quest is in The Shattered Halls. (location: cmangos/tbc-db spawn of npc 17671)|
C Fel Embers|QID|9494|QO|1|Z|246; The Shattered Halls|FACTION|Alliance|LVL|67|N|Fel Ember. Inside Shattered Halls.|
C Imprisoned in the Citadel|QID|9524|QO|1|Z|246; The Shattered Halls|FACTION|Alliance|LVL|70|N|Captain Alina Rescued. No exact spot on the wiki. Rescue Captain Alina inside Hellfire Citadel before she is executed.|
T Imprisoned in the Citadel|QID|9524|Z|246; The Shattered Halls|FACTION|Alliance|LVL|70|N|To Captain Alina. No exact spot on the wiki. Rescue Captain Alina inside Hellfire Citadel before she is executed.|
T Tear of the Earthmother|QID|10670|M|78.0,39.0|Z|1952; Terokkar Forest|N|To David Wayne.|
T Trial of the Naaru: Mercy|QID|10884|M|54.0,44.8|Z|1955; Shattrath City|N|To A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
T WANTED: Bladefist's Seal|QID|11363|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T WANTED: Shattered Hand Centurions|QID|11364|M|75.5,37.2|Z|1955; Shattrath City|N|To Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
T Turning the Tide|QID|9492|M|56.6,66.6|Z|1944; Hellfire Peninsula|FACTION|Alliance|LVL|67|N|To Force Commander Danath Trollbane.|
T Pride of the Fel Horde|QID|9493|M|54.8,64.7|Z|1944; Hellfire Peninsula|FACTION|Alliance|LVL|66|N|To Field Commander Romus. (location: Blizzard map data for Honor Hold (shared map overlay); Field Commander Romus's own page has no point)|
T Fel Embers|QID|9494|M|54.0,66.0|Z|1944; Hellfire Peninsula|FACTION|Alliance|LVL|67|N|To Magus Zabraxis.|
A Bane of the Illidari|QID|10676|PRE|10667;10670|M|78.0,39.0|Z|1952; Terokkar Forest|N|From David Wayne.|
C Bane of the Illidari|QID|10676|N|Wait for David Wayne for finish forging a sword for you.|
T Bane of the Illidari|QID|10676|M|78.0,39.0|Z|1952; Terokkar Forest|N|To David Wayne.|
]==] })
R({ id="dungeon:tbc:shattered-halls:Horde", name="Shattered Halls (Horde)", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1944, faction="Horde", minlevel=69, maxlevel=77, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A The Cipher of Damnation - Grom'tor's Charge|QID|10522|M|44.6,23.7|Z|1948; Shadowmoon Valley|N|From Grom'tor, Son of Oronok. No exact spot on the wiki. Grom'tor, Son of Oronok is an orc quest giver located in the northern part of Coilskar Point in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21291)|
C The Cipher of Damnation - Grom'tor's Charge|QID|10522|QO|1|M|46.7,26.9|Z|1948; Shadowmoon Valley|N|First Fragment of the Cipher of Damnation. No exact spot on the wiki. Comes from Coilskar Chest. Coilskar Chests can be found in Coilskar Point and Coilskar Cistern of Shadowmoon Valley. (location: community quest database spawn of object 184716, drops item 30428)|
T The Cipher of Damnation - Grom'tor's Charge|QID|10522|M|44.6,23.7|Z|1948; Shadowmoon Valley|N|To Grom'tor, Son of Oronok. No exact spot on the wiki. Grom'tor, Son of Oronok is an orc quest giver located in the northern part of Coilskar Point in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21291)|
A The Cipher of Damnation - The First Fragment Recovered|QID|10523|PRE|10522|M|44.6,23.7|Z|1948; Shadowmoon Valley|N|From Grom'tor, Son of Oronok. No exact spot on the wiki. Grom'tor, Son of Oronok is an orc quest giver located in the northern part of Coilskar Point in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21291)|
T The Cipher of Damnation - The First Fragment Recovered|QID|10523|M|52.0,23.0|Z|1948; Shadowmoon Valley|N|To Oronok Torn-heart.|
A The Cipher of Damnation|QID|10588|PRE|10523;10541|M|52.0,23.0|Z|1948; Shadowmoon Valley|N|From Oronok Torn-heart.|
C The Cipher of Damnation|QID|10588|QO|1|T|Cyrukh the Firelord|U|30657|M|43.2,46.2|Z|1948; Shadowmoon Valley|N|Cyrukh the Firelord slain. No exact spot on the wiki. Cyrukh the Firelord is an elemental fury found in the Altar of Damnation in Shadowmoon Valley. (location: community quest database spawn of npc 21181)|
C The Cipher of Damnation|QID|10588|QO|2|M|43.2,46.2|Z|1948; Shadowmoon Valley|N|Suggested players: 5. No exact spot on the wiki. Use The Cipher of Damnation at The Altar of Damnation to summon Cyrukh the Firelord. (location: community quest database spawn of npc 21181)|
T The Cipher of Damnation|QID|10588|M|42.2,45.1|Z|1948; Shadowmoon Valley|N|To Earthmender Torlok. No exact spot on the wiki. Earthmender Torlock is an orc located at the Altar of Damnation in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21024)|
A The Tempest Key|QID|10883|PRE|10588|M|54.7,44.3|Z|1955; Shattrath City|N|From Khadgar. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18166)|
T The Tempest Key|QID|10883|M|54.0,44.8|Z|1955; Shattrath City|N|To A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
A Tear of the Earthmother|QID|10670|M|78.0,39.0|Z|1952; Terokkar Forest|N|From David Wayne.|
A Trial of the Naaru: Mercy|QID|10884|PRE|10883|M|54.0,44.8|Z|1955; Shattrath City|N|From A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
A WANTED: Bladefist's Seal|QID|11363|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A WANTED: Shattered Hand Centurions|QID|11364|M|75.5,37.2|Z|1955; Shattrath City|N|From Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
A The Will of the Warchief|QID|9495|M|55.0,36.0|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|67|N|From Nazgrel.|
A Pride of the Fel Horde|QID|9496|M|55.1,36.2|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|66|N|From Shadow Hunter Ty'jin. (location: wiki revision 2814285)|
A Imprisoned in the Citadel|QID|9525|Z|246; The Shattered Halls|FACTION|Horde|LVL|70|N|From Drisella. No coordinates on the wiki; the quest is in The Shattered Halls.|
D Enter Shattered Halls|M|47.9,51.9|Z|1944; Hellfire Peninsula|N|The entrance to Shattered Halls (Hellfire Citadel, Hellfire Peninsula). (location: Blizzard Map table, where a ghost returns to the instance)|
C Tear of the Earthmother|QID|10670|QO|1|Z|246; The Shattered Halls|N|Tear of the Earthmother. Inside Shattered Halls.|
C Trial of the Naaru: Mercy|QID|10884|QO|1|Z|246; The Shattered Halls|N|Unused Axe of the Executioner. No exact spot on the wiki. This quest must be completed in Heroic dungeon difficulty.|
C WANTED: Bladefist's Seal|QID|11363|QO|1|M|47.2,53.0|Z|1944; Hellfire Peninsula|N|Bladefist's Seal (location: Blizzard map data for Hellfire Citadel (shared map overlay); Warchief Kargath Bladefist's own page has no point)|
C WANTED: Shattered Hand Centurions|QID|11364|QO|1|T|Shattered Hand Centurion|M|37.3,8.8|Z|246; The Shattered Halls|N|Shattered Hand Centurion slain (4). No exact spot on the wiki. You will find them within the Shattered Halls of Hellfire Citadel. (location: cmangos/tbc-db spawn of npc 17465)|
C The Will of the Warchief|QID|9495|QO|1|M|47.2,53.0|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|67|N|Warchief Kargath's Fist (location: Blizzard map data for Hellfire Citadel (shared map overlay); Warchief Kargath Bladefist's own page has no point)|
C Pride of the Fel Horde|QID|9496|QO|1|T|Shattered Hand Legionnaire|M|41.8,77.2|Z|246; The Shattered Halls|FACTION|Horde|LVL|66|N|Shattered Hand Legionnaire slain (8) No coordinates on the wiki; the quest is in The Shattered Halls. (location: cmangos/tbc-db spawn of npc 16700)|
C Pride of the Fel Horde|QID|9496|QO|2|T|Shattered Hand Centurion|M|37.3,8.8|Z|246; The Shattered Halls|FACTION|Horde|LVL|66|N|Shattered Hand Centurion slain (4) No coordinates on the wiki; the quest is in The Shattered Halls. (location: cmangos/tbc-db spawn of npc 17465)|
C Pride of the Fel Horde|QID|9496|QO|3|T|Shattered Hand Champion|M|54.3,23.8|Z|246; The Shattered Halls|FACTION|Horde|LVL|66|N|Shattered Hand Champion slain (4) No coordinates on the wiki; the quest is in The Shattered Halls. (location: cmangos/tbc-db spawn of npc 17671)|
C Imprisoned in the Citadel|QID|9525|QO|1|Z|246; The Shattered Halls|FACTION|Horde|LVL|70|N|Captain Boneshatter Rescued. No exact spot on the wiki. Rescue Captain Boneshatter inside Hellfire Citadel before he is executed.|
T Imprisoned in the Citadel|QID|9525|Z|246; The Shattered Halls|FACTION|Horde|LVL|70|N|To Captain Boneshatter. No exact spot on the wiki. Rescue Captain Boneshatter inside Hellfire Citadel before he is executed.|
T Tear of the Earthmother|QID|10670|M|78.0,39.0|Z|1952; Terokkar Forest|N|To David Wayne.|
T Trial of the Naaru: Mercy|QID|10884|M|54.0,44.8|Z|1955; Shattrath City|N|To A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
T WANTED: Bladefist's Seal|QID|11363|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T WANTED: Shattered Hand Centurions|QID|11364|M|75.5,37.2|Z|1955; Shattrath City|N|To Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
T The Will of the Warchief|QID|9495|M|55.0,36.0|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|67|N|To Nazgrel.|
T Pride of the Fel Horde|QID|9496|M|55.1,36.2|Z|1944; Hellfire Peninsula|FACTION|Horde|LVL|66|N|To Shadow Hunter Ty'jin. (location: wiki revision 2814285)|
A Bane of the Illidari|QID|10676|PRE|10667;10670|M|78.0,39.0|Z|1952; Terokkar Forest|N|From David Wayne.|
C Bane of the Illidari|QID|10676|N|Wait for David Wayne for finish forging a sword for you.|
T Bane of the Illidari|QID|10676|M|78.0,39.0|Z|1952; Terokkar Forest|N|To David Wayne.|
]==] })
R({ id="dungeon:tbc:steamvault", name="Steam Vaults", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1946, minlevel=69, maxlevel=77, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A The Cipher of Damnation - Grom'tor's Charge|QID|10522|M|44.6,23.7|Z|1948; Shadowmoon Valley|N|From Grom'tor, Son of Oronok. No exact spot on the wiki. Grom'tor, Son of Oronok is an orc quest giver located in the northern part of Coilskar Point in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21291)|
C The Cipher of Damnation - Grom'tor's Charge|QID|10522|QO|1|M|46.7,26.9|Z|1948; Shadowmoon Valley|N|First Fragment of the Cipher of Damnation. No exact spot on the wiki. Comes from Coilskar Chest. Coilskar Chests can be found in Coilskar Point and Coilskar Cistern of Shadowmoon Valley. (location: community quest database spawn of object 184716, drops item 30428)|
T The Cipher of Damnation - Grom'tor's Charge|QID|10522|M|44.6,23.7|Z|1948; Shadowmoon Valley|N|To Grom'tor, Son of Oronok. No exact spot on the wiki. Grom'tor, Son of Oronok is an orc quest giver located in the northern part of Coilskar Point in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21291)|
A The Cipher of Damnation - The First Fragment Recovered|QID|10523|PRE|10522|M|44.6,23.7|Z|1948; Shadowmoon Valley|N|From Grom'tor, Son of Oronok. No exact spot on the wiki. Grom'tor, Son of Oronok is an orc quest giver located in the northern part of Coilskar Point in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21291)|
T The Cipher of Damnation - The First Fragment Recovered|QID|10523|M|52.0,23.0|Z|1948; Shadowmoon Valley|N|To Oronok Torn-heart.|
A The Cipher of Damnation|QID|10588|PRE|10523;10541|M|52.0,23.0|Z|1948; Shadowmoon Valley|N|From Oronok Torn-heart.|
C The Cipher of Damnation|QID|10588|QO|1|T|Cyrukh the Firelord|U|30657|M|43.2,46.2|Z|1948; Shadowmoon Valley|N|Cyrukh the Firelord slain. No exact spot on the wiki. Cyrukh the Firelord is an elemental fury found in the Altar of Damnation in Shadowmoon Valley. (location: community quest database spawn of npc 21181)|
C The Cipher of Damnation|QID|10588|QO|2|M|43.2,46.2|Z|1948; Shadowmoon Valley|N|Suggested players: 5. No exact spot on the wiki. Use The Cipher of Damnation at The Altar of Damnation to summon Cyrukh the Firelord. (location: community quest database spawn of npc 21181)|
T The Cipher of Damnation|QID|10588|M|42.2,45.1|Z|1948; Shadowmoon Valley|N|To Earthmender Torlok. No exact spot on the wiki. Earthmender Torlock is an orc located at the Altar of Damnation in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21024)|
A The Tempest Key|QID|10883|PRE|10588|M|54.7,44.3|Z|1955; Shattrath City|N|From Khadgar. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18166)|
T The Tempest Key|QID|10883|M|54.0,44.8|Z|1955; Shattrath City|N|To A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
A Archmage Alturus|QID|11216|M|75.3,33.5|Z|1955; Shattrath City|LVL|68|N|From Apprentice Tasserel. No exact spot on the wiki. Apprentice Tasserel is a human quest giver located in the World's End Tavern of Shattrath City's Lower City. (location: cmangos/tbc-db spawn of npc 23948)|
T Archmage Alturus|QID|11216|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A Arcane Disturbances|QID|9824|PRE|11216|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
C Arcane Disturbances|QID|9824|QO|1|Z|350; Karazhan|LVL|68|N|Underground Well Reading: 0/1. No exact spot on the wiki. Use the Violet Scrying Crystal near underground sources of water in the Master's Cellar and return to Archmage Alturus outside of Karazhan.|
C Arcane Disturbances|QID|9824|QO|2|Z|350; Karazhan|LVL|68|N|Underground Pond Reading: 0/1. No exact spot on the wiki. Use the Violet Scrying Crystal near underground sources of water in the Master's Cellar and return to Archmage Alturus outside of Karazhan.|
C Arcane Disturbances|QID|9824|QO|3|Z|350; Karazhan|LVL|68|N|Violet Scrying Crystal: 0/1. No exact spot on the wiki. Use the Violet Scrying Crystal near underground sources of water in the Master's Cellar and return to Archmage Alturus outside of Karazhan.|
T Arcane Disturbances|QID|9824|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A The Contact from Dalaran|QID|9826|PRE|9824;9825|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
T The Contact from Dalaran|QID|9826|M|15.7,54.5|Z|1416; Alterac Mountains|LVL|68|N|To Archmage Cedric. (location: wiki revision 2462054)|
A Khadgar|QID|9829|PRE|9826|M|15.7,54.5|Z|1416; Alterac Mountains|LVL|68|N|From Archmage Cedric. (location: wiki revision 2462054)|
T Khadgar|QID|9829|M|54.7,44.3|Z|1955; Shattrath City|LVL|68|N|To Khadgar. No exact spot on the wiki. Deliver Alturus's Report to Khadgar in Shattrath City in Terokkar Forest. (location: cmangos/tbc-db spawn of npc 18166)|
A Entry Into Karazhan|QID|9831|PRE|9829|Z|260; Shadow Labyrinth|LVL|68|N|From Khadgar. No coordinates on the wiki; the quest is in Shadow Labyrinth.|
C Entry Into Karazhan|QID|9831|QO|1|Z|260; Shadow Labyrinth|LVL|68|N|First Key Fragment. No exact spot on the wiki. Comes from Grandmaster Vorpil. The wiki lists Grandmaster Vorpil at Shadow Labyrinth, Auchindoun.|
T Entry Into Karazhan|QID|9831|Z|260; Shadow Labyrinth|LVL|68|N|To Khadgar. No exact spot on the wiki. Khadgar wants you to enter the Shadow Labyrinth at Auchindoun and retrieve the First Key Fragment from an Arcane Container hidden there.|
A Trial of the Naaru: Strength|QID|10885|PRE|10883|M|54.0,44.8|Z|1955; Shattrath City|N|From A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
A WANTED: The Warlord's Treatise|QID|11370|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A WANTED: Coilfang Myrmidons|QID|11371|M|75.5,37.2|Z|1955; Shattrath City|N|From Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
A The Warlord's Hideout|QID|9763|M|50.3,40.8|Z|1946; Zangarmarsh|LVL|67|N|From Watcher Jhang. (location: Blizzard map data for Coilfang Reservoir; Watcher Jhang's own page has no point)|
A Orders from Lady Vashj|QID|9764|U|24367|Z|263; The Steamvault|LVL|67|N|Starts from the item Orders from Lady Vashj. (zone only: the wiki's Orders from Lady Vashj page names where it drops, with no point)|
A The Second and Third Fragments|QID|9832|PRE|9831|M|54.7,44.3|Z|1955; Shattrath City|LVL|68|N|From Khadgar. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18166)|
C Trial of the Naaru: Strength|QID|10885|QO|2|Z|260; Shadow Labyrinth|N|Murmur's Essence. No exact spot on the wiki. Slay the extra-planar being known as Murmur, in the Shadow Labyrinth of Auchindoun, and bring me his essence.|
C The Second and Third Fragments|QID|9832|QO|2|Z|269; The Arcatraz|LVL|68|N|Third Key Fragment No coordinates on the wiki; the quest is in The Arcatraz.|
D Enter Steam Vaults|M|50.9,34.9|Z|1946; Zangarmarsh|N|The entrance to Steam Vaults (Coilfang Reservoir, Zangarmarsh). (location: Blizzard Map table, where a ghost returns to the instance)|
C Trial of the Naaru: Strength|QID|10885|QO|1|Z|263; The Steamvault|N|Kalithresh's Trident. No exact spot on the wiki. This quest must be completed in Heroic dungeon difficulty.|
C WANTED: The Warlord's Treatise|QID|11370|QO|1|Z|263; The Steamvault|N|The Warlord's Treatise. Inside Steam Vaults.|
C WANTED: Coilfang Myrmidons|QID|11371|QO|1|T|Coilfang Myrmidon|M|60.7,43.8|Z|263; The Steamvault|N|Coilfang Myrmidon slain (14) No coordinates on the wiki; the quest is in The Steamvault. (location: cmangos/tbc-db spawn of npc 17800)|
C The Warlord's Hideout|QID|9763|QO|1|T|Warlord Kalithresh|M|81.2,43.5|Z|263; The Steamvault|LVL|67|N|Warlord Kalithresh slain. No exact spot on the wiki. Watcher Jhang wants you to find and slay Warlord Kalithresh inside Coilfang Reservoir. (location: cmangos/tbc-db spawn of npc 17798)|
C The Second and Third Fragments|QID|9832|QO|1|Z|263; The Steamvault|LVL|68|N|Second Key Fragment. Inside Steam Vaults.|
T Trial of the Naaru: Strength|QID|10885|M|54.0,44.8|Z|1955; Shattrath City|N|To A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
T WANTED: The Warlord's Treatise|QID|11370|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T WANTED: Coilfang Myrmidons|QID|11371|M|75.5,37.2|Z|1955; Shattrath City|N|To Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
T The Warlord's Hideout|QID|9763|M|50.3,40.8|Z|1946; Zangarmarsh|LVL|67|N|To Watcher Jhang. (location: Blizzard map data for Coilfang Reservoir; Watcher Jhang's own page has no point)|
T Orders from Lady Vashj|QID|9764|M|78.0,62.0|Z|1946; Zangarmarsh|LVL|67|N|To Ysiel Windsinger.|
T The Second and Third Fragments|QID|9832|M|54.7,44.3|Z|1955; Shattrath City|LVL|68|N|To Khadgar. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18166)|
A Preparing for War|QID|9765|PRE|9764|M|78.0,62.0|Z|1946; Zangarmarsh|LVL|67|N|From Ysiel Windsinger.|
D Enter Steam Vaults again|M|50.9,34.9|Z|1946; Zangarmarsh|N|The entrance to Steam Vaults (Coilfang Reservoir, Zangarmarsh). (location: Blizzard Map table, where a ghost returns to the instance)|
C Preparing for War|QID|9765|QO|1|Z|263; The Steamvault|LVL|67|N|Coilfang Armaments. No exact spot on the wiki. Obtain Coilfang Armaments from naga at Coilfang Reservoir and return them to Ysiel Windsinger at the Cenarion Refuge in Zangarmarsh.|
T Preparing for War|QID|9765|M|78.0,62.0|Z|1946; Zangarmarsh|LVL|67|N|To Ysiel Windsinger.|
A The Master's Touch|QID|9836|PRE|9832|Z|273; The Black Morass|LVL|68|N|From Khadgar. No coordinates on the wiki; the quest is in The Black Morass.|
C The Master's Touch|QID|9836|QO|1|U|24489|Z|273; The Black Morass|LVL|68|N|Master's Touch No coordinates on the wiki; the quest is in The Black Morass.|
T The Master's Touch|QID|9836|M|48.8,72.6|Z|273; The Black Morass|LVL|68|N|To Medivh.|
]==] })
R({ id="dungeon:tbc:arcatraz", name="The Arcatraz", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1953, minlevel=69, maxlevel=77, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Assisting the Consortium|QID|10263|M|32.0,64.0|Z|1953; Netherstorm|N|From Anchorite Karja.|
T Assisting the Consortium|QID|10263|M|32.0,64.0|Z|1953; Netherstorm|N|To Nether-Stalker Khay'ji.|
A Consortium Crystal Collection|QID|10265|PRE|10263;10264|M|32.0,64.0|Z|1953; Netherstorm|N|From Nether-Stalker Khay'ji.|
C Consortium Crystal Collection|QID|10265|QO|1|M|47.0,72.0|Z|1953; Netherstorm|N|Arklon Crystal Artifact|
T Consortium Crystal Collection|QID|10265|M|32.0,64.0|Z|1953; Netherstorm|N|To Nether-Stalker Khay'ji.|
A A Heap of Ethereals|QID|10262|PRE|10265|M|32.0,64.0|Z|1953; Netherstorm|N|From Nether-Stalker Khay'ji.|
C A Heap of Ethereals|QID|10262|QO|1|L|29209 10|M|29.2,78.6|Z|1953; Netherstorm|N|Zaxxis Insignia (10)|
T A Heap of Ethereals|QID|10262|M|32.0,64.0|Z|1953; Netherstorm|N|To Nether-Stalker Khay'ji.|
A Warp-Raider Nesaad|QID|10205|PRE|10262|M|32.0,64.0|Z|1953; Netherstorm|N|From Nether-Stalker Khay'ji.|
C Warp-Raider Nesaad|QID|10205|QO|1|T|Warp-Raider Nesaad|M|25.5,81.4|Z|1953; Netherstorm|N|Warp-Raider Nesaad slain|
T Warp-Raider Nesaad|QID|10205|M|32.0,64.0|Z|1953; Netherstorm|N|To Nether-Stalker Khay'ji.|
A Request for Assistance|QID|10266|PRE|10205|M|32.0,64.0|Z|1953; Netherstorm|N|From Nether-Stalker Khay'ji.|
T Request for Assistance|QID|10266|M|47.0,57.0|Z|1953; Netherstorm|N|To Gahruj.|
A Rightful Repossession|QID|10267|PRE|10266|M|47.0,57.0|Z|1953; Netherstorm|N|From Gahruj.|
C Rightful Repossession|QID|10267|QO|1|L|28913 10|M|58.9,65.8|Z|1953; Netherstorm|N|Box of Surveying Equipment (10). No exact spot on the wiki. The Box of Surveying Equipment can be found in and around Manaforge Duro in Netherstorm. (location: community quest database spawn of object 184031, drops item 28913)|
T Rightful Repossession|QID|10267|M|47.0,57.0|Z|1953; Netherstorm|N|To Gahruj.|
A An Audience with the Prince|QID|10268|PRE|10267|M|47.0,57.0|Z|1953; Netherstorm|N|From Gahruj.|
T An Audience with the Prince|QID|10268|M|46.0,36.0|Z|1953; Netherstorm|N|To Image of Nexus-Prince Haramad.|
A Triangulation Point One|QID|10269|PRE|10268|M|46.0,36.0|Z|1953; Netherstorm|N|From Image of Nexus-Prince Haramad.|
C Triangulation Point One|QID|10269|QO|1|U|29018|M|66.7,33.9|Z|1953; Netherstorm|N|First triangulation point discovered No coordinates on the wiki; the quest is in Netherstorm. (location: community quest database spawn of quest area 10269)|
T Triangulation Point One|QID|10269|M|58.0,31.0|Z|1953; Netherstorm|N|To Dealer Hazzin.|
A Triangulation Point Two|QID|10275|PRE|10269|M|58.0,31.0|Z|1953; Netherstorm|N|From Dealer Hazzin.|
C Triangulation Point Two|QID|10275|QO|1|U|29018|M|28.9,41.2|Z|1953; Netherstorm|N|Second triangulation point discovered No coordinates on the wiki; the quest is in Netherstorm. (location: community quest database spawn of quest area 10275)|
T Triangulation Point Two|QID|10275|M|35.0,38.0|Z|1953; Netherstorm|N|To Wind Trader Tuluman.|
A Full Triangle|QID|10276|PRE|10275|M|35.0,38.0|Z|1953; Netherstorm|N|From Wind Trader Tuluman.|
C Full Triangle|QID|10276|QO|1|M|53.5,21.5|Z|1953; Netherstorm|N|Ata'mal Crystal No coordinates on the wiki; the quest is in Netherstorm. (location: community quest database spawn of npc 20138, drops item 29026)|
C Full Triangle|QID|10276|QO|2|M|53.5,21.5|Z|1953; Netherstorm|N|Suggested players: [2] No coordinates on the wiki; the quest is in Netherstorm. (location: community quest database spawn of npc 20138, drops item 29026)|
T Full Triangle|QID|10276|M|46.0,36.0|Z|1953; Netherstorm|N|To Image of Nexus-Prince Haramad.|
A Special Delivery to Shattrath City|QID|10280|PRE|10276|M|46.0,36.0|Z|1953; Netherstorm|N|From Image of Nexus-Prince Haramad.|
T Special Delivery to Shattrath City|QID|10280|M|54.0,44.8|Z|1955; Shattrath City|N|To A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
A Tablets of Baa'ri|QID|10568|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|From Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
C Tablets of Baa'ri|QID|10568|QO|1|L|30596 12|M|58.7,37.8|Z|1948; Shadowmoon Valley|N|Baa'ri Tablet Fragment (12). No exact spot on the wiki. Anchorite Ceyla at the Altar of Sha'tar wants you to collect 12 Baa'ri Tablets from the ground and from Ashtongue Workers at the Ruins of Baa'ri. (location: community quest database spawn of npc 21455, drops item 30596)|
T Tablets of Baa'ri|QID|10568|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|To Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
A Oronu the Elder|QID|10571|PRE|10568|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|From Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
C Oronu the Elder|QID|10571|QO|1|M|56.0,31.9|Z|1948; Shadowmoon Valley|N|Orders From Akama|
T Oronu the Elder|QID|10571|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|To Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
A The Ashtongue Corruptors|QID|10574|PRE|10571|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|From Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
C The Ashtongue Corruptors|QID|10574|QO|1|M|51.2,52.8|Z|1948; Shadowmoon Valley|N|1 x Eykenen's Medallion Fragment. No exact spot on the wiki. Comes from Eykenen. Eykenen is a Broken located at the Fel Pits in Shadowmoon Valley. (location: community quest database spawn of npc 21709, drops item 30692)|
C The Ashtongue Corruptors|QID|10574|QO|2|M|58.5,71.3|Z|1948; Shadowmoon Valley|N|1 x Haalum's Medallion Fragment (location: Blizzard map data for Netherwing Pass; Haalum's own page has no point)|
C The Ashtongue Corruptors|QID|10574|QO|3|M|49.9,23.0|Z|1948; Shadowmoon Valley|N|1 x Lakaan's Medallion Fragment. No exact spot on the wiki. Comes from Lakaan. Lakaan is a Broken located just east of Coilskar Point in Shadowmoon Valley. (location: community quest database spawn of npc 21416, drops item 30693)|
C The Ashtongue Corruptors|QID|10574|QO|4|M|48.3,39.6|Z|1948; Shadowmoon Valley|N|1 x Uylaru's Medallion Fragment. No exact spot on the wiki. Comes from Uylaru. Uylaru is a Broken located at the Fel Pits in Shadowmoon Valley. (location: community quest database spawn of npc 21710, drops item 30694)|
T The Ashtongue Corruptors|QID|10574|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|To Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
A The Warden's Cage|QID|10575|PRE|10574|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|From Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
C The Warden's Cage|QID|10575|N|Anchorite Ceyla wants you to enter the Warden's Cage, south of the Ruins of Baa'ri and interrogate Sanoru on Akama's whereabouts. Completing quests for the Aldor will cause your Sc|
T The Warden's Cage|QID|10575|M|57.3,50.2|Z|1948; Shadowmoon Valley|N|To Sanoru. (location: Blizzard map data for Warden's Cage; Sanoru's own page has no point)|
A Proof of Allegiance|QID|10622|PRE|10575;10686|M|57.3,50.2|Z|1948; Shadowmoon Valley|N|From Sanoru. (location: Blizzard map data for Warden's Cage; Sanoru's own page has no point)|
C Proof of Allegiance|QID|10622|M|58.0,49.1|Z|1948; Shadowmoon Valley|N|Slay Zandras at the Warden's Cage in Shadowmoon Valley and return to Sanoru. (location: cmangos/tbc-db spawn of npc 21827)|
T Proof of Allegiance|QID|10622|M|57.3,50.2|Z|1948; Shadowmoon Valley|N|To Sanoru. (location: Blizzard map data for Warden's Cage; Sanoru's own page has no point)|
A Akama|QID|10628|PRE|10622|M|57.3,50.2|Z|1948; Shadowmoon Valley|N|From Sanoru. (location: Blizzard map data for Warden's Cage; Sanoru's own page has no point)|
T Akama|QID|10628|M|58.1,48.2|Z|1948; Shadowmoon Valley|N|To Akama. No exact spot on the wiki. Speak to Akama inside the hidden chamber in the Warden's Cage. (location: cmangos/tbc-db spawn of npc 21700)|
A How to Break Into the Arcatraz|QID|10704|PRE|10280|M|54.0,44.8|Z|1955; Shattrath City|N|From A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
C How to Break Into the Arcatraz|QID|10704|QO|1|Z|334; Tempest Keep|N|Top Shard of the Arcatraz Key. No exact spot on the wiki. Comes from Warp Splinter. The wiki lists Warp Splinter at Botanica.|
C How to Break Into the Arcatraz|QID|10704|QO|2|Z|334; Tempest Keep|N|Bottom Shard of the Arcatraz Key. No exact spot on the wiki. Comes from Pathaleon the Calculator. The wiki lists Pathaleon the Calculator at Mechanar.|
T How to Break Into the Arcatraz|QID|10704|M|54.0,44.8|Z|1955; Shattrath City|N|To A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
A Seer Udalo|QID|10705|PRE|10628|M|58.0,48.2|Z|1948; Shadowmoon Valley|N|From Akama.|
A WANTED: The Scroll of Skyriss|QID|11388|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A WANTED: Arcatraz Sentinels|QID|11389|M|75.5,37.2|Z|1955; Shattrath City|N|From Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
A Harbinger of Doom|QID|10882|PRE|10704|M|54.0,44.8|Z|1955; Shattrath City|LVL|70|N|From A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
D Enter The Arcatraz|Z|1953; Netherstorm|N|No exact spot for the entrance on the wiki. The wiki lists it at Tempest Keep, Netherstorm.|
T Seer Udalo|QID|10705|Z|269; The Arcatraz|N|To Udalo. No exact spot on the wiki. Find Seer Udalo inside the Arcatraz in Tempest Keep.|
C WANTED: The Scroll of Skyriss|QID|11388|QO|1|Z|269; The Arcatraz|N|The Scroll of Skyriss. No exact spot on the wiki. Comes from Harbinger Skyriss. The wiki lists Harbinger Skyriss at Arcatraz, Tempest Keep.|
C WANTED: Arcatraz Sentinels|QID|11389|QO|1|T|Arcatraz Sentinel|M|22.1,28.4|Z|269; The Arcatraz|N|Arcatraz Sentinel slain (5) No coordinates on the wiki; the quest is in The Arcatraz. (location: cmangos/tbc-db spawn of npc 20869)|
C Harbinger of Doom|QID|10882|QO|1|T|Harbinger Skyriss|Z|269; The Arcatraz|LVL|70|N|Harbinger Skyriss slain. No exact spot on the wiki. The wiki lists Harbinger Skyriss at Arcatraz, Tempest Keep.|
T WANTED: The Scroll of Skyriss|QID|11388|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T WANTED: Arcatraz Sentinels|QID|11389|M|75.5,37.2|Z|1955; Shattrath City|N|To Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
T Harbinger of Doom|QID|10882|M|54.0,44.8|Z|1955; Shattrath City|LVL|70|N|To A'dal. No exact spot on the wiki. Return to A'dal at the Terrace of Light in Shattrath City after you have done so. (location: cmangos/tbc-db spawn of npc 18481)|
A A Mysterious Portent|QID|10706|PRE|10705|Z|1948; Shadowmoon Valley|N|From Udalo. No coordinates on the wiki; the quest is in Shadowmoon Valley.|
T A Mysterious Portent|QID|10706|M|58.1,48.2|Z|1948; Shadowmoon Valley|N|To Akama. No exact spot on the wiki. Return to Akama at the Warden's Cage in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21700)|
]==] })
R({ id="dungeon:tbc:botanica", name="The Botanica", type="Dungeons", folder="Burning Crusade Dungeons", folderOrder=2, instance="Dungeon", zone=1953, minlevel=69, maxlevel=77, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Finding the Keymaster|QID|10256|M|58.3,86.4|Z|1953; Netherstorm|N|From Archmage Vargoth. No coordinates on the wiki; the quest is in Netherstorm. (location: cmangos/tbc-db spawn of npc 19481)|
T Finding the Keymaster|QID|10256|M|58.3,86.4|Z|1953; Netherstorm|N|To Archmage Vargoth. No coordinates on the wiki; the quest is in Netherstorm. (location: cmangos/tbc-db spawn of npc 19481)|
A Master of Potions|QID|10905|M|54.8,64.7|Z|1944; Hellfire Peninsula|LVL|68|N|From Alchemist Gribble. (location: Blizzard map data for Honor Hold (shared map overlay); Alchemist Gribble's own page has no point)|
T Master of Potions|QID|10905|M|81.1,63.4|Z|1946; Zangarmarsh|LVL|68|N|To Lauranna Thar'well. (location: Blizzard map data for Cenarion Refuge; Lauranna Thar'well's own page has no point)|
A Capturing the Keystone|QID|10257|PRE|10256|M|58.3,86.4|Z|1953; Netherstorm|N|From Archmage Vargoth. No coordinates on the wiki; the quest is in Netherstorm. (location: cmangos/tbc-db spawn of npc 19481)|
A WANTED: A Warp Splinter Clipping|QID|11384|M|75.1,36.6|Z|1955; Shattrath City|N|From Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
A WANTED: Sunseeker Channelers|QID|11385|M|75.5,37.2|Z|1955; Shattrath City|N|From Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
A Master of Potions|QID|10897|PRE|10905|M|81.1,63.4|Z|1946; Zangarmarsh|LVL|68|N|From Lauranna Thar'well. (location: Blizzard map data for Cenarion Refuge; Lauranna Thar'well's own page has no point)|
C Master of Potions|QID|10897|QO|2|L|22829 5|M|44.0,35.0;42.6,33.6|Z|1953; Netherstorm|LVL|68|N|Super Healing Potion (5)|
C Master of Potions|QID|10897|QO|3|L|22832 5|M|44.0,35.0;42.6,33.6|Z|1953; Netherstorm|LVL|68|N|Super Mana Potion (5)|
C Master of Potions|QID|10897|QO|4|L|22836 5|M|42.6,72.8|Z|1953; Netherstorm|LVL|68|N|Major Dreamless Sleep Potion (5) No coordinates on the wiki; the quest is in Netherstorm. (location: community quest database spawn of object 181802, drops item 22829)|
D Enter The Botanica|Z|1953; Netherstorm|N|No exact spot for the entrance on the wiki. The wiki lists it at Tempest Keep, Netherstorm.|
C Capturing the Keystone|QID|10257|QO|1|Z|266; The Botanica|N|The Keystone. No exact spot on the wiki. In order to break this curse once and for all, you must enter Tempest Keep and claim the keystone.|
C WANTED: A Warp Splinter Clipping|QID|11384|QO|1|Z|266; The Botanica|N|Warp Splinter Clipping. No exact spot on the wiki. The giant tree has been confused or corrupted, I'm not certain, but you'll find it inside of the Botanica at Tempest Keep.|
C WANTED: Sunseeker Channelers|QID|11385|QO|1|T|Sunseeker Channeler|M|19.1,50.0|Z|266; The Botanica|N|Sunseeker Channeler slain (6). No exact spot on the wiki. They are to be found within the Botanica at Tempest Keep. (location: cmangos/tbc-db spawn of npc 19505)|
C Master of Potions|QID|10897|QO|1|Z|266; The Botanica|LVL|68|N|Botanist's Field Guide. Inside The Botanica.|
T Capturing the Keystone|QID|10257|M|58.3,86.4|Z|1953; Netherstorm|N|To Archmage Vargoth. No exact spot on the wiki. Bring it to Archmage Vargoth at The Violet Tower. (location: cmangos/tbc-db spawn of npc 19481)|
T WANTED: A Warp Splinter Clipping|QID|11384|M|75.1,36.6|Z|1955; Shattrath City|N|To Wind Trader Zhareem. No exact spot on the wiki. Wind Trader Zhareem is an ethereal quest giver located in the Lower City of Shattrath. (location: cmangos/tbc-db spawn of npc 24369)|
T WANTED: Sunseeker Channelers|QID|11385|M|75.5,37.2|Z|1955; Shattrath City|N|To Nether-Stalker Mah'duun. No exact spot on the wiki. Nether-Stalker Mah'duun is an ethereal quest giver located in the eastern part of the Lower City of Shattrath, near the inn. (location: cmangos/tbc-db spawn of npc 24370)|
T Master of Potions|QID|10897|M|81.1,63.4|Z|1946; Zangarmarsh|LVL|68|N|To Lauranna Thar'well. (location: Blizzard map data for Cenarion Refuge; Lauranna Thar'well's own page has no point)|
]==] })
R({ id="dungeon:tbc:black-temple", name="Black Temple", type="Dungeons", folder="Burning Crusade Raids", folderOrder=3, instance="Raid", zone=1948, minlevel=70, maxlevel=77, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Tablets of Baa'ri|QID|10568|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|From Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
C Tablets of Baa'ri|QID|10568|QO|1|L|30596 12|M|58.7,37.8|Z|1948; Shadowmoon Valley|N|Baa'ri Tablet Fragment (12). No exact spot on the wiki. Anchorite Ceyla at the Altar of Sha'tar wants you to collect 12 Baa'ri Tablets from the ground and from Ashtongue Workers at the Ruins of Baa'ri. (location: community quest database spawn of npc 21455, drops item 30596)|
T Tablets of Baa'ri|QID|10568|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|To Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
A Oronu the Elder|QID|10571|PRE|10568|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|From Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
C Oronu the Elder|QID|10571|QO|1|M|56.0,31.9|Z|1948; Shadowmoon Valley|N|Orders From Akama|
T Oronu the Elder|QID|10571|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|To Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
A The Ashtongue Corruptors|QID|10574|PRE|10571|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|From Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
C The Ashtongue Corruptors|QID|10574|QO|1|M|51.2,52.8|Z|1948; Shadowmoon Valley|N|1 x Eykenen's Medallion Fragment. No exact spot on the wiki. Comes from Eykenen. Eykenen is a Broken located at the Fel Pits in Shadowmoon Valley. (location: community quest database spawn of npc 21709, drops item 30692)|
C The Ashtongue Corruptors|QID|10574|QO|2|M|58.5,71.3|Z|1948; Shadowmoon Valley|N|1 x Haalum's Medallion Fragment (location: Blizzard map data for Netherwing Pass; Haalum's own page has no point)|
C The Ashtongue Corruptors|QID|10574|QO|3|M|49.9,23.0|Z|1948; Shadowmoon Valley|N|1 x Lakaan's Medallion Fragment. No exact spot on the wiki. Comes from Lakaan. Lakaan is a Broken located just east of Coilskar Point in Shadowmoon Valley. (location: community quest database spawn of npc 21416, drops item 30693)|
C The Ashtongue Corruptors|QID|10574|QO|4|M|48.3,39.6|Z|1948; Shadowmoon Valley|N|1 x Uylaru's Medallion Fragment. No exact spot on the wiki. Comes from Uylaru. Uylaru is a Broken located at the Fel Pits in Shadowmoon Valley. (location: community quest database spawn of npc 21710, drops item 30694)|
T The Ashtongue Corruptors|QID|10574|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|To Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
A The Warden's Cage|QID|10575|PRE|10574|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|From Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
C The Warden's Cage|QID|10575|N|Anchorite Ceyla wants you to enter the Warden's Cage, south of the Ruins of Baa'ri and interrogate Sanoru on Akama's whereabouts. Completing quests for the Aldor will cause your Sc|
T The Warden's Cage|QID|10575|M|57.3,50.2|Z|1948; Shadowmoon Valley|N|To Sanoru. (location: Blizzard map data for Warden's Cage; Sanoru's own page has no point)|
A Proof of Allegiance|QID|10622|PRE|10575;10686|M|57.3,50.2|Z|1948; Shadowmoon Valley|N|From Sanoru. (location: Blizzard map data for Warden's Cage; Sanoru's own page has no point)|
C Proof of Allegiance|QID|10622|M|58.0,49.1|Z|1948; Shadowmoon Valley|N|Slay Zandras at the Warden's Cage in Shadowmoon Valley and return to Sanoru. (location: cmangos/tbc-db spawn of npc 21827)|
T Proof of Allegiance|QID|10622|M|57.3,50.2|Z|1948; Shadowmoon Valley|N|To Sanoru. (location: Blizzard map data for Warden's Cage; Sanoru's own page has no point)|
A Akama|QID|10628|PRE|10622|M|57.3,50.2|Z|1948; Shadowmoon Valley|N|From Sanoru. (location: Blizzard map data for Warden's Cage; Sanoru's own page has no point)|
T Akama|QID|10628|M|58.1,48.2|Z|1948; Shadowmoon Valley|N|To Akama. No exact spot on the wiki. Speak to Akama inside the hidden chamber in the Warden's Cage. (location: cmangos/tbc-db spawn of npc 21700)|
A Seer Udalo|QID|10705|PRE|10628|M|58.0,48.2|Z|1948; Shadowmoon Valley|N|From Akama.|
T Seer Udalo|QID|10705|Z|269; The Arcatraz|N|To Udalo. No exact spot on the wiki. Find Seer Udalo inside the Arcatraz in Tempest Keep.|
A A Mysterious Portent|QID|10706|PRE|10705|Z|1948; Shadowmoon Valley|N|From Udalo. No coordinates on the wiki; the quest is in Shadowmoon Valley.|
T A Mysterious Portent|QID|10706|M|58.1,48.2|Z|1948; Shadowmoon Valley|N|To Akama. No exact spot on the wiki. Return to Akama at the Warden's Cage in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21700)|
A The Ata'mal Terrace|QID|10707|PRE|10706|M|58.1,48.2|Z|1948; Shadowmoon Valley|N|From Akama. No coordinates on the wiki; the quest is in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21700)|
C The Ata'mal Terrace|QID|10707|QO|1|M|70.7,35.0|Z|1948; Shadowmoon Valley|N|Heart of Fury (quest item)|
T The Ata'mal Terrace|QID|10707|M|58.1,48.2|Z|1948; Shadowmoon Valley|N|To Akama. No exact spot on the wiki. Return to Akama at the Warden's Cage in Shadowmoon Valley when you've completed this task. (location: cmangos/tbc-db spawn of npc 21700)|
A Akama's Promise|QID|10708|PRE|10707|Z|1955; Shattrath City|N|From Akama. No coordinates on the wiki; the quest is in Shattrath City.|
T Akama's Promise|QID|10708|M|54.0,44.8|Z|1955; Shattrath City|N|To A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
A The Secret Compromised|QID|10944|PRE|10708|M|48.1,18.9|Z|332; Serpentshrine Cavern|N|From Seer Olum. No coordinates on the wiki; the quest is in Serpentshrine Cavern. (location: cmangos/tbc-db spawn of npc 22820)|
T The Secret Compromised|QID|10944|M|58.1,48.2|Z|1948; Shadowmoon Valley|N|To Akama. No coordinates on the wiki; the quest is in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21700)|
A Ruse of the Ashtongue|QID|10946|PRE|10944|Z|334; Tempest Keep|N|From Akama. No coordinates on the wiki; the quest is in Tempest Keep.|
T Ruse of the Ashtongue|QID|10946|Z|334; Tempest Keep|N|To Akama. No exact spot on the wiki. Return to Akama in Shadowmoon Valley once you've completed this task.|
A An Artifact From the Past|QID|10947|PRE|10946|M|58.1,48.2|Z|1948; Shadowmoon Valley|N|From Akama. No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 21700)|
T An Artifact From the Past|QID|10947|M|58.1,48.2|Z|1948; Shadowmoon Valley|N|To Akama. No exact spot on the wiki. Once inside, defeat Rage Winterchill and bring the Time-Phased Phylactery to Akama in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21700)|
A The Hostage Soul|QID|10948|PRE|10947|Z|1955; Shattrath City|N|From Akama. No coordinates on the wiki; the quest is in Shattrath City.|
T The Hostage Soul|QID|10948|M|54.0,44.8|Z|1955; Shattrath City|N|To A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
A Entry Into the Black Temple|QID|10949|PRE|10948|M|54.0,44.8|Z|1955; Shattrath City|N|From A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
T Entry Into the Black Temple|QID|10949|Z|339; Black Temple|N|To Xi'ri. No exact spot on the wiki. Xi'ri is a naaru located at the beginning of the path to the Black Temple in Shadowmoon Valley.|
A A Distraction for Akama|QID|10985|PRE|10949|Z|339; Black Temple|N|From Xi'ri. No exact spot on the wiki. Xi'ri is a naaru located at the beginning of the path to the Black Temple in Shadowmoon Valley.|
C A Distraction for Akama|QID|10985|QO|1|M|71.0,46.1|Z|1948; Shadowmoon Valley|N|Help Akama and Maiev enter the Black Temple. No coordinates on the wiki; the quest is in Shadowmoon Valley. (location: community quest database spawn of quest area 10985)|
T A Distraction for Akama|QID|10985|Z|339; Black Temple|N|To Xi'ri. No exact spot on the wiki. Xi'ri is a naaru located at the beginning of the path to the Black Temple in Shadowmoon Valley.|
D Enter Black Temple|M|71.0,46.3|Z|1948; Shadowmoon Valley|N|The entrance to Black Temple (Shadowmoon Valley, Outland). (location: Blizzard Map table, where a ghost returns to the instance)|
A Seek Out the Ashtongue|QID|10958|PRE|10985|Z|339; Black Temple|N|From Xi'ri. No exact spot on the wiki. Xi'ri is a naaru located at the beginning of the path to the Black Temple in Shadowmoon Valley.|
T Seek Out the Ashtongue|QID|10958|M|62.0,50.2|Z|339; Black Temple|N|To Seer Kanai.|
A Redemption of the Ashtongue|QID|10957|PRE|10958|M|62.0,50.2|Z|339; Black Temple|N|From Seer Kanai.|
C Redemption of the Ashtongue|QID|10957|M|95.6,95.7|Z|339; Black Temple|N|Help Akama wrest control back of his soul by defeating the Shade of Akama inside the Black Temple. Return to Seer Kanai when you've completed this task. (location: cmangos/tbc-db spawn of npc 22841)|
T Redemption of the Ashtongue|QID|10957|M|62.0,50.2|Z|339; Black Temple|N|To Seer Kanai.|
A The Fall of the Betrayer|QID|10959|PRE|10957|M|62.0,50.2|Z|339; Black Temple|N|From Seer Kanai.|
C The Fall of the Betrayer|QID|10959|QO|1|T|Illidan Stormrage (tactics)|Z|339; Black Temple|N|Illidan Stormrage slain. No exact spot on the wiki. The wiki lists Illidan Stormrage at Temple Summit, Black Temple.|
C The Fall of the Betrayer|QID|10959|QO|2|Z|339; Black Temple|N|Medallion of Karabor. Inside Black Temple.|
T The Fall of the Betrayer|QID|10959|M|62.0,50.2|Z|339; Black Temple|N|To Seer Kanai.|
]==] })
R({ id="dungeon:tbc:karazhan:Alliance", name="Karazhan (Alliance)", type="Dungeons", folder="Burning Crusade Raids", folderOrder=3, instance="Raid", zone=1430, faction="Alliance", minlevel=70, maxlevel=77, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Path of the Violet Mage|QID|10729|Z|350; Karazhan|LVL|70|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Karazhan.|
A Path of the Violet Restorer|QID|10730|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Path of the Violet Assassin|QID|10731|Z|350; Karazhan|LVL|70|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Karazhan.|
A Down the Violet Path|QID|10736|PRE|10372|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Archmage Alturus|QID|11216|M|75.3,33.5|Z|1955; Shattrath City|LVL|68|N|From Apprentice Tasserel. No exact spot on the wiki. Apprentice Tasserel is a human quest giver located in the World's End Tavern of Shattrath City's Lower City. (location: cmangos/tbc-db spawn of npc 23948)|
D Enter Karazhan|M|46.8,74.6|Z|1430; Deadwind Pass|N|The entrance to Karazhan (Deadwind Pass). (location: Blizzard Map table, where a ghost returns to the instance)|
A Medivh's Journal|QID|9630|M|46.0,75.0|Z|350; Karazhan|LVL|70|N|From Archmage Alturus. (location: wiki revision 4377719)|
C Medivh's Journal|QID|9630|LVL|70|Z|350; Karazhan|N|Archmage Alturus at Deadwind Pass wants you go into Karazhan and speak to Wravien.|
T Medivh's Journal|QID|9630|M|22.8,98.0|Z|350; Karazhan|LVL|70|N|To Wravien. No exact spot on the wiki. Archmage Alturus at Deadwind Pass wants you go into Karazhan and speak to Wravien. (location: cmangos/tbc-db spawn of npc 16813)|
A In Good Hands|QID|9638|PRE|9630|M|22.8,98.0|Z|350; Karazhan|LVL|70|N|From Wravien. No coordinates on the wiki; the quest is in Karazhan. (location: cmangos/tbc-db spawn of npc 16813)|
T In Good Hands|QID|9638|M|10.0,99.5|Z|350; Karazhan|LVL|70|N|To Gradav. No exact spot on the wiki. Speak to Gradav at the Guardian's Library in Karazhan. (location: cmangos/tbc-db spawn of npc 16814)|
A Kamsis|QID|9639|PRE|9638|M|10.0,99.5|Z|350; Karazhan|LVL|70|N|From Gradav. No coordinates on the wiki; the quest is in Karazhan. (location: cmangos/tbc-db spawn of npc 16814)|
T Kamsis|QID|9639|Z|350; Karazhan|LVL|70|N|To Kamsis. No exact spot on the wiki. Speak to Kamsis at the Guardian's Library in Karazhan.|
A The Shade of Aran|QID|9640|PRE|9639|Z|350; Karazhan|LVL|70|N|From Kamsis. Inside Karazhan.|
C The Shade of Aran|QID|9640|QO|1|M|54.0,78.0|Z|1430; Deadwind Pass|LVL|70|N|Medivh's Journal|
T The Shade of Aran|QID|9640|Z|350; Karazhan|LVL|70|N|To Kamsis. No exact spot on the wiki. Obtain Medivh's Journal and return to Kamsis at the Guardian's Library in Karazhan.|
A The Master's Terrace|QID|9645|PRE|9640|Z|350; Karazhan|LVL|70|N|From Kamsis. Inside Karazhan.|
C The Master's Terrace|QID|9645|QO|1|U|23933|Z|350; Karazhan|LVL|70|N|Journal Entry Read. No exact spot on the wiki. The one here is on level 3, at the center (southern end) on a long stretch where you can mount and gallop across. It is very near the side entrance to Karazhan.|
T The Master's Terrace|QID|9645|M|46.0,75.0|Z|350; Karazhan|LVL|70|N|To Archmage Alturus. (location: wiki revision 4377719)|
T Archmage Alturus|QID|11216|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A Arcane Disturbances|QID|9824|PRE|11216|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
C Arcane Disturbances|QID|9824|QO|1|Z|350; Karazhan|LVL|68|N|Underground Well Reading: 0/1. No exact spot on the wiki. Use the Violet Scrying Crystal near underground sources of water in the Master's Cellar and return to Archmage Alturus outside of Karazhan.|
C Arcane Disturbances|QID|9824|QO|2|Z|350; Karazhan|LVL|68|N|Underground Pond Reading: 0/1. No exact spot on the wiki. Use the Violet Scrying Crystal near underground sources of water in the Master's Cellar and return to Archmage Alturus outside of Karazhan.|
C Arcane Disturbances|QID|9824|QO|3|Z|350; Karazhan|LVL|68|N|Violet Scrying Crystal: 0/1. No exact spot on the wiki. Use the Violet Scrying Crystal near underground sources of water in the Master's Cellar and return to Archmage Alturus outside of Karazhan.|
T Arcane Disturbances|QID|9824|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A Restless Activity|QID|9825|PRE|11216|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
C Restless Activity|QID|9825|QO|1|L|24480 10|M|52.8,61.9|Z|1430; Deadwind Pass|LVL|68|N|Ghostly Essence (Deadwind Pass) (10)|
T Restless Activity|QID|9825|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A The Contact from Dalaran|QID|9826|PRE|9824;9825|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
T Path of the Violet Mage|QID|10729|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Path of the Violet Restorer|QID|10730|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Path of the Violet Assassin|QID|10731|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Down the Violet Path|QID|10736|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T The Contact from Dalaran|QID|9826|M|15.7,54.5|Z|1416; Alterac Mountains|LVL|68|N|To Archmage Cedric. (location: wiki revision 2462054)|
A Digging Up the Past|QID|9680|PRE|9645|M|46.0,75.0|Z|350; Karazhan|LVL|70|N|From Archmage Alturus. (location: wiki revision 4377719)|
C Digging Up the Past|QID|9680|QO|1|M|44.8,78.7|Z|1430; Deadwind Pass|LVL|70|N|Charred Bone Fragment|
T Digging Up the Past|QID|9680|M|46.0,75.0|Z|350; Karazhan|LVL|70|N|To Archmage Alturus. (location: wiki revision 4377719)|
A A Colleague's Aid|QID|9631|PRE|9680|M|46.0,75.0|Z|350; Karazhan|LVL|70|N|From Archmage Alturus. (location: wiki revision 4377719)|
T A Colleague's Aid|QID|9631|M|32.2,63.6|Z|1953; Netherstorm|LVL|70|N|To Kalynna Lathred.|
A Khadgar|QID|9829|PRE|9826|M|15.7,54.5|Z|1416; Alterac Mountains|LVL|68|N|From Archmage Cedric. (location: wiki revision 2462054)|
T Khadgar|QID|9829|M|54.7,44.3|Z|1955; Shattrath City|LVL|68|N|To Khadgar. No exact spot on the wiki. Deliver Alturus's Report to Khadgar in Shattrath City in Terokkar Forest. (location: cmangos/tbc-db spawn of npc 18166)|
A Entry Into Karazhan|QID|9831|PRE|9829|Z|260; Shadow Labyrinth|LVL|68|N|From Khadgar. No coordinates on the wiki; the quest is in Shadow Labyrinth.|
C Entry Into Karazhan|QID|9831|QO|1|Z|260; Shadow Labyrinth|LVL|68|N|First Key Fragment. No exact spot on the wiki. Comes from Grandmaster Vorpil. The wiki lists Grandmaster Vorpil at Shadow Labyrinth, Auchindoun.|
T Entry Into Karazhan|QID|9831|Z|260; Shadow Labyrinth|LVL|68|N|To Khadgar. No exact spot on the wiki. Khadgar wants you to enter the Shadow Labyrinth at Auchindoun and retrieve the First Key Fragment from an Arcane Container hidden there.|
A The Second and Third Fragments|QID|9832|PRE|9831|M|54.7,44.3|Z|1955; Shattrath City|LVL|68|N|From Khadgar. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18166)|
C The Second and Third Fragments|QID|9832|QO|1|Z|263; The Steamvault|LVL|68|N|Second Key Fragment No coordinates on the wiki; the quest is in The Steamvault.|
C The Second and Third Fragments|QID|9832|QO|2|Z|269; The Arcatraz|LVL|68|N|Third Key Fragment No coordinates on the wiki; the quest is in The Arcatraz.|
T The Second and Third Fragments|QID|9832|M|54.7,44.3|Z|1955; Shattrath City|LVL|68|N|To Khadgar. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18166)|
A The Master's Touch|QID|9836|PRE|9832|Z|273; The Black Morass|LVL|68|N|From Khadgar. No coordinates on the wiki; the quest is in The Black Morass.|
C The Master's Touch|QID|9836|QO|1|U|24489|Z|273; The Black Morass|LVL|68|N|Master's Touch No coordinates on the wiki; the quest is in The Black Morass.|
T The Master's Touch|QID|9836|M|48.8,72.6|Z|273; The Black Morass|LVL|68|N|To Medivh.|
A Return to Khadgar|QID|9837|PRE|9836|M|48.8,72.6|Z|273; The Black Morass|LVL|69|N|From Medivh.|
T Return to Khadgar|QID|9837|M|54.7,44.3|Z|1955; Shattrath City|LVL|69|N|To Khadgar. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18166)|
A Kalynna's Request|QID|9637|PRE|9631|M|32.2,63.6|Z|1953; Netherstorm|LVL|70|N|From Kalynna Lathred.|
A Down the Violet Path|QID|10733|PRE|10729|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Down the Violet Path|QID|10734|PRE|10730|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Down the Violet Path|QID|10735|PRE|10731|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Distinguished Service|QID|10741|PRE|10736|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
D Enter Karazhan again|M|46.8,74.6|Z|1430; Deadwind Pass|N|The entrance to Karazhan (Deadwind Pass). (location: Blizzard Map table, where a ghost returns to the instance)|
C Kalynna's Request|QID|9637|QO|1|Z|350; Karazhan|LVL|70|N|Tome of Dusk. Inside Karazhan.|
C Kalynna's Request|QID|9637|QO|2|Z|350; Karazhan|LVL|70|N|Book of Forgotten Names. Inside Karazhan.|
A The Violet Eye|QID|9838|PRE|9837|Z|350; Karazhan|LVL|68|N|From Khadgar. Inside Karazhan.|
T The Violet Eye|QID|9838|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A Assessing the Situation|QID|9840|PRE|9838|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
T Assessing the Situation|QID|9840|M|42.4,73.0|Z|350; Karazhan|LVL|68|N|To Koren. No exact spot on the wiki. Find Koren inside Karazhan. (location: cmangos/tbc-db spawn of npc 16388)|
A Keanna's Log|QID|9843|PRE|9840|M|42.4,73.0|Z|350; Karazhan|LVL|68|N|From Koren. No coordinates on the wiki; the quest is in Karazhan. (location: cmangos/tbc-db spawn of npc 16388)|
C Keanna's Log|QID|9843|QO|1|M|54.0,78.0|Z|1430; Deadwind Pass|LVL|68|N|Keanna's Log|
T Keanna's Log|QID|9843|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A A Demonic Presence|QID|9844|PRE|9843|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
C A Demonic Presence|QID|9844|QO|1|M|61.2,28.2|Z|350; Karazhan|LVL|68|N|Demonic Presence Destroyed No coordinates on the wiki; the quest is in Karazhan. (location: cmangos/tbc-db spawn of npc 15690)|
T A Demonic Presence|QID|9844|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A The New Directive|QID|9860|PRE|9844|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
T Kalynna's Request|QID|9637|M|32.2,63.6|Z|1953; Netherstorm|LVL|70|N|To Kalynna Lathred.|
T Down the Violet Path|QID|10733|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Down the Violet Path|QID|10734|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Down the Violet Path|QID|10735|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Distinguished Service|QID|10741|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T The New Directive|QID|9860|M|15.7,54.5|Z|1416; Alterac Mountains|LVL|68|N|To Archmage Cedric. (location: wiki revision 2462054)|
A Nightbane|QID|9644|PRE|9637|M|32.2,63.6|Z|1953; Netherstorm|LVL|70|N|From Kalynna Lathred.|
A Distinguished Service|QID|10738|PRE|10733|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Distinguished Service|QID|10739|PRE|10734|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Distinguished Service|QID|10740|PRE|10735|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Eminence Among the Violet Eye|QID|10728|PRE|10741|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
D Enter Karazhan a third time|M|46.8,74.6|Z|1430; Deadwind Pass|N|The entrance to Karazhan (Deadwind Pass). (location: Blizzard Map table, where a ghost returns to the instance)|
C Nightbane|QID|9644|QO|1|M|54.0,78.0|Z|1430; Deadwind Pass|LVL|70|N|Faint Arcane Essence|
T Nightbane|QID|9644|M|46.0,75.0|Z|350; Karazhan|LVL|70|N|To Archmage Alturus. (location: wiki revision 4377719)|
T Distinguished Service|QID|10738|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Distinguished Service|QID|10739|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Distinguished Service|QID|10740|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Eminence Among the Violet Eye|QID|10728|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Eminence Among the Violet Eye|QID|10725|PRE|10738|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Eminence Among the Violet Eye|QID|10726|PRE|10739|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Eminence Among the Violet Eye|QID|10727|PRE|10740|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Eminence Among the Violet Eye|QID|10725|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Eminence Among the Violet Eye|QID|10726|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Eminence Among the Violet Eye|QID|10727|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
]==] })
R({ id="dungeon:tbc:karazhan:Horde", name="Karazhan (Horde)", type="Dungeons", folder="Burning Crusade Raids", folderOrder=3, instance="Raid", zone=1430, faction="Horde", minlevel=70, maxlevel=77, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A A Discreet Inquiry|QID|10372|M|79.0,52.0|Z|1954; Silvermoon City|FACTION|Horde|C|Rogue|LVL|16|N|From Zelanis.|
T A Discreet Inquiry|QID|10372|M|47.0,34.0|Z|1942; Ghostlands|FACTION|Horde|C|Rogue|LVL|16|N|To Eralan.|
A Path of the Violet Mage|QID|10729|Z|350; Karazhan|LVL|70|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Karazhan.|
A Path of the Violet Restorer|QID|10730|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Path of the Violet Assassin|QID|10731|Z|350; Karazhan|LVL|70|N|Quest giver not named on the wiki. No coordinates on the wiki; the quest is in Karazhan.|
A Down the Violet Path|QID|10736|PRE|10372|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Archmage Alturus|QID|11216|M|75.3,33.5|Z|1955; Shattrath City|LVL|68|N|From Apprentice Tasserel. No exact spot on the wiki. Apprentice Tasserel is a human quest giver located in the World's End Tavern of Shattrath City's Lower City. (location: cmangos/tbc-db spawn of npc 23948)|
D Enter Karazhan|M|46.8,74.6|Z|1430; Deadwind Pass|N|The entrance to Karazhan (Deadwind Pass). (location: Blizzard Map table, where a ghost returns to the instance)|
A Medivh's Journal|QID|9630|M|46.0,75.0|Z|350; Karazhan|LVL|70|N|From Archmage Alturus. (location: wiki revision 4377719)|
C Medivh's Journal|QID|9630|LVL|70|Z|350; Karazhan|N|Archmage Alturus at Deadwind Pass wants you go into Karazhan and speak to Wravien.|
T Medivh's Journal|QID|9630|M|22.8,98.0|Z|350; Karazhan|LVL|70|N|To Wravien. No exact spot on the wiki. Archmage Alturus at Deadwind Pass wants you go into Karazhan and speak to Wravien. (location: cmangos/tbc-db spawn of npc 16813)|
A In Good Hands|QID|9638|PRE|9630|M|22.8,98.0|Z|350; Karazhan|LVL|70|N|From Wravien. No coordinates on the wiki; the quest is in Karazhan. (location: cmangos/tbc-db spawn of npc 16813)|
T In Good Hands|QID|9638|M|10.0,99.5|Z|350; Karazhan|LVL|70|N|To Gradav. No exact spot on the wiki. Speak to Gradav at the Guardian's Library in Karazhan. (location: cmangos/tbc-db spawn of npc 16814)|
A Kamsis|QID|9639|PRE|9638|M|10.0,99.5|Z|350; Karazhan|LVL|70|N|From Gradav. No coordinates on the wiki; the quest is in Karazhan. (location: cmangos/tbc-db spawn of npc 16814)|
T Kamsis|QID|9639|Z|350; Karazhan|LVL|70|N|To Kamsis. No exact spot on the wiki. Speak to Kamsis at the Guardian's Library in Karazhan.|
A The Shade of Aran|QID|9640|PRE|9639|Z|350; Karazhan|LVL|70|N|From Kamsis. Inside Karazhan.|
C The Shade of Aran|QID|9640|QO|1|M|54.0,78.0|Z|1430; Deadwind Pass|LVL|70|N|Medivh's Journal|
T The Shade of Aran|QID|9640|Z|350; Karazhan|LVL|70|N|To Kamsis. No exact spot on the wiki. Obtain Medivh's Journal and return to Kamsis at the Guardian's Library in Karazhan.|
A The Master's Terrace|QID|9645|PRE|9640|Z|350; Karazhan|LVL|70|N|From Kamsis. Inside Karazhan.|
C The Master's Terrace|QID|9645|QO|1|U|23933|Z|350; Karazhan|LVL|70|N|Journal Entry Read. No exact spot on the wiki. The one here is on level 3, at the center (southern end) on a long stretch where you can mount and gallop across. It is very near the side entrance to Karazhan.|
T The Master's Terrace|QID|9645|M|46.0,75.0|Z|350; Karazhan|LVL|70|N|To Archmage Alturus. (location: wiki revision 4377719)|
T Archmage Alturus|QID|11216|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A Arcane Disturbances|QID|9824|PRE|11216|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
C Arcane Disturbances|QID|9824|QO|1|Z|350; Karazhan|LVL|68|N|Underground Well Reading: 0/1. No exact spot on the wiki. Use the Violet Scrying Crystal near underground sources of water in the Master's Cellar and return to Archmage Alturus outside of Karazhan.|
C Arcane Disturbances|QID|9824|QO|2|Z|350; Karazhan|LVL|68|N|Underground Pond Reading: 0/1. No exact spot on the wiki. Use the Violet Scrying Crystal near underground sources of water in the Master's Cellar and return to Archmage Alturus outside of Karazhan.|
C Arcane Disturbances|QID|9824|QO|3|Z|350; Karazhan|LVL|68|N|Violet Scrying Crystal: 0/1. No exact spot on the wiki. Use the Violet Scrying Crystal near underground sources of water in the Master's Cellar and return to Archmage Alturus outside of Karazhan.|
T Arcane Disturbances|QID|9824|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A Restless Activity|QID|9825|PRE|11216|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
C Restless Activity|QID|9825|QO|1|L|24480 10|M|52.8,61.9|Z|1430; Deadwind Pass|LVL|68|N|Ghostly Essence (Deadwind Pass) (10)|
T Restless Activity|QID|9825|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A The Contact from Dalaran|QID|9826|PRE|9824;9825|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
T Path of the Violet Mage|QID|10729|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Path of the Violet Restorer|QID|10730|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Path of the Violet Assassin|QID|10731|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Down the Violet Path|QID|10736|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T The Contact from Dalaran|QID|9826|M|15.7,54.5|Z|1416; Alterac Mountains|LVL|68|N|To Archmage Cedric. (location: wiki revision 2462054)|
A Digging Up the Past|QID|9680|PRE|9645|M|46.0,75.0|Z|350; Karazhan|LVL|70|N|From Archmage Alturus. (location: wiki revision 4377719)|
C Digging Up the Past|QID|9680|QO|1|M|44.8,78.7|Z|1430; Deadwind Pass|LVL|70|N|Charred Bone Fragment|
T Digging Up the Past|QID|9680|M|46.0,75.0|Z|350; Karazhan|LVL|70|N|To Archmage Alturus. (location: wiki revision 4377719)|
A A Colleague's Aid|QID|9631|PRE|9680|M|46.0,75.0|Z|350; Karazhan|LVL|70|N|From Archmage Alturus. (location: wiki revision 4377719)|
T A Colleague's Aid|QID|9631|M|32.2,63.6|Z|1953; Netherstorm|LVL|70|N|To Kalynna Lathred.|
A Khadgar|QID|9829|PRE|9826|M|15.7,54.5|Z|1416; Alterac Mountains|LVL|68|N|From Archmage Cedric. (location: wiki revision 2462054)|
T Khadgar|QID|9829|M|54.7,44.3|Z|1955; Shattrath City|LVL|68|N|To Khadgar. No exact spot on the wiki. Deliver Alturus's Report to Khadgar in Shattrath City in Terokkar Forest. (location: cmangos/tbc-db spawn of npc 18166)|
A Entry Into Karazhan|QID|9831|PRE|9829|Z|260; Shadow Labyrinth|LVL|68|N|From Khadgar. No coordinates on the wiki; the quest is in Shadow Labyrinth.|
C Entry Into Karazhan|QID|9831|QO|1|Z|260; Shadow Labyrinth|LVL|68|N|First Key Fragment. No exact spot on the wiki. Comes from Grandmaster Vorpil. The wiki lists Grandmaster Vorpil at Shadow Labyrinth, Auchindoun.|
T Entry Into Karazhan|QID|9831|Z|260; Shadow Labyrinth|LVL|68|N|To Khadgar. No exact spot on the wiki. Khadgar wants you to enter the Shadow Labyrinth at Auchindoun and retrieve the First Key Fragment from an Arcane Container hidden there.|
A The Second and Third Fragments|QID|9832|PRE|9831|M|54.7,44.3|Z|1955; Shattrath City|LVL|68|N|From Khadgar. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18166)|
C The Second and Third Fragments|QID|9832|QO|1|Z|263; The Steamvault|LVL|68|N|Second Key Fragment No coordinates on the wiki; the quest is in The Steamvault.|
C The Second and Third Fragments|QID|9832|QO|2|Z|269; The Arcatraz|LVL|68|N|Third Key Fragment No coordinates on the wiki; the quest is in The Arcatraz.|
T The Second and Third Fragments|QID|9832|M|54.7,44.3|Z|1955; Shattrath City|LVL|68|N|To Khadgar. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18166)|
A The Master's Touch|QID|9836|PRE|9832|Z|273; The Black Morass|LVL|68|N|From Khadgar. No coordinates on the wiki; the quest is in The Black Morass.|
C The Master's Touch|QID|9836|QO|1|U|24489|Z|273; The Black Morass|LVL|68|N|Master's Touch No coordinates on the wiki; the quest is in The Black Morass.|
T The Master's Touch|QID|9836|M|48.8,72.6|Z|273; The Black Morass|LVL|68|N|To Medivh.|
A Return to Khadgar|QID|9837|PRE|9836|M|48.8,72.6|Z|273; The Black Morass|LVL|69|N|From Medivh.|
T Return to Khadgar|QID|9837|M|54.7,44.3|Z|1955; Shattrath City|LVL|69|N|To Khadgar. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18166)|
A Kalynna's Request|QID|9637|PRE|9631|M|32.2,63.6|Z|1953; Netherstorm|LVL|70|N|From Kalynna Lathred.|
A Down the Violet Path|QID|10733|PRE|10729|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Down the Violet Path|QID|10734|PRE|10730|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Down the Violet Path|QID|10735|PRE|10731|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Distinguished Service|QID|10741|PRE|10736|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
D Enter Karazhan again|M|46.8,74.6|Z|1430; Deadwind Pass|N|The entrance to Karazhan (Deadwind Pass). (location: Blizzard Map table, where a ghost returns to the instance)|
C Kalynna's Request|QID|9637|QO|1|Z|350; Karazhan|LVL|70|N|Tome of Dusk. Inside Karazhan.|
C Kalynna's Request|QID|9637|QO|2|Z|350; Karazhan|LVL|70|N|Book of Forgotten Names. Inside Karazhan.|
A The Violet Eye|QID|9838|PRE|9837|Z|350; Karazhan|LVL|68|N|From Khadgar. Inside Karazhan.|
T The Violet Eye|QID|9838|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A Assessing the Situation|QID|9840|PRE|9838|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
T Assessing the Situation|QID|9840|M|42.4,73.0|Z|350; Karazhan|LVL|68|N|To Koren. No exact spot on the wiki. Find Koren inside Karazhan. (location: cmangos/tbc-db spawn of npc 16388)|
A Keanna's Log|QID|9843|PRE|9840|M|42.4,73.0|Z|350; Karazhan|LVL|68|N|From Koren. No coordinates on the wiki; the quest is in Karazhan. (location: cmangos/tbc-db spawn of npc 16388)|
C Keanna's Log|QID|9843|QO|1|M|54.0,78.0|Z|1430; Deadwind Pass|LVL|68|N|Keanna's Log|
T Keanna's Log|QID|9843|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A A Demonic Presence|QID|9844|PRE|9843|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
C A Demonic Presence|QID|9844|QO|1|M|61.2,28.2|Z|350; Karazhan|LVL|68|N|Demonic Presence Destroyed No coordinates on the wiki; the quest is in Karazhan. (location: cmangos/tbc-db spawn of npc 15690)|
T A Demonic Presence|QID|9844|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|To Archmage Alturus. (location: wiki revision 4377719)|
A The New Directive|QID|9860|PRE|9844|M|46.0,75.0|Z|350; Karazhan|LVL|68|N|From Archmage Alturus. (location: wiki revision 4377719)|
T Kalynna's Request|QID|9637|M|32.2,63.6|Z|1953; Netherstorm|LVL|70|N|To Kalynna Lathred.|
T Down the Violet Path|QID|10733|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Down the Violet Path|QID|10734|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Down the Violet Path|QID|10735|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Distinguished Service|QID|10741|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T The New Directive|QID|9860|M|15.7,54.5|Z|1416; Alterac Mountains|LVL|68|N|To Archmage Cedric. (location: wiki revision 2462054)|
A Nightbane|QID|9644|PRE|9637|M|32.2,63.6|Z|1953; Netherstorm|LVL|70|N|From Kalynna Lathred.|
A Distinguished Service|QID|10738|PRE|10733|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Distinguished Service|QID|10739|PRE|10734|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Distinguished Service|QID|10740|PRE|10735|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Eminence Among the Violet Eye|QID|10728|PRE|10741|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
D Enter Karazhan a third time|M|46.8,74.6|Z|1430; Deadwind Pass|N|The entrance to Karazhan (Deadwind Pass). (location: Blizzard Map table, where a ghost returns to the instance)|
C Nightbane|QID|9644|QO|1|M|54.0,78.0|Z|1430; Deadwind Pass|LVL|70|N|Faint Arcane Essence|
T Nightbane|QID|9644|M|46.0,75.0|Z|350; Karazhan|LVL|70|N|To Archmage Alturus. (location: wiki revision 4377719)|
T Distinguished Service|QID|10738|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Distinguished Service|QID|10739|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Distinguished Service|QID|10740|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Eminence Among the Violet Eye|QID|10728|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Eminence Among the Violet Eye|QID|10725|PRE|10738|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Eminence Among the Violet Eye|QID|10726|PRE|10739|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
A Eminence Among the Violet Eye|QID|10727|PRE|10740|Z|350; Karazhan|LVL|70|N|From Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Eminence Among the Violet Eye|QID|10725|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Eminence Among the Violet Eye|QID|10726|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
T Eminence Among the Violet Eye|QID|10727|Z|350; Karazhan|LVL|70|N|To Archmage Leryda. No exact spot on the wiki. The wiki lists Archmage Leryda at Deadwind Pass.|
]==] })
R({ id="dungeon:tbc:magtheridon-s-lair", name="Magtheridon's Lair", type="Dungeons", folder="Burning Crusade Raids", folderOrder=3, instance="Raid", zone=1944, minlevel=70, maxlevel=77, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Trial of the Naaru: Magtheridon|QID|10888|M|54.0,44.8|Z|1955; Shattrath City|N|From A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
D Enter Magtheridon's Lair|M|47.1,52.6|Z|1944; Hellfire Peninsula|N|The entrance to Magtheridon's Lair (Hellfire Citadel, Hellfire Peninsula). (location: Blizzard Map table, where a ghost returns to the instance)|
C Trial of the Naaru: Magtheridon|QID|10888|M|68.9,73.9|Z|331; Magtheridon's Lair|N|A'dal in Shattrath City wants you to slay Magtheridon. No exact spot on the wiki. Gather an army and travel to the lair of Magtheridon, deep inside Hellfire Citadel. (location: cmangos/tbc-db spawn of npc 17257)|
T Trial of the Naaru: Magtheridon|QID|10888|M|54.0,44.8|Z|1955; Shattrath City|N|To A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
]==] })
R({ id="dungeon:tbc:tempest-keep", name="Tempest Keep", type="Dungeons", folder="Burning Crusade Raids", folderOrder=3, instance="Raid", zone=1953, minlevel=70, maxlevel=77, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Assisting the Consortium|QID|10263|M|32.0,64.0|Z|1953; Netherstorm|N|From Anchorite Karja.|
T Assisting the Consortium|QID|10263|M|32.0,64.0|Z|1953; Netherstorm|N|To Nether-Stalker Khay'ji.|
A Consortium Crystal Collection|QID|10265|PRE|10263;10264|M|32.0,64.0|Z|1953; Netherstorm|N|From Nether-Stalker Khay'ji.|
C Consortium Crystal Collection|QID|10265|QO|1|M|47.0,72.0|Z|1953; Netherstorm|N|Arklon Crystal Artifact|
T Consortium Crystal Collection|QID|10265|M|32.0,64.0|Z|1953; Netherstorm|N|To Nether-Stalker Khay'ji.|
A A Heap of Ethereals|QID|10262|PRE|10265|M|32.0,64.0|Z|1953; Netherstorm|N|From Nether-Stalker Khay'ji.|
C A Heap of Ethereals|QID|10262|QO|1|L|29209 10|M|29.2,78.6|Z|1953; Netherstorm|N|Zaxxis Insignia (10)|
T A Heap of Ethereals|QID|10262|M|32.0,64.0|Z|1953; Netherstorm|N|To Nether-Stalker Khay'ji.|
A Warp-Raider Nesaad|QID|10205|PRE|10262|M|32.0,64.0|Z|1953; Netherstorm|N|From Nether-Stalker Khay'ji.|
C Warp-Raider Nesaad|QID|10205|QO|1|T|Warp-Raider Nesaad|M|25.5,81.4|Z|1953; Netherstorm|N|Warp-Raider Nesaad slain|
T Warp-Raider Nesaad|QID|10205|M|32.0,64.0|Z|1953; Netherstorm|N|To Nether-Stalker Khay'ji.|
A Request for Assistance|QID|10266|PRE|10205|M|32.0,64.0|Z|1953; Netherstorm|N|From Nether-Stalker Khay'ji.|
T Request for Assistance|QID|10266|M|47.0,57.0|Z|1953; Netherstorm|N|To Gahruj.|
A Rightful Repossession|QID|10267|PRE|10266|M|47.0,57.0|Z|1953; Netherstorm|N|From Gahruj.|
C Rightful Repossession|QID|10267|QO|1|L|28913 10|M|58.9,65.8|Z|1953; Netherstorm|N|Box of Surveying Equipment (10). No exact spot on the wiki. The Box of Surveying Equipment can be found in and around Manaforge Duro in Netherstorm. (location: community quest database spawn of object 184031, drops item 28913)|
T Rightful Repossession|QID|10267|M|47.0,57.0|Z|1953; Netherstorm|N|To Gahruj.|
A An Audience with the Prince|QID|10268|PRE|10267|M|47.0,57.0|Z|1953; Netherstorm|N|From Gahruj.|
T An Audience with the Prince|QID|10268|M|46.0,36.0|Z|1953; Netherstorm|N|To Image of Nexus-Prince Haramad.|
A Triangulation Point One|QID|10269|PRE|10268|M|46.0,36.0|Z|1953; Netherstorm|N|From Image of Nexus-Prince Haramad.|
C Triangulation Point One|QID|10269|QO|1|U|29018|M|66.7,33.9|Z|1953; Netherstorm|N|First triangulation point discovered No coordinates on the wiki; the quest is in Netherstorm. (location: community quest database spawn of quest area 10269)|
T Triangulation Point One|QID|10269|M|58.0,31.0|Z|1953; Netherstorm|N|To Dealer Hazzin.|
A Triangulation Point Two|QID|10275|PRE|10269|M|58.0,31.0|Z|1953; Netherstorm|N|From Dealer Hazzin.|
C Triangulation Point Two|QID|10275|QO|1|U|29018|M|28.9,41.2|Z|1953; Netherstorm|N|Second triangulation point discovered No coordinates on the wiki; the quest is in Netherstorm. (location: community quest database spawn of quest area 10275)|
T Triangulation Point Two|QID|10275|M|35.0,38.0|Z|1953; Netherstorm|N|To Wind Trader Tuluman.|
A Full Triangle|QID|10276|PRE|10275|M|35.0,38.0|Z|1953; Netherstorm|N|From Wind Trader Tuluman.|
C Full Triangle|QID|10276|QO|1|M|53.5,21.5|Z|1953; Netherstorm|N|Ata'mal Crystal No coordinates on the wiki; the quest is in Netherstorm. (location: community quest database spawn of npc 20138, drops item 29026)|
C Full Triangle|QID|10276|QO|2|M|53.5,21.5|Z|1953; Netherstorm|N|Suggested players: [2] No coordinates on the wiki; the quest is in Netherstorm. (location: community quest database spawn of npc 20138, drops item 29026)|
T Full Triangle|QID|10276|M|46.0,36.0|Z|1953; Netherstorm|N|To Image of Nexus-Prince Haramad.|
A Special Delivery to Shattrath City|QID|10280|PRE|10276|M|46.0,36.0|Z|1953; Netherstorm|N|From Image of Nexus-Prince Haramad.|
T Special Delivery to Shattrath City|QID|10280|M|54.0,44.8|Z|1955; Shattrath City|N|To A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
A Tablets of Baa'ri|QID|10568|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|From Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
C Tablets of Baa'ri|QID|10568|QO|1|L|30596 12|M|58.7,37.8|Z|1948; Shadowmoon Valley|N|Baa'ri Tablet Fragment (12). No exact spot on the wiki. Anchorite Ceyla at the Altar of Sha'tar wants you to collect 12 Baa'ri Tablets from the ground and from Ashtongue Workers at the Ruins of Baa'ri. (location: community quest database spawn of npc 21455, drops item 30596)|
T Tablets of Baa'ri|QID|10568|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|To Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
A Oronu the Elder|QID|10571|PRE|10568|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|From Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
C Oronu the Elder|QID|10571|QO|1|M|56.0,31.9|Z|1948; Shadowmoon Valley|N|Orders From Akama|
T Oronu the Elder|QID|10571|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|To Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
A The Ashtongue Corruptors|QID|10574|PRE|10571|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|From Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
C The Ashtongue Corruptors|QID|10574|QO|1|M|51.2,52.8|Z|1948; Shadowmoon Valley|N|1 x Eykenen's Medallion Fragment. No exact spot on the wiki. Comes from Eykenen. Eykenen is a Broken located at the Fel Pits in Shadowmoon Valley. (location: community quest database spawn of npc 21709, drops item 30692)|
C The Ashtongue Corruptors|QID|10574|QO|2|M|58.5,71.3|Z|1948; Shadowmoon Valley|N|1 x Haalum's Medallion Fragment (location: Blizzard map data for Netherwing Pass; Haalum's own page has no point)|
C The Ashtongue Corruptors|QID|10574|QO|3|M|49.9,23.0|Z|1948; Shadowmoon Valley|N|1 x Lakaan's Medallion Fragment. No exact spot on the wiki. Comes from Lakaan. Lakaan is a Broken located just east of Coilskar Point in Shadowmoon Valley. (location: community quest database spawn of npc 21416, drops item 30693)|
C The Ashtongue Corruptors|QID|10574|QO|4|M|48.3,39.6|Z|1948; Shadowmoon Valley|N|1 x Uylaru's Medallion Fragment. No exact spot on the wiki. Comes from Uylaru. Uylaru is a Broken located at the Fel Pits in Shadowmoon Valley. (location: community quest database spawn of npc 21710, drops item 30694)|
T The Ashtongue Corruptors|QID|10574|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|To Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
A The Warden's Cage|QID|10575|PRE|10574|M|62.0,30.0|Z|1948; Shadowmoon Valley|N|From Anchorite Ceyla. (location: the wiki's Altar of Sha'tar page; Anchorite Ceyla's own page has no point)|
C The Warden's Cage|QID|10575|N|Anchorite Ceyla wants you to enter the Warden's Cage, south of the Ruins of Baa'ri and interrogate Sanoru on Akama's whereabouts. Completing quests for the Aldor will cause your Sc|
T The Warden's Cage|QID|10575|M|57.3,50.2|Z|1948; Shadowmoon Valley|N|To Sanoru. (location: Blizzard map data for Warden's Cage; Sanoru's own page has no point)|
A Proof of Allegiance|QID|10622|PRE|10575;10686|M|57.3,50.2|Z|1948; Shadowmoon Valley|N|From Sanoru. (location: Blizzard map data for Warden's Cage; Sanoru's own page has no point)|
C Proof of Allegiance|QID|10622|M|58.0,49.1|Z|1948; Shadowmoon Valley|N|Slay Zandras at the Warden's Cage in Shadowmoon Valley and return to Sanoru. (location: cmangos/tbc-db spawn of npc 21827)|
T Proof of Allegiance|QID|10622|M|57.3,50.2|Z|1948; Shadowmoon Valley|N|To Sanoru. (location: Blizzard map data for Warden's Cage; Sanoru's own page has no point)|
A Akama|QID|10628|PRE|10622|M|57.3,50.2|Z|1948; Shadowmoon Valley|N|From Sanoru. (location: Blizzard map data for Warden's Cage; Sanoru's own page has no point)|
T Akama|QID|10628|M|58.1,48.2|Z|1948; Shadowmoon Valley|N|To Akama. No exact spot on the wiki. Speak to Akama inside the hidden chamber in the Warden's Cage. (location: cmangos/tbc-db spawn of npc 21700)|
A Seer Udalo|QID|10705|PRE|10628|M|58.0,48.2|Z|1948; Shadowmoon Valley|N|From Akama.|
T Seer Udalo|QID|10705|Z|269; The Arcatraz|N|To Udalo. No exact spot on the wiki. Find Seer Udalo inside the Arcatraz in Tempest Keep.|
A A Mysterious Portent|QID|10706|PRE|10705|Z|1948; Shadowmoon Valley|N|From Udalo. No coordinates on the wiki; the quest is in Shadowmoon Valley.|
T A Mysterious Portent|QID|10706|M|58.1,48.2|Z|1948; Shadowmoon Valley|N|To Akama. No exact spot on the wiki. Return to Akama at the Warden's Cage in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21700)|
A The Ata'mal Terrace|QID|10707|PRE|10706|M|58.1,48.2|Z|1948; Shadowmoon Valley|N|From Akama. No coordinates on the wiki; the quest is in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21700)|
C The Ata'mal Terrace|QID|10707|QO|1|M|70.7,35.0|Z|1948; Shadowmoon Valley|N|Heart of Fury (quest item)|
T The Ata'mal Terrace|QID|10707|M|58.1,48.2|Z|1948; Shadowmoon Valley|N|To Akama. No exact spot on the wiki. Return to Akama at the Warden's Cage in Shadowmoon Valley when you've completed this task. (location: cmangos/tbc-db spawn of npc 21700)|
A Akama's Promise|QID|10708|PRE|10707|Z|1955; Shattrath City|N|From Akama. No coordinates on the wiki; the quest is in Shattrath City.|
T Akama's Promise|QID|10708|M|54.0,44.8|Z|1955; Shattrath City|N|To A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
A The Secret Compromised|QID|10944|PRE|10708|M|48.1,18.9|Z|332; Serpentshrine Cavern|N|From Seer Olum. No coordinates on the wiki; the quest is in Serpentshrine Cavern. (location: cmangos/tbc-db spawn of npc 22820)|
T The Secret Compromised|QID|10944|M|58.1,48.2|Z|1948; Shadowmoon Valley|N|To Akama. No coordinates on the wiki; the quest is in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21700)|
A The Vials of Eternity|QID|10445|M|64.1,49.4|Z|1446; Tanaris|N|From Soridormi. (location: Blizzard map data for Caverns of Time; Arazmodu's own page has no point)|
A How to Break Into the Arcatraz|QID|10704|PRE|10280|M|54.0,44.8|Z|1955; Shattrath City|N|From A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
A Kael'thas and the Verdant Sphere|QID|11007|U|32405|Z|334; Tempest Keep|N|Starts from the item Verdant Sphere. No coordinates on the wiki; the quest is in Tempest Keep.|
C The Vials of Eternity|QID|10445|QO|2|Z|332; Serpentshrine Cavern|N|Vashj's Vial Remnant. No exact spot on the wiki. Soridormi at Caverns of Time wants you to retrieve Vashj's Vial Remnant from Lady Vashj at Coilfang Reservoir and Kael's Vial Remnant from Kael'thas Sunstrider at Tempest Keep.|
D Enter Tempest Keep|Z|1953; Netherstorm|N|No exact spot for the entrance on the wiki. The wiki lists it at Netherstorm.|
C The Vials of Eternity|QID|10445|QO|1|Z|334; Tempest Keep|N|Kael's Vial Remnant. No exact spot on the wiki. Comes from Kael'thas Sunstrider. The wiki lists Kael'thas Sunstrider at The Tempest Bridge, Tempest Keep.|
C How to Break Into the Arcatraz|QID|10704|QO|1|Z|334; Tempest Keep|N|Top Shard of the Arcatraz Key. No exact spot on the wiki. Comes from Warp Splinter. The wiki lists Warp Splinter at Botanica.|
C How to Break Into the Arcatraz|QID|10704|QO|2|Z|334; Tempest Keep|N|Bottom Shard of the Arcatraz Key. No exact spot on the wiki. Comes from Pathaleon the Calculator. The wiki lists Pathaleon the Calculator at Mechanar.|
A Ruse of the Ashtongue|QID|10946|PRE|10944|Z|334; Tempest Keep|N|From Akama. Inside Tempest Keep.|
T Ruse of the Ashtongue|QID|10946|Z|334; Tempest Keep|N|To Akama. No exact spot on the wiki. Return to Akama in Shadowmoon Valley once you've completed this task.|
T The Vials of Eternity|QID|10445|M|57.9,55.9|Z|1446; Tanaris|N|To Soridormi. No exact spot on the wiki. Soridormi at Caverns of Time wants you to retrieve Vashj's Vial Remnant from Lady Vashj at Coilfang Reservoir and Kael's Vial Remnant from Kael'thas Sunstrider at Tempest Keep. (location: cmangos/tbc-db spawn of npc 19935)|
T How to Break Into the Arcatraz|QID|10704|M|54.0,44.8|Z|1955; Shattrath City|N|To A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
T Kael'thas and the Verdant Sphere|QID|11007|M|54.0,44.8|Z|1955; Shattrath City|N|To A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
A Defender's Pledge|QID|10460|PRE|10445|Z|329; Hyjal Summit|N|From Soridormi. No coordinates on the wiki; the quest is in Hyjal Summit.|
T Defender's Pledge|QID|10460|Z|329; Hyjal Summit|N|To Soridormi. No coordinates on the wiki; the quest is in Hyjal Summit.|
A Restorer's Pledge|QID|10461|PRE|10445|M|57.9,55.9|Z|1446; Tanaris|N|From Soridormi. No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 19935)|
T Restorer's Pledge|QID|10461|M|57.9,55.9|Z|1446; Tanaris|N|To Soridormi. No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 19935)|
A Champion's Pledge|QID|10462|PRE|10445|Z|329; Hyjal Summit|N|From Soridormi. No coordinates on the wiki; the quest is in Hyjal Summit.|
T Champion's Pledge|QID|10462|Z|329; Hyjal Summit|N|To Soridormi. No coordinates on the wiki; the quest is in Hyjal Summit.|
A Sage's Pledge|QID|10463|PRE|10445|M|57.9,55.9|Z|1446; Tanaris|N|From Soridormi. No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 19935)|
T Sage's Pledge|QID|10463|M|57.9,55.9|Z|1446; Tanaris|N|To Soridormi. No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 19935)|
A An Artifact From the Past|QID|10947|PRE|10946|M|58.1,48.2|Z|1948; Shadowmoon Valley|N|From Akama. No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 21700)|
T An Artifact From the Past|QID|10947|M|58.1,48.2|Z|1948; Shadowmoon Valley|N|To Akama. No exact spot on the wiki. Once inside, defeat Rage Winterchill and bring the Time-Phased Phylactery to Akama in Shadowmoon Valley. (location: cmangos/tbc-db spawn of npc 21700)|
A Harbinger of Doom|QID|10882|PRE|10704|M|54.0,44.8|Z|1955; Shattrath City|LVL|70|N|From A'dal. No coordinates on the wiki; the quest is in Shattrath City. (location: cmangos/tbc-db spawn of npc 18481)|
C Harbinger of Doom|QID|10882|QO|1|T|Harbinger Skyriss|Z|269; The Arcatraz|LVL|70|N|Harbinger Skyriss slain. No exact spot on the wiki. The wiki lists Harbinger Skyriss at Arcatraz, Tempest Keep.|
T Harbinger of Doom|QID|10882|M|54.0,44.8|Z|1955; Shattrath City|LVL|70|N|To A'dal. No exact spot on the wiki. Return to A'dal at the Terrace of Light in Shattrath City after you have done so. (location: cmangos/tbc-db spawn of npc 18481)|
]==] })
R({ id="dungeon:tbc:zul-aman", name="Zul'Aman", type="Dungeons", folder="Burning Crusade Raids", folderOrder=3, instance="Raid", zone=1942, minlevel=70, maxlevel=77, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A Oooh, Shinies!|QID|11130|M|65.4,69.0|Z|1955; Shattrath City|LVL|70|N|From Griftah.|
A Tuskin' Raiders|QID|11164|M|71.0,69.0|Z|1942; Ghostlands|LVL|70|N|From Prigmon. (location: wiki revision 3192378)|
A Blood of the Warlord|QID|11178|U|33102|Z|333; Zul'Aman|LVL|68|N|Starts from the item Blood of Zul'jin. (zone only: the wiki's Blood of Zul'jin page names where it drops, with no point)|
D Enter Zul'Aman|M|77.0,64.0|Z|1942; Ghostlands|N|The entrance to Zul'Aman (Southeastern Ghostlands). (location: Warcraft Wiki, Zul'Aman (BC Classic))|
C Oooh, Shinies!|QID|11130|LVL|70|Z|333; Zul'Aman|N|Griftah wants you to take Griftah's Note to Budd in the Ghostlands, just outside of Zul'Aman.|
T Oooh, Shinies!|QID|11130|M|70.6,67.8|Z|1942; Ghostlands|LVL|70|N|To Budd Nedreck.|
A Promises, Promises...|QID|11132|PRE|11130|M|70.6,67.8|Z|1942; Ghostlands|LVL|70|N|From Budd Nedreck.|
C Promises, Promises...|QID|11132|QO|1|Z|333; Zul'Aman|LVL|70|N|Budd's Map of Zul'Aman. No exact spot on the wiki. Comes from The Map of Zul'Aman. The Map of Zul'Aman is a map of Zul'Aman found on Nalorakk's platform.|
T Promises, Promises...|QID|11132|M|70.6,67.8|Z|1942; Ghostlands|LVL|70|N|To Budd Nedreck.|
C Tuskin' Raiders|QID|11164|QO|1|L|33106 10|Z|333; Zul'Aman|LVL|70|N|Forest Troll Tusk (10). Inside Zul'Aman.|
T Tuskin' Raiders|QID|11164|M|71.0,69.0|Z|1942; Ghostlands|LVL|70|N|To Prigmon. (location: wiki revision 3192378)|
A A Troll Among Trolls|QID|11165|PRE|11164|M|71.0,69.0|Z|1942; Ghostlands|LVL|70|N|From Prigmon. (location: wiki revision 3192378)|
C A Troll Among Trolls|QID|11165|LVL|70|Z|333; Zul'Aman|N|Prigmon has tasked you with locating and assisting his cousin Zungam, somewhere within .|
T A Troll Among Trolls|QID|11165|M|67.4,37.7|Z|1942; Ghostlands|LVL|70|N|To Zungam. No exact spot on the wiki. Zungam is a jungle troll found in a hut past the first lynx pulls as you head toward Halazzi. (location: cmangos/tbc-db spawn of npc 23897)|
A X Marks... Your Doom!|QID|11166|PRE|11132|M|70.6,67.8|Z|1942; Ghostlands|LVL|70|N|From Budd Nedreck.|
C X Marks... Your Doom!|QID|11166|QO|1|M|60.2,23.5|Z|1942; Ghostlands|LVL|70|N|Examine Halazzi's chamber No coordinates on the wiki; the quest is in Ghostlands. (location: cmangos/tbc-db spawn of npc 23815)|
C X Marks... Your Doom!|QID|11166|QO|2|M|55.3,73.3|Z|1942; Ghostlands|LVL|70|N|Examine Jan'alai's platform No coordinates on the wiki; the quest is in Ghostlands. (location: cmangos/tbc-db spawn of npc 23813)|
C X Marks... Your Doom!|QID|11166|QO|3|M|35.7,26.2|Z|1942; Ghostlands|LVL|70|N|Examine Akil'zon's platform No coordinates on the wiki; the quest is in Ghostlands. (location: cmangos/tbc-db spawn of npc 23814)|
T X Marks... Your Doom!|QID|11166|M|70.6,67.8|Z|1942; Ghostlands|LVL|70|N|To Budd Nedreck.|
A Hex Lord? Hah!|QID|11171|PRE|11166|M|70.6,67.8|Z|1942; Ghostlands|LVL|70|N|From Budd Nedreck.|
C Hex Lord? Hah!|QID|11171|QO|1|T|Hex Lord Malacrass (BC Classic)|Z|333; Zul'Aman|LVL|70|N|Hex Lord Malacrass slain. Inside Zul'Aman.|
T Blood of the Warlord|QID|11178|M|70.6,67.8|Z|1942; Ghostlands|LVL|68|N|To Budd Nedreck.|
A Playin' With Dolls|QID|11195|PRE|11165|M|67.4,37.7|Z|333; Zul'Aman|LVL|70|N|From Zungam. No exact spot on the wiki. Zungam is a jungle troll found in a hut past the first lynx pulls as you head toward Halazzi. (location: cmangos/tbc-db spawn of npc 23897)|
T Hex Lord? Hah!|QID|11171|M|70.6,67.8|Z|1942; Ghostlands|LVL|70|N|To Budd Nedreck.|
T Playin' With Dolls|QID|11195|M|65.4,69.0|Z|1955; Shattrath City|LVL|70|N|To Griftah.|
A Undercover Sister|QID|11163|PRE|11178|M|70.5,68.3|Z|1942; Ghostlands|LVL|70|N|From Donna Brascoe. No coordinates on the wiki. (location: cmangos/tbc-db spawn of npc 23858)|
T Undercover Sister|QID|11163|M|70.5,68.3|Z|1942; Ghostlands|LVL|70|N|To Donna Brascoe. No exact spot on the wiki. Report to Donna Brascoe to collect a reward for your heroism in Zul'Aman. (location: cmangos/tbc-db spawn of npc 23858)|
]==] })
R({ id="dungeon:tbc:battle-for-mount-hyjal", name="Battle for Mount Hyjal", type="Dungeons", folder="Burning Crusade Raids", folderOrder=3, instance="Raid", zone=1446, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="CompletionRoute", text=[==[
A The Vials of Eternity|QID|10445|M|64.1,49.4|Z|1446; Tanaris|N|From Soridormi. (location: Blizzard map data for Caverns of Time; Arazmodu's own page has no point)|
C The Vials of Eternity|QID|10445|QO|1|Z|334; Tempest Keep|N|Kael's Vial Remnant. No exact spot on the wiki. Comes from Kael'thas Sunstrider. The wiki lists Kael'thas Sunstrider at The Tempest Bridge, Tempest Keep.|
C The Vials of Eternity|QID|10445|QO|2|Z|332; Serpentshrine Cavern|N|Vashj's Vial Remnant. No exact spot on the wiki. Soridormi at Caverns of Time wants you to retrieve Vashj's Vial Remnant from Lady Vashj at Coilfang Reservoir and Kael's Vial Remnant from Kael'thas Sunstrider at Tempest Keep.|
T The Vials of Eternity|QID|10445|M|57.9,55.9|Z|1446; Tanaris|N|To Soridormi. No exact spot on the wiki. Soridormi at Caverns of Time wants you to retrieve Vashj's Vial Remnant from Lady Vashj at Coilfang Reservoir and Kael's Vial Remnant from Kael'thas Sunstrider at Tempest Keep. (location: cmangos/tbc-db spawn of npc 19935)|
A Defender's Pledge|QID|10460|PRE|10445|Z|329; Hyjal Summit|N|From Soridormi. No coordinates on the wiki; the quest is in Hyjal Summit.|
T Defender's Pledge|QID|10460|Z|329; Hyjal Summit|N|To Soridormi. No coordinates on the wiki; the quest is in Hyjal Summit.|
A Champion's Pledge|QID|10462|PRE|10445|Z|329; Hyjal Summit|N|From Soridormi. No coordinates on the wiki; the quest is in Hyjal Summit.|
T Champion's Pledge|QID|10462|Z|329; Hyjal Summit|N|To Soridormi. No coordinates on the wiki; the quest is in Hyjal Summit.|
A Defender's Vow|QID|10467|PRE|10460|Z|329; Hyjal Summit|N|From Soridormi. No coordinates on the wiki; the quest is in Hyjal Summit.|
T Defender's Vow|QID|10467|Z|329; Hyjal Summit|N|To Soridormi. No exact spot on the wiki. Bring your Band of Eternity to Soridormi at the Caverns of Time after obtaining Honored reputation with the Scale of the Sands.|
A Champion's Vow|QID|10466|PRE|10462|Z|329; Hyjal Summit|N|From Soridormi. No coordinates on the wiki; the quest is in Hyjal Summit.|
A Defender's Oath|QID|10471|PRE|10467|Z|329; Hyjal Summit|N|From Soridormi. No coordinates on the wiki; the quest is in Hyjal Summit.|
D Enter Battle for Mount Hyjal|M|57.4,50.1|Z|1446; Tanaris|N|The entrance to Battle for Mount Hyjal (Caverns of Time, Tanaris). (location: Blizzard Map table, where a ghost returns to the instance)|
C Champion's Vow|QID|10466|QO|1|U|29298|Z|329; Hyjal Summit|N|The Scale of the Sands (Honored). Inside Battle for Mount Hyjal.|
C Defender's Oath|QID|10471|QO|1|U|29295|Z|329; Hyjal Summit|N|The Scale of the Sands (). Inside Battle for Mount Hyjal.|
T Champion's Vow|QID|10466|Z|329; Hyjal Summit|N|To Soridormi. No exact spot on the wiki. Bring your Band of Eternity to Soridormi at the Caverns of Time after obtaining Honored reputation with the Scale of the Sands.|
T Defender's Oath|QID|10471|Z|329; Hyjal Summit|N|To Soridormi. No exact spot on the wiki. Bring your Band of Eternity to Soridormi at the Caverns of Time after obtaining Revered reputation with the Scale of the Sands.|
A Champion's Oath|QID|10470|PRE|10466|Z|329; Hyjal Summit|N|From Soridormi. No coordinates on the wiki; the quest is in Hyjal Summit.|
A Champion's Covenant|QID|10474|PRE|10466|Z|329; Hyjal Summit|N|From Soridormi. No coordinates on the wiki; the quest is in Hyjal Summit.|
D Enter Battle for Mount Hyjal again|M|57.4,50.1|Z|1446; Tanaris|N|The entrance to Battle for Mount Hyjal (Caverns of Time, Tanaris). (location: Blizzard Map table, where a ghost returns to the instance)|
C Champion's Oath|QID|10470|QO|1|U|29299|Z|329; Hyjal Summit|N|The Scale of the Sands (Revered). Inside Battle for Mount Hyjal.|
C Champion's Covenant|QID|10474|QO|1|U|29300|Z|329; Hyjal Summit|N|The Scale of the Sands (Exalted). Inside Battle for Mount Hyjal.|
T Champion's Oath|QID|10470|Z|329; Hyjal Summit|N|To Soridormi. No exact spot on the wiki. Bring your Band of Eternity to Soridormi at the Caverns of Time after obtaining Revered reputation with the Scale of the Sands.|
T Champion's Covenant|QID|10474|Z|329; Hyjal Summit|N|To Soridormi. No exact spot on the wiki. Bring your Band of Eternity to Soridormi at the Caverns of Time after obtaining Exalted reputation with the Scale of the Sands.|
A Defender's Covenant|QID|10475|PRE|10471|Z|329; Hyjal Summit|N|From Soridormi. No coordinates on the wiki; the quest is in Hyjal Summit.|
T Defender's Covenant|QID|10475|Z|329; Hyjal Summit|N|To Soridormi. No exact spot on the wiki. Bring your Band of Eternity to Soridormi at the Caverns of Time after obtaining Exalted reputation with the Scale of the Sands.|
]==] })
