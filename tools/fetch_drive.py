#!/usr/bin/env python3
"""Download the public Google Drive mod folder into raw/.

Uses Drive's public embedded folder listing to crawl the whole tree (files and
folders), then downloads every file concurrently from drive.usercontent.google.com.
Resumes already downloaded files and retries transient failures.
"""
from __future__ import annotations

import concurrent.futures
import html
import os
import re
import sys
import threading
import time
from pathlib import Path
from urllib.parse import unquote

import requests

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "raw"
ROOT_ID = "1Q4AxcmPmUhCM5_PAbDOD7DBKZu7AWMFm"
UA = "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0 Safari/537.36"

session = requests.Session()
session.headers.update({"User-Agent": UA})

ENTRY_RE = re.compile(r'<div class="flip-entry" id="entry-([A-Za-z0-9_-]+)"(.*?)(?=<div class="flip-entry" id="entry-|</div></div></div></div></div>)', re.S)
TITLE_RE = re.compile(r'class="flip-entry-title"[^>]*>(.*?)</div>', re.S)
FOLDER_RE = re.compile(r'/drive/folders/([A-Za-z0-9_-]+)')
FILE_RE = re.compile(r'/file/d/([A-Za-z0-9_-]+)')
TAG_RE = re.compile(r'<[^>]+>')


def clean_name(s: str) -> str:
    s = TAG_RE.sub("", s)
    s = html.unescape(s).strip()
    return s.replace("/", "_").replace("\\", "_")


def list_folder(fid: str):
    for attempt in range(4):
        try:
            r = session.get(
                "https://drive.google.com/embeddedfolderview",
                params={"id": fid},
                timeout=30,
            )
            r.raise_for_status()
            break
        except Exception as e:  # noqa: BLE001
            if attempt == 3:
                raise
            time.sleep(1.5 * (attempt + 1))
    html_text = r.text
    entries = []
    # Split on the start of each entry so titles/hrefs stay grouped.
    parts = html_text.split('<div class="flip-entry" id="entry-')
    for part in parts[1:]:
        m_id = re.match(r"([A-Za-z0-9_-]+)", part)
        if not m_id:
            continue
        eid = m_id.group(1)
        m_title = TITLE_RE.search(part)
        name = clean_name(m_title.group(1)) if m_title else ""
        # first anchor distinguishing folder / file
        is_folder = None
        mf = FOLDER_RE.search(part)
        mfile = FILE_RE.search(part)
        if mf and (not mfile or mf.start() < mfile.start()):
            is_folder = True
        elif mfile:
            is_folder = False
        if is_folder is None:
            # fall back to id attribute: entries have entry-<id>; folders in listing
            # are distinguishable by icon aria-label="Folder"
            is_folder = 'aria-label="Folder"' in part
        entries.append((name, eid, is_folder))
    return entries


def crawl():
    files = []
    folders = []
    seen_folders = set()
    lock = threading.Lock()
    todo = [(ROOT_ID, "")]

    def worker(item):
        fid, path = item
        try:
            entries = list_folder(fid)
        except Exception as e:  # noqa: BLE001
            print(f"ERROR listing {fid} ({path}): {e}", flush=True)
            return []
        result = []
        for name, eid, is_folder in entries:
            if not name:
                continue
            full = path + name
            if is_folder:
                result.append(("D", eid, full))
            else:
                result.append(("F", eid, full))
        return result

    with concurrent.futures.ThreadPoolExecutor(max_workers=8) as ex:
        while todo:
            batch = []
            next_todo = []
            for fid, path in todo:
                if fid in seen_folders:
                    continue
                seen_folders.add(fid)
                batch.append((fid, path))
            futures = {ex.submit(worker, b): b for b in batch}
            for fut in concurrent.futures.as_completed(futures):
                for kind, eid, full in fut.result():
                    if kind == "D":
                        folders.append((eid, full))
                        next_todo.append((eid, full + "/"))
                    else:
                        files.append((eid, full))
            todo = next_todo
    return files, folders


def download_one(item):
    eid, rel = item
    dest = OUT / rel
    if dest.exists() and dest.stat().st_size > 0:
        return (eid, rel, dest.stat().st_size, True, None)
    dest.parent.mkdir(parents=True, exist_ok=True)
    part = dest.with_name(dest.name + ".part")
    url = "https://drive.usercontent.google.com/download"
    last_err = None
    for attempt in range(5):
        try:
            with session.get(
                url,
                params={"id": eid, "export": "download", "confirm": "t"},
                stream=True,
                timeout=120,
                allow_redirects=True,
            ) as r:
                if r.status_code != 200:
                    raise RuntimeError(f"HTTP {r.status_code}")
                ctype = r.headers.get("content-type", "")
                # Drive sometimes returns an HTML confirmation page instead of the file.
                if "text/html" in ctype and not rel.lower().endswith((".html", ".htm")):
                    body = r.text
                    if "download-form" in body or "confirm=" in body:
                        # fall back to gdown which handles the confirm token
                        import gdown  # type: ignore

                        gdown.download(id=eid, output=str(part), quiet=True)
                        if not part.exists() or part.stat().st_size == 0:
                            raise RuntimeError("gdown fallback returned empty file")
                        part.replace(dest)
                        return (eid, rel, dest.stat().st_size, False, None)
                    # maybe actually a small text file with mislabelled type; save it
                    if not rel.lower().endswith((".txt", ".json", ".hx")):
                        raise RuntimeError("unexpected HTML response")
                    data = body.encode("utf-8", "replace")
                    part.write_bytes(data)
                    part.replace(dest)
                    return (eid, rel, dest.stat().st_size, False, None)
                with open(part, "wb") as f:
                    for chunk in r.iter_content(1024 * 256):
                        if chunk:
                            f.write(chunk)
                if part.stat().st_size == 0:
                    raise RuntimeError("empty file")
                part.replace(dest)
                return (eid, rel, dest.stat().st_size, False, None)
        except Exception as e:  # noqa: BLE001
            last_err = str(e)
            try:
                if part.exists():
                    part.unlink()
            except OSError:
                pass
            sleep = 1.0 * (attempt + 1)
            if "429" in last_err or "403" in last_err or "quota" in last_err.lower():
                sleep = 5.0 * (attempt + 1)
            time.sleep(sleep)
    return (eid, rel, 0, False, last_err)


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    t0 = time.time()
    print("Crawling Drive folder tree...", flush=True)
    files, folders = crawl()
    print(f"Found {len(files)} files in {len(folders)} subfolders ({time.time()-t0:.1f}s)", flush=True)

    lock = threading.Lock()
    done = 0
    total_bytes = 0
    errors = []
    counts = {"fresh": 0, "cached": 0}

    def work(item):
        nonlocal done, total_bytes
        res = download_one(item)
        with lock:
            done += 1
            _, rel, size, cached, err = res
            if err:
                errors.append((rel, err))
                print(f"[{done}/{len(files)}] ERROR {rel}: {err}", flush=True)
            else:
                total_bytes += size
                counts["cached" if cached else "fresh"] += 1
                if done % 100 == 0 or done == len(files):
                    print(
                        f"[{done}/{len(files)}] {total_bytes/1048576:.1f} MiB "
                        f"(cached {counts['cached']}) {time.time()-t0:.0f}s",
                        flush=True,
                    )
        return res

    with concurrent.futures.ThreadPoolExecutor(max_workers=6) as ex:
        list(ex.map(work, files))

    print(f"Done: {done - len(errors)}/{len(files)} files, {total_bytes/1048576:.1f} MiB, errors: {len(errors)}", flush=True)
    if errors:
        for rel, err in errors[:50]:
            print("  FAILED:", rel, "-", err)
        sys.exit(1)


if __name__ == "__main__":
    main()
