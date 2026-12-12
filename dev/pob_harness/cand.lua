dofile("/home/claude/work/final.lua")
groups["Vulnerability"][1].enabled=false groups["Detonate Dead"][1].enabled=false
B.configTab.input.customMods=B.configTab.input.customMods.."\n+500 to Spirit" B.configTab:BuildModList()
local LAB={"Skeletal Brute","Raging Spirits","Ravenous Swarm","Zealous Excavator","Skeletal Sniper","Skeletal Warrior"}
local function army()
 local t,parts=0,{}
 for _,lab in ipairs(LAB) do local g,i=unpack(groups[lab]) B.mainSocketGroup=i local o=calc() local m=o.Minion or {} local d=math.max(m.TotalDPS or 0,m.CombinedDPS or 0)
  local mult=g.gemList[1].count or 1
  if lab=="Raging Spirits" then local casts=math.min(2.65,(o.ManaRegenRecovery or 0)/37) mult=math.min(o.ActiveMinionLimit or 10,2*casts*(o.Duration or 5)) end
  parts[lab]=d*mult t=t+d*mult end
 local o=calc() return t,o.TotalEHP,o.SpiritReserved or 0,parts,o
end
local a0,e0,r0,p0,o0=army()
local bruteEach=p0["Skeletal Brute"]/groups["Skeletal Brute"][1].gemList[1].count
print(string.format("BASE army %.0f EHP %.0f reserved %d/%d bruteEach %.0f (%.1f%% of army) manaRegen %.1f",a0,e0,r0,o0.Spirit,bruteEach,bruteEach/a0*100,o0.ManaRegenRecovery))
local C=dofile("/home/claude/work/candlist.lua")
for _,c in ipairs(C) do
 local g,i=paste("Label: X\n"..c[2])
 local a,e,r,parts,o=army()
 local sp=0 for _,a in ipairs(B.calcsTab.mainEnv.player.activeSkillList) do if a.socketGroup==g then sp=sp+(a.skillData.SpiritReservedBase or 0) end end
 local net=(a-sp/41*bruteEach)/a0
 print(string.format("%-34s btn=%-3s spirit=%3d army x%.3f  EHP x%.3f  net(after Brutes lost) x%.3f",c[1],c[3] or "",sp,a/a0,e/e0,net))
 io.stdout:flush()
 table.remove(B.skillsTab.socketGroupList,i) B.skillsTab:ProcessSocketGroup(B.skillsTab.socketGroupList[1])
end
