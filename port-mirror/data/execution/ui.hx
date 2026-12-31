// Converted from NightmareVision HScript for Psych Engine 0.7.3
import flixel.text.FlxText;
import backend.Difficulty;
import flixel.math.FlxMath;
import flixel.text.FlxTextAlign;
import flixel.text.FlxTextBorderStyle;
import flixel.util.FlxAxes;
import flixel.group.FlxSpriteGroup;
import flixel.system.FlxSound;
import flixel.FlxObject;
import flixel.math.FlxPoint;
import flixel.math.FlxAngle;
import openfl.display.BlendMode;
using StringTools;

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

var kadeEngineWatermark = null;
var scoreText = null;
var originalX = null;
var diff = null;
var displacementx = null;
var displacementy = null;
var displacementcam = null;
var bro = null;
var totalElapsed = null;
var fucked_up = null;
var fucked_up_icons = null;
var illegal = null;
var cameraState = null;
var iconScale = null;
var cam_focussing_on = null;
var rating = null;
var songStartCallback = null;
var cameraSpeed = null;
var executionBG = null;
var executionCircle = null;
var executionTxt = null;
var illegaltext = null;
                                     

                            







diff = ['easy', 'normal', 'hard'];




totalElapsed = 0;
fucked_up = true;
fucked_up_icons = true;


cameraState = 0;

function onCreate() {try {
	fucked_up = true;
	fucked_up_icons = true;

	songStartCallback = () -> {
		new FlxTimer().start(1.2, (t:FlxTimer) -> {
			game.startCountdown();
			__dsField(1).playAnims = false;
			__dsModSetValue("transformX", -50);
		});
	}
} catch(__dsErr:Dynamic) { trace("__ds onCreate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreate", __dsErr); }}

function onCreatePost() {try {
	game.skipCountdown = true;

	cameraSpeed = 1;
	game.camZoomingDecay = 2;

;
;

	var poop = [game.scoreTxt];
	if (ClientPrefs.data.timeBarType != 'Disabled') {
		poop.push(game.timeTxt);
		poop.push(game.timeBar);
	}
	for (m in poop)
		m.visible = false;

	game.healthBar.setColors(FlxColor.fromRGB(255, 0, 0), FlxColor.fromRGB(101, 255, 49));
	game.healthBar.y = FlxG.height * (!ClientPrefs.data.downScroll ? 0.9 : 0.1);
	game.iconP1.y = game.healthBar.y - 75;
	game.iconP2.y = game.healthBar.y - 75;

	kadeEngineWatermark = __dsNewText(4, game.healthBar.y
		+ 50, 0,
		PlayState.SONG.song.toLowerCase()
		+ " - "
		+ __dsCapitalize(Difficulty.getString())
		+ " | KE 1.5.4", 16);
	__dsSetFormat(kadeEngineWatermark, Paths.font("vcr.ttf"), 16, FlxColor.WHITE, __dsEnumVal("flixel.text.FlxTextAlign", "RIGHT", 0), __dsEnumVal("flixel.text.FlxTextBorderStyle", "OUTLINE", 0), FlxColor.BLACK);
	kadeEngineWatermark.cameras = [game.camHUD];
	kadeEngineWatermark.scrollFactor.set();
	__dsAddBehind(kadeEngineWatermark);

	if (ClientPrefs.data.downScroll)
		kadeEngineWatermark.y = FlxG.height * 0.9 + 45;

	scoreText = __dsNewText(FlxG.width / 2 - 235, game.healthBar.y + 50, 0, "", 20);
	__dsCenterX(scoreText);
	originalX = scoreText.x;
	scoreText.scrollFactor.set();
	__dsSetFormat(scoreText, Paths.font("vcr.ttf"), 16, FlxColor.WHITE, __dsEnumVal("flixel.text.FlxTextAlign", "CENTER", 0), __dsEnumVal("flixel.text.FlxTextBorderStyle", "OUTLINE", 0), FlxColor.BLACK);
	scoreText.cameras = [game.camHUD];
	__dsAddBehind(scoreText);

	for (m in [game.boyfriendGroup, game.dadGroup]) {
		for (f in m.members)
			f.camDisplacement = 0;
	}

	                      
	                                       

	game.boyfriendGroup.addToList('mobian_bf', 0);
	game.dadGroup.addToList('LordX', 1);
	game.gfGroup.addToList('mobian_gf', 2);

	if (ClientPrefs.data.lowQuality)
		return;

	executionBG = new FlxSprite().makeGraphic(1280, 720, FlxColor.BLACK);
	executionBG.cameras = [game.camOther];
	__dsAddBehind(executionBG);

	executionCircle = new FlxSprite(1280, 0).loadGraphic(Paths.image('UI/game/exe/CircleExecution'));
	executionCircle.cameras = [game.camOther];
	__dsAddBehind(executionCircle);

	executionTxt = new FlxSprite(-1280, 0).loadGraphic(Paths.image('UI/game/exe/TextExectution'));
	executionTxt.cameras = [game.camOther];
	__dsAddBehind(executionTxt);

	__dsModFuncOnce(0, (s, s2) -> {
		__dsTween(executionCircle, {x: 0}, 1);
		__dsTween(executionTxt, {x: 0}, 1);
	});

	__dsModFuncOnce(16, (s, s2) -> {
		for (item in [executionBG, executionCircle, executionTxt])
			__dsTween(item, {alpha: 0}, 1.25);
	});

	for (field in __dsPlayFields().members) {
		for(i in field.members)
			i.sustainReduce = false;
		
		for (i in 0...4)
			field._skin.susEndOffsets[i].y -= 40;
	}
	
	illegal = new FlxSprite(0, 0).makeGraphic(4980, 4020, FlxColor.BLUE);
	illegal.alpha = 0.001;
	__dsSetZ(illegal, 998);
	illegal.blend = 9;
	illegal.cameras = [game.camHUD];
	                           
	__dsAddBehind(illegal);

	if (ClientPrefs.data.lowQuality)
		return;

	illegaltext = new FlxSprite(700, 600);
	illegaltext.loadGraphic(Paths.image("backgrounds/exe/execution/illegalinstruction"));
	illegaltext.setGraphicSize(Std.int(illegaltext.width * 1.5));
	illegaltext.cameras = [game.camOther];
	__dsSetZ(illegaltext, 999);
	illegaltext.antialiasing = false;
	illegaltext.alpha = 0.001;
	illegaltext.blend = 0;
	                               
	__dsAddBehind(illegaltext);

	__dsRefreshZ();
} catch(__dsErr:Dynamic) { trace("__ds onCreatePost error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreatePost", __dsErr); }}

function onDestroy() {try {
	ClientPrefs.loadPrefs();
} catch(__dsErr:Dynamic) { trace("__ds onDestroy error @" + __dsMark + ": " + __dsErr); __dsLogErr("onDestroy", __dsErr); }}

function opponentNoteHit(note)
{try {
	if(note.isSustainNote) note.alpha = 0;
} catch(__dsErr:Dynamic) { trace("__ds opponentNoteHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("opponentNoteHit", __dsErr); }}

function onSpawnNotePost(note) {
	if (!fucked_up)
		return;
	
	note.alpha = 1;
}

function onEvent(eventName, value1, value2) {try {
	switch (eventName) {
		case 'Execution Events':
			switch (value1.toLowerCase()) {
				case 'aura':
					cameraState = 2;
					bro = 4;
					game.defaultCamZoom = 0.55;

				case 'aura loss':
					cameraState = 0;
					bro = 0;

				case 'bg':
					__dsModSetValue("transformX", 0);
					__dsField(1).playAnims = true;

					for (m in [game.timeBar, game.timeTxt, game.scoreTxt])
						m.visible = true;

					game.health = 1;
					game.healthBar.setColors(__dsHealthColour(game.dad), __dsHealthColour(game.boyfriend));
					game.healthBar.y = FlxG.height * (!ClientPrefs.data.downScroll ? 0.89 : 0.11);
					game.iconP1.y = game.healthBar.y - 75;
					game.iconP2.y = game.healthBar.y - 75;

					cameraSpeed = 1.2;
					game.camZoomingDecay = 1.2;

;
;

					kadeEngineWatermark.visible = false;
					scoreText.visible = false;

					for (field in __dsPlayFields().members) for(i in field.members) i.sustainReduce = true;

				              

				case 'lord x transforms':
					bro = 5;
					cameraState = 2;
					game.defaultCamZoom = 0.66;
					game.camZoomingMult = 0;
					cameraSpeed = 1.4;

				case 'error':
					for (i in [game.dad, game.gf, game.boyfriend]) {
						i.skipDance = true;
						__dsPauseAnim(i);
					}
					                                

					if (!ClientPrefs.data.lowQuality)
					{
						illegaltext.alpha = 1;						
						illegal.alpha = 1;
					}


				case 'real intro':
					fucked_up_icons = false;
					bro = 2;
					cameraState = 2;

					if (!ClientPrefs.data.lowQuality) {
						illegaltext.visible = false;
						illegal.color = FlxColor.BLACK;
					}

				case 'real intro fade':
					game.camZooming = true;
					game.defaultCamZoom = 2.4;
					__dsTween(game, {defaultCamZoom: 0.6}, 12.5, {ease: FlxEase.quadOut});

					if(!ClientPrefs.data.lowQuality)
					{
						__dsColor(illegal, 8, illegal.color, FlxColor.BLUE);
						__dsTween(illegal, {alpha: 0}, 16, {ease: FlxEase.quintInOut});
					}

				case 'real start':
					__dsCancelTween(game);
					bro = 1;
					cameraState = 1;
					game.camZoomingMult = 1;

				case 'epic thing':
					cameraState = 2;
					game.defaultCamZoom = 0.6;
					__dsTween(game, {defaultCamZoom: 0.57}, 5, {ease: FlxEase.quadInOut});
					bro = 3;

				case 'end':
					game.camHUD.fade(FlxColor.BLACK, 5);
			}
	}
} catch(__dsErr:Dynamic) { trace("__ds onEvent error @" + __dsMark + ": " + __dsErr); __dsLogErr("onEvent", __dsErr); }}

iconScale = 1;

function onUpdate(elapsed) {try {
	if (!fucked_up) {
		return;
	}

	if (scoreText != null) {
		scoreText.text = calcR(game.songScore, game.songMisses);

		var lengthInPx = scoreText.textField.length * scoreText.frameHeight;                                              

		scoreText.x = (originalX - (lengthInPx / 2)) + 335;
	}

	totalElapsed += elapsed * -1;

	var displacementx = ((2.5 * Math.sin(totalElapsed * 0.45)) + (FlxG.random.float(-5, 5) * 0.07)) * (elapsed * 60);
	var displacementy = ((2.5 * Math.sin(totalElapsed * 0.25)) + (FlxG.random.float(-5, 5) * 0.07)) * (elapsed * 60);
	var displacementcam = (0.4 * Math.sin(totalElapsed * 0.55)) * (elapsed * 60);

	switch (bro) {
		case 0:
			                       
			game.isCameraOnForcedPos = false;

		case 1:
			            
			game.camGame.scroll.x = game.camGame.scroll.x + displacementx;
			game.camGame.scroll.y = game.camGame.scroll.y - displacementy;
			game.camGame.angle = displacementcam;
			game.isCameraOnForcedPos = false;

		case 2:
			                  
			game.isCameraOnForcedPos = true;
			game.camFollow.x = 830;
			game.camFollow.y = 475;

		case 3:
			                   
			game.camGame.scroll.x = game.camGame.scroll.x + displacementx * 0.1;
			game.camGame.scroll.y = game.camGame.scroll.y - displacementy * 0.1;
			game.camGame.angle = displacementcam;
			game.isCameraOnForcedPos = true;
			game.camFollow.x = 830;
			game.camFollow.y = 475;

		case 4:
			       
			game.isCameraOnForcedPos = true;
			game.camFollow.x = 626;
			game.camFollow.y = 375;

		case 5:
			        
			game.isCameraOnForcedPos = true;
			game.camFollow.x = 326;
			game.camFollow.y = 375;
	}
} catch(__dsErr:Dynamic) { trace("__ds onUpdate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onUpdate", __dsErr); }}

function onUpdatePost(elapsed)
{try {
	if (!fucked_up) {
		return;
	}

	if (fucked_up_icons) {
		for (icon in [game.iconP1, game.iconP2]) {
			icon.setGraphicSize(Std.int(FlxMath.lerp(150, icon.width, 0.50)));
			                      
			icon.origin.y = 0;
		}
	}
} catch(__dsErr:Dynamic) { trace("__ds onUpdatePost error @" + __dsMark + ": " + __dsErr); __dsLogErr("onUpdatePost", __dsErr); }}

cam_focussing_on = '';

function onMoveCamera(focus) {
	switch (cameraState) {
		case 0:
			game.defaultCamZoom = focus == 'dad' ? 0.6 : 0.75;
		case 1:
			game.defaultCamZoom = focus == 'dad' ? 0.58 : 0.65;
		default:
	}
}

function onBeatHit() {try {
	if (!fucked_up)
		return;

	for (icon in [game.iconP1, game.iconP2]) {
		icon.setGraphicSize(Std.int(icon.width + 30));
		icon.updateHitbox();
	}
} catch(__dsErr:Dynamic) { trace("__ds onBeatHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("onBeatHit", __dsErr); }}

function weirdLetterRating(misses, bads, shits, goods) {
	var ranking:String = '';

	                                                                                          
	                   

	if (misses == 0 && bads == 0 && shits == 0 && goods == 0)                               
		ranking = "(MFC)";
	else if (misses == 0 && bads == 0 && shits == 0 && goods >= 1)                                               
		ranking = "(GFC)";
	else if (misses == 0)              
		ranking = "(FC)";
	else if (misses < 10)                             
		ranking = "(SDCB)";
	else
		ranking = "(Clear)";

	ranking += ' ';

	if (game.songScore == 0)
		ranking = '';

	return ranking;
}

function otherLetterRating(acc) {
	                                                                                                                                                           
	                   
	var rating = 'N/A';

	if (acc >= 99.9935)
		rating = 'AAAAA'
	else if (acc >= 99.97)
		rating = 'AAAA';
	else if (acc >= 99.7)
		rating = 'AAA';
	else if (acc >= 93)
		rating = 'AA';
	else if (acc >= 85)
		rating = 'A';
	else if (acc >= 70)
		rating = 'B';
	else if (acc >= 60)
		rating = 'C';
	else if (acc < 60 && acc > 0)
		rating = 'D';
	else if (acc == 0)
		rating = 'N/A';

	return rating;
}

rating = 'N/A';

function calcR(score, misses) {
	var acc = MathUtil.floorDecimal(game.ratingPercent * 100, 2);
	var rating = otherLetterRating(acc);

	return "Score:" + score + " | Combo Breaks:" + misses + " | Accuracy:" + acc + " %" + " | " + weirdLetterRating(game.songMisses, bads, shits, goods) + rating;
}

