dofile("/home/claude/work/final.lua") calc()
local s=B.spec
for _,nm in ipairs({"Hidden Hand","Endless Dance","Archon of Undeath","Gravedigger","Restless Dead","Commanding Rage","Necrotic Touch","Lust for Sacrifice","Puppet Master","Insightfulness","Living Death","Holy Protector","Necrotised Flesh","Silent Guardian"}) do
 for id,n in pairs(s.nodes) do if n.dn==nm and not n.ascendancyName then print(string.format("%s | alloc=%s dist=%s | %s",nm,tostring(n.alloc),tostring(n.pathDist),table.concat(n.sd or {}," / "))) end end end
