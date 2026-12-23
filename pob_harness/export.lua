dofile("/home/claude/work/final.lua")
B.mainSocketGroup=groups["Skeletal Brute"][2]
local T=B.treeTab
T.specList[1].title="Final - "..B.spec:CountAllocNodes().." points"
local function stepFor(p) local st=0 for _,o in ipairs(ORDER) do if o[2]<=p then st=o[1] end end return st end
local function ptsFor(st) local p=0 for _,o in ipairs(ORDER) do if o[1]<=st then p=o[2] end end return p end
local CPS={}
for ci,lim in ipairs({25,50,75,100}) do local st=stepFor(lim) local asc=({{"Sacred Flow"},{"Sacred Flow","Reactive Growth"},{"Sacred Flow","Reactive Growth","Avatar of Evolution"},{"Sacred Flow","Reactive Growth","Avatar of Evolution","Turning of the Seasons"}})[ci] CPS[ci]={st,st,asc,"Checkpoint "..ci.." - "..ptsFor(st).." points"} end
local CPOUT={}
for ci,cp in ipairs(CPS) do cp[2]=cp[1]
 local sp=new("PassiveSpec"):PassiveSpec(B,latestTreeVersion)
 table.insert(T.specList,ci,sp)
 T:SetActiveSpec(ci)
 setClass("Druid","Shaman",cp[3])
 local s=B.spec local k=0
 for _,o in ipairs(ORDER) do if o[1]<=cp[2] then local n=s.nodes[o[3]] if n and not n.alloc then s:AllocNode(n,n.path) end
  for id,nn in pairs(s.allocNodes) do if nn.isAttribute and not nn._set then k=k+1 nn._set=true s:SwitchAttributeNode(id,k<=(NINT or 25) and 3 or (k<=(NINT or 25)+(NDEX or 3) and 2 or 1)) end end
  s:BuildAllDependsAndPaths() end end
 s.title=cp[4]
 local o=calc()
 CPOUT[#CPOUT+1]=string.format("%s | pts %d | Life %d ES %d Spirit %d EHP %d | Int %d/%d",cp[4],s:CountAllocNodes(),o.Life,o.EnergyShield,o.Spirit,o.TotalEHP,o.Int,o.ReqInt or 0)
end
T:SetActiveSpec(#T.specList)
local o=calc()
CPOUT[#CPOUT+1]=string.format("FINAL | pts %d | Life %d ES %d Spirit %d/%d EHP %d",B.spec:CountAllocNodes(),o.Life,o.EnergyShield,o.SpiritReserved,o.Spirit,o.TotalEHP)
for _,l in ipairs(CPOUT) do print(l) end
B.notesTab.controls.edit:SetText(NOTES or "")
local x=B:SaveDB("x") local f=io.open("/home/claude/work/build.xml","w") f:write(x) f:close() print("xml",#x)
