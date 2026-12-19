dofile("/home/claude/work/final.lua")
local g,i=unpack(groups["Skeletal Arsonist"]) local gem=g.gemList[1]
B.mainSocketGroup=i local o=calc() local m=o.Minion or {}
print("ARS basic",m.TotalDPS,"spirit",groupStats(g),"ehp",m.TotalEHP)
gem.skillMinionSkill=2 gem.skillMinionSkillCalcs=2 o=calc() m=o.Minion or {}
print("DEMISE avg",m.AverageDamage,"cd",m.Cooldown,"name",B.calcsTab.mainEnv.minion.mainSkill.activeEffect.grantedEffect.name)
local w=groups["Skeletal Warrior"] print("WARRIOR count",w[1].gemList[1].count, w[1].gemList[1].nameSpec, #w[1].gemList)
for _,ge in ipairs(w[1].gemList) do print(" W",ge.nameSpec,ge.count) end
B.mainSocketGroup=w[2] o=calc() print("WARR dps",(o.Minion or {}).TotalDPS,"life",(o.Minion or {}).Life)
