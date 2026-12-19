dofile("/home/claude/work/final.lua") dofile("/home/claude/work/gasexp.lua")
local o=calc() local h,cd,cyc,ed,dh,dd=COMBO()
print(string.format("V %s | tot=%.0f expl=%.0f demise=%.0f hit=%.0f cyc=%.2f",TAG,o.Minion and 0 or 0,ed,dd,h,cyc))
