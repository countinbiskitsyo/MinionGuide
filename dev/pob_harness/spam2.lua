dofile("/home/claude/work/final.lua")
local T,Ti=paste("Label: T\nFireball 20/0 1")
for _,c in ipairs({{"Ember Fusillade",5},{"Ember Fusillade",11},{"Ember Fusillade",20},{"Tornado",11},{"Tornado",16},{"Tornado",20},{"Firestorm",11},{"Fireball",3},{"Fireball",11},{"Living Bomb",3},{"Living Bomb",11},{"Flame Wall",1},{"Flame Wall",11}}) do
 for _,sup in ipairs({false,true}) do
 local gl={{nameSpec=c[1],level=c[2],quality=0,enabled=true,count=1,enableGlobal1=true,enableGlobal2=true}}
 if sup then gl[2]={nameSpec="Arcane Surge",level=1,quality=0,enabled=true,count=1,enableGlobal1=true,enableGlobal2=true} end
 T.gemList=gl B.skillsTab:ProcessSocketGroup(T) B.mainSocketGroup=Ti
 local ok,err=pcall(function() calc() end) local o=B.calcsTab.mainOutput
 if ok then print(string.format("SPAM %-16s L%-2d AS=%s | cost=%.1f mana/s=%.1f casts/s=%.2f radius=%s | regen=%.1f",c[1],c[2],tostring(sup),o.ManaCost or 0,o.ManaPerSecondCost or 0,o.Speed or 0,tostring(o.AreaOfEffectRadiusMetres),o.ManaRegenRecovery or 0)) else print("SPAM ERR",c[1],err) end
end end
