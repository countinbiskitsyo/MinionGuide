local W="Rarity: Rare\nT Sceptre\nHallowed Sceptre\nQuality: 20\nItem Level: 80\nImplicits: 1\nGrants Skill: Level 20 Skeletal Warrior Minion\n+40 to Spirit\n+2 to Level of all Minion Skills"
local J={["Amulet"]="Rarity: Rare\nT Amulet\nSolar Amulet\nItem Level: 80\n+40 to Spirit\n40% increased Mana Regeneration Rate",
 ["Belt"]="Rarity: Rare\nT Belt\nPlate Belt\nItem Level: 80\nHas 3 Charm Slots\n+20 to Strength",
 ["Ring 1"]="Rarity: Rare\nT Ring\nSapphire Ring\nItem Level: 80\n+25 to Intelligence\n20% increased Mana Regeneration Rate",
 ["Ring 2"]="Rarity: Rare\nT Ring\nSapphire Ring\nItem Level: 80\n+25 to Intelligence\n20% increased Mana Regeneration Rate"}
local function A(b,h,g,f) local t={["Weapon 1"]=W,["Body Armour"]=b,["Helmet"]=h,["Gloves"]=g,["Boots"]=f} for k,v in pairs(J) do t[k]=v end return t end
local function it(base,lines) return "Rarity: Rare\nT Item\n"..base.."\nQuality: 20\nItem Level: 80\n"..lines end
GEARS={
 ES=A(it("Vile Robe","+150 to maximum Energy Shield\n80% increased Energy Shield"),it("Ancestral Tiara","+60 to maximum Energy Shield\n80% increased Energy Shield"),it("Sirenscale Gloves","+45 to maximum Energy Shield\n80% increased Energy Shield"),it("Sekhema Sandals","+45 to maximum Energy Shield\n80% increased Energy Shield\n30% increased Movement Speed")),
 LIFE=A(it("Abyssal Cuirass","+200 to maximum Life\n80% increased Armour"),it("Imperial Greathelm","+120 to maximum Life\n80% increased Armour"),it("Massive Mitts","+100 to maximum Life\n80% increased Armour"),it("Tasalian Greaves","+100 to maximum Life\n80% increased Armour\n30% increased Movement Speed")),
 HYB=A(it("Zenith Vestments","+150 to maximum Life\n80% increased Armour and Energy Shield"),it("Cryptic Crown","+100 to maximum Life\n80% increased Armour and Energy Shield"),it("Adherent Cuffs","+80 to maximum Life\n80% increased Armour and Energy Shield"),it("Cryptic Leggings","+80 to maximum Life\n80% increased Armour and Energy Shield\n30% increased Movement Speed")),
 ESL=A(it("Vile Robe","+150 to maximum Energy Shield\n+150 to maximum Life"),it("Ancestral Tiara","+60 to maximum Energy Shield\n+100 to maximum Life"),it("Sirenscale Gloves","+45 to maximum Energy Shield\n+80 to maximum Life"),it("Sekhema Sandals","+45 to maximum Energy Shield\n+80 to maximum Life\n30% increased Movement Speed")),
}

GEARS.ES2=A(it("Vile Robe","+96 to maximum Energy Shield\n110% increased Energy Shield"),it("Ancestral Tiara","+96 to maximum Energy Shield\n100% increased Energy Shield"),it("Sirenscale Gloves","+96 to maximum Energy Shield\n100% increased Energy Shield"),it("Sekhema Sandals","+96 to maximum Energy Shield\n100% increased Energy Shield\n35% increased Movement Speed"))
GEARS.ESL2=A(it("Vile Robe","+96 to maximum Energy Shield\n+250 to maximum Life"),it("Ancestral Tiara","+96 to maximum Energy Shield\n+179 to maximum Life"),it("Sirenscale Gloves","+96 to maximum Energy Shield\n+159 to maximum Life"),it("Sekhema Sandals","+96 to maximum Energy Shield\n+159 to maximum Life\n35% increased Movement Speed"))
GEARS.LIFE2=A(it("Abyssal Cuirass","+250 to maximum Life\n110% increased Armour"),it("Imperial Greathelm","+179 to maximum Life\n100% increased Armour"),it("Massive Mitts","+159 to maximum Life\n100% increased Armour"),it("Tasalian Greaves","+159 to maximum Life\n100% increased Armour\n35% increased Movement Speed"))

local BIJ="Rarity: Unique\nBijouborne\nDouble Belt\nImplicits: 2\nHas 3 Charm Slot\n30% increased Charm Charges gained\n+100 to maximum Mana\n10% reduced Charm Effect Duration\n+25 to Dexterity\nHas +2 Charm Slots\n30% increased Charm Charges gained"
GEARS.ES2B={} for k,v in pairs(GEARS.ES2) do GEARS.ES2B[k]=v end GEARS.ES2B["Belt"]=BIJ GEARS.ES2B["Weapon 2"]="Rarity: Rare\nT Shield\nSectarian Crest Shield\nQuality: 20\nItem Level: 80\n+70 to maximum Energy Shield\n100% increased Armour and Energy Shield\n27% increased Block chance"
GEARS.ES2BR={} for k,v in pairs(GEARS.ES2B) do GEARS.ES2BR[k]=v end GEARS.ES2BR["Weapon 1"]=W..""
for _,n in ipairs({"ESL2","LIFE2"}) do local g={} for k,v in pairs(GEARS[n]) do g[k]=v end g["Belt"]=GEARS.ES2B["Belt"] g["Weapon 2"]=GEARS.ES2B["Weapon 2"] GEARS[n.."B"]=g end
GEAR=GEARS[PROFILE or "ES"]
CUSTOM="+150% to all Elemental Resistances\n+150% to Chaos Resistance"
