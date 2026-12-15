import json,os,re,html
TREELOG=os.environ.get('TREELOG','/home/claude/work/orderF.log')
NINT=int(os.environ.get('NINT','25'))
NDEX=int(os.environ.get('NDEX','3'))
R=json.load(open('/home/claude/work/numbers.json'));M=R['minion']
DESC=json.load(open('/home/claude/work/desc.json'))
SRC='/home/claude/MinionGuide/dev/source'
G=R['groups'];P=R['player']
f0=lambda x:f"{round(x):,}"
pct=lambda x:f"+{(x-1)*100:.0f}%"
TIERS={"Elemental Armament II":2}
WARSUP=["Muster","Feeding Frenzy II","Hulking Minions","Pure Brutality","Heavy Swing"]
TIER={"Muster":3,"Feeding Frenzy II":4,"Concentrated Area":1,"Controlled Destruction":1,"Chaos Attunement":3,"Fire Attunement":1,"Rapid Attacks II":4,"Pure Brutality":5,"Heavy Swing":4,"Heft":5,"Elemental Army":1,"Minion Mastery":5,"Lightning Attunement":1}
UNTIL={"Feeding Frenzy II":"Feeding Frenzy I","Rapid Attacks II":"Rapid Attacks I","Pure Brutality":"Brutality II (or I)"}
ATTR={"Muster":"int","Feeding Frenzy II":"int","Concentrated Area":"int","Controlled Destruction":"int","Chaos Attunement":"int","Elemental Penetration":"int","Fire Attunement":"str","Rapid Attacks II":"dex","Pure Brutality":"str","Heavy Swing":"str","Heft":"str","Elemental Army":"int","Minion Mastery":"int","Lightning Attunement":"dex","Hulking Minions":"int"}
WHY={"Muster":"More damage for each different kind of reviving Undead minion you have summoned — you run 5 kinds (Boar spectre, Brute, Sniper, Warrior, Cleric): 1.35×.",
"Feeding Frenzy II":"35% more minion damage; they take 30% more damage. In every minion's best measured set.",
"Concentrated Area":"Smaller area, more area damage — the hit is an area explosion.",
"Controlled Destruction":"30% more spell hit damage — the monster's skill is a spell.",
"Chaos Attunement":"Gain 20% of damage as extra Chaos damage.",
"Elemental Penetration":"Hits penetrate elemental resistances (replaces the old Fire/Cold/Lightning Penetration gems).",
"Fire Attunement":"Extra Fire damage for a fire-converting minion.",
"Rapid Attacks II":"More attack speed for the minion.",
"Pure Brutality":"Gain extra Physical damage, less elemental (the 1.0 name of Brutality III).",
"Heavy Swing":"Slower, much harder melee hits — a net gain for the Brute and the swarms.",
"Heft":"Raises the maximum damage of physical hits.",
"Elemental Army":"Higher elemental resistances for the Cleric so it stays alive to heal.",
"Minion Mastery":"+1 level for the Cleric (more Life and healing).",
"Lightning Attunement":"Extra Lightning damage."}
def sup(n,label=None):
    w=WHY[n]
    if n in TIER: w+=f" Gem tier {TIER[n]}: cut it from an Uncut Support Gem of level {TIER[n]}+."
    if n in UNTIL: w+=f" Until then: {UNTIL[n]}."
    return [n,ATTR[n],None,None,label,w]
E=G['Zealous Excavator'];BR=G['Skeletal Brute'];RS=G['Raging Spirits'];RSA=R['rs']
br_each=BR['dps'];br_sp=BR['spirit']//BR['count'];exc_each=E['dps'];exc_sp=E['spirit']//E['count'];exc_n=E['count']
UNTIL["Elemental Armament II"]="Elemental Armament I"
TIER["Hulking Minions"]=4
WHY["Hulking Minions"]="Bigger, tougher, harder-hitting minion that costs more Spirit — free here, because the sceptre pays for the Warrior."
ATTR["Elemental Armament II"]="str";TIER["Elemental Armament II"]=TIERS.get("Elemental Armament II",0) or None
if not TIER["Elemental Armament II"]: del TIER["Elemental Armament II"]
WHY["Elemental Armament II"]="More elemental attack damage — the spirits' hits are mostly fire."
WHY["Muster"]="More damage for each different kind of reviving Undead minion — you run 5 kinds (Boar spectre, Brute, Sniper, Warrior, Cleric): 1.35×."
gems=[
{"key":"gem3:skill:Skeletal Brute","name":"Skeletal Brute","kind":"spirit","spirit":str(br_sp),"sub":f"×{BR['count']} — Muster kind + Q = Shattering Roar",
 "sup":[sup(s) for s in ["Muster","Feeding Frenzy II","Pure Brutality","Heavy Swing","Heft"]],
 "note":f"{f0(br_each)} DPS each, {f0(br_each*BR['count'])} for both ({br_sp} Spirit each). Two stay with the Boars: they keep the Brute Muster kind and give you Shattering Roar. Spare Spirit of {br_sp}+ = one more Brute. Their command (Q) has a 3 s cooldown: Intimidate = {pct(R['btn']['Intimidate'])} army damage. Gem tier 13."},
{"key":"gem1:skill:Raging Spirits","name":"Raging Spirits","kind":"spirit","spirit":str(RS['spirit']),"sub":"spawned by your fire spells — no corpses",
 "sup":[sup(s) for s in ["Feeding Frenzy II","Muster","Elemental Penetration","Fire Attunement","Elemental Armament II"]],
 "note":f"Each fire spell cast spawns up to 2; Flame Wall always spawns 2. Limit {RSA['limit']}, {RSA['duration']:.1f} s each (the tree adds +2 limit and duration). {f0(RS['dps'])} DPS per spirit → about {f0(RS['dps']*RSA['alive'])} with all {RSA['alive']:.0f} alive while you hold E (Flame Wall) — your best damage per Spirit by far. Gem tier 4."},
{"key":"gem2:skill:Flame Wall","name":"Flame Wall","kind":"skill","spirit":None,"sub":"E — hold it · clearing and bosses · keep at gem level 1","sup":[],"note":"Its own damage doesn\'t matter — every cast summons 2 Raging Spirits (area spell: no target needed, spawns even before a boss is targetable). Hold E: 1 cast a second keeps all 12 up for 10 mana a second. Casts while moving. Don\'t level it: level 11 costs 43 mana per cast."},
{"key":"gem4:skill:Ravenous Swarm","name":"Ravenous Swarm","kind":"spirit","spirit":str(G['Ravenous Swarm']['spirit']),"sub":"3–5 permanent swarms, untargetable",
 "sup":[sup(s) for s in ["Feeding Frenzy II","Concentrated Area","Heavy Swing","Heft","Minion Mastery"]],
 "note":f"{f0(G['Ravenous Swarm']['dps'])} DPS per swarm in PoB, which counts only one; you get 5 at gem level 17+ (unverified in game — guides call it utility). Breaks armour and poisons. Not Undead. Gem tier 4."},
{"key":"gem5:skill:Skeletal Sniper","name":"Skeletal Sniper","kind":"spirit","spirit":str(G['Skeletal Sniper']['spirit']),"sub":"Muster kind",
 "sup":[sup(s) for s in ["Feeding Frenzy II","Muster","Pure Brutality","Heft","Rapid Attacks II"]],
 "note":f"{f0(G['Skeletal Sniper']['dps'])} DPS for {G['Skeletal Sniper']['spirit']} Spirit, plus +7% to every Muster minion as a separate kind."},
{"key":"gem0:skill:Summon Spectre","name":"Summon Spectre","kind":"spirit","spirit":str(exc_sp),"sub":f"→ ×{exc_n} Diretusk Boar · Act 3 Chimeral Wetlands / Infested Barrens · skill 1 · your main army",
 "sup":[sup(s) for s in ["Muster","Feeding Frenzy II","Pure Brutality","Heavy Swing","Controlled Destruction"]],
 "note":f"{f0(exc_each)} DPS each, {f0(exc_each*exc_n)} for all {exc_n} ({exc_sp} Spirit each) — 226 damage per Spirit fully supported, the best of every minion and spectre tested (Brute 192, Sun Clan Scavenger 222, Tombshrieker 180, Excavator 157). Tankiest front line too ({round(M['SpecEHP']):,} EHP each). Bind one, then add copies with Spirit."},
{"key":"gem6:skill:Skeletal Warrior","name":"Skeletal Warrior","kind":"spirit","spirit":"0","sub":"free from a Skeletal Warrior sceptre · Muster kind",
 "sup":[sup(s) for s in WARSUP],
 "note":f"{f0(G['Skeletal Warrior']['dps'])} DPS for 0 Spirit. Front-line bodies."},
{"key":"gem7:skill:Skeletal Cleric","name":"Skeletal Cleric","kind":"spirit","spirit":str(G['Skeletal Cleric']['spirit']),"sub":"heals and revives · Muster kind",
 "sup":[sup(s) for s in ["Elemental Army","Minion Mastery"]],
 "note":"No damage and PoB can't value healing — here as the cheapest Muster kind (+7% to every Muster minion for 17 Spirit). Gem tier 13."},
{"key":"gem8:skill:Pain Offering","name":"Pain Offering","kind":"skill","spirit":None,"sub":"W — targets a skeleton, no corpse",
 "sup":[],"note":f"Biggest button: {pct(R['btn']['Pain Offering'])} army damage. Gem tier 5."},
{"key":"gem9:skill:Vulnerability","name":"Vulnerability","kind":"skill","spirit":None,"sub":"Right-click — on rares and bosses",
 "sup":[],"note":f"{pct(R['btn']['Vulnerability'])} army damage. Gem tier 7."},
]
json.dump(gems,open(f'{SRC}/gems.json','w'),ensure_ascii=False,indent=1)
json.dump(DESC,open(f'{SRC}/gem_descriptions.json','w'),ensure_ascii=False,indent=1)
gemNotes=[
f'<div class="note">▸ <b>Spirit budget</b> (example gear, {P["Spirit"]} Spirit): {exc_n} Boars {exc_sp*exc_n} → {BR["count"]} Brutes {BR["spirit"]} → Raging Spirits {RS["spirit"]} → Swarm {G["Ravenous Swarm"]["spirit"]} → Sniper {G["Skeletal Sniper"]["spirit"]} → Cleric {G["Skeletal Cleric"]["spirit"]} → Warrior 0 = <b>{P["Reserved"]} of {P["Spirit"]}</b>. Spare Spirit: {P["Spirit"]-P["Reserved"]}. The 520 needs all 6 charm slots empty (see ② Ascendancy). With 5 slots (480): 5 Boars + 1 Brute. With 4 slots (440): 4 Boars + 1 Brute.</div>',
'<div class="note alert">⚠ <b>Path of Building is behind on three 1.0 changes.</b> (1) Muster now counts only Undead kinds — PoB still uses the old rule, so it shows Muster doing nothing. (2) The spectre hidden damage bonus applies only to attacks in 1.0 — PoB still adds it to spell spectres (~3× too much). Your Boars attack, so they get it correctly. (3) 1.0 raised the charm-slot cap from 3 to 6 — PoB still stops at 3, so it shows <b>400 Spirit</b> and the army over budget; in game you have 520. This guide\'s numbers are measured with all three fixed.</div>',
'<div class="note">▸ <b>How the army was chosen:</b> every minion gem got an exhaustive search over the 14 best supports (all 5-gem combinations), ranked by damage per Spirit. Then every spectre and every mix of spectre copies and Brutes was scored with the build\'s full score (your survival, minion survival, damage): at 520 Spirit, <b>5 Diretusk Boars + 2 Brutes</b> scored best (4 Sun Clan Scavengers + 3 Brutes tie within 0.1% but cost a bind in Act 2 you then keep). Raging Spirits and the Swarm are one copy each.</div>',
f'<div class="note">▸ <b>Four buttons, measured:</b> E Flame Wall (Raging Spirits), W Pain Offering ({pct(R["btn"]["Pain Offering"])}), Q Shattering Roar ({pct(R["btn"]["Intimidate"])}), Right-click Vulnerability ({pct(R["btn"]["Vulnerability"])}). Also tested and dropped: every other curse (Despair, Elemental Weakness, Enfeeble, Temporal Chains: +5% at most), Blasphemy to auto-cast the curse (60 Spirit = 1½ fewer Brutes, net −3%), all marks and warcries, Bone and Soul Offering, Detonate Dead, and every Spirit buff (none adds minion damage).</div>',
'<div class="note">▸ <b>Gone in 1.0:</b> Bleed I–IV, Brutality III (now Pure Brutality), Cold/Fire/Lightning Penetration (now Elemental Penetration). Meat Shield lost on every minion; Hulking Minions only wins on the free Warrior.</div>']
asc=[["2","<b>Sacred Flow</b><br/><i>(via Flask Recovery)</i>","+40 Spirit for each <b>empty</b> charm slot, 6 slots max = <b>+240 Spirit</b> (Bijouborne belt 5 + Act 2 relic 1). Never equip a charm."],
["4","<b>Reactive Growth</b><br/><i>(via 2 × Elemental Resistances)</i>",f"10% less elemental damage taken, plus more per matching Adaptation. Measured {pct(R['asc']['Reactive Growth'][1])} EHP."],
["6","<b>Avatar of Evolution</b><br/><i>(via Elemental Resistances)</i>","5% of Physical taken as Fire, Cold and Lightning each; Adaptations last 5 s and are doubled. PoB can't model Adaptations — it reads only +0.4% EHP. Swap for <b>Wisdom of the Maji</b> if you run Bonded runes or idols."],
["8","<b>Turning of the Seasons</b><br/><i>(via Elemental Damage)</i>",f"10% of damage as an extra random element; enemies in your Presence have Exposure (−30% resistances). Measured {pct(R['asc']['Turning of the Seasons'][0])} army damage."]]
ascNotes=['<div class="note alert">⚠ <b>Never use charms.</b> Sacred Flow counts empty slots: +40 Spirit each, 6 max in 1.0. Your 6: <b>Act 2 Valley of the Titans</b> — place the Sun Clan and Kabala Clan relics on the Relic Altar: +1 charm slot (pick either bonus) · <b>Bijouborne</b> unique belt — its 1–3 charm-slot implicit (want 3) plus +2. No 3-roll Bijouborne yet: <b>Rune of Liberation</b> (+1 charm slot, socket it in the sceptre) tops you up. Other +slot sources you don\'t need once at 6: Hunter\'s Talisman (tree notable), Elevore helmet (costs your ES helmet). Ingenuity and Zerphi\'s Genesis no longer add slots.</div>',
'<div class="note lvl">▸ <b>Levelling:</b> points come from Trial of the Sekhemas and Trial of Chaos. Sacred Flow first — it\'s the most Spirit in the game for 2 points.</div>']
lev=[["Act 1","<b>None yet</b> — the Spectre gem arrives around character level 22 (Act 2). Sceptre Skeletal Warriors + Raging Spirits carry Act 1.","—"],
["Act 2","<b>Sun Clan Scavenger</b> — The Bone Pits (or Vastiri Outskirts) · skill 4 (spear throw)","222 DPS per Spirit, supported · 75 sp"],
["Act 3","<b>Diretusk Boar</b> — Chimeral Wetlands / Infested Barrens · skill 1 — <b>your spectre for good</b>; add copies as Spirit grows","226 per Spirit · 66 sp"],
["Act 4–6","Nothing beats the Boar — best later options: Tombshrieker (Act 5 Undercroft) 180, Zealous Excavator (Act 4) 157","—"]]
levNotes=['<div class="note lvl">▸ <b>How this was measured:</b> every spectre skill in the 1.0 game data with a campaign spawn location (633) on your tree and gear, then the best of each act with its best 5 supports (all combinations of the top 14) on the full build. Supported damage per Spirit: Diretusk Boar 226 · Sun Clan Scavenger 222 · Serpent Shaman 196 · Skeletal Brute 192 · Tombshrieker 180 · Excavator 157 · Vaal Guard 109. Acts 5–6 have only 30 monster types, all checked.</div>',
f'<div class="note lvl">▸ <b>Levelling army, act by act</b> (Spirit costs at full gem level; your Spirit grows with the campaign — Act 1 Freythorn King in the Mists +30, Act 2 Valley of the Titans relics +1 charm slot, Act 3 Azak Bog Ignagduk +30, Act 5 Blighted Crypt +40, plus Sacred Flow +40 per empty charm slot once you ascend): <b>Act 1</b> Skeletal Warriors (free from the sceptre) + Flame Wall on E → Raging Spirits ({RS["spirit"]}) at level 10 → Skeletal Sniper. <b>Act 2</b> Ascend (Sacred Flow) after Balbala/Trial of the Sekhemas; bind a <b>Sun Clan Scavenger</b> once you have the Spectre gem (~level 22); add Ravenous Swarm. <b>Act 3</b> bind a <b>Diretusk Boar</b> and drop the Scavenger; add more Boars as Spirit allows ({exc_sp} each) — {exc_n} by the end. <b>Act 4–5</b> Skeletal Brutes and Cleric at gem tier 13 (~level 52): 2 Brutes. Finished army = the table at the top of this page.</div>',
'<div class="note lvl">▸ <b>Early acts:</b> equip a <b>Skeletal Warrior sceptre</b> first — 100 Spirit and free Skeletal Warriors: Rattling (level 1), Lupine (12), Ochre (21), Devouring (33), Devotional (45), Aromatic (54), Hallowed (61). Other sceptres grant an aura instead (Discipline, Malice, Purities…): same Spirit, no Warriors. Put <b>Flame Wall</b> (Uncut 1) on E from the start, and add <b>Raging Spirits</b> as soon as you have it (tier 4) — corpse-free damage while you hold E. Brutes come at gem tier 13.</div>',
'<div class="note">▸ To bind a spectre, kill the monster and use the Spectre gem on its corpse; the skill number is the monster skill the spectre uses (shown in the gem). One Spectre gem is enough: each extra Boar is a copy that costs 66 Spirit, no new gem or corpse needed.</div>']
import collections
tree=[];rows=[l.rstrip('\n').split('\t') for l in open(TREELOG) if re.match(r'^\d+\t',l)]
prev=0;buf=collections.Counter();battr=0
def smalls(c,na):
    parts=[f"{k}{' ×'+str(v) if v>1 else ''}" for k,v in c.items()]
    if na: parts.append(f"{na} attribute")
    return ', '.join(parts)
for r in rows:
    pts=int(r[1]);na=int(r[4]);nodes=[x.split('=',1) for x in r[5].split(' || ')] if len(r)>5 and r[5] else []
    nots=[(n[1:],sd) for n,sd in nodes if n.startswith('*')]
    for n,sd in nodes:
        if not n.startswith('*'): buf[n]+=1
    battr+=na
    if not nots: continue
    main=' · '.join(f"<b>{html.escape(n)}</b> — {html.escape(sd.replace(' / ','; '))}" for n,sd in nots)
    extra=smalls(buf,battr)
    txt=main+(f'<br/><span class="sub">also: {html.escape(extra)}</span>' if extra else '')
    tree.append([f"<b>{prev+1}–{pts}</b>",f"{prev+1}–{pts}",txt]);prev=pts;buf=collections.Counter();battr=0
if buf or battr:
    tree.append([f"<b>{prev+1}–123</b>",f"{prev+1}–123",f"<b>Small nodes</b> — {html.escape(smalls(buf,battr))}"])
treeNotes=[f'<div class="note alert">⚠ <b>Attribute nodes:</b> the first <span class="aI">{NINT} → Int</span>, '+(f'the next <span class="aD">{NDEX} → Dex</span>, ' if NDEX else '')+f'the rest <span class="aS">Str</span>. Your gems need {P["ReqInt"]} Int and {P["ReqDex"]} Dex'+(' (your base Dex already covers it)' if not NDEX else '')+'.</div>',
f'<div class="note">▸ <b>How this tree was found:</b> one score for all of it — your survival weighted highest (Effective HP, biggest hit you survive, recovery per second), minion survival close behind (army damage × the share of time minions stay alive, so toughness stops paying once they survive), then army size, minion damage and Spirit (spare Spirit counts as extra Brutes). Resistances capped (gear\'s job). The search rebuilt the tree from scratch and from the v3.5 tree, then re-checked it on the final gear (5 Boars + 2 Brutes, 520 Spirit, Energy Shield shield) with block and shield nodes added to the search — removing each notable with its path and refilling with whatever scored best — every notable, keystone and ~2,000 small nodes within 8 points — until a full pass found nothing. Final: <b>{P["ES"]:,} ES, {P["Life"]:,} Life, {P["Spirit"]} Spirit</b>.</div>',
f'<div class="note">▸ <b>v3.16 shield re-check:</b> with the shield, the search swapped <b>Insightfulness</b> (mana regeneration) for <b>Wide Barrier</b> and its Shield Block path, and moved <b>Fleshcrafting</b>\'s points into Energy Shield and block: your EHP +28% (86,676 → {round(P["EHP"]):,}), army damage unchanged, minions about 20% less tough (Boar {round(G["Zealous Excavator"]["ehp"]):,} EHP). The score weighs your survival above theirs, and a full pass found nothing better.</div>',
f'<div class="note">▸ <b>Energy Shield, not Life — measured twice:</b> the full tree search ran with four gear sets of equal budget (Energy Shield won by 1.5–2.4×), then the finished tree was re-checked with realistic top rolls: your EHP <b>Energy Shield {round(P["EHP"]):,}</b> · Energy Shield + Life 68,689 · Life + Armour 40,779 — same army, same shield and belt. Sacred Flow, Ancient Aegis, Patient Barrier and the Int sceptre all scale ES.</div>',
f'<div class="note">▸ <b>Against v3.5 / v3.6</b> (same gear, capped resistances): your EHP <b>{round(P["EHP"]):,}</b> vs 40,612 (v3.5) and 35,379 (v3.6); front-line minion EHP <b>{round(M["SpecEHP"]):,}</b> (Boars) vs 3,143 and 18,272 (Brutes then). Raging Spirits {round(M["RSEHP"]):,} EHP.</div>',
'<div class="note">▸ <b>Notables PoB can\'t measure</b> (checked by hand): <b>Gravedigger</b> (1 pt off the tree, revive 15% faster + 2% Life per revive) and <b>Restless Dead</b> (2 pts, revive 25% faster) — take them if your front line still dies often, in place of the last small ES nodes. Skipped: <b>Hidden Hand / Endless Dance</b> (Puppet Master stacks only from Command skills — your one command has a 3 s cooldown), <b>Archon of Undeath</b> (15% chance per command), <b>Lust for Sacrifice</b> (needs two Offerings = a 5th button), <b>Commanding Rage</b> (11 pts away, needs Rage), <b>Necrotic Touch</b> (only stops enemy regeneration).</div>'
]
spam=f'''<p class="sub"><b>Which fire spell on E</b> — Raging Spirits spawn from every <b>Fire-tagged</b> spell you cast yourself. What matters: how many spirits it keeps up, and whether your mana keeps up. Each spell measured in PoB 1.0 at the <b>lowest gem level it can exist at</b> (an uncut gem of tier N makes a level-N gem; there is no lower). Your mana regeneration: <b>{P.get("ManaRegen",0):.0f}/s</b>. 1.0 rules: a fire <b>projectile</b> spawns 1 spirit where it hits; a fire <b>area</b> spell spawns 1 per 1.5 m of radius; never more than 2 per cast; each lasts {RSA['duration']:.1f} s, limit {RSA['limit']}.</p>
<table class="spam"><tr><th>Spell</th><th>Gem</th><th>Gem level</th><th>Casts/s</th><th>Spirits per cast</th><th>Mana/s</th><th>Clearing — spirits kept up</th><th>Bosses — spirits kept up</th><th>Look &amp; feel</th><th>Verdict</th></tr>
<tr><td data-label="Spell"><span><b>Flame Wall ✔ your spell (E)</b></span></td><td data-label="Gem"><span>Uncut 1 · zone 1+ · char 1</span></td><td data-label="Gem level"><span>1</span></td><td data-label="Casts/s"><span>1.0</span></td><td data-label="Spirits per cast"><span><b>2</b> — area spell, no target needed</span></td><td data-label="Mana/s"><span><b>10</b></span></td><td data-label="Clearing"><span><b>all {RSA['limit']}</b> — just hold E</span></td><td data-label="Bosses"><span><b>all {RSA['limit']}</b> — even before the boss is targetable</span></td><td data-label="Look & feel"><span>A wall of fire in front of you</span></td><td data-label="Verdict"><span><b>The pick for both.</b> Hold it. Casts while moving. Snipers\' arrows through the wall gain fire damage. Keep it at gem level 1.</span></td></tr><tr><td data-label="Spell"><span><b>Fireball</b></span></td><td data-label="Gem"><span>Uncut 3 · zone 7+ · char 6</span></td><td data-label="Gem level"><span>3</span></td><td data-label="Casts/s"><span>0.83</span></td><td data-label="Spirits per cast"><span>1 (on hit)</span></td><td data-label="Mana/s"><span>12</span></td><td data-label="Clearing"><span>~5 of {RSA['limit']}</span></td><td data-label="Bosses"><span>~5 of {RSA['limit']}</span></td><td data-label="Look & feel"><span>The classic — a big fireball</span></td><td data-label="Verdict"><span>In 1.0 its firebolt ring needs a Fire Infusion, so one hit = one spirit.</span></td></tr><tr><td data-label="Spell"><span>Ember Fusillade</span></td><td data-label="Gem"><span>Uncut 5 · zone 15+ · char 14</span></td><td data-label="Gem level"><span>5</span></td><td data-label="Casts/s"><span>2.5</span></td><td data-label="Spirits per cast"><span>1 per ember, where it lands</span></td><td data-label="Mana/s"><span>10</span></td><td data-label="Clearing"><span>~11 of {RSA['limit']}, in a rhythm</span></td><td data-label="Bosses"><span>~11 of {RSA['limit']}, cursor on the boss</span></td><td data-label="Look & feel"><span>Embers gather above you, then volley</span></td><td data-label="Verdict"><span>Can\'t be held: embers fly only after 1.3 s without casting, so it needs ~3 s on / 1½ s off. Fewer spirits, more effort.</span></td></tr><tr><td data-label="Spell"><span><b>Living Bomb</b></span></td><td data-label="Gem"><span>Uncut 3 · zone 7+ · char 6</span></td><td data-label="Gem level"><span>3</span></td><td data-label="Casts/s"><span>1.65</span></td><td data-label="Spirits per cast"><span>1, when the seed explodes</span></td><td data-label="Mana/s"><span>PoB can't read it</span></td><td data-label="Clearing"><span>Fine — packs die, seeds pop</span></td><td data-label="Bosses"><span>Slow — the seed waits for enough damage</span></td><td data-label="Look & feel"><span>Plants a fire seed in an enemy</span></td><td data-label="Verdict"><span>Unverified in game; spirits come late on bosses.</span></td></tr><tr><td data-label="Spell"><span><b>Tornado</b></span></td><td data-label="Gem"><span>Uncut 11 · zone 42+ · char 41</span></td><td data-label="Gem level"><span>11 (its lowest)</span></td><td data-label="Casts/s"><span>1.33</span></td><td data-label="Spirits per cast"><span>2 (3 m radius)</span></td><td data-label="Mana/s"><span><b>56</b></span></td><td data-label="Clearing"><span>Until mana runs out (~30 s)</span></td><td data-label="Bosses"><span>Until mana runs out</span></td><td data-label="Look & feel"><span>A whirling storm that drags packs in</span></td><td data-label="Verdict"><span>Can't exist below gem level 11; costs 56 mana/s against your {P.get('ManaRegen',0):.0f}.</span></td></tr><tr><td data-label="Spell"><span><b>Firestorm</b></span></td><td data-label="Gem"><span>Uncut 11 · zone 42+ · char 41</span></td><td data-label="Gem level"><span>11 (its lowest)</span></td><td data-label="Casts/s"><span>0.71</span></td><td data-label="Spirits per cast"><span>0–1 (1 m radius)</span></td><td data-label="Mana/s"><span>41</span></td><td data-label="Clearing"><span>Until mana runs out</span></td><td data-label="Bosses"><span>Until mana runs out</span></td><td data-label="Look & feel"><span>Meteors rain on the target area</span></td><td data-label="Verdict"><span>Costs more than you regenerate; tiny radius = few spirits.</span></td></tr></table>
<div class="note">▸ <b>Ruled out:</b> <b>Ball Lightning</b> (and any non-fire spell) — Raging Spirits triggers on <i>Fire Spells</i>, meaning the Fire <b>tag</b>; converting damage to fire doesn't add the tag, and no 1.0 support adds it to spells. <b>Volcano</b> erupts when you let go of the key (bad for constant holding). <b>Flameblast</b> explodes only on release. <b>Incinerate</b> runs on fuel from mana spent on <i>other</i> skills. <b>Elemental Weakness</b> costs 90+ mana/s. <b>Snap / Detonate Dead</b> need ignited targets or corpses. Fire spells from staves and wands (Solar Orb, Firebolt, Volatile Dead, Decompose…) need that weapon in your main hand — you'd lose the sceptre's 100 Spirit and Skeletal Warriors; wands can't go in the off-hand. The rest are other classes' ascendancy or lineage skills.</div>
<div class="note">▸ <b>Survivability while casting:</b> <b>Arcane Surge</b> (Uncut 1, optional) on Flame Wall — spending mana grants bursts of mana regeneration and cast speed. No 1.0 support gives Life or Energy Shield per cast; Lifetap pays with Life (bad with ~{P['Life']:,} Life). Vitality (life regen) and Clarity (mana regen) only fit persistent buffs like Raging Spirits, at the cost of one of its damage supports. <b>Spirits of Solerai</b> (Uncut 4) — a second summon from your fire spells — costs 30 Spirit; you have {P['Spirit']-P['Reserved']} spare.</div>'''
rot=f'''<div class="section-body"><p class="sub" style="margin-top:0">Four buttons: <b>E</b> Flame Wall (hold) · <b>W</b> Pain Offering · <b>Q</b> Shattering Roar · <b>Right-click</b> Vulnerability. Space stays your dodge-roll. Everything else runs by itself.</p>
<div class="two"><div><b>Mapping — 2 buttons</b><ol><li><b>Hold E</b> (Flame Wall) while you move — every cast summons 2 Raging Spirits, all {RSA['limit']} stay up. No target needed.</li><li><b>W</b> — Pain Offering on packs: {pct(R['btn']['Pain Offering'])} army damage.</li></ol></div>
<div><b>Bossing — all 4</b><ol><li><b>Q + W</b> to open — Intimidate ({pct(R['btn']['Intimidate'])}) and Pain Offering.</li><li><b>Right-click</b> — Vulnerability ({pct(R['btn']['Vulnerability'])}).</li><li><b>Hold E</b> — start before the boss is targetable; the walls summon spirits anyway. Keep holding between dodges.</li><li>Refresh <b>W</b> and <b>Q</b> when they drop.</li></ol></div></div>
<div class="note">▸ <b>Why Flame Wall and not Tornado?</b> Both are Fire spells and both spawn Raging Spirits. But Tornado's lowest possible gem level is 11, where holding it costs 56 mana a second — you regenerate {P.get("ManaRegen",0):.0f}, so you'd be out of mana in about 30 seconds. Flame Wall at gem level 1 costs 10 a second and summons 2 spirits every cast, so holding it keeps all {RSA['limit']} up. Full comparison of every fire spell: ① Gems, part 4. Q is <b>Shattering Roar</b> (your Brutes' command).</div>
<div class="note">▸ <b>Same button for clearing and bosses: hold E.</b> Flame Wall is a fire <b>area</b> spell, so every cast summons 2 Raging Spirits (the 1.0 maximum per cast) without hitting anything. At 1 cast a second that's 2 spirits a second, each lasting {RSA['duration']:.1f} s — all {RSA['limit']} stay up. On bosses, start before the boss becomes targetable. At the limit, new spirits replace the oldest, so holding non-stop wastes nothing but mana.</div>
<div class="note">▸ <b>Mana is not a problem:</b> gem level 1 costs 10 mana per cast; you regenerate {P['ManaRegen']:.0f}. Don't level Flame Wall — the spirits don't care, and level 11 costs 43 a cast.</div>
<div class="note alert">▸ <b>Check these in your first hours</b> — they are the only things PoB can't confirm for you: (1) the whole army fits your Spirit; (2) all four resistances at 75%; (3) holding E keeps ~{RSA['limit']} Raging Spirits up without your mana falling; (4) your Boars survive map bosses (if not: Ruby jewels with minion life, Gravedigger/Restless Dead); (5) import your own character into Path of Building (Import/Export → your account) once per act and compare ES, Spirit and resistances with the guide. If something is off, send Claude the numbers.</div>
<div class="note">▸ <b>Flasks:</b> drink the life flask when your front line is low too — its "Life Recovery to Minions" prefix heals them. Flasks can't remove ailments in 1.0 and you run no charms (each one costs 40 Spirit), so your ailment defence is Ailment Threshold from the tree (Natural Essence, Dampening Shield, Silent Guardian) — step out of ground effects and let Energy Shield recharge.</div>
<div class="note">▸ <b>Staying alive:</b> Energy Shield is your main pool ({P['ES']:,}); it recharges after a short pause in damage — step back for a second instead of trading hits. Let the Boars and Brutes walk in first — they are your front line (Boars {round(M['SpecEHP']):,} EHP each); Raging Spirits and swarms can't be targeted.</div>
</div>'''
st=R['stat']
def srow(i,army=True):
    m,a,e=st[i];v=a if army else e;return f"<li>{html.escape(m)} — {v:.2f}×</li>"
SP=[l.rstrip('\n').split('\t') for l in open('/home/claude/work/statprio.tsv')]
SP.sort(key=lambda r:-float(r[2]))
spr=''.join(f"<tr><td>{n+1}</td><td>{html.escape(r[1])}</td><td><b>{(float(r[2])-1)*100:+.1f}%</b></td><td>{(float(r[3])-1)*100:+.1f}%</td><td>{(float(r[4])-1)*100:+.1f}%</td><td>{(float(r[5])-1)*100:+.1f}%</td></tr>" for n,r in enumerate(SP) if float(r[2])>1.0001)
CPS=[l for l in open('/home/claude/work/checkpoints.txt') if l.startswith(('Checkpoint','FINAL'))]
cpr=''
for l in CPS:
    m=re.search(r'pts (\d+) \| Life (\d+) ES (\d+) Spirit (\d+)(?:/\d+)? EHP (\d+)',l)
    nm=l.split(' |')[0].replace('Checkpoint','Checkpoint ').replace('  ',' ')
    if m: cpr+=f"<tr><td data-label='Tree'><span><b>{html.escape(nm.split(' - ')[0])}</b></span></td><td data-label='Passive points'><span>{m.group(1)}</span></td><td data-label='Energy Shield'><span>{int(m.group(3)):,}</span></td><td data-label='Life'><span>{int(m.group(2)):,}</span></td><td data-label='Your EHP'><span>{int(m.group(5)):,}</span></td></tr>"
WHAT={'lvl':'Every minion gets a level: hits harder <i>and</i> has more life. Sceptre, amulet, helmet.',
 'esinc':'More Energy Shield = more damage you can take. Body, helmet, gloves, boots, shield, jewels.',
 'rech':'Energy Shield starts refilling sooner and refills faster. The bar isn\'t bigger, so "You survive more" shows —, but recovering between hits counts in Overall.',
 'mdmg':'Minions hit harder. Jewels and tree.',
 'esflat':'Same as above, as a flat number on armour pieces.',
 'mlife':'Minions have more life — they die less, so they keep fighting.',
 'mres':'Minions take less fire/cold/lightning damage. Jewels.',
 'mspd':'Minions attack faster = more damage. Jewels.',
 'str':'Strength gives a little Life. Rings, belt.',
 'spirit':'Spirit = how many minions you can have. +30 is half a Boar.',
 'maxres':'Raises the 75% resistance cap — rare, on shields and some body armours.',
 'mchaos':'Minions take less chaos damage. Jewels.',
 'life':'Life matters little: Energy Shield is your main pool.',
 'manareg':'Worth nothing now: you already regenerate enough to hold E.'}
spr=''
top=max(float(r[2]) for r in SP)-1
for n,r in enumerate(SP):
    ov=float(r[2])-1
    if ov<0.0001: continue
    bar=f"<span style='display:inline-block;height:.55em;width:{max(4,round(100*ov/top))}px;background:#8a6fae;border-radius:3px;margin-right:.4em;vertical-align:middle'></span>"
    cell=lambda x:(f"{(float(x)-1)*100:+.0f}%" if abs(float(x)-1)>0.0005 else '—')
    spr+=f"<tr><td data-label='Rank'><span><b>{n+1}</b></span></td><td data-label='Stat'><span><b>{html.escape(r[1])}</b></span></td><td data-label='Overall'><span>{bar}<b>{ov*100:+.0f}%</b></span></td><td data-label='Minions hit harder'><span>{cell(r[3])}</span></td><td data-label='You survive more'><span>{cell(r[4])}</span></td><td data-label='Minions survive more'><span>{cell(r[5])}</span></td><td data-label='In plain words'><span>{WHAT.get(r[0],'')}</span></td></tr>"
stat=f"""<div class="section-body"><p class="sub" style="margin-top:0"><b>Use this</b> when you found an item and want to know if it's better. This list ranks every stat this build cares about — <b>#1 is the most useful</b>.</p>
<div class="note"><b>Before anything:</b> all four resistances (fire, cold, lightning, chaos) at <b>75%</b>. A missing resistance is worth more than anything in this list. Then use the list.</div>
<div class="note"><b>How to read a row.</b> Each row answers: <i>"If I add this much of the stat to the finished character, how much better does it get?"</i><br>
<b>Overall</b> — one number that mixes everything, weighted the way you asked: <b>you staying alive counts most</b>, your minions staying alive next, then damage and Spirit. Bigger bar = better.<br>
<b>Minions hit harder / You survive more / Minions survive more</b> — the same change split into its three parts. "—" = no effect on that part.</div>
<table class="spam"><tr><th>#</th><th>Stat</th><th>Overall</th><th>Minions hit harder</th><th>You survive more</th><th>Minions survive more</th><th>In plain words</th></tr>{spr}</table>
<div class="note"><b>Comparing two items, step by step:</b><ol style="margin:.3em 0 0 1.2em;padding:0"><li>If one item drops a resistance below 75% and the other doesn't — the other one wins. Stop.</li><li>Find each item's stats in the list above.</li><li>The item with more stats near the <b>top</b> wins. Roughly add the Overall %s, scaled to the item's numbers (an item with +50 ES is about half the "+100 to maximum Energy Shield" row).</li></ol>Unsure? Paste both items into Path of Building (Items tab → Create custom) and look at the EHP and minion DPS numbers.</div>
<div class="note"><b>Words used here:</b><br>
<b>Energy Shield (ES)</b> — a second health bar on top of Life. It takes damage first and refills by itself a few seconds after you stop getting hit. It's your main defence.<br>
<b>EHP (Effective HP)</b> — how much damage you can take before dying, counting Energy Shield, Life, resistances and block together. The higher, the safer.<br>
<b>Spirit</b> — the budget for your minions. Every minion costs Spirit; more Spirit = a bigger army.<br>
<b>Minion levels</b> — +1 level to every minion skill gem you use. Levels make minions stronger and tougher.<br>
<b>Resistances</b> — less damage from fire, cold, lightning and chaos. 75% is the normal maximum.<br>
<b>Block</b> — a chance to stop a hit completely. Comes from your shield.</div>
</div>"""
checkpoints=f"""<h3 class="subh">Am I on track? — tree checkpoints</h3><p class="sub">The PoB code has 5 versions of your tree: Checkpoint 1–4 and FINAL (Tree tab in PoB → dropdown at the bottom). Switch to the next one when you have that many passive points. The table shows what each tree gives on the <b>finished</b> gear at level 95. While levelling, your gear is weaker, so your numbers will be lower — what matters is that they climb like this.</p>
<table class="spam"><tr><th>Tree</th><th>Passive points</th><th>Energy Shield</th><th>Life</th><th>Your EHP</th></tr>{cpr}</table>
<div class="note">▸ All numbers measured in Path of Building 1.0 on the finished tree with the example gear (realistic top rolls) and resistances at 75%: Spirit {P['Spirit']}, Energy Shield {P['ES']:,}, Life {P['Life']:,}, EHP {round(P['EHP']):,}.</div>"""
gear=('<div class="note"><b>Upgrade order — which slot first.</b> Each step measured on its own in PoB 1.0 against the example gear. Resistances at 75% come before all of it.<ol style="margin:.4em 0 0 1.2em;padding:0">'
 '<li><b>Off-hand: a rare Energy Shield shield</b> (Armour/Energy Shield crest shield) — <b>more than doubles your EHP</b> (50,045 without it → 111,118) from Energy Shield and block. Cheap, and the biggest gain in the guide — already in the example gear and PoB code. You never press its Raise Shield skill; block works on its own.</li>'
 '<li><b>Body: Silks of Veneration</b> (unique) — <b>+30% your EHP</b> (its Energy Shield also reduces elemental damage) and +30–50 Spirit = one more Brute (+5% army).</li>'
 '<li><b>Belt: Bijouborne</b> (unique) — with the Act 2 slot = 6 empty charm slots = 520 Spirit. A rare 3-slot belt gives 440 Spirit: 4 Boars + 1 Brute (about −15% army). Add a Rune of Liberation to the sceptre to reach 480 meanwhile.</li>'
 f'<li><b>+Level of all Minion Skills</b> — sceptre (up to +4), amulet (+3), helmet (+2): each level {float([r for r in SP if r[0]=='lvl'][0][3]):.2f}× army and tougher minions. The best rare stat in the game for you (#1 in part 3 below).</li>'
 '<li><b>Energy Shield</b> on helmet, gloves and boots, then <b>Spirit</b> on amulet and sceptre.</li></ol></div>'
 '<div class="note"><b>Uniques — buy in this order:</b> <b>1. Silks of Veneration</b> body (+30% your EHP, +1 Brute) · <b>2. Bijouborne</b> belt (+80 Spirit over a rare belt = one more Boar and Brute). That\'s the whole list. Measured and <b>not</b> worth it here: Prism Guardian (+50 Spirit, but 21% less EHP than a rare shield) · Carrion Call focus (no block: half the EHP of a shield) · Gloamgown, Enfolding Dawn, Necromantle, Pariah\'s Embrace bodies (−15% to −27% your EHP) · Sacrosanctum (−10% EHP for +1% army) · Bones of Ullr boots (+15% army for −24% EHP) · Elevore, Alpha\'s Howl helmets (lose your ES helmet) · Ligurium Talisman (±0) · Dark Defiler, Font of Power, Sylvan\'s Effigy sceptres (−23% to −32% army: no minion levels) · staves and two-handers (lose the sceptre\'s Warrior and the shield).</div>')
d=json.load(open(f'{SRC}/checklist_data.json'))
GN={'Zealous Excavator':('Diretusk Boar (spectre)','Main army — tanky melee front line','Act 3 (bind), copies as Spirit grows'),'Skeletal Brute':('Skeletal Brute','Front line + Q Shattering Roar + Muster kind','Gem tier 13 — char 52 (Act 4–5)'),'Raging Spirits':('Raging Spirits','Fire damage from every fire spell you cast','Gem tier 4 — char 10 (Act 1)'),'Ravenous Swarm':('Ravenous Swarm','Swarm that can\'t be targeted','Gem tier 4 — char 10 (Act 1)'),'Skeletal Sniper':('Skeletal Sniper','Ranged damage + Muster kind','Gem tier 1 — from the start'),'Skeletal Warrior':('Skeletal Warrior','Free melee from the sceptre + Muster kind','Sceptre — from the start'),'Skeletal Cleric':('Skeletal Cleric','Heals and buffs minions + Muster kind','Gem tier 13 — char 52 (Act 4–5)')}
ORD=['Zealous Excavator','Skeletal Brute','Raging Spirits','Ravenous Swarm','Skeletal Sniper','Skeletal Warrior','Skeletal Cleric']
def arow(k):
    g=G[k];n,role,when=GN[k];cnt=RSA['limit'] if k=='Raging Spirits' else g['count']
    tot=g['dps']*cnt
    return f"<tr><td data-label='Minion'><span><b>{n}</b></span></td><td data-label='How many'><span>{'up to ' if k=='Raging Spirits' else ''}{cnt}</span></td><td data-label='Spirit'><span>{g['spirit']}</span></td><td data-label='Damage'><span>{f0(tot) if tot else '—'}</span></td><td data-label='Toughness'><span>{f0(g.get('ehp',0))} EHP each</span></td><td data-label='Role'><span>{role}</span></td><td data-label='When'><span>{when}</span></td></tr>"
armytbl=f"<div class='army-wrap'><p class='sub' style='margin-top:0'><b>Your army</b> at the end of the guide (example gear, level 95) — total <b>{f0(R['army'])}</b> damage per second, <b>{P['Reserved']} of {P['Spirit']}</b> Spirit:</p><table class='spam'><tr><th>Minion</th><th>How many</th><th>Spirit</th><th>Damage/s (all)</th><th>Toughness</th><th>Role</th><th>When you get it</th></tr>"+''.join(arow(k) for k in ORD)+"</table></div>"
minionNotes=[gemNotes[0],gemNotes[2],gemNotes[1],gemNotes[4]]
skillNotes=[gemNotes[3]]
d.update(titles={"①":"GEM LOADOUT","②":"ASCENDANCY","③":"SPECTRES BY ACT","④":"PASSIVE TREE","⑤":"GEAR TARGETS","⑥":"HOW TO PLAY","⑦":"STAT PRIORITY"},asc=asc,ascNotes=ascNotes,gems=[],gemNotes=minionNotes,skillNotes=skillNotes,army=armytbl,spam=spam,checkpoints=checkpoints,lev=lev,levNotes=levNotes,tree=tree,treeNotes=treeNotes,gear=gear,rot=rot,stat=stat)
json.dump(d,open(f'{SRC}/checklist_data.json','w'),ensure_ascii=False,indent=1)
def slot(name,rows):
    return '<div class="slot"><div class="sh">'+name+'</div><table><colgroup><col style="width:15%"/><col style="width:4%"/><col style="width:41%"/><col/></colgroup>'+''.join(f'<tr><td><span class="pri" style="background:{c[0]};color:{c[1]}">{p}</span></td><td>{a}</td><td><b>{s}</b></td><td class="why">{w}</td></tr>' for (p,a,s,w) in rows for c in [PRI[p]])+'</table></div>'
PRI={"ARMY SIZE":("#E8D5F0","#4a1a5c"),"DAMAGE":("#D6E4F0","#1a3a5c"),"YOUR EHP":("#FBE3E3","#7a1a1a"),"UTILITY":("#F5F0E1","#6b5a4a")}
lv=f"{st[0][1]:.2f}×"; es=f"{st[4][2]:.2f}×"; res=f"{st[7][2]:.2f}×"; sp=f"{st[1][1]:.2f}×"; md=f"{st[2][1]:.2f}×"
frag=('<div class="legend"><b>Priority:</b> <span class="pri" style="background:#E8D5F0;color:#4a1a5c">ARMY SIZE</span> <span class="pri" style="background:#D6E4F0;color:#1a3a5c">DAMAGE</span> <span class="pri" style="background:#FBE3E3;color:#7a1a1a">YOUR EHP</span> <span class="pri" style="background:#F5F0E1;color:#6b5a4a">UTILITY</span> · <b>P</b> prefix · <b>S</b> suffix — multipliers measured in PoB 1.0 on the finished tree.</div>'
'<div class="note lvlnote">▸ <b>While levelling:</b> resistances first (cap 75%), then Spirit and minion levels, then Energy Shield once the tree\'s ES block is in (~point 28). Rows in each slot are in priority order: <b>1</b> first.</div>'
+slot('#1 Off-hand — Shield',[("YOUR EHP","P","1. % increased Armour and Energy Shield (up to 110%) + max Energy Shield","Biggest single EHP gain on this build"),("YOUR EHP","S","2. % increased Block chance (up to 30%)","Block stops whole hits — boss slams included"),("YOUR EHP","S","3. Resistances / +1–2% max resistances","")])
+slot('#2 Body Armour',[("YOUR EHP","S","0. Resistances","Cap all four at 75% first"),("YOUR EHP","P","1. +# max ES (up to +96) and % ES (up to 110%)",f"+100 ES = {es}; Silks of Veneration beats any rare"),("ARMY SIZE","P","2. +# to Spirit (up to +61)",f"+30 = {sp}")])
+slot('#3 Belt',[("ARMY SIZE","—","1. Bijouborne: Has 3 Charm Slot (implicit) + Has +2 Charm Slots","With the Act 2 slot = 6 slots = +240 Spirit through Sacred Flow"),("YOUR EHP","—","2. Rare instead: 3 Charm Slots + resistances","440 Spirit; add Rune of Liberation in the sceptre for 480")])
+slot('#4 Sceptre',[("ARMY SIZE","—","0. Base: a Skeletal Warrior sceptre","Rattling (level 1), Lupine (12), Ochre (21), Devouring (33), Devotional (45), Aromatic (54), Hallowed (61) — other bases grant an aura, not Warriors"),("DAMAGE","S","1. +# to Level of all Minion Skills (up to +4)",f"{lv} per level"),("ARMY SIZE","P","2. % increased Spirit (up to 65%)","More Spirit = more Boars (66 each)"),("UTILITY","S","3. % increased Mana Regeneration","Only if your mana runs dry")])
+slot('#5 Amulet',[("DAMAGE","S","1. +# to Level of all Minion Skills (up to +3)",f"{lv} per level"),("ARMY SIZE","P","2. +# to Spirit (up to +50)",f"+30 Spirit = {sp}"),("YOUR EHP","S","3. Resistances","")])
+slot('#6 Helmet',[("DAMAGE","S","1. +# to Level of all Minion Skills (up to +2)",f"{lv} per level"),("YOUR EHP","P","2. +# max Energy Shield / % ES","Ruinic Helm turns helmet Armour into ES too"),("YOUR EHP","S","3. Resistances","")])
+slot('#7 Gloves · Boots',[("YOUR EHP","S","0. Resistances","Cap all four at 75% first"),("YOUR EHP","P","1. +# max Energy Shield / % ES",""),("UTILITY","S","2. Movement Speed (boots)","Moving is dodging")])
+slot('#8 Rings',[("YOUR EHP","S","1. Resistances","Rings are your resistance fixers"),("UTILITY","S","2. +Int / +Dex","+Int lets more attribute nodes go to Strength"),("UTILITY","S","3. % increased Mana Regeneration","")])
+slot('Flasks (life + mana)',[("UTILITY","P","1. Life flask: Grants 75–80% of Life Recovery to Minions","Heals your Boars and Brutes when you drink — you have only ~1,400 Life yourself"),("UTILITY","P","2. % of Recovery applied Instantly",""),("UTILITY","S","3. % increased Charges gained / reduced Charges per use","1.0 flasks can't roll ailment immunities — those moved to charms"),("UTILITY","—","Mana flask","Optional: mana regeneration covers Flame Wall")])
+slot('Jewels',[("YOUR EHP","P","1. Sapphire: % increased maximum Energy Shield (18%)","2.1% your EHP — best prefix"),("DAMAGE","S","2. Sapphire: Minions have 4% increased Attack and Cast Speed","3.0% army — best suffix"),("DAMAGE","P","3. Sapphire: Minions deal 12% increased Damage","2.9% army"),("UTILITY","S","4. Sapphire: Minions have +12% to Chaos Resistance or +all Elemental Resistances","Your minions sit at 0% chaos and below cap on fire"),("UTILITY","S","5. Ruby instead: minion Life / Physical Damage Reduction","If Brutes still die: +6–7% minion EHP each")]))
open(f'{SRC}/gear_targets_fragment.html','w').write(frag)
t=open(f'{SRC}/checklist_template.html').read()
rep=[]
for a,b in rep:
    if a not in t: print('MISSING',a[:70])
    t=t.replace(a,b)
t=re.sub(r'Final tree, 4 levelling checkpoints \(.*?\)[^<]*','Final tree, 4 levelling checkpoints (tree dropdown) and the full gem loadout. Gear is an example — replace it.',t)
open(f'{SRC}/checklist_template.html','w').write(t)
import shutil;shutil.copy('/home/claude/work/PoB_code.txt',f'{SRC}/../PoB_code.txt')
print('ok',len(tree),'phases')
