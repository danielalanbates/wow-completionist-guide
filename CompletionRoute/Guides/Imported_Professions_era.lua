-- Completionist's Guide :: Imported_Professions_era.lua - GENERATED 2026-11-27 by tools/wiki/gen_professions.py
-- Trainer locations, rank gates, recipe sources, reagent sources and fishing locations are derived from
-- Warcraft Wiki, https://warcraft.wiki.gg, by its contributors, licensed under CC BY-SA 4.0
-- (https://creativecommons.org/licenses/by-sa/4.0/). This data file is shared under the same licence;
-- see Guides/WIKI_DATA_LICENSE.md. Page histories (authors) are on each wiki page.
-- Recipe membership, skill thresholds, reagents and dig sites: Blizzard client tables via wago.tools (facts only).
local _, NS = ...
if NS.flavor ~= "era" or NS.isForever then return end
local R = NS.Guide.Register

R({ id="prof:era:Cooking:1:Alliance", name="Cooking 1-75 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=75, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice Cooking|RECIPE|2550|ALT|1426,47.5,52.3,Gremlock Pilsnor;1426,68.4,54.3,Cook Ghilm;1429,44.2,66.0,Tomas;1433,22.8,43.8,Crystal Boughman;1453,74.3,37.2,Stephen Ryback;1455,60.0,36.0,Daryl Riknussun;1438,56.6,53.6,Zarrin;1445,66.8,45.2,Craig Nollward;1457,49.2,21.2,Alegorn|
M Charred Wolf Meat|SKILL|Cooking;63|SPELL|2538|COUNT|68|N|About 68 crafts (estimated from the skill colours). 68 Stringy Wolf Meat (This item drops from most wolves under level 20.)|
= Train Boiled Clams|RECIPE|6499|ALT|1426,47.5,52.3,Gremlock Pilsnor;1426,68.4,54.3,Cook Ghilm;1429,44.2,66.0,Tomas;1433,22.8,43.8,Crystal Boughman;1453,74.3,37.2,Stephen Ryback;1455,60.0,36.0,Daryl Riknussun;1438,56.6,53.6,Zarrin;1445,66.8,45.2,Craig Nollward;1457,49.2,21.2,Alegorn|
M Boiled Clams|SKILL|Cooking;75|SPELL|6499|COUNT|12|N|About 12 crafts (estimated from the skill colours). 12 Clam Meat (This meat can be found in Giant Clams under the water as well as on creatures under level 30 that live near the sea.); 12 Refreshing Spring Water (This item can also be purchased from vendors throughout the world, dropped by low-level mobs, found in Water Barrels in starting zones, or obtained...)|
]==] })

R({ id="prof:era:Cooking:2:Alliance", name="Cooking 75-150 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=75, skillMax=150, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman Cooking|RECIPE|3102|ALT|1426,47.5,52.3,Gremlock Pilsnor;1426,68.4,54.3,Cook Ghilm;1429,44.2,66.0,Tomas;1433,22.8,43.8,Crystal Boughman;1453,74.3,37.2,Stephen Ryback;1455,60.0,36.0,Daryl Riknussun;1438,56.6,53.6,Zarrin;1445,66.8,45.2,Craig Nollward;1457,49.2,21.2,Alegorn|N|On Classic some small-town trainers stop at a lower rank; the wiki table no longer says which, so if this one cannot teach it, try a city trainer.|
= Train Coyote Steak|RECIPE|2541|ALT|1426,47.5,52.3,Gremlock Pilsnor;1426,68.4,54.3,Cook Ghilm;1429,44.2,66.0,Tomas;1433,22.8,43.8,Crystal Boughman;1453,74.3,37.2,Stephen Ryback;1455,60.0,36.0,Daryl Riknussun;1438,56.6,53.6,Zarrin;1445,66.8,45.2,Craig Nollward;1457,49.2,21.2,Alegorn|
M Coyote Steak|SKILL|Cooking;108|SPELL|2541|COUNT|39|N|About 39 crafts (estimated from the skill colours). 39 Coyote Meat (Coyote Meat drops from mobs in Westfall)|
= Train Crab Cake|RECIPE|2544|ALT|1426,47.5,52.3,Gremlock Pilsnor;1426,68.4,54.3,Cook Ghilm;1429,44.2,66.0,Tomas;1433,22.8,43.8,Crystal Boughman;1453,74.3,37.2,Stephen Ryback;1455,60.0,36.0,Daryl Riknussun;1438,56.6,53.6,Zarrin;1445,66.8,45.2,Craig Nollward;1457,49.2,21.2,Alegorn|
B Mild Spices|L|2678 20|COUNT|20|N|This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.|
M Crab Cake|SKILL|Cooking;126|SPELL|2544|COUNT|20|N|About 20 crafts (estimated from the skill colours). 20 Crawler Meat (This meat is dropped by most Crabs in Ashenvale, Blackfathom Deeps, Darkshore, Desolace, Feralas, and Westfall.); 20 Mild Spices (This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.)|
= Train Goblin Deviled Clams|RECIPE|6500|ALT|1426,47.5,52.3,Gremlock Pilsnor;1426,68.4,54.3,Cook Ghilm;1429,44.2,66.0,Tomas;1433,22.8,43.8,Crystal Boughman;1453,74.3,37.2,Stephen Ryback;1455,60.0,36.0,Daryl Riknussun;1438,56.6,53.6,Zarrin;1445,66.8,45.2,Craig Nollward;1457,49.2,21.2,Alegorn|
B Hot Spices|L|2692 24|COUNT|24|N|They can be purchased from tradeskill and cooking vendors.|
M Goblin Deviled Clams|SKILL|Cooking;150|SPELL|6500|COUNT|24|N|About 24 crafts (estimated from the skill colours). 24 Tangy Clam Meat (Tangy Clam Meat is a crafting reagent can be found inside Thick-Shelled Clam and looted from Giant Clams.); 24 Hot Spices (They can be purchased from tradeskill and cooking vendors.)|
]==] })

R({ id="prof:era:Cooking:3:Alliance", name="Cooking 150-225 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=150, skillMax=225, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
B Expert Cookbook|L|16072 1|RECIPE|3413|N|Sold by: Shandrina at Silverwind Refuge in Ashenvale (wiki: Expert Cookbook). Needs Cooking skill 125.|
U Read Expert Cookbook|U|16072|RECIPE|3413|N|Teaches Expert Cooking.|
B Hot Spices|L|2692 57|COUNT|57|N|They can be purchased from tradeskill and cooking vendors.|
M Goblin Deviled Clams|SKILL|Cooking;191|SPELL|6500|COUNT|57|N|About 57 crafts (estimated from the skill colours). 57 Tangy Clam Meat (Tangy Clam Meat is a crafting reagent can be found inside Thick-Shelled Clam and looted from Giant Clams.); 57 Hot Spices (They can be purchased from tradeskill and cooking vendors.)|
B Recipe: Soothing Turtle Bisque|L|3737 1|RECIPE|3400|N|The Recipe: Soothing Turtle Bisque was a quest reward from Soothing Turtle Bisque (quest).|
B Soothing Spices|L|3713 25|COUNT|25|N|They can be purchased from tradeskill and cooking vendors.|
M Soothing Turtle Bisque|SKILL|Cooking;216|SPELL|3400|COUNT|25|N|About 25 crafts (estimated from the skill colours). 25 Turtle Meat (Turtle Meat drops from turtles in Alterac Mountains, Azshara, Blackfathom Deeps, Dustwallow Marsh, Hillsbrad Foothills, Maraudon, Old Hillsbrad...); 25 Soothing Spices (They can be purchased from tradeskill and cooking vendors.)|
= Train Spider Sausage|RECIPE|21175|ALT|1426,47.5,52.3,Gremlock Pilsnor;1426,68.4,54.3,Cook Ghilm;1429,44.2,66.0,Tomas;1433,22.8,43.8,Crystal Boughman;1453,74.3,37.2,Stephen Ryback;1455,60.0,36.0,Daryl Riknussun;1438,56.6,53.6,Zarrin;1445,66.8,45.2,Craig Nollward;1457,49.2,21.2,Alegorn|
M Spider Sausage|SKILL|Cooking;225|SPELL|21175|COUNT|9|N|About 9 crafts (estimated from the skill colours). 18 White Spider Meat (White Spider Meat can be looted from spiders in most zones of the Eastern Kingdoms and Kalimdor.)|
]==] })

R({ id="prof:era:Cooking:4:Alliance", name="Cooking 225-300 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=225, skillMax=300, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
A Clamlette Surprise|QID|6610|M|52.7,28.0|Z|1446|FACTION|Alliance|N|From Dirge Quikcleave.|
C Clamlette Surprise|QID|6610|QO|1|N|Giant Egg (10)|
C Clamlette Surprise|QID|6610|QO|2|N|Zesty Clam Meat (10)|
C Clamlette Surprise|QID|6610|QO|3|N|Fine Aged Cheddar (20)|
T Clamlette Surprise|QID|6610|M|52.7,28.0|Z|1446|FACTION|Alliance|N|To Dirge Quikcleave.|
N Artisan Cooking reward|RECIPE|18260|N|The quest above teaches this rank on this client.|
M Spider Sausage|SKILL|Cooking;251|SPELL|21175|COUNT|28|N|About 28 crafts (estimated from the skill colours). 56 White Spider Meat (White Spider Meat can be looted from spiders in most zones of the Eastern Kingdoms and Kalimdor.)|
B Recipe: Spotted Yellowtail|L|13939 1|RECIPE|18238|N|The Recipe: Spotted Yellowtail was purchased from Gikkix in Tanaris.|
M Spotted Yellowtail|SKILL|Cooking;276|SPELL|18238|COUNT|27|N|About 27 crafts (estimated from the skill colours). 27 Raw Spotted Yellowtail (Raw Spotted Yellowtail can be fished from saltwater (Especially Tanaris) , and can also be looted from most level 41-52 humanoid monsters.)|
B Recipe: Poached Sunscale Salmon|L|13946 1|RECIPE|18244|N|The Recipe: Poached Sunscale Salmon was purchased from Gikkix in Tanaris.|
M Poached Sunscale Salmon|SKILL|Cooking;300|SPELL|18244|COUNT|26|N|About 26 crafts (estimated from the skill colours). 26 Raw Sunscale Salmon (They can also be found in Winterspring and Eastern and Western Plaguelands.)|
]==] })

R({ id="prof:era:Cooking:1:Horde", name="Cooking 1-75 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=75, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice Cooking|RECIPE|2550|ALT|1417,69.2,34.4,Slagg;1434,31.4,28.0,Mudduk;1458,62.8,44.2,Eunice Burch;1412,45.3,68.7,Pyall Silentstride;1413,55.3,31.8,Duhng;1456,51.0,53.0,Aska Mistrunner|
M Charred Wolf Meat|SKILL|Cooking;63|SPELL|2538|COUNT|68|N|About 68 crafts (estimated from the skill colours). 68 Stringy Wolf Meat (This item drops from most wolves under level 20.)|
= Train Boiled Clams|RECIPE|6499|ALT|1417,69.2,34.4,Slagg;1434,31.4,28.0,Mudduk;1458,62.8,44.2,Eunice Burch;1412,45.3,68.7,Pyall Silentstride;1413,55.3,31.8,Duhng;1456,51.0,53.0,Aska Mistrunner|
M Boiled Clams|SKILL|Cooking;75|SPELL|6499|COUNT|12|N|About 12 crafts (estimated from the skill colours). 12 Clam Meat (This meat can be found in Giant Clams under the water as well as on creatures under level 30 that live near the sea.); 12 Refreshing Spring Water (This item can also be purchased from vendors throughout the world, dropped by low-level mobs, found in Water Barrels in starting zones, or obtained...)|
]==] })

R({ id="prof:era:Cooking:2:Horde", name="Cooking 75-150 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=75, skillMax=150, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman Cooking|RECIPE|3102|ALT|1417,69.2,34.4,Slagg;1434,31.4,28.0,Mudduk;1458,62.8,44.2,Eunice Burch;1412,45.3,68.7,Pyall Silentstride;1413,55.3,31.8,Duhng;1456,51.0,53.0,Aska Mistrunner|N|On Classic some small-town trainers stop at a lower rank; the wiki table no longer says which, so if this one cannot teach it, try a city trainer.|
= Train Coyote Steak|RECIPE|2541|ALT|1417,69.2,34.4,Slagg;1434,31.4,28.0,Mudduk;1458,62.8,44.2,Eunice Burch;1412,45.3,68.7,Pyall Silentstride;1413,55.3,31.8,Duhng;1456,51.0,53.0,Aska Mistrunner|
M Coyote Steak|SKILL|Cooking;108|SPELL|2541|COUNT|39|N|About 39 crafts (estimated from the skill colours). 39 Coyote Meat (Coyote Meat drops from mobs in Westfall)|
= Train Crab Cake|RECIPE|2544|ALT|1417,69.2,34.4,Slagg;1434,31.4,28.0,Mudduk;1458,62.8,44.2,Eunice Burch;1412,45.3,68.7,Pyall Silentstride;1413,55.3,31.8,Duhng;1456,51.0,53.0,Aska Mistrunner|
B Mild Spices|L|2678 20|COUNT|20|N|This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.|
M Crab Cake|SKILL|Cooking;126|SPELL|2544|COUNT|20|N|About 20 crafts (estimated from the skill colours). 20 Crawler Meat (This meat is dropped by most Crabs in Ashenvale, Blackfathom Deeps, Darkshore, Desolace, Feralas, and Westfall.); 20 Mild Spices (This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.)|
= Train Goblin Deviled Clams|RECIPE|6500|ALT|1417,69.2,34.4,Slagg;1434,31.4,28.0,Mudduk;1458,62.8,44.2,Eunice Burch;1412,45.3,68.7,Pyall Silentstride;1413,55.3,31.8,Duhng;1456,51.0,53.0,Aska Mistrunner|
B Hot Spices|L|2692 24|COUNT|24|N|They can be purchased from tradeskill and cooking vendors.|
M Goblin Deviled Clams|SKILL|Cooking;150|SPELL|6500|COUNT|24|N|About 24 crafts (estimated from the skill colours). 24 Tangy Clam Meat (Tangy Clam Meat is a crafting reagent can be found inside Thick-Shelled Clam and looted from Giant Clams.); 24 Hot Spices (They can be purchased from tradeskill and cooking vendors.)|
]==] })

R({ id="prof:era:Cooking:3:Horde", name="Cooking 150-225 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=150, skillMax=225, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
B Expert Cookbook|L|16072 1|RECIPE|3413|ALT|1443,26.0,70.0,Wulan|N|Sold by: Wulan at Shadowprey Village in Desolace (wiki: Expert Cookbook). Needs Cooking skill 125.|
U Read Expert Cookbook|U|16072|RECIPE|3413|N|Teaches Expert Cooking.|
B Hot Spices|L|2692 57|COUNT|57|N|They can be purchased from tradeskill and cooking vendors.|
M Goblin Deviled Clams|SKILL|Cooking;191|SPELL|6500|COUNT|57|N|About 57 crafts (estimated from the skill colours). 57 Tangy Clam Meat (Tangy Clam Meat is a crafting reagent can be found inside Thick-Shelled Clam and looted from Giant Clams.); 57 Hot Spices (They can be purchased from tradeskill and cooking vendors.)|
B Recipe: Soothing Turtle Bisque|L|3737 1|RECIPE|3400|N|The Recipe: Soothing Turtle Bisque was a quest reward from Soothing Turtle Bisque (quest).|
B Soothing Spices|L|3713 25|COUNT|25|N|They can be purchased from tradeskill and cooking vendors.|
M Soothing Turtle Bisque|SKILL|Cooking;216|SPELL|3400|COUNT|25|N|About 25 crafts (estimated from the skill colours). 25 Turtle Meat (Turtle Meat drops from turtles in Alterac Mountains, Azshara, Blackfathom Deeps, Dustwallow Marsh, Hillsbrad Foothills, Maraudon, Old Hillsbrad...); 25 Soothing Spices (They can be purchased from tradeskill and cooking vendors.)|
= Train Spider Sausage|RECIPE|21175|ALT|1417,69.2,34.4,Slagg;1434,31.4,28.0,Mudduk;1458,62.8,44.2,Eunice Burch;1412,45.3,68.7,Pyall Silentstride;1413,55.3,31.8,Duhng;1456,51.0,53.0,Aska Mistrunner|
M Spider Sausage|SKILL|Cooking;225|SPELL|21175|COUNT|9|N|About 9 crafts (estimated from the skill colours). 18 White Spider Meat (White Spider Meat can be looted from spiders in most zones of the Eastern Kingdoms and Kalimdor.)|
]==] })

R({ id="prof:era:Cooking:4:Horde", name="Cooking 225-300 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=225, skillMax=300, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
A Clamlette Surprise|QID|6610|M|52.7,28.0|Z|1446|FACTION|Horde|N|From Dirge Quikcleave.|
C Clamlette Surprise|QID|6610|QO|1|N|Giant Egg (10)|
C Clamlette Surprise|QID|6610|QO|2|N|Zesty Clam Meat (10)|
C Clamlette Surprise|QID|6610|QO|3|N|Fine Aged Cheddar (20)|
T Clamlette Surprise|QID|6610|M|52.7,28.0|Z|1446|FACTION|Horde|N|To Dirge Quikcleave.|
N Artisan Cooking reward|RECIPE|18260|N|The quest above teaches this rank on this client.|
M Spider Sausage|SKILL|Cooking;251|SPELL|21175|COUNT|28|N|About 28 crafts (estimated from the skill colours). 56 White Spider Meat (White Spider Meat can be looted from spiders in most zones of the Eastern Kingdoms and Kalimdor.)|
B Recipe: Spotted Yellowtail|L|13939 1|RECIPE|18238|N|The Recipe: Spotted Yellowtail was purchased from Gikkix in Tanaris.|
M Spotted Yellowtail|SKILL|Cooking;276|SPELL|18238|COUNT|27|N|About 27 crafts (estimated from the skill colours). 27 Raw Spotted Yellowtail (Raw Spotted Yellowtail can be fished from saltwater (Especially Tanaris) , and can also be looted from most level 41-52 humanoid monsters.)|
B Recipe: Poached Sunscale Salmon|L|13946 1|RECIPE|18244|N|The Recipe: Poached Sunscale Salmon was purchased from Gikkix in Tanaris.|
M Poached Sunscale Salmon|SKILL|Cooking;300|SPELL|18244|COUNT|26|N|About 26 crafts (estimated from the skill colours). 26 Raw Sunscale Salmon (They can also be found in Winterspring and Eastern and Western Plaguelands.)|
]==] })

R({ id="prof:era:Fishing:1:Alliance", name="Fishing 1-75 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=75, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice Fishing|RECIPE|7620|ALT|1429,47.5,62.3,Lee Brown;1426,35.5,40.3,Paxton Ganter;1432,40.6,39.5,Warg Deepwater;1433,27.7,55.1,Matthew Hooper;1437,8.1,58.5,Harold Riggs;1453,45.8,58.2,Arnold Leland;1455,48.5,6.5,Grimnur Stonebrand;1434,27.5,77.1,Myizz Luckycatch;1438,55.9,93.5,Androl Oakhand;1444,45.2,41.4,Brannock;1457,47.7,56.7,Astaia|
N Get a Fishing Pole|N|Sold by general goods and fishing supply vendors; a pole is optional for the first casts (wiki: Fishing Poles).|
R Dun Morogh|Z|1426; Dun Morogh|N|Fishing locations: 100% catch at skill 25.|
M Fish in Dun Morogh|SKILL|Fishing;75|Z|1426; Dun Morogh|N|Catches here: Raw Brilliant Smallfish, Raw Longjaw Mud Snapper, Arctic Char, Cold Water Fishing. Also works: Elwynn Forest, Ironforge.|
]==] })

R({ id="prof:era:Fishing:2:Alliance", name="Fishing 75-150 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=75, skillMax=150, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman Fishing|RECIPE|7731|ALT|1429,47.5,62.3,Lee Brown;1426,35.5,40.3,Paxton Ganter;1432,40.6,39.5,Warg Deepwater;1433,27.7,55.1,Matthew Hooper;1437,8.1,58.5,Harold Riggs;1453,45.8,58.2,Arnold Leland;1455,48.5,6.5,Grimnur Stonebrand;1434,27.5,77.1,Myizz Luckycatch;1438,55.9,93.5,Androl Oakhand;1444,45.2,41.4,Brannock;1457,47.7,56.7,Astaia|N|On Classic some small-town trainers stop at a lower rank; the wiki table no longer says which, so if this one cannot teach it, try a city trainer.|
R Azshara|Z|1447; Azshara|N|Fishing locations: 100% catch at skill 75.|
M Fish in Azshara|SKILL|Fishing;150|Z|1447; Azshara|N|Catches here: Oily Blackmouth, Raw Longjaw Mud Snapper, Raw Rainbow Fin Albacore, Raw Slitherskin Mackerel, Raw Sagefish. Also works: Darkshore, Darnassus.|
]==] })

R({ id="prof:era:Fishing:3:Alliance", name="Fishing 150-225 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=150, skillMax=225, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
B Expert Fishing - The Bass and You|L|16083 1|RECIPE|7732|N|Sold by: Old Man Heming in Booty Bay (wiki: Expert Fishing - The Bass and You). Needs Fishing skill 125.|
U Read Expert Fishing - The Bass and You|U|16083|RECIPE|7732|N|Teaches Expert Fishing.|
R Arathi Highlands|Z|1417; Arathi Highlands|N|Fishing locations: 100% catch at skill 150.|
M Fish in Arathi Highlands|SKILL|Fishing;225|Z|1417; Arathi Highlands|N|Catches here: Firefin Snapper, Oily Blackmouth, Raw Bristle Whisker Catfish, Raw Mithril Head Trout, Raw Greater Sagefish. Also works: Ashenvale, Duskwood.|
]==] })

R({ id="prof:era:Fishing:4:Alliance", name="Fishing 225-300 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=225, skillMax=300, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
A Nat Pagle, Angler Extreme|QID|6607|M|58.6,60.2|Z|1445|FACTION|Alliance|N|From Nat Pagle.|
C Nat Pagle, Angler Extreme|QID|6607|QO|1|N|Feralas Ahi|
C Nat Pagle, Angler Extreme|QID|6607|QO|2|N|Misty Reed Mahi Mahi|
C Nat Pagle, Angler Extreme|QID|6607|QO|3|N|Sar'theris Striker|
C Nat Pagle, Angler Extreme|QID|6607|QO|4|N|Savage Coast Blue Sailfin|
T Nat Pagle, Angler Extreme|QID|6607|M|58.6,60.2|Z|1445|FACTION|Alliance|N|To Nat Pagle.|
N Artisan Fishing reward|RECIPE|18248|N|The quest above teaches this rank on this client.|
R Desolace|Z|1443; Desolace|N|Fishing locations: 100% catch at skill 225.|
M Fish in Desolace|SKILL|Fishing;300|Z|1443; Desolace|N|Catches here: Oily Blackmouth, Firefin Snapper, Raw Bristle Whisker Catfish, Raw Mithril Head Trout, Raw Rockscale Cod. Also works: Dustwallow Marsh, The Hinterlands.|
]==] })

R({ id="prof:era:Fishing:1:Horde", name="Fishing 1-75 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=75, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice Fishing|RECIPE|7620|ALT|1434,27.5,77.1,Myizz Luckycatch;1420,66.8,50.2,Clyde Kellen;1425,80.4,81.5,Katoom the Angler;1458,80.9,31.2,Armand Cromwell;1411,53.2,81.5,Lau'Tiki;1412,44.2,61.4,Uthan Stillwater;1440,10.9,33.7,Kil'Hiwana;1443,22.8,72.4,Lui'Mala;1454,70.2,28.8,Lumak;1456,56.1,47.0,Kah Mistrunner|
N Get a Fishing Pole|N|Sold by general goods and fishing supply vendors; a pole is optional for the first casts (wiki: Fishing Poles).|
R Durotar|Z|1411; Durotar|N|Fishing locations: 100% catch at skill 25.|
M Fish in Durotar|SKILL|Fishing;75|Z|1411; Durotar|N|Catches here: Raw Brilliant Smallfish, Raw Longjaw Mud Snapper, Raw Slitherskin Mackerel. Also works: Mulgore, Tirisfal Glades.|
]==] })

R({ id="prof:era:Fishing:2:Horde", name="Fishing 75-150 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=75, skillMax=150, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman Fishing|RECIPE|7731|ALT|1434,27.5,77.1,Myizz Luckycatch;1420,66.8,50.2,Clyde Kellen;1425,80.4,81.5,Katoom the Angler;1458,80.9,31.2,Armand Cromwell;1411,53.2,81.5,Lau'Tiki;1412,44.2,61.4,Uthan Stillwater;1440,10.9,33.7,Kil'Hiwana;1443,22.8,72.4,Lui'Mala;1454,70.2,28.8,Lumak;1456,56.1,47.0,Kah Mistrunner|N|On Classic some small-town trainers stop at a lower rank; the wiki table no longer says which, so if this one cannot teach it, try a city trainer.|
R Azshara|Z|1447; Azshara|N|Fishing locations: 100% catch at skill 75.|
M Fish in Azshara|SKILL|Fishing;150|Z|1447; Azshara|N|Catches here: Oily Blackmouth, Raw Longjaw Mud Snapper, Raw Rainbow Fin Albacore, Raw Slitherskin Mackerel, Raw Sagefish. Also works: Orgrimmar, Silverpine Forest.|
]==] })

R({ id="prof:era:Fishing:3:Horde", name="Fishing 150-225 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=150, skillMax=225, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
B Expert Fishing - The Bass and You|L|16083 1|RECIPE|7732|N|Sold by: Old Man Heming in Booty Bay (wiki: Expert Fishing - The Bass and You). Needs Fishing skill 125.|
U Read Expert Fishing - The Bass and You|U|16083|RECIPE|7732|N|Teaches Expert Fishing.|
R Arathi Highlands|Z|1417; Arathi Highlands|N|Fishing locations: 100% catch at skill 150.|
M Fish in Arathi Highlands|SKILL|Fishing;225|Z|1417; Arathi Highlands|N|Catches here: Firefin Snapper, Oily Blackmouth, Raw Bristle Whisker Catfish, Raw Mithril Head Trout, Raw Greater Sagefish. Also works: Ashenvale, Duskwood.|
]==] })

R({ id="prof:era:Fishing:4:Horde", name="Fishing 225-300 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=225, skillMax=300, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
A Nat Pagle, Angler Extreme|QID|6607|M|58.6,60.2|Z|1445|FACTION|Horde|N|From Nat Pagle.|
C Nat Pagle, Angler Extreme|QID|6607|QO|1|N|Feralas Ahi|
C Nat Pagle, Angler Extreme|QID|6607|QO|2|N|Misty Reed Mahi Mahi|
C Nat Pagle, Angler Extreme|QID|6607|QO|3|N|Sar'theris Striker|
C Nat Pagle, Angler Extreme|QID|6607|QO|4|N|Savage Coast Blue Sailfin|
T Nat Pagle, Angler Extreme|QID|6607|M|58.6,60.2|Z|1445|FACTION|Horde|N|To Nat Pagle.|
N Artisan Fishing reward|RECIPE|18248|N|The quest above teaches this rank on this client.|
R Desolace|Z|1443; Desolace|N|Fishing locations: 100% catch at skill 225.|
M Fish in Desolace|SKILL|Fishing;300|Z|1443; Desolace|N|Catches here: Oily Blackmouth, Firefin Snapper, Raw Bristle Whisker Catfish, Raw Mithril Head Trout, Raw Rockscale Cod. Also works: Dustwallow Marsh, The Hinterlands.|
]==] })

R({ id="prof:era:FirstAid:1:Alliance", name="First Aid 1-75 (Alliance)", type="Professions", folder="First Aid", prof="First Aid", skillMin=1, skillMax=75, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice First Aid|RECIPE|3273|ALT|1426,40.1,54.3,Thamner Pol;1429,43.4,65.6,Michelle Belle;1437,10.8,61.3,Fremal Doohickey;1455,54.9,58.5,Nissa Firestone;1438,55.3,56.8,Byancie;1445,67.6,48.8,Doctor Gustaf VanHowzen;1457,51.7,12.2,Dannelor|
M Linen Bandage|SKILL|First Aid;49|SPELL|3275|COUNT|59|N|About 59 crafts (estimated from the skill colours). 59 Linen Cloth (This item is a drop found on humanoids up to level ~15, and some undead such as the Plaguebone Pillager in the Dead Scar.)|
= Train Heavy Linen Bandage|RECIPE|3276|ALT|1426,40.1,54.3,Thamner Pol;1429,43.4,65.6,Michelle Belle;1437,10.8,61.3,Fremal Doohickey;1455,54.9,58.5,Nissa Firestone;1438,55.3,56.8,Byancie;1445,67.6,48.8,Doctor Gustaf VanHowzen;1457,51.7,12.2,Dannelor|
M Heavy Linen Bandage|SKILL|First Aid;75|SPELL|3276|COUNT|36|N|About 36 crafts (estimated from the skill colours). 72 Linen Cloth (This item is a drop found on humanoids up to level ~15, and some undead such as the Plaguebone Pillager in the Dead Scar.)|
]==] })

R({ id="prof:era:FirstAid:2:Alliance", name="First Aid 75-150 (Alliance)", type="Professions", folder="First Aid", prof="First Aid", skillMin=75, skillMax=150, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman First Aid|RECIPE|3274|ALT|1426,40.1,54.3,Thamner Pol;1429,43.4,65.6,Michelle Belle;1437,10.8,61.3,Fremal Doohickey;1455,54.9,58.5,Nissa Firestone;1438,55.3,56.8,Byancie;1445,67.6,48.8,Doctor Gustaf VanHowzen;1457,51.7,12.2,Dannelor|N|On Classic some small-town trainers stop at a lower rank; the wiki table no longer says which, so if this one cannot teach it, try a city trainer.|
M Heavy Linen Bandage|SKILL|First Aid;80|SPELL|3276|COUNT|11|N|About 11 crafts (estimated from the skill colours). 22 Linen Cloth (This item is a drop found on humanoids up to level ~15, and some undead such as the Plaguebone Pillager in the Dead Scar.)|
= Train Wool Bandage|RECIPE|3277|ALT|1426,40.1,54.3,Thamner Pol;1429,43.4,65.6,Michelle Belle;1437,10.8,61.3,Fremal Doohickey;1455,54.9,58.5,Nissa Firestone;1438,55.3,56.8,Byancie;1445,67.6,48.8,Doctor Gustaf VanHowzen;1457,51.7,12.2,Dannelor|
M Wool Bandage|SKILL|First Aid;127|SPELL|3277|COUNT|77|N|About 77 crafts (estimated from the skill colours). 77 Wool Cloth (Wool Cloth can be found as a drop from any number of low to mid-level humanoids.)|
= Train Heavy Wool Bandage|RECIPE|3278|ALT|1426,40.1,54.3,Thamner Pol;1429,43.4,65.6,Michelle Belle;1437,10.8,61.3,Fremal Doohickey;1455,54.9,58.5,Nissa Firestone;1438,55.3,56.8,Byancie;1445,67.6,48.8,Doctor Gustaf VanHowzen;1457,51.7,12.2,Dannelor|
M Heavy Wool Bandage|SKILL|First Aid;150|SPELL|3278|COUNT|35|N|About 35 crafts (estimated from the skill colours). 70 Wool Cloth (Wool Cloth can be found as a drop from any number of low to mid-level humanoids.)|
]==] })

R({ id="prof:era:FirstAid:3:Alliance", name="First Aid 150-225 (Alliance)", type="Professions", folder="First Aid", prof="First Aid", skillMin=150, skillMax=225, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
B Expert First Aid - Under Wraps|L|16084 1|RECIPE|7924|ALT|1417,27.0,58.8,Deneb Walker|N|Sold by: Deneb Walker at Stromgarde Keep in Arathi Highlands (wiki: Expert First Aid - Under Wraps). Needs First Aid skill 125.|
U Read Expert First Aid - Under Wraps|U|16084|RECIPE|7924|N|Teaches Expert First Aid.|
M Heavy Wool Bandage|SKILL|First Aid;162|SPELL|3278|COUNT|29|N|About 29 crafts (estimated from the skill colours). 58 Wool Cloth (Wool Cloth can be found as a drop from any number of low to mid-level humanoids.)|
= Train Silk Bandage|RECIPE|7928|ALT|1426,40.1,54.3,Thamner Pol;1429,43.4,65.6,Michelle Belle;1437,10.8,61.3,Fremal Doohickey;1455,54.9,58.5,Nissa Firestone;1438,55.3,56.8,Byancie;1445,67.6,48.8,Doctor Gustaf VanHowzen;1457,51.7,12.2,Dannelor|
M Silk Bandage|SKILL|First Aid;199|SPELL|7928|COUNT|87|N|About 87 crafts (estimated from the skill colours). 87 Silk Cloth|
B Manual: Heavy Silk Bandage|L|16112 1|RECIPE|7929|N|The Manual: Heavy Silk Bandage could be purchased|
M Heavy Silk Bandage|SKILL|First Aid;211|SPELL|7929|COUNT|21|N|About 21 crafts (estimated from the skill colours). 42 Silk Cloth|
B Manual: Mageweave Bandage|L|16113 1|RECIPE|10840|N|Manual: Mageweave Bandage|
M Mageweave Bandage|SKILL|First Aid;225|SPELL|10840|COUNT|17|N|About 17 crafts (estimated from the skill colours). 17 Mageweave Cloth|
]==] })

R({ id="prof:era:FirstAid:4:Alliance", name="First Aid 225-300 (Alliance)", type="Professions", folder="First Aid", prof="First Aid", skillMin=225, skillMax=300, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
A Alliance Trauma|QID|6625|M|55.2,58.4|Z|1455|FACTION|Alliance|N|From Nissa Firestone.|
T Alliance Trauma|QID|6625|M|67.6,48.8|Z|1445|FACTION|Alliance|N|To Doctor Gustaf VanHowzen.|
A Triage|QID|6624|M|67.6,48.8|Z|1445|FACTION|Alliance|N|From Doctor Gustaf VanHowzen.|
T Triage|QID|6624|M|67.6,48.8|Z|1445|FACTION|Alliance|N|To Doctor Gustaf VanHowzen.|
N Artisan First Aid reward|RECIPE|10846|N|The quest above teaches this rank on this client.|
M Mageweave Bandage|SKILL|First Aid;240|SPELL|10840|COUNT|24|N|About 24 crafts (estimated from the skill colours). 24 Mageweave Cloth|
= Train Heavy Mageweave Bandage|RECIPE|10841|ALT|1426,40.1,54.3,Thamner Pol;1429,43.4,65.6,Michelle Belle;1437,10.8,61.3,Fremal Doohickey;1455,54.9,58.5,Nissa Firestone;1438,55.3,56.8,Byancie;1445,67.6,48.8,Doctor Gustaf VanHowzen;1457,51.7,12.2,Dannelor|
M Heavy Mageweave Bandage|SKILL|First Aid;260|SPELL|10841|COUNT|25|N|About 25 crafts (estimated from the skill colours). 50 Mageweave Cloth|
= Train Runecloth Bandage|RECIPE|18629|ALT|1426,40.1,54.3,Thamner Pol;1429,43.4,65.6,Michelle Belle;1437,10.8,61.3,Fremal Doohickey;1455,54.9,58.5,Nissa Firestone;1438,55.3,56.8,Byancie;1445,67.6,48.8,Doctor Gustaf VanHowzen;1457,51.7,12.2,Dannelor|
M Runecloth Bandage|SKILL|First Aid;300|SPELL|18629|COUNT|65|N|About 65 crafts (estimated from the skill colours). 65 Runecloth (Runecloth is a cloth item drop from humanoids in the 51-60 level range.)|
]==] })

R({ id="prof:era:FirstAid:1:Horde", name="First Aid 1-75 (Horde)", type="Professions", folder="First Aid", prof="First Aid", skillMin=1, skillMax=75, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice First Aid|RECIPE|3273|ALT|1458,73.5,54.8,Mary Edras;1411,54.1,42.0,Rawrk;1412,46.6,61.5,Vira Younghoof;1456,29.4,21.5,Pand Stonebinder|
M Linen Bandage|SKILL|First Aid;49|SPELL|3275|COUNT|59|N|About 59 crafts (estimated from the skill colours). 59 Linen Cloth (This item is a drop found on humanoids up to level ~15, and some undead such as the Plaguebone Pillager in the Dead Scar.)|
= Train Heavy Linen Bandage|RECIPE|3276|ALT|1458,73.5,54.8,Mary Edras;1411,54.1,42.0,Rawrk;1412,46.6,61.5,Vira Younghoof;1456,29.4,21.5,Pand Stonebinder|
M Heavy Linen Bandage|SKILL|First Aid;75|SPELL|3276|COUNT|36|N|About 36 crafts (estimated from the skill colours). 72 Linen Cloth (This item is a drop found on humanoids up to level ~15, and some undead such as the Plaguebone Pillager in the Dead Scar.)|
]==] })

R({ id="prof:era:FirstAid:2:Horde", name="First Aid 75-150 (Horde)", type="Professions", folder="First Aid", prof="First Aid", skillMin=75, skillMax=150, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman First Aid|RECIPE|3274|ALT|1458,73.5,54.8,Mary Edras;1411,54.1,42.0,Rawrk;1412,46.6,61.5,Vira Younghoof;1456,29.4,21.5,Pand Stonebinder|N|On Classic some small-town trainers stop at a lower rank; the wiki table no longer says which, so if this one cannot teach it, try a city trainer.|
M Heavy Linen Bandage|SKILL|First Aid;80|SPELL|3276|COUNT|11|N|About 11 crafts (estimated from the skill colours). 22 Linen Cloth (This item is a drop found on humanoids up to level ~15, and some undead such as the Plaguebone Pillager in the Dead Scar.)|
= Train Wool Bandage|RECIPE|3277|ALT|1458,73.5,54.8,Mary Edras;1411,54.1,42.0,Rawrk;1412,46.6,61.5,Vira Younghoof;1456,29.4,21.5,Pand Stonebinder|
M Wool Bandage|SKILL|First Aid;127|SPELL|3277|COUNT|77|N|About 77 crafts (estimated from the skill colours). 77 Wool Cloth (Wool Cloth can be found as a drop from any number of low to mid-level humanoids.)|
= Train Heavy Wool Bandage|RECIPE|3278|ALT|1458,73.5,54.8,Mary Edras;1411,54.1,42.0,Rawrk;1412,46.6,61.5,Vira Younghoof;1456,29.4,21.5,Pand Stonebinder|
M Heavy Wool Bandage|SKILL|First Aid;150|SPELL|3278|COUNT|35|N|About 35 crafts (estimated from the skill colours). 70 Wool Cloth (Wool Cloth can be found as a drop from any number of low to mid-level humanoids.)|
]==] })

R({ id="prof:era:FirstAid:3:Horde", name="First Aid 150-225 (Horde)", type="Professions", folder="First Aid", prof="First Aid", skillMin=150, skillMax=225, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
B Expert First Aid - Under Wraps|L|16084 1|RECIPE|7924|N|Sold by: Balai Lok'Wein at Brackenwall Village in Dustwallow Marsh (wiki: Expert First Aid - Under Wraps). Needs First Aid skill 125.|
U Read Expert First Aid - Under Wraps|U|16084|RECIPE|7924|N|Teaches Expert First Aid.|
M Heavy Wool Bandage|SKILL|First Aid;162|SPELL|3278|COUNT|29|N|About 29 crafts (estimated from the skill colours). 58 Wool Cloth (Wool Cloth can be found as a drop from any number of low to mid-level humanoids.)|
= Train Silk Bandage|RECIPE|7928|ALT|1458,73.5,54.8,Mary Edras;1411,54.1,42.0,Rawrk;1412,46.6,61.5,Vira Younghoof;1456,29.4,21.5,Pand Stonebinder|
M Silk Bandage|SKILL|First Aid;199|SPELL|7928|COUNT|87|N|About 87 crafts (estimated from the skill colours). 87 Silk Cloth|
B Manual: Heavy Silk Bandage|L|16112 1|RECIPE|7929|N|The Manual: Heavy Silk Bandage could be purchased|
M Heavy Silk Bandage|SKILL|First Aid;211|SPELL|7929|COUNT|21|N|About 21 crafts (estimated from the skill colours). 42 Silk Cloth|
B Manual: Mageweave Bandage|L|16113 1|RECIPE|10840|N|Manual: Mageweave Bandage|
M Mageweave Bandage|SKILL|First Aid;225|SPELL|10840|COUNT|17|N|About 17 crafts (estimated from the skill colours). 17 Mageweave Cloth|
]==] })

R({ id="prof:era:FirstAid:4:Horde", name="First Aid 225-300 (Horde)", type="Professions", folder="First Aid", prof="First Aid", skillMin=225, skillMax=300, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
A Horde Trauma|QID|6623|M|33.9,70.7|Z|1447|FACTION|Horde|N|From Krenk Choplimb.|
T Horde Trauma|QID|6623|M|73.0,36.0|Z|1417|FACTION|Horde|N|To Doctor Gregory Victor.|
A Triage|QID|6622|M|73.0,36.0|Z|1417|FACTION|Horde|N|From Doctor Gregory Victor.|
C Triage|QID|6622|QO|1|N|15 Patients Saved!|
T Triage|QID|6622|M|73.0,36.0|Z|1417|FACTION|Horde|N|To Doctor Gregory Victor.|
N Artisan First Aid reward|RECIPE|10846|N|The quest above teaches this rank on this client.|
M Mageweave Bandage|SKILL|First Aid;240|SPELL|10840|COUNT|24|N|About 24 crafts (estimated from the skill colours). 24 Mageweave Cloth|
= Train Heavy Mageweave Bandage|RECIPE|10841|ALT|1458,73.5,54.8,Mary Edras;1411,54.1,42.0,Rawrk;1412,46.6,61.5,Vira Younghoof;1456,29.4,21.5,Pand Stonebinder|
M Heavy Mageweave Bandage|SKILL|First Aid;260|SPELL|10841|COUNT|25|N|About 25 crafts (estimated from the skill colours). 50 Mageweave Cloth|
= Train Runecloth Bandage|RECIPE|18629|ALT|1458,73.5,54.8,Mary Edras;1411,54.1,42.0,Rawrk;1412,46.6,61.5,Vira Younghoof;1456,29.4,21.5,Pand Stonebinder|
M Runecloth Bandage|SKILL|First Aid;300|SPELL|18629|COUNT|65|N|About 65 crafts (estimated from the skill colours). 65 Runecloth (Runecloth is a cloth item drop from humanoids in the 51-60 level range.)|
]==] })

