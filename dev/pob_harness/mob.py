import sys
from playwright.sync_api import sync_playwright
tag=sys.argv[1]
with sync_playwright() as p:
    b=p.chromium.launch(executable_path='/usr/bin/google-chrome',args=['--no-sandbox'])
    ctx=b.new_context(viewport={'width':390,'height':844},device_scale_factor=2,is_mobile=True,has_touch=True)
    pg=ctx.new_page(); errs=[]; pg.on('pageerror',lambda e: errs.append(str(e)))
    def shot(n):
        w=pg.evaluate("document.documentElement.scrollWidth")
        pg.screenshot(path=f'/home/claude/work/m_{tag}_{n}.png'); print(n,'scrollWidth',w)
    pg.goto('http://localhost:8765/index.html#gems'); pg.wait_for_timeout(700); shot('top')
    pg.evaluate("window.scrollTo(0,700)"); pg.wait_for_timeout(100); shot('gems')
    for s in ['gems','tree','gear','rotation','asc']:
        pg.evaluate(f"document.querySelector('#nav a[href=\"#{s}\"]').click()"); pg.wait_for_timeout(200); pg.evaluate("window.scrollTo(0,500)"); shot(s)
    pg.evaluate("document.getElementById('tabBoss').click()"); pg.wait_for_timeout(200)
    pg.evaluate("document.querySelector('#bossNav a[href=\"#b-act5\"]').click()"); pg.wait_for_timeout(200)
    pg.evaluate("document.querySelector('#b-act5 details.boss').open=true"); pg.evaluate("window.scrollTo(0,300)"); shot('boss')
    print('errors',errs); b.close()
