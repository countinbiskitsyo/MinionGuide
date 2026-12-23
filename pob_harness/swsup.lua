dofile("/home/claude/work/final.lua")
io.stdout:setvbuf("line")
local L=B.skillsTab.socketGroupList
groups["Ravenous Swarm"][1].enabled=false
local function meas(sups)
 local g,i=paste("Label: SWX\nRavenous Swarm 20/0 1\n"..table.concat(sups,"\n"))
 B.mainSocketGroup=i local o=calc() local d=(o.Minion or {}).TotalDPS or 0
 for k=#L,1,-1 do if L[k]==g then table.remove(L,k) end end
 return d
end
local base={"Concentrated Area 1/0 1","Heavy Swing 1/0 1","Heft 1/0 1","Minion Mastery 1/0 1"}
local d5=meas({"Feeding Frenzy II 1/0 1",unpack(base)}) local d0=meas(base)
print(string.format("WITH_FF2=%.0f WITHOUT=%.0f",d5,d0))
local names={}
for id,gd in pairs(data.gems) do if gd.grantedEffect and gd.grantedEffect.support and not gd.grantedEffect.hidden and not gd.name:match("DNT") then names[#names+1]=gd.name end end
table.sort(names)
local res={}
for _,n in ipairs(names) do local skip=false for _,b in ipairs(base) do if b:find(n,1,true)==1 then skip=true end end
 if not skip and not n:match("^Feeding Frenzy") and not n:match("^Meat Shield") and not n:match("^Elemental Army") then
 local s={unpack(base)} s[#s+1]=n.." 1/0 1" local ok,d=pcall(meas,s) if ok and d>d0*1.005 then res[#res+1]={n,d} end end end
table.sort(res,function(a,b) return a[2]>b[2] end)
for k=1,math.min(15,#res) do print(string.format("SUP %-30s %.0f %+.1f%%",res[k][1],res[k][2],100*(res[k][2]/d0-1))) end
print("DONE")
