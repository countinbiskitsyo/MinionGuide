local L={}
for _,c in ipairs({"Vulnerability","Despair","Elemental Weakness","Enfeeble","Temporal Chains"}) do L[#L+1]={"Blasphemy + "..c,"Blasphemy 20/0 1\n"..c.." 20/0 1","0"} L[#L+1]={c.." (cast)",c.." 20/0 1","1"} end
for _,c in ipairs({"Withering Presence","Spirits of Solerai","Ghost Dance","Barkskin","Time of Need","Grim Feast","Alchemist's Boon","Overwhelming Presence","Mana Remnants","Elemental Conflux","Archmage","Trinity","Siphon Elements","Wind Dancer","Arctic Armour","Iron Ward","Attrition","Sacrifice","Magma Barrier","Combat Frenzy","Charge Regulation"}) do L[#L+1]={c,c.." 20/0 1","0"} end
for _,c in ipairs({"Bone Offering","Soul Offering","Infernal Cry","Intimidate","Fortifying Cry","Seismic Cry","Whispers of the Damned","Sniper's Mark","Bloodhound's Mark","Voltaic Mark","Convalescence"}) do L[#L+1]={c,c.." 20/0 1","1"} end
return L
