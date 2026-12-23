dofile("/home/claude/work/final.lua")
local T,Ti=paste("Label: T\nSkeletal Warrior 20/0 1")
local function setg(list,spec)
 local gl={}
 for i,n in ipairs(list) do gl[i]={nameSpec=n,level=(i==1 and 20 or 1),quality=0,enabled=true,count=1,enableGlobal1=true,enableGlobal2=true} end
 if spec then if not isValueInArray(B.spectreList,spec) then table.insert(B.spectreList,spec) end gl[1].nameSpec="Summon Spectre" gl[1].skillMinion=spec gl[1].skillMinionCalcs=spec gl[1].skillMinionSkill=SK gl[1].skillMinionSkillCalcs=SK end
 T.gemList=gl B.skillsTab:ProcessSocketGroup(T) B.mainSocketGroup=Ti
end
local function val() local o=calc() local m=o.Minion or {} local d=math.max(m.TotalDPS or 0,m.CombinedDPS or 0) return d/math.max(groupStats(T),1),d,groupStats(T) end
local tgt=TGT or "Raging Spirits" local spec=(tgt=="EXC") and EXC or (tgt=="VG" and "Metadata/Monsters/VaalMonsters/Living/VaalGuardMortarLiving") or nil local SK=(tgt=="VG") and 2 or 1 if SPECID then spec=SPECID SK=SPECSK or 1 end local head=spec and "Summon Spectre" or tgt
-- disable the same group in army to avoid double kind
for lab,gi in pairs(groups) do if lab==tgt or (spec and lab=="Zealous Excavator") then gi[1].enabled=false end end
setg({head},spec) local v0=val()
local act for _,a in ipairs(B.calcsTab.mainEnv.player.activeSkillList) do if a.socketGroup==T then act=a end end
local solo={}
for id,g in pairs(data.gems) do local s=g.grantedEffect
 if s and s.support and (g.Tier or 0)>0 and not (g.tags and g.tags.lineage) and calcLib.canGrantedEffectSupportActiveSkill(s,act) then
  setg({head,g.name},spec) local v=val() solo[#solo+1]={g.name,v/v0,g.gemFamily or g.name} end end
-- also Elemental Penetration (tier 0 but obtainable)
setg({head,"Elemental Penetration"},spec) solo[#solo+1]={"Elemental Penetration",val()/v0,"ElementalPenetration"}
table.sort(solo,function(a,b) return a[2]>b[2] end)
local N=NTOP or 14 local top={} for i=1,math.min(N,#solo) do top[i]=solo[i] end
local s={} for i=1,#top do s[#s+1]=string.format("%s %.3f",top[i][1],top[i][2]) end print("TOP: "..table.concat(s," | "))
local best,bv=nil,0 local cnt=0
for a=1,N do for b=a+1,N do for c=b+1,N do for d=c+1,N do for e=d+1,N do
 local L={top[a],top[b],top[c],top[d],top[e]} local fam={} local ok=true
 for _,x in ipairs(L) do if fam[x[3]] then ok=false end fam[x[3]]=true end
 if ok then cnt=cnt+1 setg({head,L[1][1],L[2][1],L[3][1],L[4][1],L[5][1]},spec) local v=val() if v>bv then bv=v best={L[1][1],L[2][1],L[3][1],L[4][1],L[5][1]} end end
end end end end end
setg({head,unpack(best)},spec) local v,d,sp=val()
print(string.format("BEST %s | %s | x%.3f vs bare | DPS %.0f Spirit %d | combos %d",tgt,table.concat(best,", "),v/v0,d,sp,cnt))
