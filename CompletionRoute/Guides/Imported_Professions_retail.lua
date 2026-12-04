-- Completionist's Guide :: Imported_Professions_retail.lua - GENERATED 2026-11-27 by tools/wiki/gen_professions.py
-- Trainer locations, rank gates, recipe sources, reagent sources and fishing locations are derived from
-- Warcraft Wiki, https://warcraft.wiki.gg, by its contributors, licensed under CC BY-SA 4.0
-- (https://creativecommons.org/licenses/by-sa/4.0/). This data file is shared under the same licence;
-- see Guides/WIKI_DATA_LICENSE.md. Page histories (authors) are on each wiki page.
-- Recipe membership, skill thresholds, reagents and dig sites: Blizzard client tables via wago.tools (facts only).
local _, NS = ...
if NS.flavor ~= "retail" then return end
local R = NS.Guide.Register

R({ id="prof:retail:Cooking:2541:1:Alliance", name="Kul Tiran Cooking 1-175 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=175, tier=2541, faction="Alliance", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Kul Tiran Cooking|SKILL|Cooking;1;2541|ALT|864,27.6,53.2,Hessir|
M Grilled Catfish|SKILL|Cooking;56;2541|SPELL|259430|COUNT|82|N|About 82 crafts (estimated from the skill colours). 410 Great Sea Catfish (Great Sea Catfish can be fished from freshwater in Kul Tiras and Zandalar.)|
= Train Seasoned Loins|RECIPE|259433|ALT|864,27.6,53.2,Hessir|
B Foosaka|L|160400 205|COUNT|205|N|Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.|
M Seasoned Loins|SKILL|Cooking;95;2541|SPELL|259433|COUNT|41|N|About 41 crafts (estimated from the skill colours). 410 Stringy Loins (Stringy Loins drop from beasts in Kul Tiras and Zandalar.); 205 Foosaka (Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.)|
= Train Seasoned Loins|RECIPE|259434|ALT|864,27.6,53.2,Hessir|
B Foosaka|L|160400 140|COUNT|140|N|Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.|
M Seasoned Loins|SKILL|Cooking;121;2541|SPELL|259434|COUNT|28|N|About 28 crafts (estimated from the skill colours). 280 Stringy Loins (Stringy Loins drop from beasts in Kul Tiras and Zandalar.); 140 Foosaka (Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.)|
= Train Seasoned Loins|RECIPE|259435|ALT|864,27.6,53.2,Hessir|
B Foosaka|L|160400 145|COUNT|145|N|Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.|
M Seasoned Loins|SKILL|Cooking;150;2541|SPELL|259435|COUNT|29|N|About 29 crafts (estimated from the skill colours). 290 Stringy Loins (Stringy Loins drop from beasts in Kul Tiras and Zandalar.); 145 Foosaka (Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.)|
= Train Abyssal-Fried Rissole|RECIPE|297084|ALT|864,27.6,53.2,Hessir|
B Foosaka|L|160400 57|COUNT|57|N|Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.|
B Wild Flour|L|160399 95|COUNT|95|N|Wild Flour is a crafting reagent sold by cooking supplies vendors in Kul Tiras and Zandalar.|
M Abyssal-Fried Rissole|SKILL|Cooking;168;2541|SPELL|297084|COUNT|19|N|About 19 crafts (estimated from the skill colours). 152 Moist Fillet (Moist Fillets drop from crabs, rays, eels and tidal guardians in Nazjatar.); 57 Foosaka (Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.); 95 Wild Flour (Wild Flour is a crafting reagent sold by cooking supplies vendors in Kul Tiras and Zandalar.)|
= Train Abyssal-Fried Rissole|RECIPE|297085|ALT|864,27.6,53.2,Hessir|
B Foosaka|L|160400 15|COUNT|15|N|Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.|
B Wild Flour|L|160399 25|COUNT|25|N|Wild Flour is a crafting reagent sold by cooking supplies vendors in Kul Tiras and Zandalar.|
M Abyssal-Fried Rissole|SKILL|Cooking;172;2541|SPELL|297085|COUNT|5|N|About 5 crafts (estimated from the skill colours). 40 Moist Fillet (Moist Fillets drop from crabs, rays, eels and tidal guardians in Nazjatar.); 15 Foosaka (Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.); 25 Wild Flour (Wild Flour is a crafting reagent sold by cooking supplies vendors in Kul Tiras and Zandalar.)|
= Train Abyssal-Fried Rissole|RECIPE|297086|ALT|864,27.6,53.2,Hessir|
B Foosaka|L|160400 9|COUNT|9|N|Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.|
B Wild Flour|L|160399 15|COUNT|15|N|Wild Flour is a crafting reagent sold by cooking supplies vendors in Kul Tiras and Zandalar.|
M Abyssal-Fried Rissole|SKILL|Cooking;175;2541|SPELL|297086|COUNT|3|N|About 3 crafts (estimated from the skill colours). 24 Moist Fillet (Moist Fillets drop from crabs, rays, eels and tidal guardians in Nazjatar.); 9 Foosaka (Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.); 15 Wild Flour (Wild Flour is a crafting reagent sold by cooking supplies vendors in Kul Tiras and Zandalar.)|
]==] })

R({ id="prof:retail:Cooking:2541:1:Horde", name="Kul Tiran Cooking 1-175 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=175, tier=2541, faction="Horde", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Kul Tiran Cooking|SKILL|Cooking;1;2541|ALT|864,27.6,53.2,Hessir;1165,52.6,90.2,Howcha;1165,38.1,14.2,Cooka Mala|
M Grilled Catfish|SKILL|Cooking;56;2541|SPELL|259430|COUNT|82|N|About 82 crafts (estimated from the skill colours). 410 Great Sea Catfish (Great Sea Catfish can be fished from freshwater in Kul Tiras and Zandalar.)|
= Train Seasoned Loins|RECIPE|259433|ALT|864,27.6,53.2,Hessir;1165,52.6,90.2,Howcha;1165,38.1,14.2,Cooka Mala|
B Foosaka|L|160400 205|COUNT|205|N|Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.|
M Seasoned Loins|SKILL|Cooking;95;2541|SPELL|259433|COUNT|41|N|About 41 crafts (estimated from the skill colours). 410 Stringy Loins (Stringy Loins drop from beasts in Kul Tiras and Zandalar.); 205 Foosaka (Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.)|
= Train Seasoned Loins|RECIPE|259434|ALT|864,27.6,53.2,Hessir;1165,52.6,90.2,Howcha;1165,38.1,14.2,Cooka Mala|
B Foosaka|L|160400 140|COUNT|140|N|Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.|
M Seasoned Loins|SKILL|Cooking;121;2541|SPELL|259434|COUNT|28|N|About 28 crafts (estimated from the skill colours). 280 Stringy Loins (Stringy Loins drop from beasts in Kul Tiras and Zandalar.); 140 Foosaka (Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.)|
= Train Seasoned Loins|RECIPE|259435|ALT|864,27.6,53.2,Hessir;1165,52.6,90.2,Howcha;1165,38.1,14.2,Cooka Mala|
B Foosaka|L|160400 145|COUNT|145|N|Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.|
M Seasoned Loins|SKILL|Cooking;150;2541|SPELL|259435|COUNT|29|N|About 29 crafts (estimated from the skill colours). 290 Stringy Loins (Stringy Loins drop from beasts in Kul Tiras and Zandalar.); 145 Foosaka (Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.)|
= Train Abyssal-Fried Rissole|RECIPE|297084|ALT|864,27.6,53.2,Hessir;1165,52.6,90.2,Howcha;1165,38.1,14.2,Cooka Mala|
B Foosaka|L|160400 57|COUNT|57|N|Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.|
B Wild Flour|L|160399 95|COUNT|95|N|Wild Flour is a crafting reagent sold by cooking supplies vendors in Kul Tiras and Zandalar.|
M Abyssal-Fried Rissole|SKILL|Cooking;168;2541|SPELL|297084|COUNT|19|N|About 19 crafts (estimated from the skill colours). 152 Moist Fillet (Moist Fillets drop from crabs, rays, eels and tidal guardians in Nazjatar.); 57 Foosaka (Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.); 95 Wild Flour (Wild Flour is a crafting reagent sold by cooking supplies vendors in Kul Tiras and Zandalar.)|
= Train Abyssal-Fried Rissole|RECIPE|297085|ALT|864,27.6,53.2,Hessir;1165,52.6,90.2,Howcha;1165,38.1,14.2,Cooka Mala|
B Foosaka|L|160400 15|COUNT|15|N|Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.|
B Wild Flour|L|160399 25|COUNT|25|N|Wild Flour is a crafting reagent sold by cooking supplies vendors in Kul Tiras and Zandalar.|
M Abyssal-Fried Rissole|SKILL|Cooking;172;2541|SPELL|297085|COUNT|5|N|About 5 crafts (estimated from the skill colours). 40 Moist Fillet (Moist Fillets drop from crabs, rays, eels and tidal guardians in Nazjatar.); 15 Foosaka (Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.); 25 Wild Flour (Wild Flour is a crafting reagent sold by cooking supplies vendors in Kul Tiras and Zandalar.)|
= Train Abyssal-Fried Rissole|RECIPE|297086|ALT|864,27.6,53.2,Hessir;1165,52.6,90.2,Howcha;1165,38.1,14.2,Cooka Mala|
B Foosaka|L|160400 9|COUNT|9|N|Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.|
B Wild Flour|L|160399 15|COUNT|15|N|Wild Flour is a crafting reagent sold by cooking supplies vendors in Kul Tiras and Zandalar.|
M Abyssal-Fried Rissole|SKILL|Cooking;175;2541|SPELL|297086|COUNT|3|N|About 3 crafts (estimated from the skill colours). 24 Moist Fillet (Moist Fillets drop from crabs, rays, eels and tidal guardians in Nazjatar.); 9 Foosaka (Foosaka is sold by Cooking vendors in Kul Tiras and Zandalar.); 15 Wild Flour (Wild Flour is a crafting reagent sold by cooking supplies vendors in Kul Tiras and Zandalar.)|
]==] })

R({ id="prof:retail:Cooking:2542:1:Alliance", name="Legion Cooking 1-100 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=100, tier=2542, faction="Alliance", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
N Learn Legion Cooking|SKILL|Cooking;1;2542|N|The wiki's trainer table lists no Cooking trainer for this expansion and faction.|
B Recipe: Dried Mackerel Strips|L|133826 1|RECIPE|201512|N|It is also a quest reward from Spicing Things Up, The Prodigal Sous Chef, or Too Many Cooks which begins with Nomi in the Broken Isles when a cooking...|
M Dried Mackerel Strips|SKILL|Cooking;26;2542|SPELL|201512|COUNT|26|N|About 26 crafts (estimated from the skill colours). 130 Silver Mackerel (Silver Mackerel can be fished from the waters of the Broken Isles.)|
B Recipe: Dried Mackerel Strips|L|133826 1|RECIPE|201539|N|It is also a quest reward from Spicing Things Up, The Prodigal Sous Chef, or Too Many Cooks which begins with Nomi in the Broken Isles when a cooking...|
M Dried Mackerel Strips|SKILL|Cooking;46;2542|SPELL|201539|COUNT|21|N|About 21 crafts (estimated from the skill colours). 105 Silver Mackerel (Silver Mackerel can be fished from the waters of the Broken Isles.)|
B Recipe: Dried Mackerel Strips|L|133826 1|RECIPE|201559|N|It is also a quest reward from Spicing Things Up, The Prodigal Sous Chef, or Too Many Cooks which begins with Nomi in the Broken Isles when a cooking...|
M Dried Mackerel Strips|SKILL|Cooking;74;2542|SPELL|201559|COUNT|37|N|About 37 crafts (estimated from the skill colours). 185 Silver Mackerel (Silver Mackerel can be fished from the waters of the Broken Isles.)|
B Recipe: Leybeque Ribs|L|133816 1|RECIPE|201549|N|Rank 1 is dropped by Myonix in Suramar.|
B Dalapeño Pepper|L|133589 120|COUNT|120|N|Dalapeño Peppers are sold by Bradford Duncan and Misensi in Dalaran.|
M Leybeque Ribs|SKILL|Cooking;92;2542|SPELL|201549|COUNT|24|N|About 24 crafts (estimated from the skill colours). 120 Leyblood (Leyblood drops from a wide variety of beasts on the Broken Isles.); 120 Big Gamy Ribs (Big Gamy Ribs drops from elk and goat mobs on the Broken Shore.); 120 Dalapeño Pepper (Dalapeño Peppers are sold by Bradford Duncan and Misensi in Dalaran.)|
B Recipe: Azshari Salad|L|133822 1|RECIPE|201555|N|Rank 1, 2 and 3 are obtained via work orders created using Runescale Koi or Lean Shank.|
M Azshari Salad|SKILL|Cooking;100;2542|SPELL|201555|COUNT|8|N|About 8 crafts (estimated from the skill colours). 8 Suramar Surf and Turf (This item is created with Cooking (1); taught by Recipe: Suramar Surf and Turf.); 40 Dreamleaf (*Dreamleaf can be found in Val'sharah.); 40 Fjarnskaggl (;As a quest reward); 40 Foxflower (*Foxflowers can be found in Highmountain.); 40 Aethril (Aethril is an herb introduced in Legion that can be found in Azsuna as well as on the southern side of the Broken Shore.)|
]==] })

R({ id="prof:retail:Cooking:2542:1:Horde", name="Legion Cooking 1-100 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=100, tier=2542, faction="Horde", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
N Learn Legion Cooking|SKILL|Cooking;1;2542|N|The wiki's trainer table lists no Cooking trainer for this expansion and faction.|
B Recipe: Dried Mackerel Strips|L|133826 1|RECIPE|201512|N|It is also a quest reward from Spicing Things Up, The Prodigal Sous Chef, or Too Many Cooks which begins with Nomi in the Broken Isles when a cooking...|
M Dried Mackerel Strips|SKILL|Cooking;26;2542|SPELL|201512|COUNT|26|N|About 26 crafts (estimated from the skill colours). 130 Silver Mackerel (Silver Mackerel can be fished from the waters of the Broken Isles.)|
B Recipe: Dried Mackerel Strips|L|133826 1|RECIPE|201539|N|It is also a quest reward from Spicing Things Up, The Prodigal Sous Chef, or Too Many Cooks which begins with Nomi in the Broken Isles when a cooking...|
M Dried Mackerel Strips|SKILL|Cooking;46;2542|SPELL|201539|COUNT|21|N|About 21 crafts (estimated from the skill colours). 105 Silver Mackerel (Silver Mackerel can be fished from the waters of the Broken Isles.)|
B Recipe: Dried Mackerel Strips|L|133826 1|RECIPE|201559|N|It is also a quest reward from Spicing Things Up, The Prodigal Sous Chef, or Too Many Cooks which begins with Nomi in the Broken Isles when a cooking...|
M Dried Mackerel Strips|SKILL|Cooking;74;2542|SPELL|201559|COUNT|37|N|About 37 crafts (estimated from the skill colours). 185 Silver Mackerel (Silver Mackerel can be fished from the waters of the Broken Isles.)|
B Recipe: Leybeque Ribs|L|133816 1|RECIPE|201549|N|Rank 1 is dropped by Myonix in Suramar.|
B Dalapeño Pepper|L|133589 120|COUNT|120|N|Dalapeño Peppers are sold by Bradford Duncan and Misensi in Dalaran.|
M Leybeque Ribs|SKILL|Cooking;92;2542|SPELL|201549|COUNT|24|N|About 24 crafts (estimated from the skill colours). 120 Leyblood (Leyblood drops from a wide variety of beasts on the Broken Isles.); 120 Big Gamy Ribs (Big Gamy Ribs drops from elk and goat mobs on the Broken Shore.); 120 Dalapeño Pepper (Dalapeño Peppers are sold by Bradford Duncan and Misensi in Dalaran.)|
B Recipe: Azshari Salad|L|133822 1|RECIPE|201555|N|Rank 1, 2 and 3 are obtained via work orders created using Runescale Koi or Lean Shank.|
M Azshari Salad|SKILL|Cooking;100;2542|SPELL|201555|COUNT|8|N|About 8 crafts (estimated from the skill colours). 8 Suramar Surf and Turf (This item is created with Cooking (1); taught by Recipe: Suramar Surf and Turf.); 40 Dreamleaf (*Dreamleaf can be found in Val'sharah.); 40 Fjarnskaggl (;As a quest reward); 40 Foxflower (*Foxflowers can be found in Highmountain.); 40 Aethril (Aethril is an herb introduced in Legion that can be found in Azsuna as well as on the southern side of the Broken Shore.)|
]==] })

R({ id="prof:retail:Cooking:2543:1:Alliance", name="Draenor Cooking 1-100 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=100, tier=2543, faction="Alliance", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
N Learn Draenor Cooking|SKILL|Cooking;1;2543|N|The wiki's trainer table lists no Cooking trainer for this expansion and faction.|
B Recipe: Fel Eggs and Ham|L|128501 1|RECIPE|190788|N|This recipe is dropped by the Lok'goron Hashslinger in Tanaan Jungle.|
M Fel Eggs and Ham|SKILL|Cooking;12;2543|SPELL|190788|COUNT|20|N|About 20 crafts (estimated from the skill colours). 40 Fel Egg (Fel Egg drops from Axebeaks in Tanaan Jungle.); 20 Fel Ham (Fel Ham drops from Helboars in Tanaan Jungle.)|
M Saberfish Broth|SKILL|Cooking;26;2543|SPELL|161001|COUNT|23|N|About 23 crafts (estimated from the skill colours). 115 Crescent Saberfish Flesh|
B Recipe Idea: Hearty Elekk Steak|L|118310 1|RECIPE|160958|N|Recipe Idea: Hearty Elekk Steak|
M Hearty Elekk Steak|SKILL|Cooking;91;2543|SPELL|160958|COUNT|108|N|About 108 crafts (estimated from the skill colours). 540 Raw Elekk Meat (Raw Elekk Meat drops from elekks throughout Draenor.)|
B Recipe Idea: Talador Surf and Turf|L|118322 1|RECIPE|160984|N|Recipe Idea: Talador Surf and Turf|
M Talador Surf and Turf|SKILL|Cooking;96;2543|SPELL|160984|COUNT|19|N|About 19 crafts (estimated from the skill colours). 95 Hearty Elekk Steak (Hearty Elekk Steak is created with Cooking (1); taught by Recipe Idea: Hearty Elekk Steak.); 95 Steamed Scorpion (Steamed Scorpion is created with Cooking (1); taught by Recipe Idea: Steamed Scorpion.); 19 Talador Orchid (Talador Orchid is looted from Talador Orchid nodes located in Talador and nodes located in the garrison Herb Garden.)|
B Recipe Idea: Feast of Blood|L|118328 1|RECIPE|173978|N|Recipe Idea: Feast of Blood|
M Feast of Blood|SKILL|Cooking;100;2543|SPELL|173978|COUNT|4|N|About 4 crafts (estimated from the skill colours). 40 Raw Elekk Meat (Raw Elekk Meat drops from elekks throughout Draenor.); 40 Raw Boar Meat (Raw Boar Meat drops from boars throughout Draenor.); 40 Raw Talbuk Meat (Raw Talbuk Meat drops from talbuks throughout Draenor.); 40 Raw Riverbeast Meat (Raw Riverbeast Meat drops from riverbeasts throughout Draenor.); 40 Rylak Egg (Rylak Eggs drop from rylaks throughout Draenor.); 40 Raw Clefthoof Meat (Raw Clefthoof Meat drops from clefthooves throughout Draenor.)|
]==] })

R({ id="prof:retail:Cooking:2543:1:Horde", name="Draenor Cooking 1-100 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=100, tier=2543, faction="Horde", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
N Learn Draenor Cooking|SKILL|Cooking;1;2543|N|The wiki's trainer table lists no Cooking trainer for this expansion and faction.|
B Recipe: Fel Eggs and Ham|L|128501 1|RECIPE|190788|N|This recipe is dropped by the Lok'goron Hashslinger in Tanaan Jungle.|
M Fel Eggs and Ham|SKILL|Cooking;12;2543|SPELL|190788|COUNT|20|N|About 20 crafts (estimated from the skill colours). 40 Fel Egg (Fel Egg drops from Axebeaks in Tanaan Jungle.); 20 Fel Ham (Fel Ham drops from Helboars in Tanaan Jungle.)|
M Saberfish Broth|SKILL|Cooking;26;2543|SPELL|161001|COUNT|23|N|About 23 crafts (estimated from the skill colours). 115 Crescent Saberfish Flesh|
B Recipe Idea: Hearty Elekk Steak|L|118310 1|RECIPE|160958|N|Recipe Idea: Hearty Elekk Steak|
M Hearty Elekk Steak|SKILL|Cooking;91;2543|SPELL|160958|COUNT|108|N|About 108 crafts (estimated from the skill colours). 540 Raw Elekk Meat (Raw Elekk Meat drops from elekks throughout Draenor.)|
B Recipe Idea: Talador Surf and Turf|L|118322 1|RECIPE|160984|N|Recipe Idea: Talador Surf and Turf|
M Talador Surf and Turf|SKILL|Cooking;96;2543|SPELL|160984|COUNT|19|N|About 19 crafts (estimated from the skill colours). 95 Hearty Elekk Steak (Hearty Elekk Steak is created with Cooking (1); taught by Recipe Idea: Hearty Elekk Steak.); 95 Steamed Scorpion (Steamed Scorpion is created with Cooking (1); taught by Recipe Idea: Steamed Scorpion.); 19 Talador Orchid (Talador Orchid is looted from Talador Orchid nodes located in Talador and nodes located in the garrison Herb Garden.)|
B Recipe Idea: Feast of Blood|L|118328 1|RECIPE|173978|N|Recipe Idea: Feast of Blood|
M Feast of Blood|SKILL|Cooking;100;2543|SPELL|173978|COUNT|4|N|About 4 crafts (estimated from the skill colours). 40 Raw Elekk Meat (Raw Elekk Meat drops from elekks throughout Draenor.); 40 Raw Boar Meat (Raw Boar Meat drops from boars throughout Draenor.); 40 Raw Talbuk Meat (Raw Talbuk Meat drops from talbuks throughout Draenor.); 40 Raw Riverbeast Meat (Raw Riverbeast Meat drops from riverbeasts throughout Draenor.); 40 Rylak Egg (Rylak Eggs drop from rylaks throughout Draenor.); 40 Raw Clefthoof Meat (Raw Clefthoof Meat drops from clefthooves throughout Draenor.)|
]==] })

R({ id="prof:retail:Cooking:2544:1:Alliance", name="Pandaria Cooking 1-22 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=22, tier=2544, faction="Alliance", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Pandaria Cooking|SKILL|Cooking;1;2544|ALT|371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
= Train Golden Carp Consomme|RECIPE|104237|ALT|371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Golden Carp Consomme|SKILL|Cooking;9;2544|SPELL|104237|COUNT|17|N|About 17 crafts (estimated from the skill colours). 34 Golden Carp (Golden Carp is fished from the waters of Pandaria.)|
N Get the Rice Pudding recipe|RECIPE|125122|N|Chin and Sungshin Ironpaw in Pandaria|
M Rice Pudding|SKILL|Cooking;22;2544|SPELL|125122|COUNT|31|N|About 31 crafts (estimated from the skill colours). 31 Rice; 31 Yak Milk|
]==] })

R({ id="prof:retail:Cooking:2544:1:Horde", name="Pandaria Cooking 1-22 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=22, tier=2544, faction="Horde", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Pandaria Cooking|SKILL|Cooking;1;2544|ALT|371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
= Train Golden Carp Consomme|RECIPE|104237|ALT|371,46.3,45.2,Chin;376,53.6,51.2,Sungshin Ironpaw;379,50.6,41.8,Master Chang|
M Golden Carp Consomme|SKILL|Cooking;9;2544|SPELL|104237|COUNT|17|N|About 17 crafts (estimated from the skill colours). 34 Golden Carp (Golden Carp is fished from the waters of Pandaria.)|
N Get the Rice Pudding recipe|RECIPE|125122|N|Chin and Sungshin Ironpaw in Pandaria|
M Rice Pudding|SKILL|Cooking;22;2544|SPELL|125122|COUNT|31|N|About 31 crafts (estimated from the skill colours). 31 Rice; 31 Yak Milk|
]==] })

R({ id="prof:retail:Cooking:2545:1:Alliance", name="Cataclysm Cooking 1-75 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=75, tier=2545, faction="Alliance", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
N Learn Cataclysm Cooking|SKILL|Cooking;1;2545|N|The wiki's trainer table lists no Cooking trainer for this expansion and faction.|
N Learn Blackened Surprise from a trainer|RECIPE|88006|N|The wiki lists no Cooking trainer for this client and faction.|
M Blackened Surprise|SKILL|Cooking;13;2545|SPELL|88006|COUNT|25|N|About 25 crafts (estimated from the skill colours). 25 Toughened Flesh (Chasm Stalker in the Abyssal Depths It can also be found in Crate of Tasty Meat which is purchased from Jon Casper‎ in Stormwind and Shazdar in...)|
B Recipe: Feathered Lure|L|65408 1|RECIPE|88017|N|Recipe: Feathered Lure can be purchased|
M Feathered Lure|SKILL|Cooking;14;2545|SPELL|88017|COUNT|3|N|About 3 crafts (estimated from the skill colours). 3 Delicate Wing (Tawny Owl in the Twilight Highlands It can also be found in Crate of Tasty Meat which is purchased from Jon Casper‎ in Stormwind and Shazdar in...)|
B Recipe: Lavascale Fillet|L|65407 1|RECIPE|88024|N|This item can be purchased|
M Lavascale Fillet|SKILL|Cooking;25;2545|SPELL|88024|COUNT|14|N|About 14 crafts (estimated from the skill colours). 14 Lavascale Catfish (Lavascale Catfish are fished in freshwater areas of Uldum and mercury in Deepholm.)|
B Recipe: Tender Baked Turtle|L|65419 1|RECIPE|88046|N|This item can be purchased|
M Tender Baked Turtle|SKILL|Cooking;50;2545|SPELL|88046|COUNT|31|N|About 31 crafts (estimated from the skill colours). 31 Giant Turtle Tongue (Nemesis in The Crucible of Flame It can also be found in Crate of Tasty Meat which is purchased from Jon Casper‎ in Stormwind and Shazdar in...)|
B Recipe: Beer-Basted Crocolisk|L|65429 1|RECIPE|88005|N|This item can be purchased|
M Beer-Basted Crocolisk|SKILL|Cooking;74;2545|SPELL|88005|COUNT|35|N|About 35 crafts (estimated from the skill colours). 35 Crocolisk Tail (Riverbed Crocolisk in Uldum It can also be found in Crate of Tasty Meat which is purchased from Jon Casper in Stormwind and Shazdar in Orgrimmar.)|
B Recipe: Broiled Dragon Feast|L|62799 1|RECIPE|88011|N|This item is sold by vendors after completing the guild achievement Set the Oven to "Cataclysmic": You will also need to purchase this...|
M Broiled Dragon Feast|SKILL|Cooking;75;2545|SPELL|88011|COUNT|1|N|About 1 crafts (estimated from the skill colours). 3 Dragon Flank (Dragon Flank drops from dragons and dragonkin in content.); 2 Delicate Wing (Tawny Owl in the Twilight Highlands It can also be found in Crate of Tasty Meat which is purchased from Jon Casper‎ in Stormwind and Shazdar in...)|
]==] })

R({ id="prof:retail:Cooking:2545:1:Horde", name="Cataclysm Cooking 1-75 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=75, tier=2545, faction="Horde", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
N Learn Cataclysm Cooking|SKILL|Cooking;1;2545|N|The wiki's trainer table lists no Cooking trainer for this expansion and faction.|
N Learn Blackened Surprise from a trainer|RECIPE|88006|N|The wiki lists no Cooking trainer for this client and faction.|
M Blackened Surprise|SKILL|Cooking;13;2545|SPELL|88006|COUNT|25|N|About 25 crafts (estimated from the skill colours). 25 Toughened Flesh (Chasm Stalker in the Abyssal Depths It can also be found in Crate of Tasty Meat which is purchased from Jon Casper‎ in Stormwind and Shazdar in...)|
B Recipe: Feathered Lure|L|65408 1|RECIPE|88017|N|Recipe: Feathered Lure can be purchased|
M Feathered Lure|SKILL|Cooking;14;2545|SPELL|88017|COUNT|3|N|About 3 crafts (estimated from the skill colours). 3 Delicate Wing (Tawny Owl in the Twilight Highlands It can also be found in Crate of Tasty Meat which is purchased from Jon Casper‎ in Stormwind and Shazdar in...)|
B Recipe: Lavascale Fillet|L|65407 1|RECIPE|88024|N|This item can be purchased|
M Lavascale Fillet|SKILL|Cooking;25;2545|SPELL|88024|COUNT|14|N|About 14 crafts (estimated from the skill colours). 14 Lavascale Catfish (Lavascale Catfish are fished in freshwater areas of Uldum and mercury in Deepholm.)|
B Recipe: Tender Baked Turtle|L|65419 1|RECIPE|88046|N|This item can be purchased|
M Tender Baked Turtle|SKILL|Cooking;50;2545|SPELL|88046|COUNT|31|N|About 31 crafts (estimated from the skill colours). 31 Giant Turtle Tongue (Nemesis in The Crucible of Flame It can also be found in Crate of Tasty Meat which is purchased from Jon Casper‎ in Stormwind and Shazdar in...)|
B Recipe: Beer-Basted Crocolisk|L|65429 1|RECIPE|88005|N|This item can be purchased|
M Beer-Basted Crocolisk|SKILL|Cooking;74;2545|SPELL|88005|COUNT|35|N|About 35 crafts (estimated from the skill colours). 35 Crocolisk Tail (Riverbed Crocolisk in Uldum It can also be found in Crate of Tasty Meat which is purchased from Jon Casper in Stormwind and Shazdar in Orgrimmar.)|
B Recipe: Broiled Dragon Feast|L|62799 1|RECIPE|88011|N|This item is sold by vendors after completing the guild achievement Set the Oven to "Cataclysmic": You will also need to purchase this...|
M Broiled Dragon Feast|SKILL|Cooking;75;2545|SPELL|88011|COUNT|1|N|About 1 crafts (estimated from the skill colours). 3 Dragon Flank (Dragon Flank drops from dragons and dragonkin in content.); 2 Delicate Wing (Tawny Owl in the Twilight Highlands It can also be found in Crate of Tasty Meat which is purchased from Jon Casper‎ in Stormwind and Shazdar in...)|
]==] })

R({ id="prof:retail:Cooking:2546:1:Alliance", name="Northrend Cooking 1-75 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=75, tier=2546, faction="Alliance", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Northrend Cooking|SKILL|Cooking;1;2546|ALT|114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;125,41.5,64.6,Katherine Lee;118,72.5,20.8,Bethany Cromwell|
= Train Smoked Rockfin|RECIPE|45560|ALT|114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;125,41.5,64.6,Katherine Lee;118,72.5,20.8,Bethany Cromwell|
M Smoked Rockfin|SKILL|Cooking;3;2546|SPELL|45560|COUNT|3|N|About 3 crafts (estimated from the skill colours). 3 Rockfin Grouper (Rockfin Groupers are found by fishing in the sea around the continent of Northrend.)|
= Train Mammoth Meal|RECIPE|45549|ALT|114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;125,41.5,64.6,Katherine Lee;118,72.5,20.8,Bethany Cromwell|
M Mammoth Meal|SKILL|Cooking;30;2546|SPELL|45549|COUNT|50|N|About 50 crafts (estimated from the skill colours). 50 Chunk o' Mammoth (Chunks o' Mammoth drop from mammoths)|
= Train Black Jelly|RECIPE|64358|ALT|114,57.8,71.6,Rollick MacKreel;117,58.2,62.1,Brom Brewbaster;125,41.5,64.6,Katherine Lee;118,72.5,20.8,Bethany Cromwell|
M Black Jelly|SKILL|Cooking;37;2546|SPELL|64358|COUNT|11|N|About 11 crafts (estimated from the skill colours). 33 Borean Man O' War (Borean Man O' War is a jellyfish that can be fished from Borean Man O' War Schools or open water.)|
B Recipe: Poached Northern Sculpin|L|43023 1|RECIPE|45567|N|This item can be bought Epicurean's Award from vendors|
M Poached Northern Sculpin|SKILL|Cooking;71;2546|SPELL|45567|COUNT|57|N|About 57 crafts (estimated from the skill colours). 57 Musselback Sculpin (Musselback Sculpin can be fished from waters in Borean Tundra and Dragonblight; see also Musselback Sculpin School.); 57 Northern Spices (That warmth is a welcome addition in the chilly region of Northrend, from which these delicious spices are traditionally gathered.)|
B Recipe: Small Feast|L|43506 1|RECIPE|58528|N|This item can be bought Epicurean's Award from vendors|
M Small Feast|SKILL|Cooking;75;2546|SPELL|58528|COUNT|4|N|About 4 crafts (estimated from the skill colours). 8 Nettlefish (Nettlefish can be fished from Nettlefish Schools in Sholazar Basin.); 8 Rhino Meat; 8 Glacial Salmon (Glacial Salmon are fished from waters in and around Grizzly Hills and Howling Fjord; see also Glacial Salmon School.); 4 Northern Spices (That warmth is a welcome addition in the chilly region of Northrend, from which these delicious spices are traditionally gathered.)|
]==] })

R({ id="prof:retail:Cooking:2546:1:Horde", name="Northrend Cooking 1-75 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=75, tier=2546, faction="Horde", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Northrend Cooking|SKILL|Cooking;1;2546|ALT|114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;125,70.0,39.0,Awilo Lon'gomba;118,72.5,20.8,Bethany Cromwell|
= Train Smoked Rockfin|RECIPE|45560|ALT|114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;125,70.0,39.0,Awilo Lon'gomba;118,72.5,20.8,Bethany Cromwell|
M Smoked Rockfin|SKILL|Cooking;3;2546|SPELL|45560|COUNT|3|N|About 3 crafts (estimated from the skill colours). 3 Rockfin Grouper (Rockfin Groupers are found by fishing in the sea around the continent of Northrend.)|
= Train Mammoth Meal|RECIPE|45549|ALT|114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;125,70.0,39.0,Awilo Lon'gomba;118,72.5,20.8,Bethany Cromwell|
M Mammoth Meal|SKILL|Cooking;30;2546|SPELL|45549|COUNT|50|N|About 50 crafts (estimated from the skill colours). 50 Chunk o' Mammoth (Chunks o' Mammoth drop from mammoths)|
= Train Black Jelly|RECIPE|64358|ALT|114,42.0,54.2,Orn Tenderhoof;117,78.5,29.4,Thomas Kolichio;125,70.0,39.0,Awilo Lon'gomba;118,72.5,20.8,Bethany Cromwell|
M Black Jelly|SKILL|Cooking;37;2546|SPELL|64358|COUNT|11|N|About 11 crafts (estimated from the skill colours). 33 Borean Man O' War (Borean Man O' War is a jellyfish that can be fished from Borean Man O' War Schools or open water.)|
B Recipe: Poached Northern Sculpin|L|43023 1|RECIPE|45567|N|This item can be bought Epicurean's Award from vendors|
M Poached Northern Sculpin|SKILL|Cooking;71;2546|SPELL|45567|COUNT|57|N|About 57 crafts (estimated from the skill colours). 57 Musselback Sculpin (Musselback Sculpin can be fished from waters in Borean Tundra and Dragonblight; see also Musselback Sculpin School.); 57 Northern Spices (That warmth is a welcome addition in the chilly region of Northrend, from which these delicious spices are traditionally gathered.)|
B Recipe: Small Feast|L|43506 1|RECIPE|58528|N|This item can be bought Epicurean's Award from vendors|
M Small Feast|SKILL|Cooking;75;2546|SPELL|58528|COUNT|4|N|About 4 crafts (estimated from the skill colours). 8 Nettlefish (Nettlefish can be fished from Nettlefish Schools in Sholazar Basin.); 8 Rhino Meat; 8 Glacial Salmon (Glacial Salmon are fished from waters in and around Grizzly Hills and Howling Fjord; see also Glacial Salmon School.); 4 Northern Spices (That warmth is a welcome addition in the chilly region of Northrend, from which these delicious spices are traditionally gathered.)|
]==] })

R({ id="prof:retail:Cooking:2547:1:Alliance", name="Outland Cooking 1-75 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=75, tier=2547, faction="Alliance", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Outland Cooking|SKILL|Cooking;1;2547|ALT|100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper|
B Recipe: Buzzard Bites|L|27684 1|RECIPE|33279|N|Recipe: Buzzard Bites is a quest reward from Smooth as Butter.|
M Buzzard Bites|SKILL|Cooking;20;2547|SPELL|33279|COUNT|19|N|About 19 crafts (estimated from the skill colours). 19 Buzzard Meat|
= Train Stewed Trout|RECIPE|42296|ALT|100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper|
M Stewed Trout|SKILL|Cooking;48;2547|SPELL|42296|COUNT|36|N|About 36 crafts (estimated from the skill colours). 36 Barbed Gill Trout (It can be fished from all the lakes of Outland.)|
B Recipe: Mok'Nathal Shortribs|L|31675 1|RECIPE|38867|N|This recipe is a quest reward from completing Mok'Nathal Treats.|
M Mok'Nathal Shortribs|SKILL|Cooking;68;2547|SPELL|38867|COUNT|28|N|About 28 crafts (estimated from the skill colours). 28 Raptor Ribs (Raptor Ribs drop from raptors in the Blade's Edge Mountains)|
= Train Fisherman's Feast|RECIPE|42302|ALT|100,54.0,63.6,Gaston;104,37.2,58.4,Celie Steelwing;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper|
M Fisherman's Feast|SKILL|Cooking;75;2547|SPELL|42302|COUNT|7|N|About 7 crafts (estimated from the skill colours). 7 Huge Spotted Feltail|
]==] })

R({ id="prof:retail:Cooking:2547:1:Horde", name="Outland Cooking 1-75 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=75, tier=2547, faction="Horde", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Outland Cooking|SKILL|Cooking;1;2547|ALT|100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper|
B Recipe: Buzzard Bites|L|27684 1|RECIPE|33279|N|Recipe: Buzzard Bites is a quest reward from Smooth as Butter.|
M Buzzard Bites|SKILL|Cooking;20;2547|SPELL|33279|COUNT|19|N|About 19 crafts (estimated from the skill colours). 19 Buzzard Meat|
= Train Stewed Trout|RECIPE|42296|ALT|100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper|
M Stewed Trout|SKILL|Cooking;48;2547|SPELL|42296|COUNT|36|N|About 36 crafts (estimated from the skill colours). 36 Barbed Gill Trout (It can be fished from all the lakes of Outland.)|
B Recipe: Mok'Nathal Shortribs|L|31675 1|RECIPE|38867|N|This recipe is a quest reward from completing Mok'Nathal Treats.|
M Mok'Nathal Shortribs|SKILL|Cooking;68;2547|SPELL|38867|COUNT|28|N|About 28 crafts (estimated from the skill colours). 28 Raptor Ribs (Raptor Ribs drop from raptors in the Blade's Edge Mountains)|
= Train Fisherman's Feast|RECIPE|42302|ALT|100,56.8,37.4,Allison;102,78.5,63.0,Naka;111,63.5,68.6,Jack Trapper|
M Fisherman's Feast|SKILL|Cooking;75;2547|SPELL|42302|COUNT|7|N|About 7 crafts (estimated from the skill colours). 7 Huge Spotted Feltail|
]==] })

R({ id="prof:retail:Cooking:2548:1:Alliance", name="Classic Cooking 1-75 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=75, tier=2548, faction="Alliance", minlevel=5, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Classic Cooking|SKILL|Cooking;1;2548|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman|
= Train Spice Bread|RECIPE|37836|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman|
B Simple Flour|L|30817 38|COUNT|38|N|This item can be purchased from cooking and trade suppliers around the world.|
B Mild Spices|L|2678 38|COUNT|38|N|This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.|
M Spice Bread|SKILL|Cooking;36;2548|SPELL|37836|COUNT|38|N|About 38 crafts (estimated from the skill colours). 38 Simple Flour (This item can be purchased from cooking and trade suppliers around the world.); 38 Mild Spices (This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.)|
M Charred Wolf Meat|SKILL|Cooking;56;2548|SPELL|2538|COUNT|22|N|About 22 crafts (estimated from the skill colours). 22 Stringy Wolf Meat (This item drops from most wolves under level 20.)|
= Train Venison Jerky|RECIPE|93741|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman|
M Venison Jerky|SKILL|Cooking;75;2548|SPELL|93741|COUNT|19|N|About 19 crafts (estimated from the skill colours). 19 Stag Flank (This item drops from low-level stags)|
]==] })

R({ id="prof:retail:Cooking:2548:2:Alliance", name="Classic Cooking 75-150 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=75, skillMax=150, tier=2548, faction="Alliance", minlevel=5, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Venison Jerky|SKILL|Cooking;91;2548|SPELL|93741|COUNT|18|N|About 18 crafts (estimated from the skill colours). 18 Stag Flank (This item drops from low-level stags)|
= Train Crab Cake|RECIPE|2544|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman|
M Crab Cake|SKILL|Cooking;126;2548|SPELL|2544|COUNT|37|N|About 37 crafts (estimated from the skill colours). 37 Crawler Meat (This meat is dropped by most Crabs in Ashenvale, Blackfathom Deeps, Darkshore, Desolace, Feralas, and Westfall.)|
= Train Goblin Deviled Clams|RECIPE|6500|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman|
M Goblin Deviled Clams|SKILL|Cooking;150;2548|SPELL|6500|COUNT|24|N|About 24 crafts (estimated from the skill colours). 24 Tangy Clam Meat (Tangy Clam Meat is a crafting reagent can be found inside Thick-Shelled Clam and looted from Giant Clams.)|
]==] })

R({ id="prof:retail:Cooking:2548:3:Alliance", name="Classic Cooking 150-225 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=150, skillMax=225, tier=2548, faction="Alliance", minlevel=5, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Goblin Deviled Clams|SKILL|Cooking;176;2548|SPELL|6500|COUNT|28|N|About 28 crafts (estimated from the skill colours). 28 Tangy Clam Meat (Tangy Clam Meat is a crafting reagent can be found inside Thick-Shelled Clam and looted from Giant Clams.)|
= Train Soothing Turtle Bisque|RECIPE|3400|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman|
M Soothing Turtle Bisque|SKILL|Cooking;225;2548|SPELL|3400|COUNT|51|N|About 51 crafts (estimated from the skill colours). 51 Turtle Meat (Turtle Meat drops from turtles in Alterac Mountains, Azshara, Blackfathom Deeps, Dustwallow Marsh, Hillsbrad Foothills, Maraudon, Old Hillsbrad...)|
]==] })

R({ id="prof:retail:Cooking:2548:4:Alliance", name="Classic Cooking 225-300 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=225, skillMax=300, tier=2548, faction="Alliance", minlevel=5, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Spotted Yellowtail|RECIPE|18238|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman|
M Spotted Yellowtail|SKILL|Cooking;257;2548|SPELL|18238|COUNT|34|N|About 34 crafts (estimated from the skill colours). 34 Raw Spotted Yellowtail (Raw Spotted Yellowtail can be fished from saltwater (Especially Tanaris) , and can also be looted from most level 41-52 humanoid monsters.)|
= Train Poached Sunscale Salmon|RECIPE|18244|ALT|27,54.6,50.6,Gremlock Pilsnor;27,75.6,52.6,Cook Ghilm;37,44.2,66.0,Tomas;49,22.8,40.6,Crystal Boughman;84,77.2,53.2,Stephen Ryback;87,60.1,36.4,Daryl Riknussun;210,42.7,72.7,Mrs. Gant;97,46.8,70.5,"Cookie" McWeaksauce;57,56.6,53.6,Zarrin;70,66.8,45.2,Craig Nollward;89,50.0,36.6,Alegorn;103,56.2,27.6,Mumman|
M Poached Sunscale Salmon|SKILL|Cooking;288;2548|SPELL|18244|COUNT|39|N|About 39 crafts (estimated from the skill colours). 39 Raw Sunscale Salmon (They can also be found in Winterspring and Eastern and Western Plaguelands.)|
B Recipe: Mightfish Steak|L|13948 1|RECIPE|18246|N|Recipe: Mightfish Steak can be purchased|
M Mightfish Steak|SKILL|Cooking;300;2548|SPELL|18246|COUNT|12|N|About 12 crafts (estimated from the skill colours). 12 Large Raw Mightfish (Large Raw Mightfish can be fished from open seawater in Swamp of Sorrows and Blasted Lands.)|
]==] })

R({ id="prof:retail:Cooking:2548:1:Horde", name="Classic Cooking 1-75 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=75, tier=2548, faction="Horde", minlevel=5, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Classic Cooking|SKILL|Cooking;1;2548|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;95,48.0,30.0,Master Chef Mouldier;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;90,62.8,44.2,Eunice Burch;110,69.5,71.5,Sylann;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja|
= Train Spice Bread|RECIPE|37836|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;95,48.0,30.0,Master Chef Mouldier;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;90,62.8,44.2,Eunice Burch;110,69.5,71.5,Sylann;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja|
B Simple Flour|L|30817 38|COUNT|38|N|This item can be purchased from cooking and trade suppliers around the world.|
B Mild Spices|L|2678 38|COUNT|38|N|This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.|
M Spice Bread|SKILL|Cooking;36;2548|SPELL|37836|COUNT|38|N|About 38 crafts (estimated from the skill colours). 38 Simple Flour (This item can be purchased from cooking and trade suppliers around the world.); 38 Mild Spices (This item is sold by Cooking Suppliers and Trade Goods Merchants worldwide.)|
M Charred Wolf Meat|SKILL|Cooking;56;2548|SPELL|2538|COUNT|22|N|About 22 crafts (estimated from the skill colours). 22 Stringy Wolf Meat (This item drops from most wolves under level 20.)|
= Train Venison Jerky|RECIPE|93741|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;95,48.0,30.0,Master Chef Mouldier;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;90,62.8,44.2,Eunice Burch;110,69.5,71.5,Sylann;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja|
M Venison Jerky|SKILL|Cooking;75;2548|SPELL|93741|COUNT|19|N|About 19 crafts (estimated from the skill colours). 19 Stag Flank (This item drops from low-level stags)|
]==] })

R({ id="prof:retail:Cooking:2548:2:Horde", name="Classic Cooking 75-150 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=75, skillMax=150, tier=2548, faction="Horde", minlevel=5, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Venison Jerky|SKILL|Cooking;91;2548|SPELL|93741|COUNT|18|N|About 18 crafts (estimated from the skill colours). 18 Stag Flank (This item drops from low-level stags)|
= Train Crab Cake|RECIPE|2544|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;95,48.0,30.0,Master Chef Mouldier;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;90,62.8,44.2,Eunice Burch;110,69.5,71.5,Sylann;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja|
M Crab Cake|SKILL|Cooking;126;2548|SPELL|2544|COUNT|37|N|About 37 crafts (estimated from the skill colours). 37 Crawler Meat (This meat is dropped by most Crabs in Ashenvale, Blackfathom Deeps, Darkshore, Desolace, Feralas, and Westfall.)|
= Train Goblin Deviled Clams|RECIPE|6500|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;95,48.0,30.0,Master Chef Mouldier;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;90,62.8,44.2,Eunice Burch;110,69.5,71.5,Sylann;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja|
M Goblin Deviled Clams|SKILL|Cooking;150;2548|SPELL|6500|COUNT|24|N|About 24 crafts (estimated from the skill colours). 24 Tangy Clam Meat (Tangy Clam Meat is a crafting reagent can be found inside Thick-Shelled Clam and looted from Giant Clams.)|
]==] })

R({ id="prof:retail:Cooking:2548:3:Horde", name="Classic Cooking 150-225 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=150, skillMax=225, tier=2548, faction="Horde", minlevel=5, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Goblin Deviled Clams|SKILL|Cooking;176;2548|SPELL|6500|COUNT|28|N|About 28 crafts (estimated from the skill colours). 28 Tangy Clam Meat (Tangy Clam Meat is a crafting reagent can be found inside Thick-Shelled Clam and looted from Giant Clams.)|
= Train Soothing Turtle Bisque|RECIPE|3400|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;95,48.0,30.0,Master Chef Mouldier;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;90,62.8,44.2,Eunice Burch;110,69.5,71.5,Sylann;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja|
M Soothing Turtle Bisque|SKILL|Cooking;225;2548|SPELL|3400|COUNT|51|N|About 51 crafts (estimated from the skill colours). 51 Turtle Meat (Turtle Meat drops from turtles in Alterac Mountains, Azshara, Blackfathom Deeps, Dustwallow Marsh, Hillsbrad Foothills, Maraudon, Old Hillsbrad...)|
]==] })

R({ id="prof:retail:Cooking:2548:4:Horde", name="Classic Cooking 225-300 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=225, skillMax=300, tier=2548, faction="Horde", minlevel=5, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Spotted Yellowtail|RECIPE|18238|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;95,48.0,30.0,Master Chef Mouldier;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;90,62.8,44.2,Eunice Burch;110,69.5,71.5,Sylann;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja|
M Spotted Yellowtail|SKILL|Cooking;257;2548|SPELL|18238|COUNT|34|N|About 34 crafts (estimated from the skill colours). 34 Raw Spotted Yellowtail (Raw Spotted Yellowtail can be fished from saltwater (Especially Tanaris) , and can also be looted from most level 41-52 humanoid monsters.)|
= Train Poached Sunscale Salmon|RECIPE|18244|ALT|210,42.7,72.7,Mrs. Gant;94,49.0,47.0,Quarelestra;18,61.2,52.6,The Chef;95,48.0,30.0,Master Chef Mouldier;14,69.2,34.4,Slagg;50,37.2,49.2,Mudduk;90,62.8,44.2,Eunice Burch;110,69.5,71.5,Sylann;7,45.6,67.6,Pyall Silentstride;10,55.4,61.2,Duhng;88,51.0,53.0,Aska Mistrunner;85,56.2,51.6,Arugi;85,56.6,62.6,Marogg;85,57.5,53.6,Zamja|
M Poached Sunscale Salmon|SKILL|Cooking;288;2548|SPELL|18244|COUNT|39|N|About 39 crafts (estimated from the skill colours). 39 Raw Sunscale Salmon (They can also be found in Winterspring and Eastern and Western Plaguelands.)|
B Recipe: Mightfish Steak|L|13948 1|RECIPE|18246|N|Recipe: Mightfish Steak can be purchased|
M Mightfish Steak|SKILL|Cooking;300;2548|SPELL|18246|COUNT|12|N|About 12 crafts (estimated from the skill colours). 12 Large Raw Mightfish (Large Raw Mightfish can be fished from open seawater in Swamp of Sorrows and Blasted Lands.)|
]==] })

R({ id="prof:retail:Cooking:2752:1:Alliance", name="Shadowlands Cooking 1-75 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=75, tier=2752, faction="Alliance", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Shadowlands Cooking|SKILL|Cooking;1;2752|ALT|1670,40.0,32.0,Chef Au'krut|
B Lusterwheat Flour|L|178786 26|COUNT|26|N|Lusterwheat Flour is sold by trade good vendors in the Shadowlands.|
B Rich Grazer Milk|L|172059 26|COUNT|26|N|Rich Grazer Milk is sold by trade goods vendors in the Shadowlands.|
M Biscuits and Caviar|SKILL|Cooking;24;2752|SPELL|308410|COUNT|26|N|About 26 crafts (estimated from the skill colours). 26 Lost Sole (Lost Soles can be fished from Lost Sole Schools in the Shadowlands.); 26 Lusterwheat Flour (Lusterwheat Flour is sold by trade good vendors in the Shadowlands.); 26 Rich Grazer Milk (Rich Grazer Milk is sold by trade goods vendors in the Shadowlands.)|
= Train Meaty Apple Dumplings|RECIPE|308412|ALT|1670,40.0,32.0,Chef Au'krut|
B Smuggled Azerothian Produce|L|172058 18|COUNT|18|N|Smuggled Azerothian Produce is sold by trade good vendors in the Shadowlands.|
B Lusterwheat Flour|L|178786 18|COUNT|18|N|Lusterwheat Flour is sold by trade good vendors in the Shadowlands.|
B Rich Grazer Milk|L|172059 18|COUNT|18|N|Rich Grazer Milk is sold by trade goods vendors in the Shadowlands.|
M Meaty Apple Dumplings|SKILL|Cooking;39;2752|SPELL|308412|COUNT|18|N|About 18 crafts (estimated from the skill colours). 54 Shadowy Shank (Shadowy Shanks drop from all manner of beasts in the Shadowlands, can be looted from meat satchels, and is used as a currency for Ta'tru's wares.); 18 Smuggled Azerothian Produce (Smuggled Azerothian Produce is sold by trade good vendors in the Shadowlands.); 18 Lusterwheat Flour (Lusterwheat Flour is sold by trade good vendors in the Shadowlands.); 18 Rich Grazer Milk (Rich Grazer Milk is sold by trade goods vendors in the Shadowlands.)|
= Train Cinnamon Bonefish Stew|RECIPE|308404|ALT|1670,40.0,32.0,Chef Au'krut|
B Smuggled Azerothian Produce|L|172058 4|COUNT|4|N|Smuggled Azerothian Produce is sold by trade good vendors in the Shadowlands.|
B Lusterwheat Flour|L|178786 4|COUNT|4|N|Lusterwheat Flour is sold by trade good vendors in the Shadowlands.|
M Cinnamon Bonefish Stew|SKILL|Cooking;42;2752|SPELL|308404|COUNT|4|N|About 4 crafts (estimated from the skill colours). 12 Pocked Bonefish (Pocked Bonefish are fished from the waters of Maldraxxus.); 4 Medley of Transplanar Spices; 4 Smuggled Azerothian Produce (Smuggled Azerothian Produce is sold by trade good vendors in the Shadowlands.); 4 Lusterwheat Flour (Lusterwheat Flour is sold by trade good vendors in the Shadowlands.)|
= Train Banana Beef Pudding|RECIPE|308415|ALT|1670,40.0,32.0,Chef Au'krut|
B Rich Grazer Milk|L|172059 33|COUNT|33|N|Rich Grazer Milk is sold by trade goods vendors in the Shadowlands.|
B Lusterwheat Flour|L|178786 33|COUNT|33|N|Lusterwheat Flour is sold by trade good vendors in the Shadowlands.|
M Banana Beef Pudding|SKILL|Cooking;52;2752|SPELL|308415|COUNT|11|N|About 11 crafts (estimated from the skill colours). 33 Aethereal Meat (Aethereal Meat drops from beasts in the Shadowlands.); 33 Phantasmal Haunch (Phantasmal Haunches drop from beasts in the Shadowlands.); 33 Rich Grazer Milk (Rich Grazer Milk is sold by trade goods vendors in the Shadowlands.); 33 Lusterwheat Flour (Lusterwheat Flour is sold by trade good vendors in the Shadowlands.)|
= Train Iridescent Ravioli with Apple Sauce|RECIPE|308413|ALT|1670,40.0,32.0,Chef Au'krut|
B Smuggled Azerothian Produce|L|172058 48|COUNT|48|N|Smuggled Azerothian Produce is sold by trade good vendors in the Shadowlands.|
B Lusterwheat Flour|L|178786 32|COUNT|32|N|Lusterwheat Flour is sold by trade good vendors in the Shadowlands.|
B Inconceivably Aged Vinegar|L|172057 16|COUNT|16|N|Inconceivably Aged Vinegar is sold by cooking suppliers in the Shadowlands.|
M Iridescent Ravioli with Apple Sauce|SKILL|Cooking;67;2752|SPELL|308413|COUNT|16|N|About 16 crafts (estimated from the skill colours). 48 Iridescent Amberjack (Iridescent Amberjacks can be fished in the Ardenweald, especially from Iridescent Amberjack Schools.); 48 Lost Sole (Lost Soles can be fished from Lost Sole Schools in the Shadowlands.); 48 Smuggled Azerothian Produce (Smuggled Azerothian Produce is sold by trade good vendors in the Shadowlands.); 32 Lusterwheat Flour (Lusterwheat Flour is sold by trade good vendors in the Shadowlands.); 16 Inconceivably Aged Vinegar (Inconceivably Aged Vinegar is sold by cooking suppliers in the Shadowlands.)|
= Train Spinefin Souffle and Fries|RECIPE|308400|ALT|1670,40.0,32.0,Chef Au'krut|
B Smuggled Azerothian Produce|L|172058 28|COUNT|28|N|Smuggled Azerothian Produce is sold by trade good vendors in the Shadowlands.|
B Inconceivably Aged Vinegar|L|172057 14|COUNT|14|N|Inconceivably Aged Vinegar is sold by cooking suppliers in the Shadowlands.|
M Spinefin Souffle and Fries|SKILL|Cooking;73;2752|SPELL|308400|COUNT|7|N|About 7 crafts (estimated from the skill colours). 21 Spinefin Piranha (Spinefin Piranha are fished from the waters of Revendreth.); 21 Iridescent Amberjack (Iridescent Amberjacks can be fished in the Ardenweald, especially from Iridescent Amberjack Schools.); 28 Smuggled Azerothian Produce (Smuggled Azerothian Produce is sold by trade good vendors in the Shadowlands.); 14 Inconceivably Aged Vinegar (Inconceivably Aged Vinegar is sold by cooking suppliers in the Shadowlands.)|
= Train Seraph Tenders|RECIPE|308417|ALT|1670,40.0,32.0,Chef Au'krut|
B Rich Grazer Milk|L|172059 6|COUNT|6|N|Rich Grazer Milk is sold by trade goods vendors in the Shadowlands.|
B Lusterwheat Flour|L|178786 6|COUNT|6|N|Lusterwheat Flour is sold by trade good vendors in the Shadowlands.|
M Seraph Tenders|SKILL|Cooking;75;2752|SPELL|308417|COUNT|2|N|About 2 crafts (estimated from the skill colours). 8 Raw Seraphic Wing (Raw Seraphic Wings drop from winged beasts in the Shadowlands.); 4 Lost Sole (Lost Soles can be fished from Lost Sole Schools in the Shadowlands.); 4 Silvergill Pike (Silvergill Pike are fished from the waters of Bastion.); 6 Rich Grazer Milk (Rich Grazer Milk is sold by trade goods vendors in the Shadowlands.); 6 Lusterwheat Flour (Lusterwheat Flour is sold by trade good vendors in the Shadowlands.)|
]==] })

R({ id="prof:retail:Cooking:2752:1:Horde", name="Shadowlands Cooking 1-75 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=75, tier=2752, faction="Horde", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Shadowlands Cooking|SKILL|Cooking;1;2752|ALT|1670,40.0,32.0,Chef Au'krut|
B Lusterwheat Flour|L|178786 26|COUNT|26|N|Lusterwheat Flour is sold by trade good vendors in the Shadowlands.|
B Rich Grazer Milk|L|172059 26|COUNT|26|N|Rich Grazer Milk is sold by trade goods vendors in the Shadowlands.|
M Biscuits and Caviar|SKILL|Cooking;24;2752|SPELL|308410|COUNT|26|N|About 26 crafts (estimated from the skill colours). 26 Lost Sole (Lost Soles can be fished from Lost Sole Schools in the Shadowlands.); 26 Lusterwheat Flour (Lusterwheat Flour is sold by trade good vendors in the Shadowlands.); 26 Rich Grazer Milk (Rich Grazer Milk is sold by trade goods vendors in the Shadowlands.)|
= Train Meaty Apple Dumplings|RECIPE|308412|ALT|1670,40.0,32.0,Chef Au'krut|
B Smuggled Azerothian Produce|L|172058 18|COUNT|18|N|Smuggled Azerothian Produce is sold by trade good vendors in the Shadowlands.|
B Lusterwheat Flour|L|178786 18|COUNT|18|N|Lusterwheat Flour is sold by trade good vendors in the Shadowlands.|
B Rich Grazer Milk|L|172059 18|COUNT|18|N|Rich Grazer Milk is sold by trade goods vendors in the Shadowlands.|
M Meaty Apple Dumplings|SKILL|Cooking;39;2752|SPELL|308412|COUNT|18|N|About 18 crafts (estimated from the skill colours). 54 Shadowy Shank (Shadowy Shanks drop from all manner of beasts in the Shadowlands, can be looted from meat satchels, and is used as a currency for Ta'tru's wares.); 18 Smuggled Azerothian Produce (Smuggled Azerothian Produce is sold by trade good vendors in the Shadowlands.); 18 Lusterwheat Flour (Lusterwheat Flour is sold by trade good vendors in the Shadowlands.); 18 Rich Grazer Milk (Rich Grazer Milk is sold by trade goods vendors in the Shadowlands.)|
= Train Cinnamon Bonefish Stew|RECIPE|308404|ALT|1670,40.0,32.0,Chef Au'krut|
B Smuggled Azerothian Produce|L|172058 4|COUNT|4|N|Smuggled Azerothian Produce is sold by trade good vendors in the Shadowlands.|
B Lusterwheat Flour|L|178786 4|COUNT|4|N|Lusterwheat Flour is sold by trade good vendors in the Shadowlands.|
M Cinnamon Bonefish Stew|SKILL|Cooking;42;2752|SPELL|308404|COUNT|4|N|About 4 crafts (estimated from the skill colours). 12 Pocked Bonefish (Pocked Bonefish are fished from the waters of Maldraxxus.); 4 Medley of Transplanar Spices; 4 Smuggled Azerothian Produce (Smuggled Azerothian Produce is sold by trade good vendors in the Shadowlands.); 4 Lusterwheat Flour (Lusterwheat Flour is sold by trade good vendors in the Shadowlands.)|
= Train Banana Beef Pudding|RECIPE|308415|ALT|1670,40.0,32.0,Chef Au'krut|
B Rich Grazer Milk|L|172059 33|COUNT|33|N|Rich Grazer Milk is sold by trade goods vendors in the Shadowlands.|
B Lusterwheat Flour|L|178786 33|COUNT|33|N|Lusterwheat Flour is sold by trade good vendors in the Shadowlands.|
M Banana Beef Pudding|SKILL|Cooking;52;2752|SPELL|308415|COUNT|11|N|About 11 crafts (estimated from the skill colours). 33 Aethereal Meat (Aethereal Meat drops from beasts in the Shadowlands.); 33 Phantasmal Haunch (Phantasmal Haunches drop from beasts in the Shadowlands.); 33 Rich Grazer Milk (Rich Grazer Milk is sold by trade goods vendors in the Shadowlands.); 33 Lusterwheat Flour (Lusterwheat Flour is sold by trade good vendors in the Shadowlands.)|
= Train Iridescent Ravioli with Apple Sauce|RECIPE|308413|ALT|1670,40.0,32.0,Chef Au'krut|
B Smuggled Azerothian Produce|L|172058 48|COUNT|48|N|Smuggled Azerothian Produce is sold by trade good vendors in the Shadowlands.|
B Lusterwheat Flour|L|178786 32|COUNT|32|N|Lusterwheat Flour is sold by trade good vendors in the Shadowlands.|
B Inconceivably Aged Vinegar|L|172057 16|COUNT|16|N|Inconceivably Aged Vinegar is sold by cooking suppliers in the Shadowlands.|
M Iridescent Ravioli with Apple Sauce|SKILL|Cooking;67;2752|SPELL|308413|COUNT|16|N|About 16 crafts (estimated from the skill colours). 48 Iridescent Amberjack (Iridescent Amberjacks can be fished in the Ardenweald, especially from Iridescent Amberjack Schools.); 48 Lost Sole (Lost Soles can be fished from Lost Sole Schools in the Shadowlands.); 48 Smuggled Azerothian Produce (Smuggled Azerothian Produce is sold by trade good vendors in the Shadowlands.); 32 Lusterwheat Flour (Lusterwheat Flour is sold by trade good vendors in the Shadowlands.); 16 Inconceivably Aged Vinegar (Inconceivably Aged Vinegar is sold by cooking suppliers in the Shadowlands.)|
= Train Spinefin Souffle and Fries|RECIPE|308400|ALT|1670,40.0,32.0,Chef Au'krut|
B Smuggled Azerothian Produce|L|172058 28|COUNT|28|N|Smuggled Azerothian Produce is sold by trade good vendors in the Shadowlands.|
B Inconceivably Aged Vinegar|L|172057 14|COUNT|14|N|Inconceivably Aged Vinegar is sold by cooking suppliers in the Shadowlands.|
M Spinefin Souffle and Fries|SKILL|Cooking;73;2752|SPELL|308400|COUNT|7|N|About 7 crafts (estimated from the skill colours). 21 Spinefin Piranha (Spinefin Piranha are fished from the waters of Revendreth.); 21 Iridescent Amberjack (Iridescent Amberjacks can be fished in the Ardenweald, especially from Iridescent Amberjack Schools.); 28 Smuggled Azerothian Produce (Smuggled Azerothian Produce is sold by trade good vendors in the Shadowlands.); 14 Inconceivably Aged Vinegar (Inconceivably Aged Vinegar is sold by cooking suppliers in the Shadowlands.)|
= Train Seraph Tenders|RECIPE|308417|ALT|1670,40.0,32.0,Chef Au'krut|
B Rich Grazer Milk|L|172059 6|COUNT|6|N|Rich Grazer Milk is sold by trade goods vendors in the Shadowlands.|
B Lusterwheat Flour|L|178786 6|COUNT|6|N|Lusterwheat Flour is sold by trade good vendors in the Shadowlands.|
M Seraph Tenders|SKILL|Cooking;75;2752|SPELL|308417|COUNT|2|N|About 2 crafts (estimated from the skill colours). 8 Raw Seraphic Wing (Raw Seraphic Wings drop from winged beasts in the Shadowlands.); 4 Lost Sole (Lost Soles can be fished from Lost Sole Schools in the Shadowlands.); 4 Silvergill Pike (Silvergill Pike are fished from the waters of Bastion.); 6 Rich Grazer Milk (Rich Grazer Milk is sold by trade goods vendors in the Shadowlands.); 6 Lusterwheat Flour (Lusterwheat Flour is sold by trade good vendors in the Shadowlands.)|
]==] })

R({ id="prof:retail:Cooking:2824:1:Alliance", name="Dragon Isles Cooking 1-100 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=100, tier=2824, faction="Alliance", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Dragon Isles Cooking|SKILL|Cooking;1;2824|ALT|2024,13.0,49.0,Elder Kinaa|
B Conveniently Packaged Ingredients|L|197752 14|COUNT|14|N|Conveniently Packaged Ingredients are a cooking ingredient in Dragonflight Cooking which can be bought from cooking and trade vendors.|
M Pebbled Rock Salts|SKILL|Cooking;15;2824|SPELL|381363|COUNT|14|N|About 14 crafts (estimated from the skill colours). 28 Salt Deposit (Salt Deposit is a cooking ingredient in Dragonflight Cooking which can only be gathered by players with the Mining profession from deposits.); 14 Conveniently Packaged Ingredients (Conveniently Packaged Ingredients are a cooking ingredient in Dragonflight Cooking which can be bought from cooking and trade vendors.)|
= Train Delicious Dragon Spittle|RECIPE|381382|ALT|2024,13.0,49.0,Elder Kinaa|
B Artisanal Berry Juice|L|194691 37|COUNT|37|N|Artisanal Berry Juice is sold by innkeepers throughout the Dragon Isles each.|
M Delicious Dragon Spittle|SKILL|Cooking;49;2824|SPELL|381382|COUNT|37|N|About 37 crafts (estimated from the skill colours). 37 Artisanal Berry Juice (Artisanal Berry Juice is sold by innkeepers throughout the Dragon Isles each.); 37 Ribbed Mollusk Meat (Each clam usually drops 2-3 of them.)|
B Recipe: Impossibly Sharp Cutting Knife|L|1980102 1|RECIPE|381375|N|Recipe: Impossibly Sharp Cutting Knife is a cooking recipe sold by Murik and Rokkutuk in the Azure Span Dragon Isles Supplies after reaching Renown...|
M Impossibly Sharp Cutting Knife|SKILL|Cooking;59;2824|SPELL|381375|COUNT|13|N|About 13 crafts (estimated from the skill colours). 26 Salt Deposit (Salt Deposit is a cooking ingredient in Dragonflight Cooking which can only be gathered by players with the Mining profession from deposits.)|
B Recipe: Seamoth Surprise|L|198115 1|RECIPE|381393|N|It can be looted from Draconic Recipe in a Bottle and is a possible quest reward from Encroaching Heat.|
M Seamoth Surprise|SKILL|Cooking;74;2824|SPELL|381393|COUNT|18|N|About 18 crafts (estimated from the skill colours). 36 Aileron Seamoth (They can be found in Aileron Seamouth Schools, but the player has an increased chance of catching Aileron Seamoth in the open waters of the Dragon...); 36 Assorted Exotic Spices (Assorted Exotic Spices are a cooking ingredient in Dragon Isles Cooking (10) and can only be created with Lava Beetle (item), which can only be...); 36 Ribbed Mollusk Meat (Each clam usually drops 2-3 of them.)|
B Recipe: Ooey-Gooey Chocolate|L|198098 1|RECIPE|378302|N|Recipe: Ooey-Gooey Chocolate|
B Conveniently Packaged Ingredients|L|197752 78|COUNT|78|N|Conveniently Packaged Ingredients are a cooking ingredient in Dragonflight Cooking which can be bought from cooking and trade vendors.|
B Thaldraszian Cocoa Powder|L|197753 156|COUNT|156|N|Thaldraszian Cocoa Powder is a cooking ingredient in Dragonflight Cooking which can be bought from cooking and trade vendors in the Dragon Isles.|
B Pastry Packets|L|197751 104|COUNT|104|N|Pastry Packets are a cooking ingredient in Dragonflight Cooking which can be bought from cooking and trade vendors in the Dragon Isles.|
M Ooey-Gooey Chocolate|SKILL|Cooking;100;2824|SPELL|378302|COUNT|26|N|About 26 crafts (estimated from the skill colours). 78 Conveniently Packaged Ingredients (Conveniently Packaged Ingredients are a cooking ingredient in Dragonflight Cooking which can be bought from cooking and trade vendors.); 156 Thaldraszian Cocoa Powder (Thaldraszian Cocoa Powder is a cooking ingredient in Dragonflight Cooking which can be bought from cooking and trade vendors in the Dragon Isles.); 104 Pastry Packets (Pastry Packets are a cooking ingredient in Dragonflight Cooking which can be bought from cooking and trade vendors in the Dragon Isles.)|
]==] })

R({ id="prof:retail:Cooking:2824:1:Horde", name="Dragon Isles Cooking 1-100 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=100, tier=2824, faction="Horde", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Dragon Isles Cooking|SKILL|Cooking;1;2824|ALT|2024,13.0,49.0,Elder Kinaa|
B Conveniently Packaged Ingredients|L|197752 14|COUNT|14|N|Conveniently Packaged Ingredients are a cooking ingredient in Dragonflight Cooking which can be bought from cooking and trade vendors.|
M Pebbled Rock Salts|SKILL|Cooking;15;2824|SPELL|381363|COUNT|14|N|About 14 crafts (estimated from the skill colours). 28 Salt Deposit (Salt Deposit is a cooking ingredient in Dragonflight Cooking which can only be gathered by players with the Mining profession from deposits.); 14 Conveniently Packaged Ingredients (Conveniently Packaged Ingredients are a cooking ingredient in Dragonflight Cooking which can be bought from cooking and trade vendors.)|
= Train Delicious Dragon Spittle|RECIPE|381382|ALT|2024,13.0,49.0,Elder Kinaa|
B Artisanal Berry Juice|L|194691 37|COUNT|37|N|Artisanal Berry Juice is sold by innkeepers throughout the Dragon Isles each.|
M Delicious Dragon Spittle|SKILL|Cooking;49;2824|SPELL|381382|COUNT|37|N|About 37 crafts (estimated from the skill colours). 37 Artisanal Berry Juice (Artisanal Berry Juice is sold by innkeepers throughout the Dragon Isles each.); 37 Ribbed Mollusk Meat (Each clam usually drops 2-3 of them.)|
B Recipe: Impossibly Sharp Cutting Knife|L|1980102 1|RECIPE|381375|N|Recipe: Impossibly Sharp Cutting Knife is a cooking recipe sold by Murik and Rokkutuk in the Azure Span Dragon Isles Supplies after reaching Renown...|
M Impossibly Sharp Cutting Knife|SKILL|Cooking;59;2824|SPELL|381375|COUNT|13|N|About 13 crafts (estimated from the skill colours). 26 Salt Deposit (Salt Deposit is a cooking ingredient in Dragonflight Cooking which can only be gathered by players with the Mining profession from deposits.)|
B Recipe: Seamoth Surprise|L|198115 1|RECIPE|381393|N|It can be looted from Draconic Recipe in a Bottle and is a possible quest reward from Encroaching Heat.|
M Seamoth Surprise|SKILL|Cooking;74;2824|SPELL|381393|COUNT|18|N|About 18 crafts (estimated from the skill colours). 36 Aileron Seamoth (They can be found in Aileron Seamouth Schools, but the player has an increased chance of catching Aileron Seamoth in the open waters of the Dragon...); 36 Assorted Exotic Spices (Assorted Exotic Spices are a cooking ingredient in Dragon Isles Cooking (10) and can only be created with Lava Beetle (item), which can only be...); 36 Ribbed Mollusk Meat (Each clam usually drops 2-3 of them.)|
B Recipe: Ooey-Gooey Chocolate|L|198098 1|RECIPE|378302|N|Recipe: Ooey-Gooey Chocolate|
B Conveniently Packaged Ingredients|L|197752 78|COUNT|78|N|Conveniently Packaged Ingredients are a cooking ingredient in Dragonflight Cooking which can be bought from cooking and trade vendors.|
B Thaldraszian Cocoa Powder|L|197753 156|COUNT|156|N|Thaldraszian Cocoa Powder is a cooking ingredient in Dragonflight Cooking which can be bought from cooking and trade vendors in the Dragon Isles.|
B Pastry Packets|L|197751 104|COUNT|104|N|Pastry Packets are a cooking ingredient in Dragonflight Cooking which can be bought from cooking and trade vendors in the Dragon Isles.|
M Ooey-Gooey Chocolate|SKILL|Cooking;100;2824|SPELL|378302|COUNT|26|N|About 26 crafts (estimated from the skill colours). 78 Conveniently Packaged Ingredients (Conveniently Packaged Ingredients are a cooking ingredient in Dragonflight Cooking which can be bought from cooking and trade vendors.); 156 Thaldraszian Cocoa Powder (Thaldraszian Cocoa Powder is a cooking ingredient in Dragonflight Cooking which can be bought from cooking and trade vendors in the Dragon Isles.); 104 Pastry Packets (Pastry Packets are a cooking ingredient in Dragonflight Cooking which can be bought from cooking and trade vendors in the Dragon Isles.)|
]==] })

R({ id="prof:retail:Cooking:2873:1:Alliance", name="Khaz Algar Cooking 1-100 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=100, tier=2873, faction="Alliance", minlevel=68, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Khaz Algar Cooking|SKILL|Cooking;1;2873|ALT|2472,46.0,18.3,Ba'dibla;2213,47.8,24.7,Sauciere Drook;2248,41.9,74.1,Treagor|
M Chopped Mycobloom|SKILL|Cooking;24;2873|SPELL|445117|COUNT|34|N|About 34 crafts (estimated from the skill colours). The client tables list no fixed reagents for this recipe; open the recipe in game to see them.|
= Train Simple Stew|RECIPE|445083|ALT|2472,46.0,18.3,Ba'dibla;2213,47.8,24.7,Sauciere Drook;2248,41.9,74.1,Treagor|
M Simple Stew|SKILL|Cooking;25;2873|SPELL|445083|COUNT|1|N|About 1 crafts (estimated from the skill colours). 2 Spiced Meat Stock|
M Hearty Food|SKILL|Cooking;44;2873|SPELL|445120|COUNT|30|N|About 30 crafts (estimated from the skill colours). The client tables list no fixed reagents for this recipe; open the recipe in game to see them.|
B Recipe: Authentic Undermine Clam Chowder|L|235800 1|RECIPE|1218414|N|It is looted from The Undermine Guide to Authentic Cooking.|
B Granulated Spices|L|222700 205|COUNT|205|N|Granulated Spices are a crafting reagent that are bought from cooking vendors and used in Khaz Algar Cooking.|
B Twined Herbs|L|222695 205|COUNT|205|N|Twined Herbs are sold by cooking vendors and general vendors.|
B Crunchy Peppers|L|222696 82|COUNT|82|N|It is usually sold by cooking vendors or general vendors.|
M Authentic Undermine Clam Chowder|SKILL|Cooking;74;2873|SPELL|1218414|COUNT|41|N|About 41 crafts (estimated from the skill colours). 82 Undermine Clam Meat (They are looted from Undermine Clam.); 205 Granulated Spices (Granulated Spices are a crafting reagent that are bought from cooking vendors and used in Khaz Algar Cooking.); 205 Twined Herbs (Twined Herbs are sold by cooking vendors and general vendors.); 82 Crunchy Peppers (It is usually sold by cooking vendors or general vendors.)|
B Recipe: Beledar's Bounty|L|225894 1|RECIPE|445108|N|Recipe: Beledar's Bounty|
B Crunchy Peppers|L|222696 5|COUNT|5|N|It is usually sold by cooking vendors or general vendors.|
B Coreway Dust|L|222697 40|COUNT|40|N|It is usually sold by cooking vendors or general vendors.|
M Beledar's Bounty|SKILL|Cooking;75;2873|SPELL|445108|COUNT|1|N|About 1 crafts (estimated from the skill colours). 15 Portioned Steak; 5 Crunchy Peppers (It is usually sold by cooking vendors or general vendors.); 40 Coreway Dust (It is usually sold by cooking vendors or general vendors.)|
M Hearty Feast|SKILL|Cooking;100;2873|SPELL|462857|COUNT|25|N|About 25 crafts (estimated from the skill colours). The client tables list no fixed reagents for this recipe; open the recipe in game to see them.|
]==] })

R({ id="prof:retail:Cooking:2873:1:Horde", name="Khaz Algar Cooking 1-100 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=100, tier=2873, faction="Horde", minlevel=68, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Khaz Algar Cooking|SKILL|Cooking;1;2873|ALT|2472,46.0,18.3,Ba'dibla;2213,47.8,24.7,Sauciere Drook;2248,41.9,74.1,Treagor|
M Chopped Mycobloom|SKILL|Cooking;24;2873|SPELL|445117|COUNT|34|N|About 34 crafts (estimated from the skill colours). The client tables list no fixed reagents for this recipe; open the recipe in game to see them.|
= Train Simple Stew|RECIPE|445083|ALT|2472,46.0,18.3,Ba'dibla;2213,47.8,24.7,Sauciere Drook;2248,41.9,74.1,Treagor|
M Simple Stew|SKILL|Cooking;25;2873|SPELL|445083|COUNT|1|N|About 1 crafts (estimated from the skill colours). 2 Spiced Meat Stock|
M Hearty Food|SKILL|Cooking;44;2873|SPELL|445120|COUNT|30|N|About 30 crafts (estimated from the skill colours). The client tables list no fixed reagents for this recipe; open the recipe in game to see them.|
B Recipe: Authentic Undermine Clam Chowder|L|235800 1|RECIPE|1218414|N|It is looted from The Undermine Guide to Authentic Cooking.|
B Granulated Spices|L|222700 205|COUNT|205|N|Granulated Spices are a crafting reagent that are bought from cooking vendors and used in Khaz Algar Cooking.|
B Twined Herbs|L|222695 205|COUNT|205|N|Twined Herbs are sold by cooking vendors and general vendors.|
B Crunchy Peppers|L|222696 82|COUNT|82|N|It is usually sold by cooking vendors or general vendors.|
M Authentic Undermine Clam Chowder|SKILL|Cooking;74;2873|SPELL|1218414|COUNT|41|N|About 41 crafts (estimated from the skill colours). 82 Undermine Clam Meat (They are looted from Undermine Clam.); 205 Granulated Spices (Granulated Spices are a crafting reagent that are bought from cooking vendors and used in Khaz Algar Cooking.); 205 Twined Herbs (Twined Herbs are sold by cooking vendors and general vendors.); 82 Crunchy Peppers (It is usually sold by cooking vendors or general vendors.)|
B Recipe: Beledar's Bounty|L|225894 1|RECIPE|445108|N|Recipe: Beledar's Bounty|
B Crunchy Peppers|L|222696 5|COUNT|5|N|It is usually sold by cooking vendors or general vendors.|
B Coreway Dust|L|222697 40|COUNT|40|N|It is usually sold by cooking vendors or general vendors.|
M Beledar's Bounty|SKILL|Cooking;75;2873|SPELL|445108|COUNT|1|N|About 1 crafts (estimated from the skill colours). 15 Portioned Steak; 5 Crunchy Peppers (It is usually sold by cooking vendors or general vendors.); 40 Coreway Dust (It is usually sold by cooking vendors or general vendors.)|
M Hearty Feast|SKILL|Cooking;100;2873|SPELL|462857|COUNT|25|N|About 25 crafts (estimated from the skill colours). The client tables list no fixed reagents for this recipe; open the recipe in game to see them.|
]==] })

R({ id="prof:retail:Cooking:2908:1:Alliance", name="Midnight Cooking 1-100 (Alliance)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=100, tier=2908, faction="Alliance", minlevel=80, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Midnight Cooking|SKILL|Cooking;1;2908|ALT|2437,38.2,21.0,Shim'dak|
M Thalassian Fillet|SKILL|Cooking;32;2908|SPELL|1259655|COUNT|50|N|About 50 crafts (estimated from the skill colours). The client tables list no fixed reagents for this recipe; open the recipe in game to see them.|
N Get the Mana Lily Tea recipe|RECIPE|1226193|N|Sylann in Silvermoon City, Master Chef Mouldier and Quarelestra in Eversong Woods, and Shim'dak in Zul'Aman|
B Mana-Wyrm Essence|L|242644 3|COUNT|3|N|It is sold by vendors.|
M Mana Lily Tea|SKILL|Cooking;35;2908|SPELL|1226193|COUNT|3|N|About 3 crafts (estimated from the skill colours). 3 Mana-Wyrm Essence (It is sold by vendors.)|
M Hearty Food|SKILL|Cooking;80;2908|SPELL|1226167|COUNT|61|N|About 61 crafts (estimated from the skill colours). The client tables list no fixed reagents for this recipe; open the recipe in game to see them.|
M Hearty Feast|SKILL|Cooking;100;2908|SPELL|1232247|COUNT|20|N|About 20 crafts (estimated from the skill colours). The client tables list no fixed reagents for this recipe; open the recipe in game to see them.|
]==] })

R({ id="prof:retail:Cooking:2908:1:Horde", name="Midnight Cooking 1-100 (Horde)", type="Professions", folder="Cooking", prof="Cooking", skillMin=1, skillMax=100, tier=2908, faction="Horde", minlevel=80, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Midnight Cooking|SKILL|Cooking;1;2908|ALT|2437,38.2,21.0,Shim'dak|
M Thalassian Fillet|SKILL|Cooking;32;2908|SPELL|1259655|COUNT|50|N|About 50 crafts (estimated from the skill colours). The client tables list no fixed reagents for this recipe; open the recipe in game to see them.|
N Get the Mana Lily Tea recipe|RECIPE|1226193|N|Sylann in Silvermoon City, Master Chef Mouldier and Quarelestra in Eversong Woods, and Shim'dak in Zul'Aman|
B Mana-Wyrm Essence|L|242644 3|COUNT|3|N|It is sold by vendors.|
M Mana Lily Tea|SKILL|Cooking;35;2908|SPELL|1226193|COUNT|3|N|About 3 crafts (estimated from the skill colours). 3 Mana-Wyrm Essence (It is sold by vendors.)|
M Hearty Food|SKILL|Cooking;80;2908|SPELL|1226167|COUNT|61|N|About 61 crafts (estimated from the skill colours). The client tables list no fixed reagents for this recipe; open the recipe in game to see them.|
M Hearty Feast|SKILL|Cooking;100;2908|SPELL|1232247|COUNT|20|N|About 20 crafts (estimated from the skill colours). The client tables list no fixed reagents for this recipe; open the recipe in game to see them.|
]==] })

R({ id="prof:retail:Fishing:2585:1:Alliance", name="Kul Tiran Fishing 1-175 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=175, tier=2585, faction="Alliance", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Kul Tiran Fishing|SKILL|Fishing;1;2585|ALT|1161,74.2,5.7,Alan Goyle;896,20.0,44.8,Akan|
R Kul Tiras|Z|876; Kul Tiras|N|Wiki: Fishing skill table.|
M Fish in Kul Tiras|SKILL|Fishing;175;2585|Z|876; Kul Tiras|N|Any water here raises Kul Tiran Fishing.|
]==] })

R({ id="prof:retail:Fishing:2585:1:Horde", name="Kul Tiran Fishing 1-175 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=175, tier=2585, faction="Horde", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Kul Tiran Fishing|SKILL|Fishing;1;2585|ALT|896,20.0,44.8,Akan;896,37.4,24.8,"Flops" Fizzlok;1165,50.6,23.2,Silent Tali|
R Kul Tiras|Z|876; Kul Tiras|N|Wiki: Fishing skill table.|
M Fish in Kul Tiras|SKILL|Fishing;175;2585|Z|876; Kul Tiras|N|Any water here raises Kul Tiran Fishing.|
]==] })

R({ id="prof:retail:Fishing:2586:1:Alliance", name="Legion Fishing 1-100 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=100, tier=2586, faction="Alliance", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Legion Fishing|SKILL|Fishing;1;2586|ALT|125,52.6,65.6,Marcia Chase|
R Broken Isles|Z|619; Broken Isles|N|Wiki: Fishing skill table.|
M Fish in Broken Isles|SKILL|Fishing;100;2586|Z|619; Broken Isles|N|Any water here raises Legion Fishing.|
]==] })

R({ id="prof:retail:Fishing:2586:1:Horde", name="Legion Fishing 1-100 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=100, tier=2586, faction="Horde", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Legion Fishing|SKILL|Fishing;1;2586|ALT|125,52.6,65.6,Marcia Chase|
R Broken Isles|Z|619; Broken Isles|N|Wiki: Fishing skill table.|
M Fish in Broken Isles|SKILL|Fishing;100;2586|Z|619; Broken Isles|N|Any water here raises Legion Fishing.|
]==] })

R({ id="prof:retail:Fishing:2587:1:Alliance", name="Draenor Fishing 1-100 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=100, tier=2587, faction="Alliance", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Draenor Fishing|SKILL|Fishing;1;2587|ALT|582,55.2,15.8,Ron Ashton;539,27.4,10.0,Lester Scaleworth;539,66.8,35.2,Nuraa;622,55.6,77.8,Austin Windmill|
R Draenor|Z|572; Draenor|N|Wiki: Fishing skill table.|
M Fish in Draenor|SKILL|Fishing;100;2587|Z|572; Draenor|N|Any water here raises Draenor Fishing.|
]==] })

R({ id="prof:retail:Fishing:2587:1:Horde", name="Draenor Fishing 1-100 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=100, tier=2587, faction="Horde", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Draenor Fishing|SKILL|Fishing;1;2587|ALT|590,38.6,72.6,Mak'jin;525,41.0,73.8,Sverre;624,69.6,16.6,Brix Rocketcast|
R Draenor|Z|572; Draenor|N|Wiki: Fishing skill table.|
M Fish in Draenor|SKILL|Fishing;100;2587|Z|572; Draenor|N|Any water here raises Draenor Fishing.|
]==] })

R({ id="prof:retail:Fishing:2588:1:Alliance", name="Pandaria Fishing 1-75 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=75, tier=2588, faction="Alliance", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Pandaria Fishing|SKILL|Fishing;1;2588|ALT|376,58.9,47.0,Ben of the Booming Voice;418,68.3,43.4,Nat Pagle;379,51.0,40.2,Master Lo|
R Pandaria|Z|424; Pandaria|N|Wiki: Fishing skill table.|
M Fish in Pandaria|SKILL|Fishing;75;2588|Z|424; Pandaria|N|Any water here raises Pandaria Fishing.|
]==] })

R({ id="prof:retail:Fishing:2588:1:Horde", name="Pandaria Fishing 1-75 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=75, tier=2588, faction="Horde", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Pandaria Fishing|SKILL|Fishing;1;2588|ALT|376,58.9,47.0,Ben of the Booming Voice;418,68.3,43.4,Nat Pagle;379,51.0,40.2,Master Lo|
R Pandaria|Z|424; Pandaria|N|Wiki: Fishing skill table.|
M Fish in Pandaria|SKILL|Fishing;75;2588|Z|424; Pandaria|N|Any water here raises Pandaria Fishing.|
]==] })

R({ id="prof:retail:Fishing:2589:1:Alliance", name="Cataclysm Fishing 1-75 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=75, tier=2589, faction="Alliance", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
N Learn Cataclysm Fishing|SKILL|Fishing;1;2589|N|The wiki's trainer table lists no Fishing trainer for this expansion and faction.|
R Mount Hyjal|Z|198; Mount Hyjal|N|Wiki: Fishing skill table.|
M Fish in Mount Hyjal|SKILL|Fishing;75;2589|Z|198; Mount Hyjal|N|Any water here raises Cataclysm Fishing.|
]==] })

R({ id="prof:retail:Fishing:2589:1:Horde", name="Cataclysm Fishing 1-75 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=75, tier=2589, faction="Horde", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
N Learn Cataclysm Fishing|SKILL|Fishing;1;2589|N|The wiki's trainer table lists no Fishing trainer for this expansion and faction.|
R Mount Hyjal|Z|198; Mount Hyjal|N|Wiki: Fishing skill table.|
M Fish in Mount Hyjal|SKILL|Fishing;75;2589|Z|198; Mount Hyjal|N|Any water here raises Cataclysm Fishing.|
]==] })

R({ id="prof:retail:Fishing:2590:1:Alliance", name="Northrend Fishing 1-75 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=75, tier=2590, faction="Alliance", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Northrend Fishing|SKILL|Fishing;1;2590|ALT|114,57.8,71.6,Old Man Robert;117,60.3,64.0,Byron Welwick;125,52.8,64.9,Marcia Chase|
R Northrend|Z|113; Northrend|N|Wiki: Fishing skill table.|
M Fish in Northrend|SKILL|Fishing;75;2590|Z|113; Northrend|N|Any water here raises Northrend Fishing.|
]==] })

R({ id="prof:retail:Fishing:2590:1:Horde", name="Northrend Fishing 1-75 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=75, tier=2590, faction="Horde", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Northrend Fishing|SKILL|Fishing;1;2590|ALT|114,41.8,54.5,Fishy Ser'ji;117,79.5,27.2,Angelina Soren;125,52.8,64.9,Marcia Chase|
R Northrend|Z|113; Northrend|N|Wiki: Fishing skill table.|
M Fish in Northrend|SKILL|Fishing;75;2590|Z|113; Northrend|N|Any water here raises Northrend Fishing.|
]==] })

R({ id="prof:retail:Fishing:2591:1:Alliance", name="Outland Fishing 1-75 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=75, tier=2591, faction="Alliance", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Outland Fishing|SKILL|Fishing;1;2591|ALT|108,38.6,12.8,Old Man Barlo;102,78.0,65.3,Juno Dufrain|
R Outland|Z|101; Outland|N|Wiki: Fishing skill table.|
M Fish in Outland|SKILL|Fishing;75;2591|Z|101; Outland|N|Any water here raises Outland Fishing.|
]==] })

R({ id="prof:retail:Fishing:2591:1:Horde", name="Outland Fishing 1-75 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=75, tier=2591, faction="Horde", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Outland Fishing|SKILL|Fishing;1;2591|ALT|108,38.6,12.8,Old Man Barlo;102,78.0,65.3,Juno Dufrain;102,32.3,49.6,Zurjaya|
R Outland|Z|101; Outland|N|Wiki: Fishing skill table.|
M Fish in Outland|SKILL|Fishing;75;2591|Z|101; Outland|N|Any water here raises Outland Fishing.|
]==] })

R({ id="prof:retail:Fishing:2592:1:Alliance", name="Classic Fishing 1-75 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=75, tier=2592, faction="Alliance", minlevel=5, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Classic Fishing|SKILL|Fishing;1;2592|ALT|37,47.5,62.3,Lee Brown;469,62.2,38.3,Paxton Ganter;48,40.6,39.5,Warg Deepwater;49,27.0,50.1,Matthew Hooper;56,8.1,58.5,Harold Riggs;84,55.1,69.5,Arnold Leland;87,48.5,6.5,Grimnur Stonebrand;210,41.6,73.4,Myizz Luckycatch;57,55.9,93.5,Androl Oakhand;97,61.1,54.2,Diktynna;70,69.2,51.8,"Dirty" Michael Crowe;69,45.2,41.4,Brannock;89,47.6,56.7,Astaia;103,31.6,14.8,Erett|
R Azuremyst Isle|Z|97; Azuremyst Isle|N|Fishing locations: 100% catch at skill 25 (the wiki figure predates the split into expansion skills).|
M Fish in Azuremyst Isle|SKILL|Fishing;75;2592|Z|97; Azuremyst Isle|N|Catches here: Raw Slitherskin Mackerel, Raw Longjaw Mud Snapper, Raw Brilliant Smallfish.|
]==] })

R({ id="prof:retail:Fishing:2592:2:Alliance", name="Classic Fishing 75-150 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=75, skillMax=150, tier=2592, faction="Alliance", minlevel=5, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
R Azshara|Z|76; Azshara|N|Fishing locations: 100% catch at skill 75 (the wiki figure predates the split into expansion skills).|
M Fish in Azshara|SKILL|Fishing;150;2592|Z|76; Azshara|N|Catches here: Oily Blackmouth, Raw Longjaw Mud Snapper, Raw Rainbow Fin Albacore, Raw Slitherskin Mackerel, Raw Sagefish.|
]==] })

R({ id="prof:retail:Fishing:2592:3:Alliance", name="Classic Fishing 150-225 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=150, skillMax=225, tier=2592, faction="Alliance", minlevel=5, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
R Arathi Highlands|Z|14; Arathi Highlands|N|Fishing locations: 100% catch at skill 150 (the wiki figure predates the split into expansion skills).|
M Fish in Arathi Highlands|SKILL|Fishing;225;2592|Z|14; Arathi Highlands|N|Catches here: Firefin Snapper, Oily Blackmouth, Raw Bristle Whisker Catfish, Raw Mithril Head Trout, Raw Greater Sagefish.|
]==] })

R({ id="prof:retail:Fishing:2592:4:Alliance", name="Classic Fishing 225-300 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=225, skillMax=300, tier=2592, faction="Alliance", minlevel=5, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
R Desolace|Z|66; Desolace|N|Fishing locations: 100% catch at skill 225 (the wiki figure predates the split into expansion skills).|
M Fish in Desolace|SKILL|Fishing;300;2592|Z|66; Desolace|N|Catches here: Oily Blackmouth, Firefin Snapper, Raw Bristle Whisker Catfish, Raw Mithril Head Trout, Raw Rockscale Cod.|
]==] })

R({ id="prof:retail:Fishing:2592:1:Horde", name="Classic Fishing 1-75 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=75, tier=2592, faction="Horde", minlevel=5, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Classic Fishing|SKILL|Fishing;1;2592|ALT|210,41.6,73.4,Myizz Luckycatch;18,66.8,50.2,Clyde Kellen;26,80.4,81.5,Katoom the Angler;90,80.9,31.2,Armand Cromwell;110,76.5,67.8,Drathen;1,53.2,81.5,Lau'Tiki;7,44.5,60.7,Uthan Stillwater;63,10.9,33.7,Kil'Hiwana;66,22.8,72.4,Lui'Mala;85,66.6,41.6,Lumak;85,35.1,67.4,Old Umbehto;88,56.1,47.0,Kah Mistrunner|
R Durotar|Z|1; Durotar|N|Fishing locations: 100% catch at skill 25 (the wiki figure predates the split into expansion skills).|
M Fish in Durotar|SKILL|Fishing;75;2592|Z|1; Durotar|N|Catches here: Raw Brilliant Smallfish, Raw Longjaw Mud Snapper, Raw Slitherskin Mackerel.|
]==] })

R({ id="prof:retail:Fishing:2592:2:Horde", name="Classic Fishing 75-150 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=75, skillMax=150, tier=2592, faction="Horde", minlevel=5, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
R Azshara|Z|76; Azshara|N|Fishing locations: 100% catch at skill 75 (the wiki figure predates the split into expansion skills).|
M Fish in Azshara|SKILL|Fishing;150;2592|Z|76; Azshara|N|Catches here: Oily Blackmouth, Raw Longjaw Mud Snapper, Raw Rainbow Fin Albacore, Raw Slitherskin Mackerel, Raw Sagefish.|
]==] })

R({ id="prof:retail:Fishing:2592:3:Horde", name="Classic Fishing 150-225 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=150, skillMax=225, tier=2592, faction="Horde", minlevel=5, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
R Arathi Highlands|Z|14; Arathi Highlands|N|Fishing locations: 100% catch at skill 150 (the wiki figure predates the split into expansion skills).|
M Fish in Arathi Highlands|SKILL|Fishing;225;2592|Z|14; Arathi Highlands|N|Catches here: Firefin Snapper, Oily Blackmouth, Raw Bristle Whisker Catfish, Raw Mithril Head Trout, Raw Greater Sagefish.|
]==] })

R({ id="prof:retail:Fishing:2592:4:Horde", name="Classic Fishing 225-300 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=225, skillMax=300, tier=2592, faction="Horde", minlevel=5, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
R Desolace|Z|66; Desolace|N|Fishing locations: 100% catch at skill 225 (the wiki figure predates the split into expansion skills).|
M Fish in Desolace|SKILL|Fishing;300;2592|Z|66; Desolace|N|Catches here: Oily Blackmouth, Firefin Snapper, Raw Bristle Whisker Catfish, Raw Mithril Head Trout, Raw Rockscale Cod.|
]==] })

R({ id="prof:retail:Fishing:2754:1:Alliance", name="Shadowlands Fishing 1-150 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=150, tier=2754, faction="Alliance", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Shadowlands Fishing|SKILL|Fishing;1;2754|ALT|1670,47.6,24.0,Retriever Au'prin|
R The Shadowlands|Z|1550; The Shadowlands|N|Wiki: Fishing skill table.|
M Fish in The Shadowlands|SKILL|Fishing;150;2754|Z|1550; The Shadowlands|N|Any water here raises Shadowlands Fishing.|
]==] })

R({ id="prof:retail:Fishing:2754:1:Horde", name="Shadowlands Fishing 1-150 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=150, tier=2754, faction="Horde", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Shadowlands Fishing|SKILL|Fishing;1;2754|ALT|1670,47.6,24.0,Retriever Au'prin|
R The Shadowlands|Z|1550; The Shadowlands|N|Wiki: Fishing skill table.|
M Fish in The Shadowlands|SKILL|Fishing;150;2754|Z|1550; The Shadowlands|N|Any water here raises Shadowlands Fishing.|
]==] })

R({ id="prof:retail:Fishing:2826:1:Alliance", name="Dragon Isles Fishing 1-100 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=100, tier=2826, faction="Alliance", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Dragon Isles Fishing|SKILL|Fishing;1;2826|ALT|2022,81.2,31.4,Danielle Anglers;2022,81.0,29.0,Mora Cloudwalker|
R Dragon Isles|Z|2063; Dragon Isles|N|Wiki: Fishing skill table.|
M Fish in Dragon Isles|SKILL|Fishing;100;2826|Z|2063; Dragon Isles|N|Any water here raises Dragon Isles Fishing.|
]==] })

R({ id="prof:retail:Fishing:2826:1:Horde", name="Dragon Isles Fishing 1-100 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=100, tier=2826, faction="Horde", minlevel=10, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Dragon Isles Fishing|SKILL|Fishing;1;2826|ALT|2022,81.2,31.4,Danielle Anglers;2022,81.0,29.0,Mora Cloudwalker|
R Dragon Isles|Z|2063; Dragon Isles|N|Wiki: Fishing skill table.|
M Fish in Dragon Isles|SKILL|Fishing;100;2826|Z|2063; Dragon Isles|N|Any water here raises Dragon Isles Fishing.|
]==] })

R({ id="prof:retail:Fishing:2876:1:Alliance", name="Khaz Algar Fishing 1-300 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=300, tier=2876, faction="Alliance", minlevel=68, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Khaz Algar Fishing|SKILL|Fishing;1;2876|ALT|2339,40.0,35.0,Drokar;2213,51.6,25.6,Maraclozh;2215,44.2,61.6,Captain Oathmyt;2215,39.4,64.0,Bruvv Tearon;2248,41.9,72.3,Treni|
R Khaz Algar|Z|2274; Khaz Algar|N|Wiki: Fishing skill table.|
M Fish in Khaz Algar|SKILL|Fishing;300;2876|Z|2274; Khaz Algar|N|Any water here raises Khaz Algar Fishing.|
]==] })

R({ id="prof:retail:Fishing:2876:1:Horde", name="Khaz Algar Fishing 1-300 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=300, tier=2876, faction="Horde", minlevel=68, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Khaz Algar Fishing|SKILL|Fishing;1;2876|ALT|2339,40.0,35.0,Drokar;2213,51.6,25.6,Maraclozh;2215,44.2,61.6,Captain Oathmyt;2215,39.4,64.0,Bruvv Tearon;2248,41.9,72.3,Treni|
R Khaz Algar|Z|2274; Khaz Algar|N|Wiki: Fishing skill table.|
M Fish in Khaz Algar|SKILL|Fishing;300;2876|Z|2274; Khaz Algar|N|Any water here raises Khaz Algar Fishing.|
]==] })

R({ id="prof:retail:Fishing:2911:1:Alliance", name="Midnight Fishing 1-300 (Alliance)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=300, tier=2911, faction="Alliance", minlevel=80, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Midnight Fishing|SKILL|Fishing;1;2911|ALT|2437,38.2,21.4,Hav'kalo;2437,48.6,25.8,Old Koko;2512,51.0,50.6,Old Koko;2405,50.8,68.6,Rinnoa|
R Eversong Woods|Z|94; Eversong Woods|N|Wiki: Fishing skill table.|
M Fish in Eversong Woods|SKILL|Fishing;300;2911|Z|94; Eversong Woods|N|Any water here raises Midnight Fishing.|
]==] })

R({ id="prof:retail:Fishing:2911:1:Horde", name="Midnight Fishing 1-300 (Horde)", type="Professions", folder="Fishing", prof="Fishing", skillMin=1, skillMax=300, tier=2911, faction="Horde", minlevel=80, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Midnight Fishing|SKILL|Fishing;1;2911|ALT|2437,38.2,21.4,Hav'kalo;2437,48.6,25.8,Old Koko;2512,51.0,50.6,Old Koko;2395,48.6,76.0,Melandra;2405,50.8,68.6,Rinnoa|
R Eversong Woods|Z|94; Eversong Woods|N|Wiki: Fishing skill table.|
M Fish in Eversong Woods|SKILL|Fishing;300;2911|Z|94; Eversong Woods|N|Any water here raises Midnight Fishing.|
]==] })

R({ id="prof:retail:Archaeology:1:Alliance", name="Archaeology 1-75 (Alliance)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=1, skillMax=75, faction="Alliance", minlevel=20, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice Archaeology|RECIPE|78670|ALT|87,75.6,11.6,Doktor Professor Ironpants;84,85.6,25.8,Harrison Jones;62,50.6,20.6,Stephanie Krutsick;70,66.0,45.0,Faena Woolybush;89,43.2,83.6,Hammon the Jaded;103,34.6,66.8,Diya;100,53.5,66.0,Gerdra Fardelve;111,62.5,70.2,Boduro the Seeker;114,57.5,71.6,Falda Fardelve;117,58.2,62.4,Hugen Goldwise;125,48.5,38.6,Dariness the Learned;390,83.5,31.0,Brann Bronzebeard|N|Requires level 20 (wiki: Archaeology trainers).|
M Survey dig sites|SKILL|Archaeology;75|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:2:Alliance", name="Archaeology 75-150 (Alliance)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=75, skillMax=150, faction="Alliance", minlevel=20, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;150|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:3:Alliance", name="Archaeology 150-225 (Alliance)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=150, skillMax=225, faction="Alliance", minlevel=20, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;225|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:4:Alliance", name="Archaeology 225-300 (Alliance)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=225, skillMax=300, faction="Alliance", minlevel=35, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;300|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:5:Alliance", name="Archaeology 300-375 (Alliance)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=300, skillMax=375, faction="Alliance", minlevel=50, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;375|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:6:Alliance", name="Archaeology 375-450 (Alliance)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=375, skillMax=450, faction="Alliance", minlevel=65, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;450|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:7:Alliance", name="Archaeology 450-525 (Alliance)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=450, skillMax=525, faction="Alliance", minlevel=75, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;525|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:8:Alliance", name="Archaeology 525-600 (Alliance)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=525, skillMax=600, faction="Alliance", minlevel=75, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;600|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:9:Alliance", name="Archaeology 600-700 (Alliance)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=600, skillMax=700, faction="Alliance", minlevel=75, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;700|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:10:Alliance", name="Archaeology 700-800 (Alliance)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=700, skillMax=800, faction="Alliance", minlevel=75, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;800|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:11:Alliance", name="Archaeology 800-950 (Alliance)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=800, skillMax=950, faction="Alliance", minlevel=75, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;950|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:1:Horde", name="Archaeology 1-75 (Horde)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=1, skillMax=75, faction="Horde", minlevel=20, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
= Train Apprentice Archaeology|RECIPE|78670|ALT|90,76.0,36.4,Adam Hossack;110,81.6,63.8,Elynara;85,49.0,79.6,Belloc Brightblade;88,75.8,28.0,Otoh Greyhide;100,52.6,36.0,Sirabel;111,62.5,70.2,Boduro the Seeker;114,41.2,53.8,Lindarel;117,79.4,29.2,Ian Thomas Wall;125,48.5,38.6,Dariness the Learned;390,83.5,31.0,Brann Bronzebeard|N|Requires level 20 (wiki: Archaeology trainers).|
M Survey dig sites|SKILL|Archaeology;75|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:2:Horde", name="Archaeology 75-150 (Horde)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=75, skillMax=150, faction="Horde", minlevel=20, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;150|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:3:Horde", name="Archaeology 150-225 (Horde)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=150, skillMax=225, faction="Horde", minlevel=20, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;225|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:4:Horde", name="Archaeology 225-300 (Horde)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=225, skillMax=300, faction="Horde", minlevel=35, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;300|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:5:Horde", name="Archaeology 300-375 (Horde)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=300, skillMax=375, faction="Horde", minlevel=50, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;375|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:6:Horde", name="Archaeology 375-450 (Horde)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=375, skillMax=450, faction="Horde", minlevel=65, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;450|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:7:Horde", name="Archaeology 450-525 (Horde)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=450, skillMax=525, faction="Horde", minlevel=75, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;525|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:8:Horde", name="Archaeology 525-600 (Horde)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=525, skillMax=600, faction="Horde", minlevel=75, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;600|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:9:Horde", name="Archaeology 600-700 (Horde)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=600, skillMax=700, faction="Horde", minlevel=75, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;700|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:10:Horde", name="Archaeology 700-800 (Horde)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=700, skillMax=800, faction="Horde", minlevel=75, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;800|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
]==] })

R({ id="prof:retail:Archaeology:11:Horde", name="Archaeology 800-950 (Horde)", type="Professions", folder="Archaeology", prof="Archaeology", skillMin=800, skillMax=950, faction="Horde", minlevel=75, author="Warcraft Wiki contributors (CC BY-SA 4.0)", source="Warcraft Wiki + Blizzard client tables", text=[==[
M Survey dig sites|SKILL|Archaeology;950|N|Load the guide "Archaeology: active dig sites" for the sites on your continent. One skill point per find, more for solving artifacts (wiki: Archaeology, Levels).|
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
    { 2115, "Southern Barrens Warfront Phase 1", 199, 49.5, 36.7 },
    { 2117, "Southern Barrens Warfront Phase 2", 199, 41.2, 49.1 },
    { 2118, "Southern Barrens Warfront Phase 3", 199, 48.0, 76.5 },
  },
  [13] = {
    { 146, "Tomb of the Watchers Digsite", 15, 48.6, 49.7 },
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
    { 471, "Quel'Dormir Gardens Digsite", 205, 40.8, 66.7 },
  },
  [101] = {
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
  [113] = {
    { 401, "Skorn Digsite", 117, 45.0, 30.4 },
    { 403, "Halgrind Digsite", 117, 50.2, 54.2 },
    { 405, "Wyrmskull Digsite", 117, 58.3, 52.0 },
    { 407, "Shield Hill Digsite", 117, 59.6, 79.4 },
    { 409, "Baleheim Digsite", 117, 64.1, 40.3 },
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
    { 979, "Pools of Purity Digsite", 376, 63.8, 25.8 },
    { 981, "Fallsong Village Digsite", 418, 29.0, 35.2 },
    { 983, "Ruins of Korja Digsite", 418, 23.4, 45.2 },
    { 987, "Krasarang Wilds Digsite", 418, 44.6, 42.1 },
    { 989, "Lost Dynasty Digsite", 376, 74.0, 71.5 },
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
    { 1029, "Kun-Lai Peak Digsite", 379, 43.4, 49.0 },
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
    { 1286, "Mistfall Village Digsite", 1530, 37.7, 68.1 },
    { 1288, "Five Sisters Digsite", 390, 17.0, 47.6 },
    { 1292, "North Ruins of Guo-Lai Digsite", 390, 32.4, 25.9 },
    { 1294, "South Ruins of Guo-Lai Digsite", 390, 22.6, 40.7 },
    { 1300, "Tu Shen Digsite", 1530, 49.3, 66.5 },
    { 1308, "West Ruins of Guo-Lai Digsite", 390, 23.6, 28.7 },
    { 1316, "Winterbough Digsite", 390, 28.9, 57.9 },
    { 1318, "Emperor's Approach Digsite", 1530, 48.7, 54.2 },
    { 1322, "North Summer Fields Digsite", 433, 27.3, 33.1 },
    { 1326, "East Summer Fields Digsite", 433, 33.9, 47.2 },
    { 1332, "Sra'thik Digsite", 388, 42.9, 54.1 },
    { 1334, "Niuzao Temple Digsite", 388, 35.8, 60.9 },
    { 1338, "Fire Camp Osul Digsite", 388, 65.1, 42.3 },
    { 1340, "Hatred's Vice Digsite", 388, 79.4, 68.4 },
    { 1342, "Shanze'Dao Digsite", 388, 31.8, 13.1 },
    { 1346, "Lake of Stars Digsite", 422, 67.4, 62.8 },
    { 1348, "Terrace of Gurthan Digsite", 422, 73.8, 20.7 },
    { 1352, "Writhingwood Digsite", 422, 66.8, 43.7 },
    { 1356, "South Ruins of Dojan Digsite", 418, 54.6, 38.0 },
    { 1358, "North Ruins of Dojan Digsite", 418, 55.9, 32.2 },
    { 1463, "Kor'vess Digsite", 422, 46.2, 14.0 },
    { 1465, "Sra'thik Swarmdock Digsite", 388, 25.4, 38.6 },
    { 1467, "West Sra'vess Digsite", 388, 18.7, 50.9 },
    { 1469, "The Feeding Pits Digsite", 388, 19.3, 56.4 },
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
  [572] = {
    { 1681, "Frozen Lake Digsite", 525, 25.5, 55.6 },
    { 1683, "Wor'gol Ridge Digsite", 525, 21.7, 66.6 },
    { 1685, "Daggermaw Flows Digsite", 525, 34.6, 14.5 },
    { 1687, "Lashwind Cleft Digsite", 525, 25.0, 19.4 },
    { 1689, "The Crackling Plains Digsite", 525, 55.4, 36.6 },
    { 1691, "Grom'gar Digsite", 525, 57.7, 68.1 },
    { 1695, "Stonefang Ridge Digsite", 525, 40.4, 56.1 },
    { 1732, "Frostboar Drifts Digsite", 525, 12.7, 50.3 },
    { 1734, "Icewind Drifts Digsite", 525, 61.8, 46.0 },
    { 1736, "East Coldsnap Bluffs Digsite", 543, 17.4, 36.4 },
    { 1738, "Coldsnap Bluffs Digsite", 525, 54.2, 19.4 },
    { 1740, "Shaz'gul Digsite", 539, 37.6, 69.4 },
    { 1742, "Burial Fields Digsite", 539, 44.1, 62.4 },
    { 1744, "Anguish Fortress Digsite", 539, 29.1, 34.4 },
    { 1746, "Cursed Woods Digsite", 539, 21.6, 16.8 },
    { 1748, "Dataminer's Delite Digsite", 539, 29.8, 17.3 },
    { 1750, "Umbrafen Digsite", 539, 54.0, 20.5 },
    { 1752, "Shimmering Moor Digsite", 539, 60.7, 67.9 },
    { 1756, "Gloomshade Digsite", 539, 41.1, 27.9 },
    { 1758, "Sethekk Hollow South Digsite", 542, 67.8, 47.3 },
    { 1760, "Sethekk Hollow North Digsite", 542, 62.6, 38.5 },
    { 1762, "Veil Akraz Digsite", 542, 43.0, 24.0 },
    { 1764, "Writhing Mire Digsite", 542, 32.3, 44.6 },
    { 1766, "Bloodmane Pridelands Digsite", 542, 45.3, 66.2 },
    { 1768, "Pinchwhistle Point Digsite", 542, 53.4, 82.7 },
    { 1770, "Bloodmane Valley Digsite", 542, 49.4, 59.9 },
    { 1772, "Veil Zekk Digsite", 542, 59.9, 56.0 },
    { 1774, "Apexis Excavation Digsite", 542, 35.6, 26.6 },
    { 1776, "Gordal Fortress Digsite", 535, 69.8, 77.1 },
    { 1778, "Veil Shadar Digsite", 535, 76.7, 61.2 },
    { 1780, "Duskfall Island Digsite", 535, 68.7, 54.3 },
    { 1782, "Zangarra Digsite", 535, 82.8, 28.4 },
    { 1784, "PH West Talador Dig Site (disabled)", 535, 36.8, 62.3 },
    { 1786, "Ango'rosh Digsite", 535, 41.1, 83.7 },
    { 1788, "Forgotten Ogre Ruin Digsite", 535, 33.7, 57.0 },
    { 1790, "Ruins of Na'gwa Digsite", 550, 50.3, 39.5 },
    { 1792, "Overgrown Highmaul Road Digsite", 550, 55.2, 23.4 },
    { 1794, "Razed Warsong Outpost Digsite", 550, 69.8, 43.0 },
    { 1796, "Stonecrag Excavation Digsite", 550, 64.9, 51.2 },
    { 1798, "North Spirit Woods Digsite", 550, 47.3, 57.4 },
    { 1800, "Kag'ah Digsite", 550, 51.7, 69.3 },
    { 1802, "Ancestral Grounds Digsite", 550, 38.7, 54.1 },
    { 1804, "Ring of Trials Sludge Digsite", 550, 75.5, 46.4 },
    { 1806, "Howling Plateau Digsite", 550, 79.5, 23.0 },
    { 1808, "Rumbling Plateau Digsite", 550, 80.3, 15.6 },
    { 1810, "Drowning Plateau Digsite", 550, 75.0, 11.0 },
    { 1812, "Burning Plateau Digsite", 550, 66.5, 10.2 },
    { 1816, "Highmaul Watchtower Digsite", 550, 63.3, 33.4 },
    { 1818, "Mar'gok's Overwatch Digsite", 550, 79.8, 69.8 },
    { 1820, "Deadgrin Ruins Digsite", 543, 39.6, 72.3 },
    { 1822, "The Broken Spine Digsite", 543, 44.2, 69.7 },
    { 1826, "Overlook Ruins Digsite", 543, 51.5, 71.9 },
    { 1828, "Wildwood Wash Dam Digsite", 543, 57.4, 52.3 },
    { 1830, "Ruins of the First Bastion Digsite", 543, 50.9, 79.9 },
    { 1832, "Southwind Cliffs Digsite", 525, 64.0, 79.9 },
  },
  [619] = {
    { 1877, "Digsite: Whitewater Wash", 650, 39.4, 65.4 },
    { 1880, "Digsite: Aggramar's Vault", 634, 47.7, 44.0 },
    { 1882, "Digsite: Stormdrake Peak", 634, 50.2, 33.7 },
    { 1884, "Digsite: Southern Helmouth Shallows", 634, 56.8, 46.0 },
    { 1886, "Digsite: Northern Helmouth Shallows", 634, 55.8, 38.4 },
    { 1888, "Digsite: Fields of An'she", 650, 36.9, 42.8 },
    { 1890, "Digsite: Screeching Bend", 650, 46.5, 45.6 },
    { 1892, "Digsite: Southern Snowblind Mesa", 650, 51.2, 64.4 },
    { 1894, "Digsite: Bradensbrook", 641, 36.2, 60.3 },
    { 1896, "Digsite: Kal'delar", 641, 41.0, 89.2 },
    { 1898, "Digsite: Lightsong", 641, 59.1, 86.5 },
    { 1900, "Digsite: Andu'talah", 641, 68.4, 56.6 },
    { 1902, "Digsite: Shala'nir", 641, 59.3, 38.5 },
    { 1904, "Digsite: The Crescent Vale", 641, 47.2, 56.1 },
    { 1906, "Digsite: Legion Camp: Chaos", 630, 38.5, 48.1 },
    { 1908, "Digsite: Llothien", 630, 55.3, 30.2 },
    { 1910, "Digsite: Feathermane Hunting Grounds", 641, 75.3, 68.4 },
    { 1912, "Digsite: Moonwhisper Gulch", 680, 34.6, 29.2 },
    { 1933, "Digsite: Gates of Valor", 634, 68.8, 66.5 },
    { 1935, "Digsite: Timeworn Strand", 630, 36.9, 17.5 },
    { 1937, "Digsite: Warden's Bluff", 650, 76.7, 56.0 },
    { 1939, "Digsite: Amberfall Mesa", 634, 47.4, 56.9 },
    { 1941, "Digsite: Storm's Reach", 634, 59.6, 31.0 },
    { 1943, "Digsite: Fallen Kings", 634, 65.8, 44.6 },
    { 1945, "Digsite: Citrine Bay", 634, 74.9, 56.8 },
    { 1947, "Digsite: Cliffpaw Ridge", 634, 53.5, 75.9 },
    { 1949, "Digsite: Skold-Ashil", 634, 58.5, 67.2 },
    { 1951, "Digsite: Prowler's Scratch", 650, 45.5, 55.1 },
    { 1953, "Digsite: Pinerock Basin", 650, 41.5, 47.9 },
    { 1955, "Digsite: The Witchwood", 650, 41.4, 28.7 },
    { 1957, "Digsite: Bloodhunt Highland", 650, 45.8, 33.1 },
    { 1959, "Digsite: The Haglands", 650, 52.5, 34.5 },
    { 1961, "Digsite: Darkfeather Valley", 650, 49.7, 43.9 },
    { 1963, "Digsite: Sky Sepulcher", 650, 55.6, 45.3 },
    { 1965, "Digsite: Northern Snowblind Mesa", 650, 51.6, 59.5 },
    { 1967, "Digsite: Dragon's Falls", 650, 58.2, 72.6 },
    { 1969, "Digsite: Llothien Highlands", 630, 44.5, 32.3 },
    { 1971, "Digsite: Farondale", 630, 64.6, 20.6 },
    { 1973, "Digsite: Rhut'van Passage", 630, 52.1, 11.6 },
    { 1976, "Digsite: Timeworn Strand", 630, 32.6, 28.6 },
    { 1978, "Digsite: Northern Watcher Isle", 630, 43.1, 74.0 },
    { 1980, "Digsite: Southern Watcher Isle", 630, 47.6, 90.7 },
    { 1982, "Digsite: Makrana", 630, 61.1, 59.4 },
    { 1984, "Digsite: Garden of Elune", 630, 58.7, 52.5 },
    { 1986, "Digsite: The Ruined Sanctum", 630, 65.3, 47.1 },
    { 1988, "Digsite: Old Coast Path", 630, 46.2, 53.4 },
    { 1990, "Digsite: Temple of a Thousand Lights", 630, 56.0, 71.2 },
    { 1992, "Digsite: Ruins of Zarkhenar", 630, 56.5, 11.4 },
    { 1994, "Digsite: The Tidal Marsh", 630, 36.5, 7.1 },
    { 1996, "Digsite: Nor'Danil Wellspring", 630, 38.2, 34.6 },
    { 1998, "Digsite: Black Rook Hold", 641, 38.6, 53.0 },
    { 2000, "Digsite: Sundersong Glade", 641, 72.9, 51.5 },
    { 2002, "Digsite: Ashmane's Fall", 650, 30.4, 72.5 },
    { 2004, "Digsite: Southern Wash", 641, 61.6, 90.2 },
    { 2011, "Digsite: Thas'talah", 641, 49.8, 72.7 },
    { 2013, "Digsite: Wretched Hollow", 641, 42.1, 76.6 },
    { 2017, "Digsite: Dreadroot", 641, 63.4, 42.3 },
    { 2027, "Digsite: Eastern Ambervale", 680, 29.1, 43.7 },
    { 2029, "Digsite: Northern Moonfall Retreat", 641, 72.3, 77.0 },
    { 2031, "Digsite: Gates of the City", 680, 41.8, 49.5 },
    { 2033, "Digsite: Meredil", 680, 37.7, 60.5 },
    { 2035, "Digsite: Crimson Thicket", 680, 65.5, 44.6 },
    { 2037, "Digsite: Koralune Fields", 680, 20.8, 58.2 },
    { 2039, "Digsite: Meredil", 680, 32.2, 55.4 },
    { 2041, "Digsite: Felsoul Hold", 680, 33.3, 76.0 },
    { 2043, "Digsite: Southern Suramar", 630, 72.8, 38.6 },
    { 2045, "Digsite: Crimson Thicket", 680, 68.4, 59.6 },
    { 2047, "Digsite: Sundered Shoals", 680, 17.5, 52.1 },
    { 2049, "Digsite: Anora Hollow", 680, 40.4, 38.7 },
    { 2073, "Digsite: Upper Felsoul Hold", 680, 28.8, 62.0 },
    { 2075, "Digsite: Koralune Estate", 680, 21.9, 51.9 },
    { 2077, "Digsite: Highmountain Burial Ground", 650, 25.1, 43.0 },
    { 2079, "Digsite: Path of Huln", 650, 43.5, 72.4 },
    { 2081, "Digsite: Black Rook Courtyard", 641, 43.1, 52.5 },
    { 2085, "Digsite: Gloaming Reef", 641, 22.6, 67.1 },
    { 2279, "Digsite: The Wildwood", 641, 59.7, 65.6 },
  },
  [875] = {
    { 2447, "Digsite: Xibala", 862, 43.7, 74.5 },
    { 2449, "Digsite: Tusk Isle", 862, 59.6, 78.9 },
    { 2451, "Digsite: Dreadpearl Shallows", 862, 74.8, 66.0 },
    { 2453, "Digsite: Atal'Gral", 862, 81.3, 37.7 },
    { 2455, "Digsite: Savagelands", 862, 69.4, 33.2 },
    { 2457, "Digsite: Old Merchant Road", 862, 49.7, 33.6 },
    { 2459, "Digsite: Zeb'ahari", 863, 81.1, 82.8 },
    { 2461, "Digsite: The Rivermarsh", 864, 81.0, 83.0 },
    { 2463, "Digsite: Plains of Tojek", 864, 67.8, 71.1 },
    { 2465, "Digsite: Terrace of Sorrows", 863, 39.8, 58.6 },
    { 2467, "Digsite: The Far Reach", 863, 31.9, 32.4 },
    { 2469, "Digsite: Natha'vor", 863, 46.5, 34.9 },
    { 2471, "Digsite: Razorjaw River", 863, 61.2, 33.7 },
    { 2473, "Digsite: Upper Frogmarsh", 863, 79.8, 44.1 },
    { 2475, "Digsite: Xal'vor", 863, 53.1, 72.2 },
    { 2477, "Digsite: Verdant Plateau", 864, 55.7, 68.6 },
    { 2479, "Digsite: Arid Basin", 864, 46.1, 79.0 },
    { 2481, "Digsite: The Eternal Spring", 862, 29.0, 16.9 },
    { 2483, "Digsite: Whistlebloom Oasis", 864, 40.7, 62.1 },
    { 2485, "Digsite: Port of Zem'lan", 864, 37.5, 77.1 },
    { 2487, "Digsite: The Cracked Coast", 864, 26.1, 67.4 },
    { 2489, "Digsite: Court of Zak'rajan", 864, 49.2, 44.3 },
    { 2491, "Digsite: Terrace of the Fang", 864, 60.5, 13.4 },
  },
  [876] = {
    { 2399, "Digsite: Valley View", 895, 67.9, 12.1 },
    { 2401, "Digsite: Brokenbough Roost", 895, 61.8, 24.3 },
    { 2403, "Digsite: Fernwood Ridge", 895, 71.2, 17.8 },
    { 2405, "Digsite: Rockslip Woodlands", 895, 47.1, 30.3 },
    { 2407, "Digsite: Vigil Hill", 895, 54.3, 60.4 },
    { 2409, "Digsite: Placid Springs", 895, 61.4, 51.5 },
    { 2411, "Digsite: Stagheart Cliffs", 895, 68.6, 64.5 },
    { 2413, "Digsite: Deathmist Hills", 895, 82.9, 73.6 },
    { 2415, "Digsite: Gol Koval", 896, 60.1, 67.3 },
    { 2417, "Digsite: Hunter's Run", 896, 60.3, 53.6 },
    { 2419, "Digsite: Brackish Coast", 895, 46.5, 39.8 },
    { 2421, "Digsite: Arom's Crossing", 896, 39.3, 40.8 },
    { 2423, "Digsite: Corlain", 896, 25.5, 33.3 },
    { 2425, "Digsite: Whitegrove Chapel", 895, 13.8, 31.8 },
    { 2427, "Digsite: Crimson Forest", 896, 26.0, 57.2 },
    { 2429, "Digsite: Iceveil Glacier", 896, 34.5, 72.5 },
    { 2431, "Digsite: Seabreeze Shallows", 942, 23.4, 68.4 },
    { 2433, "Digsite: Millstone Hills", 942, 28.3, 71.8 },
    { 2435, "Digsite: Goldfield Farmstead", 942, 49.2, 69.3 },
    { 2437, "Digsite: Roaming Hills", 942, 62.9, 76.2 },
    { 2439, "Digsite: Dire Hills", 942, 62.9, 48.9 },
    { 2441, "Digsite: Drowned Lands", 942, 47.5, 56.5 },
    { 2443, "Digsite: Briny Flats", 942, 37.4, 52.2 },
    { 2445, "Digsite: Windwhisper Summit", 942, 63.3, 27.1 },
  },
}
