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
 local ehp=math.max(o.TotalEHP or 1,1) local mh=math.max(o.SecondMinimalMaximumHitTaken or ehp,1)
 local rec=(o.LifeRegenRecovery or 0)+(o.EnergyShieldRegenRecovery or 0)+0.5*(o.EnergyShieldRecharge or 0)
 local me=math.max((o.Minion or {}).TotalEHP or 1,1)
 return math.log(army)+1.5*math.log(ehp)+0.5*math.log(mh)+0.3*math.log(math.max(rec,1))+1.5*math.log(me/(me+5000)), army, o.TotalEHP or 0, o.Spirit or 0, copies, o
end
calc()
local spec=B.spec
calc()
local spec=B.spec
local T={} for id in (NODES or ""):gmatch("%d+") do T[tonumber(id)]=true end
local function inT(n) return T[n.id] end
local function fixAttr() for id,n in pairs(spec.allocNodes) do if n.isAttribute and not ATTRSET[id] then ATTRSET[id]=true spec:SwitchAttributeNode(id,1) end end end
local function mkcalc()
 B.mainSocketGroup=RGi calc() local cR=B.calcsTab.calcs.getMiscCalculator(B)
 B.mainSocketGroup=Gi calc() local cB=B.calcsTab.calcs.getMiscCalculator(B)
 local bcost=math.max(groupStats(G),1)
 return function(add)
  local ov={addNodes=add} local orr=cR(ov) local mr=orr.Minion or {}
  local rdps=math.max(mr.TotalDPS or 0,mr.CombinedDPS or 0)
  local casts=math.min(2.5,(orr.ManaRegenRecovery or 0)/6)
  local alive=math.min(orr.ActiveMinionLimit or 10,2*casts*(orr.Duration or 5))
  local o=cB(ov) local m=o.Minion or {}
  local dps=math.max(m.TotalDPS or 0,m.CombinedDPS or 0)
  local free=(o.Spirit or 0)-((o.SpiritReserved or 0)-bcost)
  return math.log(dps*math.max(free/bcost,0.5)+rdps*alive)+math.log(math.max(o.TotalEHP or 1,1))
 end
end
local log=io.open(LOG,"w") log:write("start\n")
local step=0
while true do
 local F=mkcalc() local cur=F({}) local best,bv
 for id in pairs(T) do local n=spec.nodes[id]
  if n and not n.alloc and n.path and #n.path>0 then
   local ok=true for _,p in ipairs(n.path) do if not T[p.id] then ok=false end end
   local isTarget=(n.type=="Notable" or n.type=="Keystone")
   if not isTarget then local leaf=true for _,o in ipairs(n.linked or {}) do if T[o.id] and not o.alloc and o~=n.path[#n.path] then end end end
   if ok then local add={} for _,p in ipairs(n.path) do add[p]=true end local v=(F(add)-cur)/#n.path
    if isTarget then v=v*(NOTABLEBIAS or 1.0) end
    if not bv or v>bv then bv,best=v,n end end
  end end
 if not best then break end
 local bpath={} for _,p in ipairs(best.path) do bpath[#bpath+1]=p end
 spec:AllocNode(best,best.path) fixAttr() spec:BuildAllDependsAndPaths()
 step=step+1
 local used=spec:CountAllocNodes()
 local nn={} for _,p in ipairs(bpath) do if not p.isAttribute then nn[#nn+1]=((p.type=="Notable" or p.type=="Keystone") and "*" or "")..p.dn.."="..table.concat(p.sd or {}," / ") end end
 local na=0 for _,p in ipairs(bpath) do if p.isAttribute then na=na+1 end end
 log:write(string.format("%d\t%d\t%d\t%s\t%d\t%s\n",step,used,best.id,best.dn,na,table.concat(nn," || ")))
 log:flush()
end
log:close()
