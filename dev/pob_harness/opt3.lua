dofile("/home/claude/work/final.lua") dofile("/home/claude/work/gasexp.lua")
io.stdout:setvbuf("line")
local L=B.skillsTab.socketGroupList
local LAB={"Zealous Excavator","Skeletal Brute","Ravenous Swarm","Raging Spirits","Skeletal Sniper","Skeletal Warrior","Skeletal Cleric","Skeletal Arsonist"}
local function total()
 calc() local t=0 local sp=0
 for _,lab in ipairs(LAB) do local g,i=unpack(groups[lab]) if g.enabled~=false then sp=sp+groupStats(g)
   B.mainSocketGroup=i local oo=calc() local m=oo.Minion or {} local d=math.max(m.TotalDPS or 0,m.CombinedDPS or 0)
   if lab=="Raging Spirits" then d=d*math.min(oo.ActiveMinionLimit or 10,2*1.0*(oo.Duration or 5)) else d=d*(g.gemList[1].count or 1) end t=t+d end end
 local s=groups["Skeletal Sniper"][1].gemList[1].count local h,cd=EXPL()
 local g,i=unpack(groups["Skeletal Arsonist"]) local gem=g.gemList[1] gem.skillMinionSkill=2 gem.skillMinionSkillCalcs=2 B.mainSocketGroup=i local oo=calc() local dh,dcd=(oo.Minion or {}).AverageDamage or 0,(oo.Minion or {}).Cooldown or 3 gem.skillMinionSkill=1 gem.skillMinionSkillCalcs=1
 local cyc=math.max(cd,dcd)
 local expl=math.min(s*h,6*h)/cyc local dem=dh/cyc
 return t+expl+dem,t,expl,dem,sp,cyc
end
local T0,t0,e0,d0,sp0,c0=total() print(string.format("BASE total=%.0f army=%.0f expl=%.0f dem=%.0f spirit=%d cycle=%.2f",T0,t0,e0,d0,sp0,c0))
-- Arsonist support sets
local function regroup(lab,txt,count)
 local old=groups[lab][1] for k=#L,1,-1 do if L[k]==old then table.remove(L,k) end end
 local g,i=paste("Label: "..lab.."\n"..txt) g.gemList[1].count=count B.skillsTab:ProcessSocketGroup(g) groups[lab]={g,i}
 for _,v in pairs(groups) do for k,gg in ipairs(L) do if gg==v[1] then v[2]=k end end end
end
local ARS={
 {"Commandment","Muster","Feeding Frenzy II"},
 {"Commandment","Muster","Feeding Frenzy II","Fire Penetration II","Bidding II"},
 {"Muster","Feeding Frenzy II","Fire Penetration II","Bidding II","Fire Attunement"},
 {"Muster","Feeding Frenzy II","Fire Penetration II","Master's Will","Fire Attunement"},
 {"Muster","Feeding Frenzy II","Fire Penetration II","Elemental Armament II","Fire Attunement"},
 {"Muster","Feeding Frenzy II","Fire Penetration II","Elemental Penetration","Fire Attunement"},
 {"Commandment","Muster","Feeding Frenzy II","Fire Penetration II","Fire Attunement"},
}
local best,bestT
for _,set in ipairs(ARS) do local txt="Skeletal Arsonist 20/0 1" for _,x in ipairs(set) do txt=txt.."\n"..x.." 1/0 1" end
 regroup("Skeletal Arsonist",txt,1) local T,t,e,d,sp,c=total()
 print(string.format("ARS %-80s total=%.0f army=%.0f expl=%.0f dem=%.0f spirit=%d cycle=%.2f",table.concat(set,", "),T,t,e,d,sp,c))
 if not bestT or T>bestT then bestT=T best=txt end end
regroup("Skeletal Arsonist",best,1)
-- RS: swap each support for Fire Penetration II
local RSB={"Feeding Frenzy II","Muster","Elemental Penetration","Fire Attunement","Elemental Armament II"}
local Tb=total() print("RSBASE",Tb)
for k=1,5 do local set={} for j,x in ipairs(RSB) do set[j]=(j==k) and "Fire Penetration II" or x end
 local txt="Raging Spirits 20/0 1" for _,x in ipairs(set) do txt=txt.."\n"..x.." 1/0 1" end regroup("Raging Spirits",txt,1)
 local T=total() print(string.format("RS swap %-22s -> FirePenII total=%.0f (%+.2f%%)",RSB[k],T,100*(T/Tb-1))) end
local txt="Raging Spirits 20/0 1" for _,x in ipairs(RSB) do txt=txt.."\n"..x.." 1/0 1" end regroup("Raging Spirits",txt,1)
-- curses in Vulnerability slot
local base=total()
local vg=groups["Vulnerability"][1] vg.enabled=false local nov=total() print(string.format("CURSE none total=%.0f vuln=%+.2f%%",nov,100*(base/nov-1)))
for _,c in ipairs({"Elemental Weakness","Flammability","Despair","Enfeeble","Temporal Chains","Conductivity","Hypothermia"}) do
 local g,i=paste("Label: C\n"..c.." 20/0 1") local T=total() print(string.format("CURSE %-20s total=%.0f (%+.2f%% vs none, %+.2f%% vs Vulnerability)",c,T,100*(T/nov-1),100*(T/base-1)))
 for k=#L,1,-1 do if L[k]==g then table.remove(L,k) end end end
vg.enabled=true
print("DONE")
