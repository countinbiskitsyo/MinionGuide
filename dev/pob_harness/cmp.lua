newBuild()
local B=build
local function item(raw) local it=new("Item"):Item(raw) if not it.base then print("NOBASE",raw:sub(1,60)) end it:NormaliseQuality() it:BuildModList() B.itemsTab:AddItem(it,true) return it end
local gear={
 ["Weapon 1"]="Rarity: Rare\nT Sceptre\nHallowed Sceptre\nQuality: 20\nItem Level: 80\n+40 to Spirit\n+2 to Level of all Minion Skills",
 ["Body Armour"]="Rarity: Rare\nT Robe\nVile Robe\nQuality: 20\nItem Level: 80\n+150 to maximum Energy Shield\n+100 to maximum Life\n80% increased Energy Shield",
 ["Amulet"]="Rarity: Rare\nT Amulet\nSolar Amulet\nItem Level: 80\n+40 to Spirit\n+80 to maximum Life",
 ["Belt"]="Rarity: Rare\nT Belt\nPlate Belt\nItem Level: 80\nHas 3 Charm Slots\n+80 to maximum Life",
}
local function equip()
 for slot,raw in pairs(gear) do local it=item(raw) B.itemsTab.slots[slot]:SetSelItemId(it.id) end
 B.itemsTab:PopulateSlots() B.itemsTab:AddUndoState() B.buildFlag=true
end
local function cfg(s) B.configTab.input.customMods=s B.configTab:BuildModList() B.buildFlag=true end
local function calc() for i=1,3 do runCallback("OnFrame") end return B.calcsTab.mainOutput end
local function findClass(name) for id,c in pairs(B.spec.tree.classes) do if c.name==name then return id,c end end end
function run(cls,asc,names)
 local cid,c=findClass(cls) B.spec:SelectClass(cid)
 for aid,a in pairs(c.classes) do if a.name==asc then B.spec:SelectAscendClass(aid) end end
 for _,nm in ipairs(names) do
  local found
  for id,n in pairs(B.spec.nodes) do if (n.dn==nm or n.name==nm) and n.ascendancyName==asc then found=n end end
  if found then if not found.alloc then B.spec:AllocNode(found, found.path) end else print("MISSING",nm) end
 end
 B.spec:BuildAllDependsAndPaths() B.buildFlag=true
 calc() local o=calc()
 local pts=0 for id,n in pairs(B.spec.allocNodes) do if n.ascendancyName then pts=pts+1 end end
 print(string.format("%-28s %-40s ascPts=%2d Spirit=%4d Life=%5d Unres=%5d ES=%5d EHP=%6d",cls.."/"..asc,table.concat(names,"+"):sub(1,40),pts-1,o.Spirit or 0,o.Life or 0,o.LifeUnreserved or 0,o.EnergyShield or 0,o.TotalEHP or 0))
 B.spec:ResetNodes() B.spec:BuildAllDependsAndPaths()
end
B.characterLevel=90 B.characterLevelAutoMode=false
equip()
cfg("+900 to maximum Life\n+40% to all Elemental Resistances\n+20% to Chaos Resistance")
if not NOCASES then dofile("/home/claude/work/cases.lua") end
