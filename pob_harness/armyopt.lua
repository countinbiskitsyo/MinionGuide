dofile("/home/claude/work/final.lua")
local gs,is=unpack(groups["Zealous Excavator"]) local gb,ib=unpack(groups["Skeletal Brute"])
local out=io.open(OUT,"a")
local function eval(n,m)
 gs.gemList[1].count=n B.skillsTab:ProcessSocketGroup(gs) gb.gemList[1].count=m gb.enabled=(m>0) B.skillsTab:ProcessSocketGroup(gb)
 local g,i=unpack(groups["Raging Spirits"]) B.mainSocketGroup=i local orr=calc() local mr=orr.Minion or {}
 local tot=0 for _,gi in pairs(groups) do if gi[1].enabled~=false then tot=tot+groupStats(gi[1]) end end
 if tot>(orr.Spirit or 0) then return nil end
 local t=math.max(mr.TotalDPS or 0,mr.CombinedDPS or 0)*math.min(orr.ActiveMinionLimit or 10,2*math.min(2.5,(orr.ManaRegenRecovery or 0)/6)*(orr.Duration or 5))
 local det={}
 for _,lab in ipairs({"Zealous Excavator","Skeletal Brute","Ravenous Swarm","Skeletal Sniper","Skeletal Warrior"}) do local gg,ii=unpack(groups[lab]) if gg.enabled~=false and (gg.gemList[1].count or 1)>0 then B.mainSocketGroup=ii local oo=calc() local mm=oo.Minion or {} local d=math.max(mm.TotalDPS or 0,mm.CombinedDPS or 0)*(gg.gemList[1].count or 1) t=t+d det[lab]={d,mm.TotalEHP or 0} end end
 local o=B.calcsTab.mainOutput
 local ehp=math.max(o.TotalEHP or 1,1) local mh=math.max(o.SecondMinimalMaximumHitTaken or ehp,1)
 local rec=(o.LifeRegenRecovery or 0)+(o.EnergyShieldRegenRecovery or 0)+0.5*(o.EnergyShieldRecharge or 0)
 local fe=(m>=n and m>0) and det["Skeletal Brute"][2] or det["Zealous Excavator"][2]
 local tot=0 for _,gi in pairs(groups) do if gi[1].enabled~=false then tot=tot+groupStats(gi[1]) end end
 local sc=math.log(t)+1.5*math.log(ehp)+0.5*math.log(mh)+0.3*math.log(math.max(rec,1))+1.5*math.log(fe/(fe+5000))
 return sc,t,ehp,fe,tot,o.Spirit,det["Zealous Excavator"][2],m>0 and det["Skeletal Brute"][2] or 0
end
for n=1,(NMAX or 6) do for m=0,(MMAX or 8) do
 local sc,t,ehp,fe,res,sp,sehp,behp=eval(n,m)
 if sc then out:write(string.format("%s\t%d\t%d\t%.4f\t%.0f\t%.0f\t%.0f\t%d/%d\t%.0f\t%.0f\n",NAME,n,m,sc,t,ehp,fe,res,sp,sehp,behp)) out:flush() end
end end
out:close() print("done")
