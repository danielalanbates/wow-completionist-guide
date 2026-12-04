-- Completionist's Guide :: Imported_Professions_mop.lua - GENERATED 2026-11-27 by tools/wiki/gen_professions.py
-- Trainer locations, rank gates, recipe sources, reagent sources and fishing locations are derived from
-- Warcraft Wiki, https://warcraft.wiki.gg, by its contributors, licensed under CC BY-SA 4.0
-- (https://creativecommons.org/licenses/by-sa/4.0/). This data file is shared under the same licence;
-- see Guides/WIKI_DATA_LICENSE.md. Page histories (authors) are on each wiki page.
-- Recipe membership, skill thresholds, reagents and dig sites: Blizzard client tables via wago.tools (facts only).
local _, NS = ...
if NS.flavor ~= "mop" then return end
local R = NS.Guide.Register

R({ id="prof:mop:Cooking:1:Alliance", name="Cooking 1-75 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=75, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice Cooking|RECIPE|2550|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
= Train Spice Bread|RECIPE|37836|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
B Simple Flour|L|30817 38|COUNT|38|N|This item can be purchased from cooking and trade suppliers around the world.|
B Mild Spices|L|2678 38|COUNT|38|N|This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.|
M Spice Bread|SKILL|Cooking;36|SPELL|37836|COUNT|38|N|About 38 crafts (estimated from the skill colours). 38 Simple Flour (This item can be purchased from cooking and trade suppliers around the world.); 38 Mild Spices (This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.)|
M Charred Wolf Meat|SKILL|Cooking;56|SPELL|2538|COUNT|22|N|About 22 crafts (estimated from the skill colours). 22 Stringy Wolf Meat (This item drops from most wolves under level 20.)|
= Train Venison Jerky|RECIPE|93741|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Venison Jerky|SKILL|Cooking;75|SPELL|93741|COUNT|19|N|About 19 crafts (estimated from the skill colours). 19 Stag Flank (This item drops from low-level stags)|
]==] })

R({ id="prof:mop:Cooking:2:Alliance", name="Cooking 75-150 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=75, skillMax=150, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman Cooking|RECIPE|3102|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Venison Jerky|SKILL|Cooking;91|SPELL|93741|COUNT|18|N|About 18 crafts (estimated from the skill colours). 18 Stag Flank (This item drops from low-level stags)|
= Train Crab Cake|RECIPE|2544|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Crab Cake|SKILL|Cooking;126|SPELL|2544|COUNT|37|N|About 37 crafts (estimated from the skill colours). 37 Crawler Meat (This meat is dropped by most Crabs in Ashenvale, Blackfathom Deeps, Darkshore, Desolace, Feralas, and Westfall.)|
= Train Goblin Deviled Clams|RECIPE|6500|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Goblin Deviled Clams|SKILL|Cooking;150|SPELL|6500|COUNT|24|N|About 24 crafts (estimated from the skill colours). 24 Tangy Clam Meat (Tangy Clam Meat is a crafting reagent can be found inside Thick-Shelled Clam and looted from Giant Clams.)|
]==] })

R({ id="prof:mop:Cooking:3:Alliance", name="Cooking 150-225 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=150, skillMax=225, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Expert Cooking|RECIPE|3413|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Goblin Deviled Clams|SKILL|Cooking;176|SPELL|6500|COUNT|28|N|About 28 crafts (estimated from the skill colours). 28 Tangy Clam Meat (Tangy Clam Meat is a crafting reagent can be found inside Thick-Shelled Clam and looted from Giant Clams.)|
= Train Soothing Turtle Bisque|RECIPE|3400|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Soothing Turtle Bisque|SKILL|Cooking;225|SPELL|3400|COUNT|51|N|About 51 crafts (estimated from the skill colours). 51 Turtle Meat (Turtle Meat drops from turtles in Alterac Mountains, Azshara, Blackfathom Deeps, Dustwallow Marsh, Hillsbrad Foothills, Maraudon, Old Hillsbrad...)|
]==] })

R({ id="prof:mop:Cooking:4:Alliance", name="Cooking 225-300 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=225, skillMax=300, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Artisan Cooking|RECIPE|18260|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
= Train Spotted Yellowtail|RECIPE|18238|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Spotted Yellowtail|SKILL|Cooking;257|SPELL|18238|COUNT|34|N|About 34 crafts (estimated from the skill colours). 34 Raw Spotted Yellowtail (Raw Spotted Yellowtail can be fished from saltwater (Especially Tanaris) , and can also be looted from most level 41-52 humanoid monsters.)|
= Train Poached Sunscale Salmon|RECIPE|18244|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Poached Sunscale Salmon|SKILL|Cooking;288|SPELL|18244|COUNT|39|N|About 39 crafts (estimated from the skill colours). 39 Raw Sunscale Salmon (They can also be found in Winterspring and Eastern and Western Plaguelands.)|
B Recipe: Mightfish Steak|L|13948 1|RECIPE|18246|N|Recipe: Mightfish Steak can be purchased|
M Mightfish Steak|SKILL|Cooking;300|SPELL|18246|COUNT|12|N|About 12 crafts (estimated from the skill colours). 12 Large Raw Mightfish (Large Raw Mightfish can be fished from open seawater in Swamp of Sorrows and Blasted Lands.)|
]==] })

R({ id="prof:mop:Cooking:5:Alliance", name="Cooking 300-375 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=300, skillMax=375, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Master Cooking|RECIPE|33359|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
= Train Golden Carp Consomme|RECIPE|104237|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Golden Carp Consomme|SKILL|Cooking;302|SPELL|104237|COUNT|3|N|About 3 crafts (estimated from the skill colours). 6 Golden Carp (Golden Carp is fished from the waters of Pandaria.)|
B Recipe: Buzzard Bites|L|27684 1|RECIPE|33279|N|Recipe: Buzzard Bites is a quest reward from Smooth as Butter.|
M Buzzard Bites|SKILL|Cooking;326|SPELL|33279|COUNT|25|N|About 25 crafts (estimated from the skill colours). 25 Buzzard Meat|
B Recipe: Blackened Sporefish|L|27696 1|RECIPE|33292|N|Recipe: Blackened Sporefish can be purchased from Juno Dufrain in Zangarmarsh.|
M Blackened Sporefish|SKILL|Cooking;335|SPELL|33292|COUNT|10|N|About 10 crafts (estimated from the skill colours). 10 Zangarian Sporefish (Zangarian Sporefish are fished from the waters in Zangarmarsh.)|
= Train Stewed Trout|RECIPE|42296|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Stewed Trout|SKILL|Cooking;348|SPELL|42296|COUNT|21|N|About 21 crafts (estimated from the skill colours). 21 Barbed Gill Trout (It can be fished from all the lakes of Outland.)|
B Recipe: Mok'Nathal Shortribs|L|31675 1|RECIPE|38867|N|This recipe is a quest reward from completing Mok'Nathal Treats.|
M Mok'Nathal Shortribs|SKILL|Cooking;350|SPELL|38867|COUNT|2|N|About 2 crafts (estimated from the skill colours). 2 Raptor Ribs (Raptor Ribs drop from raptors in the Blade's Edge Mountains)|
= Train Smoked Rockfin|RECIPE|45560|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Smoked Rockfin|SKILL|Cooking;362|SPELL|45560|COUNT|15|N|About 15 crafts (estimated from the skill colours). 15 Rockfin Grouper (Rockfin Groupers are found by fishing in the sea around the continent of Northrend.)|
= Train Mammoth Meal|RECIPE|45549|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Mammoth Meal|SKILL|Cooking;375|SPELL|45549|COUNT|19|N|About 19 crafts (estimated from the skill colours). 19 Chunk o' Mammoth (Chunks o' Mammoth drop from mammoths)|
]==] })

R({ id="prof:mop:Cooking:6:Alliance", name="Cooking 375-450 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=375, skillMax=450, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Grand Master Cooking|RECIPE|51296|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Mammoth Meal|SKILL|Cooking;391|SPELL|45549|COUNT|33|N|About 33 crafts (estimated from the skill colours). 33 Chunk o' Mammoth (Chunks o' Mammoth drop from mammoths)|
N Get the Skewered Peanut Chicken recipe|RECIPE|124234|N|Chin and Sungshin Ironpaw in Pandaria|
B Farm Chicken|L|74659 24|COUNT|24|N|Farm Chicken can be purchased|
M Skewered Peanut Chicken|SKILL|Cooking;415|SPELL|124234|COUNT|24|N|About 24 crafts (estimated from the skill colours). 24 Farm Chicken (Farm Chicken can be purchased)|
= Train Darkbrew Lager|RECIPE|88015|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
B Skin of Dwarven Stout|L|2596 20|COUNT|20|N|Skins of Dwarven Stout can be purchased from bartenders in Azeroth and Outland.|
B Jug of Badlands Bourbon|L|2595 10|COUNT|10|N|Jugs of Badlands Bourbon can be purchased from most bartenders and some innkeepers.|
M Darkbrew Lager|SKILL|Cooking;425|SPELL|88015|COUNT|10|N|About 10 crafts (estimated from the skill colours). 20 Skin of Dwarven Stout (Skins of Dwarven Stout can be purchased from bartenders in Azeroth and Outland.); 10 Jug of Badlands Bourbon (Jugs of Badlands Bourbon can be purchased from most bartenders and some innkeepers.)|
= Train Blackened Surprise|RECIPE|88006|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Blackened Surprise|SKILL|Cooking;450|SPELL|88006|COUNT|25|N|About 25 crafts (estimated from the skill colours). 25 Toughened Flesh (Chasm Stalker in the Abyssal Depths It can also be found in Crate of Tasty Meat which is purchased from Jon Casper‎ in Stormwind and Shazdar in...)|
]==] })

R({ id="prof:mop:Cooking:7:Alliance", name="Cooking 450-525 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=450, skillMax=525, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Illustrious Grand Master Cooking|RECIPE|88053|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Blackened Surprise|SKILL|Cooking;463|SPELL|88006|COUNT|28|N|About 28 crafts (estimated from the skill colours). 28 Toughened Flesh (Chasm Stalker in the Abyssal Depths It can also be found in Crate of Tasty Meat which is purchased from Jon Casper‎ in Stormwind and Shazdar in...)|
B Recipe: Lavascale Fillet|L|65407 1|RECIPE|88024|N|This item can be purchased|
M Lavascale Fillet|SKILL|Cooking;475|SPELL|88024|COUNT|15|N|About 15 crafts (estimated from the skill colours). 15 Lavascale Catfish (Lavascale Catfish are fished in freshwater areas of Uldum and mercury in Deepholm.)|
B Recipe: Tender Baked Turtle|L|65419 1|RECIPE|88046|N|This item can be purchased|
M Tender Baked Turtle|SKILL|Cooking;500|SPELL|88046|COUNT|31|N|About 31 crafts (estimated from the skill colours). 31 Giant Turtle Tongue (Nemesis in The Crucible of Flame It can also be found in Crate of Tasty Meat which is purchased from Jon Casper‎ in Stormwind and Shazdar in...)|
B Recipe: Beer-Basted Crocolisk|L|65429 1|RECIPE|88005|N|This item can be purchased|
M Beer-Basted Crocolisk|SKILL|Cooking;524|SPELL|88005|COUNT|35|N|About 35 crafts (estimated from the skill colours). 35 Crocolisk Tail (Riverbed Crocolisk in Uldum It can also be found in Crate of Tasty Meat which is purchased from Jon Casper in Stormwind and Shazdar in Orgrimmar.)|
B Recipe: Broiled Dragon Feast|L|62799 1|RECIPE|88011|N|This item is sold by vendors after completing the guild achievement Set the Oven to "Cataclysmic": You will also need to purchase this...|
M Broiled Dragon Feast|SKILL|Cooking;525|SPELL|88011|COUNT|1|N|About 1 crafts (estimated from the skill colours). 3 Dragon Flank (Dragon Flank drops from dragons and dragonkin in content.); 2 Delicate Wing (Tawny Owl in the Twilight Highlands It can also be found in Crate of Tasty Meat which is purchased from Jon Casper‎ in Stormwind and Shazdar in...)|
]==] })

R({ id="prof:mop:Cooking:8:Alliance", name="Cooking 525-600 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=525, skillMax=600, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Zen Master Cooking|RECIPE|104381|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman;100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
A So You Want to Be a Chef...|QID|31281|M|53.6,51.2|Z|376|FACTION|Alliance|N|From Sungshin Ironpaw.|
C So You Want to Be a Chef...|QID|31281|QO|1|N|Make Sliced Peaches (5)|
C So You Want to Be a Chef...|QID|31281|QO|2|N|Sliced Peaches (5)|
T So You Want to Be a Chef...|QID|31281|M|53.6,51.2|Z|376|FACTION|Alliance|N|To Sungshin Ironpaw.|
A Ready for Greatness|QID|31302|M|53.6,51.2|Z|376|FACTION|Alliance|N|From Sungshin Ironpaw.|
C Ready for Greatness|QID|31302|QO|1|N|Make 5 Rice Pudding|
C Ready for Greatness|QID|31302|QO|2|N|5 Rice Pudding|
T Ready for Greatness|QID|31302|M|53.6,51.2|Z|376|FACTION|Alliance|N|To Sungshin Ironpaw.|
A Way of the Grill|QID|31311|M|53.6,51.2|Z|376|FACTION|Alliance|N|From Sungshin Ironpaw.|
C Way of the Grill|QID|31311|QO|1|N|Raw Tiger Steak x5|
T Way of the Grill|QID|31311|M|53.0,51.3|Z|376|FACTION|Alliance|N|To Kol Ironpaw.|
N Way of the Grill|N|Pandaren cooking past 525 is learned through one of six Ways; this plan uses the Way of the Grill (Kol Ironpaw). Your Cooking skill is that of your best Way.|
= Train Charbroiled Tiger Steak|RECIPE|104298|ALT|376,53.0,51.3,Kol Ironpaw|N|Only Kol Ironpaw teaches it.|
M Charbroiled Tiger Steak|SKILL|Cooking;555|SPELL|104298|COUNT|37|N|About 37 crafts (estimated from the skill colours). 37 Raw Tiger Steak (Raw Tiger Steak drops from tigers on Pandaria, and can also be purchased from Nam Ironpaw at Halfhill Market in Valley of the Four Winds.)|
= Train Eternal Blossom Fish|RECIPE|104299|ALT|376,53.0,51.3,Kol Ironpaw|N|Only Kol Ironpaw teaches it.|
M Eternal Blossom Fish|SKILL|Cooking;575|SPELL|104299|COUNT|10|N|About 10 crafts (estimated from the skill colours). 10 Jade Lungfish (They can also be purchased from Nam Ironpaw at Halfhill Market in Valley of the Four Winds; one Ironpaw Token purchases a Sack of Jade Lungfish which...); 50 Striped Melon (They can be found on any hozen or jinyu on Pandaria as well as grown at Sunsong Ranch from Striped Melon Seeds.)|
= Train Banquet of the Grill|RECIPE|125141|ALT|376,53.0,51.3,Kol Ironpaw|N|Only Kol Ironpaw teaches it.|
B 100 Year Soy Sauce|L|74853 6|COUNT|6|N|100 Year Soy Sauce is sold by Nam Ironpaw in the Valley of the Four Winds for .|
M Banquet of the Grill|SKILL|Cooking;600|SPELL|125141|COUNT|6|N|About 6 crafts (estimated from the skill colours). 6 100 Year Soy Sauce (100 Year Soy Sauce is sold by Nam Ironpaw in the Valley of the Four Winds for .); 60 Redbelly Mandarin (They can also be purchased from Nam Ironpaw at Halfhill Market in Valley of the Four Winds; one Ironpaw Token purchases a Sack of Redbelly Mandarin...); 60 Raw Crab Meat (Raw Crab Meat drops from crabs on Pandaria, and can also be purchased from Nam Ironpaw at Halfhill Market in Valley of the Four Winds.); 300 White Turnip (They can be found on any yaungol on Pandaria as well as grown at Sunsong Ranch from White Turnip Seeds.)|
]==] })

R({ id="prof:mop:Cooking:1:Horde", name="Cooking 1-75 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=75, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice Cooking|RECIPE|2550|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
= Train Spice Bread|RECIPE|37836|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
B Simple Flour|L|30817 38|COUNT|38|N|This item can be purchased from cooking and trade suppliers around the world.|
B Mild Spices|L|2678 38|COUNT|38|N|This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.|
M Spice Bread|SKILL|Cooking;36|SPELL|37836|COUNT|38|N|About 38 crafts (estimated from the skill colours). 38 Simple Flour (This item can be purchased from cooking and trade suppliers around the world.); 38 Mild Spices (This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.)|
M Charred Wolf Meat|SKILL|Cooking;56|SPELL|2538|COUNT|22|N|About 22 crafts (estimated from the skill colours). 22 Stringy Wolf Meat (This item drops from most wolves under level 20.)|
= Train Venison Jerky|RECIPE|93741|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Venison Jerky|SKILL|Cooking;75|SPELL|93741|COUNT|19|N|About 19 crafts (estimated from the skill colours). 19 Stag Flank (This item drops from low-level stags)|
]==] })

R({ id="prof:mop:Cooking:2:Horde", name="Cooking 75-150 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=75, skillMax=150, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman Cooking|RECIPE|3102|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Venison Jerky|SKILL|Cooking;91|SPELL|93741|COUNT|18|N|About 18 crafts (estimated from the skill colours). 18 Stag Flank (This item drops from low-level stags)|
= Train Crab Cake|RECIPE|2544|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Crab Cake|SKILL|Cooking;126|SPELL|2544|COUNT|37|N|About 37 crafts (estimated from the skill colours). 37 Crawler Meat (This meat is dropped by most Crabs in Ashenvale, Blackfathom Deeps, Darkshore, Desolace, Feralas, and Westfall.)|
= Train Goblin Deviled Clams|RECIPE|6500|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Goblin Deviled Clams|SKILL|Cooking;150|SPELL|6500|COUNT|24|N|About 24 crafts (estimated from the skill colours). 24 Tangy Clam Meat (Tangy Clam Meat is a crafting reagent can be found inside Thick-Shelled Clam and looted from Giant Clams.)|
]==] })

R({ id="prof:mop:Cooking:3:Horde", name="Cooking 150-225 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=150, skillMax=225, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Expert Cooking|RECIPE|3413|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Goblin Deviled Clams|SKILL|Cooking;176|SPELL|6500|COUNT|28|N|About 28 crafts (estimated from the skill colours). 28 Tangy Clam Meat (Tangy Clam Meat is a crafting reagent can be found inside Thick-Shelled Clam and looted from Giant Clams.)|
= Train Soothing Turtle Bisque|RECIPE|3400|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Soothing Turtle Bisque|SKILL|Cooking;225|SPELL|3400|COUNT|51|N|About 51 crafts (estimated from the skill colours). 51 Turtle Meat (Turtle Meat drops from turtles in Alterac Mountains, Azshara, Blackfathom Deeps, Dustwallow Marsh, Hillsbrad Foothills, Maraudon, Old Hillsbrad...)|
]==] })

R({ id="prof:mop:Cooking:4:Horde", name="Cooking 225-300 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=225, skillMax=300, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Artisan Cooking|RECIPE|18260|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
= Train Spotted Yellowtail|RECIPE|18238|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Spotted Yellowtail|SKILL|Cooking;257|SPELL|18238|COUNT|34|N|About 34 crafts (estimated from the skill colours). 34 Raw Spotted Yellowtail (Raw Spotted Yellowtail can be fished from saltwater (Especially Tanaris) , and can also be looted from most level 41-52 humanoid monsters.)|
= Train Poached Sunscale Salmon|RECIPE|18244|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Poached Sunscale Salmon|SKILL|Cooking;288|SPELL|18244|COUNT|39|N|About 39 crafts (estimated from the skill colours). 39 Raw Sunscale Salmon (They can also be found in Winterspring and Eastern and Western Plaguelands.)|
B Recipe: Mightfish Steak|L|13948 1|RECIPE|18246|N|Recipe: Mightfish Steak can be purchased|
M Mightfish Steak|SKILL|Cooking;300|SPELL|18246|COUNT|12|N|About 12 crafts (estimated from the skill colours). 12 Large Raw Mightfish (Large Raw Mightfish can be fished from open seawater in Swamp of Sorrows and Blasted Lands.)|
]==] })

R({ id="prof:mop:Cooking:5:Horde", name="Cooking 300-375 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=300, skillMax=375, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Master Cooking|RECIPE|33359|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
= Train Golden Carp Consomme|RECIPE|104237|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Golden Carp Consomme|SKILL|Cooking;302|SPELL|104237|COUNT|3|N|About 3 crafts (estimated from the skill colours). 6 Golden Carp (Golden Carp is fished from the waters of Pandaria.)|
B Recipe: Buzzard Bites|L|27684 1|RECIPE|33279|N|Recipe: Buzzard Bites is a quest reward from Smooth as Butter.|
M Buzzard Bites|SKILL|Cooking;326|SPELL|33279|COUNT|25|N|About 25 crafts (estimated from the skill colours). 25 Buzzard Meat|
B Recipe: Blackened Sporefish|L|27696 1|RECIPE|33292|N|Recipe: Blackened Sporefish can be purchased from Juno Dufrain in Zangarmarsh.|
M Blackened Sporefish|SKILL|Cooking;335|SPELL|33292|COUNT|10|N|About 10 crafts (estimated from the skill colours). 10 Zangarian Sporefish (Zangarian Sporefish are fished from the waters in Zangarmarsh.)|
= Train Stewed Trout|RECIPE|42296|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Stewed Trout|SKILL|Cooking;348|SPELL|42296|COUNT|21|N|About 21 crafts (estimated from the skill colours). 21 Barbed Gill Trout (It can be fished from all the lakes of Outland.)|
B Recipe: Mok'Nathal Shortribs|L|31675 1|RECIPE|38867|N|This recipe is a quest reward from completing Mok'Nathal Treats.|
M Mok'Nathal Shortribs|SKILL|Cooking;350|SPELL|38867|COUNT|2|N|About 2 crafts (estimated from the skill colours). 2 Raptor Ribs (Raptor Ribs drop from raptors in the Blade's Edge Mountains)|
= Train Smoked Rockfin|RECIPE|45560|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Smoked Rockfin|SKILL|Cooking;362|SPELL|45560|COUNT|15|N|About 15 crafts (estimated from the skill colours). 15 Rockfin Grouper (Rockfin Groupers are found by fishing in the sea around the continent of Northrend.)|
= Train Mammoth Meal|RECIPE|45549|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Mammoth Meal|SKILL|Cooking;375|SPELL|45549|COUNT|19|N|About 19 crafts (estimated from the skill colours). 19 Chunk o' Mammoth (Chunks o' Mammoth drop from mammoths)|
]==] })

R({ id="prof:mop:Cooking:6:Horde", name="Cooking 375-450 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=375, skillMax=450, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Grand Master Cooking|RECIPE|51296|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Mammoth Meal|SKILL|Cooking;391|SPELL|45549|COUNT|33|N|About 33 crafts (estimated from the skill colours). 33 Chunk o' Mammoth (Chunks o' Mammoth drop from mammoths)|
N Get the Skewered Peanut Chicken recipe|RECIPE|124234|N|Chin and Sungshin Ironpaw in Pandaria|
B Farm Chicken|L|74659 24|COUNT|24|N|Farm Chicken can be purchased|
M Skewered Peanut Chicken|SKILL|Cooking;415|SPELL|124234|COUNT|24|N|About 24 crafts (estimated from the skill colours). 24 Farm Chicken (Farm Chicken can be purchased)|
= Train Darkbrew Lager|RECIPE|88015|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
B Skin of Dwarven Stout|L|2596 20|COUNT|20|N|Skins of Dwarven Stout can be purchased from bartenders in Azeroth and Outland.|
B Jug of Badlands Bourbon|L|2595 10|COUNT|10|N|Jugs of Badlands Bourbon can be purchased from most bartenders and some innkeepers.|
M Darkbrew Lager|SKILL|Cooking;425|SPELL|88015|COUNT|10|N|About 10 crafts (estimated from the skill colours). 20 Skin of Dwarven Stout (Skins of Dwarven Stout can be purchased from bartenders in Azeroth and Outland.); 10 Jug of Badlands Bourbon (Jugs of Badlands Bourbon can be purchased from most bartenders and some innkeepers.)|
= Train Blackened Surprise|RECIPE|88006|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Blackened Surprise|SKILL|Cooking;450|SPELL|88006|COUNT|25|N|About 25 crafts (estimated from the skill colours). 25 Toughened Flesh (Chasm Stalker in the Abyssal Depths It can also be found in Crate of Tasty Meat which is purchased from Jon Casper‎ in Stormwind and Shazdar in...)|
]==] })

R({ id="prof:mop:Cooking:7:Horde", name="Cooking 450-525 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=450, skillMax=525, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Illustrious Grand Master Cooking|RECIPE|88053|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Blackened Surprise|SKILL|Cooking;463|SPELL|88006|COUNT|28|N|About 28 crafts (estimated from the skill colours). 28 Toughened Flesh (Chasm Stalker in the Abyssal Depths It can also be found in Crate of Tasty Meat which is purchased from Jon Casper‎ in Stormwind and Shazdar in...)|
B Recipe: Lavascale Fillet|L|65407 1|RECIPE|88024|N|This item can be purchased|
M Lavascale Fillet|SKILL|Cooking;475|SPELL|88024|COUNT|15|N|About 15 crafts (estimated from the skill colours). 15 Lavascale Catfish (Lavascale Catfish are fished in freshwater areas of Uldum and mercury in Deepholm.)|
B Recipe: Tender Baked Turtle|L|65419 1|RECIPE|88046|N|This item can be purchased|
M Tender Baked Turtle|SKILL|Cooking;500|SPELL|88046|COUNT|31|N|About 31 crafts (estimated from the skill colours). 31 Giant Turtle Tongue (Nemesis in The Crucible of Flame It can also be found in Crate of Tasty Meat which is purchased from Jon Casper‎ in Stormwind and Shazdar in...)|
B Recipe: Beer-Basted Crocolisk|L|65429 1|RECIPE|88005|N|This item can be purchased|
M Beer-Basted Crocolisk|SKILL|Cooking;524|SPELL|88005|COUNT|35|N|About 35 crafts (estimated from the skill colours). 35 Crocolisk Tail (Riverbed Crocolisk in Uldum It can also be found in Crate of Tasty Meat which is purchased from Jon Casper in Stormwind and Shazdar in Orgrimmar.)|
B Recipe: Broiled Dragon Feast|L|62799 1|RECIPE|88011|N|This item is sold by vendors after completing the guild achievement Set the Oven to "Cataclysmic": You will also need to purchase this...|
M Broiled Dragon Feast|SKILL|Cooking;525|SPELL|88011|COUNT|1|N|About 1 crafts (estimated from the skill colours). 3 Dragon Flank (Dragon Flank drops from dragons and dragonkin in content.); 2 Delicate Wing (Tawny Owl in the Twilight Highlands It can also be found in Crate of Tasty Meat which is purchased from Jon Casper‎ in Stormwind and Shazdar in...)|
]==] })

R({ id="prof:mop:Cooking:8:Horde", name="Cooking 525-600 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=525, skillMax=600, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Zen Master Cooking|RECIPE|104381|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;998,62.8,44.2,Eunice Burch;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja;100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper;114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;118,72.5,20.8,Bethany Cromwell;371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
A So You Want to Be a Chef...|QID|31281|M|53.6,51.2|Z|376|FACTION|Horde|N|From Sungshin Ironpaw.|
C So You Want to Be a Chef...|QID|31281|QO|1|N|Make Sliced Peaches (5)|
C So You Want to Be a Chef...|QID|31281|QO|2|N|Sliced Peaches (5)|
T So You Want to Be a Chef...|QID|31281|M|53.6,51.2|Z|376|FACTION|Horde|N|To Sungshin Ironpaw.|
A Ready for Greatness|QID|31302|M|53.6,51.2|Z|376|FACTION|Horde|N|From Sungshin Ironpaw.|
C Ready for Greatness|QID|31302|QO|1|N|Make 5 Rice Pudding|
C Ready for Greatness|QID|31302|QO|2|N|5 Rice Pudding|
T Ready for Greatness|QID|31302|M|53.6,51.2|Z|376|FACTION|Horde|N|To Sungshin Ironpaw.|
A Way of the Grill|QID|31311|M|53.6,51.2|Z|376|FACTION|Horde|N|From Sungshin Ironpaw.|
C Way of the Grill|QID|31311|QO|1|N|Raw Tiger Steak x5|
T Way of the Grill|QID|31311|M|53.0,51.3|Z|376|FACTION|Horde|N|To Kol Ironpaw.|
N Way of the Grill|N|Pandaren cooking past 525 is learned through one of six Ways; this plan uses the Way of the Grill (Kol Ironpaw). Your Cooking skill is that of your best Way.|
= Train Charbroiled Tiger Steak|RECIPE|104298|ALT|376,53.0,51.3,Kol Ironpaw|N|Only Kol Ironpaw teaches it.|
M Charbroiled Tiger Steak|SKILL|Cooking;555|SPELL|104298|COUNT|37|N|About 37 crafts (estimated from the skill colours). 37 Raw Tiger Steak (Raw Tiger Steak drops from tigers on Pandaria, and can also be purchased from Nam Ironpaw at Halfhill Market in Valley of the Four Winds.)|
= Train Eternal Blossom Fish|RECIPE|104299|ALT|376,53.0,51.3,Kol Ironpaw|N|Only Kol Ironpaw teaches it.|
M Eternal Blossom Fish|SKILL|Cooking;575|SPELL|104299|COUNT|10|N|About 10 crafts (estimated from the skill colours). 10 Jade Lungfish (They can also be purchased from Nam Ironpaw at Halfhill Market in Valley of the Four Winds; one Ironpaw Token purchases a Sack of Jade Lungfish which...); 50 Striped Melon (They can be found on any hozen or jinyu on Pandaria as well as grown at Sunsong Ranch from Striped Melon Seeds.)|
= Train Banquet of the Grill|RECIPE|125141|ALT|376,53.0,51.3,Kol Ironpaw|N|Only Kol Ironpaw teaches it.|
B 100 Year Soy Sauce|L|74853 6|COUNT|6|N|100 Year Soy Sauce is sold by Nam Ironpaw in the Valley of the Four Winds for .|
M Banquet of the Grill|SKILL|Cooking;600|SPELL|125141|COUNT|6|N|About 6 crafts (estimated from the skill colours). 6 100 Year Soy Sauce (100 Year Soy Sauce is sold by Nam Ironpaw in the Valley of the Four Winds for .); 60 Redbelly Mandarin (They can also be purchased from Nam Ironpaw at Halfhill Market in Valley of the Four Winds; one Ironpaw Token purchases a Sack of Redbelly Mandarin...); 60 Raw Crab Meat (Raw Crab Meat drops from crabs on Pandaria, and can also be purchased from Nam Ironpaw at Halfhill Market in Valley of the Four Winds.); 300 White Turnip (They can be found on any yaungol on Pandaria as well as grown at Sunsong Ranch from White Turnip Seeds.)|
]==] })

R({ id="prof:mop:Fishing:1:Alliance", name="Fishing 1-75 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=75, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice Fishing|RECIPE|7620|ALT|37,47.5,62.3,Lee Brown;469,62.2,38.3,Paxton Ganter;48,40.6,39.5,Warg Deepwater;49,27.0,50.1,Matthew Hooper;56,8.1,58.5,Harold Riggs;84,55.1,69.5,Arnold Leland;87,48.5,6.5,Grimnur Stonebrand;210,41.6,73.4,Myizz Luckycatch;57,55.9,93.5,Androl Oakhand;97,61.1,54.2,Diktynna;70,69.2,51.8,"Dirty" Michael Crowe;69,45.2,41.4,Brannock;89,47.6,56.7,Astaia;103,31.6,14.8,Erett;108,38.6,12.8,Old Man Barlo;102,78.0,65.3,Juno Dufrain;114,57.8,71.6,Old Man Robert;117,60.3,64.0,Byron Welwick;376,58.9,47.0,Ben of the Booming Voice;418,68.3,43.4,Nat Pagle;379,51.0,40.2,Master Lo|
N Get a Fishing Pole|N|Sold by general goods and fishing supply vendors; a pole is optional for the first casts (wiki: Fishing Poles).|
R Azuremyst Isle|Z|97; Azuremyst Isle|N|Fishing locations: 100% catch at skill 25.|
M Fish in Azuremyst Isle|SKILL|Fishing;75|Z|97; Azuremyst Isle|N|Catches here: Raw Slitherskin Mackerel, Raw Longjaw Mud Snapper, Raw Brilliant Smallfish. Also works: Dun Morogh, Elwynn Forest.|
]==] })

R({ id="prof:mop:Fishing:2:Alliance", name="Fishing 75-150 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=75, skillMax=150, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman Fishing|RECIPE|7731|ALT|37,47.5,62.3,Lee Brown;469,62.2,38.3,Paxton Ganter;48,40.6,39.5,Warg Deepwater;49,27.0,50.1,Matthew Hooper;56,8.1,58.5,Harold Riggs;84,55.1,69.5,Arnold Leland;87,48.5,6.5,Grimnur Stonebrand;210,41.6,73.4,Myizz Luckycatch;57,55.9,93.5,Androl Oakhand;97,61.1,54.2,Diktynna;70,69.2,51.8,"Dirty" Michael Crowe;69,45.2,41.4,Brannock;89,47.6,56.7,Astaia;103,31.6,14.8,Erett;108,38.6,12.8,Old Man Barlo;102,78.0,65.3,Juno Dufrain;114,57.8,71.6,Old Man Robert;117,60.3,64.0,Byron Welwick;376,58.9,47.0,Ben of the Booming Voice;418,68.3,43.4,Nat Pagle;379,51.0,40.2,Master Lo|
R Azshara|Z|76; Azshara|N|Fishing locations: 100% catch at skill 75.|
M Fish in Azshara|SKILL|Fishing;150|Z|76; Azshara|N|Catches here: Oily Blackmouth, Raw Longjaw Mud Snapper, Raw Rainbow Fin Albacore, Raw Slitherskin Mackerel, Raw Sagefish. Also works: Bloodmyst Isle, Darkshore.|
]==] })

R({ id="prof:mop:Fishing:3:Alliance", name="Fishing 150-225 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=150, skillMax=225, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Expert Fishing|RECIPE|7732|ALT|37,47.5,62.3,Lee Brown;469,62.2,38.3,Paxton Ganter;48,40.6,39.5,Warg Deepwater;49,27.0,50.1,Matthew Hooper;56,8.1,58.5,Harold Riggs;84,55.1,69.5,Arnold Leland;87,48.5,6.5,Grimnur Stonebrand;210,41.6,73.4,Myizz Luckycatch;57,55.9,93.5,Androl Oakhand;97,61.1,54.2,Diktynna;70,69.2,51.8,"Dirty" Michael Crowe;69,45.2,41.4,Brannock;89,47.6,56.7,Astaia;103,31.6,14.8,Erett;108,38.6,12.8,Old Man Barlo;102,78.0,65.3,Juno Dufrain;114,57.8,71.6,Old Man Robert;117,60.3,64.0,Byron Welwick;376,58.9,47.0,Ben of the Booming Voice;418,68.3,43.4,Nat Pagle;379,51.0,40.2,Master Lo|
R Arathi Highlands|Z|14; Arathi Highlands|N|Fishing locations: 100% catch at skill 150.|
M Fish in Arathi Highlands|SKILL|Fishing;225|Z|14; Arathi Highlands|N|Catches here: Firefin Snapper, Oily Blackmouth, Raw Bristle Whisker Catfish, Raw Mithril Head Trout, Raw Greater Sagefish. Also works: Ashenvale, Duskwood.|
]==] })

R({ id="prof:mop:Fishing:4:Alliance", name="Fishing 225-300 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=225, skillMax=300, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Artisan Fishing|RECIPE|18248|ALT|37,47.5,62.3,Lee Brown;469,62.2,38.3,Paxton Ganter;48,40.6,39.5,Warg Deepwater;49,27.0,50.1,Matthew Hooper;56,8.1,58.5,Harold Riggs;84,55.1,69.5,Arnold Leland;87,48.5,6.5,Grimnur Stonebrand;210,41.6,73.4,Myizz Luckycatch;57,55.9,93.5,Androl Oakhand;97,61.1,54.2,Diktynna;70,69.2,51.8,"Dirty" Michael Crowe;69,45.2,41.4,Brannock;89,47.6,56.7,Astaia;103,31.6,14.8,Erett;108,38.6,12.8,Old Man Barlo;102,78.0,65.3,Juno Dufrain;114,57.8,71.6,Old Man Robert;117,60.3,64.0,Byron Welwick;376,58.9,47.0,Ben of the Booming Voice;418,68.3,43.4,Nat Pagle;379,51.0,40.2,Master Lo|
R Desolace|Z|66; Desolace|N|Fishing locations: 100% catch at skill 225.|
M Fish in Desolace|SKILL|Fishing;300|Z|66; Desolace|N|Catches here: Oily Blackmouth, Firefin Snapper, Raw Bristle Whisker Catfish, Raw Mithril Head Trout, Raw Rockscale Cod. Also works: Dustwallow Marsh, Southern Barrens.|
]==] })

R({ id="prof:mop:Fishing:5:Alliance", name="Fishing 300-375 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=300, skillMax=375, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Master Fishing|RECIPE|33095|ALT|37,47.5,62.3,Lee Brown;469,62.2,38.3,Paxton Ganter;48,40.6,39.5,Warg Deepwater;49,27.0,50.1,Matthew Hooper;56,8.1,58.5,Harold Riggs;84,55.1,69.5,Arnold Leland;87,48.5,6.5,Grimnur Stonebrand;210,41.6,73.4,Myizz Luckycatch;57,55.9,93.5,Androl Oakhand;97,61.1,54.2,Diktynna;70,69.2,51.8,"Dirty" Michael Crowe;69,45.2,41.4,Brannock;89,47.6,56.7,Astaia;103,31.6,14.8,Erett;108,38.6,12.8,Old Man Barlo;102,78.0,65.3,Juno Dufrain;114,57.8,71.6,Old Man Robert;117,60.3,64.0,Byron Welwick;376,58.9,47.0,Ben of the Booming Voice;418,68.3,43.4,Nat Pagle;379,51.0,40.2,Master Lo|
R Eastern Plaguelands|Z|23; Eastern Plaguelands|N|Fishing locations: 100% catch at skill 300.|
M Fish in Eastern Plaguelands|SKILL|Fishing;375|Z|23; Eastern Plaguelands|N|Catches here: Lightning Eel, Plated Armorfish, Raw Sunscale Salmon, Raw Nightfin Snapper, Raw Whitescale Salmon. Also works: Felwood, Feralas.|
]==] })

R({ id="prof:mop:Fishing:6:Alliance", name="Fishing 375-450 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=375, skillMax=450, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Grand Master Fishing|RECIPE|51294|ALT|37,47.5,62.3,Lee Brown;469,62.2,38.3,Paxton Ganter;48,40.6,39.5,Warg Deepwater;49,27.0,50.1,Matthew Hooper;56,8.1,58.5,Harold Riggs;84,55.1,69.5,Arnold Leland;87,48.5,6.5,Grimnur Stonebrand;210,41.6,73.4,Myizz Luckycatch;57,55.9,93.5,Androl Oakhand;97,61.1,54.2,Diktynna;70,69.2,51.8,"Dirty" Michael Crowe;69,45.2,41.4,Brannock;89,47.6,56.7,Astaia;103,31.6,14.8,Erett;108,38.6,12.8,Old Man Barlo;102,78.0,65.3,Juno Dufrain;114,57.8,71.6,Old Man Robert;117,60.3,64.0,Byron Welwick;376,58.9,47.0,Ben of the Booming Voice;418,68.3,43.4,Nat Pagle;379,51.0,40.2,Master Lo|
R Hellfire Peninsula|Z|100; Hellfire Peninsula|N|Fishing locations: 100% catch at skill 375.|
M Fish in Hellfire Peninsula|SKILL|Fishing;450|Z|100; Hellfire Peninsula|N|Catches here: Felblood Snapper, Barbed Gill Trout, Monstrous Felblood Snapper, Felblood Fillet. Also works: Shadowmoon Valley, Un'Goro Crater.|
]==] })

R({ id="prof:mop:Fishing:7:Alliance", name="Fishing 450-525 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=450, skillMax=525, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Illustrious Grand Master Fishing|RECIPE|88868|ALT|37,47.5,62.3,Lee Brown;469,62.2,38.3,Paxton Ganter;48,40.6,39.5,Warg Deepwater;49,27.0,50.1,Matthew Hooper;56,8.1,58.5,Harold Riggs;84,55.1,69.5,Arnold Leland;87,48.5,6.5,Grimnur Stonebrand;210,41.6,73.4,Myizz Luckycatch;57,55.9,93.5,Androl Oakhand;97,61.1,54.2,Diktynna;70,69.2,51.8,"Dirty" Michael Crowe;69,45.2,41.4,Brannock;89,47.6,56.7,Astaia;103,31.6,14.8,Erett;108,38.6,12.8,Old Man Barlo;102,78.0,65.3,Juno Dufrain;114,57.8,71.6,Old Man Robert;117,60.3,64.0,Byron Welwick;376,58.9,47.0,Ben of the Booming Voice;418,68.3,43.4,Nat Pagle;379,51.0,40.2,Master Lo|
R Isle of Quel'Danas|Z|122; Isle of Quel'Danas|N|Fishing locations: 100% catch at skill 450.|
M Fish in Isle of Quel'Danas|SKILL|Fishing;525|Z|122; Isle of Quel'Danas|N|Catches here: Giant Sunfish, Bloated Giant Sunfish. Also works: Terokkar Forest, Deadwind Pass.|
]==] })

R({ id="prof:mop:Fishing:8:Alliance", name="Fishing 525-600 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=525, skillMax=600, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Zen Master Fishing|RECIPE|110410|ALT|37,47.5,62.3,Lee Brown;469,62.2,38.3,Paxton Ganter;48,40.6,39.5,Warg Deepwater;49,27.0,50.1,Matthew Hooper;56,8.1,58.5,Harold Riggs;84,55.1,69.5,Arnold Leland;87,48.5,6.5,Grimnur Stonebrand;210,41.6,73.4,Myizz Luckycatch;57,55.9,93.5,Androl Oakhand;97,61.1,54.2,Diktynna;70,69.2,51.8,"Dirty" Michael Crowe;69,45.2,41.4,Brannock;89,47.6,56.7,Astaia;103,31.6,14.8,Erett;108,38.6,12.8,Old Man Barlo;102,78.0,65.3,Juno Dufrain;114,57.8,71.6,Old Man Robert;117,60.3,64.0,Byron Welwick;376,58.9,47.0,Ben of the Booming Voice;418,68.3,43.4,Nat Pagle;379,51.0,40.2,Master Lo|
R Sholazar Basin|Z|119; Sholazar Basin|N|Fishing locations: 100% catch at skill 525.|
M Fish in Sholazar Basin|SKILL|Fishing;600|Z|119; Sholazar Basin|N|Catches here: Pygmy Suckerfish, Nettlefish, Barrelhead Goby. Also works: Wintergrasp, Crystalsong Forest.|
]==] })

R({ id="prof:mop:Fishing:1:Horde", name="Fishing 1-75 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=75, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice Fishing|RECIPE|7620|ALT|210,41.6,73.4,Myizz Luckycatch;18,66.8,50.2,Clyde Kellen;26,80.4,81.5,Katoom the Angler;998,80.9,31.2,Armand Cromwell;1,53.2,81.5,Lau'Tiki;7,44.5,60.7,Uthan Stillwater;63,10.9,33.7,Kil'Hiwana;66,22.8,72.4,Lui'Mala;85,66.6,41.6,Lumak;85,35.1,67.4,Old Umbehto;88,56.1,47.0,Kah Mistrunner;108,38.6,12.8,Old Man Barlo;102,78.0,65.3,Juno Dufrain;102,32.3,49.6,Zurjaya;114,41.8,54.5,Fishy Ser'ji;117,79.5,27.2,Angelina Soren;376,58.9,47.0,Ben of the Booming Voice;418,68.3,43.4,Nat Pagle;379,51.0,40.2,Master Lo|
N Get a Fishing Pole|N|Sold by general goods and fishing supply vendors; a pole is optional for the first casts (wiki: Fishing Poles).|
R Durotar|Z|1; Durotar|N|Fishing locations: 100% catch at skill 25.|
M Fish in Durotar|SKILL|Fishing;75|Z|1; Durotar|N|Catches here: Raw Brilliant Smallfish, Raw Longjaw Mud Snapper, Raw Slitherskin Mackerel. Also works: Eversong Woods, Mulgore.|
]==] })

R({ id="prof:mop:Fishing:2:Horde", name="Fishing 75-150 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=75, skillMax=150, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman Fishing|RECIPE|7731|ALT|210,41.6,73.4,Myizz Luckycatch;18,66.8,50.2,Clyde Kellen;26,80.4,81.5,Katoom the Angler;998,80.9,31.2,Armand Cromwell;1,53.2,81.5,Lau'Tiki;7,44.5,60.7,Uthan Stillwater;63,10.9,33.7,Kil'Hiwana;66,22.8,72.4,Lui'Mala;85,66.6,41.6,Lumak;85,35.1,67.4,Old Umbehto;88,56.1,47.0,Kah Mistrunner;108,38.6,12.8,Old Man Barlo;102,78.0,65.3,Juno Dufrain;102,32.3,49.6,Zurjaya;114,41.8,54.5,Fishy Ser'ji;117,79.5,27.2,Angelina Soren;376,58.9,47.0,Ben of the Booming Voice;418,68.3,43.4,Nat Pagle;379,51.0,40.2,Master Lo|
R Azshara|Z|76; Azshara|N|Fishing locations: 100% catch at skill 75.|
M Fish in Azshara|SKILL|Fishing;150|Z|76; Azshara|N|Catches here: Oily Blackmouth, Raw Longjaw Mud Snapper, Raw Rainbow Fin Albacore, Raw Slitherskin Mackerel, Raw Sagefish. Also works: Ghostlands, Orgrimmar.|
]==] })

R({ id="prof:mop:Fishing:3:Horde", name="Fishing 150-225 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=150, skillMax=225, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Expert Fishing|RECIPE|7732|ALT|210,41.6,73.4,Myizz Luckycatch;18,66.8,50.2,Clyde Kellen;26,80.4,81.5,Katoom the Angler;998,80.9,31.2,Armand Cromwell;1,53.2,81.5,Lau'Tiki;7,44.5,60.7,Uthan Stillwater;63,10.9,33.7,Kil'Hiwana;66,22.8,72.4,Lui'Mala;85,66.6,41.6,Lumak;85,35.1,67.4,Old Umbehto;88,56.1,47.0,Kah Mistrunner;108,38.6,12.8,Old Man Barlo;102,78.0,65.3,Juno Dufrain;102,32.3,49.6,Zurjaya;114,41.8,54.5,Fishy Ser'ji;117,79.5,27.2,Angelina Soren;376,58.9,47.0,Ben of the Booming Voice;418,68.3,43.4,Nat Pagle;379,51.0,40.2,Master Lo|
R Arathi Highlands|Z|14; Arathi Highlands|N|Fishing locations: 100% catch at skill 150.|
M Fish in Arathi Highlands|SKILL|Fishing;225|Z|14; Arathi Highlands|N|Catches here: Firefin Snapper, Oily Blackmouth, Raw Bristle Whisker Catfish, Raw Mithril Head Trout, Raw Greater Sagefish. Also works: Ashenvale, Duskwood.|
]==] })

R({ id="prof:mop:Fishing:4:Horde", name="Fishing 225-300 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=225, skillMax=300, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Artisan Fishing|RECIPE|18248|ALT|210,41.6,73.4,Myizz Luckycatch;18,66.8,50.2,Clyde Kellen;26,80.4,81.5,Katoom the Angler;998,80.9,31.2,Armand Cromwell;1,53.2,81.5,Lau'Tiki;7,44.5,60.7,Uthan Stillwater;63,10.9,33.7,Kil'Hiwana;66,22.8,72.4,Lui'Mala;85,66.6,41.6,Lumak;85,35.1,67.4,Old Umbehto;88,56.1,47.0,Kah Mistrunner;108,38.6,12.8,Old Man Barlo;102,78.0,65.3,Juno Dufrain;102,32.3,49.6,Zurjaya;114,41.8,54.5,Fishy Ser'ji;117,79.5,27.2,Angelina Soren;376,58.9,47.0,Ben of the Booming Voice;418,68.3,43.4,Nat Pagle;379,51.0,40.2,Master Lo|
R Desolace|Z|66; Desolace|N|Fishing locations: 100% catch at skill 225.|
M Fish in Desolace|SKILL|Fishing;300|Z|66; Desolace|N|Catches here: Oily Blackmouth, Firefin Snapper, Raw Bristle Whisker Catfish, Raw Mithril Head Trout, Raw Rockscale Cod. Also works: Dustwallow Marsh, Southern Barrens.|
]==] })

R({ id="prof:mop:Fishing:5:Horde", name="Fishing 300-375 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=300, skillMax=375, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Master Fishing|RECIPE|33095|ALT|210,41.6,73.4,Myizz Luckycatch;18,66.8,50.2,Clyde Kellen;26,80.4,81.5,Katoom the Angler;998,80.9,31.2,Armand Cromwell;1,53.2,81.5,Lau'Tiki;7,44.5,60.7,Uthan Stillwater;63,10.9,33.7,Kil'Hiwana;66,22.8,72.4,Lui'Mala;85,66.6,41.6,Lumak;85,35.1,67.4,Old Umbehto;88,56.1,47.0,Kah Mistrunner;108,38.6,12.8,Old Man Barlo;102,78.0,65.3,Juno Dufrain;102,32.3,49.6,Zurjaya;114,41.8,54.5,Fishy Ser'ji;117,79.5,27.2,Angelina Soren;376,58.9,47.0,Ben of the Booming Voice;418,68.3,43.4,Nat Pagle;379,51.0,40.2,Master Lo|
R Eastern Plaguelands|Z|23; Eastern Plaguelands|N|Fishing locations: 100% catch at skill 300.|
M Fish in Eastern Plaguelands|SKILL|Fishing;375|Z|23; Eastern Plaguelands|N|Catches here: Lightning Eel, Plated Armorfish, Raw Sunscale Salmon, Raw Nightfin Snapper, Raw Whitescale Salmon. Also works: Felwood, Feralas.|
]==] })

R({ id="prof:mop:Fishing:6:Horde", name="Fishing 375-450 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=375, skillMax=450, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Grand Master Fishing|RECIPE|51294|ALT|210,41.6,73.4,Myizz Luckycatch;18,66.8,50.2,Clyde Kellen;26,80.4,81.5,Katoom the Angler;998,80.9,31.2,Armand Cromwell;1,53.2,81.5,Lau'Tiki;7,44.5,60.7,Uthan Stillwater;63,10.9,33.7,Kil'Hiwana;66,22.8,72.4,Lui'Mala;85,66.6,41.6,Lumak;85,35.1,67.4,Old Umbehto;88,56.1,47.0,Kah Mistrunner;108,38.6,12.8,Old Man Barlo;102,78.0,65.3,Juno Dufrain;102,32.3,49.6,Zurjaya;114,41.8,54.5,Fishy Ser'ji;117,79.5,27.2,Angelina Soren;376,58.9,47.0,Ben of the Booming Voice;418,68.3,43.4,Nat Pagle;379,51.0,40.2,Master Lo|
R Hellfire Peninsula|Z|100; Hellfire Peninsula|N|Fishing locations: 100% catch at skill 375.|
M Fish in Hellfire Peninsula|SKILL|Fishing;450|Z|100; Hellfire Peninsula|N|Catches here: Felblood Snapper, Barbed Gill Trout, Monstrous Felblood Snapper, Felblood Fillet. Also works: Shadowmoon Valley, Un'Goro Crater.|
]==] })

R({ id="prof:mop:Fishing:7:Horde", name="Fishing 450-525 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=450, skillMax=525, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Illustrious Grand Master Fishing|RECIPE|88868|ALT|210,41.6,73.4,Myizz Luckycatch;18,66.8,50.2,Clyde Kellen;26,80.4,81.5,Katoom the Angler;998,80.9,31.2,Armand Cromwell;1,53.2,81.5,Lau'Tiki;7,44.5,60.7,Uthan Stillwater;63,10.9,33.7,Kil'Hiwana;66,22.8,72.4,Lui'Mala;85,66.6,41.6,Lumak;85,35.1,67.4,Old Umbehto;88,56.1,47.0,Kah Mistrunner;108,38.6,12.8,Old Man Barlo;102,78.0,65.3,Juno Dufrain;102,32.3,49.6,Zurjaya;114,41.8,54.5,Fishy Ser'ji;117,79.5,27.2,Angelina Soren;376,58.9,47.0,Ben of the Booming Voice;418,68.3,43.4,Nat Pagle;379,51.0,40.2,Master Lo|
R Isle of Quel'Danas|Z|122; Isle of Quel'Danas|N|Fishing locations: 100% catch at skill 450.|
M Fish in Isle of Quel'Danas|SKILL|Fishing;525|Z|122; Isle of Quel'Danas|N|Catches here: Giant Sunfish, Bloated Giant Sunfish. Also works: Terokkar Forest, Deadwind Pass.|
]==] })

R({ id="prof:mop:Fishing:8:Horde", name="Fishing 525-600 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=525, skillMax=600, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Zen Master Fishing|RECIPE|110410|ALT|210,41.6,73.4,Myizz Luckycatch;18,66.8,50.2,Clyde Kellen;26,80.4,81.5,Katoom the Angler;998,80.9,31.2,Armand Cromwell;1,53.2,81.5,Lau'Tiki;7,44.5,60.7,Uthan Stillwater;63,10.9,33.7,Kil'Hiwana;66,22.8,72.4,Lui'Mala;85,66.6,41.6,Lumak;85,35.1,67.4,Old Umbehto;88,56.1,47.0,Kah Mistrunner;108,38.6,12.8,Old Man Barlo;102,78.0,65.3,Juno Dufrain;102,32.3,49.6,Zurjaya;114,41.8,54.5,Fishy Ser'ji;117,79.5,27.2,Angelina Soren;376,58.9,47.0,Ben of the Booming Voice;418,68.3,43.4,Nat Pagle;379,51.0,40.2,Master Lo|
R Sholazar Basin|Z|119; Sholazar Basin|N|Fishing locations: 100% catch at skill 525.|
M Fish in Sholazar Basin|SKILL|Fishing;600|Z|119; Sholazar Basin|N|Catches here: Pygmy Suckerfish, Nettlefish, Barrelhead Goby. Also works: Wintergrasp, Crystalsong Forest.|
]==] })

R({ id="prof:mop:FirstAid:1:Alliance", name="First Aid 1-75 (Alliance)", type="Professions", folder="First Aid", prof="First Aid", skillMin=1, skillMax=75, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice First Aid|RECIPE|3273|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Linen Bandage|SKILL|First Aid;53|SPELL|3275|COUNT|60|N|About 60 crafts (estimated from the skill colours). 60 Linen Cloth (This item is a drop found on humanoids up to level ~15, and some undead such as the Plaguebone Pillager in the Dead Scar.)|
= Train Heavy Linen Bandage|RECIPE|3276|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Heavy Linen Bandage|SKILL|First Aid;75|SPELL|3276|COUNT|22|N|About 22 crafts (estimated from the skill colours). 44 Linen Cloth (This item is a drop found on humanoids up to level ~15, and some undead such as the Plaguebone Pillager in the Dead Scar.)|
]==] })

R({ id="prof:mop:FirstAid:2:Alliance", name="First Aid 75-150 (Alliance)", type="Professions", folder="First Aid", prof="First Aid", skillMin=75, skillMax=150, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman First Aid|RECIPE|3274|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Heavy Linen Bandage|SKILL|First Aid;80|SPELL|3276|COUNT|5|N|About 5 crafts (estimated from the skill colours). 10 Linen Cloth (This item is a drop found on humanoids up to level ~15, and some undead such as the Plaguebone Pillager in the Dead Scar.)|
= Train Wool Bandage|RECIPE|3277|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Wool Bandage|SKILL|First Aid;138|SPELL|3277|COUNT|72|N|About 72 crafts (estimated from the skill colours). 72 Wool Cloth (Wool Cloth can be found as a drop from any number of low to mid-level humanoids.)|
= Train Heavy Wool Bandage|RECIPE|3278|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Heavy Wool Bandage|SKILL|First Aid;150|SPELL|3278|COUNT|12|N|About 12 crafts (estimated from the skill colours). 24 Wool Cloth (Wool Cloth can be found as a drop from any number of low to mid-level humanoids.)|
]==] })

R({ id="prof:mop:FirstAid:3:Alliance", name="First Aid 150-225 (Alliance)", type="Professions", folder="First Aid", prof="First Aid", skillMin=150, skillMax=225, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Expert First Aid|RECIPE|7924|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Heavy Wool Bandage|SKILL|First Aid;173|SPELL|3278|COUNT|37|N|About 37 crafts (estimated from the skill colours). 74 Wool Cloth (Wool Cloth can be found as a drop from any number of low to mid-level humanoids.)|
= Train Silk Bandage|RECIPE|7928|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Silk Bandage|SKILL|First Aid;199|SPELL|7928|COUNT|37|N|About 37 crafts (estimated from the skill colours). 37 Silk Cloth|
= Train Heavy Silk Bandage|RECIPE|7929|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Heavy Silk Bandage|SKILL|First Aid;210|SPELL|7929|COUNT|11|N|About 11 crafts (estimated from the skill colours). 22 Silk Cloth|
= Train Mageweave Bandage|RECIPE|10840|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Mageweave Bandage|SKILL|First Aid;225|SPELL|10840|COUNT|15|N|About 15 crafts (estimated from the skill colours). 15 Mageweave Cloth|
]==] })

R({ id="prof:mop:FirstAid:4:Alliance", name="First Aid 225-300 (Alliance)", type="Professions", folder="First Aid", prof="First Aid", skillMin=225, skillMax=300, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Artisan First Aid|RECIPE|10846|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Mageweave Bandage|SKILL|First Aid;247|SPELL|10840|COUNT|26|N|About 26 crafts (estimated from the skill colours). 26 Mageweave Cloth|
= Train Heavy Mageweave Bandage|RECIPE|10841|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Heavy Mageweave Bandage|SKILL|First Aid;260|SPELL|10841|COUNT|13|N|About 13 crafts (estimated from the skill colours). 26 Mageweave Cloth|
= Train Runecloth Bandage|RECIPE|18629|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Runecloth Bandage|SKILL|First Aid;300|SPELL|18629|COUNT|42|N|About 42 crafts (estimated from the skill colours). 42 Runecloth (Runecloth is a cloth item drop from humanoids in the 51-60 level range.)|
]==] })

R({ id="prof:mop:FirstAid:5:Alliance", name="First Aid 300-375 (Alliance)", type="Professions", folder="First Aid", prof="First Aid", skillMin=300, skillMax=375, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Master First Aid|RECIPE|27028|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
= Train Netherweave Bandage|RECIPE|27032|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Netherweave Bandage|SKILL|First Aid;350|SPELL|27032|COUNT|59|N|About 59 crafts (estimated from the skill colours). 59 Netherweave Cloth (This item drops from mobs in Outland, most often from humanoids or humanoid-like creatures.)|
= Train Frostweave Bandage|RECIPE|45545|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Frostweave Bandage|SKILL|First Aid;375|SPELL|45545|COUNT|25|N|About 25 crafts (estimated from the skill colours). 25 Frostweave Cloth (This item drops from mobs in Northrend, most often from humanoids or humanoid-like creatures.)|
]==] })

R({ id="prof:mop:FirstAid:6:Alliance", name="First Aid 375-450 (Alliance)", type="Professions", folder="First Aid", prof="First Aid", skillMin=375, skillMax=450, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Grand Master First Aid|RECIPE|45542|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Frostweave Bandage|SKILL|First Aid;403|SPELL|45545|COUNT|36|N|About 36 crafts (estimated from the skill colours). 36 Frostweave Cloth (This item drops from mobs in Northrend, most often from humanoids or humanoid-like creatures.)|
= Train Heavy Frostweave Bandage|RECIPE|45546|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Heavy Frostweave Bandage|SKILL|First Aid;425|SPELL|45546|COUNT|22|N|About 22 crafts (estimated from the skill colours). 44 Frostweave Cloth (This item drops from mobs in Northrend, most often from humanoids or humanoid-like creatures.)|
= Train Embersilk Bandage|RECIPE|74556|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Embersilk Bandage|SKILL|First Aid;450|SPELL|74556|COUNT|25|N|About 25 crafts (estimated from the skill colours). 25 Embersilk Cloth (Embersilk Cloth is the Cataclysm-level cloth, found on humanoids level 80 and above.)|
]==] })

R({ id="prof:mop:FirstAid:7:Alliance", name="First Aid 450-525 (Alliance)", type="Professions", folder="First Aid", prof="First Aid", skillMin=450, skillMax=525, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Illustrious Grand Master First Aid|RECIPE|74559|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Embersilk Bandage|SKILL|First Aid;482|SPELL|74556|COUNT|36|N|About 36 crafts (estimated from the skill colours). 36 Embersilk Cloth (Embersilk Cloth is the Cataclysm-level cloth, found on humanoids level 80 and above.)|
= Train Heavy Embersilk Bandage|RECIPE|74557|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Heavy Embersilk Bandage|SKILL|First Aid;525|SPELL|74557|COUNT|61|N|About 61 crafts (estimated from the skill colours). 122 Embersilk Cloth (Embersilk Cloth is the Cataclysm-level cloth, found on humanoids level 80 and above.)|
]==] })

R({ id="prof:mop:FirstAid:8:Alliance", name="First Aid 525-600 (Alliance)", type="Professions", folder="First Aid", prof="First Aid", skillMin=525, skillMax=600, faction="Alliance", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Zen Master First Aid|RECIPE|110406|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
= Train Windwool Bandage|RECIPE|102697|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Windwool Bandage|SKILL|First Aid;557|SPELL|102697|COUNT|36|N|About 36 crafts (estimated from the skill colours). 36 Windwool Cloth (This item is found on any level 85-and-above humanoids in Pandaria.)|
= Train Heavy Windwool Bandage|RECIPE|102698|ALT|27,47.2,52.6,Thamner Pol;37,43.4,65.6,Michelle Belle;56,10.8,61.3,Fremal Doohickey;84,52.9,44.8,Angela Leifeld;87,54.9,58.5,Nissa Firestone;57,55.3,56.8,Byancie;97,48.5,51.8,Anchorite Fateema;106,54.7,54.0,Anchorite Paetheus;70,67.6,48.8,Doctor Gustaf VanHowzen;89,51.7,30.4,Dannelor;103,39.0,22.5,Nus;100,22.4,39.3,Burko;108,30.8,75.9,Anchorite Ensham;114,57.8,66.4,Brynna Wilson;117,59.7,62.1,Anchorite Yazmina;118,71.5,22.5,Joseph Wilson;371,45.5,85.8,Soraka;393,45.6,62.6,Healer Nan;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Heavy Windwool Bandage|SKILL|First Aid;600|SPELL|102698|COUNT|43|N|About 43 crafts (estimated from the skill colours). 129 Windwool Cloth (This item is found on any level 85-and-above humanoids in Pandaria.)|
]==] })

R({ id="prof:mop:FirstAid:1:Horde", name="First Aid 1-75 (Horde)", type="Professions", folder="First Aid", prof="First Aid", skillMin=1, skillMax=75, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice First Aid|RECIPE|3273|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Linen Bandage|SKILL|First Aid;53|SPELL|3275|COUNT|60|N|About 60 crafts (estimated from the skill colours). 60 Linen Cloth (This item is a drop found on humanoids up to level ~15, and some undead such as the Plaguebone Pillager in the Dead Scar.)|
= Train Heavy Linen Bandage|RECIPE|3276|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Heavy Linen Bandage|SKILL|First Aid;75|SPELL|3276|COUNT|22|N|About 22 crafts (estimated from the skill colours). 44 Linen Cloth (This item is a drop found on humanoids up to level ~15, and some undead such as the Plaguebone Pillager in the Dead Scar.)|
]==] })

R({ id="prof:mop:FirstAid:2:Horde", name="First Aid 75-150 (Horde)", type="Professions", folder="First Aid", prof="First Aid", skillMin=75, skillMax=150, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman First Aid|RECIPE|3274|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Heavy Linen Bandage|SKILL|First Aid;80|SPELL|3276|COUNT|5|N|About 5 crafts (estimated from the skill colours). 10 Linen Cloth (This item is a drop found on humanoids up to level ~15, and some undead such as the Plaguebone Pillager in the Dead Scar.)|
= Train Wool Bandage|RECIPE|3277|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Wool Bandage|SKILL|First Aid;138|SPELL|3277|COUNT|72|N|About 72 crafts (estimated from the skill colours). 72 Wool Cloth (Wool Cloth can be found as a drop from any number of low to mid-level humanoids.)|
= Train Heavy Wool Bandage|RECIPE|3278|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Heavy Wool Bandage|SKILL|First Aid;150|SPELL|3278|COUNT|12|N|About 12 crafts (estimated from the skill colours). 24 Wool Cloth (Wool Cloth can be found as a drop from any number of low to mid-level humanoids.)|
]==] })

R({ id="prof:mop:FirstAid:3:Horde", name="First Aid 150-225 (Horde)", type="Professions", folder="First Aid", prof="First Aid", skillMin=150, skillMax=225, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Expert First Aid|RECIPE|7924|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Heavy Wool Bandage|SKILL|First Aid;173|SPELL|3278|COUNT|37|N|About 37 crafts (estimated from the skill colours). 74 Wool Cloth (Wool Cloth can be found as a drop from any number of low to mid-level humanoids.)|
= Train Silk Bandage|RECIPE|7928|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Silk Bandage|SKILL|First Aid;199|SPELL|7928|COUNT|37|N|About 37 crafts (estimated from the skill colours). 37 Silk Cloth|
= Train Heavy Silk Bandage|RECIPE|7929|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Heavy Silk Bandage|SKILL|First Aid;210|SPELL|7929|COUNT|11|N|About 11 crafts (estimated from the skill colours). 22 Silk Cloth|
= Train Mageweave Bandage|RECIPE|10840|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Mageweave Bandage|SKILL|First Aid;225|SPELL|10840|COUNT|15|N|About 15 crafts (estimated from the skill colours). 15 Mageweave Cloth|
]==] })

R({ id="prof:mop:FirstAid:4:Horde", name="First Aid 225-300 (Horde)", type="Professions", folder="First Aid", prof="First Aid", skillMin=225, skillMax=300, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Artisan First Aid|RECIPE|10846|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Mageweave Bandage|SKILL|First Aid;247|SPELL|10840|COUNT|26|N|About 26 crafts (estimated from the skill colours). 26 Mageweave Cloth|
= Train Heavy Mageweave Bandage|RECIPE|10841|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Heavy Mageweave Bandage|SKILL|First Aid;260|SPELL|10841|COUNT|13|N|About 13 crafts (estimated from the skill colours). 26 Mageweave Cloth|
= Train Runecloth Bandage|RECIPE|18629|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Runecloth Bandage|SKILL|First Aid;300|SPELL|18629|COUNT|42|N|About 42 crafts (estimated from the skill colours). 42 Runecloth (Runecloth is a cloth item drop from humanoids in the 51-60 level range.)|
]==] })

R({ id="prof:mop:FirstAid:5:Horde", name="First Aid 300-375 (Horde)", type="Professions", folder="First Aid", prof="First Aid", skillMin=300, skillMax=375, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Master First Aid|RECIPE|27028|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
= Train Netherweave Bandage|RECIPE|27032|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Netherweave Bandage|SKILL|First Aid;350|SPELL|27032|COUNT|59|N|About 59 crafts (estimated from the skill colours). 59 Netherweave Cloth (This item drops from mobs in Outland, most often from humanoids or humanoid-like creatures.)|
= Train Frostweave Bandage|RECIPE|45545|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Frostweave Bandage|SKILL|First Aid;375|SPELL|45545|COUNT|25|N|About 25 crafts (estimated from the skill colours). 25 Frostweave Cloth (This item drops from mobs in Northrend, most often from humanoids or humanoid-like creatures.)|
]==] })

R({ id="prof:mop:FirstAid:6:Horde", name="First Aid 375-450 (Horde)", type="Professions", folder="First Aid", prof="First Aid", skillMin=375, skillMax=450, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Grand Master First Aid|RECIPE|45542|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Frostweave Bandage|SKILL|First Aid;403|SPELL|45545|COUNT|36|N|About 36 crafts (estimated from the skill colours). 36 Frostweave Cloth (This item drops from mobs in Northrend, most often from humanoids or humanoid-like creatures.)|
= Train Heavy Frostweave Bandage|RECIPE|45546|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Heavy Frostweave Bandage|SKILL|First Aid;425|SPELL|45546|COUNT|22|N|About 22 crafts (estimated from the skill colours). 44 Frostweave Cloth (This item drops from mobs in Northrend, most often from humanoids or humanoid-like creatures.)|
= Train Embersilk Bandage|RECIPE|74556|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Embersilk Bandage|SKILL|First Aid;450|SPELL|74556|COUNT|25|N|About 25 crafts (estimated from the skill colours). 25 Embersilk Cloth (Embersilk Cloth is the Cataclysm-level cloth, found on humanoids level 80 and above.)|
]==] })

R({ id="prof:mop:FirstAid:7:Horde", name="First Aid 450-525 (Horde)", type="Professions", folder="First Aid", prof="First Aid", skillMin=450, skillMax=525, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Illustrious Grand Master First Aid|RECIPE|74559|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Embersilk Bandage|SKILL|First Aid;482|SPELL|74556|COUNT|36|N|About 36 crafts (estimated from the skill colours). 36 Embersilk Cloth (Embersilk Cloth is the Cataclysm-level cloth, found on humanoids level 80 and above.)|
= Train Heavy Embersilk Bandage|RECIPE|74557|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Heavy Embersilk Bandage|SKILL|First Aid;525|SPELL|74557|COUNT|61|N|About 61 crafts (estimated from the skill colours). 122 Embersilk Cloth (Embersilk Cloth is the Cataclysm-level cloth, found on humanoids level 80 and above.)|
]==] })

R({ id="prof:mop:FirstAid:8:Horde", name="First Aid 525-600 (Horde)", type="Professions", folder="First Aid", prof="First Aid", skillMin=525, skillMax=600, faction="Horde", minlevel=1, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Zen Master First Aid|RECIPE|110406|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
= Train Windwool Bandage|RECIPE|102697|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Windwool Bandage|SKILL|First Aid;557|SPELL|102697|COUNT|36|N|About 36 crafts (estimated from the skill colours). 36 Windwool Cloth (This item is found on any level 85-and-above humanoids in Pandaria.)|
= Train Heavy Windwool Bandage|RECIPE|102698|ALT|18,61.8,52.8,Nurse Neela;94,48.5,47.6,Kanaria;110,77.6,71.3,Alestus;998,73.5,54.8,Mary Edras;1,54.1,42.0,Rawrk;7,46.8,60.8,Vira Younghoof;76,57.0,50.5,Doc Zapnozzle;85,37.0,87.2,Krenk Choplimb;88,29.4,21.5,Pand Stonebinder;100,26.3,62.0,Aresella;108,30.8,75.9,Anchorite Ensham;105,53.7,55.0,Fera Palerunner;114,41.0,54.0,Nurse Applewood;117,79.0,29.0,Sally Tompkins;118,71.5,22.5,Joseph Wilson;371,28.2,15.2,Elder Muur;391,29.1,74.8,Ala'thinel;379,71.6,92.8,Apothecary Cheng;379,51.0,40.2,Master Bier|
M Heavy Windwool Bandage|SKILL|First Aid;600|SPELL|102698|COUNT|43|N|About 43 crafts (estimated from the skill colours). 129 Windwool Cloth (This item is found on any level 85-and-above humanoids in Pandaria.)|
]==] })

R({ id="prof:mop:Archaeology:1:Alliance", name="Archaeology 1-75 (Alliance)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=1, skillMax=75, faction="Alliance", minlevel=20, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice Archaeology|RECIPE|78670|ALT|87,75.6,11.6,Doktor Professor Ironpants;84,85.6,25.8,Harrison Jones;62,50.6,20.6,Stephanie Krutsick;70,66.0,45.0,Faena Woolybush;89,43.2,83.6,Hammon the Jaded;103,34.6,66.8,Diya;100,53.5,66.0,Gerdra Fardelve;111,62.5,70.2,Boduro the Seeker;114,57.5,71.6,Falda Fardelve;117,58.2,62.4,Hugen Goldwise;390,83.5,31.0,Brann Bronzebeard|N|Requires level 20 (wiki: Archaeology trainers).|
M Survey dig sites|SKILL|Archaeology;75|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:mop:Archaeology:2:Alliance", name="Archaeology 75-150 (Alliance)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=75, skillMax=150, faction="Alliance", minlevel=20, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman Archaeology|RECIPE|88961|ALT|87,75.6,11.6,Doktor Professor Ironpants;84,85.6,25.8,Harrison Jones;62,50.6,20.6,Stephanie Krutsick;70,66.0,45.0,Faena Woolybush;89,43.2,83.6,Hammon the Jaded;103,34.6,66.8,Diya;100,53.5,66.0,Gerdra Fardelve;111,62.5,70.2,Boduro the Seeker;114,57.5,71.6,Falda Fardelve;117,58.2,62.4,Hugen Goldwise;390,83.5,31.0,Brann Bronzebeard|N|Requires level 20 (wiki: Archaeology trainers).|
M Survey dig sites|SKILL|Archaeology;150|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:mop:Archaeology:3:Alliance", name="Archaeology 150-225 (Alliance)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=150, skillMax=225, faction="Alliance", minlevel=20, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Expert Archaeology|RECIPE|89718|ALT|87,75.6,11.6,Doktor Professor Ironpants;84,85.6,25.8,Harrison Jones;62,50.6,20.6,Stephanie Krutsick;70,66.0,45.0,Faena Woolybush;89,43.2,83.6,Hammon the Jaded;103,34.6,66.8,Diya;100,53.5,66.0,Gerdra Fardelve;111,62.5,70.2,Boduro the Seeker;114,57.5,71.6,Falda Fardelve;117,58.2,62.4,Hugen Goldwise;390,83.5,31.0,Brann Bronzebeard|N|Requires level 20 (wiki: Archaeology trainers).|
M Survey dig sites|SKILL|Archaeology;225|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:mop:Archaeology:4:Alliance", name="Archaeology 225-300 (Alliance)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=225, skillMax=300, faction="Alliance", minlevel=35, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Artisan Archaeology|RECIPE|89719|ALT|87,75.6,11.6,Doktor Professor Ironpants;84,85.6,25.8,Harrison Jones;62,50.6,20.6,Stephanie Krutsick;70,66.0,45.0,Faena Woolybush;89,43.2,83.6,Hammon the Jaded;103,34.6,66.8,Diya;100,53.5,66.0,Gerdra Fardelve;111,62.5,70.2,Boduro the Seeker;114,57.5,71.6,Falda Fardelve;117,58.2,62.4,Hugen Goldwise;390,83.5,31.0,Brann Bronzebeard|N|Requires level 35 (wiki: Archaeology trainers).|
M Survey dig sites|SKILL|Archaeology;300|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:mop:Archaeology:5:Alliance", name="Archaeology 300-375 (Alliance)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=300, skillMax=375, faction="Alliance", minlevel=50, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Master Archaeology|RECIPE|89720|ALT|87,75.6,11.6,Doktor Professor Ironpants;84,85.6,25.8,Harrison Jones;62,50.6,20.6,Stephanie Krutsick;70,66.0,45.0,Faena Woolybush;89,43.2,83.6,Hammon the Jaded;103,34.6,66.8,Diya;100,53.5,66.0,Gerdra Fardelve;111,62.5,70.2,Boduro the Seeker;114,57.5,71.6,Falda Fardelve;117,58.2,62.4,Hugen Goldwise;390,83.5,31.0,Brann Bronzebeard|N|Requires level 50 (wiki: Archaeology trainers).|
M Survey dig sites|SKILL|Archaeology;375|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:mop:Archaeology:6:Alliance", name="Archaeology 375-450 (Alliance)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=375, skillMax=450, faction="Alliance", minlevel=65, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Grand Master Archaeology|RECIPE|89721|ALT|87,75.6,11.6,Doktor Professor Ironpants;84,85.6,25.8,Harrison Jones;62,50.6,20.6,Stephanie Krutsick;70,66.0,45.0,Faena Woolybush;89,43.2,83.6,Hammon the Jaded;103,34.6,66.8,Diya;100,53.5,66.0,Gerdra Fardelve;111,62.5,70.2,Boduro the Seeker;114,57.5,71.6,Falda Fardelve;117,58.2,62.4,Hugen Goldwise;390,83.5,31.0,Brann Bronzebeard|N|Requires level 65 (wiki: Archaeology trainers).|
M Survey dig sites|SKILL|Archaeology;450|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:mop:Archaeology:7:Alliance", name="Archaeology 450-525 (Alliance)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=450, skillMax=525, faction="Alliance", minlevel=75, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Illustrious Grand Master Archaeology|RECIPE|89722|ALT|87,75.6,11.6,Doktor Professor Ironpants;84,85.6,25.8,Harrison Jones;62,50.6,20.6,Stephanie Krutsick;70,66.0,45.0,Faena Woolybush;89,43.2,83.6,Hammon the Jaded;103,34.6,66.8,Diya;100,53.5,66.0,Gerdra Fardelve;111,62.5,70.2,Boduro the Seeker;114,57.5,71.6,Falda Fardelve;117,58.2,62.4,Hugen Goldwise;390,83.5,31.0,Brann Bronzebeard|N|Requires level 75 (wiki: Archaeology trainers).|
M Survey dig sites|SKILL|Archaeology;525|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:mop:Archaeology:8:Alliance", name="Archaeology 525-600 (Alliance)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=525, skillMax=600, faction="Alliance", minlevel=75, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Zen Master Archaeology|RECIPE|110393|ALT|87,75.6,11.6,Doktor Professor Ironpants;84,85.6,25.8,Harrison Jones;62,50.6,20.6,Stephanie Krutsick;70,66.0,45.0,Faena Woolybush;89,43.2,83.6,Hammon the Jaded;103,34.6,66.8,Diya;100,53.5,66.0,Gerdra Fardelve;111,62.5,70.2,Boduro the Seeker;114,57.5,71.6,Falda Fardelve;117,58.2,62.4,Hugen Goldwise;390,83.5,31.0,Brann Bronzebeard|N|Requires level 75 (wiki: Archaeology trainers).|
M Survey dig sites|SKILL|Archaeology;600|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:mop:Archaeology:1:Horde", name="Archaeology 1-75 (Horde)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=1, skillMax=75, faction="Horde", minlevel=20, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice Archaeology|RECIPE|78670|ALT|998,76.0,36.4,Adam Hossack;110,81.6,63.8,Elynara;88,75.8,28.0,Otoh Greyhide;100,52.6,36.0,Sirabel;111,62.5,70.2,Boduro the Seeker;114,41.2,53.8,Lindarel;117,79.4,29.2,Ian Thomas Wall;390,83.5,31.0,Brann Bronzebeard|N|Requires level 20 (wiki: Archaeology trainers).|
M Survey dig sites|SKILL|Archaeology;75|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:mop:Archaeology:2:Horde", name="Archaeology 75-150 (Horde)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=75, skillMax=150, faction="Horde", minlevel=20, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Journeyman Archaeology|RECIPE|88961|ALT|998,76.0,36.4,Adam Hossack;110,81.6,63.8,Elynara;88,75.8,28.0,Otoh Greyhide;100,52.6,36.0,Sirabel;111,62.5,70.2,Boduro the Seeker;114,41.2,53.8,Lindarel;117,79.4,29.2,Ian Thomas Wall;390,83.5,31.0,Brann Bronzebeard|N|Requires level 20 (wiki: Archaeology trainers).|
M Survey dig sites|SKILL|Archaeology;150|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:mop:Archaeology:3:Horde", name="Archaeology 150-225 (Horde)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=150, skillMax=225, faction="Horde", minlevel=20, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Expert Archaeology|RECIPE|89718|ALT|998,76.0,36.4,Adam Hossack;110,81.6,63.8,Elynara;88,75.8,28.0,Otoh Greyhide;100,52.6,36.0,Sirabel;111,62.5,70.2,Boduro the Seeker;114,41.2,53.8,Lindarel;117,79.4,29.2,Ian Thomas Wall;390,83.5,31.0,Brann Bronzebeard|N|Requires level 20 (wiki: Archaeology trainers).|
M Survey dig sites|SKILL|Archaeology;225|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:mop:Archaeology:4:Horde", name="Archaeology 225-300 (Horde)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=225, skillMax=300, faction="Horde", minlevel=35, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Artisan Archaeology|RECIPE|89719|ALT|998,76.0,36.4,Adam Hossack;110,81.6,63.8,Elynara;88,75.8,28.0,Otoh Greyhide;100,52.6,36.0,Sirabel;111,62.5,70.2,Boduro the Seeker;114,41.2,53.8,Lindarel;117,79.4,29.2,Ian Thomas Wall;390,83.5,31.0,Brann Bronzebeard|N|Requires level 35 (wiki: Archaeology trainers).|
M Survey dig sites|SKILL|Archaeology;300|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:mop:Archaeology:5:Horde", name="Archaeology 300-375 (Horde)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=300, skillMax=375, faction="Horde", minlevel=50, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Master Archaeology|RECIPE|89720|ALT|998,76.0,36.4,Adam Hossack;110,81.6,63.8,Elynara;88,75.8,28.0,Otoh Greyhide;100,52.6,36.0,Sirabel;111,62.5,70.2,Boduro the Seeker;114,41.2,53.8,Lindarel;117,79.4,29.2,Ian Thomas Wall;390,83.5,31.0,Brann Bronzebeard|N|Requires level 50 (wiki: Archaeology trainers).|
M Survey dig sites|SKILL|Archaeology;375|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:mop:Archaeology:6:Horde", name="Archaeology 375-450 (Horde)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=375, skillMax=450, faction="Horde", minlevel=65, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Grand Master Archaeology|RECIPE|89721|ALT|998,76.0,36.4,Adam Hossack;110,81.6,63.8,Elynara;88,75.8,28.0,Otoh Greyhide;100,52.6,36.0,Sirabel;111,62.5,70.2,Boduro the Seeker;114,41.2,53.8,Lindarel;117,79.4,29.2,Ian Thomas Wall;390,83.5,31.0,Brann Bronzebeard|N|Requires level 65 (wiki: Archaeology trainers).|
M Survey dig sites|SKILL|Archaeology;450|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:mop:Archaeology:7:Horde", name="Archaeology 450-525 (Horde)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=450, skillMax=525, faction="Horde", minlevel=75, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Illustrious Grand Master Archaeology|RECIPE|89722|ALT|998,76.0,36.4,Adam Hossack;110,81.6,63.8,Elynara;88,75.8,28.0,Otoh Greyhide;100,52.6,36.0,Sirabel;111,62.5,70.2,Boduro the Seeker;114,41.2,53.8,Lindarel;117,79.4,29.2,Ian Thomas Wall;390,83.5,31.0,Brann Bronzebeard|N|Requires level 75 (wiki: Archaeology trainers).|
M Survey dig sites|SKILL|Archaeology;525|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:mop:Archaeology:8:Horde", name="Archaeology 525-600 (Horde)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=525, skillMax=600, faction="Horde", minlevel=75, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Zen Master Archaeology|RECIPE|110393|ALT|998,76.0,36.4,Adam Hossack;110,81.6,63.8,Elynara;88,75.8,28.0,Otoh Greyhide;100,52.6,36.0,Sirabel;111,62.5,70.2,Boduro the Seeker;114,41.2,53.8,Lindarel;117,79.4,29.2,Ian Thomas Wall;390,83.5,31.0,Brann Bronzebeard|N|Requires level 75 (wiki: Archaeology trainers).|
M Survey dig sites|SKILL|Archaeology;600|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

NS.ArchaeologySites = {
  [12] = {
    { 167, "Nazj'vel Digsite", 62, 33.0, 83.8 },
    { 169, "Zoram Strand Digsite", 77, 14.8, 80.9 },
    { 171, "Ruins of Ordil'Aran", 63, 29.5, 30.1 },
    { 173, "Ruins of Stardust", 63, 33.7, 67.2 },
    { 175, "Forest Song Digsite", 63, 83.6, 46.1 },
    { 177, "Stonetalon Peak", 65, 41.8, 22.7 },
    { 179, "Ruins of Eldre'Thar", 65, 48.1, 74.7 },
    { 181, "Unearthed Grounds", 65, 76.5, 76.5 },
    { 183, "Bael Modan Digsite", 70, 24.1, 58.3 },
    { 185, "Ruins of Eldarath", 76, 32.4, 51.7 },
    { 187, "Ruins of Arkkoran", 76, 71.0, 33.4 },
    { 191, "Slitherblade Shore Digsite", 66, 30.5, 30.7 },
    { 193, "Ethel Rethor Digsite", 66, 39.0, 25.2 },
    { 195, "Valley of Bones", 7, 15.7, 55.4 },
    { 197, "Mannoroc Coven Digsite", 66, 51.8, 77.6 },
    { 199, "Kodo Graveyard", 66, 53.2, 59.6 },
    { 201, "Sargeron Digsite", 66, 74.4, 21.2 },
    { 259, "Wyrmbog Fossil Field", 70, 47.9, 73.8 },
    { 261, "Quagmire Fossil Field", 70, 48.4, 56.3 },
    { 279, "Dire Maul Digsite", 69, 59.3, 46.4 },
    { 281, "Broken Commons Digsite", 69, 62.7, 29.8 },
    { 283, "Ravenwind Digsite", 69, 39.4, 12.1 },
    { 285, "Oneiros Digsite", 69, 52.9, 15.5 },
    { 287, "Solarsal Digsite", 69, 26.7, 53.4 },
    { 289, "Darkmist Digsite", 69, 64.8, 59.7 },
    { 291, "South Isildien Digsite", 69, 59.4, 67.7 },
    { 293, "North Isildien Digsite", 69, 61.1, 56.1 },
    { 295, "Constellas Digsite", 77, 38.0, 67.1 },
    { 297, "Morlos'Aran Digsite", 63, 58.2, 22.7 },
    { 299, "Jaedenar Digsite", 77, 38.2, 57.7 },
    { 301, "Ironwood Digsite", 62, 65.2, 51.5 },
    { 303, "Lake Kel'Theril Digsite", 83, 49.9, 55.4 },
    { 305, "Owl Wing Thicket Digsite", 83, 64.2, 77.4 },
    { 307, "Frostwhisper Gorge Digsite", 83, 61.0, 85.8 },
    { 309, "Fields of Blood Fossil Bank", 199, 45.3, 44.1 },
    { 313, "Nightmare Scar Digsite", 199, 48.3, 38.4 },
    { 315, "Zul'Farrak Digsite", 71, 39.6, 22.5 },
    { 317, "Broken Pillar Digsite", 71, 52.6, 45.5 },
    { 319, "Eastmoon Ruins Digsite", 71, 46.4, 64.5 },
    { 321, "Southmoon Ruins Digsite", 71, 40.7, 71.3 },
    { 323, "Dunemaul Fossil Ridge", 71, 39.9, 65.7 },
    { 325, "Abyssal Sands Fossil Ridge", 71, 45.5, 43.4 },
    { 327, "Lower Lakkari Tar Pits", 78, 52.6, 31.0 },
    { 329, "Upper Lakkari Tar Pits", 78, 48.0, 19.5 },
    { 331, "Terror Run Fossil Field", 78, 33.1, 75.0 },
    { 333, "Screaming Reaches Fossil Field", 78, 33.8, 31.5 },
    { 335, "Marshlands Fossil Bank", 78, 68.7, 65.3 },
    { 337, "Southwind Village Digsite", 81, 64.8, 47.4 },
    { 461, "Ruins of Lar'donir Digsite", 83, 33.2, 76.6 },
    { 463, "Shrine of Goldrinn Digsite", 77, 65.3, 48.1 },
    { 465, "Grove of Aessina Digsite", 77, 58.2, 53.1 },
    { 467, "Sanctuary of Malorne Digsite", 77, 63.7, 69.3 },
    { 469, "Scorched Plain Digsite", 198, 53.3, 55.5 },
    { 485, "Khartut's Tomb Digsite", 249, 64.7, 22.1 },
    { 487, "Tombs of the Precursors Digsite", 249, 74.7, 44.8 },
    { 489, "Steps of Fate Digsite", 249, 74.5, 52.5 },
    { 491, "Neferset Digsite", 249, 48.4, 80.7 },
    { 493, "Orsis Digsite", 249, 40.0, 41.2 },
    { 495, "Ruins of Ammon Digsite", 249, 32.1, 64.2 },
    { 497, "Ruins of Khintaset Digsite", 249, 34.8, 17.1 },
    { 499, "Temple of Uldum Digsite", 249, 33.8, 29.8 },
    { 501, "Ruins of Ahmtul Digsite", 249, 45.7, 14.9 },
    { 570, "River Delta Digsite", 249, 65.8, 77.1 },
    { 572, "Cursed Landing Digsite", 249, 84.3, 49.4 },
    { 574, "Keset Pass Digsite", 249, 79.3, 46.2 },
    { 576, "Akhenet Fields Digsite", 249, 55.3, 53.1 },
    { 578, "Obelisk of the Stars Digsite", 249, 64.9, 28.8 },
    { 581, "Sahket Wastes Digsite", 249, 49.8, 21.1 },
    { 583, "Schnottz's Landing", 249, 20.7, 60.1 },
  },
  [13] = {
    { 9, "Ironband's Excavation Site", 48, 68.5, 63.8 },
    { 10, "Ironbeard's Tomb", 56, 44.1, 25.2 },
    { 12, "Whelgar's Excavation Site", 56, 34.4, 48.6 },
    { 13, "Greenwarden's Fossil Bank", 56, 64.5, 52.3 },
    { 15, "Thoradin's Wall", 25, 74.0, 66.7 },
    { 18, "Witherbark Digsite", 14, 61.9, 71.2 },
    { 19, "Thandol Span", 56, 50.4, 11.9 },
    { 20, "Dun Garok Digsite", 25, 61.5, 84.2 },
    { 21, "Southshore Fossil Field", 25, 57.2, 61.1 },
    { 22, "Aerie Peak Digsite", 25, 82.0, 40.9 },
    { 23, "Shadra'Alor Digsite", 26, 34.4, 69.9 },
    { 24, "Altar of Zul Digsite", 26, 47.4, 66.6 },
    { 25, "Jintha'Alor Lower City Digsite", 26, 66.0, 70.3 },
    { 26, "Jintha'Alor Upper City Digsite", 26, 60.6, 73.7 },
    { 27, "Agol'watha Digsite", 26, 46.4, 41.1 },
    { 144, "Hammertoe's Digsite", 15, 48.3, 27.3 },
    { 146, "Tomb of the Watchers Digsite", 15, 48.6, 49.7 },
    { 150, "Uldaman Entrance Digsite", 48, 45.6, 86.0 },
    { 152, "Sunken Temple Digsite", 51, 70.2, 61.0 },
    { 154, "Misty Reed Fossil Bank", 51, 83.9, 81.7 },
    { 163, "Twilight Grove Digsite", 47, 47.5, 41.9 },
    { 165, "Vul'Gol Fossil Bank", 47, 35.1, 71.8 },
    { 189, "Lakeridge Highway Fossil Bank", 49, 39.2, 67.5 },
    { 203, "Red Reaches Fossil Bank", 17, 63.4, 79.4 },
    { 205, "Dreadmaul Fossil Field", 17, 44.6, 36.0 },
    { 207, "Grimsilt Digsite", 32, 62.6, 60.3 },
    { 209, "Pyrox Flats Digsite", 32, 40.2, 45.0 },
    { 211, "Western Ruins of Thaurissan", 36, 44.9, 37.9 },
    { 213, "Eastern Ruins of Thaurissan", 36, 53.5, 37.7 },
    { 215, "Terror Wing Fossil Field", 36, 79.4, 54.2 },
    { 217, "Zul'Mashar Digsite", 23, 64.9, 12.3 },
    { 219, "Quel'Lithien Lodge Digsite", 23, 47.3, 13.8 },
    { 221, "Infectis Scar Fossil Field", 23, 48.5, 62.2 },
    { 223, "Eastern Zul'Kunda Digsite", 50, 28.8, 21.6 },
    { 225, "Western Zul'Kunda Digsite", 50, 25.4, 22.6 },
    { 227, "Bal'lal Ruins Digsite", 50, 33.3, 36.0 },
    { 229, "Balia'mah Digsite", 50, 60.1, 55.1 },
    { 231, "Ziata'jai Digsite", 224, 52.4, 39.3 },
    { 233, "Eastern Zul'Mamwe Digsite", 224, 58.3, 45.6 },
    { 235, "Western Zul'Mamwe Digsite", 224, 55.5, 45.1 },
    { 237, "Savage Coast Raptor Fields", 50, 36.6, 42.0 },
    { 239, "Ruins of Aboraz", 210, 61.3, 43.9 },
    { 241, "Ruins of Jubuwal", 224, 45.1, 54.5 },
    { 243, "Gurubashi Arena Digsite", 224, 40.6, 49.2 },
    { 245, "Nek'mani Wellspring Digsite", 210, 42.3, 50.1 },
    { 247, "Felstone Fossil Field", 22, 36.8, 57.3 },
    { 249, "Northridge Fossil Field", 22, 47.3, 35.7 },
    { 251, "Andorhal Fossil Bank", 22, 33.6, 73.6 },
    { 471, "Quel'Dormir Gardens Digsite", 205, 40.8, 66.7 },
    { 473, "Nar'shola (Middle Tier) Digsite", 205, 34.2, 72.3 },
    { 475, "Biel'aran Ridge Digsite", 203, 67.1, 80.0 },
    { 477, "Dunwald Ruins Digsite", 241, 50.0, 72.0 },
    { 479, "Thundermar Ruins Digsite", 241, 50.3, 33.2 },
    { 481, "Humboldt Conflagration Digsite", 241, 42.1, 23.2 },
    { 615, "Terrorweb Tunnel Digsite", 23, 14.0, 22.4 },
    { 617, "Plaguewood Digsite", 23, 36.3, 23.3 },
  },
  [113] = {
    { 401, "Skorn Digsite", 117, 45.0, 30.4 },
    { 403, "Halgrind Digsite", 117, 50.2, 54.2 },
    { 405, "Wyrmskull Digsite", 117, 58.3, 52.0 },
    { 407, "Shield Hill Digsite", 117, 59.6, 79.4 },
    { 409, "Baleheim Digsite", 117, 64.1, 40.2 },
    { 411, "Nifflevar Digsite", 117, 68.3, 53.9 },
    { 413, "Gjalerbron Digsite", 116, 46.8, 82.0 },
    { 415, "Pit of Narjun Digsite", 115, 26.5, 50.7 },
    { 417, "Moonrest Gardens Digsite", 115, 22.5, 59.5 },
    { 419, "En'kilah Digsite", 114, 86.0, 25.6 },
    { 421, "Kolramas Digsite", 121, 60.1, 78.7 },
    { 423, "Riplash Ruins Digsite", 114, 48.7, 90.7 },
    { 425, "Violet Stand Digsite", 127, 15.8, 42.5 },
    { 427, "Ruins of Shandaral Digsite", 127, 80.9, 62.6 },
    { 429, "Altar of Sseratus Digsite", 121, 40.0, 44.2 },
    { 431, "Zim'Rhuk Digsite", 121, 59.3, 43.8 },
    { 433, "Zol'Heb Digsite", 121, 77.8, 36.1 },
    { 435, "Altar of Quetz'lun Digsite", 121, 73.8, 58.5 },
    { 437, "Talramas Digsite", 114, 69.2, 14.4 },
    { 439, "Voldrune Digsite", 116, 28.8, 75.1 },
    { 443, "Drakil'Jin Ruins Digsite", 116, 71.6, 25.8 },
    { 445, "Brunnhildar Village Digsite", 120, 49.0, 68.1 },
    { 447, "Sifreldar Village Digsite", 120, 40.5, 71.4 },
    { 449, "Valkyrion Digsite", 120, 24.6, 59.7 },
    { 451, "Scourgeholme Digsite", 118, 77.3, 63.7 },
    { 455, "Ymirheim Digsite", 118, 56.9, 57.3 },
    { 457, "Jotunheim Digsite", 118, 19.8, 57.5 },
    { 459, "Njorndar Village Digsite", 118, 29.0, 39.4 },
    { 587, "Pit of Fiends Digsite", 118, 76.4, 53.1 },
    { 589, "Sands of Nasam", 114, 52.7, 67.7 },
  },
  [424] = {
    { 918, "Tiger's Wood Digsite", 371, 31.2, 40.8 },
    { 923, "Tian Digsite", 371, 41.1, 24.3 },
    { 928, "Shrine of the Dawn Digsite", 371, 53.1, 36.6 },
    { 934, "Ruins of Gan Shi Digsite", 371, 44.1, 15.1 },
    { 936, "Emperor's Omen Digsite", 371, 50.8, 25.4 },
    { 938, "The Arboretum Digsite", 371, 52.8, 44.5 },
    { 941, "Thunderwood Digsite", 371, 40.2, 74.9 },
    { 955, "Singing Marshes Digsite", 376, 24.8, 45.5 },
    { 957, "North Great Wall Digsite", 422, 72.0, 43.5 },
    { 961, "South Great Wall Digsite", 422, 71.3, 58.7 },
    { 963, "Torjari Pit Digsite", 418, 21.7, 25.7 },
    { 967, "The Spring Road Digsite", 433, 54.1, 63.1 },
    { 971, "Paoquan Hollow Digsite", 422, 76.6, 33.1 },
    { 973, "North Fruited Fields Digsite", 376, 35.5, 37.9 },
    { 977, "South Fruited Fields Digsite", 376, 32.4, 52.4 },
    { 979, "Pools of Purity Digsite", 376, 63.8, 25.7 },
    { 981, "Fallsong Village Digsite", 418, 29.0, 35.2 },
    { 983, "Ruins of Korja Digsite", 418, 23.4, 45.2 },
    { 987, "Krasarang Wilds Digsite", 418, 44.6, 42.1 },
    { 989, "Lost Dynasty Digsite", 376, 74.0, 71.6 },
    { 995, "North Temple of the Red Crane Digsite", 418, 42.4, 50.7 },
    { 999, "Zhu Province Digsite", 376, 82.9, 58.9 },
    { 1003, "Valley of Kings Digsite", 379, 56.4, 47.6 },
    { 1005, "Gate to Golden Valley Digsite", 379, 55.6, 91.2 },
    { 1007, "Snow Covered Hills Digsite", 379, 36.4, 54.7 },
    { 1009, "East Snow Covered Hills Digsite", 379, 39.5, 53.2 },
    { 1011, "Remote Village Digsite", 379, 62.3, 32.8 },
    { 1015, "Destroyed Village Digsite", 379, 71.9, 55.7 },
    { 1017, "Old Village Digsite", 371, 14.8, 38.5 },
    { 1019, "Grumblepaw Ranch Digsite", 379, 69.8, 69.9 },
    { 1021, "Chow Farmstead Digsite", 379, 59.3, 87.0 },
    { 1023, "West Old Village Digsite", 379, 56.2, 63.5 },
    { 1025, "Small Gate Digsite", 379, 30.8, 61.9 },
    { 1029, "Kun-Lai Peak Digsite", 379, 43.3, 49.0 },
    { 1033, "Forest Heart Digsite", 371, 46.0, 36.1 },
    { 1035, "Gong of Hope Digsite", 371, 39.5, 40.1 },
    { 1037, "Great Bridge Digsite", 371, 50.8, 54.8 },
    { 1039, "Orchard Digsite", 371, 56.3, 47.8 },
    { 1043, "Jade Temple Grounds Digsite", 371, 54.1, 59.0 },
    { 1045, "South Orchard Digsite", 371, 45.1, 73.1 },
    { 1047, "Den of Sorrow Digsite", 371, 65.2, 82.1 },
    { 1049, "Shrine Meadow Digsite", 371, 46.4, 80.8 },
    { 1051, "Veridian Grove Digsite", 371, 44.6, 87.3 },
    { 1284, "Setting Sun Garrison Digsite", 422, 77.5, 20.0 },
    { 1286, "Mistfall Village Digsite", 390, 37.8, 70.1 },
    { 1288, "Five Sisters Digsite", 390, 17.0, 47.6 },
    { 1292, "North Ruins of Guo-Lai Digsite", 390, 32.4, 25.9 },
    { 1294, "South Ruins of Guo-Lai Digsite", 390, 22.6, 40.7 },
    { 1300, "Tu Shen Digsite", 390, 49.2, 68.6 },
    { 1308, "West Ruins of Guo-Lai Digsite", 390, 23.6, 28.7 },
    { 1316, "Winterbough Digsite", 390, 28.9, 57.9 },
    { 1318, "Emperor's Approach Digsite", 390, 48.6, 56.4 },
    { 1322, "North Summer Fields Digsite", 433, 27.3, 33.1 },
    { 1326, "East Summer Fields Digsite", 433, 33.9, 47.2 },
    { 1332, "Sra'thik Digsite", 388, 42.9, 54.1 },
    { 1334, "Niuzao Temple Digsite", 388, 35.8, 60.9 },
    { 1338, "Fire Camp Osul Digsite", 388, 65.1, 42.3 },
    { 1340, "Hatred's Vice Digsite", 388, 79.4, 68.4 },
    { 1342, "Shanze'Dao Digsite", 388, 31.8, 13.1 },
    { 1346, "Lake of Stars Digsite", 422, 67.4, 62.9 },
    { 1348, "Terrace of Gurthan Digsite", 422, 73.8, 20.7 },
    { 1352, "Writhingwood Digsite", 422, 66.8, 43.7 },
    { 1356, "South Ruins of Dojan Digsite", 418, 54.6, 38.1 },
    { 1358, "North Ruins of Dojan Digsite", 418, 55.8, 32.2 },
    { 1463, "Kor'vess Digsite", 422, 46.2, 14.0 },
    { 1465, "Sra'thik Swarmdock Digsite", 388, 25.4, 38.6 },
    { 1467, "West Sra'vess Digsite", 388, 18.7, 50.9 },
    { 1469, "The Feeding Pits Digsite", 388, 19.3, 56.3 },
    { 1471, "Kzzok Warcamp Digsite", 388, 25.3, 55.7 },
    { 1473, "East Sra'vess Digsite", 388, 24.9, 47.8 },
    { 1475, "The Underbough Digsite", 388, 59.6, 55.9 },
    { 1479, "Ikz'ka Ridge Digsite", 388, 17.7, 40.1 },
    { 1481, "Sik'vess Digsite", 388, 47.5, 81.9 },
    { 1483, "West Sik'vess Digsite", 388, 41.5, 84.2 },
    { 1485, "North Sik'vess Digsite", 388, 43.3, 80.7 },
    { 1487, "The Clutches of Shek'zeer Digsite", 422, 48.0, 37.2 },
    { 1489, "Kypari'ik Digsite", 422, 52.1, 52.4 },
    { 1491, "Zan'vess Digsite", 422, 23.7, 72.1 },
    { 1493, "Venomous Ledge Digsite", 422, 26.9, 42.7 },
    { 1495, "Amber Quarry Digsite", 422, 29.6, 90.9 },
    { 1497, "The Briny Muck Digsite", 422, 39.1, 70.6 },
    { 1501, "Kypari'zar Digsite", 422, 57.9, 61.4 },
    { 1503, "Lake of Stars Digsite", 422, 63.6, 53.0 },
    { 1507, "Kypari Vor Digsite", 422, 63.1, 18.6 },
  },
  [1467] = {
    { 339, "Gor'gaz Outpost Digsite", 100, 44.7, 74.8 },
    { 341, "Zeth'Gor Digsite", 100, 66.9, 71.7 },
    { 343, "Hellfire Basin Digsite", 100, 45.4, 51.7 },
    { 345, "Hellfire Citadel Digsite", 100, 50.1, 52.5 },
    { 347, "Sha'naar Digsite", 100, 14.0, 58.3 },
    { 349, "Boha'mu Ruins Digsite", 102, 44.4, 66.5 },
    { 351, "Twin Spire Ruins Digsite", 102, 47.6, 51.8 },
    { 353, "Ruins of Enkaat Digsite", 109, 34.3, 53.5 },
    { 355, "Arklon Ruins Digsite", 109, 40.7, 72.5 },
    { 357, "Ruins of Farahlon Digsite", 109, 53.3, 21.6 },
    { 359, "Ancestral Grounds Digsite", 107, 26.4, 59.7 },
    { 363, "Sunspring Post Digsite", 107, 31.7, 42.8 },
    { 365, "Laughing Skull Digsite", 107, 45.5, 21.8 },
    { 367, "Burning Blade Digsite", 107, 73.6, 69.6 },
    { 369, "Halaa Digsite", 107, 42.5, 43.9 },
    { 371, "Grangol'var Village Digsite", 108, 39.4, 40.1 },
    { 373, "Tuurem Digsite", 108, 53.5, 30.6 },
    { 375, "Bleeding Hollow Ruins Digsite", 108, 19.9, 63.4 },
    { 377, "Bonechewer Ruins Digsite", 108, 66.2, 53.0 },
    { 379, "Bone Wastes Digsite", 108, 47.6, 59.1 },
    { 381, "East Auchindoun Digsite", 108, 42.5, 65.0 },
    { 383, "West Auchindoun Digsite", 108, 36.7, 65.6 },
    { 385, "Illidari Point Digsite", 104, 30.1, 53.1 },
    { 387, "Coilskar Point Digsite", 104, 46.0, 28.3 },
    { 391, "Ruins of Baa'ri Digsite", 104, 57.3, 37.0 },
    { 393, "Eclipse Point Digsite", 104, 46.3, 68.4 },
    { 395, "Warden's Cage Digsite", 104, 59.2, 48.4 },
    { 399, "Dragonmaw Fortress", 104, 69.5, 61.4 },
  },
}
