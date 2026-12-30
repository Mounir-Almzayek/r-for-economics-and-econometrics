"""Offline browser regression suite. Use CHROMIUM_PATH for a system installation."""
import base64, gzip, hashlib, json, os, re
from pathlib import Path
from playwright.sync_api import sync_playwright
ROOT=Path(__file__).resolve().parents[1]
HTML=ROOT/'R-Teaching-Lab.html'
DATA=json.loads(gzip.decompress(base64.b64decode(re.search(r'<script id="course-data"[^>]*>(.*?)</script>',HTML.read_text(),re.S)[1])))
assert DATA['verifiedCount']==58 and not DATA['partial']
assert sum(len(l['scenes']) for l in DATA['lessons'])==116
with sync_playwright() as p:
    options={'args':['--no-sandbox']}
    if os.getenv('CHROMIUM_PATH'): options['executable_path']=os.environ['CHROMIUM_PATH']
    browser=p.chromium.launch(**options)
    errors=[]; total=0; charts=0
    for width,height in [(1366,768),(390,844),(768,1024),(1920,1080)]:
        page=browser.new_page(viewport={'width':width,'height':height},accept_downloads=True)
        page.on('pageerror',lambda error: errors.append(str(error)))
        page.route('http://**/*',lambda route: route.abort())
        page.route('https://**/*',lambda route: route.abort())
        page.goto(HTML.as_uri());page.locator('#lab:not(.hide)').wait_for(timeout=15000)
        page.click('#openIndex'); assert page.locator('#indexList button').count()==58
        page.fill('#indexSearch','5.1'); assert page.locator('#indexList button').count()==1
        page.locator('#indexList button').click();page.click('#next')
        for key,price in [('Home',10),('End',30),('ArrowLeft',20)]:
            page.locator('#scenarioSelect').press(key)
            # Range sets selected state from actual R values, not a calculator approximation.
            assert str(price) in page.locator('#scenarioValue').inner_text(),page.locator('#scenarioValue').inner_text()
        page.locator('#practice summary').click();assert page.locator('#practiceA').is_visible()
        page.click('#stepLine'); assert page.locator('#code .active').count()==1
        page.click('#openFull');assert page.locator('#fullCode .code-line').count()==len(DATA['lessons'][37]['source'].splitlines())
        page.click('#closeFull'); page.locator('#tools summary').click()
        with page.expect_download() as info:page.click('#download')
        assert hashlib.sha256(info.value.path().read_bytes()).hexdigest()==DATA['lessons'][37]['sha256']
        page.locator('#tools summary').click()
        if width in (390,1366) and os.getenv('LAB_SCREENSHOTS'):
            page.screenshot(path=f'/tmp/r-econ-match-{width}.png',full_page=True)
        page.click('#openIndex');page.locator('[data-lesson-index="0"]').click()
        for l in DATA['lessons']:
            for i,s in enumerate(l['scenes']):
                assert page.locator('#question').inner_text()==s['question']
                assert page.locator('#sourceLabel').inner_text().endswith(f"{s['start']}–{s['end']}")
                assert page.locator('#code .code-line').count()==len(s['code'].split('\n'))
                assert page.locator('#practiceA').text_content()==l['practice']['answer']
                assert page.locator('#verified').inner_text()=='نتائج R مؤكدة'
                assert page.evaluate('document.documentElement.scrollWidth <= innerWidth+1'),(width,l['id'],i)
                if s['svg'] or s['image']:
                    assert page.locator('#chart').is_visible()
                    page.locator('#chart').evaluate('(img)=>img.decode()');charts+=1
                else: assert page.locator('#nochart').is_visible()
                total+=1
                if not page.locator('#next').is_disabled():page.click('#next')
        assert page.locator('#next').is_disabled();print(f'PASS {width}x{height}: 116 scenes, offline charts, index, sliders, download, navigation',flush=True)
        page.close()
    browser.close();assert not errors,errors
    print(f'PASS {total} scene checks, {charts} displayed charts, no browser errors')
