import os
"""Build index.html (the live page) from the template + data. Run from the repo root:
   python3 dev/source/build_index.py
For each release, edit the version in checklist_template.html (<title> and the hero '.ver' line)."""
import json, os, re
H=os.path.dirname(os.path.abspath(__file__))
rd=lambda *p: open(os.path.join(H,*p),encoding='utf-8').read()
t=rd('checklist_template.html')
d=json.loads(rd('checklist_data.json'))
d['gems']=json.loads(rd('gems.json'))                      # structured gem loadout (keys must stay stable)
frag=rd('gear_targets_fragment.html')
i=frag.find('<div class="slot">')
d['gearTargets']=frag[:i]+'<div class="slots">'+frag[i:]+'</div>'
gn=[n for n in re.findall(r'<div class="note[^"]*">.*?</div>',d['gear'],re.S) if 'While levelling' not in n]
d['gearNotes']='<div class="notes" style="margin-top:0;margin-bottom:12px">'+''.join(gn)+'</div>'
d['pob']=rd('..','PoB_code.txt').strip()
d['league']=rd('..','LEAGUE_START.md')
d['harness']=sorted(f for f in os.listdir(os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','pob_harness')) if not f.startswith('.'))
d['desc']=json.loads(rd('gem_descriptions.json'))             # in-game gem descriptions (tooltips)
out=t.replace('__BOSS__',rd('boss_sections.html')).replace('__DATA__',json.dumps(d,ensure_ascii=False).replace('</','<\\/'))
open(os.path.join(H,'..','..','index.html'),'w',encoding='utf-8').write(out)
print('index.html written',len(out))

# bosses.html: old link target — now just forwards to the Boss guide tab
open(os.path.join(H,'..','..','bosses.html'),'w',encoding='utf-8').write('<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><meta http-equiv="refresh" content="0; url=index.html#bosses"><title>MinionGuide — Boss guide</title></head><body><a href="index.html#bosses">Boss guide</a></body></html>\n')
print('bosses.html (redirect) written')
