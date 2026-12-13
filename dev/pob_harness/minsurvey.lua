dofile("/home/claude/work/final.lua")
B.configTab.input.customMods=B.configTab.input.customMods.."\n+5000 to Spirit" B.configTab:BuildModList()
local T,Ti=paste("Label: T\nSkeletal Warrior 20/0 1")
local out=io.open(OUT,"w")
for id,g in pairs(data.gems) do local s=g.grantedEffect
 if s and not s.support and (g.Tier or 0)>0 and s.skillTypes and s.skillTypes[SkillType.CreatesMinion] and not g.name:match("Spectre") then
  T.gemList={{nameSpec=g.name,level=20,quality=0,enabled=true,count=1,enableGlobal1=true,enableGlobal2=true}} B.skillsTab:ProcessSocketGroup(T) B.mainSocketGroup=Ti
  local ok=pcall(function() calc() end)
  if ok then local o=B.calcsTab.mainOutput local m=o.Minion or {} local d=math.max(m.TotalDPS or 0,m.CombinedDPS or 0) local sp=groupStats(T)
   out:write(string.format("%s\t%d\t%.0f\t%d\t%.1f\t%s\n",g.name,g.Tier or 0,d,sp,d/math.max(sp,1),(s.skillTypes[SkillType.Persistent] and "persistent" or "temp"))) out:flush() end
 end
end
out:close() print("done")
