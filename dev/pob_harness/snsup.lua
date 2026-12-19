dofile("/home/claude/work/final.lua") dofile("/home/claude/work/gasexp.lua")
io.stdout:setvbuf("line")
local L=B.skillsTab.socketGroupList
local old=groups["Skeletal Sniper"][1] old.enabled=false
local sk=data.skills.GasShotSkeletonSniperMinion
local function meas(sups)
 local g,i=paste("Label: SNX\nSkeletal Sniper 20/0 3\n"..table.concat(sups,"\n"))
 groups["Skeletal Sniper"]={g,i}
 B.mainSocketGroup=i local o=calc() local basic=(o.Minion or {}).TotalDPS or 0
 local h,cd,e=EXPL()
 local gem=g.gemList[1] gem.skillMinionSkill=2 gem.skillMinionSkillCalcs=2 B.mainSocketGroup=i o=calc() local m=o.Minion or {}
 local phys=(m.PhysicalStoredCombinedAvg or 0)+(m.ChaosStoredCombinedAvg or 0) gem.skillMinionSkill=1 gem.skillMinionSkillCalcs=1
 for k=#L,1,-1 do if L[k]==g then table.remove(L,k) end end
 return basic,h,cd,phys
end
local base={"Feeding Frenzy II 1/0 1","Muster 1/0 1"}
local b0,h0,c0,p0=meas(base)
print(string.format("BASE basic=%.0f hit=%.0f cd=%.2f phys=%.0f",b0,h0,c0,p0))
local names={}
for id,gd in pairs(data.gems) do if gd.grantedEffect and gd.grantedEffect.support and not gd.grantedEffect.hidden and not gd.name:match("DNT") then names[#names+1]=gd.name end end
table.sort(names)
for _,n in ipairs(names) do if n~="Feeding Frenzy II" and n~="Muster" then
 local s={base[1],base[2],n.." 1/0 1"} local ok,b,h,c,p=pcall(meas,s)
 if ok and (math.abs(b-b0)>1 or math.abs(h-h0)>1 or math.abs(c-c0)>0.01 or math.abs(p-p0)>1) then
  print(string.format("SUP %-34s basic=%+6.1f%% hit=%+6.1f%% cd=%.2f poisonBase=%+6.1f%%",n,100*(b/b0-1),100*(h/h0-1),c,100*(p/math.max(p0,1)-1))) end end end
print("DONE")
