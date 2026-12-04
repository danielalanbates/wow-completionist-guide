-- Completionist's Guide :: Imported_Professions_tbc.lua - GENERATED 2026-11-27 by tools/wiki/gen_professions.py
-- Trainer locations, rank gates, recipe sources, reagent sources and fishing locations are derived from
-- Warcraft Wiki, https://warcraft.wiki.gg, by its contributors, licensed under CC BY-SA 4.0
-- (https://creativecommons.org/licenses/by-sa/4.0/). This data file is shared under the same licence;
-- see Guides/WIKI_DATA_LICENSE.md. Page histories (authors) are on each wiki page.
-- Recipe membership, skill thresholds, reagents and dig sites: Blizzard client tables via wago.tools (facts only).
local _, NS = ...
if NS.flavor ~= "tbc" then return end
local R = NS.Guide.Register

R({ id="prof:tbc:Cooking:1:Alliance", name="Cooking 1-75 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=75, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice Cooking|RECIPE|2550|ALT|1426,47.5,52.3,Gremlock Pilsnor;1426,68.4,54.3,Cook Ghilm;1429,44.2,66.0,Tomas;1433,22.8,43.8,Crystal Boughman;1453,74.3,37.2,Stephen Ryback;1455,60.0,36.0,Daryl Riknussun;1943,46.8,70.5,"Cookie" McWeaksauce;1438,56.6,53.6,Zarrin;1445,66.8,45.2,Craig Nollward;1457,49.2,21.2,Alegorn;1947,56.2,27.6,Mumman;1944,54.0,63.6,Gaston;1948,37.2,58.4,Celie Steelwing;1946,78.5,63.0,Naka;1955,63.5,68.6,Jack Trapper|
= Train Spice Bread|RECIPE|37836|ALT|1426,47.5,52.3,Gremlock Pilsnor;1426,68.4,54.3,Cook Ghilm;1429,44.2,66.0,Tomas;1433,22.8,43.8,Crystal Boughman;1453,74.3,37.2,Stephen Ryback;1455,60.0,36.0,Daryl Riknussun;1943,46.8,70.5,"Cookie" McWeaksauce;1438,56.6,53.6,Zarrin;1445,66.8,45.2,Craig Nollward;1457,49.2,21.2,Alegorn;1947,56.2,27.6,Mumman;1944,54.0,63.6,Gaston;1948,37.2,58.4,Celie Steelwing;1946,78.5,63.0,Naka;1955,63.5,68.6,Jack Trapper|
B Simple Flour|L|30817 38|COUNT|38|N|This item can be purchased from cooking and trade suppliers around the world.|
B Mild Spices|L|2678 38|COUNT|38|N|This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.|
M Spice Bread|SKILL|Cooking;36|SPELL|37836|COUNT|38|N|About 38 crafts (estimated from the skill colours). 38 Simple Flour (This item can be purchased from cooking and trade suppliers around the world.); 38 Mild Spices (This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.)|
M Charred Wolf Meat|SKILL|Cooking;63|SPELL|2538|COUNT|33|N|About 33 crafts (estimated from the skill colours). 33 Stringy Wolf Meat (This item drops from most wolves under level 20.)|
= Train Boiled Clams|RECIPE|6499|ALT|1426,47.5,52.3,Gremlock Pilsnor;1426,68.4,54.3,Cook Ghilm;1429,44.2,66.0,Tomas;1433,22.8,43.8,Crystal Boughman;1453,74.3,37.2,Stephen Ryback;1455,60.0,36.0,Daryl Riknussun;1943,46.8,70.5,"Cookie" McWeaksauce;1438,56.6,53.6,Zarrin;1445,66.8,45.2,Craig Nollward;1457,49.2,21.2,Alegorn;1947,56.2,27.6,Mumman;1944,54.0,63.6,Gaston;1948,37.2,58.4,Celie Steelwing;1946,78.5,63.0,Naka;1955,63.5,68.6,Jack Trapper|
M Boiled Clams|SKILL|Cooking;75|SPELL|6499|COUNT|12|N|About 12 crafts (estimated from the skill colours). 12 Clam Meat (This meat can be found in Giant Clams under the water as well as on creatures under level 30 that live near the sea.); 12 Refreshing Spring Water (This item can also be purchased from vendors throughout the world, dropped by low-level mobs, found in Water Barrels in starting zones, or obtained...)|
]==] })

R({ id="prof:tbc:Cooking:2:Alliance", name="Cooking 75-150 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=75, skillMax=150, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman Cooking|RECIPE|3102|ALT|1426,47.5,52.3,Gremlock Pilsnor;1426,68.4,54.3,Cook Ghilm;1429,44.2,66.0,Tomas;1433,22.8,43.8,Crystal Boughman;1453,74.3,37.2,Stephen Ryback;1455,60.0,36.0,Daryl Riknussun;1943,46.8,70.5,"Cookie" McWeaksauce;1438,56.6,53.6,Zarrin;1445,66.8,45.2,Craig Nollward;1457,49.2,21.2,Alegorn;1947,56.2,27.6,Mumman;1944,54.0,63.6,Gaston;1948,37.2,58.4,Celie Steelwing;1946,78.5,63.0,Naka;1955,63.5,68.6,Jack Trapper|N|On Classic some small-town trainers stop at a lower rank; the wiki table no longer says which, so if this one cannot teach it, try a city trainer.|
= Train Coyote Steak|RECIPE|2541|ALT|1426,47.5,52.3,Gremlock Pilsnor;1426,68.4,54.3,Cook Ghilm;1429,44.2,66.0,Tomas;1433,22.8,43.8,Crystal Boughman;1453,74.3,37.2,Stephen Ryback;1455,60.0,36.0,Daryl Riknussun;1943,46.8,70.5,"Cookie" McWeaksauce;1438,56.6,53.6,Zarrin;1445,66.8,45.2,Craig Nollward;1457,49.2,21.2,Alegorn;1947,56.2,27.6,Mumman;1944,54.0,63.6,Gaston;1948,37.2,58.4,Celie Steelwing;1946,78.5,63.0,Naka;1955,63.5,68.6,Jack Trapper|
M Coyote Steak|SKILL|Cooking;108|SPELL|2541|COUNT|39|N|About 39 crafts (estimated from the skill colours). 39 Coyote Meat (Coyote Meat drops from mobs in Westfall)|
= Train Crab Cake|RECIPE|2544|ALT|1426,47.5,52.3,Gremlock Pilsnor;1426,68.4,54.3,Cook Ghilm;1429,44.2,66.0,Tomas;1433,22.8,43.8,Crystal Boughman;1453,74.3,37.2,Stephen Ryback;1455,60.0,36.0,Daryl Riknussun;1943,46.8,70.5,"Cookie" McWeaksauce;1438,56.6,53.6,Zarrin;1445,66.8,45.2,Craig Nollward;1457,49.2,21.2,Alegorn;1947,56.2,27.6,Mumman;1944,54.0,63.6,Gaston;1948,37.2,58.4,Celie Steelwing;1946,78.5,63.0,Naka;1955,63.5,68.6,Jack Trapper|
B Mild Spices|L|2678 20|COUNT|20|N|This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.|
M Crab Cake|SKILL|Cooking;126|SPELL|2544|COUNT|20|N|About 20 crafts (estimated from the skill colours). 20 Crawler Meat (This meat is dropped by most Crabs in Ashenvale, Blackfathom Deeps, Darkshore, Desolace, Feralas, and Westfall.); 20 Mild Spices (This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.)|
= Train Goblin Deviled Clams|RECIPE|6500|ALT|1426,47.5,52.3,Gremlock Pilsnor;1426,68.4,54.3,Cook Ghilm;1429,44.2,66.0,Tomas;1433,22.8,43.8,Crystal Boughman;1453,74.3,37.2,Stephen Ryback;1455,60.0,36.0,Daryl Riknussun;1943,46.8,70.5,"Cookie" McWeaksauce;1438,56.6,53.6,Zarrin;1445,66.8,45.2,Craig Nollward;1457,49.2,21.2,Alegorn;1947,56.2,27.6,Mumman;1944,54.0,63.6,Gaston;1948,37.2,58.4,Celie Steelwing;1946,78.5,63.0,Naka;1955,63.5,68.6,Jack Trapper|
B Hot Spices|L|2692 24|COUNT|24|N|They can be purchased from tradeskill and cooking vendors.|
M Goblin Deviled Clams|SKILL|Cooking;150|SPELL|6500|COUNT|24|N|About 24 crafts (estimated from the skill colours). 24 Tangy Clam Meat (Tangy Clam Meat is a crafting reagent can be found inside Thick-Shelled Clam and looted from Giant Clams.); 24 Hot Spices (They can be purchased from tradeskill and cooking vendors.)|
]==] })

R({ id="prof:tbc:Cooking:3:Alliance", name="Cooking 150-225 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=150, skillMax=225, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
B Expert Cookbook|L|16072 1|RECIPE|3413|N|Sold by: Shandrina at Silverwind Refuge in Ashenvale (wiki: Expert Cookbook). Needs Cooking skill 125.|
U Read Expert Cookbook|U|16072|RECIPE|3413|N|Teaches Expert Cooking.|
B Hot Spices|L|2692 57|COUNT|57|N|They can be purchased from tradeskill and cooking vendors.|
M Goblin Deviled Clams|SKILL|Cooking;191|SPELL|6500|COUNT|57|N|About 57 crafts (estimated from the skill colours). 57 Tangy Clam Meat (Tangy Clam Meat is a crafting reagent can be found inside Thick-Shelled Clam and looted from Giant Clams.); 57 Hot Spices (They can be purchased from tradeskill and cooking vendors.)|
B Recipe: Soothing Turtle Bisque|L|3737 1|RECIPE|3400|N|The Recipe: Soothing Turtle Bisque was a quest reward from Soothing Turtle Bisque (quest).|
B Soothing Spices|L|3713 25|COUNT|25|N|They can be purchased from tradeskill and cooking vendors.|
M Soothing Turtle Bisque|SKILL|Cooking;216|SPELL|3400|COUNT|25|N|About 25 crafts (estimated from the skill colours). 25 Turtle Meat (Turtle Meat drops from turtles in Alterac Mountains, Azshara, Blackfathom Deeps, Dustwallow Marsh, Hillsbrad Foothills, Maraudon, Old Hillsbrad...); 25 Soothing Spices (They can be purchased from tradeskill and cooking vendors.)|
= Train Spider Sausage|RECIPE|21175|ALT|1426,47.5,52.3,Gremlock Pilsnor;1426,68.4,54.3,Cook Ghilm;1429,44.2,66.0,Tomas;1433,22.8,43.8,Crystal Boughman;1453,74.3,37.2,Stephen Ryback;1455,60.0,36.0,Daryl Riknussun;1943,46.8,70.5,"Cookie" McWeaksauce;1438,56.6,53.6,Zarrin;1445,66.8,45.2,Craig Nollward;1457,49.2,21.2,Alegorn;1947,56.2,27.6,Mumman;1944,54.0,63.6,Gaston;1948,37.2,58.4,Celie Steelwing;1946,78.5,63.0,Naka;1955,63.5,68.6,Jack Trapper|
M Spider Sausage|SKILL|Cooking;225|SPELL|21175|COUNT|9|N|About 9 crafts (estimated from the skill colours). 18 White Spider Meat (White Spider Meat can be looted from spiders in most zones of the Eastern Kingdoms and Kalimdor.)|
]==] })

R({ id="prof:tbc:Cooking:4:Alliance", name="Cooking 225-300 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=225, skillMax=300, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
A Clamlette Surprise|QID|6610|M|52.7,28.0|Z|1446|FACTION|Alliance|N|From Dirge Quikcleave.|
C Clamlette Surprise|QID|6610|QO|1|N|Giant Egg (10)|
C Clamlette Surprise|QID|6610|QO|2|N|Zesty Clam Meat (10)|
C Clamlette Surprise|QID|6610|QO|3|N|Fine Aged Cheddar (20)|
T Clamlette Surprise|QID|6610|M|52.7,28.0|Z|1446|FACTION|Alliance|N|To Dirge Quikcleave.|
N Artisan Cooking reward|RECIPE|18260|N|The quest above teaches this rank on this client.|
M Spider Sausage|SKILL|Cooking;232|SPELL|21175|COUNT|9|N|About 9 crafts (estimated from the skill colours). 18 White Spider Meat (White Spider Meat can be looted from spiders in most zones of the Eastern Kingdoms and Kalimdor.)|
B Recipe: Spotted Yellowtail|L|13939 1|RECIPE|18238|N|The Recipe: Spotted Yellowtail was purchased from Gikkix in Tanaris.|
M Spotted Yellowtail|SKILL|Cooking;257|SPELL|18238|COUNT|27|N|About 27 crafts (estimated from the skill colours). 27 Raw Spotted Yellowtail (Raw Spotted Yellowtail can be fished from saltwater (Especially Tanaris) , and can also be looted from most level 41-52 humanoid monsters.)|
B Recipe: Poached Sunscale Salmon|L|13946 1|RECIPE|18244|N|The Recipe: Poached Sunscale Salmon was purchased from Gikkix in Tanaris.|
M Poached Sunscale Salmon|SKILL|Cooking;284|SPELL|18244|COUNT|30|N|About 30 crafts (estimated from the skill colours). 30 Raw Sunscale Salmon (They can also be found in Winterspring and Eastern and Western Plaguelands.)|
B Recipe: Lobster Stew|L|13947 1|RECIPE|18245|N|Recipe: Lobster Stew can be purchased|
M Lobster Stew|SKILL|Cooking;300|SPELL|18245|COUNT|16|N|About 16 crafts (estimated from the skill colours). 16 Darkclaw Lobster (Darkclaw Lobster can be fished from the waters of the Bay of Storms in Azshara and the coastal area of Blasted Lands.); 16 Refreshing Spring Water (This item can also be purchased from vendors throughout the world, dropped by low-level mobs, found in Water Barrels in starting zones, or obtained...)|
]==] })

R({ id="prof:tbc:Cooking:5:Alliance", name="Cooking 300-375 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=300, skillMax=375, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
B Master Cookbook|L|27736 1|RECIPE|33359|ALT|1944,54.0,63.6,Gaston;1946,78.6,63.0,Naka|N|Sold by: Gaston in Hellfire Peninsula; Naka in Zangarmarsh (wiki: Master Cookbook). Needs Cooking skill 300.|
U Read Master Cookbook|U|27736|RECIPE|33359|N|Teaches Master Cooking.|
B Recipe: Buzzard Bites|L|27684 1|RECIPE|33279|N|Recipe: Buzzard Bites is a quest reward from Smooth as Butter.|
M Buzzard Bites|SKILL|Cooking;326|SPELL|33279|COUNT|27|N|About 27 crafts (estimated from the skill colours). 27 Buzzard Meat|
B Recipe: Sporeling Snack|L|27689 1|RECIPE|33285|N|The Recipe: Sporeling Snack was purchased from Mycah in Zangarmarsh.|
M Sporeling Snack|SKILL|Cooking;335|SPELL|33285|COUNT|10|N|About 10 crafts (estimated from the skill colours). 10 Strange Spores|
= Train Stewed Trout|RECIPE|42296|ALT|1426,47.5,52.3,Gremlock Pilsnor;1426,68.4,54.3,Cook Ghilm;1429,44.2,66.0,Tomas;1433,22.8,43.8,Crystal Boughman;1453,74.3,37.2,Stephen Ryback;1455,60.0,36.0,Daryl Riknussun;1943,46.8,70.5,"Cookie" McWeaksauce;1438,56.6,53.6,Zarrin;1445,66.8,45.2,Craig Nollward;1457,49.2,21.2,Alegorn;1947,56.2,27.6,Mumman;1944,54.0,63.6,Gaston;1948,37.2,58.4,Celie Steelwing;1946,78.5,63.0,Naka;1955,63.5,68.6,Jack Trapper|
B Flask of Stormwind Tawny|L|2593 10|COUNT|10|N|Flasks of Stormwind Tawny can be purchased from bartenders throughout Azeroth.|
B Soothing Spices|L|3713 10|COUNT|10|N|They can be purchased from tradeskill and cooking vendors.|
M Stewed Trout|SKILL|Cooking;343|SPELL|42296|COUNT|10|N|About 10 crafts (estimated from the skill colours). 10 Barbed Gill Trout (It can be fished from all the lakes of Outland.); 10 Flask of Stormwind Tawny (Flasks of Stormwind Tawny can be purchased from bartenders throughout Azeroth.); 10 Soothing Spices (They can be purchased from tradeskill and cooking vendors.)|
B Recipe: Roasted Clefthoof|L|27691 1|RECIPE|33287|N|Recipe: Roasted Clefthoof can be purchased|
M Roasted Clefthoof|SKILL|Cooking;351|SPELL|33287|COUNT|9|N|About 9 crafts (estimated from the skill colours). 9 Clefthoof Meat (Clefthoof Meat drops from clefthooves in Nagrand.)|
B Recipe: Mok'Nathal Shortribs|L|31675 1|RECIPE|38867|N|This recipe is a quest reward from completing Mok'Nathal Treats.|
M Mok'Nathal Shortribs|SKILL|Cooking;371|SPELL|38867|COUNT|35|N|About 35 crafts (estimated from the skill colours). 35 Raptor Ribs (Raptor Ribs drop from raptors in the Blade's Edge Mountains)|
B Recipe: Spicy Crawdad|L|27700 1|RECIPE|33296|N|Rungor, the trade goods vendor in Stonebreaker Hold, Terokkar Forest|
M Spicy Crawdad|SKILL|Cooking;375|SPELL|33296|COUNT|5|N|About 5 crafts (estimated from the skill colours). 5 Furious Crawdad|
]==] })

R({ id="prof:tbc:Cooking:1:Horde", name="Cooking 1-75 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=75, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice Cooking|RECIPE|2550|ALT|1941,49.0,47.0,Quarelestra;1417,69.2,34.4,Slagg;1434,31.4,28.0,Mudduk;1458,62.8,44.2,Eunice Burch;1412,45.3,68.7,Pyall Silentstride;1413,55.3,31.8,Duhng;1456,51.0,53.0,Aska Mistrunner;1946,78.5,63.0,Naka;1955,63.5,68.6,Jack Trapper|
= Train Spice Bread|RECIPE|37836|ALT|1941,49.0,47.0,Quarelestra;1417,69.2,34.4,Slagg;1434,31.4,28.0,Mudduk;1458,62.8,44.2,Eunice Burch;1412,45.3,68.7,Pyall Silentstride;1413,55.3,31.8,Duhng;1456,51.0,53.0,Aska Mistrunner;1946,78.5,63.0,Naka;1955,63.5,68.6,Jack Trapper|
B Simple Flour|L|30817 38|COUNT|38|N|This item can be purchased from cooking and trade suppliers around the world.|
B Mild Spices|L|2678 38|COUNT|38|N|This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.|
M Spice Bread|SKILL|Cooking;36|SPELL|37836|COUNT|38|N|About 38 crafts (estimated from the skill colours). 38 Simple Flour (This item can be purchased from cooking and trade suppliers around the world.); 38 Mild Spices (This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.)|
M Charred Wolf Meat|SKILL|Cooking;63|SPELL|2538|COUNT|33|N|About 33 crafts (estimated from the skill colours). 33 Stringy Wolf Meat (This item drops from most wolves under level 20.)|
= Train Boiled Clams|RECIPE|6499|ALT|1941,49.0,47.0,Quarelestra;1417,69.2,34.4,Slagg;1434,31.4,28.0,Mudduk;1458,62.8,44.2,Eunice Burch;1412,45.3,68.7,Pyall Silentstride;1413,55.3,31.8,Duhng;1456,51.0,53.0,Aska Mistrunner;1946,78.5,63.0,Naka;1955,63.5,68.6,Jack Trapper|
M Boiled Clams|SKILL|Cooking;75|SPELL|6499|COUNT|12|N|About 12 crafts (estimated from the skill colours). 12 Clam Meat (This meat can be found in Giant Clams under the water as well as on creatures under level 30 that live near the sea.); 12 Refreshing Spring Water (This item can also be purchased from vendors throughout the world, dropped by low-level mobs, found in Water Barrels in starting zones, or obtained...)|
]==] })

R({ id="prof:tbc:Cooking:2:Horde", name="Cooking 75-150 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=75, skillMax=150, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman Cooking|RECIPE|3102|ALT|1941,49.0,47.0,Quarelestra;1417,69.2,34.4,Slagg;1434,31.4,28.0,Mudduk;1458,62.8,44.2,Eunice Burch;1412,45.3,68.7,Pyall Silentstride;1413,55.3,31.8,Duhng;1456,51.0,53.0,Aska Mistrunner;1946,78.5,63.0,Naka;1955,63.5,68.6,Jack Trapper|N|On Classic some small-town trainers stop at a lower rank; the wiki table no longer says which, so if this one cannot teach it, try a city trainer.|
= Train Coyote Steak|RECIPE|2541|ALT|1941,49.0,47.0,Quarelestra;1417,69.2,34.4,Slagg;1434,31.4,28.0,Mudduk;1458,62.8,44.2,Eunice Burch;1412,45.3,68.7,Pyall Silentstride;1413,55.3,31.8,Duhng;1456,51.0,53.0,Aska Mistrunner;1946,78.5,63.0,Naka;1955,63.5,68.6,Jack Trapper|
M Coyote Steak|SKILL|Cooking;108|SPELL|2541|COUNT|39|N|About 39 crafts (estimated from the skill colours). 39 Coyote Meat (Coyote Meat drops from mobs in Westfall)|
= Train Crab Cake|RECIPE|2544|ALT|1941,49.0,47.0,Quarelestra;1417,69.2,34.4,Slagg;1434,31.4,28.0,Mudduk;1458,62.8,44.2,Eunice Burch;1412,45.3,68.7,Pyall Silentstride;1413,55.3,31.8,Duhng;1456,51.0,53.0,Aska Mistrunner;1946,78.5,63.0,Naka;1955,63.5,68.6,Jack Trapper|
B Mild Spices|L|2678 20|COUNT|20|N|This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.|
M Crab Cake|SKILL|Cooking;126|SPELL|2544|COUNT|20|N|About 20 crafts (estimated from the skill colours). 20 Crawler Meat (This meat is dropped by most Crabs in Ashenvale, Blackfathom Deeps, Darkshore, Desolace, Feralas, and Westfall.); 20 Mild Spices (This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.)|
= Train Goblin Deviled Clams|RECIPE|6500|ALT|1941,49.0,47.0,Quarelestra;1417,69.2,34.4,Slagg;1434,31.4,28.0,Mudduk;1458,62.8,44.2,Eunice Burch;1412,45.3,68.7,Pyall Silentstride;1413,55.3,31.8,Duhng;1456,51.0,53.0,Aska Mistrunner;1946,78.5,63.0,Naka;1955,63.5,68.6,Jack Trapper|
B Hot Spices|L|2692 24|COUNT|24|N|They can be purchased from tradeskill and cooking vendors.|
M Goblin Deviled Clams|SKILL|Cooking;150|SPELL|6500|COUNT|24|N|About 24 crafts (estimated from the skill colours). 24 Tangy Clam Meat (Tangy Clam Meat is a crafting reagent can be found inside Thick-Shelled Clam and looted from Giant Clams.); 24 Hot Spices (They can be purchased from tradeskill and cooking vendors.)|
]==] })

R({ id="prof:tbc:Cooking:3:Horde", name="Cooking 150-225 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=150, skillMax=225, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
B Expert Cookbook|L|16072 1|RECIPE|3413|ALT|1443,26.0,70.0,Wulan|N|Sold by: Wulan at Shadowprey Village in Desolace (wiki: Expert Cookbook). Needs Cooking skill 125.|
U Read Expert Cookbook|U|16072|RECIPE|3413|N|Teaches Expert Cooking.|
B Hot Spices|L|2692 57|COUNT|57|N|They can be purchased from tradeskill and cooking vendors.|
M Goblin Deviled Clams|SKILL|Cooking;191|SPELL|6500|COUNT|57|N|About 57 crafts (estimated from the skill colours). 57 Tangy Clam Meat (Tangy Clam Meat is a crafting reagent can be found inside Thick-Shelled Clam and looted from Giant Clams.); 57 Hot Spices (They can be purchased from tradeskill and cooking vendors.)|
B Recipe: Soothing Turtle Bisque|L|3737 1|RECIPE|3400|N|The Recipe: Soothing Turtle Bisque was a quest reward from Soothing Turtle Bisque (quest).|
B Soothing Spices|L|3713 25|COUNT|25|N|They can be purchased from tradeskill and cooking vendors.|
M Soothing Turtle Bisque|SKILL|Cooking;216|SPELL|3400|COUNT|25|N|About 25 crafts (estimated from the skill colours). 25 Turtle Meat (Turtle Meat drops from turtles in Alterac Mountains, Azshara, Blackfathom Deeps, Dustwallow Marsh, Hillsbrad Foothills, Maraudon, Old Hillsbrad...); 25 Soothing Spices (They can be purchased from tradeskill and cooking vendors.)|
= Train Spider Sausage|RECIPE|21175|ALT|1941,49.0,47.0,Quarelestra;1417,69.2,34.4,Slagg;1434,31.4,28.0,Mudduk;1458,62.8,44.2,Eunice Burch;1412,45.3,68.7,Pyall Silentstride;1413,55.3,31.8,Duhng;1456,51.0,53.0,Aska Mistrunner;1946,78.5,63.0,Naka;1955,63.5,68.6,Jack Trapper|
M Spider Sausage|SKILL|Cooking;225|SPELL|21175|COUNT|9|N|About 9 crafts (estimated from the skill colours). 18 White Spider Meat (White Spider Meat can be looted from spiders in most zones of the Eastern Kingdoms and Kalimdor.)|
]==] })

R({ id="prof:tbc:Cooking:4:Horde", name="Cooking 225-300 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=225, skillMax=300, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
A Clamlette Surprise|QID|6610|M|52.7,28.0|Z|1446|FACTION|Horde|N|From Dirge Quikcleave.|
C Clamlette Surprise|QID|6610|QO|1|N|Giant Egg (10)|
C Clamlette Surprise|QID|6610|QO|2|N|Zesty Clam Meat (10)|
C Clamlette Surprise|QID|6610|QO|3|N|Fine Aged Cheddar (20)|
T Clamlette Surprise|QID|6610|M|52.7,28.0|Z|1446|FACTION|Horde|N|To Dirge Quikcleave.|
N Artisan Cooking reward|RECIPE|18260|N|The quest above teaches this rank on this client.|
M Spider Sausage|SKILL|Cooking;232|SPELL|21175|COUNT|9|N|About 9 crafts (estimated from the skill colours). 18 White Spider Meat (White Spider Meat can be looted from spiders in most zones of the Eastern Kingdoms and Kalimdor.)|
B Recipe: Spotted Yellowtail|L|13939 1|RECIPE|18238|N|The Recipe: Spotted Yellowtail was purchased from Gikkix in Tanaris.|
M Spotted Yellowtail|SKILL|Cooking;257|SPELL|18238|COUNT|27|N|About 27 crafts (estimated from the skill colours). 27 Raw Spotted Yellowtail (Raw Spotted Yellowtail can be fished from saltwater (Especially Tanaris) , and can also be looted from most level 41-52 humanoid monsters.)|
B Recipe: Poached Sunscale Salmon|L|13946 1|RECIPE|18244|N|The Recipe: Poached Sunscale Salmon was purchased from Gikkix in Tanaris.|
M Poached Sunscale Salmon|SKILL|Cooking;284|SPELL|18244|COUNT|30|N|About 30 crafts (estimated from the skill colours). 30 Raw Sunscale Salmon (They can also be found in Winterspring and Eastern and Western Plaguelands.)|
B Recipe: Lobster Stew|L|13947 1|RECIPE|18245|N|Recipe: Lobster Stew can be purchased|
M Lobster Stew|SKILL|Cooking;300|SPELL|18245|COUNT|16|N|About 16 crafts (estimated from the skill colours). 16 Darkclaw Lobster (Darkclaw Lobster can be fished from the waters of the Bay of Storms in Azshara and the coastal area of Blasted Lands.); 16 Refreshing Spring Water (This item can also be purchased from vendors throughout the world, dropped by low-level mobs, found in Water Barrels in starting zones, or obtained...)|
]==] })

R({ id="prof:tbc:Cooking:5:Horde", name="Cooking 300-375 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=300, skillMax=375, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
B Master Cookbook|L|27736 1|RECIPE|33359|ALT|1946,78.6,63.0,Naka;1944,56.8,37.4,Baxter|N|Sold by: Naka in Zangarmarsh; Baxter in Hellfire Peninsula (wiki: Master Cookbook). Needs Cooking skill 300.|
U Read Master Cookbook|U|27736|RECIPE|33359|N|Teaches Master Cooking.|
B Recipe: Buzzard Bites|L|27684 1|RECIPE|33279|N|Recipe: Buzzard Bites is a quest reward from Smooth as Butter.|
M Buzzard Bites|SKILL|Cooking;326|SPELL|33279|COUNT|27|N|About 27 crafts (estimated from the skill colours). 27 Buzzard Meat|
B Recipe: Sporeling Snack|L|27689 1|RECIPE|33285|N|The Recipe: Sporeling Snack was purchased from Mycah in Zangarmarsh.|
M Sporeling Snack|SKILL|Cooking;335|SPELL|33285|COUNT|10|N|About 10 crafts (estimated from the skill colours). 10 Strange Spores|
= Train Stewed Trout|RECIPE|42296|ALT|1941,49.0,47.0,Quarelestra;1417,69.2,34.4,Slagg;1434,31.4,28.0,Mudduk;1458,62.8,44.2,Eunice Burch;1412,45.3,68.7,Pyall Silentstride;1413,55.3,31.8,Duhng;1456,51.0,53.0,Aska Mistrunner;1946,78.5,63.0,Naka;1955,63.5,68.6,Jack Trapper|
B Flask of Stormwind Tawny|L|2593 10|COUNT|10|N|Flasks of Stormwind Tawny can be purchased from bartenders throughout Azeroth.|
B Soothing Spices|L|3713 10|COUNT|10|N|They can be purchased from tradeskill and cooking vendors.|
M Stewed Trout|SKILL|Cooking;343|SPELL|42296|COUNT|10|N|About 10 crafts (estimated from the skill colours). 10 Barbed Gill Trout (It can be fished from all the lakes of Outland.); 10 Flask of Stormwind Tawny (Flasks of Stormwind Tawny can be purchased from bartenders throughout Azeroth.); 10 Soothing Spices (They can be purchased from tradeskill and cooking vendors.)|
B Recipe: Roasted Clefthoof|L|27691 1|RECIPE|33287|N|Recipe: Roasted Clefthoof can be purchased|
M Roasted Clefthoof|SKILL|Cooking;351|SPELL|33287|COUNT|9|N|About 9 crafts (estimated from the skill colours). 9 Clefthoof Meat (Clefthoof Meat drops from clefthooves in Nagrand.)|
B Recipe: Mok'Nathal Shortribs|L|31675 1|RECIPE|38867|N|This recipe is a quest reward from completing Mok'Nathal Treats.|
M Mok'Nathal Shortribs|SKILL|Cooking;371|SPELL|38867|COUNT|35|N|About 35 crafts (estimated from the skill colours). 35 Raptor Ribs (Raptor Ribs drop from raptors in the Blade's Edge Mountains)|
B Recipe: Spicy Crawdad|L|27700 1|RECIPE|33296|N|Rungor, the trade goods vendor in Stonebreaker Hold, Terokkar Forest|
M Spicy Crawdad|SKILL|Cooking;375|SPELL|33296|COUNT|5|N|About 5 crafts (estimated from the skill colours). 5 Furious Crawdad|
]==] })

R({ id="prof:tbc:Fishing:1:Alliance", name="Fishing 1-75 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=75, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice Fishing|RECIPE|7620|ALT|1429,47.5,62.3,Lee Brown;1426,35.5,40.3,Paxton Ganter;1432,40.6,39.5,Warg Deepwater;1433,27.7,55.1,Matthew Hooper;1437,8.1,58.5,Harold Riggs;1453,45.8,58.2,Arnold Leland;1455,48.5,6.5,Grimnur Stonebrand;1434,27.5,77.1,Myizz Luckycatch;1438,55.9,93.5,Androl Oakhand;1943,61.1,54.2,Diktynna;1445,69.2,51.8,"Dirty" Michael Crowe;1444,45.2,41.4,Brannock;1457,47.7,56.7,Astaia;1947,31.6,14.8,Erett;1952,38.0,12.0,Old Man Barlo;1946,78.0,65.3,Juno Dufrain|
N Get a Fishing Pole|N|Sold by general goods and fishing supply vendors; a pole is optional for the first casts (wiki: Fishing Poles).|
R Azuremyst Isle|Z|1943; Azuremyst Isle|N|Fishing locations: 100% catch at skill 25.|
M Fish in Azuremyst Isle|SKILL|Fishing;75|Z|1943; Azuremyst Isle|N|Catches here: Raw Slitherskin Mackerel, Raw Longjaw Mud Snapper, Raw Brilliant Smallfish. Also works: Dun Morogh, Elwynn Forest.|
]==] })

R({ id="prof:tbc:Fishing:2:Alliance", name="Fishing 75-150 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=75, skillMax=150, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman Fishing|RECIPE|7731|ALT|1429,47.5,62.3,Lee Brown;1426,35.5,40.3,Paxton Ganter;1432,40.6,39.5,Warg Deepwater;1433,27.7,55.1,Matthew Hooper;1437,8.1,58.5,Harold Riggs;1453,45.8,58.2,Arnold Leland;1455,48.5,6.5,Grimnur Stonebrand;1434,27.5,77.1,Myizz Luckycatch;1438,55.9,93.5,Androl Oakhand;1943,61.1,54.2,Diktynna;1445,69.2,51.8,"Dirty" Michael Crowe;1444,45.2,41.4,Brannock;1457,47.7,56.7,Astaia;1947,31.6,14.8,Erett;1952,38.0,12.0,Old Man Barlo;1946,78.0,65.3,Juno Dufrain|N|On Classic some small-town trainers stop at a lower rank; the wiki table no longer says which, so if this one cannot teach it, try a city trainer.|
R Azshara|Z|1447; Azshara|N|Fishing locations: 100% catch at skill 75.|
M Fish in Azshara|SKILL|Fishing;150|Z|1447; Azshara|N|Catches here: Oily Blackmouth, Raw Longjaw Mud Snapper, Raw Rainbow Fin Albacore, Raw Slitherskin Mackerel, Raw Sagefish. Also works: Bloodmyst Isle, Darkshore.|
]==] })

R({ id="prof:tbc:Fishing:3:Alliance", name="Fishing 150-225 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=150, skillMax=225, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
B Expert Fishing - The Bass and You|L|16083 1|RECIPE|7732|N|Sold by: Old Man Heming in Booty Bay (wiki: Expert Fishing - The Bass and You). Needs Fishing skill 125.|
U Read Expert Fishing - The Bass and You|U|16083|RECIPE|7732|N|Teaches Expert Fishing.|
R Arathi Highlands|Z|1417; Arathi Highlands|N|Fishing locations: 100% catch at skill 150.|
M Fish in Arathi Highlands|SKILL|Fishing;225|Z|1417; Arathi Highlands|N|Catches here: Firefin Snapper, Oily Blackmouth, Raw Bristle Whisker Catfish, Raw Mithril Head Trout, Raw Greater Sagefish. Also works: Ashenvale, Duskwood.|
]==] })

R({ id="prof:tbc:Fishing:4:Alliance", name="Fishing 225-300 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=225, skillMax=300, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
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

R({ id="prof:tbc:Fishing:5:Alliance", name="Fishing 300-375 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=300, skillMax=375, faction="Alliance", minlevel=45, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
B Master Fishing - The Art of Angling|L|27532 1|RECIPE|33095|ALT|1946,78.0,66.0,Juno Dufrain|N|Sold by: Juno Dufrain near Cenarion Refuge in Zangarmarsh (wiki: Master Fishing - The Art of Angling). Needs Fishing skill 275.|
U Read Master Fishing - The Art of Angling|U|27532|RECIPE|33095|N|Teaches Master Fishing.|
R Eastern Plaguelands|Z|1423; Eastern Plaguelands|N|Fishing locations: 100% catch at skill 300.|
M Fish in Eastern Plaguelands|SKILL|Fishing;375|Z|1423; Eastern Plaguelands|N|Catches here: Lightning Eel, Plated Armorfish, Raw Sunscale Salmon, Raw Nightfin Snapper, Raw Whitescale Salmon. Also works: Felwood, Feralas.|
]==] })

R({ id="prof:tbc:Fishing:1:Horde", name="Fishing 1-75 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=75, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice Fishing|RECIPE|7620|ALT|1434,27.5,77.1,Myizz Luckycatch;1420,66.8,50.2,Clyde Kellen;1425,80.4,81.5,Katoom the Angler;1458,80.9,31.2,Armand Cromwell;1411,53.2,81.5,Lau'Tiki;1412,44.2,61.4,Uthan Stillwater;1440,10.9,33.7,Kil'Hiwana;1443,22.8,72.4,Lui'Mala;1454,70.2,28.8,Lumak;1456,56.1,47.0,Kah Mistrunner;1952,38.0,12.0,Old Man Barlo;1946,78.0,65.3,Juno Dufrain;1946,32.3,49.6,Zurjaya|
N Get a Fishing Pole|N|Sold by general goods and fishing supply vendors; a pole is optional for the first casts (wiki: Fishing Poles).|
R Durotar|Z|1411; Durotar|N|Fishing locations: 100% catch at skill 25.|
M Fish in Durotar|SKILL|Fishing;75|Z|1411; Durotar|N|Catches here: Raw Brilliant Smallfish, Raw Longjaw Mud Snapper, Raw Slitherskin Mackerel. Also works: Eversong Woods, Mulgore.|
]==] })

R({ id="prof:tbc:Fishing:2:Horde", name="Fishing 75-150 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=75, skillMax=150, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman Fishing|RECIPE|7731|ALT|1434,27.5,77.1,Myizz Luckycatch;1420,66.8,50.2,Clyde Kellen;1425,80.4,81.5,Katoom the Angler;1458,80.9,31.2,Armand Cromwell;1411,53.2,81.5,Lau'Tiki;1412,44.2,61.4,Uthan Stillwater;1440,10.9,33.7,Kil'Hiwana;1443,22.8,72.4,Lui'Mala;1454,70.2,28.8,Lumak;1456,56.1,47.0,Kah Mistrunner;1952,38.0,12.0,Old Man Barlo;1946,78.0,65.3,Juno Dufrain;1946,32.3,49.6,Zurjaya|N|On Classic some small-town trainers stop at a lower rank; the wiki table no longer says which, so if this one cannot teach it, try a city trainer.|
R Azshara|Z|1447; Azshara|N|Fishing locations: 100% catch at skill 75.|
M Fish in Azshara|SKILL|Fishing;150|Z|1447; Azshara|N|Catches here: Oily Blackmouth, Raw Longjaw Mud Snapper, Raw Rainbow Fin Albacore, Raw Slitherskin Mackerel, Raw Sagefish. Also works: Ghostlands, Orgrimmar.|
]==] })

R({ id="prof:tbc:Fishing:3:Horde", name="Fishing 150-225 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=150, skillMax=225, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
B Expert Fishing - The Bass and You|L|16083 1|RECIPE|7732|N|Sold by: Old Man Heming in Booty Bay (wiki: Expert Fishing - The Bass and You). Needs Fishing skill 125.|
U Read Expert Fishing - The Bass and You|U|16083|RECIPE|7732|N|Teaches Expert Fishing.|
R Arathi Highlands|Z|1417; Arathi Highlands|N|Fishing locations: 100% catch at skill 150.|
M Fish in Arathi Highlands|SKILL|Fishing;225|Z|1417; Arathi Highlands|N|Catches here: Firefin Snapper, Oily Blackmouth, Raw Bristle Whisker Catfish, Raw Mithril Head Trout, Raw Greater Sagefish. Also works: Ashenvale, Duskwood.|
]==] })

R({ id="prof:tbc:Fishing:4:Horde", name="Fishing 225-300 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=225, skillMax=300, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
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

R({ id="prof:tbc:Fishing:5:Horde", name="Fishing 300-375 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=300, skillMax=375, faction="Horde", minlevel=45, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
B Master Fishing - The Art of Angling|L|27532 1|RECIPE|33095|ALT|1946,78.0,66.0,Juno Dufrain|N|Sold by: Juno Dufrain near Cenarion Refuge in Zangarmarsh (wiki: Master Fishing - The Art of Angling). Needs Fishing skill 275.|
U Read Master Fishing - The Art of Angling|U|27532|RECIPE|33095|N|Teaches Master Fishing.|
R Eastern Plaguelands|Z|1423; Eastern Plaguelands|N|Fishing locations: 100% catch at skill 300.|
M Fish in Eastern Plaguelands|SKILL|Fishing;375|Z|1423; Eastern Plaguelands|N|Catches here: Lightning Eel, Plated Armorfish, Raw Sunscale Salmon, Raw Nightfin Snapper, Raw Whitescale Salmon. Also works: Felwood, Feralas.|
]==] })

R({ id="prof:tbc:FirstAid:1:Alliance", name="First Aid 1-75 (Alliance)", type="Professions", folder="First Aid", prof="First Aid", skillMin=1, skillMax=75, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice First Aid|RECIPE|3273|ALT|1426,40.1,54.3,Thamner Pol;1429,43.4,65.6,Michelle Belle;1437,10.8,61.3,Fremal Doohickey;1455,54.9,58.5,Nissa Firestone;1438,55.3,56.8,Byancie;1943,48.5,51.8,Anchorite Fateema;1950,54.7,54.0,Anchorite Paetheus;1445,67.6,48.8,Doctor Gustaf VanHowzen;1457,51.7,12.2,Dannelor;1947,39.0,22.5,Nus;1944,22.4,39.3,Burko;1952,30.8,75.9,Anchorite Ensham|
M Linen Bandage|SKILL|First Aid;49|SPELL|3275|COUNT|59|N|About 59 crafts (estimated from the skill colours). 59 Linen Cloth (This item is a drop found on humanoids up to level ~15, and some undead such as the Plaguebone Pillager in the Dead Scar.)|
= Train Heavy Linen Bandage|RECIPE|3276|ALT|1426,40.1,54.3,Thamner Pol;1429,43.4,65.6,Michelle Belle;1437,10.8,61.3,Fremal Doohickey;1455,54.9,58.5,Nissa Firestone;1438,55.3,56.8,Byancie;1943,48.5,51.8,Anchorite Fateema;1950,54.7,54.0,Anchorite Paetheus;1445,67.6,48.8,Doctor Gustaf VanHowzen;1457,51.7,12.2,Dannelor;1947,39.0,22.5,Nus;1944,22.4,39.3,Burko;1952,30.8,75.9,Anchorite Ensham|
M Heavy Linen Bandage|SKILL|First Aid;75|SPELL|3276|COUNT|36|N|About 36 crafts (estimated from the skill colours). 72 Linen Cloth (This item is a drop found on humanoids up to level ~15, and some undead such as the Plaguebone Pillager in the Dead Scar.)|
]==] })

R({ id="prof:tbc:FirstAid:2:Alliance", name="First Aid 75-150 (Alliance)", type="Professions", folder="First Aid", prof="First Aid", skillMin=75, skillMax=150, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman First Aid|RECIPE|3274|ALT|1426,40.1,54.3,Thamner Pol;1429,43.4,65.6,Michelle Belle;1437,10.8,61.3,Fremal Doohickey;1455,54.9,58.5,Nissa Firestone;1438,55.3,56.8,Byancie;1943,48.5,51.8,Anchorite Fateema;1950,54.7,54.0,Anchorite Paetheus;1445,67.6,48.8,Doctor Gustaf VanHowzen;1457,51.7,12.2,Dannelor;1947,39.0,22.5,Nus;1944,22.4,39.3,Burko;1952,30.8,75.9,Anchorite Ensham|N|On Classic some small-town trainers stop at a lower rank; the wiki table no longer says which, so if this one cannot teach it, try a city trainer.|
M Heavy Linen Bandage|SKILL|First Aid;80|SPELL|3276|COUNT|11|N|About 11 crafts (estimated from the skill colours). 22 Linen Cloth (This item is a drop found on humanoids up to level ~15, and some undead such as the Plaguebone Pillager in the Dead Scar.)|
= Train Wool Bandage|RECIPE|3277|ALT|1426,40.1,54.3,Thamner Pol;1429,43.4,65.6,Michelle Belle;1437,10.8,61.3,Fremal Doohickey;1455,54.9,58.5,Nissa Firestone;1438,55.3,56.8,Byancie;1943,48.5,51.8,Anchorite Fateema;1950,54.7,54.0,Anchorite Paetheus;1445,67.6,48.8,Doctor Gustaf VanHowzen;1457,51.7,12.2,Dannelor;1947,39.0,22.5,Nus;1944,22.4,39.3,Burko;1952,30.8,75.9,Anchorite Ensham|
M Wool Bandage|SKILL|First Aid;127|SPELL|3277|COUNT|77|N|About 77 crafts (estimated from the skill colours). 77 Wool Cloth (Wool Cloth can be found as a drop from any number of low to mid-level humanoids.)|
= Train Heavy Wool Bandage|RECIPE|3278|ALT|1426,40.1,54.3,Thamner Pol;1429,43.4,65.6,Michelle Belle;1437,10.8,61.3,Fremal Doohickey;1455,54.9,58.5,Nissa Firestone;1438,55.3,56.8,Byancie;1943,48.5,51.8,Anchorite Fateema;1950,54.7,54.0,Anchorite Paetheus;1445,67.6,48.8,Doctor Gustaf VanHowzen;1457,51.7,12.2,Dannelor;1947,39.0,22.5,Nus;1944,22.4,39.3,Burko;1952,30.8,75.9,Anchorite Ensham|
M Heavy Wool Bandage|SKILL|First Aid;150|SPELL|3278|COUNT|35|N|About 35 crafts (estimated from the skill colours). 70 Wool Cloth (Wool Cloth can be found as a drop from any number of low to mid-level humanoids.)|
]==] })

R({ id="prof:tbc:FirstAid:3:Alliance", name="First Aid 150-225 (Alliance)", type="Professions", folder="First Aid", prof="First Aid", skillMin=150, skillMax=225, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
B Expert First Aid - Under Wraps|L|16084 1|RECIPE|7924|ALT|1417,27.0,58.8,Deneb Walker|N|Sold by: Deneb Walker at Stromgarde Keep in Arathi Highlands (wiki: Expert First Aid - Under Wraps). Needs First Aid skill 125.|
U Read Expert First Aid - Under Wraps|U|16084|RECIPE|7924|N|Teaches Expert First Aid.|
M Heavy Wool Bandage|SKILL|First Aid;162|SPELL|3278|COUNT|29|N|About 29 crafts (estimated from the skill colours). 58 Wool Cloth (Wool Cloth can be found as a drop from any number of low to mid-level humanoids.)|
= Train Silk Bandage|RECIPE|7928|ALT|1426,40.1,54.3,Thamner Pol;1429,43.4,65.6,Michelle Belle;1437,10.8,61.3,Fremal Doohickey;1455,54.9,58.5,Nissa Firestone;1438,55.3,56.8,Byancie;1943,48.5,51.8,Anchorite Fateema;1950,54.7,54.0,Anchorite Paetheus;1445,67.6,48.8,Doctor Gustaf VanHowzen;1457,51.7,12.2,Dannelor;1947,39.0,22.5,Nus;1944,22.4,39.3,Burko;1952,30.8,75.9,Anchorite Ensham|
M Silk Bandage|SKILL|First Aid;199|SPELL|7928|COUNT|87|N|About 87 crafts (estimated from the skill colours). 87 Silk Cloth|
B Manual: Heavy Silk Bandage|L|16112 1|RECIPE|7929|N|The Manual: Heavy Silk Bandage could be purchased|
M Heavy Silk Bandage|SKILL|First Aid;211|SPELL|7929|COUNT|21|N|About 21 crafts (estimated from the skill colours). 42 Silk Cloth|
B Manual: Mageweave Bandage|L|16113 1|RECIPE|10840|N|Manual: Mageweave Bandage|
M Mageweave Bandage|SKILL|First Aid;225|SPELL|10840|COUNT|17|N|About 17 crafts (estimated from the skill colours). 17 Mageweave Cloth|
]==] })

R({ id="prof:tbc:FirstAid:4:Alliance", name="First Aid 225-300 (Alliance)", type="Professions", folder="First Aid", prof="First Aid", skillMin=225, skillMax=300, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
A Alliance Trauma|QID|6625|M|55.2,58.4|Z|1455|FACTION|Alliance|N|From Nissa Firestone.|
T Alliance Trauma|QID|6625|M|67.6,48.8|Z|1445|FACTION|Alliance|N|To Doctor Gustaf VanHowzen.|
A Triage|QID|6624|M|67.6,48.8|Z|1445|FACTION|Alliance|N|From Doctor Gustaf VanHowzen.|
T Triage|QID|6624|M|67.6,48.8|Z|1445|FACTION|Alliance|N|To Doctor Gustaf VanHowzen.|
N Artisan First Aid reward|RECIPE|10846|N|The quest above teaches this rank on this client.|
M Mageweave Bandage|SKILL|First Aid;240|SPELL|10840|COUNT|24|N|About 24 crafts (estimated from the skill colours). 24 Mageweave Cloth|
= Train Heavy Mageweave Bandage|RECIPE|10841|ALT|1426,40.1,54.3,Thamner Pol;1429,43.4,65.6,Michelle Belle;1437,10.8,61.3,Fremal Doohickey;1455,54.9,58.5,Nissa Firestone;1438,55.3,56.8,Byancie;1943,48.5,51.8,Anchorite Fateema;1950,54.7,54.0,Anchorite Paetheus;1445,67.6,48.8,Doctor Gustaf VanHowzen;1457,51.7,12.2,Dannelor;1947,39.0,22.5,Nus;1944,22.4,39.3,Burko;1952,30.8,75.9,Anchorite Ensham|
M Heavy Mageweave Bandage|SKILL|First Aid;260|SPELL|10841|COUNT|25|N|About 25 crafts (estimated from the skill colours). 50 Mageweave Cloth|
= Train Runecloth Bandage|RECIPE|18629|ALT|1426,40.1,54.3,Thamner Pol;1429,43.4,65.6,Michelle Belle;1437,10.8,61.3,Fremal Doohickey;1455,54.9,58.5,Nissa Firestone;1438,55.3,56.8,Byancie;1943,48.5,51.8,Anchorite Fateema;1950,54.7,54.0,Anchorite Paetheus;1445,67.6,48.8,Doctor Gustaf VanHowzen;1457,51.7,12.2,Dannelor;1947,39.0,22.5,Nus;1944,22.4,39.3,Burko;1952,30.8,75.9,Anchorite Ensham|
M Runecloth Bandage|SKILL|First Aid;300|SPELL|18629|COUNT|65|N|About 65 crafts (estimated from the skill colours). 65 Runecloth (Runecloth is a cloth item drop from humanoids in the 51-60 level range.)|
]==] })

R({ id="prof:tbc:FirstAid:5:Alliance", name="First Aid 300-375 (Alliance)", type="Professions", folder="First Aid", prof="First Aid", skillMin=300, skillMax=375, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
B Master First Aid - Doctor in the House|L|22012 1|RECIPE|27028|ALT|1944,22.3,39.4,Burko|N|Sold by: Burko in Hellfire Peninsula (wiki: Master First Aid - Doctor in the House). Needs First Aid skill 300.|
U Read Master First Aid - Doctor in the House|U|22012|RECIPE|27028|N|Teaches Master First Aid.|
= Train Heavy Runecloth Bandage|RECIPE|18630|ALT|1426,40.1,54.3,Thamner Pol;1429,43.4,65.6,Michelle Belle;1437,10.8,61.3,Fremal Doohickey;1455,54.9,58.5,Nissa Firestone;1438,55.3,56.8,Byancie;1943,48.5,51.8,Anchorite Fateema;1950,54.7,54.0,Anchorite Paetheus;1445,67.6,48.8,Doctor Gustaf VanHowzen;1457,51.7,12.2,Dannelor;1947,39.0,22.5,Nus;1944,22.4,39.3,Burko;1952,30.8,75.9,Anchorite Ensham|
M Heavy Runecloth Bandage|SKILL|First Aid;330|SPELL|18630|COUNT|55|N|About 55 crafts (estimated from the skill colours). 110 Runecloth (Runecloth is a cloth item drop from humanoids in the 51-60 level range.)|
B Manual: Netherweave Bandage|L|21992 1|RECIPE|27032|N|Manual: Netherweave Bandage is purchased|
M Netherweave Bandage|SKILL|First Aid;375|SPELL|27032|COUNT|82|N|About 82 crafts (estimated from the skill colours). 82 Netherweave Cloth (This item drops from mobs in Outland, most often from humanoids or humanoid-like creatures.)|
]==] })

R({ id="prof:tbc:FirstAid:1:Horde", name="First Aid 1-75 (Horde)", type="Professions", folder="First Aid", prof="First Aid", skillMin=1, skillMax=75, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice First Aid|RECIPE|3273|ALT|1941,49.0,48.0,Kanaria;1954,77.8,71.1,Alestus;1458,73.5,54.8,Mary Edras;1411,54.1,42.0,Rawrk;1412,46.6,61.5,Vira Younghoof;1456,29.4,21.5,Pand Stonebinder;1944,26.3,62.0,Aresella;1952,30.8,75.9,Anchorite Ensham;1949,53.7,55.0,Fera Palerunner|
M Linen Bandage|SKILL|First Aid;49|SPELL|3275|COUNT|59|N|About 59 crafts (estimated from the skill colours). 59 Linen Cloth (This item is a drop found on humanoids up to level ~15, and some undead such as the Plaguebone Pillager in the Dead Scar.)|
= Train Heavy Linen Bandage|RECIPE|3276|ALT|1941,49.0,48.0,Kanaria;1954,77.8,71.1,Alestus;1458,73.5,54.8,Mary Edras;1411,54.1,42.0,Rawrk;1412,46.6,61.5,Vira Younghoof;1456,29.4,21.5,Pand Stonebinder;1944,26.3,62.0,Aresella;1952,30.8,75.9,Anchorite Ensham;1949,53.7,55.0,Fera Palerunner|
M Heavy Linen Bandage|SKILL|First Aid;75|SPELL|3276|COUNT|36|N|About 36 crafts (estimated from the skill colours). 72 Linen Cloth (This item is a drop found on humanoids up to level ~15, and some undead such as the Plaguebone Pillager in the Dead Scar.)|
]==] })

R({ id="prof:tbc:FirstAid:2:Horde", name="First Aid 75-150 (Horde)", type="Professions", folder="First Aid", prof="First Aid", skillMin=75, skillMax=150, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman First Aid|RECIPE|3274|ALT|1941,49.0,48.0,Kanaria;1954,77.8,71.1,Alestus;1458,73.5,54.8,Mary Edras;1411,54.1,42.0,Rawrk;1412,46.6,61.5,Vira Younghoof;1456,29.4,21.5,Pand Stonebinder;1944,26.3,62.0,Aresella;1952,30.8,75.9,Anchorite Ensham;1949,53.7,55.0,Fera Palerunner|N|On Classic some small-town trainers stop at a lower rank; the wiki table no longer says which, so if this one cannot teach it, try a city trainer.|
M Heavy Linen Bandage|SKILL|First Aid;80|SPELL|3276|COUNT|11|N|About 11 crafts (estimated from the skill colours). 22 Linen Cloth (This item is a drop found on humanoids up to level ~15, and some undead such as the Plaguebone Pillager in the Dead Scar.)|
= Train Wool Bandage|RECIPE|3277|ALT|1941,49.0,48.0,Kanaria;1954,77.8,71.1,Alestus;1458,73.5,54.8,Mary Edras;1411,54.1,42.0,Rawrk;1412,46.6,61.5,Vira Younghoof;1456,29.4,21.5,Pand Stonebinder;1944,26.3,62.0,Aresella;1952,30.8,75.9,Anchorite Ensham;1949,53.7,55.0,Fera Palerunner|
M Wool Bandage|SKILL|First Aid;127|SPELL|3277|COUNT|77|N|About 77 crafts (estimated from the skill colours). 77 Wool Cloth (Wool Cloth can be found as a drop from any number of low to mid-level humanoids.)|
= Train Heavy Wool Bandage|RECIPE|3278|ALT|1941,49.0,48.0,Kanaria;1954,77.8,71.1,Alestus;1458,73.5,54.8,Mary Edras;1411,54.1,42.0,Rawrk;1412,46.6,61.5,Vira Younghoof;1456,29.4,21.5,Pand Stonebinder;1944,26.3,62.0,Aresella;1952,30.8,75.9,Anchorite Ensham;1949,53.7,55.0,Fera Palerunner|
M Heavy Wool Bandage|SKILL|First Aid;150|SPELL|3278|COUNT|35|N|About 35 crafts (estimated from the skill colours). 70 Wool Cloth (Wool Cloth can be found as a drop from any number of low to mid-level humanoids.)|
]==] })

R({ id="prof:tbc:FirstAid:3:Horde", name="First Aid 150-225 (Horde)", type="Professions", folder="First Aid", prof="First Aid", skillMin=150, skillMax=225, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
B Expert First Aid - Under Wraps|L|16084 1|RECIPE|7924|N|Sold by: Balai Lok'Wein at Brackenwall Village in Dustwallow Marsh (wiki: Expert First Aid - Under Wraps). Needs First Aid skill 125.|
U Read Expert First Aid - Under Wraps|U|16084|RECIPE|7924|N|Teaches Expert First Aid.|
M Heavy Wool Bandage|SKILL|First Aid;162|SPELL|3278|COUNT|29|N|About 29 crafts (estimated from the skill colours). 58 Wool Cloth (Wool Cloth can be found as a drop from any number of low to mid-level humanoids.)|
= Train Silk Bandage|RECIPE|7928|ALT|1941,49.0,48.0,Kanaria;1954,77.8,71.1,Alestus;1458,73.5,54.8,Mary Edras;1411,54.1,42.0,Rawrk;1412,46.6,61.5,Vira Younghoof;1456,29.4,21.5,Pand Stonebinder;1944,26.3,62.0,Aresella;1952,30.8,75.9,Anchorite Ensham;1949,53.7,55.0,Fera Palerunner|
M Silk Bandage|SKILL|First Aid;199|SPELL|7928|COUNT|87|N|About 87 crafts (estimated from the skill colours). 87 Silk Cloth|
B Manual: Heavy Silk Bandage|L|16112 1|RECIPE|7929|N|The Manual: Heavy Silk Bandage could be purchased|
M Heavy Silk Bandage|SKILL|First Aid;211|SPELL|7929|COUNT|21|N|About 21 crafts (estimated from the skill colours). 42 Silk Cloth|
B Manual: Mageweave Bandage|L|16113 1|RECIPE|10840|N|Manual: Mageweave Bandage|
M Mageweave Bandage|SKILL|First Aid;225|SPELL|10840|COUNT|17|N|About 17 crafts (estimated from the skill colours). 17 Mageweave Cloth|
]==] })

R({ id="prof:tbc:FirstAid:4:Horde", name="First Aid 225-300 (Horde)", type="Professions", folder="First Aid", prof="First Aid", skillMin=225, skillMax=300, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
A Horde Trauma|QID|6623|M|33.9,70.7|Z|1447|FACTION|Horde|N|From Krenk Choplimb.|
T Horde Trauma|QID|6623|M|73.0,36.0|Z|1417|FACTION|Horde|N|To Doctor Gregory Victor.|
A Triage|QID|6622|M|73.0,36.0|Z|1417|FACTION|Horde|N|From Doctor Gregory Victor.|
C Triage|QID|6622|QO|1|N|15 Patients Saved!|
T Triage|QID|6622|M|73.0,36.0|Z|1417|FACTION|Horde|N|To Doctor Gregory Victor.|
N Artisan First Aid reward|RECIPE|10846|N|The quest above teaches this rank on this client.|
M Mageweave Bandage|SKILL|First Aid;240|SPELL|10840|COUNT|24|N|About 24 crafts (estimated from the skill colours). 24 Mageweave Cloth|
= Train Heavy Mageweave Bandage|RECIPE|10841|ALT|1941,49.0,48.0,Kanaria;1954,77.8,71.1,Alestus;1458,73.5,54.8,Mary Edras;1411,54.1,42.0,Rawrk;1412,46.6,61.5,Vira Younghoof;1456,29.4,21.5,Pand Stonebinder;1944,26.3,62.0,Aresella;1952,30.8,75.9,Anchorite Ensham;1949,53.7,55.0,Fera Palerunner|
M Heavy Mageweave Bandage|SKILL|First Aid;260|SPELL|10841|COUNT|25|N|About 25 crafts (estimated from the skill colours). 50 Mageweave Cloth|
= Train Runecloth Bandage|RECIPE|18629|ALT|1941,49.0,48.0,Kanaria;1954,77.8,71.1,Alestus;1458,73.5,54.8,Mary Edras;1411,54.1,42.0,Rawrk;1412,46.6,61.5,Vira Younghoof;1456,29.4,21.5,Pand Stonebinder;1944,26.3,62.0,Aresella;1952,30.8,75.9,Anchorite Ensham;1949,53.7,55.0,Fera Palerunner|
M Runecloth Bandage|SKILL|First Aid;300|SPELL|18629|COUNT|65|N|About 65 crafts (estimated from the skill colours). 65 Runecloth (Runecloth is a cloth item drop from humanoids in the 51-60 level range.)|
]==] })

R({ id="prof:tbc:FirstAid:5:Horde", name="First Aid 300-375 (Horde)", type="Professions", folder="First Aid", prof="First Aid", skillMin=300, skillMax=375, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
B Master First Aid - Doctor in the House|L|22012 1|RECIPE|27028|ALT|1944,26.0,62.0,Aresella|N|Sold by: Aresella at Falcon Watch in Hellfire Peninsula (wiki: Master First Aid - Doctor in the House). Needs First Aid skill 300.|
U Read Master First Aid - Doctor in the House|U|22012|RECIPE|27028|N|Teaches Master First Aid.|
= Train Heavy Runecloth Bandage|RECIPE|18630|ALT|1941,49.0,48.0,Kanaria;1954,77.8,71.1,Alestus;1458,73.5,54.8,Mary Edras;1411,54.1,42.0,Rawrk;1412,46.6,61.5,Vira Younghoof;1456,29.4,21.5,Pand Stonebinder;1944,26.3,62.0,Aresella;1952,30.8,75.9,Anchorite Ensham;1949,53.7,55.0,Fera Palerunner|
M Heavy Runecloth Bandage|SKILL|First Aid;330|SPELL|18630|COUNT|55|N|About 55 crafts (estimated from the skill colours). 110 Runecloth (Runecloth is a cloth item drop from humanoids in the 51-60 level range.)|
B Manual: Netherweave Bandage|L|21992 1|RECIPE|27032|N|Manual: Netherweave Bandage is purchased|
M Netherweave Bandage|SKILL|First Aid;375|SPELL|27032|COUNT|82|N|About 82 crafts (estimated from the skill colours). 82 Netherweave Cloth (This item drops from mobs in Outland, most often from humanoids or humanoid-like creatures.)|
]==] })

