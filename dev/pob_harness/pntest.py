import json
from playwright.sync_api import sync_playwright
def doc(*blocks): return {"type":"doc","content":list(blocks)}
def para(t): return {"type":"paragraph","content":[{"type":"text","text":t}]}
def head(t): return {"type":"heading","attrs":{"level":2},"content":[{"type":"text","text":t}]}
def ul(*ts): return {"type":"bulletList","content":[{"type":"listItem","content":[para(t)]} for t in ts]}
def post(i,title,content,ts=1766500000): return {"id":i,"title":title,"type":"patch_notes","createTime":ts,"tags":["patch-notes"],"content":content}
OLD=[post(100,"1.0.0 Hotfix 3",doc(para("Fixed crash."))),post(101,"1.0.1 Patch Notes",doc(para("old")))]
NEW=[post(103,"1.0.1b Hotfix",json.dumps(doc(head("Skill Changes"),ul("Skeletal Sniper's Gas Arrow now deals 20% less damage.","Ravenous Swarm can now be supported by Feeding Frenzy again.","Rapid Shot mana cost reduced."),{"type":"paragraph","content":[{"type":"text","text":"Minions now have 10% more life."},{"type":"hardBreak"},{"type":"text","text":"Fixed a typo in a crossbow tooltip."}]}))),
     post(102,"1.0.1a Hotfix",doc(para("Fixed a crash in the Ziggurat."),ul("Improved trade UI performance."))),*OLD]
state={"mode":"old","hits":0}
def handle(route):
    state["hits"]+=1
    body={"old":{"ok":True,"json":{"data":OLD}},"new":{"ok":True,"json":{"data":NEW}},"err":{"ok":False,"error":"upstream 503"}}[state["mode"]]
    route.fulfill(status=200,headers={"access-control-allow-origin":"*","content-type":"application/json"},body=json.dumps(body))
with sync_playwright() as p:
    b=p.chromium.launch(executable_path='/usr/bin/google-chrome',args=['--no-sandbox'])
    ctx=b.new_context(viewport={'width':2560,'height':1400},permissions=['clipboard-read','clipboard-write'])
    ctx.add_init_script("window.__PN_DELAY__=200")
    ctx.route("https://mirrorfilter-patchnotes.adamandlisag.workers.dev/**",handle)
    pg=ctx.new_page();errs=[];pg.on('pageerror',lambda e:errs.append(str(e)))
    def load(): pg.goto('http://localhost:8765/index.html');pg.wait_for_timeout(1200)
    load(); print('1 first run: hits',state["hits"],'| seen',pg.evaluate("localStorage.getItem('mg-pn-seen')"),'| hdr',pg.inner_text('#pnVer'),'| toast',pg.inner_text('#toast'),'| banner hidden',pg.is_hidden('#pnBanner'))
    print('  keywords',len(pg.evaluate("Object.keys(Object.fromEntries(window.__PN__.items))")))
    state["mode"]="new"; load(); print('2 throttled: hits',state["hits"],'banner hidden',pg.is_hidden('#pnBanner'))
    pg.evaluate("localStorage.removeItem('mg-pn-last')"); load()
    print('3 new posts: hits',state["hits"],'| banner',pg.inner_text('#pnBanTxt'),'| hdr',pg.inner_text('#pnVer'),'| amber',pg.evaluate("document.getElementById('pnVer').classList.contains('amber')"))
    pg.screenshot(path='pn_banner_d.png')
    pg.click('#pnBanReview');pg.wait_for_timeout(300);pg.screenshot(path='pn_dlg_d.png')
    print('  dialog posts',pg.locator('#pnDlg .pnpost').count(),'| lines',[l.inner_text().replace('\n',' | ') for l in pg.locator('#pnDlg li').all()])
    print('  no-match post shows:', 'Nothing in this post' in pg.inner_text('#pnDlg'))
    pg.click('#pnCopy');pg.wait_for_timeout(300);print('  CLIPBOARD:\n'+pg.evaluate("navigator.clipboard.readText()"))
    pg.click('#pnRead');pg.wait_for_timeout(200);print('4 mark read: seen',pg.evaluate("localStorage.getItem('mg-pn-seen')"),'| hdr',pg.inner_text('#pnVer'),'| amber',pg.evaluate("document.getElementById('pnVer').classList.contains('amber')"))
    pg.click('#pnClose')
    pg.click('#pnVer');pg.uncheck('#pnOn');pg.click('#pnClose');h=state["hits"]
    pg.evaluate("localStorage.removeItem('mg-pn-last');localStorage.setItem('mg-pn-seen','100')"); load()
    print('5 watch off: new fetches',state["hits"]-h,'| hdr',pg.inner_text('#pnVer'),'| banner hidden',pg.is_hidden('#pnBanner'))
    state["mode"]="err"; pg.click('#pnVer'); pg.click('#pnCheck'); pg.wait_for_timeout(500)
    print('6 error: stat',pg.inner_text('#pnStat'),'| on',pg.is_checked('#pnOn'))
    state["mode"]="new"; pg.click('#pnCheck'); pg.wait_for_timeout(500); print('7 recheck: posts',pg.locator('#pnDlg .pnpost').count())
    print('errors',errs)
    m=ctx.new_page();m.set_viewport_size({'width':390,'height':844});m.goto('http://localhost:8765/index.html');m.wait_for_timeout(800)
    print('mobile sw',m.evaluate('document.documentElement.scrollWidth'));m.screenshot(path='pn_hdr_m.png')
    m.click('#pnVer');m.wait_for_timeout(300);m.screenshot(path='pn_dlg_m.png');print('mobile dlg sw',m.evaluate('document.documentElement.scrollWidth'))
    b.close()
