local sk=data.skills.GasShotSkeletonSniperMinion
local S1=sk.statSets[1] local M0=sk.levels[1].baseMultiplier
local CV="active_skill_base_physical_damage_%_to_convert_to_fire"
function EXPL()
 local g,i=unpack(groups["Skeletal Sniper"]) local gem=g.gemList[1] local keep=B.mainSocketGroup
 sk.levels[1].baseMultiplier=6.3 table.insert(S1.constantStats,{CV,100})
 gem.skillMinionSkill=2 gem.skillMinionSkillCalcs=2 B.mainSocketGroup=i
 local o=calc() local m=o.Minion or {} local hit,cd=m.AverageDamage or 0,m.Cooldown or 4
 sk.levels[1].baseMultiplier=M0 for k=#S1.constantStats,1,-1 do if S1.constantStats[k][1]==CV then table.remove(S1.constantStats,k) end end
 gem.skillMinionSkill=1 gem.skillMinionSkillCalcs=1 B.mainSocketGroup=keep calc()
 return hit,cd,hit/cd*(gem.count or 1)
end

function COMBO()
 local s=groups["Skeletal Sniper"][1].gemList[1].count or 1
 local h,cd=EXPL()
 local dh,dcd=0,cd
 if groups["Skeletal Arsonist"] and groups["Skeletal Arsonist"][1].enabled~=false then
  local g,i=unpack(groups["Skeletal Arsonist"]) local gem=g.gemList[1] local keep=B.mainSocketGroup
  gem.skillMinionSkill=2 gem.skillMinionSkillCalcs=2 B.mainSocketGroup=i local oo=calc() dh,dcd=(oo.Minion or {}).AverageDamage or 0,(oo.Minion or {}).Cooldown or 3
  gem.skillMinionSkill=1 gem.skillMinionSkillCalcs=1 B.mainSocketGroup=keep calc()
 else return h,cd,cd,0,0,0,s end
 local cyc=math.max(cd,dcd)
 return h,cd,cyc,math.min(s,6)*h/cyc,dh,dh/cyc,s,dcd
end
