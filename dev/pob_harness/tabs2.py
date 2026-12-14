from playwright.sync_api import sync_playwright
with sync_playwright() as p:
    b=p.chromium.launch(executable_path='/usr/bin/google-chrome',args=['--no-sandbox'])
    for w,h,n in [(2560,1400,'desk'),(390,844,'mob')]:
        pg=b.new_page(viewport={'width':w,'height':h}); errs=[]; pg.on('pageerror',lambda e:errs.append(str(e)))
        pg.goto('http://localhost:8765/index.html#minions'); pg.wait_for_timeout(700)
        print(n,'tabs',pg.eval_on_selector_all('#nav a','els=>els.map(e=>e.textContent)'))
        print(n,'active page',pg.evaluate("[...document.querySelectorAll('section.sec')].filter(s=>s.offsetParent).map(s=>s.id)"))
        print(n,'gem cards',pg.evaluate("document.querySelectorAll('#gems .gcard').length"),'spectre rows',pg.evaluate("document.querySelectorAll('#gems .levrows .row').length"))
        pg.click('a[data-jump="g-spell"]'); pg.wait_for_timeout(900)
        print(n,'jump ok',pg.evaluate("Math.abs(document.getElementById('g-spell').getBoundingClientRect().top)<300"),'hash',pg.evaluate('location.hash'))
        pg.screenshot(path=f'/home/claude/work/{n}_gems.png')
        pg.evaluate("document.querySelector('#nav a[href=\"#gear\"]').click()"); pg.wait_for_timeout(400)
        pg.screenshot(path=f'/home/claude/work/{n}_gear.png')
        pg.click('a[data-jump="gs-compare"]'); pg.wait_for_timeout(900); pg.screenshot(path=f'/home/claude/work/{n}_gear3.png')
        pg.evaluate("document.querySelector('#nav a[href=\"#tree\"]').click()"); pg.wait_for_timeout(300)
        print(n,'tree has checkpoints',pg.evaluate("document.querySelector('#tree').innerText.includes('Am I on track')"),'wide barrier',pg.evaluate("document.querySelector('#tree').innerText.includes('Wide Barrier')"))
        for s in ['gems','asc','tree','gear','rotation']:
            pg.evaluate(f"document.querySelector('#nav a[href=\"#{s}\"]').click()"); pg.wait_for_timeout(200)
            sw=pg.evaluate('document.documentElement.scrollWidth')
            if sw>w: print(n,'OVERFLOW',s,sw)
        print(n,'errors',errs)
    b.close()
