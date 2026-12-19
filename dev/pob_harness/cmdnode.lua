dofile("/home/claude/work/final.lua")
local s=B.spec
for id,n in pairs(s.nodes) do
 local txt=table.concat(n.sd or {}," | ")
 if txt:match("Command Skill") or txt:match("Command Skills") then print("NODE",id,n.dn,n.type,n.alloc,n.pathDist,txt) end
end
