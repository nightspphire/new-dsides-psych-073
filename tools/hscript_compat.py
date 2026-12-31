#!/usr/bin/env python3
"""Convert NightmareVision HScript files into Psych Engine 0.7.3 HScript.

The converter works on source text with a small lexer that keeps string
literals untouched while comments are dropped and code is rewritten.
Every converted script gets a compatibility prelude (helper functions such as
``__dsWait``, ``__dsModFuncOnce``, ``__dsPlayAnim`` ...) that mimics the NMV
engine API on top of stock Psych Engine 0.7.3.
"""
from __future__ import annotations

import re
from typing import Callable, List, Tuple

# ---------------------------------------------------------------------------
# Compatibility prelude (HScript). Vars first so closures capture them.
# ---------------------------------------------------------------------------
PRELUDE = r'''
// ===== D-Sides Psych 0.7.3 compatibility layer (generated) =====
var __dsInitialZoom = game.defaultCamZoom;
var __dsStore = getVar("__ds_store");
if (__dsStore == null) {
	__dsStore = { completed: [], missNames: [], missVals: [] };
	setVar("__ds_store", __dsStore);
}
var __dsRestarting = false;
var __dsModQueue = [];
var __dsModTimer = null;
var __dsAnimWatchers = [];
var __dsFrameWatchers = [];
var __dsAnimTimer = null;
var __dsVideoEnds = [];
var __dsErrSeen = {};
var __dsMark = 0;
function __dsMarkAt(n) { __dsMark = n; return n; }

function __dsLogErr(fn, e) {
	try {
		if (Reflect.hasField(__dsErrSeen, fn)) return;
		Reflect.setField(__dsErrSeen, fn, true);
		trace("__ds " + fn + " error: " + e);
	} catch(e2:Dynamic) {}
}

function __dsNoop() { return null; }
function __dsAddBehind(obj) {
	if (obj == null) return obj;
	try {
		if (game != null && game.gfGroup != null) game.addBehindGF(obj);
		else if (game != null) game.add(obj);
	} catch(e:Dynamic) { try { game.add(obj); } catch(e2:Dynamic) {} }
	return obj;
}
function __dsLane(n) { return 0; }
function __dsZ(s) { return 0; }
function __dsSetZ(s, v) { return v; }
function __dsSongName() { return PlayState.SONG.song.toLowerCase(); }
function __dsSanitize(s) {
	try {
		s = ('' + s).toLowerCase();
		s = s.split(' ').join('-');
		for (ch in ['~', '&', '\\', ';', ':', '<', '>', '#', "'", '"', '?', '!', '%']) {
			s = s.split(ch).join('');
		}
	} catch(e:Dynamic) {}
	return s;
}

function __dsTryClass(path, fallbackObj) {
	try {
		var c = Type.resolveClass(path);
		if (c != null) return c;
	} catch(e:Dynamic) {}
	try {
		if (fallbackObj != null) return Type.getClass(fallbackObj);
	} catch(e2:Dynamic) {}
	return null;
}

function __dsHasAnimate(s) {
	if (s == null) return false;
	try { if (s.anim != null) return true; } catch(e:Dynamic) {}
	return false;
}

function __dsNewBopper(?x, ?y) {
	var xx = x == null ? 0 : x;
	var yy = y == null ? 0 : y;
	try {
		var c = Type.resolveClass("flxanimate.FlxAnimate");
		if (c != null) {
			var a = Type.createInstance(c, [xx, yy]);
			if (a != null) {
				try { a.x = xx; a.y = yy; } catch(e:Dynamic) {}
				return a;
			}
		}
	} catch(e2:Dynamic) {}
	return new FlxSprite(xx, yy);
}

function __dsNewGroup(?x, ?y, ?maxSize) {
	var xx = x == null ? 0 : x;
	var yy = y == null ? 0 : y;
	var c = null;
	try { c = Type.resolveClass("flixel.group.FlxTypedSpriteGroup"); } catch(e0:Dynamic) {}
	if (c == null) { try { c = Type.resolveClass("flixel.group.FlxSpriteGroup"); } catch(e1:Dynamic) {} }
	if (c == null) {
		try { if (game != null && game.boyfriendGroup != null) c = Type.getClass(game.boyfriendGroup); } catch(e2:Dynamic) {}
	}
	if (c != null) {
		try {
			var g = null;
			if (maxSize != null) g = Type.createInstance(c, [xx, yy, maxSize]);
			else g = Type.createInstance(c, [xx, yy]);
			if (g != null) return g;
		} catch(e3:Dynamic) {}
		try {
			var g2 = Type.createInstance(c, []);
			if (g2 != null) {
				try { g2.x = xx; g2.y = yy; } catch(e4:Dynamic) {}
				return g2;
			}
		} catch(e5:Dynamic) {}
	}
	try {
		if (game != null && game.boyfriendGroup != null) {
			var g3 = game.boyfriendGroup.clone();
			if (g3 != null) {
				try { g3.clear(); } catch(e6:Dynamic) {}
				try { g3.x = xx; g3.y = yy; } catch(e7:Dynamic) {}
				return g3;
			}
		}
	} catch(e8:Dynamic) {}
	return new FlxSprite(xx, yy);
}

function __dsSetScale(s, sx, ?sy) {
	if (s == null) return s;
	try { s.scale.set(sx == null ? 1 : sx, sy == null ? (sx == null ? 1 : sx) : sy); } catch(e:Dynamic) {}
	return s;
}

function __dsCamInsert(cam, idx, ?isDefault) {
	if (cam == null) return cam;
	try { FlxG.cameras.insert(cam, idx, isDefault == true); return cam; } catch(e:Dynamic) {}
	try {
		FlxG.cameras.add(cam, isDefault == true);
		var list = null;
		try { list = FlxG.cameras.list; } catch(e1:Dynamic) {}
		if (list != null && idx != null && idx >= 0 && idx < list.length) {
			try {
				var cur = list.indexOf(cam);
				if (cur != -1 && cur != idx) {
					list.remove(cam);
					list.insert(idx, cam);
				}
			} catch(e2:Dynamic) {}
		}
	} catch(e3:Dynamic) {}
	return cam;
}

function __dsEnumVal(path, name, fallback) {
	try {
		var e = Type.resolveEnum(path);
		if (e != null) return Type.createEnum(e, name);
	} catch(e1:Dynamic) {}
	try {
		var c = Type.resolveClass(path);
		if (c != null) return Reflect.field(c, name);
	} catch(e2:Dynamic) {}
	return fallback;
}

function __dsSetFormat(t, font, size, color, align, border, borderColor, ?shadow) {
	if (t == null) return t;
	try {
		if (shadow != null) t.setFormat(font, size, color, align, border, borderColor, true);
		else t.setFormat(font, size, color, align, border, borderColor);
		return t;
	} catch(e:Dynamic) {}
	try { t.setFormat(font, size, color); } catch(e2:Dynamic) {}
	return t;
}

function __dsNewText(?x, ?y, ?w, ?txt, ?size) {
	try {
		var c = __dsTryClass("flixel.text.FlxText", game.scoreTxt);
		if (c != null) {
			return Type.createInstance(c, [
				x == null ? 0 : x,
				y == null ? 0 : y,
				w == null ? 0 : w,
				txt == null ? "" : txt,
				size == null ? 8 : size
			]);
		}
	} catch(e:Dynamic) {}
	return null;
}

function __dsNewTypedGroup() {
	try {
		var c = __dsTryClass("flixel.group.FlxTypedGroup", game.notes);
		if (c != null) return Type.createInstance(c, []);
	} catch(e:Dynamic) {}
	return null;
}

function __dsNewSound() {
	try {
		var c = __dsTryClass("flixel.system.FlxSound", game.inst);
		if (c != null) return Type.createInstance(c, []);
	} catch(e:Dynamic) {}
	return null;
}

function __dsNewBGSprite(image, ?x, ?y, ?sx, ?sy, ?anims, ?loop) {
	try {
		var c = Type.resolveClass("objects.BGSprite");
		if (c != null) return Type.createInstance(c, [image, x == null ? 0 : x, y == null ? 0 : y, sx == null ? 1 : sx, sy == null ? 1 : sy, anims, loop == true]);
	} catch(e:Dynamic) {}
	var s = new FlxSprite(x == null ? 0 : x, y == null ? 0 : y);
	try {
		if (anims != null) {
			__dsSetFrames(s, Paths.getSparrowAtlas(image));
			for (a in anims) s.animation.addByPrefix(a, a, 24, loop == true);
			if (anims.length > 0) s.animation.play(anims[0]);
		} else if (image != null) {
			s.loadGraphic(Paths.image(image));
		}
	} catch(e2:Dynamic) {}
	try { s.scrollFactor.set(sx == null ? 1 : sx, sy == null ? 1 : sy); } catch(e3:Dynamic) {}
	return s;
}

function __dsNewDropShadow() {
	try {
		var c = Type.resolveClass("shaders.DropShadowShader");
		if (c != null) return Type.createInstance(c, []);
	} catch(e:Dynamic) {}
	return null;
}

function __dsNewHSL() {
	try {
		var c = Type.resolveClass("shaders.ColorSwap");
		if (c != null) return Type.createInstance(c, []);
	} catch(e:Dynamic) {}
	var s = null;
	try { s = new FlxRuntimeShader(); } catch(e2:Dynamic) {}
	return { shader: s, hue: 0, saturation: 0, brightness: 0 };
}

function __dsNewRGBPalette() {
	try {
		var c = Type.resolveClass("shaders.RGBPalette");
		if (c != null) return Type.createInstance(c, []);
	} catch(e:Dynamic) {}
	var s = null;
	try { s = new FlxRuntimeShader(); } catch(e2:Dynamic) {}
	return { r: 0xFFFF0000, g: 0xFF00FF00, b: 0xFF0000FF, mult: 1.0, enabled: true, shader: s };
}

function __dsNewGreenScreen() {
	try {
		var c = Type.resolveClass("shaders.GreenScreenShader");
		if (c != null) return Type.createInstance(c, []);
	} catch(e:Dynamic) {}
	return null;
}

function __dsNewHealthIcon(?char, ?isPlayer) {
	try {
		var c = Type.resolveClass("objects.HealthIcon");
		if (c != null) return Type.createInstance(c, [char == null ? 'face' : char, isPlayer == true]);
	} catch(e:Dynamic) {}
	return new FlxSprite();
}

function __dsNewStringMap() {
	try {
		var c = Type.resolveClass("haxe.ds.StringMap");
		if (c != null) return Type.createInstance(c, []);
	} catch(e:Dynamic) {}
	return { set: function(k, v) { return v; }, get: function(k) { return null; } };
}

function __dsNewTypeText(?x, ?y, ?w, ?txt, ?size) {
	try {
		var c = Type.resolveClass("flixel.addons.text.FlxTypeText");
		if (c != null) return Type.createInstance(c, [x == null ? 0 : x, y == null ? 0 : y, w == null ? 0 : w, txt == null ? "" : txt, size == null ? 8 : size]);
	} catch(e:Dynamic) {}
	return __dsNewText(x, y, w, txt, size);
}

function __dsNewRect(?x, ?y, ?w, ?h) {
	try {
		var c = Type.resolveClass("flixel.math.FlxRect");
		if (c != null) return Type.createInstance(c, [x == null ? 0 : x, y == null ? 0 : y, w == null ? 0 : w, h == null ? 0 : h]);
	} catch(e:Dynamic) {}
	return null;
}

function __dsNewBlurFilter(?x, ?y) {
	try {
		var c = Type.resolveClass("openfl.filters.BlurFilter");
		if (c != null) return Type.createInstance(c, [x == null ? 4 : x, y == null ? 4 : y]);
	} catch(e:Dynamic) {}
	return null;
}

function __dsNewWiggle() {
	try {
		var c = Type.resolveClass("shaders.WiggleEffect");
		if (c != null) return Type.createInstance(c, []);
	} catch(e:Dynamic) {}
	var s = null;
	try { s = new FlxRuntimeShader(); } catch(e2:Dynamic) {}
	return { shader: s, effectType: 0, waveSpeed: 0, waveFrequency: 0, waveAmplitude: 0, update: function(a) {} };
}

function __dsFieldSet(obj, name, val) {
	if (obj == null) return val;
	try { Reflect.setField(obj, name, val); } catch(e:Dynamic) {}
	return val;
}

function __dsHasProp(o, f) {
	try { if (Reflect.hasField(o, f)) return true; } catch(e:Dynamic) {}
	try { if (Reflect.hasProperty(o, f)) return true; } catch(e2:Dynamic) {}
	try { if (Reflect.getProperty(o, f) != null) return true; } catch(e3:Dynamic) {}
	return false;
}

function __dsTween(obj, values, duration, ?options) {
	if (obj == null || values == null) return null;
	var cleaned = null;
	try {
		var clean = {};
		var any = false;
		for (k in Reflect.fields(values)) {
			var val = Reflect.field(values, k);
			var keep = true;
			if (k == "alpha" || k == "x" || k == "y" || k == "angle" || k == "zoom" || k == "volume" || k == "defaultCamZoom" || k == "defaultHudZoom" || k == "saturation" || k == "brightness" || k == "volumeMult" || k == "width" || k == "height" || k == "color" || k == "curFrame" || k == "pitch") {
				keep = __dsHasProp(obj, k);
			}
			if (keep) {
				Reflect.setField(clean, k, val);
				any = true;
			}
		}
		if (!any) return null;
		cleaned = clean;
	} catch(e:Dynamic) { cleaned = values; }
	try {
		if (options != null) return FlxTween.tween(obj, cleaned, duration, options);
		return FlxTween.tween(obj, cleaned, duration);
	} catch(e2:Dynamic) { return null; }
}

function __dsColor(obj, duration, from, to, ?options) {
	if (obj == null) return null;
	try {
		if (options != null) return FlxTween.color(obj, duration, from, to, options);
		return FlxTween.color(obj, duration, from, to);
	} catch(e:Dynamic) { return null; }
}

function __dsCancelTween(obj, ?fields) {
	if (obj == null) return;
	try {
		if (fields != null) FlxTween.cancelTweensOf(obj, fields);
		else FlxTween.cancelTweensOf(obj);
	} catch(e:Dynamic) {}
}

function __dsCamAddShader(cam, sh) {
	if (cam == null || sh == null) return sh;
	try {
		var list = cam.filters;
		if (list == null) list = [];
		list.push(new ShaderFilter(sh));
		cam.filters = list;
	} catch(e:Dynamic) {}
	return sh;
}

function __dsCamRemoveShader(cam, sh) {
	if (cam == null || sh == null) return sh;
	try {
		var list = cam.filters;
		if (list != null) {
			var out = [];
			for (f in list) {
				try { if (f != null && f.shader != sh) out.push(f); } catch(e2:Dynamic) {}
			}
			cam.filters = out;
		}
	} catch(e:Dynamic) {}
	return sh;
}

function __dsScriptPath(name) {
	try { return Paths.modFolders(name + '.hx'); } catch(e:Dynamic) {}
	return name;
}

function __dsCapitalize(s) {
	try {
		s = '' + s;
		if (s.length > 0) return s.charAt(0).toUpperCase() + s.substr(1);
	} catch(e:Dynamic) {}
	return s;
}

function __dsScriptCall(n) { return null; }
function __dsInitFunkinScript(p) { return { call: __dsScriptCall }; }

var __dsDefaultNoteColors = [{ r: 0xFFC24B99 }, { r: 0xFF00FFFF }, { r: 0xFF12FA05 }, { r: 0xFFF9393F }];
var __dsQuantColors = [{ r: 0xFFC24B99 }, { r: 0xFF00FFFF }, { r: 0xFF12FA05 }, { r: 0xFFF9393F }];
function __dsColorToArray(c) {
	try { return [c.r, c.g, c.b]; } catch(e:Dynamic) {}
	return [255, 255, 255];
}
function __dsCurNoteColors(a, b, c) {
	return { getColors: function() { return [0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF]; } };
}

function __dsNewSpectogram(sound, color, size, thickness, dir) {
	var s = new FlxSprite(0, 0);
	try {
		var w = size == null ? 100 : size;
		var h = thickness == null ? 2 : thickness;
		if (w < 1) w = 1;
		if (h < 1) h = 1;
		s.makeGraphic(w, h, color);
	} catch(e:Dynamic) {
		try { s.makeGraphic(100, 2, color); } catch(e2:Dynamic) {}
	}
	s.alpha = 0.4;
	return s;
}

function __dsNewObject(?x, ?y) {
	try {
		var c = __dsTryClass("flixel.FlxObject", game.camFollow);
		if (c != null) return Type.createInstance(c, [x == null ? 0 : x, y == null ? 0 : y]);
	} catch(e:Dynamic) {}
	return new FlxSprite(x == null ? 0 : x, y == null ? 0 : y);
}
function __dsDefaultZoom() { return __dsInitialZoom; }
function __dsStageData() { return { defaultZoom: __dsInitialZoom, isPixelStage: false, directory: "" }; }
function __dsRatingGroup() { return { members: [] }; }
function __dsPlayFields() {
	return { members: [ { members: [], ID: 0 }, { members: [], ID: 1 }, { members: [], ID: 2 } ] };
}

function __dsWait(t, cb) {
	new FlxTimer().start(t, function(tm) {
		try { cb(tm, tm); } catch(e:Dynamic) {}
	}, 1);
}

function __dsEndSongCb() {
	try { game.endSong(); } catch(e:Dynamic) {}
}

function __dsPlayAnim(s, name, ?force, ?rev, ?frame) {
	if (s == null) return;
	try {
		if (s.anim != null) {
			s.anim.play(name, force == true, rev == true, frame == null ? 0 : frame);
			return;
		}
	} catch(e:Dynamic) {}
	try { s.playAnim(name, force == true, rev == true, frame == null ? 0 : frame); }
	catch(e2:Dynamic) {
		try { s.animation.play(name, force == true); } catch(e3:Dynamic) {}
	}
}

function __dsPauseAnim(s) {
	if (s == null) return;
	try {
		if (s.anim != null) { s.anim.pause(); return; }
	} catch(e:Dynamic) {}
	try { if (s.animation != null && s.animation.curAnim != null) s.animation.curAnim.paused = true; } catch(e2:Dynamic) {}
	try { s.pauseAnim(); } catch(e3:Dynamic) {}
}

function __dsResumeAnim(s) {
	if (s == null) return;
	try {
		if (s.anim != null) { s.anim.resume(); return; }
	} catch(e:Dynamic) {}
	try { if (s.animation != null && s.animation.curAnim != null) s.animation.curAnim.paused = false; } catch(e2:Dynamic) {}
	try { s.resumeAnim(); } catch(e3:Dynamic) {}
}

function __dsPlayAnimForDuration(c, name, dur, ?force) {
	if (c == null) return;
	__dsPlayAnim(c, name, force == true);
	try { c.specialAnim = true; } catch(e:Dynamic) {}
	new FlxTimer().start(dur, function(t) {
		if (c == null) return;
		try { c.specialAnim = false; } catch(e2:Dynamic) {}
		__dsDance(c);
	}, 1);
}

function __dsDance(s, ?force) {
	if (s == null) return;
	try { s.dance(); } catch(e:Dynamic) {
		try { s.animation.play("idle", true); } catch(e2:Dynamic) {}
	}
}

function __dsCanDance(s) {
	if (s == null) return false;
	try { return !s.skipDance; } catch(e:Dynamic) { return true; }
}

function __dsAnimSuffix(c) { return ""; }

function __dsCurFrame(c) {
	if (c == null) return 0;
	try { if (c.anim != null) return c.anim.curFrame; } catch(e:Dynamic) {}
	try { if (c.animation != null && c.animation.curAnim != null) return c.animation.curAnim.curFrame; } catch(e2:Dynamic) {}
	try { return c.atlas.anim.curFrame; } catch(e3:Dynamic) {}
	return 0;
}

function __dsAnimName(c) {
	if (c == null) return "";
	try { if (c.anim != null) return c.anim.lastPlayedAnim; } catch(e:Dynamic) {}
	try { return c.getAnimationName(); } catch(e2:Dynamic) {}
	try { return c.animation.curAnim.name; } catch(e3:Dynamic) {}
	return "";
}

function __dsHasAnim(c, n) {
	if (c == null) return false;
	try { return c.animOffsets.exists(n); } catch(e:Dynamic) {}
	try { return c.animation.exists(n); } catch(e2:Dynamic) {}
	return false;
}

function __dsAnimDone(c) {
	if (c == null) return false;
	try { if (c.anim != null) return c.anim.finished == true; } catch(e:Dynamic) {}
	try { if (c.isAnimationFinished()) return true; } catch(e2:Dynamic) {}
	try { if (c.animation != null && c.animation.finished) return true; } catch(e3:Dynamic) {}
	return false;
}

function __dsEnsureAnimTimer() {
	if (__dsAnimTimer == null) {
		__dsAnimTimer = new FlxTimer().start(0.02, function(t) { __dsTickAnims(); }, 0);
	}
}

function __dsTickAnims() {
	try {
		var remain = [];
		var fire = [];
		for (w in __dsAnimWatchers) {
			if (w.c != null && __dsAnimDone(w.c)) fire.push(w); else remain.push(w);
		}
		__dsAnimWatchers = remain;
		for (w in fire) {
			try { w.cb(w.c, null); } catch(e:Dynamic) {}
		}
		for (fw in __dsFrameWatchers) {
			if (fw.c == null) continue;
			var fr = __dsCurFrame(fw.c);
			if (fr != fw.last) {
				fw.last = fr;
				var an = __dsAnimName(fw.c);
				try { fw.cb(an, fr); } catch(eF:Dynamic) {
					try { fw.cb(an, fr, 0); } catch(eF2:Dynamic) {}
				}
			}
		}
	} catch(e2:Dynamic) {}
}

function __dsWatchAnim(c, once, cb) {
	__dsAnimWatchers.push({ c: c, once: once, cb: cb });
	__dsEnsureAnimTimer();
}

function __dsWatchFrame(c, cb) {
	__dsFrameWatchers.push({ c: c, cb: cb, last: -999 });
	__dsEnsureAnimTimer();
}

function __dsClearWatch(c) {
	var keep = [];
	for (w in __dsAnimWatchers) { if (w.c != c) keep.push(w); }
	__dsAnimWatchers = keep;
	var keepF = [];
	for (fw in __dsFrameWatchers) { if (fw.c != c) keepF.push(fw); }
	__dsFrameWatchers = keepF;
}

function __dsHealthColour(c) {
	try {
		var arr = c.healthColorArray;
		if (arr != null && arr.length > 2) return FlxColor.fromRGB(arr[0], arr[1], arr[2]);
	} catch(e:Dynamic) {}
	return 0xFFFFFFFF;
}

function __dsSetHealthColour(c, v) {
	try {
		c.healthColorArray = [((v >> 16) & 255), ((v >> 8) & 255), (v & 255)];
		game.reloadHealthBarColors();
	} catch(e:Dynamic) {}
}

function __dsSetBGOffset(bar, x, y) { return bar; }

function __dsFileGet(path) {
	try { return File.getContent(path); } catch(e:Dynamic) { return null; }
}

function __dsFileExists(path) {
	try { return FileSystem.exists(path); } catch(e:Dynamic) { return false; }
}

function __dsPlayMusic(name) {
	try { FlxG.sound.playMusic(Paths.music(name), 1, true); } catch(e:Dynamic) {}
}

function __dsGetOption(name) {
	if (name == "Jumpscares" || name == "jumpscares") return true;
	return false;
}

function __dsInitScript(name) {
	try {
		if (StringTools.endsWith(name, ".hx")) name = name.substr(0, name.length - 3);
		game.initHScript(Paths.modFolders(name + ".hx"));
	} catch(e:Dynamic) {}
}

function __dsField(id) {
	return { ID: id, inControl: true, playerControls: true, underlayAlphaMult: 1, owner: null, notes: [] };
}

function __dsCharCamPos(c) {
	if (c == null) return { x: 640, y: 360 };
	try {
		var p = c.getMidpoint();
		return { x: p.x, y: p.y - 100 };
	} catch(e:Dynamic) {}
	return { x: 640, y: 360 };
}

function __dsSnapCam(x, y, ?lock) {
	try {
		game.camFollow.setPosition(x, y);
		FlxG.camera.snapToTarget();
		if (lock == true) game.isCameraOnForcedPos = true;
	} catch(e:Dynamic) {}
}

function __dsMoveCamSection() {
	try { game.moveCameraSection(); } catch(e:Dynamic) {}
}

function __dsRefreshZ(g) {
	try {
		if (g == null) return;
		var arr = g.members;
		if (arr == null) arr = g;
		arr.sort(function(a, b) {
			var az = 0;
			var bz = 0;
			try { az = a.zIndex; } catch(e:Dynamic) {}
			try { bz = b.zIndex; } catch(e2:Dynamic) {}
			if (az == null) az = 0;
			if (bz == null) bz = 0;
			if (az < bz) return -1;
			if (az > bz) return 1;
			return 0;
		});
	} catch(e3:Dynamic) {}
}

function __dsHudAdd(spr) {
	try { spr.cameras = [game.camHUD]; } catch(e:Dynamic) {}
	try { game.add(spr); } catch(e2:Dynamic) {}
	return spr;
}

function __dsHudRemove(spr) {
	try { game.remove(spr); } catch(e:Dynamic) {}
	return spr;
}

function __dsHudInsert(idx, spr) {
	try { spr.cameras = [game.camHUD]; } catch(e:Dynamic) {}
	try { game.insert(idx, spr); } catch(e2:Dynamic) { try { game.add(spr); } catch(e3:Dynamic) {} }
	return spr;
}

function __dsNewShader(name) {
	try {
		var content = File.getContent(Paths.modFolders("shaders/" + name + ".frag"));
		return new FlxRuntimeShader(content);
	} catch(e:Dynamic) {}
	try { return new FlxRuntimeShader(); } catch(e2:Dynamic) {}
	return null;
}

function __dsLoadAtlas(spr, path) {
	if (spr == null) return spr;
	try {
		var animJson = Paths.modFolders("images/" + path + "/Animation.json");
		if (FileSystem.exists(animJson) && __dsHasAnimate(spr)) {
			try { Paths.loadAnimateAtlas(spr, path); } catch(eA:Dynamic) {}
			return spr;
		}
	} catch(e:Dynamic) {}
	try {
		var xml = Paths.modFolders("images/" + path + ".xml");
		if (FileSystem.exists(xml)) spr.frames = Paths.getAtlas(path);
		else {
			var g = Paths.image(path);
			if (g != null) spr.loadGraphic(g);
		}
	} catch(e2:Dynamic) {}
	return spr;
}

function __dsLoadFromSheet(spr, path, animName) {
	try {
		spr.frames = Paths.getSparrowAtlas(path);
		spr.animation.addByPrefix("idle", animName, 24, true);
		spr.animation.play("idle");
	} catch(e:Dynamic) {}
	return spr;
}

function __dsSpriteAtlas(x, y, path) {
	return __dsLoadAtlas(new FlxSprite(x, y), path);
}

function __dsSetFrames(s, f) {
	try { s.frames = f; } catch(e:Dynamic) {}
	return s;
}

function __dsAddOffset(s, name, ox, oy) {
	try { s.addOffset(name, ox, oy); } catch(e:Dynamic) {}
}

function __dsAddAnimPrefix(s, name, prefix, fps, loop, ?flipX, ?flipY) {
	if (s == null) return;
	var spd = (fps == null || fps < 1) ? 24 : Std.int(fps);
	try {
		if (s.anim != null) {
			s.anim.addBySymbol(name, prefix, spd, loop == true);
			return;
		}
	} catch(e:Dynamic) {}
	try { s.animation.addByPrefix(name, prefix, spd, loop == true); } catch(e2:Dynamic) {}
}

function __dsAddAnimByIndices(s, name, prefix, indices, fps, loop, ?flipX, ?flipY) {
	if (s == null) return;
	var spd = (fps == null || fps < 1) ? 24 : Std.int(fps);
	try {
		if (s.anim != null) {
			s.anim.addBySymbolIndices(name, prefix, indices, spd, loop == true);
			return;
		}
	} catch(e:Dynamic) {}
	try { s.animation.addByIndices(name, prefix, indices, "", spd, loop == true); } catch(e2:Dynamic) {}
}

function __dsNewBackdrop(img, ?axes, ?spacingX, ?spacingY) {
	var s = new FlxSprite();
	try { if (img != null) s.loadGraphic(img); } catch(e:Dynamic) {}
	return s;
}

function __dsCenterX(s) {
	try { s.x = (FlxG.width - s.width) / 2; } catch(e:Dynamic) {}
	return s;
}

function __dsCenterY(s) {
	try { s.y = (FlxG.height - s.height) / 2; } catch(e:Dynamic) {}
	return s;
}

function __dsNewVideoSprite(?x, ?y, ?loop) {
	var s = new FlxSprite();
	try {
		if (x != null) s.x = x;
		if (y != null) s.y = y;
	} catch(e:Dynamic) {}
	return s;
}

function __dsVideoOnFormat(s, cb) {
	try { cb(s, s); } catch(e:Dynamic) {}
	return s;
}

function __dsVideoOnEnd(s, cb) {
	__dsVideoEnds.push({ s: s, cb: cb, fired: false });
	return s;
}

function __dsLoad(s, a, ?flags) {
	return true;
}

function __dsVideoFireEnd(s) {
	for (w in __dsVideoEnds) {
		if (w.s == s && !w.fired) {
			w.fired = true;
			var cbLocal = w.cb;
			new FlxTimer().start(0.4, function(t) {
				try { cbLocal(s, s); } catch(e:Dynamic) {}
			}, 1);
		}
	}
}

function __dsVideoPlay(s) {
	if (s == null) return;
	var done = false;
	try { s.play(); done = true; } catch(e:Dynamic) {}
	if (!done) __dsVideoFireEnd(s);
}

function __dsModEnsure() {
	if (__dsModTimer == null) {
		__dsModTimer = new FlxTimer().start(0.02, function(t) { __dsModTick(); }, 0);
	}
}

function __dsModTick() {
	try {
		var cs = Conductor.getStep(Conductor.songPosition);
		var keep = [];
		var fire = [];
		for (q in __dsModQueue) {
			if (q.done) continue;
			if (cs >= q.step) { q.done = true; fire.push(q); } else keep.push(q);
		}
		__dsModQueue = keep;
		for (q in fire) {
			try { q.cb(q.step, cs); } catch(e:Dynamic) {}
		}
	} catch(e2:Dynamic) {}
}

function __dsModFuncOnce(step, cb) {
	__dsModQueue.push({ step: step, cb: cb, done: false });
	__dsModEnsure();
}

function __dsModFunc(step, cb) { __dsModFuncOnce(step, cb); }
function __dsModSetValue(name, value, ?duration) {}
function __dsModSet(step, name, value, ?field) {}
function __dsModSetP(step, name, value, ?field) {}
function __dsModEase(s1, s2, name, value, ?ease, ?field) {}
function __dsModEaseP(s1, s2, name, value, ?ease, ?field) {}
function __dsModGetValue(name) { return 0; }

function __dsStoreFind(list, key) {
	for (i in 0...list.length) {
		if (list[i] == key) return i;
	}
	return -1;
}

function __dsHasCompleted(song) { return __dsStoreFind(__dsStore.completed, song) != -1; }
function __dsAddCompleted(song) { if (!__dsHasCompleted(song)) __dsStore.completed.push(song); }

function __dsGetMiss(song) {
	var i = __dsStoreFind(__dsStore.missNames, song);
	if (i == -1) return 999;
	return __dsStore.missVals[i];
}

function __dsSetMiss(song, misses) {
	var i = __dsStoreFind(__dsStore.missNames, song);
	if (i == -1) {
		__dsStore.missNames.push(song);
		__dsStore.missVals.push(misses);
	} else {
		__dsStore.missVals[i] = misses;
	}
}

function __dsMakeCard(txt) {
	try {
		var t = new FlxText(20, FlxG.height, 0, "" + txt, 24);
		t.color = FlxColor.WHITE;
		t.antialiasing = true;
		return t;
	} catch(e:Dynamic) {}
	return null;
}

function __dsPluginCall(plugin, func, ?args) {
	if (func == "loadJson") return null;
	if (func == "get") return false;
	if (func == "menuIntroCard") {
		try { if (args != null && args.length > 0) return __dsMakeCard(args[0]); } catch(e:Dynamic) {}
		return __dsMakeCard("");
	}
	if (func == "makeCard") { try { return __dsMakeCard(args[0]); } catch(e:Dynamic) {} return null; }
	if (func == "getP1Percent" || func == "getV1Percent") return 0;
	return null;
}
// ===== end compatibility layer =====
'''

ALWAYS_IMPORTS = [
    "flixel.text.FlxText",
    "flixel.text.FlxTextAlign",
    "flixel.text.FlxTextBorderStyle",
    "flixel.util.FlxAxes",
    "flixel.group.FlxSpriteGroup",
    "flixel.system.FlxSound",
    "flixel.FlxObject",
    "flixel.math.FlxPoint",
    "flixel.math.FlxAngle",
    "openfl.display.BlendMode",
]

IMPORT_MAP = {
    "funkin.utils.CoolUtil": "backend.CoolUtil",
    "funkin.backend.Difficulty": "backend.Difficulty",
    "funkin.backend.Conductor": "backend.Conductor",
}

DROP_IMPORT_PREFIXES = (
    "funkin.",
    "animate.",
    "hxcodec.",
    "lime.",
)

LEFT_OVER_PATTERNS = [
    r"\bModPlugin\b",
    r"\bmodManager\b",
    r"\bplayHUD\b",
    r"\bFunkinAssets\b",
    r"\bFunkinSound\b",
    r"\bFunkinVideoSprite\b",
    r"\bRGBSprite\b",
    r"\bNoteUtil\b",
    r"\bPlayField\b",
    r"\bScriptConstants\b",
    r"\bControls\.",
    r"\bgetFieldFromID\b",
    r"\bgetCharacterCameraPos\b",
    r"\bsnapCamToPos\b",
    r"\bstageData\b",
    r"\bnewShader\b",
    r"\bFlxTimer\.wait\b",
    r"\bBopper\b",
    r"\bdebugPrint\b",
    r"\bopenSubState\b",
    r"\bHScriptSubstate\b",
    r"\bWindowUtil\b",
    r"\bDiscordClient\b",
    r"\bFunkinScript\b",
]


class Script(str):
    """String subclass carrying conversion notes."""

    notes: List[str]


def _segments(src: str) -> List[Tuple[bool, str]]:
    """Split source into (is_string, text). Comments are blanked out."""
    segs: List[Tuple[bool, str]] = []
    buf: List[str] = []
    i = 0
    n = len(src)

    def flush() -> None:
        if buf:
            segs.append((False, "".join(buf)))
            buf.clear()

    while i < n:
        c = src[i]
        if c == "/" and i + 1 < n and src[i + 1] == "/":
            flush()
            j = src.find("\n", i)
            if j == -1:
                j = n
            segs.append((False, " " * (j - i)))
            i = j
        elif c == "/" and i + 1 < n and src[i + 1] == "*":
            flush()
            j = src.find("*/", i + 2)
            if j == -1:
                j = n - 2
            segs.append((False, re.sub(r"[^\n]", " ", src[i : j + 2])))
            i = j + 2
        elif c in ('"', "'"):
            flush()
            q = c
            j = i + 1
            while j < n:
                if src[j] == "\\":
                    j += 2
                    continue
                if src[j] == q:
                    j += 1
                    break
                j += 1
            segs.append((True, src[i:j]))
            i = j
        else:
            buf.append(c)
            i += 1
    flush()
    return segs


def _join(segs: List[Tuple[bool, str]]) -> str:
    return "".join(t for _, t in segs)


def _apply_rule(segs: List[Tuple[bool, str]], pattern: str, repl: str, count: int = 0) -> List[Tuple[bool, str]]:
    rx = re.compile(pattern)
    out: List[Tuple[bool, str]] = []
    for is_str, text in segs:
        if is_str:
            out.append((True, text))
        else:
            out.append((False, rx.sub(repl, text, count=count) if count else rx.sub(repl, text)))
    return out


def _convert_string_interpolation(src: str) -> str:
    """Convert Haxe ${...} string interpolation into concatenation."""
    out: List[str] = []
    i = 0
    n = len(src)
    while i < n:
        c = src[i]
        if c == "/" and i + 1 < n and src[i + 1] == "/":
            j = src.find("\n", i)
            if j == -1:
                j = n
            out.append(src[i:j])
            i = j
        elif c == "/" and i + 1 < n and src[i + 1] == "*":
            j = src.find("*/", i + 2)
            if j == -1:
                j = n - 2
            out.append(src[i : j + 2])
            i = j + 2
        elif c in ('"', "'"):
            q = c
            j = i + 1
            while j < n:
                if src[j] == "\\":
                    j += 2
                    continue
                if src[j] == q:
                    j += 1
                    break
                j += 1
            lit = src[i:j]
            if "${" in lit:
                out.append(_split_interp(lit, q))
            else:
                out.append(lit)
            i = j
        else:
            out.append(c)
            i += 1
    return "".join(out)


def _split_interp(lit: str, quote: str) -> str:
    body = lit[1:-1]
    parts: List[str] = []
    text_buf: List[str] = []
    i = 0
    n = len(body)

    def flush_text() -> None:
        if text_buf:
            raw = "".join(text_buf)
            raw = raw.replace("\\" + quote, quote).replace('\\"', '"').replace("\\'", "'")
            parts.append('"' + raw.replace("\\", "\\\\").replace('"', '\\"') + '"')
            text_buf.clear()

    while i < n:
        if body[i] == "\\" and i + 1 < n and body[i + 1] == "$":
            # escaped dollar
            text_buf.append("$")
            i += 2
            continue
        if body[i] == "$" and i + 1 < n and body[i + 1] == "{":
            flush_text()
            depth = 1
            j = i + 2
            while j < n and depth > 0:
                ch = body[j]
                if ch in ('"', "'"):
                    qq = ch
                    j += 1
                    while j < n:
                        if body[j] == "\\":
                            j += 2
                            continue
                        if body[j] == qq:
                            j += 1
                            break
                        j += 1
                    continue
                if ch == "{":
                    depth += 1
                elif ch == "}":
                    depth -= 1
                    if depth == 0:
                        break
                j += 1
            expr = body[i + 2 : j]
            parts.append("(" + expr + ")")
            i = j + 1
            continue
        text_buf.append(body[i])
        i += 1
    flush_text()
    if not parts:
        return '""'
    # Ensure string concatenation starts with a string
    if parts and not parts[0].startswith('"'):
        parts.insert(0, '""')
    return "(" + " + ".join(parts) + ")"


def _find_receiver_start(src: str, dot_pos: int) -> int:
    j = dot_pos - 1
    while j >= 0 and src[j] in " \t":
        j -= 1
    if j >= 0 and src[j] == ")":
        depth = 1
        j -= 1
        while j >= 0 and depth > 0:
            if src[j] == ")":
                depth += 1
            elif src[j] == "(":
                depth -= 1
            j -= 1
        while j >= 0 and (src[j].isalnum() or src[j] in "_$."):
            j -= 1
        k = j
        while k >= 0 and src[k] in " \t":
            k -= 1
        if k >= 2 and src[max(0, k - 2) : k + 1] == "new":
            j = k - 3
        return j + 1
    while j >= 0 and (src[j].isalnum() or src[j] in "_$."):
        j -= 1
    return j + 1


def _find_call_end(src: str, start: int) -> int:
    i = start
    n = len(src)
    depth = 1
    while i < n and depth > 0:
        ch = src[i]
        if ch in ('"', "'"):
            q = ch
            i += 1
            while i < n:
                if src[i] == "\\":
                    i += 2
                    continue
                if src[i] == q:
                    break
                i += 1
        elif ch == "(":
            depth += 1
        elif ch == ")":
            depth -= 1
            if depth == 0:
                return i
        i += 1
    return n - 1


def _rewrite_method_calls(src: str, method: str, helper: str) -> str:
    """Rewrite ``receiver.method(args)`` -> ``helper(receiver, args)`` with balanced parens."""
    out: List[str] = []
    last = 0
    i = 0
    n = len(src)
    needle = "." + method + "("
    while i < n:
        c = src[i]
        if c == "/" and i + 1 < n and src[i + 1] == "/":
            j = src.find("\n", i)
            i = n if j == -1 else j
            continue
        if c == "/" and i + 1 < n and src[i + 1] == "*":
            j = src.find("*/", i + 2)
            i = n if j == -1 else j + 2
            continue
        if c in ('"', "'"):
            q = c
            i += 1
            while i < n:
                if src[i] == "\\":
                    i += 2
                    continue
                if src[i] == q:
                    i += 1
                    break
                i += 1
            continue
        if src.startswith(needle, i):
            start = _find_receiver_start(src, i)
            end = _find_call_end(src, i + len(needle))
            receiver = src[start:i].strip()
            args = src[i + len(needle) : end]
            if receiver:
                out.append(src[last:start])
                if args.strip():
                    out.append(f"{helper}({receiver}, {args})")
                else:
                    out.append(f"{helper}({receiver})")
                last = end + 1
                i = end + 1
                continue
        i += 1
    out.append(src[last:])
    return "".join(out)


def _strip_typedefs_text(code: str) -> str:
    result: List[str] = []
    i = 0
    n = len(code)
    pat = re.compile(r"\btypedef\b")
    while True:
        m = pat.search(code, i)
        if not m:
            result.append(code[i:])
            break
        result.append(code[i : m.start()])
        j = m.end()
        depth = 0
        k = j
        found = False
        while k < n:
            ch = code[k]
            if ch == "{":
                depth += 1
            elif ch == "}":
                depth -= 1
                if depth == 0:
                    k += 1
                    if k < n and code[k] == ";":
                        k += 1
                    found = True
                    break
            elif ch == ";" and depth == 0:
                k += 1
                found = True
                break
            k += 1
        if not found:
            k = n
        result.append(re.sub(r"[^\n]", " ", code[m.start() : k]))
        i = k
    return "".join(result)


def _strip_typedefs(segs: List[Tuple[bool, str]]) -> List[Tuple[bool, str]]:
    return _segments(_strip_typedefs_text(_join(segs)))


RULES: List[Tuple[str, str]] = [
    # --- script constants ---
    (r"\bScriptConstants\.STOP_FUNC\b", "Function_Stop"),
    (r"\bScriptConstants\.CONTINUE_FUNC\b", "Function_Continue"),
    (r"\bScriptConstants\.", "Function_"),
    # --- NMV backend helpers ---
    (r"\bModPlugin\.instance\.callOnPlugin\(", "__dsPluginCall("),
    (r"\bFunkinAssets\.getContent\(", "__dsFileGet("),
    (r"\bFunkinAssets\.exists\(", "__dsFileExists("),
    (r"\bFunkinSound\.playMusic\(", "__dsPlayMusic("),
    (r"\bPaths\.sanitize\(", "__dsSanitize("),
    (r"\bPaths\.UI_PREFIX\b", '"UI/game/HUD/"'),
    (r"\bgetOption\(", "__dsGetOption("),
    (r"\binitScript\(", "__dsInitScript("),
    (r"\bgetFieldFromID\(", "__dsField("),
    (r"\bgetCharacterCameraPos\(", "__dsCharCamPos("),
    (r"\bsnapCamToPos\(", "__dsSnapCam("),
    (r"\bnewShader\(", "__dsNewShader("),
    (r"\bFlxTimer\.wait\(", "__dsWait("),
    (r"\bmoveCameraSection\(", "__dsMoveCamSection("),
    (r"\brefreshZ\(", "__dsRefreshZ("),
    (r"\bmodManager\.queueFuncOnce\(", "__dsModFuncOnce("),
    (r"\bmodManager\.queueEaseP\(", "__dsModEaseP("),
    (r"\bmodManager\.queueEase\(", "__dsModEase("),
    (r"\bmodManager\.queueSetP\(", "__dsModSetP("),
    (r"\bmodManager\.queueSet\(", "__dsModSet("),
    (r"\bmodManager\.queueFunc\(", "__dsModFunc("),
    (r"\bmodManager\.setValue\(", "__dsModSetValue("),
    (r"\bmodManager\.getValue\(", "__dsModGetValue("),
    # --- audio wrappers ---
    (r"\bPlayState\.instance\.audio\.inst\b", "game.inst"),
    (r"\bPlayState\.instance\.audio\.playerVocals\b", "game.vocals"),
    (r"\bPlayState\.instance\.audio\.opponentVocals\b", "game.opponentVocals"),
    (r"\bPlayState\.instance\.audio\.(?:pause|resume|stop)\(\)", "__dsNoop()"),
    (r"\bgame\.audio\.inst\b", "game.inst"),
    (r"\baudio\.inst\b", "game.inst"),
    (r"\baudio\.playerVocals\b", "game.vocals"),
    (r"\baudio\.opponentVocals\b", "game.opponentVocals"),
    (r"\baudio\.(?:pause|resume|stop)\(\)", "__dsNoop()"),
    (r"\bvocals\.opponentVocals\b", "game.opponentVocals"),
    (r"\bvocals\.playerVocals\b", "game.vocals"),
    # --- stage / playHUD ---
    (r"\bstage\.add\(", "__dsAddBehind("),
    (r"\bstage\.insert\(", "game.insert("),
    (r"\bstage\.remove\(", "game.remove("),
    (r"\bPlayState\.instance\.stage\.stageData\b", "__dsStageData()"),
    (r"\bPlayState\.instance\.stage\b", "game"),
    (r"\bPlayState\.instance\.playHUD\b", "game"),
    (r"\bPlayState\.camHUD\b", "game.camHUD"),
    (r"\bstage\.stageData\b", "__dsStageData()"),
    (r"(?<![\w.$])stage\b(?!\s*:)", "game"),
    (r"\bplayHUD\.healthBar\b", "game.healthBar"),
    (r"\bplayHUD\.timeBar\b", "game.timeBar"),
    (r"\bplayHUD\.timeTxt\b", "game.timeTxt"),
    (r"\bplayHUD\.scoreTxt\b", "game.scoreTxt"),
    (r"\bplayHUD\.iconP1\b", "game.iconP1"),
    (r"\bplayHUD\.iconP2\b", "game.iconP2"),
    (r"\bplayHUD\.ratingNumGroup\b", "__dsRatingGroup()"),
    (r"\bplayHUD\.add\(", "__dsHudAdd("),
    (r"\bplayHUD\.remove\(", "__dsHudRemove("),
    (r"\bplayHUD\.insert\(", "__dsHudInsert("),
    (r"\bplayHUD\.flipBar\(", "__dsNoop("),
    (r"\bplayHUD\b", "game"),
    (r"([A-Za-z_][\w\.]*)\.setBGOffset\(", r"__dsSetBGOffset(\1, "),
    # --- ClientPrefs ---
    (r"\bClientPrefs\.modcharts\b", "true"),
    (r"\bClientPrefs\.mechanics\b", "true"),
    (r"\bClientPrefs\.quants\b", "false"),
    (r"\bClientPrefs\.streamedMusic\b", "false"),
    (r"\bClientPrefs\.inDevMode\b", "false"),
    (r"\bClientPrefs\.camFollowsCharacters\b", "true"),
    (r"\bClientPrefs\.globalAntialiasing\b", "ClientPrefs.data.antialiasing"),
    (r"\bClientPrefs\.flush\(\)", "ClientPrefs.saveSettings()"),
    (r"\bClientPrefs\.load\(\)", "ClientPrefs.loadPrefs()"),
    (
        r"\bClientPrefs\.(?!data\b|defaultData\b|keyBinds\b|gamepadBinds\b|defaultKeys\b|defaultButtons\b|saveSettings\b|loadPrefs\b|getGameplaySetting\b|resetKeys\b|clearInvalidKeys\b|loadDefaultKeys\b|reloadVolumeKeys\b|toggleVolumeKeys\b)([A-Za-z_]\w*)",
        r"ClientPrefs.data.\1",
    ),
    # --- save data ---
    (r"\bFlxG\.save\.data\.completedSongs\.push\(", "__dsAddCompleted("),
    (r"\bFlxG\.save\.data\.completedSongs\.contains\(", "__dsHasCompleted("),
    (r"\bFlxG\.save\.data\.missTracker\.get\(", "__dsGetMiss("),
    (r"\bFlxG\.save\.data\.missTracker\.set\(", "__dsSetMiss("),
    (r"\bFlxG\.save\.data\.restarting\b", "__dsRestarting"),
    (r"\bFlxG\.save\.flush\(\)", "ClientPrefs.saveSettings()"),
    # --- Character API ---
    (r"([A-Za-z_][\w\.]*)\.onAnimationFinish\.addOnce\(", r"__dsWatchAnim(\1, true, "),
    (r"([A-Za-z_][\w\.]*)\.onAnimationFinish\.add\(", r"__dsWatchAnim(\1, false, "),
    (r"([A-Za-z_][\w\.]*)\.onAnimationFinish\.removeAll\(\)", r"__dsClearWatch(\1)"),
    (r"([A-Za-z_][\w\.]*)\.onAnimationFinish\.remove\(", r"__dsNoop("),
    (r"([A-Za-z_][\w\.]*)\.hasAnim\(", r"__dsHasAnim(\1, "),
    (r"\.finishAnimation\(\)", ".finishAnimation()"),
    (r"\.finishAnim\(\)", ".finishAnimation()"),
    (r"([A-Za-z_][\w\.]*)\.getAnimName\(\)", r"__dsAnimName(\1)"),
    (r"([A-Za-z_][\w\.]*)\.healthColour\s*=\s*([^;\n]+);", r"__dsSetHealthColour(\1, \2);"),
    (r"([A-Za-z_][\w\.]*)\.healthColour\b", r"__dsHealthColour(\1)"),
    (r"\.canDance\s*=\s*false\b", ".skipDance = true"),
    (r"\.canDance\s*=\s*true\b", ".skipDance = false"),
    (r"([A-Za-z_][\w\.]*)\.canDance\b", r"(!__dsCanDance(\1))"),
    (r"\.animSuffix\s*=", ".idleSuffix ="),
    (r"([A-Za-z_][\w\.]*)\.animSuffix\b", r"__dsAnimSuffix(\1)"),
    (r"([A-Za-z_][\w\.]*)\.animCurFrame\b", r"__dsCurFrame(\1)"),
    (r"(iconP1|iconP2)\.characterName\b", r"\1.getCharacter()"),
    # --- Bopper (becomes FlxSprite) ---
    (r"new Bopper\s*\(", "new FlxSprite("),
    (r"new FlxSpriteGroup\s*\(", "__dsNewGroup("),
    (r"new FlxTypedGroup\s*(?:<[^>]*>)?\s*\(", "__dsNewTypedGroup("),
    (r"new FlxText\s*\(", "__dsNewText("),
    (r"new FlxSound\s*\(", "__dsNewSound("),
    (r"new FlxObject\s*\(", "__dsNewObject("),
    (r"new FunkinVideoSprite\s*\(", "__dsNewVideoSprite("),
    (r"\bFunkinVideoSprite\.looping\b", "1"),
    (r"\bFunkinVideoSprite\.muted\b", "2"),
    (r"new FlxBackdrop\s*\(", "__dsNewBackdrop("),
    (r"([A-Za-z_][\w\.]*)\.screenCenter\(FlxAxes\.X\)", r"__dsCenterX(\1)"),
    (r"([A-Za-z_][\w\.]*)\.screenCenter\(FlxAxes\.Y\)", r"__dsCenterY(\1)"),
    # --- misc quirk fixes ---    (r"([A-Za-z_][\w\.]*)\.zIndex\b", r"__dsZ(\1)"),
    (r"(?<![\w.])addCharacterToList\(", "__dsNoop("),
    (r"([A-Za-z_][\w\.]*)\.lane\b", r"__dsLane(\1)"),
    (r"([A-Za-z_][\w\.]*)\.play\(\)", r"__dsVideoPlay(\1)"),
    (r"(?<![\w.])(startCountdown|triggerEventNote|endSong)\(", r"game.\1("),
    (r"\bFlxColor\s*=\s*(0x[0-9A-Fa-f]+)", r"\1"),
    (r"\bCameraUtil\.lastCamera\b", "FlxG.camera"),
    (r"\bplayHUD\.alpha\b", "game.camHUD.alpha"),
    (r"\bplayHUD\.visible\b", "game.camHUD.visible"),
    (r"\bplayHUD\.reloadHealthBarColors\b", "game.reloadHealthBarColors"),
    (r"\bmodManager\.setPercent\(", "__dsModSetValue("),
    (r"([A-Za-z_][\w\.]*)\.onAnimationFrameChange\.add\(", r"__dsWatchFrame(\1, "),
    (r"([A-Za-z_][\w\.]*)\.danceEveryNumBeats\s*=\s*([^;\n]+);", r"__dsFieldSet(\1, 'danceEveryNumBeats', \2);"),
    # --- NMV group / audio / spectrogram API ---
    (r"\.addChar\(", ".add("),
    (r"\.removeChar\(", ".remove("),
    (r"\bgame\.(opponentVocals|vocals|inst)\.members\s*\[\s*0\s*\]", r"game.\1"),
    (r"\bnew PolygonSpectogram\s*\(", "__dsNewSpectogram("),
    (r"(?<![\w.])SPECDIRECTION\.HORIZONTAL\b", "0"),
    (r"(?<![\w.])SPECDIRECTION\.VERTICAL\b", "1"),
    (r"\bviz\.thickness\s*=\s*([^;\n]+);", r"__dsNoop(\1);"),
    (r"\bviz\.waveAmplitude\s*(?:\*=|\+=|-=|=)\s*([^;\n]+);", r"__dsNoop(\1);"),
    (r"(?<![\w.])endSong\b(?!\s*\()", "__dsEndSongCb"),
    (r"(?<![\w.])(startCountdown|triggerEventNote)\b(?!\s*\()", r"game.\1"),
    # --- tween safety and NMV engine class helpers ---
    (r"(?<![\w.$])add\(", "__dsAddBehind("),
    (r"\bFlxTween\.tween\(", "__dsTween("),
    (r"\bFlxTween\.color\(", "__dsColor("),
    (r"\bFlxTween\.cancelTweensOf\(", "__dsCancelTween("),
    (r"\bscrollAngle\b", "angle"),
    (r"\blightness\b", "brightness"),
    (r"\bgame\.alpha\b", "game.camGame.alpha"),
    (r"\bFlxG\.cameras\.insert\(", "__dsCamInsert("),
    (r"\bgame\.playFields\b", "__dsPlayFields()"),
    (r"(?<![\w.$])playFields\b", "__dsPlayFields()"),
    (r"(?<![\w.$])songName\b", "PlayState.SONG.song"),
    (r"\bDifficulty\.getCurrentDifficultyString\(\)", "Difficulty.getString()"),
    (r"\bCoolUtil\.capitalize\(", "__dsCapitalize("),
    (r"([A-Za-z_][\w\.]*)\.addShader\(", r"__dsCamAddShader(\1, "),
    (r"([A-Za-z_][\w\.]*)\.removeShader\(", r"__dsCamRemoveShader(\1, "),
    (r"new BGSprite\s*\(", "__dsNewBGSprite("),
    (r"new DropShadowShader\s*\(", "__dsNewDropShadow("),
    (r"new HSLColorSwap\s*\(", "__dsNewHSL("),
    (r"new RGBShader\s*\(", "__dsNewRGBPalette("),
    (r"new GreenScreenShader\s*\(", "__dsNewGreenScreen("),
    (r"new WiggleEffect\s*\(", "__dsNewWiggle("),
    (r"new FunkinCamera\s*\(", "new FlxCamera("),
    (r"new HealthIcon\s*\(", "__dsNewHealthIcon("),
    (r"new StringMap\s*\(", "__dsNewStringMap("),
    (r"new FlxTypeText\s*\(", "__dsNewTypeText("),
    (r"new FlxRect\s*\(", "__dsNewRect("),
    (r"new BlurFilter\s*\(", "__dsNewBlurFilter("),
    (r"\bfuck\.enabled\s*=\s*([^;\n]+);", r"__dsFieldSet(fuck, 'enabled', \1);"),
    (r"new RGBSprite\s*\(", "new FlxSprite("),
    (r"([A-Za-z_][\w\.]*)\.rgbGraphics\.b\b", r"\1.color"),
    (r"([A-Za-z_][\w\.]*)\.rgbGraphics\b", r"\1"),
    (r"\bFunkinScript\.getPath\(", "__dsScriptPath("),
    (r"initFunkinScript\(", "__dsInitFunkinScript("),
    (r"\bPlayField\.characterSing\(", "__dsNoop("),
    (r"\bNoteUtil\.defaultColors\b", "__dsDefaultNoteColors"),
    (r"\bNoteUtil\.quantDefaultColors\b", "__dsQuantColors"),
    (r"\bNoteUtil\.colorToArray\(", "__dsColorToArray("),
    (r"\bNoteUtil\.getCurColors\(", "__dsCurNoteColors("),
    (r"wave\.shader\.effectType\.value\s*=\s*[^;]+;", "__dsNoop();"),
    (r"\b(rim|rim1|rim2|turbine_rim)\.uFrameBounds\.value\s*=\s*([^;\n]+);", r"__dsFieldSet(\1, 'uFrameBounds', { value: \2 });"),
    (r"\b(rim|rim1|rim2|turbine_rim)\.(color|distance|angle|attachedSprite|antialiasAmt|threshold|strength)\s*=\s*([^;\n]+);", r"__dsFieldSet(\1, '\2', \3);"),
    (r"\b(rim|rim1|rim2|turbine_rim)\.updateFrameInfo\(", r"__dsNoop("),
    (r"\b(rim|rim1|rim2|turbine_rim)\.setAdjustColor\(", r"__dsNoop("),
    (r"([A-Za-z_][\w\.]*)\.animateAtlas\.useRenderTexture\s*=\s*[^;\n]+;", "__dsNoop();"),
    (r"([A-Za-z_][\w\.]*)\.useRenderTexture\s*=\s*[^;\n]+;", "__dsNoop();"),
    (r":\s*(Bopper|RGBSprite|AnimateSprite|FlxSound|FlxSpriteGroup|FlxBackdrop|FunkinVideoSprite|DropShadowShader|WiggleEffect|HSLColorSwap|PlayField|NoteUtil|FunkinScript|BGSprite|FlxTypedGroup|RGBPalette|FunkinCamera|HealthIcon|GreenScreenShader|FlxTypeText|BlurFilter)\b", ""),
]

CONTROL_KEYS = {
    "NOTE_LEFT_P": "keyJustPressed('left')",
    "NOTE_DOWN_P": "keyJustPressed('down')",
    "NOTE_UP_P": "keyJustPressed('up')",
    "NOTE_RIGHT_P": "keyJustPressed('right')",
    "NOTE_LEFT": "keyPressed('left')",
    "NOTE_DOWN": "keyPressed('down')",
    "NOTE_UP": "keyPressed('up')",
    "NOTE_RIGHT": "keyPressed('right')",
    "NOTE_LEFT_R": "keyReleased('left')",
    "NOTE_DOWN_R": "keyReleased('down')",
    "NOTE_UP_R": "keyReleased('up')",
    "NOTE_RIGHT_R": "keyReleased('right')",
    "UI_UP_P": "keyJustPressed('ui_up')",
    "UI_DOWN_P": "keyJustPressed('ui_down')",
    "UI_LEFT_P": "keyJustPressed('ui_left')",
    "UI_RIGHT_P": "keyJustPressed('ui_right')",
    "UI_UP": "keyPressed('ui_up')",
    "UI_DOWN": "keyPressed('ui_down')",
    "UI_LEFT": "keyPressed('ui_left')",
    "UI_RIGHT": "keyPressed('ui_right')",
    "UI_UP_R": "keyReleased('ui_up')",
    "UI_DOWN_R": "keyReleased('ui_down')",
    "UI_LEFT_R": "keyReleased('ui_left')",
    "UI_RIGHT_R": "keyReleased('ui_right')",
    "ACCEPT": "keyJustPressed('accept')",
    "BACK": "keyJustPressed('back')",
    "PAUSE": "keyJustPressed('pause')",
    "RESET": "keyJustPressed('reset')",
}
for _field, _expr in CONTROL_KEYS.items():
    RULES.append((rf"\bcontrols\.{_field}\b", _expr))
    RULES.append((rf"\bControls\.instance\.{_field}\b", _expr))
RULES.append((r"\bControls\.instance\b", "null"))
# FlxAxes enum is not resolvable by HScript imports in stock Psych; pass harmless ints
RULES.append((r"\bFlxAxes\.XY\b", "0"))
RULES.append((r"\bFlxAxes\.X\b", "1"))
RULES.append((r"\bFlxAxes\.Y\b", "2"))
# Text alignment / border style enums via reflection helper
RULES.append((r"\bFlxTextAlign\.([A-Z_]+)\b", r'__dsEnumVal("flixel.text.FlxTextAlign", "\1", 0)'))
RULES.append((r"\bFlxTextBorderStyle\.([A-Z_]+)\b", r'__dsEnumVal("flixel.text.FlxTextBorderStyle", "\1", 0)'))
# OpenFL BlendMode enum is not resolvable via HScript import; inline its numeric values
BLEND_VALUES = {
    "ADD": 0, "ALPHA": 1, "DARKEN": 2, "DIFFERENCE": 3, "ERASE": 4, "HARDLIGHT": 5,
    "INVERT": 6, "LAYER": 7, "LIGHTEN": 8, "MULTIPLY": 9, "NORMAL": 10, "OVERLAY": 11,
    "SCREEN": 12, "SHADER": 13, "SUBTRACT": 14,
    "COLOR": 9, "COLORDODGE": 0, "COLORBURN": 2, "SOFTLIGHT": 5, "EXCLUSION": 3,
    "HUE": 10, "SATURATION": 10, "LUMINOSITY": 10, "LINEARDODGE": 0, "LINEARBURN": 2,
    "LINEARLIGHT": 5, "VIVIDLIGHT": 5, "DARKER": 2, "LIGHTER": 0,
}
for _bm, _val in BLEND_VALUES.items():
    RULES.append((rf"\bBlendMode\.{_bm}\b", str(_val)))
RULES.append((r"\bBlendMode\.[A-Za-z_]+\b", "10"))
RULES.append((r":\s*FlxShader\b", ""))

# Statement-level cleanup: drop assignments of NMV-only HUD fields
DROP_ASSIGN = re.compile(
    r"(?m)^[ \t]*(?:game\.)?(?:ratingPrefix|comboPrefix|countdownPrefix|updateIconPos|updateIconScale|showRating|showCombo|showRatingNum)\s*=\s*[^;\n]+;[ \t]*"
)
CROSS_BLEND = re.compile(r"[A-Za-z_][\w\.]*(?:\.[A-Za-z_][\w\.]*)*\.crossCameraBlending\s*=\s*[^;\n]+;")

CALLBACKS_TO_WRAP = [
    "onCreatePost", "onUpdate", "onUpdatePost", "onBeatHit", "onStepHit", "onSectionHit",
    "onSongStart", "onEndSong", "onGameOverStart", "onGameOverConfirm", "onPause", "onResume",
    "onDestroy", "onEvent", "onStartCountdown", "onCountdownTick", "onSpawnNote", "onMoveNote",
    "onKeyPress", "onKeyRelease", "onOpenSubState", "onCloseSubState", "onSkipDialogue",
    "onNextDialogue", "goodNoteHit", "noteMiss", "opponentNoteHit", "onTweenCompleted",
    "onTimerCompleted", "onSoundFinished", "onStateSwitch", "onStateSwitchPost",
]

FIELD_PREFIX_NAMES = [
    "boyfriend",
    "boyfriendGroup",
    "dad",
    "dadGroup",
    "gf",
    "gfGroup",
    "camFollow",
    "camHUD",
    "camGame",
    "camOther",
    "defaultCamZoom",
    "isCameraOnForcedPos",
    "camZooming",
    "camZoomingMult",
    "camZoomingDecay",
    "skipCountdown",
    "persistentUpdate",
    "persistentDraw",
    "canPause",
    "inCutscene",
    "introSoundsSuffix",
    "opponentCameraOffset",
    "boyfriendCameraOffset",
    "girlfriendCameraOffset",
    "ratingPercent",
    "songMisses",
    "songScore",
    "playbackRate",
    "opponentVocals",
    "vocals",
    "inst",
    "health",
]


PRESET_NAMES = {
    "FlxG", "FlxMath", "FlxSprite", "FlxCamera", "PsychCamera", "FlxTimer", "FlxTween", "FlxEase",
    "FlxColor", "Countdown", "PlayState", "Paths", "Conductor", "ClientPrefs", "Achievements",
    "Character", "Alphabet", "Note", "CustomSubstate", "FlxRuntimeShader", "ShaderFilter",
    "StringTools", "FlxAnimate", "game", "this", "Math", "Std", "Date", "DateTools", "Reflect",
    "Type", "File", "FileSystem", "Sys", "Bool", "Int", "Float", "String", "Dynamic", "Array",
    "Map", "IntMap", "StringMap", "ObjectMap", "true", "false", "null", "trace",
    "add", "insert", "remove", "addBehindGF", "addBehindDad", "addBehindBF",
    "setVar", "getVar", "removeVar", "debugPrint", "getModSetting",
    "keyJustPressed", "keyPressed", "keyReleased", "keyboardJustPressed", "keyboardPressed",
    "keyboardReleased", "anyGamepadJustPressed", "anyGamepadPressed", "anyGamepadReleased",
    "gamepadAnalogX", "gamepadAnalogY", "gamepadJustPressed", "gamepadPressed", "gamepadReleased",
    "createGlobalCallback", "createCallback", "addHaxeLibrary", "parentLua", "buildTarget",
    "customSubstate", "customSubstateName",
    "Function_Stop", "Function_Continue", "Function_StopLua", "Function_StopHScript", "Function_StopAll",
    "curStep", "curBeat", "curSection", "curDecStep", "curDecBeat", "songLength", "score", "misses",
    "hits", "combo", "rating", "startedCountdown", "cameraX", "cameraY", "botPlay", "boyfriendName",
    "dadName", "gfName", "mustHitSection", "altAnim", "gfSection", "curBpm", "crochet", "stepCrochet",
    "playbackRate", "FlxText", "FlxTextAlign", "FlxTextBorderStyle", "FlxAxes", "FlxSpriteGroup",
    "FlxObject", "FlxPoint", "FlxAngle", "BlendMode", "FlxBackdrop", "FlxTypedGroup",
    "FlxSound", "FlxKey", "FlxStringUtil", "FlxSort", "FlxRect", "FlxColor",
}


def auto_declare_globals(code: str) -> str:
    """NMV scripts assign implicit globals without declaring them; SScript
    requires identifiers to exist before assignment. Detect assignment-only
    identifiers and add ``var x = null;`` declarations."""
    # Hoist top-level var/final declarations so forward references and closures
    # see the same variable cell, and convert the declarations to assignments.
    lines = code.split("\n")
    new_lines = []
    hoisted = []
    hoisted_seen = set()
    for line in lines:
        m = re.match(r"^(?:var|final)\s+([A-Za-z_]\w*)(?:\s*:\s*[^=;\n]+)?\s*(.*)$", line)
        if m and not re.search(r",\s*[A-Za-z_]\w*\s*=", m.group(2)):
            name = m.group(1)
            rest = m.group(2).strip()
            if rest.startswith("="):
                if name not in hoisted_seen:
                    hoisted_seen.add(name)
                    hoisted.append(name)
                new_lines.append(name + " = " + rest[1:].lstrip())
                continue
            if rest == "" or rest == ";":
                if name not in hoisted_seen:
                    hoisted_seen.add(name)
                    hoisted.append(name)
                new_lines.append("")
                continue
        new_lines.append(line)
    code = "\n".join(new_lines)
    declared = set(hoisted_seen)
    for m in re.finditer(r"\b(?:var|final)\s+([A-Za-z_]\w*)", code):
        declared.add(m.group(1))
    for m in re.finditer(r"\bfunction\s+[A-Za-z_]\w*\s*\(([^)]*)\)", code):
        for part in m.group(1).split(","):
            part = part.strip()
            if part.startswith("?"):
                part = part[1:]
            name = re.split(r"[:=\s]", part)[0] if part else ""
            if name and re.match(r"^[A-Za-z_]\w*$", name):
                declared.add(name)
    # arrow function params: (a, b) ->
    for m in re.finditer(r"\(([^()]*)\)\s*->", code):
        for part in m.group(1).split(","):
            name = re.split(r"[:=\s]", part.strip())[0]
            if name and re.match(r"^[A-Za-z_]\w*$", name):
                declared.add(name)
    # single-identifier arrow params: x ->
    for m in re.finditer(r"(?<![\w.])([A-Za-z_]\w*)\s*->", code):
        declared.add(m.group(1))

    assigned = []
    seen = set()
    for line in code.split("\n"):
        s = line.strip()
        if not s:
            continue
        m = re.match(r"^([A-Za-z_]\w*)\s*(?:=|\+=|-=|\*=|/=|%=|\+\+|--)", s)
        if not m:
            m = re.match(r"^(?:if|else\s+if)\s*\([^)]*\)\s*([A-Za-z_]\w*)\s*=", s)
        if not m:
            continue
        name = m.group(1)
        if name in ("var", "final", "function", "return", "case", "default", "if", "for", "while", "switch", "try", "catch", "else"):
            continue
        if name in declared or name in PRESET_NAMES or name.startswith("__ds"):
            continue
        if name not in seen:
            seen.add(name)
            assigned.append(name)
    if not assigned and not hoisted:
        return code
    all_decls = list(hoisted) + [n for n in assigned if n not in hoisted_seen]
    decls = "\n".join(f"var {n} = null;" for n in all_decls) + "\n"
    return decls + code


def _wrap_function_body(code: str, funcname: str) -> str:
    """Wrap the body of top-level function ``funcname`` in try/catch so an
    exception during script initialisation (Psych destroys the whole script
    when onCreate throws) does not kill the rest of the script."""
    m = re.search(r"\bfunction\s+" + re.escape(funcname) + r"\s*\(", code)
    if not m:
        return code
    # find matching ')' of parameters then first '{'
    i = m.end() - 1
    n = len(code)
    depth = 0
    while i < n:
        ch = code[i]
        if ch == "(":
            depth += 1
        elif ch == ")":
            depth -= 1
            if depth == 0:
                i += 1
                break
        i += 1
    while i < n and code[i] != "{":
        i += 1
    if i >= n:
        return code
    open_idx = i
    depth = 1
    i += 1
    while i < n and depth > 0:
        ch = code[i]
        if ch in ('"', "'"):
            q = ch
            i += 1
            while i < n:
                if code[i] == "\\":
                    i += 2
                    continue
                if code[i] == q:
                    break
                i += 1
        elif ch == "{":
            depth += 1
        elif ch == "}":
            depth -= 1
            if depth == 0:
                break
        i += 1
    if i >= n:
        return code
    close_idx = i
    body = code[open_idx + 1 : close_idx]
    wrapped = (
        "try {"
        + body
        + '} catch(__dsErr:Dynamic) { trace("__ds ' + funcname + ' error @" + __dsMark + ": " + __dsErr); __dsLogErr("' + funcname + '", __dsErr); }'
    )
    return code[: open_idx + 1] + wrapped + code[close_idx:]


ZINDEX_ASSIGN = re.compile(r"((?:[A-Za-z_][\w\.]*\.zIndex\s*=\s*)+)([^;\n]+);")
ZINDEX_COMPOUND = re.compile(r"([A-Za-z_][\w\.]*)\.zIndex\s*(\+\+|--);")
ZINDEX_OPASSIGN = re.compile(r"([A-Za-z_][\w\.]*)\.zIndex\s*([+\-*/%])=\s*([^;\n]+);")


def _rewrite_zindex(segs: List[Tuple[bool, str]]) -> List[Tuple[bool, str]]:
    def repl(m: re.Match) -> str:
        prefix = m.group(1)
        value = m.group(2).strip()
        names = re.findall(r"([A-Za-z_][\w\.]*)\.zIndex\s*=", prefix)
        if not names:
            return m.group(0)
        return "; ".join(f"__dsSetZ({n}, {value})" for n in names) + ";"

    def repl_compound(m: re.Match) -> str:
        return f"__dsSetZ({m.group(1)}, __dsZ({m.group(1)}) {'+' if m.group(2) == '++' else '-'} 1);"

    def repl_opassign(m: re.Match) -> str:
        return f"__dsSetZ({m.group(1)}, __dsZ({m.group(1)}) {m.group(2)} ({m.group(3).strip()}));"

    out: List[Tuple[bool, str]] = []
    for is_str, text in segs:
        if is_str:
            out.append((True, text))
        else:
            text = ZINDEX_COMPOUND.sub(repl_compound, text)
            text = ZINDEX_OPASSIGN.sub(repl_opassign, text)
            text = ZINDEX_ASSIGN.sub(repl, text)
            out.append((False, text))
    return out


def convert(source: str, *, mode: str = "play") -> Script:
    """Convert NMV HScript source into Psych HScript.

    mode: 'play' (default), 'stage', 'character' - kept for future tweaks.
    """
    notes: List[str] = []
    src = source.replace("\r\n", "\n").replace("\r", "\n")
    # rewrite method calls whose receiver can be an arbitrary expression
    src = re.sub(r"(?m)^([ \t]*)(?:(?:public|private|static|inline|override)\s+)+", r"\1", src)
    src = _convert_string_interpolation(src)
    src = re.sub(r"\bClientPrefs\.load\(\)", "ClientPrefs.loadPrefs()", src)
    animate_vars = set(re.findall(r"([A-Za-z_]\w*)\s*\.loadAtlas\s*\(", src))
    if mode == "character":
        src = re.sub(r"\bgame\.add\(", "__dsAddBehind(", src)
    src = _rewrite_method_calls(src, "setFrames", "__dsSetFrames")
    src = _rewrite_method_calls(src, "loadAtlas", "__dsLoadAtlas")
    src = _rewrite_method_calls(src, "loadFromSheet", "__dsLoadFromSheet")
    src = _rewrite_method_calls(src, "addAnimByPrefix", "__dsAddAnimPrefix")
    src = _rewrite_method_calls(src, "addAnimByIndices", "__dsAddAnimByIndices")
    src = _rewrite_method_calls(src, "pauseAnim", "__dsPauseAnim")
    src = _rewrite_method_calls(src, "resumeAnim", "__dsResumeAnim")
    src = _rewrite_method_calls(src, "playAnimForDuration", "__dsPlayAnimForDuration")
    src = _rewrite_method_calls(src, "playAnim", "__dsPlayAnim")
    src = _rewrite_method_calls(src, "dance", "__dsDance")
    src = _rewrite_method_calls(src, "addOffset", "__dsAddOffset")
    src = _rewrite_method_calls(src, "setFormat", "__dsSetFormat")
    src = _rewrite_method_calls(src, "setScale", "__dsSetScale")
    src = _rewrite_method_calls(src, "onFormat", "__dsVideoOnFormat")
    src = _rewrite_method_calls(src, "onEnd", "__dsVideoOnEnd")
    src = _rewrite_method_calls(src, "delayAndStart", "__dsVideoPlay")
    # Bopper sprites that load a FlxAnimate atlas become FlxAnimate objects
    src = re.sub(r"(__dsLoadAtlas\(\s*)new\s+Bopper\s*\(", r"\1__dsNewBopper(", src)
    for _av in sorted(animate_vars, key=len, reverse=True):
        src = re.sub(
            rf"((?:(?:var|final)\s+)?(?<![\w.]){re.escape(_av)}\s*=\s*)new\s+Bopper\s*\(",
            r"\1__dsNewBopper(",
            src,
        )
    src = src.replace("FlxG.sound.load(", "__DS_SNDLOAD_(")
    src = _rewrite_method_calls(src, "load", "__dsLoad")
    src = src.replace("__DS_SNDLOAD_(", "FlxG.sound.load(")
    segs = _segments(src)

    # Collect imports / usings
    code = _join(segs)
    imports: List[str] = []
    usings: List[str] = []

    def take_import(m: re.Match) -> str:
        raw = m.group(0).strip()
        if raw.startswith("using "):
            u = raw[len("using ") :].strip().rstrip(";")
            if u != "StringTools":
                usings.append("using " + u + ";")
        else:
            path = raw[len("import ") :].strip().rstrip(";")
            as_part = ""
            if " as " in path:
                path, as_name = path.split(" as ", 1)
                path = path.strip()
                as_name = as_name.strip()
                as_part = " as " + as_name
            if path in IMPORT_MAP:
                imports.append("import " + IMPORT_MAP[path] + as_part + ";")
            elif path.startswith(DROP_IMPORT_PREFIXES):
                pass
            else:
                imports.append("import " + path + as_part + ";")
        return ""

    code = re.sub(r"(?m)^[ \t]*(?:import|using)[ \t]+([^;\n]+);[ \t]*$", take_import, code)

    # Strip typedef blocks, then re-segment (keeps strings protected)
    code = _strip_typedefs_text(code)
    segs = _segments(code)

    # onLoad -> onCreate
    segs = _apply_rule(segs, r"\bfunction\s+onLoad\b", "function onCreate")
    segs = _rewrite_zindex(segs)

    for pattern, repl in RULES:
        segs = _apply_rule(segs, pattern, repl)

    # Bare assignment prefixes -> game.<field> for PlayState fields.
    # Apply only to code segments and avoid property accesses / declarations that are not PlayState fields.
    names_group = "|".join(FIELD_PREFIX_NAMES)
    segs = _apply_rule(
        segs,
        rf"(?<![\w.$])({names_group})\b(?!\s*:)",
        r"game.\1",
    )

    out = _join(segs)
    out = DROP_ASSIGN.sub(";", out)
    out = CROSS_BLEND.sub("__dsNoop();", out)
    out = auto_declare_globals(out)
    out = _wrap_function_body(out, "onCreate")
    for _cb in CALLBACKS_TO_WRAP:
        out = _wrap_function_body(out, _cb)

    # Compose final script
    header: List[str] = []
    header.append("// Converted from NightmareVision HScript for Psych Engine 0.7.3")
    all_imports: List[str] = []
    seen = set()
    for imp in imports:
        if imp not in seen:
            seen.add(imp)
            all_imports.append(imp)
    for imp in ALWAYS_IMPORTS:
        line = "import " + imp + ";"
        if line not in seen:
            seen.add(line)
            all_imports.append(line)
    if re.search(r"\bFlxBackdrop\b", out) and "import flixel.addons.effects.FlxBackdrop;" not in seen:
        all_imports.append("import flixel.addons.effects.FlxBackdrop;")
        seen.add("import flixel.addons.effects.FlxBackdrop;")
    if re.search(r"\bFlxTypedGroup\b", out) and "import flixel.group.FlxTypedGroup;" not in seen:
        all_imports.append("import flixel.group.FlxTypedGroup;")
        seen.add("import flixel.group.FlxTypedGroup;")
    header.extend(all_imports)
    header.append("using StringTools;")
    for u in usings:
        if u not in header:
            header.append(u)
    final = "\n".join(header) + "\n" + PRELUDE + "\n" + out + "\n"

    res = Script(final)
    res.notes = notes
    return res


def scan_leftovers(text: str) -> List[str]:
    """Return human readable leftover suspicious tokens/line numbers."""
    found: List[str] = []
    for pat in LEFT_OVER_PATTERNS:
        rx = re.compile(pat)
        for m in rx.finditer(text):
            line = text.count("\n", 0, m.start()) + 1
            snippet = text[m.start() : m.start() + 60].split("\n")[0]
            found.append(f"line {line}: {snippet}")
            if len(found) > 40:
                return found
    # Unconverted interpolation or typedef
    for m in re.finditer(r"\$\{", text):
        line = text.count("\n", 0, m.start()) + 1
        found.append(f"line {line}: string interpolation left")
    if re.search(r"\btypedef\b", text):
        found.append("typedef left")
    return found
