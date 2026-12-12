import json,os
H=os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','source')
SK={"Summon Spectre":"Lv 22","Raging Spirits":"Lv 10","Ember Fusillade":"Lv 14","Skeletal Brute":"Lv 52","Ravenous Swarm":"Lv 10","Skeletal Sniper":"Lv 1","Skeletal Warrior":"Lv 1","Skeletal Cleric":"Lv 52","Pain Offering":"Lv 14","Vulnerability":"Lv 22","Detonate Dead":"Lv 22"}
TIER={"Muster":3,"Feeding Frenzy II":4,"Concentrated Area":1,"Controlled Destruction":1,"Chaos Attunement":3,"Elemental Penetration":2,"Fire Attunement":1,"Rapid Attacks II":4,"Pure Brutality":5,"Heavy Swing":4,"Heft":5,"Elemental Army":1,"Minion Mastery":5,"Lightning Attunement":1,"Elemental Armament II":2,"Hulking Minions":4}
AREA={1:1,2:16,3:33,4:45,5:55}
p=os.path.join(H,'gems.json');g=json.load(open(p))
for x in g:
    x['lv']=SK[x['name']]
    for s in x['sup']:
        while len(s)<6: s.append(None)
        s[6:]=['~Lv '+str(AREA[TIER[s[0]]])]
json.dump(g,open(p,'w'),ensure_ascii=False,indent=1)
p=os.path.join(H,'checklist_data.json');d=json.load(open(p))
N='<div class="note">▸ <b>Small "Lv" tags</b> = the earliest character level you can use a gem. Skill gems: the level the gem\'s tier requires (an Uncut Skill Gem of that level must drop first). Supports (~): the area level where that tier of Uncut Support Gem starts dropping (1 / 16 / 33 / 45 / 55 for tiers 1–5, pre-1.0 data — Acts 5–6 may shift it).</div>'
if not any('Small "Lv" tags' in x for x in d['gemNotes']): d['gemNotes'].append(N)
json.dump(d,open(p,'w'),ensure_ascii=False,indent=1)
