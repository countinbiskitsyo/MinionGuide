dofile("/home/claude/work/final.lua")
local function tot()
 local t=0 calc() local sp=0
 for i,g in ipairs(B.skillsTab.socketGroupList) do if g.enabled~=false then sp=sp+groupStats(g)
  if g.displaySkillList and g.displaySkillList[1] and g.displaySkillList[1].minion then
   B.mainSocketGroup=i local oo=calc() local m=oo.Minion or {} local d=math.max(m.TotalDPS or 0,m.CombinedDPS or 0)
   if g==groups["Raging Spirits"][1] then d=d*math.min(oo.ActiveMinionLimit or 10,2*1.0*(oo.Duration or 5)) else d=d*(g.gemList[1].count or 1) end
   t=t+d end end end
 local o=B.calcsTab.mainOutput return t,sp,o.Spirit
end
local br=groups["Skeletal Brute"][1] local sn=groups["Skeletal Sniper"][1]
local a,s,S=tot() print("BASE",a,s,S)
br.gemList[1].count=1 B.skillsTab:ProcessSocketGroup(br) sn.gemList[1].count=2 B.skillsTab:ProcessSocketGroup(sn)
local a2,s2,S2=tot() print("1BR2SN",a2,s2,S2)
sn.gemList[1].count=3 B.skillsTab:ProcessSocketGroup(sn) local a3,s3=tot() print("1BR3SN",a3,s3)
