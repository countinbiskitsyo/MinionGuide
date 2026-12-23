dofile("/home/claude/work/final.lua") dofile("/home/claude/work/gasexp.lua")
io.stdout:setvbuf("line")
local LAB={"Zealous Excavator","Skeletal Brute","Ravenous Swarm","Raging Spirits","Skeletal Sniper","Skeletal Warrior","Skeletal Cleric","Skeletal Arsonist"}
local function army()
 local t=0 for _,lab in ipairs(LAB) do local g,i=unpack(groups[lab]) B.mainSocketGroup=i local oo=calc() local m=oo.Minion or {} local d=math.max(m.TotalDPS or 0,m.CombinedDPS or 0)
  if lab=="Raging Spirits" then d=d*math.min(oo.ActiveMinionLimit or 10,2*1.0*(oo.Duration or 5)) else d=d*(g.gemList[1].count or 1) end t=t+d end
 return t
end
local function score()
 local a=army() local h,cd,cyc,ed,dh,dd=COMBO() local e=ed+dd
 local sp=groups["Zealous Excavator"][2] B.mainSocketGroup=sp local o=calc() local fe=(o.Minion or {}).TotalEHP or 1
 local ehp=math.max(o.TotalEHP or 1,1) local mh=math.max(o.SecondMinimalMaximumHitTaken or ehp,1)
 local rec=(o.LifeRegenRecovery or 0)+(o.EnergyShieldRegenRecovery or 0)+0.5*(o.EnergyShieldRecharge or 0)
 local sc=math.log(a+e)+1.5*math.log(ehp)+0.5*math.log(mh)+0.3*math.log(math.max(rec,1))+1.5*math.log(fe/(fe+5000))
 return sc,a,e,ehp,h,cd,o.Spirit,o.SpiritReserved
end
local s0,a0,e0,h0,x0,cd0,S,R=score()
print(string.format("BASE score=%.4f army=%.0f expl=%.0f (hit %.0f cd %.2f) tot=%.0f ehp=%.0f spirit %d/%d",s0,a0,e0,x0,cd0,a0+e0,h0,R,S))
local s=B.spec
local function snapshot() local t={} for id,n in pairs(s.allocNodes) do if not n.ascendancyName and n.type~="ClassStart" and n.type~="AscendClassStart" then t[#t+1]=id end end return t end
local function restore(t) for id,n in pairs(s.allocNodes) do if not n.ascendancyName and n.type~="ClassStart" and n.type~="AscendClassStart" then n.alloc=false s.allocNodes[id]=nil end end for _,id in ipairs(t) do local n=s.nodes[id] n.alloc=true s.allocNodes[id]=n end s:BuildAllDependsAndPaths() end
local SNAP=snapshot()
local CAND={35560,32847,25927,41511,6077,35645,4345,14598,50837,43979,62210,14258,64139,39857,21251}
for _,id in ipairs(CAND) do local n=s.nodes[id]
 if n and not n.alloc then local before=s:CountAllocNodes() s:AllocNode(n,n.path) s:BuildAllDependsAndPaths() local pts=s:CountAllocNodes()-before
  local sc,a,e,eh,h,cd=score() print(string.format("ADD %-36s pts=%d dScore=%+.4f perPt=%+.4f army=%.0f expl=%.0f hit=%.0f cd=%.2f ehp=%.0f",n.dn.." ("..id..")",pts,sc-s0,(sc-s0)/math.max(pts,1),a,e,h,cd,eh))
  restore(SNAP) end end
local NOT={"Dead can Dance","Living Death","Silent Guardian","Necrotised Flesh","Holy Protector","Relentless Fallen","Expendable Army","Illuminated Crown","Natural Essence","Pure Energy","Dampening Shield","Iron Slippers","Bastion of the Forest"}
for _,nm in ipairs(NOT) do for id,n in pairs(s.nodes) do if n.dn==nm and n.alloc and n.type=="Notable" then
 local before=s:CountAllocNodes() s:DeallocNode(n) s:BuildAllDependsAndPaths() local pts=before-s:CountAllocNodes()
 local sc,a,e,eh=score() print(string.format("DEL %-36s pts=%d dScore=%+.4f perPt=%+.4f army=%.0f expl=%.0f ehp=%.0f",nm,pts,sc-s0,(sc-s0)/math.max(pts,1),a,e,eh))
 restore(SNAP) end end end
local sc=score() print("RESTORED",sc)
