dofile("/home/claude/work/final.lua") dofile("/home/claude/work/gasexp.lua")
local function mdps(lab) local g,i=unpack(groups[lab]) B.mainSocketGroup=i local o=calc() return (o.Minion or {}).TotalDPS or 0 end
local sn,ar=mdps("Skeletal Sniper"),mdps("Skeletal Arsonist")
local h,cd,cyc,ed,dh,dd,s,dcd=COMBO()
print(string.format("V %s | perCombo=%.0f expHit=%.0f demHit=%.0f gasCd=%.2f demCd=%.2f sniperDPS=%.0f arsDPS=%.0f",TAG,(ed+dd)*cyc,h,dh,cd,dcd or 0,sn,ar))
