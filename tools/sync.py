#!/usr/bin/env python3
"""Mirror the text files of the downloaded Drive folder and build an inventory.

The full mod (images/audio/videos) is downloaded into raw/ by CI; this script
copies only the small text files into raw-mirror/ so they can be inspected in
the repo, and writes inventory.json describing every song, stage, character,
asset and whatever looks relevant for porting to Psych Engine 0.7.3.
"""
from __future__ import annotations

import json
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RAW = ROOT / "raw"
MIRROR = ROOT / "raw-mirror"

TEXT_EXT = {".json", ".hx", ".txt", ".xml", ".frag", ".vert", ".md", ".lua"}


def find_source_root() -> Path:
    cands = sorted(p.parent for p in RAW.rglob("*") if p.is_file() and p.name.lower() == "meta.json")
    if not cands:
        raise SystemExit(f"Could not find meta.json under {RAW}")
    return cands[0]


def safe_json(path: Path):
    try:
        return json.loads(path.read_text(encoding="utf-8-sig"))
    except Exception as e:  # noqa: BLE001
        return {"__error__": str(e)}


def describe_chart(path: Path):
    data = safe_json(path)
    if not isinstance(data, dict):
        return {"error": "not an object"}
    song = data.get("song", data)
    if not isinstance(song, dict):
        return {"error": "no song object"}
    info = {
        "keys": sorted(data.keys()),
        "songKeys": sorted(song.keys()),
        "song": song.get("song"),
        "bpm": song.get("bpm"),
        "speed": song.get("speed"),
        "player1": song.get("player1"),
        "player2": song.get("player2"),
        "gfVersion": song.get("gfVersion"),
        "stage": song.get("stage"),
        "needsVoices": song.get("needsVoices"),
        "sections": len(song.get("notes") or []),
        "events": len(song.get("events") or []),
    }
    note_types = set()
    event_names = set()
    total_notes = 0
    for sec in song.get("notes") or []:
        if not isinstance(sec, dict):
            continue
        for n in sec.get("sectionNotes") or []:
            total_notes += 1
            if isinstance(n, list) and len(n) > 3 and isinstance(n[3], str) and n[3]:
                note_types.add(n[3])
        if isinstance(sec, dict) and sec.get("sectionNotes") is None:
            pass
    for ev in song.get("events") or []:
        if isinstance(ev, list) and len(ev) > 1 and isinstance(ev[1], list):
            for sub in ev[1]:
                if isinstance(sub, list) and sub:
                    event_names.add(str(sub[0]))
    info["noteTypes"] = sorted(note_types)
    info["eventNames"] = sorted(event_names)
    info["totalNotes"] = total_notes
    return info


def main() -> None:
    if not RAW.exists():
        raise SystemExit("raw/ does not exist (Drive download failed?)")
    src = find_source_root()
    print("source root:", src.relative_to(ROOT))

    if MIRROR.exists():
        shutil.rmtree(MIRROR)
    MIRROR.mkdir(parents=True)

    inv = {
        "sourceRoot": str(src.relative_to(ROOT)),
        "fileCount": 0,
        "totalBytes": 0,
        "byExtension": {},
        "zeroByteFiles": [],
        "topDirs": {},
        "songs": {},
        "stages": {},
        "characters": {},
        "noteskins": {},
        "weeks": {},
        "events": {},
        "notetypes": {},
        "dataScripts": {},
        "meta": None,
    }

    total = 0
    for p in sorted(src.rglob("*")):
        if not p.is_file():
            continue
        rel = p.relative_to(src)
        size = p.stat().st_size
        total += 1
        inv["fileCount"] = total
        inv["totalBytes"] += size
        ext = p.suffix.lower() or "(none)"
        inv["byExtension"][ext] = inv["byExtension"].get(ext, 0) + 1
        if size == 0:
            inv["zeroByteFiles"].append(str(rel))
        top = rel.parts[0] if len(rel.parts) > 1 else "(root)"
        d = inv["topDirs"].setdefault(top, {"files": 0, "bytes": 0})
        d["files"] += 1
        d["bytes"] += size
        if p.suffix.lower() in TEXT_EXT or p.name.lower() in ("meta.json",):
            dest = MIRROR / rel
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(p, dest)

    # songs
    songs_dir = src / "songs"
    if songs_dir.is_dir():
        for song_dir in sorted(d for d in songs_dir.iterdir() if d.is_dir()):
            entry = {"files": [], "charts": {}, "chartMeta": {}, "audio": {}, "data": {}}
            for f in sorted(song_dir.rglob("*")):
                if f.is_file():
                    entry["files"].append(str(f.relative_to(song_dir)).replace("\\", "/"))
            charts_dir = song_dir / "charts"
            if charts_dir.is_dir():
                for c in sorted(charts_dir.glob("*.json")):
                    entry["charts"][c.stem] = describe_chart(c)
            audio_dir = song_dir / "audio"
            if audio_dir.is_dir():
                entry["audio"] = {f.name: f.stat().st_size for f in sorted(audio_dir.iterdir()) if f.is_file()}
            data_dir = song_dir / "data"
            if data_dir.is_dir():
                for f in sorted(data_dir.iterdir()):
                    if f.is_file():
                        if f.suffix.lower() == ".json":
                            entry["data"][f.name] = safe_json(f)
                        else:
                            entry["data"][f.name] = f.stat().st_size
            inv["songs"][song_dir.name] = entry

    # stages
    stages_dir = src / "data" / "stages"
    if stages_dir.is_dir():
        for st in sorted(d for d in stages_dir.iterdir() if d.is_dir()):
            data = st / "data.json"
            script = st / "script.hx"
            inv["stages"][st.name] = {
                "data": safe_json(data) if data.exists() else None,
                "script": script.exists(),
                "scriptBytes": script.stat().st_size if script.exists() else 0,
            }

    # characters
    chars_dir = src / "data" / "characters"
    if chars_dir.is_dir():
        for f in sorted(chars_dir.iterdir()):
            if f.is_file():
                if f.suffix.lower() == ".json":
                    data = safe_json(f)
                    anims = []
                    if isinstance(data, dict):
                        for a in data.get("animations") or []:
                            if isinstance(a, dict):
                                anims.append(a.get("anim"))
                    inv["characters"][f.name] = {
                        "type": "json",
                        "image": data.get("image") if isinstance(data, dict) else None,
                        "healthicon": data.get("healthicon") if isinstance(data, dict) else None,
                        "healthbar_colour": data.get("healthbar_colour") if isinstance(data, dict) else None,
                        "healthbar_colors": data.get("healthbar_colors") if isinstance(data, dict) else None,
                        "position": data.get("position") if isinstance(data, dict) else None,
                        "camera_position": data.get("camera_position") if isinstance(data, dict) else None,
                        "scale": data.get("scale") if isinstance(data, dict) else None,
                        "animCount": len(anims),
                        "anims": anims,
                    }
                else:
                    inv["characters"][f.name] = {"type": "script", "bytes": f.stat().st_size}

    # noteskins
    ns_dir = src / "data" / "noteskins"
    if ns_dir.is_dir():
        for f in sorted(ns_dir.iterdir()):
            if f.suffix.lower() == ".json":
                inv["noteskins"][f.name] = safe_json(f)

    # weeks
    wk_dir = src / "data" / "weeks"
    if wk_dir.is_dir():
        for f in sorted(wk_dir.iterdir()):
            if f.suffix.lower() == ".json":
                inv["weeks"][f.name] = safe_json(f)

    # events / notetypes
    for sub, key in (("events", "events"), ("notetypes", "notetypes")):
        d = src / "data" / sub
        if d.is_dir():
            for f in sorted(d.iterdir()):
                if f.is_file():
                    inv[key][f.name] = f.stat().st_size

    # data/scripts
    ds = src / "data" / "scripts"
    if ds.is_dir():
        for f in sorted(ds.rglob("*")):
            if f.is_file():
                inv["dataScripts"][str(f.relative_to(ds)).replace("\\", "/")] = f.stat().st_size

    meta = src / "meta.json"
    if meta.exists():
        inv["meta"] = safe_json(meta)

    (ROOT / "inventory.json").write_text(json.dumps(inv, indent=1), encoding="utf-8")
    print(f"files: {inv['fileCount']} total bytes: {inv['totalBytes']} ({inv['totalBytes']/1048576:.1f} MiB)")
    print("zero byte files:", len(inv["zeroByteFiles"]))
    print("songs:", len(inv["songs"]), "stages:", len(inv["stages"]), "characters:", len(inv["characters"]))
    print("sizes:", json.dumps(inv["topDirs"], indent=1))


if __name__ == "__main__":
    main()
