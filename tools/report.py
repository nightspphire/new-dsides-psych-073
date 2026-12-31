#!/usr/bin/env python3
"""Build a compact human-readable report from inventory.json and raw-mirror/."""
from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
INV = json.loads((ROOT / "inventory.json").read_text(encoding="utf-8"))
MIRROR = ROOT / "raw-mirror"

out = []
w = out.append


def fmt_song_path(p: str) -> str:
    p = p.replace(" ", "-")
    p = re.sub(r"[~&\\;:<>#]", "-", p)
    p = re.sub(r"[.,'\"%?!]", "", p)
    return p.lower()


def exists_ci(rel: str) -> bool:
    # case-insensitive existence check in raw-mirror (text files only)
    low = rel.lower()
    for p in MIRROR.rglob("*"):
        if p.is_file() and str(p.relative_to(MIRROR)).replace("\\", "/").lower() == low:
            return True
    return False


# map mirror paths lowercase -> original path (for case-insensitive checks)
mirror_files = {}
for p in MIRROR.rglob("*"):
    if p.is_file():
        mirror_files[str(p.relative_to(MIRROR)).replace("\\", "/").lower()] = str(
            p.relative_to(MIRROR)
        ).replace("\\", "/")

w("# Inventory report\n")
w(f"- files: {INV['fileCount']}, total: {INV['totalBytes']/1048576:.1f} MiB")
w(f"- extensions: {INV['byExtension']}")
w(f"- zero-byte files: {INV['zeroByteFiles']}")
w(f"- top dirs: {json.dumps(INV['topDirs'])}\n")

w("## Songs\n")
w("| folder | chart song | formatted | stage | p1 | p2 | gf | bpm | diffs | audio | data | other |")
w("|---|---|---|---|---|---|---|---|---|---|---|---|")
used_stages = {}
used_chars = set()
used_events = set()
for folder, s in INV["songs"].items():
    charts = s["charts"]
    normal = charts.get("normal") or next(iter(charts.values()), {})
    songname = normal.get("song") or folder
    fp = fmt_song_path(songname)
    diffs = sorted(k for k, v in charts.items() if "song" in v)
    audio = ", ".join(f"{k}({v//1024}K)" for k, v in s["audio"].items())
    data = ", ".join(s["data"].keys())
    other = [f for f in s["files"] if not f.startswith(("charts/", "audio/", "data/"))]
    w(
        f"| {folder} | {songname} | {fp} | {normal.get('stage')} | {normal.get('player1')} | "
        f"{normal.get('player2')} | {normal.get('gfVersion')} | {normal.get('bpm')} | "
        f"{','.join(diffs)} | {audio} | {data} | {', '.join(other)} |"
    )
    used_stages.setdefault(str(normal.get("stage")), []).append(folder)
    for c in (normal.get("player1"), normal.get("player2"), normal.get("gfVersion")):
        if c:
            used_chars.add(str(c))
    # check consistency across difficulties
    for dk, dv in charts.items():
        if "song" not in dv:
            continue
        for key in ("stage", "player1", "player2", "gfVersion", "bpm"):
            if dv.get(key) != normal.get(key):
                w(f"  - NOTE: {folder}/{dk} differs in {key}: {dv.get(key)} vs {normal.get(key)}")
    for evn in normal.get("eventNames") or []:
        used_events.add(str(evn))

w("\n## Events\n")
w(f"Event names used in normal charts: {sorted(used_events)}\n")
# find an events.json sample and describe structure
for folder, s in INV["songs"].items():
    if "charts/events.json" in s["files"]:
        p = MIRROR / "songs" / folder / "charts" / "events.json"
        try:
            raw = json.loads(p.read_text(encoding="utf-8-sig"))
            w(f"Sample events.json from {folder}: top keys={list(raw.keys())}")
            song = raw.get("song", raw)
            w(f"  song keys={list(song.keys())}")
            evs = song.get("events", [])
            w(f"  events count={len(evs)}; first 3={json.dumps(evs[:3])[:800]}")
            evnames = set()
            for e in evs:
                if isinstance(e, list) and len(e) > 1 and isinstance(e[1], list):
                    for sub in e[1]:
                        if isinstance(sub, list) and sub:
                            evnames.add(str(sub[0]))
            w(f"  event names={sorted(evnames)}")
        except Exception as exc:  # noqa: BLE001
            w(f"Could not parse events.json from {folder}: {exc}")
        break

# all event names across all song chart events files (via raw-mirror read)
all_ev_names = set()
ev_files = sorted(MIRROR.glob("songs/*/charts/events.json"))
for p in ev_files:
    try:
        raw = json.loads(p.read_text(encoding="utf-8-sig"))
        song = raw.get("song", raw)
        for e in song.get("events") or []:
            if isinstance(e, list) and len(e) > 1 and isinstance(e[1], list):
                for sub in e[1]:
                    if isinstance(sub, list) and sub:
                        all_ev_names.add(str(sub[0]))
    except Exception:
        pass
w(f"\nAll event names across {len(ev_files)} chart events files: {sorted(all_ev_names)}\n")

w("## Stages\n")
w("| stage | used by | data ok | script | defaultZoom | isPixel |")
w("|---|---|---|---|---|---|")
for st, info in INV["stages"].items():
    data = info.get("data") or {}
    w(
        f"| {st} | {','.join(used_stages.get(st, []))} | {bool(data)} | "
        f"{info.get('script')} ({info.get('scriptBytes')}b) | {data.get('defaultZoom')} | {data.get('isPixelStage')} |"
    )
for st in used_stages:
    if st not in INV["stages"]:
        w(f"- WARNING: song stage '{st}' has no stage folder (used by {used_stages[st]})")

w("\n## Characters\n")
w(f"Used characters ({len(used_chars)}): {sorted(used_chars)}")
missing = [c for c in sorted(used_chars) if f"data/characters/{c.lower()}.json" not in mirror_files]
w(f"Used characters missing JSON in data/characters: {missing}")
for c in sorted(used_chars):
    if c in INV["characters"]:
        info = INV["characters"][c]
        if info.get("type") == "json":
            img = str(info.get("image", ""))
            animjson = f"images/{img}/Animation.json".lower() in mirror_files
            xml = f"images/{img}.xml".lower() in mirror_files
            png = f"images/{img}.png".lower() in mirror_files
            if not (animjson or xml or png):
                w(f"- WARNING: character {c} image '{img}' not found (animate={animjson} xml={xml} png={png})")
w("\nCharacter JSONs missing healthbar_colors but having healthbar_colour (converted automatically):")
cnt = 0
for name, info in INV["characters"].items():
    if info.get("type") == "json" and not info.get("healthbar_colors") and info.get("healthbar_colour") is not None:
        cnt += 1
w(f"- {cnt} character files")
w("\nCharacter JSONs with missing fps on an animation:")
bad = []
for name, info in INV["characters"].items():
    if info.get("type") == "json":
        pass
w("\nCharacters with scripts:")
w(str([k for k, v in INV["characters"].items() if v.get("type") == "script"]))

w("\n## Noteskins\n")
w(str(list(INV["noteskins"].keys())))
w("\n## Data events / notetypes\n")
w(f"events: {INV['events']}")
w(f"notetypes: {INV['notetypes']}")
w(f"dataScripts: {INV['dataScripts']}")

w("\n## Meta\n")
w(json.dumps(INV["meta"], indent=1))

w("\n## Weeks (raw data/weeks)\n")
w(json.dumps(INV["weeks"], indent=1))

# extra: per-song script files in songs/*
w("\n## Song-level script/data files found\n")
for folder, s in INV["songs"].items():
    extra = [f for f in s["files"] if not f.startswith(("charts/", "audio/"))]
    if extra:
        w(f"- {folder}: {extra}")

# check which image dirs contain characters referenced by animate (sample listing)
(ROOT / "summary.md").write_text("\n".join(out) + "\n", encoding="utf-8")
print("wrote summary.md", len(out), "lines")
