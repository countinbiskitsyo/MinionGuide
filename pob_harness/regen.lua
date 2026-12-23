dofile("/home/claude/work/final.lua")
local ORIG=B.configTab.input.customMods or ""
local function m(t) B.configTab.input.customMods=ORIG.."\n"..t B.configTab:BuildModList() B.buildFlag=true local o=calc() return o.ManaRegenRecovery,o.Mana,o.TotalEHP end
for _,t in ipairs({"","70% increased Mana Regeneration Rate","140% increased Mana Regeneration Rate","210% increased Mana Regeneration Rate","+200 to maximum Mana\n70% increased Mana Regeneration Rate"}) do local r,mm,e=m(t) print(string.format("R %-60s regen=%.1f mana=%.0f ehp=%.0f",(t:gsub("\n"," + ")),r,mm,e)) end
local g=paste("Label: CL\nClarity 20/0 1") local o=calc() print("CLARITY regen",o.ManaRegenRecovery,"spirit",groupStats(g))
