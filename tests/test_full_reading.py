"""Full-source explanation regression: exact source, authored ranges, recorded evidence, accessibility."""
import base64, gzip, hashlib, json, os, re
from pathlib import Path
from playwright.sync_api import sync_playwright

ROOT = Path(__file__).resolve().parents[1]
HTML = ROOT / "R-Teaching-Lab.html"
DATA = json.loads(gzip.decompress(base64.b64decode(re.search(
    r'<script id="course-data"[^>]*>(.*?)</script>', HTML.read_text(encoding="utf-8"), re.S)[1])))
EXPECTED = json.loads((ROOT / "docs/full-file-reading-sha256.json").read_text(encoding="utf-8"))
assert len(DATA["lessons"]) == len(EXPECTED) == 58
for lesson in DATA["lessons"]:
    lines = lesson["source"].splitlines()
    actual = (ROOT / lesson["path"]).read_text(encoding="utf-8").splitlines()
    assert actual == lines, lesson["id"]
    canonical = ("\n".join(actual) + "\n").encode("utf-8")
    assert hashlib.sha256(canonical).hexdigest() == EXPECTED[lesson["id"]]
    position = 1
    for note in lesson["reading"]:
        assert note["start"] == position
        assert note["source"].split("\n") == lines[position-1:note["end"]]
        assert len(note["explanation"]) > 50 and note["title"].strip()
        position = note["end"]+1
    assert position == len(lines)+1
assert sum(len(l["reading"]) for l in DATA["lessons"]) == 163
assert sum(len(l["source"].splitlines()) for l in DATA["lessons"]) == 1225

with sync_playwright() as p:
    options = {"args": ["--no-sandbox"]}
    if os.getenv("CHROMIUM_PATH"):
        options["executable_path"] = os.environ["CHROMIUM_PATH"]
    browser = p.chromium.launch(**options)
    errors, total, charts, sections, physical_lines = [], 0, 0, 0, 0
    for width,height in [(1366,768),(390,844)]:
        page = browser.new_page(viewport={"width":width,"height":height},accept_downloads=True)
        page.on("pageerror", lambda error: errors.append(str(error)))
        page.route("http://**/*",lambda route: route.abort())
        page.route("https://**/*",lambda route: route.abort())
        page.goto(HTML.as_uri())
        page.locator("#lab:not(.hide)").wait_for(timeout=15000)
        page.click("#openIndex");page.fill("#indexSearch","5.1");page.locator("#indexList button").click()
        page.click("#next");page.click("#stepLine")
        expected_anchor = int(re.search(r'\d+',page.locator("#focusLabel").text_content())[0])
        page.click("#openFull")
        assert page.locator("#fullDialog[open]").is_visible()
        assert page.locator("#fullDialog").get_attribute("dir") == "rtl"
        assert int(page.locator("#fullCode .active .ln").text_content()) == expected_anchor
        assert page.locator("#readLessonSelect option").count() == 58
        page.click("#readAnchor")
        assert page.locator("#fullCode .readRow:focus").count()==1
        assert page.locator("#fullCode .readRow:focus .active").count()==1
        # The full source download must be exact, not the current scene excerpt.
        with page.expect_download() as info:
            page.click("#fullDownload")
        assert hashlib.sha256(info.value.path().read_bytes()).hexdigest() == DATA["lessons"][37]["sha256"]
        for index,lesson in enumerate(DATA["lessons"]):
            page.locator("#readLessonSelect").select_option(value=str(index))
            assert page.locator("#fullTitle").text_content() == lesson["title"]
            assert page.locator("#readJumpSelect option").count() == len(lesson["reading"])+1
            # Inspect all rendered sections together, preserving exact source and text.
            snapshot=page.locator("#fullCode").evaluate("""async root => {
              const rows=[...root.querySelectorAll(".readRow")].map(r=>({
                start:Number(r.dataset.start),end:Number(r.dataset.end),
                title:r.querySelector("h3").textContent,explanation:r.querySelector(".readBody").textContent,
                code:[...r.querySelectorAll(".code-line .text")].map(e=>e.textContent),
                nums:[...r.querySelectorAll(".code-line .ln")].map(e=>Number(e.textContent))
              }));
              const evidence=[...root.querySelectorAll(".readEvidence")];
              for(const e of evidence)e.open=true;
              const images=evidence.flatMap(e=>[...e.querySelectorAll("img")]);
              await Promise.all(images.map(i=>{i.loading="eager";return i.decode()}));
              return {rows, output:evidence.map(e=>e.querySelector("pre").textContent),
                charts:images.length, bidi:[...root.querySelectorAll(".readBody bdi")].map(e=>e.textContent)};
            }""")
            assert len(snapshot["rows"])==len(lesson["reading"])
            line_values=[x for r in snapshot["rows"] for x in r["code"]]
            assert line_values==lesson["source"].splitlines(),(width,lesson["id"])
            line_nums=[x for r in snapshot["rows"] for x in r["nums"]]
            assert line_nums==list(range(1,len(line_values)+1))
            for row,note in zip(snapshot["rows"],lesson["reading"]):
                assert row["start"]==note["start"] and row["end"]==note["end"]
                assert row["title"]==note["title"] and row["explanation"]==note["explanation"]
                assert len(row["code"])==note["end"]-note["start"]+1
            assert snapshot["output"]==[s["output"] for s in lesson["scenes"]]
            assert snapshot["charts"]==sum(bool(s["svg"] or s["image"]) for s in lesson["scenes"])
            charts+=snapshot["charts"]
            if lesson["id"]=="5.1":
                assert any("qd(p)=100−2p" in b for b in snapshot["bidi"])
                assert any("qs(p)=20+2p" in b for b in snapshot["bidi"])
                assert any("p*=20" in b for b in snapshot["bidi"])
                assert any("[0,50]" in b for b in snapshot["bidi"])
            assert page.evaluate('''() => {let d=document.getElementById("fullDialog");return d.scrollWidth<=d.clientWidth+2}'''),(width,lesson["id"])
            section=lesson["reading"][-1]
            page.locator("#readJumpSelect").select_option(value=str(section["end"]))
            assert page.locator("#fullCode .readRow:focus").get_attribute("data-end")==str(section["end"])
            assert page.locator("#fullPracticeA").text_content()==lesson["practice"]["answer"]
            assert not page.locator("#fullPracticeA").is_visible()
            # Capture evidence for a representative economics lesson at default state.
            if index==37 and os.getenv("LAB_SCREENSHOTS"):
                page.locator("#readLessonSelect").select_option(value="36")
                page.locator("#readLessonSelect").select_option(value="37")
                page.locator("#fullDialog").evaluate("(d)=>d.scrollTop=0")
                page.screenshot(path=f"/tmp/r-full-reading-{width}.png")
                page.locator("#fullCode .readEvidence").first.locator("summary").click()
                page.locator("#readJumpSelect").select_option(index=1)
                page.screenshot(path=f"/tmp/r-full-reading-evidence-{width}.png")
            total+=1;sections+=len(lesson["reading"]);physical_lines+=len(line_values)
        page.keyboard.press("Escape")
        assert not page.locator("#fullDialog").is_visible()
        assert page.locator("#breadcrumb").text_content().startswith("5.1")
        print(f"PASS {width}x{height}: 58 full files, exact code/text, jumps, outputs, figures and no dialog overflow",flush=True)
        page.close()
    browser.close();assert not errors,errors
    print(f"PASS {total} file views, {sections} source sections, {physical_lines} source lines, {charts} decoded charts; zero browser errors")
