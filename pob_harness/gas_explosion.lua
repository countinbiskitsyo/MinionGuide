NOEXPL=false
dofile("/home/claude/work/final.lua")
local sk=data.skills.GasShotSkeletonSniperMinion

local S1=sk.statSets[1]
local orig={mult=sk.levels[1].baseMultiplier}
local function setExpl(on) if NOEXPL then return end
 if on then sk.levels[1].baseMultiplier=6.3
  local found=false for _,c in ipairs(S1.constantStats) do if c[1]=="active_skill_base_physical_damage_%_to_convert_to_fire" then found=true c[2]=100 end end
  if not found then table.insert(S1.constantStats,{"active_skill_base_physical_damage_%_to_convert_to_fire",100}) end
 else sk.levels[1].baseMultiplier=orig.mult for k=#S1.constantStats,1,-1 do if S1.constantStats[k][1]=="active_skill_base_physical_damage_%_to_convert_to_fire" then table.remove(S1.constantStats,k) end end end
end
local L=B.skillsTab.socketGroupList
local old=groups["Skeletal Sniper"][1] local oi=groups["Skeletal Sniper"][2]
B.mainSocketGroup=oi local o=calc() local sn0=(o.Minion or {}).TotalDPS or 0
local ARMY=139198
old.enabled=false
local function sn(sups,q)
 local g,i=paste("Label: SN\nSkeletal Sniper 20/"..(q or 0).." 1\n"..table.concat(sups,"\n"))
 B.mainSocketGroup=i local gem=g.gemList[1]
 gem.skillMinionSkill=1 gem.skillMinionSkillCalcs=1 local oo=calc() local basic=(oo.Minion or {}).TotalDPS or 0
 gem.skillMinionSkill=2 gem.skillMinionSkillCalcs=2 setExpl(true) oo=calc()
 local m=oo.Minion or {} local hit,cd=m.AverageDamage or 0,m.Cooldown or 4 local env=B.calcsTab.mainEnv local ms=env and env.minion and env.minion.mainSkill if DBG then print('DBG',ms and ms.activeEffect.grantedEffect.name,m.AverageDamage,m.TotalDPS,m.CombinedAvg,m.AverageHit) DBG=false end
 setExpl(false)
 for k=#L,1,-1 do if L[k]==g then table.remove(L,k) end end
 return basic,hit,cd
end
local function run(set,lab,q)
 local s={"Feeding Frenzy II 1/0 1","Muster 1/0 1"} for _,x in ipairs(set) do s[#s+1]=x.." 1/0 1" end
 local b,h,cd=sn(s,q)
 print(string.format("GAS %-58s basic=%5.0f expl_hit=%7.0f cd=%.2f explDPS=%6.0f army=%7.0f army+expl=%7.0f",lab or table.concat(set,", "),b,h,cd,h/cd,ARMY-sn0+b,ARMY-sn0+b+h/cd))
end
io.stdout:setvbuf("line")
print("SN0",sn0)
run({"Pure Brutality","Heft","Rapid Attacks II"},"GUIDE")
run({"Pure Brutality","Heft","Rapid Attacks II"},"GUIDE q20",20)
local pool={"Pure Brutality","Heft","Rapid Attacks II","Fire Attunement","Elemental Armament II","Elemental Penetration","Concentrated Area","Heavy Swing","Fire Exposure","Deliberation","Brutality II"}
for i=1,#pool do for j=i+1,#pool do for k=j+1,#pool do run({pool[i],pool[j],pool[k]}) end end end
