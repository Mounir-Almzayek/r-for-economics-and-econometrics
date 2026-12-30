"""Generate one offline HTML from verified R scene artifacts. No external runtime assets."""
import argparse, base64, csv, gzip, hashlib, json, re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

def load_reading_notes(root):
    """Read manually authored contiguous source ranges; reject incomplete or stale coverage."""
    notes, current = {}, None
    for line_no, line in enumerate((root / "docs/full-file-reading.tsv").read_text(encoding="utf-8").splitlines(), 1):
        if not line or line.startswith("#"):
            continue
        if line.startswith("@"):
            current = line[1:]
            if not current or current in notes:
                raise ValueError(f"Duplicate/invalid reading lesson at line {line_no}")
            notes[current] = []
            continue
        if current is None:
            raise ValueError(f"Missing lesson heading at reading line {line_no}")
        end, title, explanation = line.split("|", 2)
        start = notes[current][-1]["end"] + 1 if notes[current] else 1
        end = int(end)
        if end < start or not title.strip() or len(explanation.strip()) < 50:
            raise ValueError(f"Invalid reading range at line {line_no}")
        notes[current].append({"start": start, "end": end, "title": title, "explanation": explanation})
    return notes


def build_data(root, allow_partial=False):
    manifest = json.loads((root / "docs/lesson-manifest.json").read_text(encoding="utf-8"))
    metadata = json.loads((root / "docs/scene-metadata.json").read_text(encoding="utf-8"))
    lessons = manifest["lessons"]
    reading_notes = load_reading_notes(root)
    reading_hashes = json.loads((root / "docs/full-file-reading-sha256.json").read_text(encoding="utf-8"))
    assert len(lessons) == manifest["count"] == 58
    assert len({l["id"] for l in lessons}) == len(lessons)
    assert len({l["path"] for l in lessons}) == len(lessons)
    assert set(metadata) == {l["id"] for l in lessons}
    assert set(reading_notes) == set(reading_hashes) == {l["id"] for l in lessons}
    report = {}
    if (root/"results/verification.csv").exists():
        for row in csv.DictReader((root/"results/verification.csv").open(encoding="utf-8-sig")):
            report[str(row["number"]).zfill(2)] = row
    result, missing = [], []
    for lesson in lessons:
        number = str(lesson["number"]).zfill(2)
        source = (root/lesson["path"]).read_bytes()
        source_text = source.decode("utf-8-sig")
        sha = hashlib.sha256(source).hexdigest()
        artifact = root/"results"/number
        row = report.get(number, {})
        captured = (artifact/"source.md5").read_text().strip() if (artifact/"source.md5").exists() else ""
        verified = row.get("status") in {"PASS","WARN"} and row.get("exit_code")=="0" and captured==hashlib.md5(source).hexdigest()
        if not verified:
            missing.append(number)
            if not allow_partial: continue
        lines = source_text.splitlines()
        canonical_source = ("\n".join(lines) + "\n").encode("utf-8")
        if hashlib.sha256(canonical_source).hexdigest() != reading_hashes[lesson["id"]]:
            raise ValueError(f"Source changed; review full-file explanations first: {lesson['id']}")
        reading = reading_notes[lesson["id"]]
        if not reading or reading[-1]["end"] != len(lines):
            raise ValueError(f"Incomplete source reading coverage: {lesson['id']}")
        for note in reading:
            note["source"] = "\n".join(lines[note["start"]-1:note["end"]])
        markers = [i for i,line in enumerate(lines) if re.fullmatch(r"# @scene \d+",line)]
        scenes = []
        md = metadata[lesson["id"]]
        assert len(markers)==len(md["scenes"]), lesson["id"]
        for i, marker in enumerate(markers):
            start=marker+1
            end=markers[i+1] if i+1<len(markers) else len(lines)
            scene_output=artifact/f"scene-{i+1:02d}.txt"
            output = scene_output.read_text(encoding="utf-8",errors="strict").strip() if verified and scene_output.exists() else ""
            if verified and not scene_output.exists(): raise ValueError(f"{number}: missing scene {i+1} output")
            img = ""; svg = ""
            for ext,mime in (("svg","image/svg+xml"),("png","image/png")):
                path=artifact/f"scene-{i+1:02d}.{ext}"
                if verified and path.is_file() and path.stat().st_size>500:
                    if ext=="svg": svg=path.read_text(encoding="utf-8")
                    else: img = f"data:{mime};base64," + base64.b64encode(path.read_bytes()).decode()
                    break
            scene = {**md["scenes"][i], "start":start+1, "end":end, "code":"\n".join(lines[start:end]).strip("\n"),"output":output,"image":img,"svg":svg}
            # Extract the three observed R table rows for a teaching-only interactive equilibrium graph.
            if lesson["id"]=="5.1" and i==1 and verified:
                points=[]
                for line in output.splitlines():
                    mo=re.fullmatch(r"\s*\d+\s+(10|20|30)\s+(\d+)\s+(\d+)\s+(-?\d+)\s*",line)
                    if mo: points.append(dict(zip(("price","demand","supply","excess"),map(int,mo.groups()))))
                assert len(points)==3 and all(p["demand"]-p["supply"]==p["excess"] for p in points), "No matching observed equilibrium table"
                scene["scenarios"]=points
            scenes.append(scene)
        warnings = (artifact/"warnings.txt").read_text(encoding="utf-8").strip() if verified and (artifact/"warnings.txt").exists() else ""
        result.append({**lesson,"source":source_text,"sha256":sha,"status":row.get("status","UNVERIFIED") if verified else "UNVERIFIED","warnings":warnings,"scenes":scenes,"practice":md["practice"],"reading":reading})
    if missing and not allow_partial: raise ValueError(f"Unverified or stale source artifacts for lessons: {', '.join(missing)}")
    if len(result)!=58: raise ValueError("Incomplete course")
    return {"lessons":result,"verifiedCount":58-len(missing),"partial":bool(missing),"fonts":json.loads((root/"tools/font-assets.json").read_text())}

def build(root,output,allow_partial=False):
    data=build_data(root,allow_partial)
    payload=base64.b64encode(gzip.compress(json.dumps(data,ensure_ascii=False,separators=(",",":")).encode(),mtime=0)).decode()
    template=(root/"tools/lab-template.html").read_text(encoding="utf-8")
    assert template.count("__COURSE_PAYLOAD__")==1
    license=(root/"tools/font-license.txt").read_text(encoding="utf-8")
    output.write_text(template.replace("__COURSE_PAYLOAD__",payload).replace("__FONT_LICENSE__",license),encoding="utf-8")
    print(f"Built {output.name}: {data['verifiedCount']}/58 executed; {sum(len(x['scenes']) for x in data['lessons'])} scenes; {output.stat().st_size:,} bytes")
    return data

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--draft",action="store_true",help="Render draft for UI tests only, explicitly label every missing execution")
    p.add_argument("--output",type=Path,default=ROOT/"R-Teaching-Lab.html")
    args=p.parse_args()
    build(ROOT,args.output,args.draft)
