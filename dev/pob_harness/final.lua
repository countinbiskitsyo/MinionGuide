ATTRSET={}
local AK=0
ATTRVAL=ATTRVAL or function(id) AK=AK+1 if AK<=(NINT or 25) then return 3 elseif AK<=(NINT or 25)+3 then return 2 end return 1 end
dofile("/home/claude/work/base.lua")
setClass("Druid","Shaman",{"Sacred Flow","Reactive Growth","Avatar of Evolution","Turning of the Seasons"})
local spec=B.spec
ORDER={}
for l in io.lines(TREELOG or "/home/claude/work/treeF.log") do local st,pts,id,name=l:match("^(%d+)\t(%d+)\t(%d+)\t([^\t]+)") if id and not (SKIPNODES or {})[name] then ORDER[#ORDER+1]={tonumber(st),tonumber(pts),tonumber(id),name} end end
CHECK={}
for _,o in ipairs(ORDER) do local n=spec.nodes[o[3]] if n and not n.alloc then spec:AllocNode(n,n.path) end
 for id,nn in pairs(spec.allocNodes) do if nn.isAttribute and not ATTRSET[id] then ATTRSET[id]=ATTRVAL and ATTRVAL(id) or 1 spec:SwitchAttributeNode(id,ATTRSET[id]) end end
 spec:BuildAllDependsAndPaths() end
groups={}
local function add(label,txt) local g,i=paste("Label: "..label.."\n"..txt) groups[label]={g,i} return g,i end
local g,i=spectreGroup("Zealous Excavator",EXC,1,EXCSUP,EXCN or 1) groups["Zealous Excavator"]={g,i}
add("Skeletal Cleric","Skeletal Cleric 20/0 1\nElemental Army 1/0 1\nMinion Mastery 1/0 1")
add("Skeletal Sniper","Skeletal Sniper 20/0 1\nFeeding Frenzy II 1/0 1\nMuster 1/0 1\nPure Brutality 1/0 1\nHeft 1/0 1\nRapid Attacks II 1/0 1")
add("Skeletal Warrior","Skeletal Warrior 20/0 1\nChaos Attunement 1/0 1\nFeeding Frenzy II 1/0 1\nMuster 1/0 1\nLightning Attunement 1/0 1\nRapid Attacks II 1/0 1")
add("Ravenous Swarm","Ravenous Swarm 20/0 1\nFeeding Frenzy II 1/0 1\nConcentrated Area 1/0 1\nHeavy Swing 1/0 1\nHeft 1/0 1\nRapid Attacks II 1/0 1")
add("Raging Spirits","Raging Spirits 20/0 1\nFeeding Frenzy II 1/0 1\nMuster 1/0 1\nElemental Penetration 1/0 1\nFire Attunement 1/0 1\nElemental Armament II 1/0 1")
local bg=add("Skeletal Brute","Skeletal Brute 20/0 1\nFeeding Frenzy II 1/0 1\nPure Brutality 1/0 1\nMuster 1/0 1\nHeavy Swing 1/0 1\nHeft 1/0 1") bg.gemList[1].count=BRUTEN or 6 B.skillsTab:ProcessSocketGroup(bg)
add("Ember Fusillade","Ember Fusillade 20/0 1")
add("Pain Offering","Pain Offering 20/0 1")
add("Vulnerability","Vulnerability 20/0 1")
add("Detonate Dead","Detonate Dead 20/0 1")
for k=1,2 do calc() end
