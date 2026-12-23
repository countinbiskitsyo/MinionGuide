ATTRSET={}
local AK=0
ATTRVAL=ATTRVAL or function(id) AK=AK+1 if AK<=(NINT or 25) then return 3 elseif AK<=(NINT or 25)+(NDEX or 3) then return 2 end return 1 end
dofile("/home/claude/work/base.lua")
setClass("Druid","Shaman",{"Sacred Flow","Reactive Growth","Avatar of Evolution","Turning of the Seasons"})
local spec=B.spec
ORDER={}
for l in io.lines(TREELOG or "/home/claude/work/orderA2.log") do local st,pts,id,name=l:match("^(%d+)\t(%d+)\t(%d+)\t([^\t]+)") if id and not (SKIPNODES or {})[name] then ORDER[#ORDER+1]={tonumber(st),tonumber(pts),tonumber(id),name} end end
CHECK={}
for _,o in ipairs(ORDER) do local n=spec.nodes[o[3]] if n and not n.alloc then spec:AllocNode(n,n.path) end
 for id,nn in pairs(spec.allocNodes) do if nn.isAttribute and not ATTRSET[id] then ATTRSET[id]=ATTRVAL and ATTRVAL(id) or 1 spec:SwitchAttributeNode(id,ATTRSET[id]) end end
 spec:BuildAllDependsAndPaths() end
if QUESTN then for id,n in pairs(spec.nodes) do if n.isQuestReward and not n.isMultipleChoice and not n.isMultipleChoiceOption and not n.alloc and n.sd and #n.sd>0 then n.alloc=true spec.allocNodes[id]=n end end spec:BuildAllDependsAndPaths()
 B.configTab.input.customMods=(B.configTab.input.customMods or "").."\n+1 Charm Slot\n30% increased Charm Charges Gained" B.configTab:BuildModList() B.buildFlag=true end
groups={}
local function add(label,txt) local g,i=paste("Label: "..label.."\n"..txt) groups[label]={g,i} return g,i end
local g,i=spectreGroup(SPECLABEL or "Zealous Excavator",EXC,EXCSK or 1,EXCSUP,EXCN or 1) groups["Zealous Excavator"]={g,i}
add("Skeletal Cleric","Skeletal Cleric 20/0 1\nElemental Army 1/0 1\nMinion Mastery 1/0 1")
local sng=add("Skeletal Sniper","Skeletal Sniper 20/0 1\n"..(SNSUP or "Feeding Frenzy II 1/0 1\nMuster 1/0 1\nFire Attunement 1/0 1\nElemental Armament II 1/0 1\nElemental Penetration 1/0 1")) sng.gemList[1].count=SNIPERN or 1 B.skillsTab:ProcessSocketGroup(sng)
local WSUP=paste("Label: WSUP\n"..(WSUPS or "Muster 1/0 1\nFeeding Frenzy II 1/0 1\nHulking Minions 1/0 1\nPure Brutality 1/0 1\nHeavy Swing 1/0 1"))
if (ARSN or 0)>0 then local ag=add("Skeletal Arsonist","Skeletal Arsonist 20/0 1\n"..(ARSUP or "Commandment 1/0 1\nMuster 1/0 1\nFeeding Frenzy II 1/0 1")) ag.gemList[1].count=ARSN B.skillsTab:ProcessSocketGroup(ag) end
add("Ravenous Swarm","Ravenous Swarm 20/0 1\n"..(SWSUP or "Feeding Frenzy II 1/0 1\nConcentrated Area 1/0 1\nHeavy Swing 1/0 1\nHeft 1/0 1\nMinion Mastery 1/0 1"))
add("Raging Spirits","Raging Spirits 20/0 1\n"..(RSSUP or "Feeding Frenzy II 1/0 1\nMuster 1/0 1\nElemental Penetration 1/0 1\nFire Attunement 1/0 1\nElemental Armament II 1/0 1"))
local bg=add("Skeletal Brute","Skeletal Brute 20/0 1\nFeeding Frenzy II 1/0 1\nPure Brutality 1/0 1\nMuster 1/0 1\nHeavy Swing 1/0 1\nHeft 1/0 1") bg.gemList[1].count=BRUTEN or 6 B.skillsTab:ProcessSocketGroup(bg)
add("Flame Wall","Flame Wall 1/0 1")
add("Pain Offering","Pain Offering 20/0 1")
add("Vulnerability","Vulnerability 20/0 1")
calc()
do local L=B.skillsTab.socketGroupList
 for k=#L,1,-1 do if L[k]==WSUP then table.remove(L,k) end end
 for _,g in ipairs(L) do if g.source and g.source:match("Sceptre") then for _,ge in ipairs(WSUP.gemList) do table.insert(g.gemList,ge) end g.label="Skeletal Warrior" B.skillsTab:ProcessSocketGroup(g) groups["Skeletal Warrior"]={g,0} end end
 for _,v in pairs(groups) do for k,g in ipairs(L) do if g==v[1] then v[2]=k end end end
end
for k=1,2 do calc() end
