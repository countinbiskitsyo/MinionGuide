dofile("/home/claude/work/final.lua")
local o=calc()
local g,i=unpack(groups["Skeletal Brute"]) B.mainSocketGroup=i local ob=calc() local m=ob.Minion or {}
local r,ri=unpack(groups["Raging Spirits"]) B.mainSocketGroup=ri local orr=calc() local mr=orr.Minion or {}
print(string.format("RES Spirit=%d/%d EHP=%.0f Life=%.0f ES=%.0f Int=%d/%d Dex=%d/%d Str=%d/%d BruteDPS=%.0f BruteEHP=%.0f BruteLife=%.0f BruteFire=%s BruteChaos=%s RSdps=%.0f RSEHP=%.0f",
 o.Spirit,o.SpiritReserved,o.TotalEHP,o.Life,o.EnergyShield,o.Int,o.ReqInt or 0,o.Dex,o.ReqDex or 0,o.Str,o.ReqStr or 0,math.max(m.TotalDPS or 0,m.CombinedDPS or 0),m.TotalEHP or 0,m.Life or 0,tostring(m.FireResist),tostring(m.ChaosResist),math.max(mr.TotalDPS or 0,mr.CombinedDPS or 0),mr.TotalEHP or 0))
