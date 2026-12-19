PERCAST=2
dofile("/home/claude/work/final.lua")
local dk=require("dkjson")
local R={groups={},btn={},stat={}}
local o=calc()
R.player={Spirit=o.Spirit,Reserved=o.SpiritReserved,Life=o.Life,ES=o.EnergyShield,Mana=o.Mana,ManaRegen=o.ManaRegenRecovery,EHP=o.TotalEHP,Str=o.Str,Dex=o.Dex,Int=o.Int,ReqStr=o.ReqStr,ReqDex=o.ReqDex,ReqInt=o.ReqInt,FireRes=o.FireResist,ColdRes=o.ColdResist,LightRes=o.LightningResist,ChaosRes=o.ChaosResist}
do local g,i=unpack(groups["Skeletal Brute"]) B.mainSocketGroup=i local ob=calc() local m=ob.Minion or {} local r,ri=unpack(groups["Raging Spirits"]) B.mainSocketGroup=ri local orr=calc() local mr=orr.Minion or {} R.minion={BruteEHP=m.TotalEHP,BruteLife=m.Life,BruteFire=m.FireResist,BruteChaos=m.ChaosResist,RSEHP=mr.TotalEHP} local gx,ix=unpack(groups["Zealous Excavator"]) B.mainSocketGroup=ix local ox=calc() R.minion.SpecEHP=(ox.Minion or {}).TotalEHP end
local LAB={"Zealous Excavator","Skeletal Brute","Ravenous Swarm","Raging Spirits","Skeletal Sniper","Skeletal Warrior","Skeletal Cleric","Skeletal Arsonist"}
local function gstat(lab) local g,i=unpack(groups[lab]) B.mainSocketGroup=i local oo=calc() local m=oo.Minion or {} return math.max(m.TotalDPS or 0,m.CombinedDPS or 0),groupStats(g),g,m.TotalEHP or 0 end
function rsAlive() local g,i=unpack(groups["Raging Spirits"]) B.mainSocketGroup=i local oo=calc() local r=R.emberSpeed or 1.0 R.rsCycle=1/r return math.min(oo.ActiveMinionLimit or 10,PERCAST*r*(oo.Duration or 5)),oo.ActiveMinionLimit,oo.Duration end
local function army() local t=0 for _,lab in ipairs(LAB) do local d,sp,g=gstat(lab) local mult=(lab=="Raging Spirits" and rsAlive()) or g.gemList[1].count or 1 t=t+d*mult end return t end
for _,lab in ipairs(LAB) do local d,sp,g,eh=gstat(lab) R.groups[lab]={dps=d,spirit=sp,count=g.gemList[1].count,ehp=eh} end
local al,lim,dur=rsAlive() R.rs={alive=al,limit=lim,duration=dur,cycle=R.rsCycle,percast=PERCAST,casts=R.emberSpeed}
R.army=army()
for _,lab in ipairs({"Pain Offering","Vulnerability"}) do local g=groups[lab][1] g.enabled=false R.btn[lab]=R.army/army() g.enabled=true end
B.configTab.input.conditionEnemyIntimidated=true B.configTab:BuildModList() R.btn.Intimidate=army()/R.army B.configTab.input.conditionEnemyIntimidated=false B.configTab:BuildModList()
local function single(lab) local g,i=unpack(groups[lab]) B.mainSocketGroup=i local oo=calc() return oo.TotalDPS or 0, oo.ManaCost, oo.Speed end
R.DD=0 local ed,ec,es=single("Flame Wall") R.Ember={dps=ed,cost=ec,speed=es} R.emberSpeed=es
local base=B.configTab.input.customMods
local function armyS() local t=0 for _,lab in ipairs(LAB) do local d,sp,g=gstat(lab) local oo=B.calcsTab.mainOutput
  if lab=="Skeletal Brute" then local cost=sp/g.gemList[1].count d=d*(g.gemList[1].count+math.max(oo.Spirit-oo.SpiritReserved,0)/cost) elseif lab=="Raging Spirits" then d=d*rsAlive() else d=d*(g.gemList[1].count or 1) end t=t+d end local oo=calc() return t,oo.TotalEHP end
local a0,e0=armyS()
for _,m in ipairs({"+1 to Level of all Minion Skills","+30 to Spirit","Minions deal 40% increased Damage","Minions have 10% increased Attack and Cast Speed","+100 to maximum Energy Shield","40% increased maximum Energy Shield","+100 to maximum Life","+30% to all Elemental Resistances","+30% to Chaos Resistance","+100 to Strength","Minions have 40% increased maximum Life"}) do
 B.configTab.input.customMods=base.."\n"..m B.configTab:BuildModList() local a,e=armyS() R.stat[#R.stat+1]={m,a/a0,e/e0} end
B.configTab.input.customMods=base B.configTab:BuildModList()
-- ascendancy marginals
local asc={} for _,nm in ipairs({"Turning of the Seasons","Avatar of Evolution","Reactive Growth"}) do
 local n for id,nn in pairs(B.spec.nodes) do if nn.dn==nm and nn.ascendancyName=="Shaman" then n=nn end end
 B.spec:DeallocNode(n) B.spec:BuildAllDependsAndPaths() local a,e=armyS() asc[nm]={a0/a,e0/e} B.spec:AllocNode(n,n.path) B.spec:BuildAllDependsAndPaths() end
R.asc=asc
dofile("/home/claude/work/gasexp.lua") do local h,cd,cyc,ed,dh,dd,n,dcd=COMBO() R.gas={hit=h,cd=cd,cycle=cyc,dps=ed,count=n,demiseHit=dh,demiseDps=dd,demiseCd=dcd} R.btn.Combo=(R.army+ed+dd)/R.army end
local f=io.open(OUTJSON or "/home/claude/work/numbers.json","w") f:write(dk.encode(R,{indent=true})) f:close() print("ok",R.army)
