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


def convert_script(src: Path, rel_mirror: str, *, mode: str = "play", note_type: str | None = None) -> str | None:
    try:
        raw_text = src.read_text(encoding="utf-8-sig")
    except Exception as e:  # noqa: BLE001
        warn(f"could not read {src}: {e}")
        return None
    try:
        out = convert(raw_text, mode=mode, note_type=note_type)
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

    build_note_skins(src)
    normalize_custom_note_atlases(src)
    normalize_animate_atlases()


_RAW_IMG_CACHE: dict = {"src": None, "index": {}}


def raw_image(src: Path, rel: str) -> Path | None:
    """Case-insensitive lookup of a file under raw images/."""
    rel = rel.replace("\\", "/").strip("/")
    if _RAW_IMG_CACHE["src"] != src:
        idx = {}
        root = src / "images"
        if root.is_dir():
            for p in root.rglob("*"):
                if p.is_file():
                    idx[p.relative_to(root).as_posix().lower()] = p
        _RAW_IMG_CACHE["src"] = src
        _RAW_IMG_CACHE["index"] = idx
    idx = _RAW_IMG_CACHE["index"]
    p = idx.get(rel.lower())
    if p is not None:
        return p
    # try stripping or adding common extensions
    for cand in (rel + ".png", rel + ".xml", rel + ".json", rel + ".txt"):
        p = idx.get(cand.lower())
        if p is not None:
            return p
    return None


NOTE_SKINS: dict = {}
SPLASH_INFO: dict = {}


def _parse_atlas(xml_path: Path):
    try:
        tree = ET.parse(xml_path)
        root = tree.getroot()
    except Exception as e:  # noqa: BLE001
        warn(f"could not parse atlas {xml_path.name}: {e}")
        return None, None
    items = []
    for el in list(root):
        if el.tag == "SubTexture":
            items.append(dict(el.attrib))
    return root, items


def _build_alias_frames(items: list[dict], candidates_map: dict[str, list[str]]) -> tuple[list[dict], list[str]]:
    """Given original SubTexture attrs and target->candidate source prefixes,
    return extra aliased attrs (not mutating originals) and missing targets."""
    by_name = {str(a.get("name", "")): a for a in items}
    extra: list[dict] = []
    missing: list[str] = []

    def frames_for(prefix: str):
        out = []
        for name in by_name:
            if not name.startswith(prefix):
                continue
            rem = name[len(prefix):]
            if rem != "" and not rem.isdigit():
                continue
            out.append((name, rem))
        return out

    for target, cands in candidates_map.items():
        found = False
        for cand in cands:
            if not cand:
                continue
            matches = frames_for(cand)
            if not matches:
                continue
            for name, rem in matches:
                new_name = target + rem
                if new_name == name or new_name in by_name:
                    found = True
                    continue
                a = dict(by_name[name])
                a["name"] = new_name
                by_name[new_name] = a
                extra.append(a)
                found = True
        if not found:
            missing.append(target)
    return extra, missing


_COLORS = ["purple", "blue", "green", "red"]
_DIRS = ["left", "down", "up", "right"]
_DIR_CAP = ["LEFT", "DOWN", "UP", "RIGHT"]


def _write_note_atlas(src_xml: Path, src_png: Path, out_stem: Path, skin_data: dict | None,
                      report_name: str) -> bool:
    root, items = _parse_atlas(src_xml)
    if items is None:
        return False
    by_name = {str(a.get("name", "")): a for a in items}
    candidates: dict[str, list[str]] = {}
    missing: list[str] = []
    if isinstance(skin_data, dict):
        note_anims = skin_data.get("noteAnimations") or []
        for i, color in enumerate(_COLORS):
            direction = _DIRS[i]
            entry = note_anims[i] if i < len(note_anims) else []
            names = {}
            for sub in entry if isinstance(entry, list) else []:
                if not isinstance(sub, dict):
                    continue
                kind = sub.get("anim")
                nm = sub.get("xmlName")
                if isinstance(kind, str) and isinstance(nm, str) and nm:
                    names[kind] = nm
            scroll_cands = [names.get("scroll"), color, direction, f"arrow static {direction}", f"arrow{_DIR_CAP[i]}"]
            hold_cands = [names.get("hold"), f"{color} hold piece", f"{direction} hold piece", "hold piece", "purple hold piece"]
            end_cands = [names.get("holdend"), f"{color} hold end", f"{direction} hold end", "end hold", "hold end",
                         "purple hold end", "pruple end hold"]
            candidates[f"{color}0"] = [c for c in scroll_cands if c]
            candidates[f"{color} hold piece"] = [c for c in hold_cands if c]
            candidates[f"{color} hold end"] = [c for c in end_cands if c]
            if color == "purple":
                candidates["pruple end hold"] = [c for c in end_cands if c]
        rec = skin_data.get("receptorAnimations") or []
        for i, direction in enumerate(_DIRS):
            entry = rec[i] if i < len(rec) else []
            names = {}
            for sub in entry if isinstance(entry, list) else []:
                if not isinstance(sub, dict):
                    continue
                kind = sub.get("anim")
                nm = sub.get("xmlName")
                if isinstance(kind, str) and isinstance(nm, str) and nm:
                    names[kind] = nm
            static_cands = [names.get("static"), f"arrow static {direction}", f"arrow{_DIR_CAP[i]}"]
            press_cands = [names.get("pressed"), f"{direction} press"]
            confirm_cands = [names.get("confirm"), f"{direction} confirm"]
            candidates[f"arrow{_DIR_CAP[i]}"] = [c for c in static_cands if c]
            candidates[f"{direction} press"] = [c for c in press_cands if c]
            candidates[f"{direction} confirm"] = [c for c in confirm_cands if c]
    else:
        for i, color in enumerate(_COLORS):
            direction = _DIRS[i]
            candidates[f"{color}0"] = [color, direction, f"arrow static {direction}", f"arrow{_DIR_CAP[i]}"]
            candidates[f"{color} hold piece"] = [f"{color} hold piece", f"{direction} hold piece", "hold piece",
                                                 "purple hold piece"]
            candidates[f"{color} hold end"] = [f"{color} hold end", f"{direction} hold end", "end hold", "hold end",
                                               "pruple end hold", "purple hold end"]
            if color == "purple":
                candidates["pruple end hold"] = candidates[f"{color} hold end"]
            candidates[f"arrow{_DIR_CAP[i]}"] = [f"arrow static {direction}", f"arrow{_DIR_CAP[i]}"]
            candidates[f"{direction} press"] = [f"{direction} press"]
            candidates[f"{direction} confirm"] = [f"{direction} confirm"]

    extra, missing = _build_alias_frames(items, candidates)
    # synthesize missing hold frames from the matching head note frame so
    # every skin has valid sustain animations
    by_name_all = {str(a.get("name", "")): a for a in (items + extra)}

    def frames_starting(prefix: str):
        res = []
        for n, a in by_name_all.items():
            if n.startswith(prefix):
                rem = n[len(prefix):]
                if rem == "" or rem.isdigit():
                    res.append((n, rem, a))
        return res

    # synthesize missing head frames so custom note folders with a single
    # frame (e.g. BulletNote0000) still give Psych all four note colours
    for color in _COLORS:
        tgt = f"{color}0"
        if frames_starting(tgt):
            continue
        srcs = []
        for other in _COLORS:
            if other != color:
                srcs = frames_starting(f"{other}0")
                if srcs:
                    break
        if not srcs:
            for n, a in by_name_all.items():
                low = n.lower()
                if any(low.startswith(x) for x in (
                        "arrow", "hold", "end", "pruple", "purple", "blue", "green", "red",
                        "left", "down", "up", "right")):
                    continue
                digits = ""
                for ch in reversed(n):
                    if ch.isdigit():
                        digits = ch + digits
                    else:
                        break
                srcs = [(n, digits or "0000", a)]
                break
        if not srcs:
            continue
        src_name, rem, src_attr = srcs[0]
        new_name = tgt + (rem if rem else "0000")
        if new_name not in by_name_all:
            a = dict(src_attr)
            a["name"] = new_name
            by_name_all[new_name] = a
            extra.append(a)

    for color in _COLORS:
        for kind, src_pref in (("hold piece", f"{color}0"), ("hold end", f"{color} hold piece")):
            tgt = f"{color} {kind}"
            if frames_starting(tgt):
                continue
            srcs = frames_starting(src_pref)
            if not srcs:
                continue
            src_name, rem, src_attr = srcs[0]
            new_name = tgt + (rem if rem else "0000")
            if new_name in by_name_all:
                continue
            a = dict(src_attr)
            a["name"] = new_name
            by_name_all[new_name] = a
            extra.append(a)
            if color == "purple" and kind == "hold end":
                typo = dict(a)
                typo["name"] = "pruple end hold" + (rem if rem else "0000")
                if typo["name"] not in by_name_all:
                    by_name_all[typo["name"]] = typo
                    extra.append(typo)
    # ensure every critical note frame family exists; warn about missing ones
    critical_missing = []
    for tgt in candidates:
        if any(tgt.startswith(c) for c in _COLORS) or tgt.startswith("arrow"):
            if not frames_starting(tgt):
                critical_missing.append(tgt)
    if critical_missing:
        warn(f"note atlas {report_name}: missing frames for {', '.join(sorted(set(critical_missing))[:8])}")

    out_root = ET.Element("TextureAtlas", {
        "imagePath": out_stem.name + ".png",
    })
    if root is not None:
        for k in ("width", "height"):
            if root.attrib.get(k):
                out_root.set(k, root.attrib[k])
    for a in items + extra:
        el = ET.SubElement(out_root, "SubTexture")
        for k, v in a.items():
            el.set(k, str(v))
    out_stem.parent.mkdir(parents=True, exist_ok=True)
    ET.ElementTree(out_root).write(str(out_stem) + ".xml", encoding="utf-8", xml_declaration=True)
    copy_file(src_png, Path(str(out_stem) + ".png"))
    return True


def _build_splash_from_skin(src: Path, skin_data: dict, splash_tex: str, out_rel: str) -> bool:
    xmlp = raw_image(src, splash_tex + ".xml")
    pngp = raw_image(src, splash_tex + ".png")
    if xmlp is None or pngp is None:
        return False
    root, items = _parse_atlas(xmlp)
    if items is None:
        return False
    by_name = {str(a.get("name", "")): a for a in items}
    has_psych_names = any(n.startswith("note splash ") for n in by_name)
    out_root = ET.Element("TextureAtlas", {"imagePath": Path(out_rel).name + ".png"})
    if has_psych_names:
        for a in items:
            el = ET.SubElement(out_root, "SubTexture")
            for k, v in a.items():
                el.set(k, str(v))
    else:
        entries = skin_data.get("noteSplashAnimations") or []
        extra: list[dict] = []
        added_targets = set()
        for i, color in enumerate(_COLORS):
            entry = entries[i] if i < len(entries) and isinstance(entries[i], dict) else {}
            prefixes = []
            nm = entry.get("xmlName") if isinstance(entry, dict) else None
            if isinstance(nm, str) and nm:
                prefixes.append(nm)
            prefixes.extend(["SplashLol", "note splash " + color, "splash1", color])
            frames = []
            for prefix in prefixes:
                for name in by_name:
                    if name.startswith(prefix) and (len(name) == len(prefix) or name[len(prefix):].isdigit()):
                        frames.append((name, name[len(prefix):]))
                if frames:
                    break
            if not frames:
                continue
            target_prefix = f"note splash {color} 1"
            if target_prefix in by_name:
                continue
            for name, rem in frames:
                new_name = target_prefix + rem
                if new_name in by_name or new_name in added_targets:
                    continue
                a = dict(by_name[name])
                a["name"] = new_name
                extra.append(a)
                added_targets.add(new_name)
        if not extra:
            warn(f"no splash frames found for {splash_tex}")
            return False
        for a in items + extra:
            el = ET.SubElement(out_root, "SubTexture")
            for k, v in a.items():
                el.set(k, str(v))
    out_xml = BUILD / "images" / (out_rel + ".xml")
    out_png = BUILD / "images" / (out_rel + ".png")
    out_xml.parent.mkdir(parents=True, exist_ok=True)
    ET.ElementTree(out_root).write(out_xml, encoding="utf-8", xml_declaration=True)
    copy_file(pngp, out_png)
    txt = out_xml.with_suffix(".txt")
    txt.write_text("note splash\n24 24\n" + "\n".join(["0 0"] * 8) + "\n", encoding="utf-8")
    return True


def _build_pixel_note_sheets(xmlp: Path, pngp: Path) -> None:
    """Compose Psych's pixelUI note spritesheets from the pixel noteskin atlas."""
    try:
        from PIL import Image
    except Exception:  # noqa: BLE001
        return
    root, items = _parse_atlas(xmlp)
    if items is None or root is None:
        return
    try:
        sheet = Image.open(pngp).convert("RGBA")
    except Exception:  # noqa: BLE001
        return
    cell = 17
    for a in items:
        try:
            cell = max(cell, int(float(a.get("width", 0))), int(float(a.get("height", 0))))
        except (TypeError, ValueError):
            pass
    by_name = {str(a.get("name", "")): a for a in items}

    def find_attr(*prefixes):
        for pref in prefixes:
            if not pref:
                continue
            lower = pref.lower()
            for n, a in by_name.items():
                nl = n.lower()
                if nl == lower or (nl.startswith(lower) and nl[len(lower):].isdigit()):
                    return a
        return None

    def crop_attr(attrs):
        if attrs is None:
            return None, 0, 0
        try:
            x = int(float(attrs.get("x", 0)))
            y = int(float(attrs.get("y", 0)))
            w = int(float(attrs.get("width", 0)))
            h = int(float(attrs.get("height", 0)))
        except (TypeError, ValueError):
            return None, 0, 0
        if w <= 0 or h <= 0:
            return None, 0, 0
        return sheet.crop((x, y, x + w, y + h)), w, h

    def paste_cell(dst, col, row, attrs, stretch_v=False):
        piece, w, h = crop_attr(attrs)
        if piece is None:
            return
        if stretch_v:
            nearest = getattr(Image, "Resampling", Image).NEAREST
            piece = piece.resize((max(1, w), cell), nearest)
            h = cell
        ox = (cell - w) // 2
        dst.paste(piece, (col * cell + ox, row * cell + (cell - h) // 2), piece)

    dirs = ["left", "down", "up", "right"]
    colors = ["purple", "blue", "green", "red"]
    main = Image.new("RGBA", (cell * 4, cell * 5), (0, 0, 0, 0))
    ends = Image.new("RGBA", (cell * 4, cell * 2), (0, 0, 0, 0))
    dir_cap = [d.upper() for d in dirs]
    for c in range(4):
        d = dirs[c]
        col = colors[c]
        paste_cell(main, c, 0, find_attr("arrow" + dir_cap[c], "arrow static " + d, "arrow " + d, d))
        paste_cell(main, c, 1, find_attr(col, col + "0", d))
        paste_cell(main, c, 2, find_attr(d + " press0001", d + " press0000", d + " press"))
        paste_cell(main, c, 3, find_attr(d + " confirm0000", d + " confirm"))
        paste_cell(main, c, 4, find_attr(d + " confirm0001", d + " confirm0000", d + " confirm"))
        paste_cell(ends, c, 0, find_attr(col + " hold piece", d + " hold piece", "hold piece"), stretch_v=True)
        paste_cell(ends, c, 1, find_attr(col + " hold end", d + " hold end", "end hold", "pruple end hold", "purple hold end"))
    out_dir = BUILD / "images" / "pixelUI" / "noteSkins"
    try:
        out_dir.mkdir(parents=True, exist_ok=True)
        main.save(out_dir / "pixel.png")
        ends.save(out_dir / "pixelENDS.png")
        REPORT["pixelNoteSheets"] = True
    except Exception as e:  # noqa: BLE001
        warn(f"failed to write pixel note sheets: {e}")


def build_note_skins(src: Path) -> None:
    """Create Psych noteSkins/<id> atlases and noteSplashes atlases."""
    skins_dir = src / "data" / "noteskins"
    skins: dict[str, dict] = {}
    if skins_dir.is_dir():
        for jp in sorted(skins_dir.glob("*.json")):
            data = load_json(jp)
            if isinstance(data, dict):
                skins[jp.stem] = data
    if not skins:
        # fall back: default NOTE_assets only, handled by normalize_custom or raw copy
        default_xml = raw_image(src, "UI/game/notes/NOTE_assets.xml")
        default_png = raw_image(src, "UI/game/notes/NOTE_assets.png")
        if default_xml and default_png:
            if _write_note_atlas(default_xml, default_png, BUILD / "images" / "noteSkins" / "NOTE_assets", None, "default"):
                NOTE_SKINS["default"] = {"path": "noteSkins/NOTE_assets", "splash": None}
        return
    default_skin_path = None
    raw_paths: dict[str, str] = {}
    raw_sources: dict[str, tuple[Path, Path]] = {}
    for sid, data in skins.items():
        tex = str(data.get("noteTexture") or "").replace("\\", "/").strip("/")
        xmlp = raw_image(src, tex + ".xml")
        pngp = raw_image(src, tex + ".png")
        if xmlp is None or pngp is None:
            warn(f"noteskin {sid}: texture '{tex}' missing")
            continue
        raw_sources[sid] = (xmlp, pngp)
        is_default = sid == "default"
        out_rel = "noteSkins/NOTE_assets" if is_default else f"noteSkins/{sid}"
        if _write_note_atlas(xmlp, pngp, BUILD / "images" / out_rel, data, sid):
            raw_paths[sid] = "noteSkins/" + ("NOTE_assets" if is_default else sid)
            if is_default:
                default_skin_path = raw_paths[sid]
    if default_skin_path is None and raw_paths:
        first = sorted(raw_paths)[0]
        default_skin_path = raw_paths[first]
    if default_skin_path is None:
        default_skin_path = "noteSkins/NOTE_assets"
        warn("no note skins built; Psych default note skin will be used")
    # fallbacks for skins whose texture was missing
    missing_skins = set()
    for sid in skins:
        if sid not in raw_paths:
            alt = "default" if "default" in raw_paths else (sorted(raw_paths.keys())[0] if raw_paths else None)
            if alt:
                raw_paths[sid] = raw_paths[alt]
                missing_skins.add(sid)
                warn(f"noteskin {sid}: falling back to skin {alt}")
    # splashes
    default_splash = None
    for sid in sorted(raw_paths.keys()):
        data = skins.get(sid, {})
        stex = str(data.get("splashTexture") or "UI/game/notes/NoteSplash").replace("\\", "/").strip("/")
        if stex in SPLASH_INFO:
            spl = SPLASH_INFO[stex]
        else:
            out_rel = f"noteSplashes/ds_{sid}"
            ok = _build_splash_from_skin(src, data, stex, out_rel)
            spl = out_rel if ok else None
            SPLASH_INFO[stex] = spl
        if spl and default_splash is None:
            default_splash = spl
    # default splash first if available
    if "default" in raw_paths:
        d_data = skins.get("default", {})
        dstex = str(d_data.get("splashTexture") or "UI/game/notes/NoteSplash").replace("\\", "/").strip("/")
        dspl = SPLASH_INFO.get(dstex)
        if dspl:
            default_splash = dspl
    for sid, skin_path in raw_paths.items():
        data = skins.get(sid, {})
        stex = str(data.get("splashTexture") or "UI/game/notes/NoteSplash").replace("\\", "/").strip("/")
        NOTE_SKINS[sid] = {
            "path": skin_path,
            "splash": SPLASH_INFO.get(stex) or default_splash,
            "missing_texture": sid in missing_skins,
        }
    REPORT["noteSkins"] = {k: v["path"] for k, v in sorted(NOTE_SKINS.items())}
    REPORT["noteSplashes"] = {k: v for k, v in sorted(SPLASH_INFO.items()) if v}
    if "pixel" in raw_sources:
        _build_pixel_note_sheets(*raw_sources["pixel"])


def normalize_custom_note_atlases(src: Path) -> None:
    """Add Psych frame aliases to custom note folders (ice/, bullet/, ...)."""
    notes_dir = src / "images" / "UI" / "game" / "notes"
    if not notes_dir.is_dir():
        return
    for sub in sorted(p for p in notes_dir.iterdir() if p.is_dir()):
        xmlp = None
        pngp = None
        for f in sub.iterdir():
            if f.name.lower() == "note_assets.xml":
                xmlp = f
            elif f.name.lower() == "note_assets.png":
                pngp = f
        if xmlp is None or pngp is None:
            continue
        out_dir = BUILD / "images" / "UI" / "game" / "notes" / sub.name
        out_xml = None
        out_png = None
        if out_dir.is_dir():
            for f in out_dir.iterdir():
                if f.name.lower() == "note_assets.xml":
                    out_xml = f
                elif f.name.lower() == "note_assets.png":
                    out_png = f
        if out_xml is None or out_png is None:
            continue
        _write_note_atlas(xmlp, pngp, out_xml.with_suffix(""), None, f"UI/game/notes/{sub.name}")


def normalize_animate_atlases() -> None:
    """Convert old BTA Animation.json matrices ("MX") into "M3D" used by Psych's flxanimate."""
    img_root = BUILD / "images"
    if not img_root.is_dir():
        return
    converted = 0

    def fix_element(el: dict) -> bool:
        changed = False
        for key in ("SI", "ASI"):
            sub = el.get(key)
            if not isinstance(sub, dict):
                continue
            mx = sub.get("MX")
            if isinstance(mx, list) and len(mx) == 6:
                try:
                    v = [float(x) for x in mx]
                except (TypeError, ValueError):
                    continue
                sub["M3D"] = [
                    v[0], v[1], 0.0, 0.0,
                    v[2], v[3], 0.0, 0.0,
                    0.0, 0.0, 1.0, 0.0,
                    v[4], v[5], 0.0, 1.0,
                ]
                sub.pop("MX", None)
                if key == "SI" and "IN" not in sub:
                    sub["IN"] = ""
                changed = True
        return changed

    def walk(node) -> bool:
        changed = False
        if isinstance(node, dict):
            if fix_element(node):
                changed = True
            for v in node.values():
                if walk(v):
                    changed = True
        elif isinstance(node, list):
            for v in node:
                if walk(v):
                    changed = True
        return changed

    for p in sorted(img_root.rglob("Animation.json")):
        try:
            text = p.read_text(encoding="utf-8")
        except OSError:
            continue
        if '"MX"' not in text:
            continue
        try:
            data = json.loads(text)
        except Exception:  # noqa: BLE001
            continue
        if walk(data):
            try:
                p.write_text(json.dumps(data, separators=(",", ":")), encoding="utf-8")
                converted += 1
            except OSError:
                pass
    REPORT["animateAtlasesNormalized"] = converted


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


def filter_animate_character_animations(src: Path, fixed: dict, name: str) -> None:
    """Drop animations whose symbol name is not present in an Adobe Animate atlas."""
    image = str(fixed.get("image") or "").replace("\\", "/")
    anim_json = raw_image(src, image + "/Animation.json")
    if anim_json is None:
        return
    data = load_json(anim_json)
    if not isinstance(data, dict):
        return
    symbols = set()
    try:
        sd = data.get("SD") or {}
        for s in sd.get("S") or []:
            if isinstance(s, dict) and isinstance(s.get("SN"), str):
                symbols.add(s["SN"])
    except Exception:  # noqa: BLE001
        pass
    if not symbols:
        return
    anims = fixed.get("animations")
    if not isinstance(anims, list):
        return
    kept = []
    dropped = []
    for a in anims:
        if not isinstance(a, dict):
            continue
        nm = str(a.get("name") or "")
        if nm in symbols:
            kept.append(a)
        else:
            dropped.append(nm or "?")
    if dropped:
        fixed["animations"] = kept
        uniq = sorted(set(dropped))
        warn(f"character {name}: dropped {len(dropped)} animation(s) with missing atlas symbols: {', '.join(uniq[:6])}")


def build_health_icons(src: Path, wanted: set[str]) -> None:
    """Copy / generate Psych health icons (images/icons/<name>.png, 2-frame strip)."""
    icons_out = BUILD / "images" / "icons"
    icons_out.mkdir(parents=True, exist_ok=True)
    candidates_dirs = [
        "UI/game/HUD/icons",
        "icons",
        "UI/icons",
        "UI/game/icons",
        "menus/freeplay/icons",
        "UI/game/HUD",
    ]
    found: dict[str, Path] = {}
    wanted_lower = {w.lower(): w for w in wanted if w}

    def scan_dir(rel_dir: str):
        d = raw_image(src, rel_dir)  # returns None for dirs with our file index; use raw dir lookup below
        root = src / "images"
        parts = rel_dir.split("/")
        cur = root
        for part in parts:
            if not cur.is_dir():
                return
            nxt = None
            for child in cur.iterdir():
                if child.is_dir() and child.name.lower() == part.lower():
                    nxt = child
                    break
            if nxt is None:
                return
            cur = nxt
        if not cur.is_dir():
            return
        for f in sorted(cur.iterdir()):
            if not f.is_file() or f.suffix.lower() != ".png":
                continue
            stem = f.stem.lower()
            base = None
            if stem in wanted_lower:
                base = wanted_lower[stem]
            elif stem.startswith("icon-") and stem[5:] in wanted_lower:
                base = wanted_lower[stem[5:]]
            if base is not None and base not in found:
                found[base] = f

    for rel_dir in candidates_dirs:
        scan_dir(rel_dir)
    # last resort: any png under images whose name matches and whose path looks like icons
    if len(found) < len(wanted_lower):
        root = src / "images"
        if root.is_dir():
            for f in root.rglob("*.png"):
                stem = f.stem.lower()
                base = wanted_lower.get(stem) or (wanted_lower.get(stem[5:]) if stem.startswith("icon-") else None)
                if base is None or base in found:
                    continue
                if "icon" in f.parent.as_posix().lower():
                    found[base] = f
    try:
        from PIL import Image
    except Exception:  # noqa: BLE001
        Image = None
    fallbacks = ["bf", "face", "dad", "gf"]
    source_cache: dict[str, Path | None] = {}

    def get_icon(name: str) -> Path | None:
        key = name.lower()
        if key in source_cache:
            return source_cache[key]
        candidates = [name]
        if name and not name.lower().startswith("icon-"):
            candidates.append("icon-" + name)
        path = None
        for c in candidates:
            if c in found:
                path = found[c]
                break
        source_cache[key] = path
        return path

    missing = []
    for name in sorted(wanted):
        if not name:
            continue
        srcp = get_icon(name)
        if srcp is None:
            fallback = None
            for fb in fallbacks:
                if fb in wanted:
                    fallback = get_icon(fb)
                    if fallback is not None:
                        break
            if fallback is None and found:
                fallback = next(iter(found.values()))
            if fallback is None:
                missing.append(name)
                continue
            srcp = fallback
            warn(f"health icon '{name}' not found; using fallback '{fallback.stem}'")
        dst = icons_out / f"{name}.png"
        try:
            if Image is not None:
                img = Image.open(srcp).convert("RGBA")
                if img.width < img.height * 1.5:
                    # single frame: duplicate horizontally so Psych gets 2 frames
                    canvas = Image.new("RGBA", (img.width * 2, img.height), (0, 0, 0, 0))
                    canvas.paste(img, (0, 0))
                    canvas.paste(img, (img.width, 0))
                    img = canvas
                img.save(dst)
            else:
                copy_file(srcp, dst)
        except Exception as e:  # noqa: BLE001
            warn(f"health icon '{name}' conversion failed: {e}")
            copy_file(srcp, dst)
    if missing:
        warn(f"health icons missing entirely: {', '.join(missing[:20])}")
    REPORT["healthIcons"] = {"wanted": sorted(w for w in wanted if w), "found": sorted(found.keys()), "missing": missing}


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
    wanted_icons: set[str] = set()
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
            filter_animate_character_animations(src, fixed, name)
            (out_dir / f"{name}.json").write_text(json.dumps(fixed, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
            char_names.add(name)
            hi = fixed.get("healthicon")
            if isinstance(hi, str) and hi:
                wanted_icons.add(hi)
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

    build_health_icons(src, wanted_icons)
    # copy extra icon images that exist in raw images/icons
    icons_src = src_images / "icons"
    if icons_src.is_dir():
        for p in icons_src.iterdir():
            if p.is_file() and p.suffix.lower() == ".png":
                if not (BUILD / "images" / "icons" / p.name).exists():
                    copy_file(p, BUILD / "images" / "icons" / p.name)


# ---------------------------------------------------------------------------
# Stages
# ---------------------------------------------------------------------------
HUD_STAGE_UIS: set = set()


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
        script = st_dir / "script.hx"
        hud_ui = None
        if script.exists():
            try:
                st_text = script.read_text(encoding="utf-8-sig", errors="ignore").lower()
            except Exception:  # noqa: BLE001
                st_text = ""
            if "ourple_hud" in st_text:
                hud_ui = "ourple"
            elif "crunchin_hud" in st_text:
                hud_ui = "crunchin"
            elif "pixel_hud" in st_text:
                hud_ui = "pixel"
        if hud_ui:
            stage_file["stageUI"] = hud_ui
            HUD_STAGE_UIS.add(hud_ui)
        (out_dir / f"{name}.json").write_text(json.dumps(stage_file, indent=1), encoding="utf-8")
        if script.exists():
            text = convert_script(script, f"stages/{name}.hx", mode="stage")
            if text is not None:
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
            dropped_extra = 0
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
                must_hit = bool(sec.get("mustHitSection"))
                clean = []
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
                    if not must_hit:
                        # NMV charts always use absolute lanes (0-3 player, 4-7 opponent);
                        # Psych interprets lanes relative to mustHitSection.
                        lane = lane + 4 if lane < 4 else lane - 4
                    if sus < 0:
                        sus = 0.0
                    nt = n[3] if len(n) > 3 and isinstance(n[3], str) else ""
                    clean.append([t, lane, sus, nt])
                sec["sectionNotes"] = clean
            if dropped_extra:
                warn(f"song {folder} {d}: dropped {dropped_extra} notes from extra strumline (Psych has 2 playfields)")
            # note skins / splash from chart arrowSkins
            arr = sobj.get("arrowSkins")
            player_entry = None
            opp_entry = None
            if isinstance(arr, list) and arr:
                player_entry = arr[0] if isinstance(arr[0], str) else None
                opp_entry = arr[1] if len(arr) > 1 and isinstance(arr[1], str) else None
            legacy = sobj.get("arrowSkin")
            legacy_entry = legacy.strip() if isinstance(legacy, str) else None

            def resolve_skin(entry):
                if not entry:
                    return None
                key = str(entry).strip()
                if not key:
                    return None
                if key in NOTE_SKINS:
                    return NOTE_SKINS[key]
                low = key.lower()
                for k, v in NOTE_SKINS.items():
                    if k.lower() == low:
                        return v
                return None

            player_info = resolve_skin(player_entry)
            if player_info is not None and player_info.get("missing_texture") and legacy_entry:
                alt = resolve_skin(legacy_entry)
                if alt is not None and not alt.get("missing_texture"):
                    player_info = alt
            if player_info is None and legacy_entry:
                player_info = resolve_skin(legacy_entry)
            if player_info is None:
                player_info = resolve_skin("default") or {"path": "noteSkins/NOTE_assets", "splash": None}
            opp_info = resolve_skin(opp_entry) or player_info
            if opp_info.get("missing_texture") and legacy_entry:
                alt2 = resolve_skin(legacy_entry)
                if alt2 is not None and not alt2.get("missing_texture"):
                    opp_info = alt2
            sobj["arrowSkin"] = player_info["path"]
            if opp_info["path"] != player_info["path"]:
                sobj["dsOpponentSkin"] = opp_info["path"]
            else:
                sobj.pop("dsOpponentSkin", None)
            splash = player_info.get("splash") or opp_info.get("splash")
            if splash:
                sobj["splashSkin"] = splash
            # mod note art is already coloured; disable Psych's RGB recolouring shader
            if "disableNoteRGB" not in sobj:
                sobj["disableNoteRGB"] = True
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
            text = convert_script(p, f"custom_notetypes/{p.name}", mode="notetype", note_type=p.stem)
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
# HUD assets (ratings / combo numbers / health icons / countdown)
# ---------------------------------------------------------------------------
def _find_raw_dir(src: Path, rel: str) -> Path | None:
    cur = src / "images"
    for part in [p for p in rel.replace("\\", "/").split("/") if p]:
        if not cur.is_dir():
            return None
        nxt = None
        for child in cur.iterdir():
            if child.is_dir() and child.name.lower() == part.lower():
                nxt = child
                break
        if nxt is None:
            return None
        cur = nxt
    return cur if cur.is_dir() else None


def _find_png(src_dir: Path | None, stem: str) -> Path | None:
    if src_dir is None or not src_dir.is_dir():
        return None
    low = stem.lower()
    for f in sorted(src_dir.iterdir()):
        if f.is_file() and f.suffix.lower() == ".png" and f.stem.lower() == low:
            return f
    return None


def _write_placeholder_png(path: Path, width: int = 2, height: int = 2) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    try:
        from PIL import Image
        Image.new("RGBA", (width, height), (0, 0, 0, 0)).save(path)
    except Exception:  # noqa: BLE001
        try:
            path.write_bytes(b"")
        except Exception:  # noqa: BLE001
            pass


def build_hud_assets(src: Path) -> None:
    raw_image(src, "x")  # initialise raw image index
    # diagnostics listing of relevant raw image files
    try:
        idx = _RAW_IMG_CACHE.get("index") or {}
        pat = re.compile(r"(icon|hud|rating|combo|num\d|splash|health|timebar|countdown)", re.I)
        hits = [k for k in sorted(idx.keys()) if pat.search(k)]
        REPORT["rawImageTotal"] = len(idx)
        REPORT["rawImageInfo"] = hits[:600]
        hud_dirs = set()
        for k in idx:
            low = k.lower()
            if any(s in low for s in ("/hud/", "ratings/", "combo/", "icons/")):
                d = k.rsplit("/", 1)[0]
                if len(hud_dirs) < 120:
                    hud_dirs.add(idx[k].parent.relative_to(src / "images").as_posix())
        REPORT["rawHudDirs"] = sorted(hud_dirs)
    except Exception:  # noqa: BLE001
        pass

    ratings_src = _find_raw_dir(src, "UI/game/HUD/ratings")
    combo_src = _find_raw_dir(src, "UI/game/HUD/combo")
    countdown_src = _find_raw_dir(src, "UI/game/HUD/countdown")

    def build_set(ui_name: str, r_dir: Path | None, c_dir: Path | None, pixel_suffix: bool) -> None:
        base = BUILD / "images" / (f"{ui_name}UI" if ui_name else "")
        if ui_name:
            base.mkdir(parents=True, exist_ok=True)
            if pixel_suffix:
                base = BUILD / "images" / f"{ui_name}UI"
        # ratings
        for rname in ("sick", "good", "bad", "shit", "epic"):
            dst = base / f"{rname}.png"
            done = False
            sp = _find_png(r_dir, rname)
            if sp is not None:
                copy_file(sp, dst)
                done = True
            if not done and rname == "sick":
                ep = _find_png(r_dir, "epic")
                if ep is not None:
                    copy_file(ep, dst)
                    done = True
            if not done:
                # fall back to the default set we built earlier
                fallback = BUILD / "images" / f"{rname}.png"
                if fallback.exists() and fallback.resolve() != dst.resolve():
                    copy_file(fallback, dst)
                    done = True
            if not done:
                _write_placeholder_png(dst, 4, 4)
                warn(f"rating image '{rname}' missing for {ui_name or 'default'} HUD")
            if ui_name and pixel_suffix:
                try:
                    copy_file(dst, base / f"{rname}-pixel.png")
                except Exception:  # noqa: BLE001
                    pass
        # combo numbers
        for i in range(10):
            name = f"num{i}"
            dst = base / (f"{name}.png" if not ui_name else f"{name}.png")
            sp = _find_png(c_dir, name)
            if sp is not None:
                copy_file(sp, dst)
            else:
                fallback = BUILD / "images" / f"{name}.png"
                if fallback.exists() and fallback.resolve() != dst.resolve():
                    copy_file(fallback, dst)
                elif not dst.exists():
                    _write_placeholder_png(dst, 4, 4)
                    if not ui_name:
                        warn(f"combo number image '{name}' missing")
            if ui_name and pixel_suffix:
                try:
                    copy_file(dst, base / f"{name}-pixel.png")
                except Exception:  # noqa: BLE001
                    pass
        # combo word
        dst_combo = base / ("combo.png")
        sp = _find_png(c_dir, "combo")
        if sp is not None:
            copy_file(sp, dst_combo)
        elif dst_combo != BUILD / "images" / "combo.png" and (BUILD / "images" / "combo.png").exists():
            copy_file(BUILD / "images" / "combo.png", dst_combo)
        elif not dst_combo.exists():
            _write_placeholder_png(dst_combo, 2, 2)
        if ui_name and pixel_suffix:
            try:
                copy_file(dst_combo, base / "combo-pixel.png")
            except Exception:  # noqa: BLE001
                pass
        # countdown sprites for custom stageUI (avoid null images)
        if ui_name:
            cd_out = base
            for cd_name in ("ready", "set", "go"):
                sp = None
                if countdown_src is not None:
                    sp = _find_png(countdown_src, cd_name)
                    if sp is None:
                        sp = _find_png(countdown_src, f"{cd_name}-pixel")
                dst = cd_out / f"{cd_name}.png"
                if sp is not None:
                    copy_file(sp, dst)
                elif not dst.exists():
                    _write_placeholder_png(dst, 8, 8)
                if pixel_suffix:
                    try:
                        copy_file(dst, cd_out / f"{cd_name}-pixel.png")
                    except Exception:  # noqa: BLE001
                        pass

    build_set("", ratings_src, combo_src, False)
    stage_ui_dirs = {
        "ourple": ("backgrounds/ourple/hud/ratings", "backgrounds/ourple/hud/combo"),
        "crunchin": ("backgrounds/crunchin/hud/ratings", "backgrounds/crunchin/hud/combo"),
        "pixel": ("UI/game/pixel/ranks", "UI/game/pixel/combo"),
    }
    for ui_name in sorted(HUD_STAGE_UIS | ({"pixel"} if "pixel" in HUD_STAGE_UIS else set())):
        r_rel, c_rel = stage_ui_dirs.get(ui_name, (None, None))
        r_dir = _find_raw_dir(src, r_rel) if r_rel else None
        c_dir = _find_raw_dir(src, c_rel) if c_rel else None
        if r_dir is None and ui_name != "pixel":
            warn(f"HUD {ui_name}: ratings folder missing, using default ratings")
        build_set(ui_name, r_dir, c_dir, ui_name == "pixel")
    REPORT["stageUIs"] = sorted(HUD_STAGE_UIS)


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
                if isinstance(c, str) and c:
                    cfile = BUILD / "characters" / f"{c}.json"
                    if not cfile.exists():
                        err(f"{fmt}: character {c!r} ({ckey}) not found")
                    else:
                        cdata = load_json(cfile) or {}
                        hi = cdata.get("healthicon")
                        if isinstance(hi, str) and hi and not (BUILD / "images" / "icons" / f"{hi}.png").exists():
                            err(f"{fmt}: health icon {hi!r} for character {c!r} missing")
            for skin_key in ("arrowSkin", "dsOpponentSkin"):
                sk = sobj.get(skin_key)
                if isinstance(sk, str) and sk:
                    if not (BUILD / "images" / (sk + ".png")).exists() or not (BUILD / "images" / (sk + ".xml")).exists():
                        err(f"{fmt}: note skin {sk!r} ({skin_key}) files missing")
            sp = sobj.get("splashSkin")
            if isinstance(sp, str) and sp:
                if not (BUILD / "images" / (sp + ".png")).exists() or not (BUILD / "images" / (sp + ".xml")).exists():
                    err(f"{fmt}: splash skin {sp!r} files missing")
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
    build_hud_assets(src)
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
