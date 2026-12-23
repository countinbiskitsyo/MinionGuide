dofile("/home/claude/work/final.lua")
local o=calc() print(string.format("ON regen=%.1f mana=%.0f ehp=%.0f maxhit=%.0f",o.ManaRegenRecovery,o.Mana,o.TotalEHP,o.SecondMinimalMaximumHitTaken))
local n=B.spec.nodes[45918] B.spec:DeallocNode(n) B.spec:BuildAllDependsAndPaths() B.buildFlag=true
o=calc() print(string.format("OFF regen=%.1f mana=%.0f ehp=%.0f maxhit=%.0f",o.ManaRegenRecovery,o.Mana,o.TotalEHP,o.SecondMinimalMaximumHitTaken))
