local f=io.open("/tmp/rt.xml") local x=f:read("*a") f:close()
loadBuildFromXML(x)
for i=1,4 do runCallback("OnFrame") end
local B=build local o=B.calcsTab.mainOutput
print("specs",#B.treeTab.specList,"active",B.treeTab.activeSpec,"class",B.spec.curClassName,B.spec.curAscendClassName)
print(string.format("Spirit %d/%d ES %d Life %d EHP %d Int %d/%d Dex %d/%d",o.SpiritReserved,o.Spirit,o.EnergyShield,o.Life,o.TotalEHP,o.Int,o.ReqInt,o.Dex,o.ReqDex))
local m=o.Minion or {} print("main group minion DPS",m.TotalDPS)
