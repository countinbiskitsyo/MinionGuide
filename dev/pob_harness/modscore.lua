dofile("/home/claude/work/final.lua")
local base=B.configTab.input.customMods
local function SC()
 local g,i=unpack(groups["Raging Spirits"]) B.mainSocketGroup=i local orr=calc() local mr=orr.Minion or {}
 local rd=math.max(mr.TotalDPS or 0,mr.CombinedDPS or 0) local alive=math.min(orr.ActiveMinionLimit or 10,2*math.min(2.5,(orr.ManaRegenRecovery or 0)/6)*(orr.Duration or 5))
 local t=rd*alive
 for _,lab in ipairs({"Zealous Excavator","Skeletal Brute","Ravenous Swarm","Skeletal Sniper","Skeletal Warrior"}) do local gg,ii=unpack(groups[lab]) B.mainSocketGroup=ii local oo=calc() local m=oo.Minion or {} t=t+math.max(m.TotalDPS or 0,m.CombinedDPS or 0)*(gg.gemList[1].count or 1) end
 local gb,ib=unpack(groups["Skeletal Brute"]) B.mainSocketGroup=ib local o=calc() local m=o.Minion or {}
 local cost=groupStats(gb)/(gb.gemList[1].count or 1) local free=math.max((o.Spirit or 0)-(o.SpiritReserved or 0),0)
 t=t+math.max(m.TotalDPS or 0,m.CombinedDPS or 0)*free/cost
 local ehp=math.max(o.TotalEHP or 1,1) local mh=math.max(o.SecondMinimalMaximumHitTaken or ehp,1)
 local rec=(o.LifeRegenRecovery or 0)+(o.EnergyShieldRegenRecovery or 0)+0.5*(o.EnergyShieldRecharge or 0)
 local me=math.max(m.TotalEHP or 1,1)
 return math.log(t)+1.5*math.log(ehp)+0.5*math.log(mh)+0.3*math.log(math.max(rec,1))+1.5*math.log(me/(me+5000)),t,ehp,me
end
local s0,a0,e0,m0=SC()
local out=io.open(OUT,"w")
for line in io.lines(MODS) do
 local k,txt=line:match("^([^\t]*)\t(.*)$")
 if txt then
  B.configTab.input.customMods=base.."\n"..txt:gsub(" / ","\n") B.configTab:BuildModList()
  local s,a,e,m=SC()
  out:write(string.format("%s\t%s\t%.4f\t%.3f\t%.3f\t%.3f\n",k,txt,math.exp(s-s0),a/a0,e/e0,m/m0)) out:flush()
 end
end
B.configTab.input.customMods=base B.configTab:BuildModList()
out:close() print("done")
