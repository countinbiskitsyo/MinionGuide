dofile("/home/claude/work/final.lua")
for _,g in pairs(groups) do g[1].enabled=false end
B.configTab.input.customMods=B.configTab.input.customMods.."\n+5000 to Spirit" B.configTab:BuildModList()
B.skillsTab:PasteSocketGroup("Label: T\nSkeletal Brute 20/0 1")
local L=B.skillsTab.socketGroupList local T=L[#L] B.mainSocketGroup=#L
local SUP=SUP or {}
local ids={} for id,s in pairs(data.spectres) do if s.spawnLocation and #s.spawnLocation>0 then ids[#ids+1]=id end end table.sort(ids)
print("spectres with spawn",#ids) io.stdout:flush()
local out=io.open(OUT or "/home/claude/work/spec2.tsv","w")
for n,id in ipairs(ids) do
 if not isValueInArray(B.spectreList,id) then table.insert(B.spectreList,id) end
 local seen={}
 for k=1,8 do
  local gl={{nameSpec="Summon Spectre",level=20,quality=0,enabled=true,count=1,enableGlobal1=true,enableGlobal2=true,skillMinion=id,skillMinionCalcs=id,skillMinionSkill=k,skillMinionSkillCalcs=k}}
  for _,s in ipairs(SUP) do gl[#gl+1]={nameSpec=s,level=1,quality=0,enabled=true,count=1,enableGlobal1=true,enableGlobal2=true} end
  T.gemList=gl B.skillsTab:ProcessSocketGroup(T)
  local ok,err=pcall(function() B.buildFlag=true for i=1,2 do runCallback("OnFrame") end end)
  if not ok then break end
  local act for _,a in ipairs(B.calcsTab.mainEnv.player.activeSkillList) do if a.socketGroup==T then act=a end end
  if not act or not act.minion or not act.minion.mainSkill then break end
  local sk=act.minion.mainSkill.activeEffect.grantedEffect
  if seen[sk.id] then break end seen[sk.id]=true
  local m=B.calcsTab.mainOutput.Minion or {}
  local dps=math.max(m.TotalDPS or 0,m.CombinedDPS or 0)
  local sp=act.skillData.SpiritReservedBase or 0
  local s=data.spectres[id]
  out:write(table.concat({id,s.name,k,sk.id,string.format("%.0f",dps),sp,string.format("%.2f",dps/math.max(sp,1)),s.baseMovementSpeed or "",table.concat(s.spawnLocation,"; ")},"\t").."\n")
 end
 if n%25==0 then print(n) io.stdout:flush() out:flush() end
end
out:close()
