#!/usr/bin/env bash

set -e

# Colors
BLUE='\e[1;34m'
GREEN='\e[0;32m'
PINK='\e[1;35m'
RED='\033[0;31m'
NC='\033[0m'

# Items
## Apartments
apartmentall=(
  "Corpo Plaza Apartment"
  "Glen Apartment"
  "Homeless"
  "Japantown Apartment"
  "Kress Street Hideout"
  "Megabuilding H10"
  "Northside Apartment"
)

apartmentbase=(
  "Corpo Plaza Apartment"
  "Glen Apartment"
  "Homeless"
  "Japantown Apartment"
  "Megabuilding H10"
  "Northside Apartment"
)

## Debuffs
debuffs=(
  "Body must be upgraded, but only to level 14"
  "Body needs to be upgraded to level 15 before any other skills can be upgraded"
  "Can only spend attribute/perk points at levels 20/40/(50)60"
  "Can only upgrade/install new cyberware at levels 20/40/(50)60"
  "Cool must be upgraded, but only to level 14"
  "Cool needs to be upgraded to level 15 before any other skills can be upgraded"
  "Inteligence must be upgraded, but only to level 14"
  "Inteligence needs to be upgraded to level 15 before any other skills can be upgraded"
  "No Car Stealing"
  "No Cyberware (Other than OS)"
  "No Spending Points"
  "No Stealth"
  "Reflexes must be upgraded, but only to level 14"
  "Reflexes needs to be upgraded to level 15 before any other skills can be upgraded"
  "Stealth Only"
  "Technical Ability must be upgraded, but only to level 14"
  "Technical Ability needs to be upgraded to level 15 before any other skills can be upgraded"
  "Used Cyberware Capacity cannot exceed half of the available capacity"
)

## Endings
endingall=(
  "Don't Fear the Reaper"
  "Path of Least Resistance"
  "The Devil"
  "The Star"
  "The Sun"
  "The Tower"
)

endingbase=(
  "Don't Fear the Reaper"
  "Path of Least Resistance"
  "The Devil"
  "The Star"
  "The Sun"
)

## Lifepaths
lifepathall=(
  "Corpo"
  "Nomad"
  "Streetkid"
)

## Mods
mods=(
  "All Smasher"
  "DigitalVixen's Mods"
  "Enemies of NC"
  "Enemy Multiplier"
  "Everyone's Out To Get You"
  "Immersive"
  "Mistyfied"
  "Stealthrunning"
)

## OS
systemall=(
  "Arasaka Mk.1-5 [Cyberdeck]"
  "BioDyne Berserk"
  "Biotech Σ Mk.1-4 [Cyberdeck]"
  "Chrome Compressor"
  "Dynalar Sandevistan"
  "Militech Apogee [Sandevistan]"
  "Militech Berserk"
  "Militech Canto Mk.6 [Cyberdeck]"
  "Militech Falcon [Sandevistan]"
  "Militech Paraline Mk.1-5 [Cyberdeck]"
  "Moore Tech Berserk"
  "NetWatch Netdriver Mk.1 [Cyberdeck]"
  "QianT Warp Dancer [Sandevistan]"
  "Raven Microcyber Mk.1-3 [Cyberdeck]"
  "Tetratronic Rippler Mk.1-5 [Cyberdeck]"
  "Zetatech Berserk"
  "Zetatech Sandevistan"
)

systembase=(
  "Arasaka Mk.1-5"
  "BioDyne Berserk"
  "Biotech Σ Mk.1-4"
  "Dynalar Sandevistan"
  "Militech Apogee"
  "Militech Berserk"
  "Militech Falcon"
  "Militech Paraline Mk.1-5"
  "Moore Tech Berserk"
  "NetWatch Netdriver Mk.1"
  "QianT Warp Dancer"
  "Raven Microcyber Mk.1-3"
  "Tetratronic Rippler Mk.1-5"
  "Zetatech Berserk"
  "Zetatech Sandevistan"
)

## Vehicles
vehicleall=(
  "ARCH Nazaré Itsumade"
  "ARCH Nazaré Kobold"
  "ARCH Nazaré Racer"
  "ARCH Nazaré"
  "Archer Hella EC-D i360"
  "Archer Quartz Bandit"
  "Archer Quartz EC-L r275"
  "Archer Quartz EC-T2 r660"
  "Archer Quartz Sidewinder"
  "Archer Quartz Specter"
  "Brennan Apollo 650-S"
  "Brennan Apollo"
  "Chevillon Emperor 620 Ragnar"
  "Chevillon Legatus 450 Aquila"
  "Chevillon Thrax 388 Jefferson"
  "Delamain no. 21"
  "Herrera Outlaw GTS"
  "Herrera Outlaw Weiler"
  "Herrera Riptide Terrier"
  "Jackie's ARCH Heroes"
  "Mahir Supron FS3"
  "Mahir Supron FS3-T"
  "Mahir Supron Trailbruiser"
  "Makigai MaiMai P126"
  "Makigai Tanishi Kuma"
  "Makigai Tanishi T400"
  "Malina-mobile"
  "Militech Hellhound"
  "Mizutani Hozuki Hoseki"
  "Mizutani Hozuki MH2"
  "Mizutani Shion Bonewrecker"
  "Mizutani Shion Coyote"
  "Mizutani Shion MZ1"
  "Mizutani Shion MZ2"
  "Mizutani Shion Samum"
  "Mizutani Shion Targa MZT"
  "Porsche 911 Turbo (930)"
  "Porsche 911 Turbo Cabriolet (930)"
  "Quadra Sport R-7 Charon"
  "Quadra Sport R-7 Chiaroscuro"
  "Quadra Sport R-7 Sterling"
  "Quadra Sport R-7 Vigilante"
  "Quadra Turbo-R 740"
  "Quadra Turbo-R V-Tech"
  "Quadra Type-66 640 TS"
  "Quadra Type-66 680 TS"
  "Quadra Type-66 Avenger"
  "Quadra Type-66 BULITT"
  "Quadra Type-66 Cthulhu"
  "Quadra Type-66 Hoon"
  "Quadra Type-66 Javelina"
  "Quadra Type-66 Jen Rowley"
  "Quadra Type-66 Wingate"
  "Rayfield Aerondight Guinevere"
  "Rayfield Caliburn Mordred"
  "Rayfield Caliburn Murkmobile"
  "Rayfield Caliburn"
  "Scorpion's Apollo"
  "Thorton Colby BARGHEST"
  "Thorton Colby C125"
  "Thorton Colby CST40"
  "Thorton Colby CX410 Butte"
  "Thorton Colby CX410 Gran Butte"
  "Thorton Colby Little Mule"
  "Thorton Colby Vulture"
  "Thorton Galena G240"
  "Thorton Galena GA32t"
  "Thorton Galena Gecko"
  "Thorton Galena Locust"
  "Thorton Galena Rattler"
  "Thorton Mackinaw Beast"
  "Thorton Mackinaw Demiurge"
  "Thorton Mackinaw MTL1"
  "Thorton Mackinaw Saguaro"
  "Thorton Merrimac Warlock"
  "Villefort Alvarado V4F 570 Delegate"
  "Villefort Alvarado V4FH 570 Herman"
  "Villefort Alvarado Vato"
  "Villefort Columbus V340-F Freight"
  "Villefort Cortes V5000 Valor"
  "Villefort Deleon V410-S Coupé"
  "Villefort Deleon Vindicator"
  "Yaiba ARV-Q340 Semimaru"
  "Yaiba ASM-R250 Muramasa"
  "Yaiba Kusanagi Akashita"
  "Yaiba Kusanagi CT-3X"
  "Yaiba Kusanagi Peacekeeper"
)

vehiclebase=(
  "ARCH Nazaré Itsumade"
  "ARCH Nazaré Kobold"
  "ARCH Nazaré Racer"
  "ARCH Nazaré"
  "Archer Hella EC-D i360"
  "Archer Quartz Bandit"
  "Archer Quartz EC-L r275"
  "Archer Quartz EC-T2 r660"
  "Archer Quartz Sidewinder"
  "Archer Quartz Specter"
  "Brennan Apollo"
  "Chevillon Emperor 620 Ragnar"
  "Chevillon Legatus 450 Aquila"
  "Chevillon Thrax 388 Jefferson"
  "Delamain no. 21"
  "Herrera Outlaw GTS"
  "Jackie's ARCH Heroes"
  "Mahir Supron FS3"
  "Makigai MaiMai P126"
  "Mizutani Shion Bonewrecker"
  "Mizutani Shion Coyote"
  "Mizutani Shion MZ1"
  "Mizutani Shion MZ2"
  "Mizutani Shion Targa MZT"
  "Porsche 911 Turbo (930)"
  "Porsche 911 Turbo Cabriolet (930)"
  "Quadra Turbo-R 740"
  "Quadra Turbo-R V-Tech"
  "Quadra Type-66 640 TS"
  "Quadra Type-66 Avenger"
  "Quadra Type-66 BULITT"
  "Quadra Type-66 Cthulhu"
  "Quadra Type-66 Hoon"
  "Quadra Type-66 Javelina"
  "Quadra Type-66 Jen Rowley"
  "Rayfield Aerondight Guinevere"
  "Rayfield Caliburn Mordred"
  "Rayfield Caliburn Murkmobile"
  "Rayfield Caliburn"
  "Scorpion's Apollo"
  "Thorton Colby BARGHEST"
  "Thorton Colby C125"
  "Thorton Colby CST40"
  "Thorton Colby CX410 Butte"
  "Thorton Colby CX410 Gran Butte"
  "Thorton Colby Little Mule"
  "Thorton Colby Vulture"
  "Thorton Galena G240"
  "Thorton Galena GA32t"
  "Thorton Galena Gecko"
  "Thorton Galena Rattler"
  "Thorton Mackinaw Beast"
  "Thorton Mackinaw Demiurge"
  "Thorton Mackinaw MTL1"
  "Thorton Mackinaw Saguaro"
  "Villefort Alvarado V4F 570 Delegate"
  "Villefort Alvarado Vato"
  "Villefort Columbus V340-F Freight"
  "Villefort Cortes V5000 Valor"
  "Yaiba ARV-Q340 Semimaru"
  "Yaiba ASM-R250 Muramasa"
  "Yaiba Kusanagi Akashita"
  "Yaiba Kusanagi CT-3X"
  "Yaiba Kusanagi Peacekeeper"
)

## Weapons
### Primary
primaryall=(
  "Achilles x-MOD2 [Precision Rifle]"
  "Alabai [Shotgun]"
  "Amstaff [Shotgun]"
  "Ashura [Sniper Rifle]"
  "Ba Xing Chong [Shotgun]"
  "Bloody Maria [Shotgun]"
  "Borzaya [Sniper Rifle]"
  "Breakthrough [Sniper Rifle]"
  "Buzzsaw [SMG]"
  "Carmen [Assault Rifle]"
  "Carnage [Shotgun]"
  "Chesapeake [SMG]"
  "Chinook [Assault Rifle]"
  "Crusher [Shotgun]"
  "D5 Copperhead [Assault Rifle]"
  "D5 Sidewinder [Assault Rifle]"
  "DA8 Umbra [Assault Rifle]"
  "DB-2 Satara [Shotgun]"
  "DB-2 Testera [Shotgun]"
  "DB-4 Igla [Shotgun]"
  "DB-4 Palica [Shotgun]"
  "DS1 Pulsar [SMG]"
  "Dezerter [Shotgun]"
  "Divided We Stand [Assault Rifle]"
  "Erebus [SMG]"
  "Fenrir [SMG]"
  "Foxhound [Sniper Rifle]"
  "G-58 Dian [SMG]"
  "Guillotine [SMG]"
  "Guillotine x-MOD2 [SMG]"
  "Guts [Shotgun]"
  "HA-7 Warden [SMG]"
  "HJSH-18 Masamune [Assault Rifle]"
  "Hawk [Assault Rifle]"
  "Hercules 3AX [Assault Rifle]"
  "Hypercritical [Precision Rifle]"
  "Kolac [Precision Rifle]"
  "Kyubi [Assault Rifle]"
  "Kyubi x-MOD2 [Assault Rifle]"
  "L-69 Zhuo [Shotgun]"
  "M-179e Achilles [Precision Rifle]"
  "M2038 Tactician [Shotgun]"
  "M2067 Defender [LMG]"
  "M221 Saratoga [SMG]"
  "M251s Ajax [Assault Rifle]"
  "MA70 HB [LMG]"
  "MA70 HB x-MOD2 [LMG]"
  "Moron Labe [Assault Rifle]"
  "Mox [Shotgun]"
  "Nekomata [Sniper Rifle]"
  "Nowaki [Assault Rifle]"
  "O'Five [Sniper Rifle]"
  "Order [Shotgun]"
  "Osprey [Sniper Rifle]"
  "Overwatch [Sniper Rifle]"
  "Pit Bull [Assault Rifle]"
  "Pizdets [SMG]"
  "Pozhar x-MOD2 [Shotgun]"
  "Prejudice [Assault Rifle]"
  "Problem Solver [SMG]"
  "Prototype: Shingen Mark V [SMG]"
  "Psalm 11:6 [Assault Rifle]"
  "Raiju [SMG]"
  "Rasetsu [Sniper Rifle]"
  "SOR-22 [Precision Rifle]"
  "SPT32 Grad [Sniper Rifle]"
  "Senkoh LX [SMG]"
  "Shigure [SMG]"
  "Sovereign [Shotgun]"
  "Sparky [Sniper Rifle]"
  "TKI-20 Shingen [SMG]"
  "The Headsman [Shotgun]"
  "Umbra x-MOD2 [Assault Rifle]"
  "VST-37 Pozhar [Shotgun]"
  "Widow Maker [Precision Rifle]"
  "Wild Dog [LMG]"
  "Yasha [Sniper Rifle]"
  "Yinglong [SMG]"
)

primarybase=(
  "Ashura [Sniper Rifle]"
  "Ba Xing Chong [Shotgun]"
  "Bloody Maria [Shotgun]"
  "Breakthrough [Sniper Rifle]"
  "Buzzsaw [SMG]"
  "Carnage [Shotgun]"
  "Crusher [Shotgun]"
  "D5 Copperhead [Assault Rifle]"
  "D5 Sidewinder [Assault Rifle]"
  "DA8 Umbra [Assault Rifle]"
  "DB-2 Satara [Shotgun]"
  "DB-2 Testera [Shotgun]"
  "DB-4 Igla [Shotgun]"
  "DB-4 Palica [Shotgun]"
  "DS1 Pulsar [SMG]"
  "Divided We Stand [Assault Rifle]"
  "Fenrir [SMG]"
  "G-58 Dian [SMG]"
  "Guillotine [SMG]"
  "Guts [Shotgun]"
  "HJSH-18 Masamune [Assault Rifle]"
  "Hypercritical [Precision Rifle]"
  "Kolac [Precision Rifle]"
  "Kyubi [Assault Rifle]"
  "L-69 Zhuo [Shotgun]"
  "M-179e Achilles [Precision Rifle]"
  "M2038 Tactician [Shotgun]"
  "M2067 Defender [LMG]"
  "M221 Saratoga [SMG]"
  "M251s Ajax [Assault Rifle]"
  "MA70 HB [LMG]"
  "Moron Labe [Assault Rifle]"
  "Mox [Shotgun]"
  "Nekomata [Sniper Rifle]"
  "Nowaki [Assault Rifle]"
  "O'Five [Sniper Rifle]"
  "Overwatch [Sniper Rifle]"
  "Prejudice [Assault Rifle]"
  "Problem Solver [SMG]"
  "Prototype: Shingen Mark V [SMG]"
  "Psalm 11:6 [Assault Rifle]"
  "SOR-22 [Precision Rifle]"
  "SPT32 Grad [Sniper Rifle]"
  "Senkoh LX [SMG]"
  "Shigure [SMG]"
  "Sovereign [Shotgun]"
  "TKI-20 Shingen [SMG]"
  "The Headsman [Shotgun]"
  "VST-37 Pozhar [Shotgun]"
  "Widow Maker [Precision Rifle]"
  "Yinglong [SMG]"
)

### Sidearms
sidearmall=(
  "A-22B Chao [Pistol]"
  "Ambition [Pistol]"
  "Amnesty [Revolver]"
  "Apparition [Pistol]"
  "Archangel [Revolver]"
  "Bald Eagle [Revolver]"
  "Catahoula [Pistol]"
  "Chaos [Pistol]"
  "Cheetah [Pistol]"
  "Comrade's Hammer [Revolver]"
  "Coronation [Revolver]"
  "Crash [Revolver]"
  "Crimestopper [Pistol]"
  "DR-12 Quasar [Revolver]"
  "DR-5 Nova [Revolver]"
  "Death and Taxes [Pistol]"
  "Doom Doom [Revolver]"
  "Dying Night [Pistol]"
  "Genjiroh [Pistol]"
  "Gris-Gris [Revolver]"
  "HA-4 Grit [Pistol]"
  "HJKE-11 Yukimura [Pistol]"
  "Her Majesty [Pistol]"
  "JKE-X2 Kenshin [Pistol]"
  "Kappa [Pistol]"
  "Kappa x-MOD2 [Pistol]"
  "Kongou [Pistol]"
  "La Chingona Dorada [Pistol]"
  "Laika [Revolver]"
  "Lexington x-MOD2 [Pistol]"
  "Liberty [Pistol]"
  "Lizzie [Pistol]"
  "M-10AF Lexington [Pistol]"
  "M-76e Omaha [Pistol]"
  "Malorian 3516 [Pistol]"
  "Mancinella [Revolver]"
  "Metel [Revolver]"
  "Nue [Pistol]"
  "Ogou [Pistol]"
  "Ol' Reliable [Revolver]"
  "Overture [Revolver]"
  "Pariah [Pistol]"
  "Plan B [Pistol]"
  "Pride [Pistol]"
  "RT-46 Burya [Revolver]"
  "Riskit [Pistol]"
  "Rook [Pistol]"
  "Rosco [Revolver]"
  "Scorch [Pistol]"
  "Seraph [Pistol]"
  "Skippy [Pistol]"
  "Slaught-O-Matic [Pistol]"
  "Taigan [Revolver]"
  "Tamayura [Pistol]"
  "Ticon [Pistol]"
  "Unity [Pistol]"
)

sidearmbase=(
  "A-22B Chao [Pistol]"
  "Amnesty [Revolver]"
  "Apparition [Pistol]"
  "Archangel [Revolver]"
  "Chaos [Pistol]"
  "Comrade's Hammer [Revolver]"
  "Coronation [Revolver]"
  "Crash [Revolver]"
  "DR-12 Quasar [Revolver]"
  "DR-5 Nova [Revolver]"
  "Death and Taxes [Pistol]"
  "Doom Doom [Revolver]"
  "Dying Night [Pistol]"
  "Genjiroh [Pistol]"
  "HJKE-11 Yukimura [Pistol]"
  "JKE-X2 Kenshin [Pistol]"
  "Kappa [Pistol]"
  "Kongou [Pistol]"
  "La Chingona Dorada [Pistol]"
  "Lexington x-MOD2 [Pistol]"
  "Liberty [Pistol]"
  "Lizzie [Pistol]"
  "M-10AF Lexington [Pistol]"
  "M-76e Omaha [Pistol]"
  "Malorian 3516 [Pistol]"
  "Nue [Pistol]"
  "Overture [Revolver]"
  "Plan B [Pistol]"
  "Pride [Pistol]"
  "RT-46 Burya [Revolver]"
  "Seraph [Pistol]"
  "Skippy [Pistol]"
  "Slaught-O-Matic [Pistol]"
  "Tamayura [Pistol]"
  "Unity [Pistol]"
)

### Melee
meleeall=(
  "Agaou [Throwable]"
  "BFC 9000 [Blunt]"
  "Baby Boomer [Blunt]"
  "Baseball Bat [Blunt]"
  "Baseball Bat x-MOD2 [Blunt]"
  "Black Unicorn [Blade]"
  "Blue Fang [Throwable]"
  "Boar Carver [Throwable]"
  "Butcher's Cleaver [Blade]"
  "Byakko [Blade]"
  "Caretaker's Spade [Blunt]"
  "Chef's Knife [Throwable]"
  "Claw [Throwable]"
  "Claw x-MOD2 [Throwable]"
  "Cocktail Stick [Blade]"
  "Cottonmouth [Blunt]"
  "Crowbar (Iconic) [Blunt]"
  "Crowbar [Blunt]"
  "Cut-o-Matic [Blade]"
  "Cut-o-Matic x-MOD2 [Blade]"
  "Electric Baton [Blunt]"
  "Errata [Blade]"
  "Fang [Throwable]"
  "Gold-plated baseball bat [Blunt]"
  "Gwynbleidd [Blade]"
  "Hammer [Blunt]"
  "Headhunter [Throwable]"
  "Jinchu-maru [Blade]"
  "Kaiken [Throwable]"
  "Kanabo [Blunt]"
  "Katana [Blade]"
  "Knife [Throwable]"
  "Kukri [Blade]"
  "Machete [Blade]"
  "Murphy's Law [Blunt]"
  "Nehan [Throwable]"
  "Neurotoxin Knife [Throwable]"
  "Punknife [Throwable]"
  "Razor [Blade]"
  "Sasquatch's Hammer [Blunt]"
  "Satori [Blade]"
  "Scalpel [Blade]"
  "Sihil [Blade]"
  "Sir John Phallustiff [Blunt]"
  "Steel Pipe [Blunt]"
  "Stinger [Throwable]"
  "Tinker Bell [Blunt]"
  "Tire Iron [Blunt]"
  "Tomahawk [Throwable]"
  "Tsumetogi [Blade]"
  "Volkodav [Blade]"
)

meleebase=(
  "BFC 9000 [Blunt]"
  "Baseball Bat [Blunt]"
  "Black Unicorn [Blade]"
  "Blue Fang [Throwable]"
  "Boar Carver [Throwable]"
  "Butcher's Cleaver [Blade]"
  "Byakko [Blade]"
  "Caretaker's Spade [Blunt]"
  "Chef's Knife [Throwable]"
  "Claw [Throwable]"
  "Cocktail Stick [Blade]"
  "Cottonmouth [Blunt]"
  "Crowbar [Blunt]"
  "Cut-o-Matic [Blade]"
  "Electric Baton [Blunt]"
  "Errata [Blade]"
  "Gold-plated baseball bat [Blunt]"
  "Hammer [Blunt]"
  "Headhunter [Throwable]"
  "Jinchu-maru [Blade]"
  "Kaiken [Throwable]"
  "Kanabo [Blunt]"
  "Katana [Blade]"
  "Knife [Throwable]"
  "Kukri [Blade]"
  "Machete [Blade]"
  "Nehan [Throwable]"
  "Neurotoxin Knife [Throwable]"
  "Punknife [Throwable]"
  "Razor [Blade]"
  "Sasquatch's Hammer [Blunt]"
  "Satori [Blade]"
  "Scalpel [Blade]"
  "Sihil [Blade]"
  "Sir John Phallustiff [Blunt]"
  "Steel Pipe [Blunt]"
  "Stinger [Throwable]"
  "Tinker Bell [Blunt]"
  "Tire Iron [Blunt]"
  "Tomahawk [Throwable]"
  "Tsumetogi [Blade]"
)

# Randomizer
apartment-all () {
	select_random() {
			printf "%s\0" "$@" | shuf -z -n1 | tr -d '\0'
	}
	selectedapartmentall=$(select_random "${apartmentall[@]}")
	echo -e "${GREEN}Apartment:${NC} $selectedapartmentall"
}

apartment-base () {
	select_random() {
			printf "%s\0" "$@" | shuf -z -n1 | tr -d '\0'
	}
	selectedapartmentbase=$(select_random "${apartmentbase[@]}")
	echo -e "${GREEN}Apartment:${NC} $selectedapartmentbase"
}

ending-all () {
	select_random() {
			printf "%s\0" "$@" | shuf -z -n1 | tr -d '\0'
	}
	selectedendingall=$(select_random "${endingall[@]}")
	echo -e "${GREEN}Ending:${NC} $selectedendingall"
}

ending-base () {
	select_random() {
			printf "%s\0" "$@" | shuf -z -n1 | tr -d '\0'
	}
	selectedendingbase=$(select_random "${endingbase[@]}")
	echo -e "${GREEN}Ending:${NC} $selectedendingbase"
}

lifepath-all() {
	select_random() {
			printf "%s\0" "$@" | shuf -z -n1 | tr -d '\0'
	}
	selectedlifepathall=$(select_random "${lifepathall[@]}")
	echo -e "${GREEN}Lifepath:${NC} $selectedlifepathall"
}

system-all () {
	select_random() {
			printf "%s\0" "$@" | shuf -z -n1 | tr -d '\0'
	}
	selectedsystemall=$(select_random "${systemall[@]}")
	echo -e "${GREEN}OS:${NC} $selectedsystemall"
}

system-base () {
	select_random() {
			printf "%s\0" "$@" | shuf -z -n1 | tr -d '\0'
	}
	selectedsystembase=$(select_random "${systembase[@]}")
	echo -e "${GREEN}OS:${NC} $selectedsystembase"
}

vehicle-all () {
	select_random() {
			printf "%s\0" "$@" | shuf -z -n1 | tr -d '\0'
	}
	selectedvehicleall=$(select_random "${vehicleall[@]}")
	echo -e "${GREEN}Vehicle:${NC} $selectedvehicleall"
}

vehicle-base () {
	select_random() {
			printf "%s\0" "$@" | shuf -z -n1 | tr -d '\0'
	}
	selectedvehiclebase=$(select_random "${vehiclebase[@]}")
	echo -e "${GREEN}Vehicle:${NC} $selectedvehiclebase"
}

debuffs () {
	select_random() {
			printf "%s\0" "$@" | shuf -z -n1 | tr -d '\0'
	}
	selecteddebuffs=$(select_random "${debuffs[@]}")
	echo -e "${GREEN}Debuff:${NC} $selecteddebuffs"
}

mods () {
	select_random() {
			printf "%s\0" "$@" | shuf -z -n1 | tr -d '\0'
	}
	selectedmods=$(select_random "${mods[@]}")
	echo -e "${GREEN}Mod:${NC} $selectedmods"
}

primary-all () {
	select_random() {
			printf "%s\0" "$@" | shuf -z -n1 | tr -d '\0'
	}
	selectedprimaryall=$(select_random "${primaryall[@]}")
	echo -e "${GREEN}Primary Weapon:${NC} $selectedprimaryall"
}

sidearm-all () {
	select_random() {
			printf "%s\0" "$@" | shuf -z -n1 | tr -d '\0'
	}
	selectedsidearmall=$(select_random "${sidearmall[@]}")
	echo -e "${GREEN}Sidearm:${NC} $selectedsidearmall"
}

melee-all () {
	select_random() {
			printf "%s\0" "$@" | shuf -z -n1 | tr -d '\0'
	}
	selectedmeleeall=$(select_random "${meleeall[@]}")
	echo -e "${GREEN}Melee Weapon:${NC} $selectedmeleeall"
}

primary-base () {
	select_random() {
			printf "%s\0" "$@" | shuf -z -n1 | tr -d '\0'
	}
	selectedprimarybase=$(select_random "${primarybase[@]}")
	echo -e "${GREEN}Primary Weapon:${NC} $selectedprimarybase"
}

sidearm-base () {
	select_random() {
			printf "%s\0" "$@" | shuf -z -n1 | tr -d '\0'
	}
	selectedsidearmbase=$(select_random "${sidearmbase[@]}")
	echo -e "${GREEN}Sidearm:${NC} $selectedsidearmbase"
}

melee-base () {
	select_random() {
			printf "%s\0" "$@" | shuf -z -n1 | tr -d '\0'
	}
	selectedmeleebase=$(select_random "${meleebase[@]}")
	echo -e "${GREEN}Melee Weapon:${NC} $selectedmeleebase"
}


# Types
base_vanilla () {
  echo -e "${BLUE}
You've rolled:
${NC}"
  echo -e "${PINK}Gameplay:${NC}"
  lifepath-all
  apartment-base
  vehicle-base
  ending-base
  debuffs
  echo -e "${PINK}Loadout:${NC}"
  system-base
  primary-base
  sidearm-base
  melee-base

  echo -e "
${BLUE}Good Luck!${NC}
"
}

base_modded () {
  echo -e "${BLUE}
You've rolled:
${NC}"
  echo -e "${PINK}Gameplay:${NC}"
  lifepath-all
  apartment-base
  vehicle-base
  ending-base
  debuffs
  mods
  echo -e "${PINK}Loadout:${NC}"
  system-base
  primary-base
  sidearm-base
  melee-base

  echo -e "
${BLUE}Good Luck!${NC}
"
}

pl_vanilla () {
  echo -e "${BLUE}
You've rolled:
${NC}"
  echo -e "${PINK}Gameplay:${NC}"
  lifepath-all
  apartment-all
  vehicle-all
  ending-all
  debuffs
  echo -e "${PINK}Loadout:${NC}"
  system-all
  primary-all
  sidearm-all
  melee-all

  echo -e "
${BLUE}Good Luck!${NC}
"
}

pl_modded () {
  echo -e "${BLUE}
You've rolled:
${NC}"
  echo -e "${PINK}Gameplay:${NC}"
  lifepath-all
  apartment-all
  vehicle-all
  ending-all
  debuffs
  mods
  echo -e "${PINK}Loadout:${NC}"
  system-all
  primary-all
  sidearm-all
  melee-all

  echo -e "
${BLUE}Good Luck!${NC}
"
}


# Output
echo -e "${RED}
   ________  ______  __________  ____  __  ___   ____ __    ___   ____  __________
  / ____/\ \/ / __ )/ ____/ __ \/ __ \/ / / / | / / //_/   |__ \ / __ \/__  /__  /
 / /      \  / __  / __/ / /_/ / /_/ / / / /  |/ / ,<      __/ // / / /  / /  / / 
/ /___    / / /_/ / /___/ _, _/ ____/ /_/ / /|  / /| |    / __// /_/ /  / /  / /  
\____/__ /_/_____/_____/_/_|_/_/_  _\____/_/_|_/_/_|_|___/____/\____/  /_/  /_/   
   / __ \/   |  / | / / __ \/ __ \/  |/  /  _/__  /  / ____/ __ \                 
  / /_/ / /| | /  |/ / / / / / / / /|_/ // /   / /  / __/ / /_/ /                 
 / _, _/ ___ |/ /|  / /_/ / /_/ / /  / // /   / /__/ /___/ _, _/                  
/_/ |_/_/  |_/_/ |_/_____/\____/_/  /_/___/  /____/_____/_/ |_|                   
${NC}
"

while true; do
  options=("Vanilla Base Game" "Modded Base Game" "Vanilla with Phantom Liberty" "Modded with Phantom Liberty" "Quit")

  echo -e "${BLUE}Select an option:${NC} "
  select opt in "${options[@]}"; do
    case $REPLY in
      1) base_vanilla; exit 1 ;;
      2) base_modded; exit 1 ;;
      3) pl_vanilla; exit 1 ;;
      4) pl_modded; exit 1 ;;
      5) exit 1 ;;
      *) echo "Invalid option $REPLY" >&2
    esac
  done
done
