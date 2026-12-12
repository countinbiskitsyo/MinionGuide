NOCASES=true
dofile("/home/claude/work/cmp.lua")
local B=build
local function setup(cls,asc,names)
 local cid,c for id,cc in pairs(B.spec.tree.classes) do if cc.name==cls then cid,c=id,cc end end
 B.spec:SelectClass(cid) for aid,a in pairs(c.classes) do if a.name==asc then B.spec:SelectAscendClass(aid) end end
 for _,nm in ipairs(names) do for id,n in pairs(B.spec.nodes) do if n.dn==nm and n.ascendancyName==asc and not n.alloc then B.spec:AllocNode(n,n.path) end end end
 B.spec:BuildAllDependsAndPaths() B.buildFlag=true
end
setup("Druid","Shaman",{"Sacred Flow"})
B.configTab.input.customMods=B.configTab.input.customMods.."\n+5000 to Spirit" B.configTab:BuildModList()
local army={"Skeletal Brute","Skeletal Sniper","Skeletal Warrior","Skeletal Storm Mage","Raging Spirits"}
TARGETS=TARGETS or {"Skeletal Brute"}
local base={}
for _,a in ipairs(army) do B.skillsTab:PasteSocketGroup("Label: A "..a.."\n"..a.." 20/0 1") end
B.skillsTab:PasteSocketGroup("Label: T\nSkeletal Brute 20/0 1")
local T=B.skillsTab.socketGroupList[#B.skillsTab.socketGroupList]
local Ti=#B.skillsTab.socketGroupList
local function rawcalc() B.buildFlag=true for i=1,2 do runCallback("OnFrame") end local m=B.calcsTab.mainOutput.Minion or {} local dps=math.max(m.CombinedDPS or 0, m.TotalDPS or 0)
 local sp=0 for _,a in ipairs(B.calcsTab.mainEnv.player.activeSkillList) do if a.socketGroup==T then sp=math.max(sp,a.skillData.SpiritReservedBase or 0) end end
 LASTDPS,LASTSP=dps,sp return dps,sp end
local function calc() local d,s=rawcalc() if METRIC=="dps" then return d end return d/math.max(s,1) end
local function setgems(list)
 local gl={} for i,n in ipairs(list) do gl[i]={nameSpec=n,level=(i==1 and 20 or 1),quality=0,enabled=true,count=1,enableGlobal1=true,enableGlobal2=true}
  local sid,k=n:match("^SPECTRE:(.+):(%d+)$")
  if sid then k=tonumber(k) if not isValueInArray(B.spectreList,sid) then table.insert(B.spectreList,sid) end
   gl[i].nameSpec="Summon Spectre" gl[i].skillMinion=sid gl[i].skillMinionCalcs=sid gl[i].skillMinionSkill=k gl[i].skillMinionSkillCalcs=k end
 end
 T.gemList=gl B.skillsTab:ProcessSocketGroup(T) B.mainSocketGroup=Ti
end
local sups={}
for id,g in pairs(data.gems) do local s=g.grantedEffect if s and s.support and (g.Tier or 0)>0 and not (g.tags and g.tags.lineage) then sups[#sups+1]=g end end
for _,tgt in ipairs(TARGETS) do
 -- disable same-kind army group to avoid double kind counting
 for _,sg in ipairs(B.skillsTab.socketGroupList) do if sg~=T then sg.enabled=(sg.label~="A "..tgt) end end
 setgems({tgt}) calc() local d0=calc()
 local act=T.displaySkillList and T.displaySkillList[1]
 local comp={}
 for _,g in ipairs(sups) do if act and calcLib.canGrantedEffectSupportActiveSkill(g.grantedEffect, act) then comp[#comp+1]=g end end
 local chosen,fam={tgt},{} local cur=d0
 print(string.format("== %s bare=%.2f/spirit (DPS %.0f, Spirit %d) compatible=%d",tgt,d0,LASTDPS,LASTSP,#comp)) io.stdout:flush()
 for slot=1,5 do
  local best,bd=nil,cur
  local scores={}
  for _,g in ipairs(comp) do
   if not fam[g.gemFamily or g.name] then
    local l={unpack(chosen)} l[#l+1]=g.name setgems(l) local d=calc()
    scores[#scores+1]={g.name,d}
    if d>bd*1.0005 then best,bd=g,d end
   end
  end
  if slot==1 then table.sort(scores,function(a,b) return a[2]>b[2] end) local s={} for i=1,math.min(12,#scores) do s[#s+1]=string.format("%s %.3f",scores[i][1],scores[i][2]/d0) end print("  solo: "..table.concat(s," | ")) end
  if not best then break end
  chosen[#chosen+1]=best.name fam[best.gemFamily or best.name]=true
  print(string.format("  +%s -> %.0f (x%.3f)",best.name,bd,bd/d0)) io.stdout:flush() cur=bd
 end
 setgems(chosen) local df=calc()
 print(string.format("RESULT %s | %s | perSpirit %.2f | x%.3f | DPS %.0f | Spirit %d",tgt,table.concat(chosen,", ",2),df,df/d0,LASTDPS,LASTSP)) io.stdout:flush()
end
