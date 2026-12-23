dofile("/home/claude/work/final.lua") dofile("/home/claude/work/gasexp.lua")
io.stdout:setvbuf("line")
local L=B.skillsTab.socketGroupList
local G=function(n) return groups[n][1] end
local function setc(n,c) local g=G(n) if c==0 then g.enabled=false else g.enabled=true g.gemList[1].count=c B.skillsTab:ProcessSocketGroup(g) end end
local LAB={"Zealous Excavator","Skeletal Brute","Ravenous Swarm","Raging Spirits","Skeletal Sniper","Skeletal Warrior","Skeletal Cleric","Skeletal Arsonist"}
local function eval()
 calc() local sp=0 local t=0
 for _,lab in ipairs(LAB) do local g,i=unpack(groups[lab]) if g.enabled~=false then sp=sp+groupStats(g)
   B.mainSocketGroup=i local oo=calc() local m=oo.Minion or {} local d=math.max(m.TotalDPS or 0,m.CombinedDPS or 0)
   if lab=="Raging Spirits" then d=d*math.min(oo.ActiveMinionLimit or 10,2*1.0*(oo.Duration or 5)) else d=d*(g.gemList[1].count or 1) end t=t+d end end
 local sn=G("Skeletal Sniper") local s=sn.enabled~=false and sn.gemList[1].count or 0
 local h,cd=0,4 if s>0 then h,cd=EXPL() end
 local ar=G("Skeletal Arsonist").enabled~=false
 local expl=0 local dem=0
 if ar and s>0 then expl=math.min(s*h/cd, 6*h/1.52)
   local g,i=unpack(groups["Skeletal Arsonist"]) local gem=g.gemList[1] gem.skillMinionSkill=2 gem.skillMinionSkillCalcs=2 B.mainSocketGroup=i local oo=calc() dem=((oo.Minion or {}).AverageDamage or 0)/cd gem.skillMinionSkill=1 gem.skillMinionSkillCalcs=1 end
 local sp0,ex0=groups["Zealous Excavator"][2] B.mainSocketGroup=sp0 local o=calc() local fe=(o.Minion or {}).TotalEHP or 1
 local ehp=math.max(o.TotalEHP or 1,1) local mh=math.max(o.SecondMinimalMaximumHitTaken or ehp,1)
 local rec=(o.LifeRegenRecovery or 0)+(o.EnergyShieldRegenRecovery or 0)+0.5*(o.EnergyShieldRecharge or 0)
 local tot=t+expl+dem
 local sc=math.log(math.max(tot,1))+1.5*math.log(ehp)+0.5*math.log(mh)+0.3*math.log(math.max(rec,1))+1.5*math.log(fe/(fe+5000))
 return sc,t,expl,dem,sp,o.Spirit,ehp,h,cd
end
for _,b in ipairs({4,5}) do for _,r in ipairs({0,1,2}) do for s=0,4 do for _,a in ipairs({0,1}) do for _,w in ipairs({0,1}) do
 setc("Zealous Excavator",b) setc("Skeletal Brute",r) setc("Skeletal Sniper",s) setc("Skeletal Arsonist",a) setc("Ravenous Swarm",w)
 local ok,sc,t,ex,dem,sp,S,ehp,h,cd=pcall(eval)
 if ok and sp<=S then print(string.format("MIX\t%.4f\tB%d R%d S%d A%d W%d\tarmy=%.0f\texpl=%.0f\tdemise=%.0f\ttotal=%.0f\tspirit=%d/%d\tehp=%.0f\th=%.0f\tcd=%.2f",sc,b,r,s,a,w,t,ex,dem,t+ex+dem,sp,S,ehp,h,cd)) end
end end end end end
print("DONE")
