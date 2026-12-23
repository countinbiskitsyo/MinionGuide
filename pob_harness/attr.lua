dofile("/home/claude/work/final.lua")
local o=calc() print("ATTR",NINT,NDEX,"Int",o.Int,o.ReqInt,"Str",o.Str,o.ReqStr,"Dex",o.Dex,o.ReqDex,"EHP",math.floor(o.TotalEHP))
local n=0 for id,nd in pairs(B.spec.allocNodes) do if nd.isAttribute then n=n+1 end end print("ATTRNODES",n)
