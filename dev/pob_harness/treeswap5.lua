ATTRSET={}
dofile("/home/claude/work/base.lua")
setClass("Druid","Shaman",{"Sacred Flow","Reactive Growth","Avatar of Evolution","Turning of the Seasons"})
paste("Label: Cleric\nSkeletal Cleric 20/0 1")
paste("Label: Sniper\nSkeletal Sniper 20/0 1")
paste("Label: Warrior\nSkeletal Warrior 20/0 1")
spectreGroup("Excavator",EXC,1,EXCSUP,1)
local G,Gi if ARMY=="boar" then paste("Label: Brute\nSkeletal Brute 20/0 2\nMuster 1/0 1\nFeeding Frenzy II 1/0 1\nPure Brutality 1/0 1\nHeavy Swing 1/0 1\nHeft 1/0 1") G,Gi=spectreGroup("Boar","Metadata/Monsters/GoreCharger/GoreCharger",1,{"Muster","Feeding Frenzy II","Pure Brutality","Heavy Swing","Controlled Destruction"},1) else local G,Gi=paste("Label: Brute\nSkeletal Brute 20/0 1\nMuster 1/0 1\nFeeding Frenzy II 1/0 1\nPure Brutality 1/0 1\nHeavy Swing 1/0 1\nHeft 1/0 1") end
local RG,RGi=paste("Label: RS\nRaging Spirits 20/0 1\nFeeding Frenzy II 1/0 1\nMuster 1/0 1\nElemental Penetration 1/0 1\nFire Attunement 1/0 1\nElemental Armament II 1/0 1")
paste("Label: PO\nPain Offering 20/0 1")
B.mainSocketGroup=Gi

function SURV(o)
 local ehp=math.max(o.TotalEHP or 1,1) local mh=math.max(o.SecondMinimalMaximumHitTaken or ehp,1)
 local rec=(o.LifeRegenRecovery or 0)+(o.EnergyShieldRegenRecovery or 0)+(RECHUP or 0.5)*(o.EnergyShieldRecharge or 0)
 return (WEHP or 1.5)*math.log(ehp)+(WHIT or 0.5)*math.log(mh)+(WREC or 0.3)*math.log(math.max(rec,1)), ehp, mh, rec
end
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
 local mehp=(m.TotalEHP or 1) return math.log(army)+SURV(o)+(WMIN or 0)*math.log(math.max(mehp,1)/(math.max(mehp,1)+(MK or 5000))), army, o.TotalEHP or 0, o.Spirit or 0, copies, o, mehp
end
calc()
local spec=B.spec
calc()
local spec=B.spec
local TARGET=TARGETPTS or 123
local function used() return (spec:CountAllocNodes()) end
local log=io.open(LOG or "/home/claude/work/swap.log","w")
local function W(s) log:write(s.."\n") log:flush() end
local function rel(n)
 if n.ascendancyName or n.isMultipleChoiceOption or n.type=="ClassStart" or n.type=="AscendClassStart" or n.type=="Socket" or n.isJewelSocket then return false end
 if EXCLUDE and EXCLUDE[n.dn] then return false end
 if n.type=="Notable" or n.type=="Keystone" then return true end
 if n.type=="Normal" and not n.isAttribute then local t=table.concat(n.sd or {}," "):lower() for _,k in ipairs({"minion","spirit","energy shield","maximum life","resist","mana","reservation","armour","presence","undead","companion","offering","command","damage taken","recover","regenerat"}) do if t:find(k,1,true) then return true end end end
 return false
end
local cand={} for id,n in pairs(spec.nodes) do if rel(n) then cand[#cand+1]=n end end
W("candidates "..#cand)
local function fixAttr() for id,n in pairs(spec.allocNodes) do if n.isAttribute and not ATTRSET[id] then ATTRSET[id]=true spec:SwitchAttributeNode(id,1) end end end
local function rebuild() spec:BuildAllDependsAndPaths() end
-- load start tree
if START~="" then for l in io.lines(START or "/home/claude/work/treeG.log") do local id=l:match("^%d+\t%d+\t(%d+)\t") if id then local n=spec.nodes[tonumber(id)] if n and not n.alloc then spec:AllocNode(n,n.path) fixAttr() rebuild() end end end end
local function CK() if not CKPT then return end local f=io.open(CKPT..".tmp","w") for id,n in pairs(spec.allocNodes) do if not n.ascendancyName and n.type~="ClassStart" and n.type~="AscendClassStart" then f:write(id.." ") end end f:close() os.rename(CKPT..".tmp",CKPT) end
local function snapshot() local s={} for id,n in pairs(spec.allocNodes) do if not n.ascendancyName and n.type~="ClassStart" then s[#s+1]=id end end return s end
local function restore(s)
 for id,n in pairs(spec.allocNodes) do if not n.ascendancyName and n.type~="ClassStart" and n.type~="AscendClassStart" then n.alloc=false spec.allocNodes[id]=nil end end
 for _,id in ipairs(s) do local n=spec.nodes[id] n.alloc=true spec.allocNodes[id]=n end
 rebuild()
end
local function mkcalc()
 B.mainSocketGroup=RGi calc() local cR=B.calcsTab.calcs.getMiscCalculator(B)
 B.mainSocketGroup=Gi calc() local cB=B.calcsTab.calcs.getMiscCalculator(B)
 local bcost=math.max(groupStats(G),1)
 return function(add)
  local ov={addNodes=add}
  local orr=cR(ov) local mr=orr.Minion or {}
  local rdps=math.max(mr.TotalDPS or 0,mr.CombinedDPS or 0)
  local casts=math.min(2.5,(orr.ManaRegenRecovery or 0)/(EMBERCOST or 6))
  local alive=math.min(orr.ActiveMinionLimit or 10,2*casts*(orr.Duration or 5))
  local o=cB(ov) local m=o.Minion or {}
  local dps=math.max(m.TotalDPS or 0,m.CombinedDPS or 0)
  local free=(o.Spirit or 0)-((o.SpiritReserved or 0)-bcost)
  local army=dps*math.max(free/bcost,0.5)+rdps*alive
  return math.log(army)+SURV(o)+(WMIN or 0)*math.log(math.max(m.TotalEHP or 1,1)/(math.max(m.TotalEHP or 1,1)+(MK or 5000)))
 end
end
local function refill()
 while used()<TARGET do
  local F=mkcalc() local cur=F({}) local best,bv
  for _,n in ipairs(cand) do
   if not n.alloc and n.path and #n.path>0 and #n.path<=(MAXPATH or 8) and used()+#n.path<=TARGET then
    local add={} for _,p in ipairs(n.path) do add[p]=true end
    local s=F(add)
    local v=(s-cur)/#n.path
    if not bv or v>bv then bv,best=v,n end
   end
  end
  if not best then break end
  spec:AllocNode(best,best.path) fixAttr() rebuild()
  W(string.format("pick %s pts=%d",best.dn,used())) CK()
  if TESTONE then W(string.format("refill pick %s cur=%.4f full=%.4f",best.dn,cur,(score()))) end
 end
end
do local f=CKPT and io.open(CKPT) if f then local t=f:read("*a") f:close() for id in t:gmatch("%d+") do local n=spec.nodes[tonumber(id)] if n and not n.alloc then n.alloc=true spec.allocNodes[n.id]=n end end rebuild() fixAttr() W("resumed "..used()) end end
if START=="" then refill() W("greedy done") CK() end
local s0,a0,e0=score() W(string.format("START score=%.4f army=%.0f ehp=%.0f pts=%d",s0,a0,e0,used()))
local pass=0
repeat
 pass=pass+1 local improved=false
 local targets={} for id,n in pairs(spec.allocNodes) do if (n.type=="Notable" or n.type=="Keystone") and not n.ascendancyName then targets[#targets+1]=n end end
 table.sort(targets,function(a,b) return a.id<b.id end)
 for _,N in ipairs(targets) do
  if N.alloc then
   local snap=snapshot() local sBefore,aB,eB=score()
   spec:DeallocNode(N) rebuild()
   local pr=true
   while pr do pr=false
    for id,n in pairs(spec.allocNodes) do
     if not n.ascendancyName and n.type~="ClassStart" and n.type~="AscendClassStart" and n.type~="Notable" and n.type~="Keystone" then
      local deg=0 for _,o in ipairs(n.linked or {}) do if o.alloc and not o.ascendancyName then deg=deg+1 end end
      if deg<=1 then spec:DeallocNode(n) pr=true break end
     end
    end
    if pr then rebuild() end
   end
   local freed=TARGET-used()
   refill()
   local s,a,e=score()
   if s>sBefore+1e-4 then improved=true CK()
    local now={} for id,n in pairs(spec.allocNodes) do now[id]=true end
    local added,removed={},{}
    for id,n in pairs(spec.allocNodes) do if (n.type=="Notable" or n.type=="Keystone") and not n.ascendancyName then local was=false for _,x in ipairs(snap) do if x==id then was=true end end if not was then added[#added+1]=n.dn end end end
    for _,x in ipairs(snap) do local n=spec.nodes[x] if not now[x] and (n.type=="Notable" or n.type=="Keystone") then removed[#removed+1]=n.dn end end
    local _,_,_,_,_,_,me=score() W(string.format("pass %d ACCEPT -[%s] +[%s] freed=%d score %.4f->%.4f army=%.0f ehp=%.0f minionEHP=%.0f pts=%d",pass,table.concat(removed,","),table.concat(added,","),freed,sBefore,s,a,e,me,used()))
   else restore(snap) W(string.format("pass %d keep %s (%.4f vs %.4f)",pass,N.dn,s,sBefore)) end
  end
 end
until not improved or pass>=(MAXPASS or 4)
local s,a,e=score() W(string.format("FINAL score=%.4f army=%.0f ehp=%.0f pts=%d",s,a,e,used()))
local out={} for id,n in pairs(spec.allocNodes) do if not n.ascendancyName and n.type~="ClassStart" then out[#out+1]=id end end
W("NODES "..table.concat(out,","))
local nt={} for id,n in pairs(spec.allocNodes) do if (n.type=="Notable" or n.type=="Keystone") and not n.ascendancyName then nt[#nt+1]=n.dn end end table.sort(nt) W("NOTABLES "..table.concat(nt,", "))
log:close()
do local _,_,_,_,_,o,me=score() local _,ehp,mh,rec=SURV(o) W(string.format("STATS ehp=%.0f maxhit=%.0f rec=%.0f ES=%.0f Life=%.0f minionEHP=%.0f spirit=%d",ehp,mh,rec,o.EnergyShield or 0,o.Life or 0,me,o.Spirit or 0))
local f=io.open(IDS or "/home/claude/work/ids.txt","w") for id,n in pairs(spec.allocNodes) do if not n.ascendancyName and n.type~="ClassStart" and n.type~="AscendClassStart" then f:write(id.." ") end end f:close() end
