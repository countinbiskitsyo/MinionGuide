dofile("/home/claude/work/final.lua") dofile("/home/claude/work/gasexp.lua")
io.stdout:setvbuf("line")
local L=B.skillsTab.socketGroupList
groups["Skeletal Sniper"][1].enabled=false
local function meas(sups)
 local g,i=paste("Label: SNX\nSkeletal Sniper 20/0 3\n"..table.concat(sups,"\n"))
 groups["Skeletal Sniper"]={g,i}
 B.mainSocketGroup=i local o=calc() local basic=(o.Minion or {}).TotalDPS or 0
 local h,cd,e=EXPL()
 local gem=g.gemList[1] gem.skillMinionSkill=2 gem.skillMinionSkillCalcs=2 B.mainSocketGroup=i o=calc() local m=o.Minion or {}
 local pc=(m.PhysicalStoredCombinedAvg or 0)+(m.ChaosStoredCombinedAvg or 0) gem.skillMinionSkill=1 gem.skillMinionSkillCalcs=1
 for k=#L,1,-1 do if L[k]==g then table.remove(L,k) end end
 return basic,h,cd,pc
end
local P={{"Feeding Frenzy II","FF"},{"Muster","MU"},{"Bidding II","BI"},{"Master's Will","BI"},{"Commandment","CO"},{"Fire Penetration II","FP"},{"Elemental Penetration","EP"},{"Fire Attunement","FA"},{"Elemental Armament II","EA"},{"Concentrated Area","CA"},{"Chaos Attunement","CH"},{"Elemental Focus","EF"},{"Fire Mastery","MA"}}
local n=#P local cnt=0
for a=1,n do for b=a+1,n do for c=b+1,n do for d=c+1,n do for e=d+1,n do
 local idx={a,b,c,d,e} local fam={} local ok=true
 for _,x in ipairs(idx) do if fam[P[x][2]] then ok=false end fam[P[x][2]]=true end
 if ok then local s,nm={},{} for _,x in ipairs(idx) do s[#s+1]=P[x][1].." 1/0 1" nm[#nm+1]=P[x][1] end
  local okk,bs,h,cd,pc=pcall(meas,s)
  if okk then cnt=cnt+1 print(string.format("C\t%.0f\t%.0f\t%.0f\t%.3f\t%.0f\t%s",3*bs+3*h/cd,bs,h,cd,pc,table.concat(nm,", "))) end end
end end end end end
print("DONE",cnt)
