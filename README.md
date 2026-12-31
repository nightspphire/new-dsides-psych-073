# Friday Night Funkin': D-Sides (REDUX) — Psych Engine 0.7.3 port

A port of the *new-dsides* mod folder (made for NightmareVision) to a stock **Psych Engine 0.7.3** mod folder.

## Install

1. Download `new-dsides.zip` from the [Releases page](https://github.com/nightspphire/new-dsides-psych-073/releases/tag/latest).
2. Extract it into your `PsychEngine/mods/` folder so you end up with `PsychEngine/mods/new-dsides/pack.json`
   (`pack.json`, `data/`, `images/`, `songs/`, `weeks/`, ...).
3. Start Psych Engine 0.7.3. The mod is enabled automatically; it appears in the Mods menu and its
   weeks/songs appear in Story Mode and Freeplay.

The mod works with a stock Psych Engine 0.7.3 desktop build (Windows64 was used for the automated
Wine validation test). No engine edits are required.

## What is in the port

- **All 44 songs** across 23 weeks (8 Story Mode weeks + 15 bonus weeks), each with Easy/Normal/Hard
  charts, `Inst.ogg` and (where present) Player/Opponent vocals, chart events, and per-song data
  (metadata, lyrics, extra files).
- **All custom stages** converted to Psych stage JSON + stage HScript, and **all characters** converted
  to Psych character JSON + HScript (healthbar colours, FlxAnimate/Sparrow atlases, merged multi-atlas
  characters, missing `bf-pixel` aliased to BF).
- **Global scripts**: NMV custom/built-in events (`Set Cam Zoom`, `Camera Zoom`, `HUD Fade`,
  `Middle Camera`, `CamPosTween`, `tweenCamZoom`, `Lock On Camera`, `Set Cam Pos`, ...), the D-Sides
  in-game HUD styling, the composer/description intro card, and the song lyrics overlay.
- **Converted gameplay scripts**: song-specific scripts, song-level HUD scripts, stage scripts,
  character scripts, data scripts (achievement scripts are converted too) and custom note-type scripts,
  with a generated compatibility layer that maps the NightmareVision API onto Psych 0.7.3
  (`Bopper`, `modManager`, `playHUD`, `Controls`, `playAnimForDuration`, `onAnimationFinish`,
  `DropShadowShader`/shader helpers, video sprite stubs, etc.).
- A Psych-compatible `images/noteSkins/NOTE_assets` atlas generated from the mod's NMV note sheet.
- `pack.json` + `pack.png` generated for the Mods menu.

## Known limitations

- Stock Psych Engine menus are used instead of the NMV custom menus/states (title, freeplay, story,
  options, credits, gallery, achievements, pause screens). The mod's menu assets aren't used.
- NMV achievements, completion tracking and unlock logic are not implemented (their scripts are
  converted but achievement manager calls return defaults; nothing is ever locked).
- The NMV modchart engine is approximated: scheduled `modManager` callbacks still fire, but note
  transform modcharts (drunk/tipsy/transform, etc.) are no-ops.
- Video cutscenes use stubs (no video frames are drawn), although cutscene flows still advance and
  countdowns start. Custom in-game vignettes are not rendered.
- A few gimmick-specific bits are simplified or partially unsupported: custom note-type mechanics
  (ice freeze, egg/gum/axe/reload notes play as normal notes with their type), `NoteUtil` colour
  quantisation (`funnyquants`), some tutorial/cutscene event effects and custom audio/visual
  flourishes (`RGBSprite`, `PlayField`, `FunkinVideoSprite` effects).
- Charts that use a third strumline in the source (`Legacy`, `Monster`: `lanes: 3`) are played on
  Psych's two strumlines; the extra automatic strumline's notes are omitted.

## Repository layout

- `raw/` — original Drive files (downloaded by CI, not committed)
- `raw-mirror/` — text-only mirror of the original files (committed for reference)
- `inventory.json` / `summary.md` — generated inventory and report of the original mod
- `tools/` — `fetch_drive.py` (Drive downloader), `sync.py`, `report.py`, `hscript_compat.py`
  (NMV→Psych HScript converter) and `port.py` (builds the mod folder and zip)
- `source/` — hand-written Psych scripts/configs applied on top of the converted files
- `port-mirror/` / `port-report.json` — converted scripts and conversion report (committed by CI)
- `validation/` — automated Wine test screenshots and logs
- `build/` and `dist/` — generated mod folder and zip (CI uploads the zip to the `latest` release)

## CI

- `Sync Drive source and inventory` — fetches the Drive folder (cached) and refreshes the mirror/inventory.
- `Build Psych mod` — runs `tools/port.py`, commits `port-mirror/` + `port-report.json`, and
  uploads `dist/new-dsides.zip` to the `latest` release.
- `Validate in Psych Engine (Wine)` — downloads the release zip and Psych Engine 0.7.3 Windows64,
  boots the game under Wine/Xvfb, drives the menus and captures screenshots into `validation/`.
