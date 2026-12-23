dofile("/home/claude/work/final.lua")
local function U(name)
 local u for k,v in pairs(main.uniqueDB.list) do if v.title==name or k==name or k:match("^"..name:gsub("%p","%%%0")..",") then u=v end end
 if not u then print("NOUNIQUE",name) return nil end
 local it=new("Item"):Item(u:BuildRaw()) if it.variantList then it.variant=#it.variantList end
 for _,ml in ipairs(it.explicitModLines or {}) do ml.range=1 end for _,ml in ipairs(it.implicitModLines or {}) do ml.range=1 end
 it:BuildAndParseRaw() it:BuildModList() B.itemsTab:AddItem(it,true) return it
end
local function RAW(raw) local it=new("Item"):Item(raw) it:NormaliseQuality() it:BuildModList() B.itemsTab:AddItem(it,true) return it end
local orig={} for _,s in ipairs({"Weapon 1","Weapon 2","Body Armour","Helmet","Belt","Boots","Amulet","Ring 1"}) do orig[s]=B.itemsTab.slots[s].selItemId end
local spec=groups["Zealous Excavator"][1] local N0=spec.gemList[1].count local BR0=groups["Skeletal Brute"][1].gemList[1].count
local function measure()
 spec.gemList[1].count=N0 B.skillsTab:ProcessSocketGroup(spec)
 local o=calc()
 local tot=0 for _,g in ipairs(B.skillsTab.socketGroupList) do if g.enabled~=false then tot=tot+groupStats(g) end end
 local per=groupStats(spec)/N0 local n=N0+math.floor((o.Spirit-tot)/per) if n<0 then n=0 end
 spec.gemList[1].count=n B.skillsTab:ProcessSocketGroup(spec) o=calc()
 local br=groups["Skeletal Brute"][1] br.gemList[1].count=BR0 B.skillsTab:ProcessSocketGroup(br) o=calc()
 tot=0 for _,g in ipairs(B.skillsTab.socketGroupList) do if g.enabled~=false then tot=tot+groupStats(g) end end
 local bper=groupStats(br)/BR0 local nb=BR0+math.floor((o.Spirit-tot)/bper) if nb<0 then nb=0 end
 br.gemList[1].count=nb B.skillsTab:ProcessSocketGroup(br) o=calc() NB=nb
 local t,fe=0,0
 for i,g in ipairs(B.skillsTab.socketGroupList) do if g.enabled~=false and g.displaySkillList and g.displaySkillList[1] and g.displaySkillList[1].minion then
   B.mainSocketGroup=i local oo=calc() local m=oo.Minion or {} local d=math.max(m.TotalDPS or 0,m.CombinedDPS or 0)
   if g==groups["Raging Spirits"][1] then d=d*math.min(oo.ActiveMinionLimit or 10,2*math.min(2.5,(oo.ManaRegenRecovery or 0)/6)*(oo.Duration or 5)) else d=d*(g.gemList[1].count or 1) end
   if g==spec then fe=m.TotalEHP or 0 end t=t+d end end
 o=B.calcsTab.mainOutput
 local ehp=math.max(o.TotalEHP or 1,1) local mh=math.max(o.SecondMinimalMaximumHitTaken or ehp,1)
 local rec=(o.LifeRegenRecovery or 0)+(o.EnergyShieldRegenRecovery or 0)+0.5*(o.EnergyShieldRecharge or 0)
 local sc=math.log(math.max(t,1))+1.5*math.log(ehp)+0.5*math.log(mh)+0.3*math.log(math.max(rec,1))+1.5*math.log(math.max(fe,1)/(math.max(fe,1)+5000))
 local req=((o.ReqStr or 0)>(o.Str or 0) or (o.ReqInt or 0)>(o.Int or 0) or (o.ReqDex or 0)>(o.Dex or 0)) and " ATTR!" or ""
 return sc,t,ehp,fe,o.Spirit,n,req,o.ManaRegenRecovery or 0
end
local base={measure()}
local function row(lab,b) local r={measure()} print(string.format("UC %-34s score%+.3f army=%7.0f (%+5.1f%%) EHP=%6.0f (%+5.1f%%) boarEHP=%6.0f Spirit=%d boars=%d brutes=%d mreg=%.0f%s",lab,r[1]-base[1],r[2],100*(r[2]/base[2]-1),r[3],100*(r[3]/base[3]-1),r[4],r[5],r[6],NB,r[8],r[7])) end
row("BASE")
local function try(lab,slots)
 for s,v in pairs(slots) do local it if v=="" then B.itemsTab.slots[s]:SetSelItemId(0) else it=(v:sub(1,7)=="Rarity:" and RAW(v) or U(v)) if it then B.itemsTab.slots[s]:SetSelItemId(it.id) end end end
 B.itemsTab:PopulateSlots() B.buildFlag=true
 local ok,e=pcall(row,lab) if not ok then print("UC ERR",lab,e) end
 for s,_ in pairs(slots) do B.itemsTab.slots[s]:SetSelItemId(orig[s] or 0) end B.itemsTab:PopulateSlots() B.buildFlag=true
end
local FOC="Rarity: Rare\nT Focus\nTasalian Focus\nQuality: 20\nItem Level: 80\n+96 to maximum Energy Shield\n100% increased Energy Shield\n60% increased Mana Regeneration Rate"
local SH="Rarity: Rare\nT Shield\nSectarian Crest Shield\nQuality: 20\nItem Level: 80\n+70 to maximum Energy Shield\n100% increased Armour and Energy Shield\n27% increased Block chance"
local SH2=SH.."\n+2% to all Maximum Elemental Resistances"
local VAR={
 {"OFFHAND none",{["Weapon 2"]=""}},
 {"OFFHAND Prism Guardian",{["Weapon 2"]="Prism Guardian"}},
 {"OFFHAND Carrion Call",{["Weapon 2"]="Carrion Call"}},
 {"OFFHAND rare ES focus",{["Weapon 2"]=FOC}},
 {"BODY Silks of Veneration",{["Body Armour"]="Silks of Veneration"}},
 {"BODY Gloamgown",{["Body Armour"]="Gloamgown"}},
 {"BODY Enfolding Dawn",{["Body Armour"]="Enfolding Dawn"}},
 {"BODY Necromantle",{["Body Armour"]="Necromantle"}},
 {"BODY Pariah's Embrace",{["Body Armour"]="Pariah's Embrace"}},
 {"BODY Sacrosanctum",{["Body Armour"]="Sacrosanctum"}},
 {"BOOTS Bones of Ullr",{["Boots"]="Bones of Ullr"}},
 {"HELM Elevore",{["Helmet"]="Elevore"}},
 {"HELM Alpha's Howl",{["Helmet"]="Alpha's Howl"}},
 {"AMULET Ligurium Talisman",{["Amulet"]="Ligurium Talisman"}},
 {"SCEPTRE The Dark Defiler",{["Weapon 1"]="The Dark Defiler"}},
 {"SCEPTRE Font of Power",{["Weapon 1"]="Font of Power"}},
 {"SCEPTRE Sylvan's Effigy",{["Weapon 1"]="Sylvan's Effigy"}},
 {"BELT rare 3-slot",{["Belt"]="Rarity: Rare\nT Belt\nPlate Belt\nItem Level: 80\nHas 3 Charm Slots\n+20 to Strength"}},
}
for _,c in ipairs(VAR) do try(c[1],c[2]) end
