dofile("/home/claude/work/final.lua")
for _,lab in ipairs({"Pain Offering","Vulnerability","Flame Wall","Shattering Roar","Intimidate"}) do if groups[lab] then local g,i=unpack(groups[lab]) B.mainSocketGroup=i local o=calc()
 print("D",lab,"dur",o.Duration,"cost",o.ManaCost,"cd",o.Cooldown, "reserv", o.ManaReserved) end end
local o=calc() print("MANA",o.Mana,o.ManaRegenRecovery,"ES",o.EnergyShield)
