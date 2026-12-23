dofile("/home/claude/work/final.lua")
local function tot()
 local t=0 calc() local sp=0
 for i,g in ipairs(B.skillsTab.socketGroupList) do if g.enabled~=false then sp=sp+groupStats(g)
  if g.displaySkillList and g.displaySkillList[1] and g.displaySkillList[1].minion then
   B.mainSocketGroup=i local oo=calc() local m=oo.Minion or {} local d=math.max(m.TotalDPS or 0,m.CombinedDPS or 0)
   if g==groups["Raging Spirits"][1] then d=d*math.min(oo.ActiveMinionLimit or 10,2*1.0*(oo.Duration or 5)) else d=d*(g.gemList[1].count or 1) end
   t=t+d end end end
 local o=B.calcsTab.mainOutput return t,sp,o.Spirit,o.TotalEHP
end
local a,s,S=tot() print(string.format("ALT BASE army=%.0f spirit=%d/%d",a,s,S))
local br=groups["Skeletal Brute"][1] local sw=groups["Ravenous Swarm"][1]
local M={
 {"Skeletal Arsonist","Muster 1/0 1\nFeeding Frenzy II 1/0 1\nElemental Armament II 1/0 1\nElemental Penetration 1/0 1\nRapid Attacks II 1/0 1"},
 {"Skeletal Reaver","Muster 1/0 1\nFeeding Frenzy II 1/0 1\nPure Brutality 1/0 1\nHeavy Swing 1/0 1\nRapid Attacks II 1/0 1"},
 {"Skeletal Storm Mage","Muster 1/0 1\nFeeding Frenzy II 1/0 1\nLightning Attunement 1/0 1\nElemental Penetration 1/0 1\nControlled Destruction 1/0 1"},
 {"Skeletal Frost Mage","Muster 1/0 1\nFeeding Frenzy II 1/0 1\nCold Attunement 1/0 1\nElemental Penetration 1/0 1\nControlled Destruction 1/0 1"},
}
for _,m in ipairs(M) do
 local g,i=paste("Label: X\n"..m[1].." 20/0 1\n"..m[2])
 B.mainSocketGroup=i local oo=calc() local mm=oo.Minion or {} local fd=math.max(mm.TotalDPS or 0,mm.CombinedDPS or 0) local fe=mm.TotalEHP or 0
 br.gemList[1].count=1 B.skillsTab:ProcessSocketGroup(br)
 local a1,s1,S1=tot()
 br.gemList[1].count=2 B.skillsTab:ProcessSocketGroup(br)
 sw.enabled=false local a2,s2,S2=tot() sw.enabled=true
 local fsp=groupStats(g)
 print(string.format("ALT %-20s own dps=%5.0f spirit=%2d (%3.0f/Spirit) EHP=%5.0f | for 1 Brute: %+.1f%% (%d/%d) | for Swarm: %+.1f%% (%d/%d)",m[1],fd,fsp,fd/math.max(fsp,1),fe,100*(a1/a-1),s1,S1,100*(a2/a-1),s2,S2))
 local L=B.skillsTab.socketGroupList for k=#L,1,-1 do if L[k]==g then table.remove(L,k) end end
end
