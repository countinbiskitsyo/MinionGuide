newBuild()
B=build
local function item(raw) local it=new("Item"):Item(raw) if not it.base then print("NOBASE",raw:sub(1,60)) end it:NormaliseQuality() it:BuildModList() B.itemsTab:AddItem(it,true) return it end
GEAR=GEAR or {
 ["Weapon 1"]="Rarity: Rare\nT Sceptre\nHallowed Sceptre\nQuality: 20\nItem Level: 80\n+40 to Spirit\n+2 to Level of all Minion Skills",
 ["Body Armour"]="Rarity: Rare\nT Robe\nVile Robe\nQuality: 20\nItem Level: 80\n+150 to maximum Energy Shield\n+100 to maximum Life\n80% increased Energy Shield",
 ["Amulet"]="Rarity: Rare\nT Amulet\nSolar Amulet\nItem Level: 80\n+40 to Spirit\n+80 to maximum Life",
 ["Belt"]="Rarity: Rare\nT Belt\nPlate Belt\nItem Level: 80\nHas 3 Charm Slots\n+80 to maximum Life",
}
for slot,raw in pairs(GEAR) do local it=item(raw) B.itemsTab.slots[slot]:SetSelItemId(it.id) end
B.itemsTab:PopulateSlots() B.buildFlag=true
B.configTab.input.customMods=CUSTOM or "+40% to all Elemental Resistances\n+20% to Chaos Resistance" B.configTab.input["questAct 2Valley of the TitansMedallion"]="30% increased Charm Charges Gained\n\t+1 Charm Slot" B.configTab:BuildModList()
B.characterLevel=LEVEL or 95 B.characterLevelAutoMode=false
function calc() B.buildFlag=true for i=1,2 do runCallback("OnFrame") end return B.calcsTab.mainOutput end
function setClass(cls,asc,names)
 local cid,c for id,cc in pairs(B.spec.tree.classes) do if cc.name==cls then cid,c=id,cc end end
 B.spec:SelectClass(cid) for aid,a in pairs(c.classes) do if a.name==asc then B.spec:SelectAscendClass(aid) end end
 for _,nm in ipairs(names) do for id,n in pairs(B.spec.nodes) do if n.dn==nm and n.ascendancyName==asc and not n.alloc then B.spec:AllocNode(n,n.path) end end end
 B.spec:BuildAllDependsAndPaths()
end
function paste(t) B.skillsTab:PasteSocketGroup(t) return B.skillsTab.socketGroupList[#B.skillsTab.socketGroupList],#B.skillsTab.socketGroupList end
function spectreGroup(label,id,k,sups,count)
 if not isValueInArray(B.spectreList,id) then table.insert(B.spectreList,id) end
 local g,i=paste("Label: "..label.."\nSkeletal Warrior 20/0 1")
 local gl={{nameSpec="Summon Spectre",level=20,quality=0,enabled=true,count=count or 1,enableGlobal1=true,enableGlobal2=true,skillMinion=id,skillMinionCalcs=id,skillMinionSkill=k,skillMinionSkillCalcs=k}}
 for _,s in ipairs(sups or {}) do gl[#gl+1]={nameSpec=s,level=1,quality=0,enabled=true,count=1,enableGlobal1=true,enableGlobal2=true} end
 g.gemList=gl B.skillsTab:ProcessSocketGroup(g) return g,i
end
function groupStats(g)
 local sp=0 for _,a in ipairs(B.calcsTab.mainEnv.player.activeSkillList) do if a.socketGroup==g then sp=math.max(sp,a.skillData.SpiritReservedBase or 0) end end
 return sp
end
EXC=EXC or "Metadata/Monsters/TwilightOrder/TwilightOrderExcavators/Orb/ExcavatorOrb"
EXCSUP=EXCSUP or {"Muster","Feeding Frenzy II","Concentrated Area","Controlled Destruction","Chaos Attunement"}
