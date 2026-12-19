import json,os
H=os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','source')
SKD={"Raging Spirits":4,"Ember Fusillade":5,"Flame Wall":1,"Skeletal Brute":13,"Ravenous Swarm":4,"Skeletal Sniper":1,"Skeletal Cleric":13,"Pain Offering":5,"Vulnerability":7,"Summon Spectre":7,"Skeletal Arsonist":3}
CHAR={1:1,2:3,3:6,4:10,5:14,6:18,7:22,8:26,9:31,10:36,11:41,12:46,13:52}
SAREA={1:1,2:4,3:7,4:11,5:15,6:19,7:23,8:27,9:32,10:37,11:42,12:47,13:53}
TIER={"Bidding II":4,"Master's Will":5,"Fire Penetration II":5,"Sacrificial Lamb II":3,"Muster":3,"Feeding Frenzy II":4,"Concentrated Area":1,"Controlled Destruction":1,"Chaos Attunement":3,"Elemental Penetration":2,"Fire Attunement":1,"Rapid Attacks II":4,"Pure Brutality":5,"Heavy Swing":4,"Heft":5,"Elemental Army":1,"Minion Mastery":5,"Lightning Attunement":1,"Elemental Armament II":2,"Hulking Minions":4}
UAREA={1:1,2:16,3:33,4:45,5:55}
p=os.path.join(H,'gems.json');g=json.load(open(p))
for x in g:
    n=x['name']
    if n=="Skeletal Warrior":
        x['lv']='from sceptre'; x['lvtip']='Not a gem drop: every Sceptre grants it (implicit "Grants Skill: Skeletal Warrior Minion"), so you have it at character level 1.'
    else:
        tr=SKD[n]
        x['lv']=f'Uncut {tr} · zone {SAREA[tr]}+ · char {CHAR[tr]}'
        x['lvtip']=f'Tier {tr} skill gem: cut it from an Uncut Skill Gem of level {tr} or higher. Those start dropping in zones of area level {SAREA[tr]}+. Equipping it needs character level {CHAR[tr]}.'+(' (Spectre tier from the 1.0 patch notes — the gem is not in PoB\'s data yet.)' if n=="Summon Spectre" else '')
    for s in x['sup']:
        while len(s)<8: s.append(None)
        tr=TIER[s[0]]
        s[6]=f'Uncut {tr} · zone {UAREA[tr]}+'
        s[7]=f'Tier {tr} support: cut it from an Uncut Support Gem of level {tr} or higher, which start dropping in zones of area level {UAREA[tr]}+. Supports have no character level requirement.'
json.dump(g,open(p,'w'),ensure_ascii=False,indent=1)
p=os.path.join(H,'checklist_data.json');d=json.load(open(p))
d['gemNotes']=[x for x in d['gemNotes'] if 'Small "Lv" tags' not in x and 'How to read the small tags' not in x]
d['gemNotes'].append('<div class="note">▸ <b>How to read the small tags.</b> <b>Uncut 4</b> = the level of Uncut Gem you need to cut this gem (its tier). <b>zone 11+</b> = the area level where that Uncut Gem starts dropping (the zone level, not your level). <b>char 10</b> = the character level you need to equip a skill gem. Support gems show only the first two: they have no character level requirement. Drop levels: poe2wiki uncut gem table; gem tiers: PoE2 1.0 game data in Path of Building.</div>')
d['skillNotes']=[x for x in d.get('skillNotes',[]) if 'How to read the small tags' not in x]+['<div class="note">▸ <b>Tags:</b> <b>Uncut N</b> = Uncut Gem level needed · <b>zone N+</b> = area level where it starts dropping · <b>char N</b> = character level to equip.</div>']
json.dump(d,open(p,'w'),ensure_ascii=False,indent=1)
