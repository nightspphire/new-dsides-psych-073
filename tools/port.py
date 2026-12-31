#!/usr/bin/env python3
"""Assemble the Psych Engine 0.7.3 mod folder from the downloaded Drive source.

Reads raw/ (the NightmareVision mod, as fetched by tools/fetch_drive.py),
converts songs, charts, characters, stages and scripts, and writes:

  build/new-dsides/   the ready-to-use Psych Engine 0.7.3 mod folder
  dist/new-dsides.zip zipped mod folder (contains new-dsides/ at its root)
  port-mirror/        converted text scripts (for inspection / git history)
  port-report.json    conversion report and warnings
"""
from __future__ import annotations

import copy
import json
import os
import re
import shutil
import subprocess
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from hscript_compat import convert, scan_leftovers  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
RAW = ROOT / "raw"
BUILD = ROOT / "build" / "new-dsides"
DIST = ROOT / "dist"
MIRROR = ROOT / "port-mirror"
SOURCE = ROOT / "source"
MOD_NAME = "Friday Night Funkin': D-Sides (REDUX)"
MOD_DESC = (
    "The iconic remix mod of the newgrounds-born rhythm game, Friday Night Funkin'! "
    "With a nearly identical premise as the original game, face off against a variety of "
    "opponents with a creative spin, alongside creative interpretation of many fanworks!"
)

REPORT: dict = {
    "warnings": [],
    "songs": {},
    "weeks": [],
    "scriptWarnings": {},
    "overrides": [],
    "converted": [],
    "missingAssets": [],
}


def warn(msg: str) -> None:
    if len(REPORT["warnings"]) < 500:
        REPORT["warnings"].append(msg)
    print("WARN:", msg)


def find_source_root() -> Path:
    cands = sorted(p.parent for p in RAW.rglob("*") if p.is_file() and p.name.lower() == "meta.json")
    if not cands:
        raise SystemExit(f"Could not find meta.json under {RAW}")
    return cands[0]


def format_song_path(name: str) -> str:
    s = re.sub(r"[~&\\;:<>#]", "", name)
    s = s.replace(" ", "-")
    s = re.sub(r"[.,'\"?!%]", "", s)
    return s.lower()


def load_json(path: Path):
    text = path.read_text(encoding="utf-8-sig")
    try:
        return json.loads(text)
    except Exception:
        cleaned = re.sub(r",(\s*[}\]])", r"\1", text)
        try:
            return json.loads(cleaned)
        except Exception as e:  # noqa: BLE001
            warn(f"JSON parse failed for {path}: {e}")
            return None


def dump_json(path: Path, data) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")


def write_mirror(rel: str, text: str) -> None:
    p = MIRROR / rel
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(text, encoding="utf-8")


def convert_script(src: Path, rel_mirror: str, *, mode: str = "play") -> str | None:
    try:
        raw_text = src.read_text(encoding="utf-8-sig")
    except Exception as e:  # noqa: BLE001
        warn(f"could not read {src}: {e}")
        return None
    try:
        out = convert(raw_text, mode=mode)
    except Exception as e:  # noqa: BLE001
        warn(f"conversion crashed for {src}: {e}")
        return None
    text = str(out)
    write_mirror(rel_mirror, text)
    REPORT["converted"].append(rel_mirror)
    leftovers = scan_leftovers(text.split("// ===== end compatibility layer =====")[-1])
    if leftovers:
        REPORT["scriptWarnings"][rel_mirror] = leftovers[:20]
    return text


def copy_file(src: Path, dst: Path) -> None:
    dst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(src, dst)


def copy_tree(src: Path, dst: Path) -> None:
    if not src.exists():
        return
    dst.mkdir(parents=True, exist_ok=True)
    for p in src.rglob("*"):
        if p.is_file():
            rel = p.relative_to(src)
            copy_file(p, dst / rel)


# ---------------------------------------------------------------------------
# Assets
# ---------------------------------------------------------------------------
def copy_assets(src: Path) -> None:
    # fonts, sounds, music, shaders
    for d in ("fonts", "sounds", "music"):
        if (src / d).is_dir():
            copy_tree(src / d, BUILD / d)
    if (src / "shaders").is_dir():
        for p in (src / "shaders").rglob("*"):
            if p.is_file() and p.suffix.lower() in (".frag", ".vert"):
                copy_file(p, BUILD / "shaders" / p.relative_to(src / "shaders"))

    # images: everything except menus (stock Psych menus are used)
    img_src = src / "images"
    if img_src.is_dir():
        for sub in sorted(img_src.iterdir()):
            if not sub.is_dir():
                continue
            if sub.name.lower() == "menus":
                # keep only freeplay icons (used as health/freeplay icons)
                icons_src = sub / "freeplay" / "icons"
                if icons_src.is_dir():
                    copy_tree(icons_src, BUILD / "images" / "menus" / "freeplay" / "icons")
                continue
            copy_tree(sub, BUILD / "images" / sub.name)

    # videos (convert .mov -> .mp4 for Psych)
    vid_src = src / "videos"
    if vid_src.is_dir():
        for p in sorted(vid_src.rglob("*")):
            if not p.is_file():
                continue
            rel = p.relative_to(vid_src)
            ext = p.suffix.lower()
            if ext == ".mov":
                out = BUILD / "videos" / rel.with_suffix(".mp4")
                out.parent.mkdir(parents=True, exist_ok=True)
                ok = False
                if shutil.which("ffmpeg"):
                    cmd = [
                        "ffmpeg", "-y", "-loglevel", "error", "-i", str(p),
                        "-c:v", "libx264", "-pix_fmt", "yuv420p", "-c:a", "aac",
                        "-movflags", "+faststart", str(out),
                    ]
                    try:
                        r = subprocess.run(cmd, capture_output=True, text=True)
                        ok = r.returncode == 0 and out.exists()
                        if not ok:
                            warn(f"ffmpeg failed for {p.name}: {r.stderr[:200]}")
                    except Exception as e:  # noqa: BLE001
                        warn(f"ffmpeg error for {p.name}: {e}")
                if not ok:
                    copy_file(p, BUILD / "videos" / rel)
            elif ext == ".mp4":
                copy_file(p, BUILD / "videos" / rel)

    build_note_skin(src)


def build_note_skin(src: Path) -> None:
    """Create a Psych-compatible noteSkins/NOTE_assets atlas from the NMV notes."""
    notes_dir = src / "images" / "UI" / "game" / "notes"
    xml_path = notes_dir / "NOTE_assets.xml"
    png_path = notes_dir / "NOTE_assets.png"
    if not xml_path.exists() or not png_path.exists():
        # case-insensitive search
        if notes_dir.is_dir():
            for f in notes_dir.iterdir():
                if f.name.lower() == "note_assets.xml":
                    xml_path = f
                elif f.name.lower() == "note_assets.png":
                    png_path = f
    if not xml_path.exists() or not png_path.exists():
        warn("NOTE_assets atlas not found, Psych default notes will be used")
        return
    try:
        tree = ET.parse(xml_path)
        root = tree.getroot()
    except Exception as e:  # noqa: BLE001
        warn(f"could not parse NOTE_assets.xml: {e}")
        return
    by_name = {}
    for el in list(root):
        if el.tag == "SubTexture":
            by_name[el.attrib.get("name", "")] = el.attrib

    def add_alias(alias: str, original: str) -> None:
        if alias in by_name or original not in by_name:
            return
        attrs = dict(by_name[original])
        attrs["name"] = alias
        by_name[alias] = attrs
        el = ET.SubElement(root, "SubTexture")
        for k, v in attrs.items():
            el.set(k, v)

    direction_map = {
        "left": "purple",
        "down": "blue",
        "up": "green",
        "right": "red",
    }
    dir_cap = {"left": "LEFT", "down": "DOWN", "up": "UP", "right": "RIGHT"}
    for d, color in direction_map.items():
        add_alias(f"{color}0000", f"{d}0000")
        add_alias(f"arrow{dir_cap[d]}0000", f"arrow static {d}0000")
        add_alias(f"{color} hold piece0000", "hold piece0000")
        add_alias(f"{color} hold end0000", "end hold0000")
    # Psych also tries the typo frame name from vanilla FNF; harmless alias
    add_alias("pruple end hold0000", "end hold0000")

    root.set("imagePath", "NOTE_assets.png")
    out_dir = BUILD / "images" / "noteSkins"
    out_dir.mkdir(parents=True, exist_ok=True)
    copy_file(png_path, out_dir / "NOTE_assets.png")
    tree.write(out_dir / "NOTE_assets.xml", encoding="utf-8", xml_declaration=True)
    write_mirror("images/noteSkins/NOTE_assets.xml", (out_dir / "NOTE_assets.xml").read_text(encoding="utf-8"))


# ---------------------------------------------------------------------------
# Characters
# ---------------------------------------------------------------------------
def fix_character_json(data: dict, name: str) -> dict:
    out = copy.deepcopy(data)
    if "healthbar_colors" not in out or not out.get("healthbar_colors"):
        if out.get("healthbar_colour") is not None:
            c = int(out["healthbar_colour"]) & 0xFFFFFFFF
            out["healthbar_colors"] = [(c >> 16) & 255, (c >> 8) & 255, c & 255]
        else:
            out["healthbar_colors"] = [161, 161, 161]
    out.pop("healthbar_colour", None)
    out.setdefault("scale", 1)
    if out["scale"] in (None, 0):
        out["scale"] = 1
    out.setdefault("sing_duration", 4)
    out.setdefault("flip_x", False)
    out.setdefault("no_antialiasing", False)
    out.setdefault("position", [0, 0])
    out.setdefault("camera_position", [0, 0])
    out.setdefault("healthicon", name)
    if out.get("healthicon") in (None, ""):
        out["healthicon"] = name
    image = out.get("image") or ""
    if isinstance(image, str):
        out["image"] = image.replace("\\", "/")
    anims = out.get("animations")
    if not isinstance(anims, list):
        anims = []
    for a in anims:
        if not isinstance(a, dict):
            continue
        if not a.get("fps"):
            a["fps"] = 24
        a.setdefault("loop", False)
        a.setdefault("indices", [])
        if "offsets" not in a or not a["offsets"]:
            a["offsets"] = [0, 0]
    out["animations"] = anims
    return out


def merge_sparrow_atlases(src_images: Path, build_images: Path, paths: list[str], out_rel: str, report_name: str) -> bool:
    """Merge multiple sparrow atlases into a single PNG+XML under build/images/out_rel."""
    try:
        from PIL import Image
    except Exception as e:  # noqa: BLE001
        warn(f"Pillow unavailable, cannot merge atlases for {report_name}: {e}")
        return False
    try:
        sheets = []
        frames = []
        y_off = 0
        max_w = 0
        for rel in paths:
            png = None
            xml = None
            for ext in (".png", ".PNG"):
                cand = src_images / (rel + ext)
                if cand.exists():
                    png = cand
                    break
            for ext in (".xml", ".XML"):
                cand = src_images / (rel + ext)
                if cand.exists():
                    xml = cand
                    break
            if png is None or xml is None:
                return False
            img = Image.open(png).convert("RGBA")
            tree = ET.parse(xml)
            root = tree.getroot()
            sheets.append((img, y_off))
            max_w = max(max_w, img.width)
            for el in list(root):
                if el.tag != "SubTexture":
                    continue
                a = dict(el.attrib)
                attrs = {k: v for k, v in a.items()}
                attrs["_orig_y"] = str(int(float(attrs.get("y", "0"))) + y_off)
                frames.append((el.tag, attrs))
            y_off += img.height + 2
        total_h = max(1, y_off)
        canvas = Image.new("RGBA", (max_w, total_h), (0, 0, 0, 0))
        for img, off in sheets:
            canvas.paste(img, (0, off))
        out_png = build_images / (out_rel + ".png")
        out_xml = build_images / (out_rel + ".xml")
        out_png.parent.mkdir(parents=True, exist_ok=True)
        canvas.save(out_png)
        root = ET.Element("TextureAtlas", {"imagePath": Path(out_rel).name + ".png", "width": str(max_w), "height": str(total_h)})
        for tag, attrs in frames:
            el = ET.SubElement(root, tag)
            for k, v in attrs.items():
                if k == "_orig_y":
                    el.set("y", v)
                else:
                    el.set(k, v)
        ET.ElementTree(root).write(out_xml, encoding="utf-8", xml_declaration=True)
        return True
    except Exception as e:  # noqa: BLE001
        warn(f"atlas merge failed for {report_name}: {e}")
        return False


def build_characters(src: Path) -> None:
    chars_dir = src / "data" / "characters"
    out_dir = BUILD / "characters"
    out_dir.mkdir(parents=True, exist_ok=True)
    src_images = src / "images"
    build_images = BUILD / "images"
    if not chars_dir.is_dir():
        warn("data/characters missing")
        return
    char_names = set()
    for p in sorted(chars_dir.iterdir()):
        if p.suffix.lower() == ".json":
            data = load_json(p)
            if not isinstance(data, dict):
                continue
            name = p.stem
            fixed = fix_character_json(data, name)
            # multi-atlas handling
            image = fixed.get("image", "")
            parts = [s.strip() for s in image.split(",") if s.strip()]
            if len(parts) > 1:
                all_sparrow = all(
                    (src_images / (part + ".xml")).exists() and (src_images / (part + ".png")).exists()
                    for part in parts
                )
                if all_sparrow:
                    out_rel = f"characters/merged/{re.sub(r'[^A-Za-z0-9_]', '_', name)}"
                    if merge_sparrow_atlases(src_images, build_images, parts, out_rel, name):
                        fixed["image"] = out_rel
                    else:
                        fixed["image"] = parts[0]
                else:
                    # first part (animate folders cannot be merged easily)
                    fixed["image"] = parts[0]
                    warn(f"character {name}: using only first atlas '{parts[0]}'")
            (out_dir / f"{name}.json").write_text(json.dumps(fixed, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
            char_names.add(name)
        elif p.suffix.lower() == ".hx":
            text = convert_script(p, f"characters/{p.name}", mode="character")
            if text is not None:
                (out_dir / p.name).write_text(text, encoding="utf-8")

    # alias characters used by charts but missing JSON
    if "bf-pixel" not in char_names and (chars_dir / "bf.json").exists():
        bf = load_json(chars_dir / "bf.json")
        if isinstance(bf, dict):
            fixed = fix_character_json(bf, "bf-pixel")
            fixed["healthicon"] = "bf"
            (out_dir / "bf-pixel.json").write_text(json.dumps(fixed, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
            warn("character bf-pixel was missing; cloned from bf")

    # copy icon images that exist in raw images/icons
    icons_src = src_images / "icons"
    if icons_src.is_dir():
        for p in icons_src.iterdir():
            if p.is_file() and p.suffix.lower() == ".png":
                copy_file(p, BUILD / "images" / "icons" / p.name)


# ---------------------------------------------------------------------------
# Stages
# ---------------------------------------------------------------------------
def _inject_marks(text: str) -> str:
    lines = text.split("\n")
    out = []
    inside = False
    paren = 0
    bracket = 0
    prev_code = ""
    for i, l in enumerate(lines):
        if not inside:
            out.append(l)
            if re.search(r"function\s+onCreate\s*\(\s*\)", l):
                inside = True
            continue
        stripped = l.strip()
        starts_cont = bool(re.match(r"^(?:[)\].,?:|&+*/%<>=!-]|\.)", stripped))
        prev_ok = (not prev_code) or prev_code[-1] in ";{}:"
        if stripped and paren == 0 and bracket == 0 and not starts_cont and prev_ok:
            indent = l[: len(l) - len(l.lstrip())]
            out.append(f"{indent}__dsMarkAt({i + 1});")
        out.append(l)
        if stripped:
            prev_code = stripped
        # track paren/bracket nesting so markers are only placed at statement boundaries
        s = re.sub(r"\"(?:[^\"\\\\]|\\\\.)*\"|'(?:[^'\\\\]|\\\\.)*'", "", l)
        s = s.split("//", 1)[0]
        for ch in s:
            if ch == "(":
                paren += 1
            elif ch == ")":
                paren = max(0, paren - 1)
            elif ch == "[":
                bracket += 1
            elif ch == "]":
                bracket = max(0, bracket - 1)
        if "catch(__dsErr:Dynamic)" in l and "onCreate" in l:
            inside = False
    return "\n".join(out)


def build_stages(src: Path) -> None:
    stages_src = src / "data" / "stages"
    out_dir = BUILD / "stages"
    out_dir.mkdir(parents=True, exist_ok=True)
    if not stages_src.is_dir():
        warn("data/stages missing")
        return
    for st_dir in sorted(d for d in stages_src.iterdir() if d.is_dir()):
        name = st_dir.name
        data_path = st_dir / "data.json"
        stage_file = {
            "directory": "",
            "defaultZoom": 0.6,
            "isPixelStage": False,
            "stageUI": "normal",
            "boyfriend": [770, 100],
            "girlfriend": [400, 130],
            "opponent": [100, 100],
            "hide_girlfriend": False,
            "camera_boyfriend": [0, 0],
            "camera_opponent": [0, 0],
            "camera_girlfriend": [0, 0],
            "camera_speed": 1,
        }
        if data_path.exists():
            data = load_json(data_path)
            if isinstance(data, dict):
                for key in ("defaultZoom", "isPixelStage", "boyfriend", "girlfriend", "opponent", "hide_girlfriend",
                            "camera_boyfriend", "camera_opponent", "camera_girlfriend", "camera_speed", "directory"):
                    if key in data and data[key] is not None:
                        stage_file[key] = data[key]
        if stage_file.get("isPixelStage"):
            stage_file["stageUI"] = "pixel"
        if not stage_file.get("directory"):
            stage_file["directory"] = ""
        (out_dir / f"{name}.json").write_text(json.dumps(stage_file, indent=1), encoding="utf-8")
        script = st_dir / "script.hx"
        if script.exists():
            text = convert_script(script, f"stages/{name}.hx", mode="stage")
            if text is not None:
                if name in ("plane", "spookyEvil"):
                    text = _inject_marks(text)
                (out_dir / f"{name}.hx").write_text(text, encoding="utf-8")


# ---------------------------------------------------------------------------
# Songs
# ---------------------------------------------------------------------------
VOICE_NAMES_PLAYER = ["voices-player.ogg", "voices_player.ogg", "voicesplayer.ogg"]
VOICE_NAMES_OPP = ["voices-opp.ogg", "voices-opponent.ogg", "voices_opp.ogg", "voicesopp.ogg"]
VOICE_NAMES_COMBINED = ["voices.ogg"]


def find_file_ci(directory: Path, names: list[str]) -> Path | None:
    if not directory.is_dir():
        return None
    files = {f.name.lower(): f for f in directory.iterdir() if f.is_file()}
    for n in names:
        if n in files:
            return files[n]
    return None


def build_songs(src: Path) -> dict:
    songs_src = src / "songs"
    song_info: dict = {}
    if not songs_src.is_dir():
        warn("songs/ missing")
        return song_info
    for song_dir in sorted(d for d in songs_src.iterdir() if d.is_dir()):
        folder = song_dir.name
        charts_dir = song_dir / "charts"
        chart_files = {}
        if charts_dir.is_dir():
            for d in ("easy", "normal", "hard"):
                f = charts_dir / f"{d}.json"
                if f.exists():
                    chart_files[d] = f
        if not chart_files:
            warn(f"song {folder}: no charts found")
            continue
        charts_data = {}
        for d, f in chart_files.items():
            data = load_json(f)
            if isinstance(data, dict):
                charts_data[d] = data
        if not charts_data:
            warn(f"song {folder}: charts unreadable")
            continue

        # special chart quirks
        if folder == "titular" and "hard" in charts_data:
            charts_data = {"easy": charts_data["hard"], "normal": charts_data["hard"], "hard": charts_data["hard"]}
        if "normal" not in charts_data:
            src_diff = "hard" if "hard" in charts_data else sorted(charts_data.keys())[0]
            charts_data["normal"] = charts_data[src_diff]
            warn(f"song {folder}: normal chart missing, using {src_diff}")
        if "easy" not in charts_data:
            src_diff = "normal" if "normal" in charts_data else sorted(charts_data.keys())[0]
            charts_data["easy"] = charts_data[src_diff]
            warn(f"song {folder}: easy chart missing, using {src_diff}")

        # canonical song object
        first = charts_data.get("hard") or charts_data.get("normal")
        song_obj = first.get("song") if isinstance(first, dict) else None
        if not isinstance(song_obj, dict):
            warn(f"song {folder}: chart has no song object")
            continue
        canonical = song_obj.get("song") or folder
        if not isinstance(canonical, str):
            canonical = folder
        formatted = format_song_path(canonical)
        if not formatted:
            formatted = format_song_path(folder)

        # audio
        audio_dir = song_dir / "audio"
        out_audio = BUILD / "songs" / formatted
        out_audio.mkdir(parents=True, exist_ok=True)
        inst = find_file_ci(audio_dir, ["inst.ogg", "inst.mp3"])
        if inst:
            copy_file(inst, out_audio / "Inst.ogg")
        else:
            warn(f"song {folder}: Inst.ogg missing")
        player = find_file_ci(audio_dir, VOICE_NAMES_PLAYER)
        opp = find_file_ci(audio_dir, VOICE_NAMES_OPP)
        combined = find_file_ci(audio_dir, VOICE_NAMES_COMBINED)
        has_voices = False
        if player and opp:
            copy_file(player, out_audio / "Voices-Player.ogg")
            copy_file(opp, out_audio / "Voices-Opponent.ogg")
            copy_file(player, out_audio / "Voices.ogg")
            has_voices = True
        elif combined:
            copy_file(combined, out_audio / "Voices-Player.ogg")
            copy_file(combined, out_audio / "Voices.ogg")
            has_voices = True
        elif player or opp:
            first_v = player or opp
            copy_file(first_v, out_audio / "Voices-Player.ogg")
            copy_file(first_v, out_audio / "Voices.ogg")
            if opp:
                copy_file(opp, out_audio / "Voices-Opponent.ogg")
            has_voices = True
        else:
            warn(f"song {folder}: no vocals; needsVoices=false")

        # charts
        out_song_dir = BUILD / "data" / formatted
        out_song_dir.mkdir(parents=True, exist_ok=True)
        diff_suffix = {"normal": "", "easy": "-easy", "hard": "-hard"}
        info = {
            "folder": folder,
            "song": canonical,
            "formatted": formatted,
            "stage": "stage",
            "player1": "bf",
            "player2": "dad",
            "gfVersion": "gf",
            "bpm": 100,
            "audio": {"inst": bool(inst), "voices": has_voices},
            "difficulties": [],
        }
        # Collect consistent metadata across difficulties (prefer hard, then normal, then easy)
        song_meta = {}
        for meta_key in ("player1", "player2", "player3", "gfVersion", "stage", "speed", "bpm"):
            for md in ("hard", "normal", "easy"):
                md_song = charts_data.get(md, {}).get("song") if isinstance(charts_data.get(md), dict) else None
                if isinstance(md_song, dict):
                    val = md_song.get(meta_key)
                    if val not in (None, ""):
                        song_meta[meta_key] = val
                        break
        for d in ("easy", "normal", "hard"):
            data = copy.deepcopy(charts_data[d])
            sobj = data.get("song")
            if not isinstance(sobj, dict):
                continue
            sobj["song"] = canonical
            sobj["needsVoices"] = has_voices
            for meta_key in ("player1", "player2", "player3", "gfVersion", "stage", "speed", "bpm"):
                if meta_key in song_meta and not sobj.get(meta_key):
                    sobj[meta_key] = song_meta[meta_key]
            if not sobj.get("player1"):
                sobj["player1"] = "bf"
            if not sobj.get("player2"):
                sobj["player2"] = "dad"
            if not sobj.get("gfVersion"):
                sobj["gfVersion"] = sobj.get("player3") or "gf"
            if not sobj.get("stage"):
                sobj["stage"] = "stage"
            if not sobj.get("speed"):
                sobj["speed"] = 2.0
            if not sobj.get("bpm"):
                sobj["bpm"] = 100
            if sobj.get("events") is None:
                sobj["events"] = []
            notes = sobj.get("notes")
            if not isinstance(notes, list):
                notes = []
            for sec in notes:
                if not isinstance(sec, dict):
                    continue
                if sec.get("sectionNotes") is None:
                    sec["sectionNotes"] = []
                if "mustHitSection" not in sec:
                    sec["mustHitSection"] = False
                if sec.get("sectionBeats") is None:
                    sec["sectionBeats"] = 4
                if sec.get("bpm") is None:
                    sec["bpm"] = sobj.get("bpm", 100)
                if "changeBPM" not in sec:
                    sec["changeBPM"] = False
                if "gfSection" not in sec:
                    sec["gfSection"] = False
                if "altAnim" not in sec:
                    sec["altAnim"] = False
                clean = []
                dropped_extra = 0
                for n in sec["sectionNotes"]:
                    if not isinstance(n, list) or len(n) < 3:
                        continue
                    try:
                        t = float(n[0])
                        lane = int(n[1])
                        sus = float(n[2]) if n[2] not in (None, "") else 0.0
                    except (TypeError, ValueError):
                        continue
                    if lane >= 8:
                        # NMV multi-playfield charts (e.g. SONG.lanes == 3) use lanes 8-11
                        # for a third strumline that stock Psych 0.7.3 cannot display.
                        dropped_extra += 1
                        continue
                    if lane < 0:
                        continue
                    if sus < 0:
                        sus = 0.0
                    nt = n[3] if len(n) > 3 and isinstance(n[3], str) else ""
                    clean.append([t, lane, sus, nt])
                if dropped_extra:
                    warn(f"song {folder} {d}: dropped {dropped_extra} notes from extra strumline (Psych has 2 playfields)")
                sec["sectionNotes"] = clean
            sobj["notes"] = notes
            dump_json(out_song_dir / f"{formatted}{diff_suffix[d]}.json", data)
            info["difficulties"].append(d)
            if d == "normal":
                info["stage"] = sobj.get("stage") or info["stage"]
                info["player1"] = sobj.get("player1") or info["player1"]
                info["player2"] = sobj.get("player2") or info["player2"]
                info["gfVersion"] = sobj.get("gfVersion") or info["gfVersion"]
                info["bpm"] = sobj.get("bpm") or info["bpm"]

        # events
        events_src = charts_dir / "events.json"
        if not events_src.exists():
            alt = song_dir / "events.json"
            if alt.exists():
                events_src = alt
        if events_src.exists():
            ev = load_json(events_src)
            if isinstance(ev, dict):
                ev_song = ev.get("song", ev)
                if isinstance(ev_song, dict):
                    evs = ev_song.get("events") or []
                    dump_json(out_song_dir / "events.json", {"song": {"events": evs}})

        # song data files (metadata, lyrics, extra)
        for cand in [song_dir / "metadata.json"]:
            if cand.exists():
                copy_json_file(cand, out_song_dir / "metadata.json")
        data_sub = song_dir / "data"
        if data_sub.is_dir():
            for f in sorted(data_sub.iterdir()):
                if f.is_file() and f.suffix.lower() == ".json":
                    copy_json_file(f, out_song_dir / f.name)
                elif f.is_file() and f.suffix.lower() in (".txt", ".xml"):
                    copy_file(f, out_song_dir / f.name)

        # song scripts (root + scripts/ subfolder, flattened as Psych loads data/<song>/*.hx)
        scripts = []
        for pat in ("*.hx", "scripts/*.hx"):
            scripts.extend(sorted(song_dir.glob(pat)))
        used_names = set()
        for sp in scripts:
            base = sp.name
            if base in used_names:
                base = sp.parent.name + "_" + base
            used_names.add(base)
            text = convert_script(sp, f"data/{formatted}/{base}", mode="play")
            if text is not None:
                (out_song_dir / base).write_text(text, encoding="utf-8")

        song_info[formatted] = info
        REPORT["songs"][formatted] = info
        print(f"song {folder} -> {formatted} ({len(info['difficulties'])} charts, voices={has_voices})")

    return song_info


def copy_json_file(src: Path, dst: Path) -> None:
    data = load_json(src)
    if data is not None:
        dump_json(dst, data)
    else:
        copy_file(src, dst)


# ---------------------------------------------------------------------------
# data/scripts and custom notetypes
# ---------------------------------------------------------------------------
def build_data_scripts(src: Path) -> None:
    ds_src = src / "data" / "scripts"
    if ds_src.is_dir():
        for p in sorted(ds_src.rglob("*.hx")):
            rel = p.relative_to(ds_src).as_posix()
            text = convert_script(p, f"data/scripts/{rel}", mode="play")
            if text is not None:
                out = BUILD / "data" / "scripts" / rel
                out.parent.mkdir(parents=True, exist_ok=True)
                out.write_text(text, encoding="utf-8")
    nt_src = src / "data" / "notetypes"
    if nt_src.is_dir():
        for p in sorted(nt_src.glob("*.hx")):
            text = convert_script(p, f"custom_notetypes/{p.name}", mode="play")
            if text is not None:
                out = BUILD / "custom_notetypes" / p.name
                out.parent.mkdir(parents=True, exist_ok=True)
                out.write_text(text, encoding="utf-8")


# ---------------------------------------------------------------------------
# Global scripts
# ---------------------------------------------------------------------------
def build_global_scripts(src: Path) -> None:
    out_dir = BUILD / "scripts"
    out_dir.mkdir(parents=True, exist_ok=True)
    handled = {"Events.hx", "UI.hx", "ComposerIntro.hx"}
    for name in sorted(handled):
        override = SOURCE / "scripts" / name
        if override.exists():
            copy_file(override, out_dir / name)
            REPORT["overrides"].append(f"scripts/{name}")
        else:
            raw_f = src / "scripts" / name
            if raw_f.exists():
                text = convert_script(raw_f, f"scripts/{name}", mode="play")
                if text is not None:
                    (out_dir / name).write_text(text, encoding="utf-8")
                    warn(f"global script {name} used auto-conversion (no override)")


# ---------------------------------------------------------------------------
# Weeks / Freeplay
# ---------------------------------------------------------------------------
WEEK_COLORS = [
    [146, 113, 253], [241, 61, 61], [66, 173, 255], [72, 219, 130],
    [255, 176, 66], [219, 94, 255], [255, 105, 180], [96, 255, 224],
    [255, 208, 72], [120, 160, 255], [180, 255, 105], [255, 120, 72],
]


def pretty_label(label: str) -> str:
    special = {
        "Week1": "Week 1",
        "Week20": "Week 20",
        "Week2MONSTER": "Week 2: Monster",
        "Week3": "Week 3",
        "Week4": "Week 4",
        "Weekend1": "Weekend 1",
        "Shitstop": "Spaghetti Stop",
        "Troubleshootin": "Troubleshootin'",
        "EXE": "EXE",
        "Ourple": "Ourple",
        "Misc": "Bonus: Misc",
        "Sky": "Bonus: Sky",
        "Online": "Bonus: Online",
        "Crunchin": "Bonus: Crunchin'",
        "Impostor": "Bonus: Impostor",
        "Execution": "Bonus: Execution",
        "Roots": "Bonus: Roots",
        "Tricky": "Bonus: Tricky",
        "Whitty": "Bonus: Whitty",
        "Madness": "Bonus: Madness",
        "Tutorial": "Tutorial",
        "Legacy": "Bonus: Legacy",
        "Bobos": "Bonus: Bobos",
    }
    return special.get(label, label)


def week_id_for(label: str, used: set) -> str:
    base = re.sub(r"[^a-z0-9]+", "", label.lower())
    if not base:
        base = "bonus"
    # prefix so we never collide with Psych's built-in weeks (tutorial, week1..week7)
    w = "ds-" + base
    i = 2
    while w in used:
        w = f"ds-{base}{i}"
        i += 1
    used.add(w)
    return w


def build_weeks(src: Path, song_info: dict) -> None:
    weeks_out = BUILD / "weeks"
    weeks_out.mkdir(parents=True, exist_ok=True)
    freeplay = {}
    fp_path = src / "data" / "freeplay.json"
    if fp_path.exists():
        raw_fp = load_json(fp_path)
        if isinstance(raw_fp, dict):
            freeplay = raw_fp

    # map formatted song -> freeplay entry info
    fp_by_formatted = {}
    for entry in freeplay.get("data") or []:
        if not isinstance(entry, dict):
            continue
        name = entry.get("name") or ""
        fmt = format_song_path(str(name))
        if fmt in song_info and fmt not in fp_by_formatted:
            fp_by_formatted[fmt] = entry
        elif fmt not in song_info:
            # try matching chart name ignoring punctuation
            for k, v in song_info.items():
                if format_song_path(v["song"]) == fmt:
                    fp_by_formatted[k] = entry
                    break

    groups = []  # (section, label, [formatted...], [entries...])
    group_index = {}

    def add_to_group(section: str, label: str, fmt: str, icon: str) -> None:
        key = (section, label)
        if key not in group_index:
            group_index[key] = len(groups)
            groups.append({"section": section, "label": label, "songs": [], "icons": []})
        g = groups[group_index[key]]
        if fmt not in g["songs"]:
            g["songs"].append(fmt)
            g["icons"].append(icon)

    for entry in freeplay.get("data") or []:
        if not isinstance(entry, dict):
            continue
        name = entry.get("name") or ""
        fmt = format_song_path(str(name))
        if fmt not in song_info:
            continue
        section = str(entry.get("section") or "BONUS")
        label = str(entry.get("label") or "Bonus")
        add_to_group(section, label, fmt, str(entry.get("icon") or "bf"))

    # songs not in freeplay.json: 115-jammer, bobos-chicken, soretro and any others
    extras = {
        "115-jammer": ("BONUS", "Madness", "jammer"),
        "bobos-chicken": ("BONUS", "Bobos", "dd"),
        "soretro": ("BONUS", "Legacy", "retro"),
    }
    for fmt, info in song_info.items():
        if fmt in fp_by_formatted:
            continue
        sec, label, icon = extras.get(fmt, ("BONUS", "Bonus", "bf"))
        add_to_group(sec, label, fmt, icon)

    # order: story groups first (in first appearance order), then bonus
    story_groups = [g for g in groups if g["section"].upper() == "STORY MODE"]
    other_groups = [g for g in groups if g["section"].upper() != "STORY MODE"]
    ordered = story_groups + other_groups
    # keep only non-empty
    ordered = [g for g in ordered if g["songs"]]

    used_ids = set()
    week_list = []
    color_i = 0
    for gi, g in enumerate(ordered):
        wid = week_id_for(g["label"], used_ids)
        week_list.append(wid)
        songs_entries = []
        for fmt, icon in zip(g["songs"], g["icons"]):
            info = song_info[fmt]
            songs_entries.append([info["song"], icon or "bf", list(WEEK_COLORS[color_i % len(WEEK_COLORS)])])
        first_info = song_info[g["songs"][0]]
        week = {
            "songs": songs_entries,
            # stock Psych menu characters/background (custom NMV ones are not in vanilla assets)
            "weekCharacters": ["dad", "bf", "gf"],
            "weekBackground": "stage",
            "weekBefore": "",
            "storyName": pretty_label(g["label"]),
            "weekName": pretty_label(g["label"]),
            "freeplayColor": list(WEEK_COLORS[color_i % len(WEEK_COLORS)]),
            "startUnlocked": True,
            "hiddenUntilUnlocked": False,
            "hideStoryMode": g["section"].upper() != "STORY MODE",
            "hideFreeplay": False,
            "difficulties": "",
        }
        (weeks_out / f"{wid}.json").write_text(json.dumps(week, indent=1), encoding="utf-8")
        REPORT["weeks"].append({"id": wid, "label": g["label"], "section": g["section"], "songs": g["songs"]})
        color_i += 1
    (weeks_out / "weekList.txt").write_text("\n".join(week_list) + "\n", encoding="utf-8")


# ---------------------------------------------------------------------------
# pack.json / pack.png
# ---------------------------------------------------------------------------
def build_pack(src: Path) -> None:
    meta = {}
    if (src / "meta.json").exists():
        m = load_json(src / "meta.json")
        if isinstance(m, dict):
            meta = m
    pack = {
        "name": MOD_NAME,
        "description": MOD_DESC,
        "restart": True,
        "color": [255, 66, 132],
        "iconFramerate": 0,
    }
    (BUILD / "pack.json").write_text(json.dumps(pack, indent=1), encoding="utf-8")

    # pack.png (150x150)
    try:
        from PIL import Image
    except Exception as e:  # noqa: BLE001
        warn(f"Pillow not available, pack.png skipped: {e}")
        return
    icon_rel = str(meta.get("iconFile") or "UI/window/icons/64").replace("\\", "/")
    candidates = [
        src / "images" / (icon_rel + ".png"),
        src / "images" / (icon_rel + ".PNG"),
        src / "images" / "UI" / "window" / "icons" / "64.png",
    ]
    icon_path = next((c for c in candidates if c.exists()), None)
    try:
        if icon_path is not None:
            img = Image.open(icon_path).convert("RGBA")
            img = img.resize((150, 150), Image.LANCZOS)
            img.save(BUILD / "pack.png")
        else:
            img = Image.new("RGBA", (150, 150), (255, 66, 132, 255))
            img.save(BUILD / "pack.png")
            warn("pack.png source icon not found; generated solid color icon")
    except Exception as e:  # noqa: BLE001
        warn(f"pack.png generation failed: {e}")


# ---------------------------------------------------------------------------
# source/ overrides (hand written files applied last)
# ---------------------------------------------------------------------------
def apply_overrides() -> None:
    if not SOURCE.is_dir():
        return
    for p in sorted(SOURCE.rglob("*")):
        if not p.is_file():
            continue
        rel = p.relative_to(SOURCE).as_posix()
        if rel.startswith("."):
            continue
        dst = BUILD / rel
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(p, dst)
        if rel not in REPORT["overrides"]:
            REPORT["overrides"].append(rel)
        write_mirror(rel, p.read_text(encoding="utf-8", errors="replace"))


# ---------------------------------------------------------------------------
# Verification of the assembled mod
# ---------------------------------------------------------------------------
BUILTIN_STAGES = {"stage", "spooky", "philly", "limo", "mall", "mallEvil", "school", "schoolEvil", "tank"}


def verify_build(song_info: dict) -> None:
    errors: list[str] = []

    def err(msg: str) -> None:
        errors.append(msg)
        warn("verify: " + msg)

    # Charts and audio for every song/difficulty
    for fmt, info in song_info.items():
        audio_dir = BUILD / "songs" / fmt
        if not (audio_dir / "Inst.ogg").exists():
            err(f"{fmt}: missing songs/{fmt}/Inst.ogg")
        if info["audio"].get("voices") and not (audio_dir / "Voices-Player.ogg").exists():
            err(f"{fmt}: missing songs/{fmt}/Voices-Player.ogg")
        for d, suffix in (("easy", "-easy"), ("normal", ""), ("hard", "-hard")):
            p = BUILD / "data" / fmt / f"{fmt}{suffix}.json"
            if not p.exists():
                err(f"{fmt}: missing chart {p.name}")
                continue
            data = load_json(p) if p.exists() else None
            sobj = data.get("song") if isinstance(data, dict) else None
            if not isinstance(sobj, dict):
                err(f"{fmt}: chart {p.name} has no song object")
                continue
            if sobj.get("song") != info["song"]:
                err(f"{fmt}: chart {p.name} song name {sobj.get('song')!r} != {info['song']!r}")
            notes = sobj.get("notes")
            if not isinstance(notes, list):
                err(f"{fmt}: chart {p.name} notes is not a list")
                continue
            count = 0
            bad = 0
            for sec in notes:
                if not isinstance(sec, dict):
                    bad += 1
                    continue
                for n in sec.get("sectionNotes") or []:
                    if (not isinstance(n, list) or len(n) != 4 or not isinstance(n[1], int)
                            or n[1] < 0 or n[1] > 7 or not isinstance(n[3], str)):
                        bad += 1
                    else:
                        count += 1
            if bad:
                err(f"{fmt}: chart {p.name} has {bad} malformed notes")
            if count == 0 and d == "normal":
                err(f"{fmt}: chart {p.name} has no notes")
            stage = sobj.get("stage") or ""
            if stage and stage not in BUILTIN_STAGES and not (BUILD / "stages" / f"{stage}.json").exists():
                err(f"{fmt}: stage {stage!r} not found")
            for ckey in ("player1", "player2", "gfVersion"):
                c = sobj.get(ckey)
                if isinstance(c, str) and c and not (BUILD / "characters" / f"{c}.json").exists():
                    err(f"{fmt}: character {c!r} ({ckey}) not found")
        evp = BUILD / "data" / fmt / "events.json"
        if evp.exists():
            ev = load_json(evp)
            if not isinstance(ev, dict) or not isinstance(ev.get("song"), dict):
                err(f"{fmt}: invalid events.json")

    # Weeks reference real charts
    week_list = (BUILD / "weeks" / "weekList.txt")
    listed = [w.strip() for w in week_list.read_text(encoding="utf-8").splitlines() if w.strip()] if week_list.exists() else []
    if not listed:
        err("weeks/weekList.txt is missing or empty")
    for wid in listed:
        wp = BUILD / "weeks" / f"{wid}.json"
        if not wp.exists():
            err(f"week {wid}: file missing")
            continue
        w = load_json(wp)
        for entry in (w or {}).get("songs") or []:
            sname = entry[0] if isinstance(entry, list) and entry else ""
            fmt = format_song_path(str(sname))
            if fmt not in song_info:
                err(f"week {wid}: song {sname!r} has no chart data")
            elif not (BUILD / "data" / fmt / f"{fmt}.json").exists():
                err(f"week {wid}: song {sname!r} chart file missing")

    REPORT["verifyErrors"] = errors
    print("verify errors:", len(errors))


# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
def main() -> None:
    if not RAW.exists():
        raise SystemExit("raw/ does not exist (run tools/fetch_drive.py first)")
    src = find_source_root()
    print("source root:", src)

    if BUILD.exists():
        shutil.rmtree(BUILD)
    BUILD.mkdir(parents=True)
    if MIRROR.exists():
        shutil.rmtree(MIRROR)
    MIRROR.mkdir(parents=True)
    DIST.mkdir(parents=True, exist_ok=True)

    copy_assets(src)
    build_characters(src)
    build_stages(src)
    song_info = build_songs(src)
    build_data_scripts(src)
    build_global_scripts(src)
    build_weeks(src, song_info)
    build_pack(src)
    apply_overrides()
    verify_build(song_info)

    # zip: dist/new-dsides.zip containing new-dsides/...
    zip_path = DIST / "new-dsides.zip"
    if zip_path.exists():
        zip_path.unlink()

    import zipfile

    print("zipping mod folder ...")
    with zipfile.ZipFile(zip_path, "w", zipfile.ZIP_DEFLATED, compresslevel=1) as zf:
        for p in sorted(BUILD.rglob("*")):
            if p.is_file():
                arc = "new-dsides/" + p.relative_to(BUILD).as_posix()
                zf.write(p, arc)

    REPORT["buildFiles"] = sum(1 for p in BUILD.rglob("*") if p.is_file())
    REPORT["zipBytes"] = zip_path.stat().st_size if zip_path.exists() else 0
    REPORT["counts"] = {
        "songs": len(song_info),
        "weeks": len(REPORT["weeks"]),
        "convertedScripts": len(REPORT["converted"]),
        "scriptsWithLeftovers": len(REPORT["scriptWarnings"]),
        "warnings": len(REPORT["warnings"]),
        "verifyErrors": len(REPORT.get("verifyErrors", [])),
    }
    (ROOT / "port-report.json").write_text(json.dumps(REPORT, indent=1), encoding="utf-8")
    print(json.dumps(REPORT["counts"], indent=1))
    print("build files:", REPORT["buildFiles"], "zip size MiB:", round(REPORT["zipBytes"] / 1048576, 1))
    print("warnings:", len(REPORT["warnings"]))
    for w in REPORT["warnings"][:40]:
        print(" -", w)
    print("scripts with leftovers:", len(REPORT["scriptWarnings"]))
    for k in sorted(REPORT["scriptWarnings"])[:40]:
        print(" *", k, "->", REPORT["scriptWarnings"][k][0] if REPORT["scriptWarnings"][k] else "")


if __name__ == "__main__":
    main()
