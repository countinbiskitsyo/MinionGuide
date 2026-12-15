from playwright.sync_api import sync_playwright
with sync_playwright() as p:
    b=p.chromium.launch(executable_path='/usr/bin/google-chrome',args=['--no-sandbox'])
    pg=b.new_page(viewport={'width':2560,'height':1400}); pg.goto('http://localhost:8765/index.html'); pg.wait_for_timeout(700)
    out=[]
    for s in ['gems','asc','tree','gear','rotation']:
        pg.evaluate(f"document.querySelector('#nav a[href=\"#{s}\"]').click()"); pg.wait_for_timeout(150)
        out.append('#### '+s+'\n'+pg.inner_text('#'+s))
    open('/home/claude/work/guide_text.txt','w').write('\n\n'.join(out)); b.close()
