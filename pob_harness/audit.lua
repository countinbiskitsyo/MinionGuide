dofile("/home/claude/work/final.lua")
local spec=B.spec
local function armyEHP(cB,cR,ov)
 local orr=cR(ov) local mr=orr.Minion or {}
 local rdps=math.max(mr.TotalDPS or 0,mr.CombinedDPS or 0)
 local casts=math.min(2.5,(orr.ManaRegenRecovery or 0)/6)
 local alive=math.min(orr.ActiveMinionLimit or 10,2*casts*(orr.Duration or 5))
 local o=cB(ov) local m=o.Minion or {}
 local g=groups["Skeletal Brute"][1] local bcost=math.max(groupStats(g)/g.gemList[1].count,1)
 local dps=math.max(m.TotalDPS or 0,m.CombinedDPS or 0)
 local free=(o.Spirit or 0)-((o.SpiritReserved or 0)-bcost*g.gemList[1].count)
 return dps*free/bcost+rdps*alive, o.TotalEHP or 0
end
B.mainSocketGroup=groups["Raging Spirits"][2] calc() local cR=B.calcsTab.calcs.getMiscCalculator(B)
B.mainSocketGroup=groups["Skeletal Brute"][2] calc() local cB=B.calcsTab.calcs.getMiscCalculator(B)
local a0,e0=armyEHP(cB,cR,{})
local KW={"minion","undead","spirit","companion","command","offering","presence","reservation","reviv","energy shield","maximum life","mana","resist","limit","duration","persistent"}
local out=io.open("/home/claude/work/audit.tsv","w")
for id,n in pairs(spec.nodes) do
 if (n.type=="Notable" or n.type=="Keystone") and not n.ascendancyName and not n.isMultipleChoiceOption then
  local t=table.concat(n.sd or {}," "):lower() local rel=false for _,k in ipairs(KW) do if t:find(k,1,true) then rel=true end end
  local cost,ov
  if n.alloc then
   local rm={[n]=true} for _,d in ipairs(n.depends or {}) do rm[d]=true end
   cost=0 for _ in pairs(rm) do cost=cost+1 end ov={removeNodes=rm}
  elseif n.path and #n.path<=12 then
   local ad={} for _,p in ipairs(n.path) do ad[p]=true end cost=#n.path ov={addNodes=ad}
  end
  if rel and ov then
   local a,e=armyEHP(cB,cR,ov)
   local unk={}
   for i,l in ipairs(n.sd or {}) do local m=n.mods and n.mods[i] if m and (not m.list or m.extra) then unk[#unk+1]=l end end
   out:write(table.concat({n.alloc and "IN" or "out",n.dn,cost,string.format("%.4f",a/a0),string.format("%.4f",e/e0),table.concat(unk," / "),table.concat(n.sd or {}," / ")},"\t").."\n")
  end
 end
end
out:close() print("done",a0,e0)
