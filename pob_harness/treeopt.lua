ATTRSET={}
dofile("/home/claude/work/base.lua")
setClass("Druid","Shaman",{"Sacred Flow","Reactive Growth","Avatar of Evolution","Turning of the Seasons"})
paste("Label: Cleric\nSkeletal Cleric 20/0 1")
paste("Label: Sniper\nSkeletal Sniper 20/0 1")
paste("Label: Warrior\nSkeletal Warrior 20/0 1")
spectreGroup("Excavator",EXC,1,EXCSUP,1)
local G,Gi=paste("Label: Brute\nSkeletal Brute 20/0 1\nMuster 1/0 1\nFeeding Frenzy II 1/0 1\nPure Brutality 1/0 1\nHeavy Swing 1/0 1\nHeft 1/0 1")
local RG,RGi=paste("Label: RS\nRaging Spirits 20/0 1\nFeeding Frenzy II 1/0 1\nMuster 1/0 1\nElemental Penetration 1/0 1\nFire Attunement 1/0 1\nElemental Armament II 1/0 1")
paste("Label: PO\nPain Offering 20/0 1")
B.mainSocketGroup=Gi
local function score()
 B.mainSocketGroup=RGi local orr=calc() local mr=orr.Minion or {}
 local rdps=math.max(mr.TotalDPS or 0,mr.CombinedDPS or 0)
 local casts=math.min(2.5,(orr.ManaRegenRecovery or 0)/(EMBERCOST or 6))
 local alive=math.min(orr.ActiveMinionLimit or 10, 2*casts*(orr.Duration or 5))
 B.mainSocketGroup=Gi
 local o=calc() local m=o.Minion or {}
 local dps=math.max(m.TotalDPS or 0,m.CombinedDPS or 0)
 local cost=math.max(groupStats(G),1)
 local free=(o.Spirit or 0)-((o.SpiritReserved or 0)-cost)
 local copies=math.max(free/cost,0.5)
 local army=dps*copies+rdps*alive
 return math.log(army)+ (WEHP or 1)*math.log(math.max(o.TotalEHP or 1,1)), army, o.TotalEHP or 0, o.Spirit or 0, copies, o
end
calc()
local spec=B.spec
local TARGET=TARGETPTS or 123
local function used() local u=spec:CountAllocNodes() return u end
local log=io.open(LOG or "/home/claude/work/tree.log","w")
local cand={}
for id,n in pairs(spec.nodes) do if (n.type=="Notable" or n.type=="Keystone") and not n.ascendancyName and not n.isMultipleChoiceOption and not (EXCLUDE and EXCLUDE[n.dn]) then cand[#cand+1]=n end end
local s0,a0,e0=score() log:write(string.format("start score=%.4f army=%.0f ehp=%.0f\n",s0,a0,e0)) log:flush()
local step=0
while used()<TARGET do
 step=step+1
 local best,bv,bs
 local cur=score()
 for _,n in ipairs(cand) do
  if not n.alloc and n.path and #n.path>0 and #n.path<=(MAXPATH or 9) and used()+#n.path<=TARGET then
   for _,p in ipairs(n.path) do p.alloc=true spec.allocNodes[p.id]=p end
   local s=score()
   for _,p in ipairs(n.path) do p.alloc=false spec.allocNodes[p.id]=nil end
   local v=(s-cur)/#n.path
   if not bv or v>bv then bv,best,bs=v,n,s end
  end
 end
 if not best then break end
 spec:AllocNode(best,best.path)
 for id,n in pairs(spec.allocNodes) do if n.isAttribute and not ATTRSET[id] then ATTRSET[id]=true spec:SwitchAttributeNode(id,ATTR or 1) end end
 spec:BuildAllDependsAndPaths()
 local s,a,e,sp,cp=score()
 log:write(string.format("%d\t%d\t%s\t%s\tscore=%.4f\tarmy=%.0f\tehp=%.0f\tspirit=%d\tcopies=%.2f\t%s\n",step,used(),best.id,best.dn,s,a,e,sp,cp,table.concat(best.sd or {}," / "):sub(1,160))) log:flush()
end
local nodes={} for id,n in pairs(spec.allocNodes) do nodes[#nodes+1]=id end
log:write("ALLOC "..table.concat(nodes,",").."\n") log:close()
B:SaveDBFile("/home/claude/work/tree_out.xml") 
