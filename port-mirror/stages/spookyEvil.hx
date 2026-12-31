// Converted from NightmareVision HScript for Psych Engine 0.7.3
import backend.Conductor;
import openfl.filters.ShaderFilter;
import flixel.util.FlxStringUtil;
import flixel.text.FlxText;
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

var skipIntro = null;
var black = null;
var grayscale = null;
var wave = null;
var high_effectiveness = null;
var geeked = null;
var highamnt = null;
var high = null;
var bgCam = null;
var bambino = null;
var cutscene = null;
var cutscene2 = null;
var f = null;
var timer = null;
var gameovervoiceline = null;
var bgOld = null;
var bg = null;
var creatureFeature = null;
var monsterPos = null;
var warning = null;
var warningTxt = null;
var cameraSpeed = null;
var monsterAnims = null;
var bfAnim = null;
var thoughtBubble = null;
var defaultHudZoom = null;
var beatsPerZoom = null;












skipIntro = ClientPrefs.data.lowQuality;
                        

grayscale = __dsNewHSL();
grayscale.saturation = -0.5;
wave = __dsNewWiggle();
wave.waveSpeed = 1.5;
if (!skipIntro) {
	wave.waveFrequency = 8;
	wave.waveAmplitude = 0.06125 * 1.25;
}
__dsNoop();
high_effectiveness = 0;
geeked = false;
highamnt = 0.425;
high = __dsNewShader('high');
bgCam = FlxCamera;




function makeStageSprite(x, y, name) {
	var sprite = new FlxSprite(x, y);
	__dsSetFrames(sprite, Paths.getSparrowAtlas('backgrounds/week2/week2evil'));
	sprite.animation.addByPrefix(name, name, 24, false);
	sprite.animation.play(name);

	return sprite;
}

function onCreate() {try {
	if (!ClientPrefs.data.lowQuality) {
		bgCam = new FlxCamera(0, 0, 1280, 720, 1);
		if (ClientPrefs.data.shaders && ClientPrefs.data.flashing) {
			bgCam.filters = [
				new ShaderFilter(wave.shader),
				new ShaderFilter(grayscale.shader),
				new ShaderFilter(high)
			];
		}
		__dsCamInsert(bgCam, FlxG.cameras.list.indexOf(game.camGame), false);
		followingCams.push(bgCam);

		game.camGame.bgColor = 0x0;
	}

	bgOld = __dsSetFrames(new FlxSprite(-526, -318), Paths.getSparrowAtlas('backgrounds/week2/week2'));
	bgOld.animation.addByPrefix('week2', 'week_22', 24, true);
	bgOld.animation.play('week2');
	bgOld.scale.set(1.2, 1.2);
	__dsAddBehind(bgOld);

	bg = makeStageSprite(-514, -313, 'week_2monster');
	bg.animation.addByPrefix('evil', 'week_2darkmonster', 24, false);
	bg.scale.set(1.2, 1.2);
	bg.antialiasing = true;
	__dsAddBehind(bg);

	if (!skipIntro) {
		bgOld.camera = bgCam;
		bg.camera = bgCam;

		creatureFeature = __dsNewGroup();
		__dsSetZ(creatureFeature, 999);
		__dsAddBehind(creatureFeature);

		monsterPos = [
			[-550, 265],
			[-625, 200],
			[20, 700],
			[625, 750],
			[1300, 900],
			[1350, 450],
			[1500, -100]
		];
		for (i in 1...8) {
			var monster = makeStageSprite(0, 0, 'Week2Friends');
			monster.animation.addByPrefix('idle', 'Monster' + i + '0', 24, true);
			monster.animation.addByPrefix('cheer', 'Monster' + i + 'Cheer', 24, false);
			monster.animation.play('idle');
			monster.scrollFactor.set(1.5, 1.2);
			monster.alpha = 0;
			monster.setPosition(monsterPos[i - 1][0], monsterPos[i - 1][1]);
			creatureFeature.add(monster);
		}

		black = new FlxSprite().makeGraphic(1280, 720, FlxColor.BLACK);
		black.camera = game.camHUD;
		black.scrollFactor.set();
		__dsAddBehind(black);
	}
} catch(__dsErr:Dynamic) { trace("__ds onCreate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreate", __dsErr); }}

function onCreatePost() {try {
	__dsInitScript('data/scripts/achievements/Modcharts');
	__dsInitScript('data/scripts/achievements/Week_2');

	warning = new FlxSprite().loadGraphic(Paths.image('cutscenes/monster/warn'));
	warning.camera = game.camOther;
	warning.scale.set(0.65, 0.65);
	warning.updateHitbox();
	__dsCenterY(warning);
	warning.x = FlxG.width - warning.width - 20;
	warning.alpha = 0;
	__dsAddBehind(warning);

	warningTxt = __dsNewText();
	__dsSetFormat(warningTxt, Paths.font('Pixim.otf'), 60, FlxColor.WHITE, __dsEnumVal("flixel.text.FlxTextAlign", "CENTER", 0), __dsEnumVal("flixel.text.FlxTextBorderStyle", "OUTLINE", 0), FlxColor.BLACK);
	warningTxt.text = '0:00';
	warningTxt.camera = game.camOther;
	__dsCenterY(warningTxt);
	warningTxt.x = warning.x + (warning.width - warningTxt.width) / 2;
	warningTxt.alpha = 0;
	__dsAddBehind(warningTxt);

	bambino = new Character(550, -550, 'monsterlemon');
	bambino.y -= bambino.height;
	__dsAddBehind(bambino);

	__dsField(2).autoPlayed = true;
	__dsField(2).playerControls = false;
	__dsField(2).owner = bambino;
	__dsField(2).singers = [bambino];

	__dsModFuncOnce(1366, (s, s2) -> {
		cameraSpeed = 1;
		game.defaultCamZoom = 0.675;

		bambino.y = -550;
		bambino.skipDance = true;
		__dsPlayAnim(bambino, 'intro', true);
		__dsWait(1, () -> {
			bambino.skipDance = false;
		});
	});

	__dsModFuncOnce(1638, (s, s2) -> {
		bambino.skipDance = true;
		__dsPlayAnim(bambino, 'intro', true, true);

		__dsWait(1.425, () -> {
			bambino.visible = false;
		});
	});

	__dsModFuncOnce(1820, () -> {
		__dsTween(warning, {alpha: 1}, 2);
		__dsTween(warningTxt, {alpha: 1}, 2);

		if (!ClientPrefs.data.opponentStrums)
			__dsTween(__dsField(1), {baseAlpha: 1}, 4);
	});
	__dsModFuncOnce(1888, () -> {
		__dsTween(warning, {alpha: 0}, 2);
		__dsTween(warningTxt, {alpha: 0}, 2);
	});

	__dsModFuncOnce(1870, () -> {
		__dsField(1).noteSplashes = true;
		__dsField(1).playerControls = true;
		__dsField(1).autoPlayed = cpuControlled;
		                            
	});

	__dsModFuncOnce(2080, () -> {
		__dsField(1).playerControls = false;
		__dsField(1).autoPlayed = true;
		__dsField(1).noteSplashes = false;

		if (!ClientPrefs.data.opponentStrums)
			__dsTween(__dsField(1), {baseAlpha: 0}, 4);

		                            
	});

	__dsModSetValue("alpha", 1, 2);
	__dsModSetValue("transformY", ClientPrefs.data.downScroll ? 300 : -300, 2);
	__dsModEase(1366, 1374, "alpha", 0, 'linear', 2);
	__dsModEase(1366, 1374, "transformY", ClientPrefs.data.downScroll ? 50 : -50, 'bounceOut');

	__dsModEase(1366, 1374, "transformZ", -0.125, 'bounceOut');
	__dsModEase(1366, 1374, "transformX", 145, 'bounceOut', 0);
	__dsModEase(1366, 1374, "transformX", -145, 'bounceOut', 1);
	__dsModEase(1366, 1374, "transformY", ClientPrefs.data.downScroll ? 50 : -50, 'bounceOut');

	__dsModEase(1606, 1622, "alpha", 1, 'linear', 2);
	__dsModEase(1606, 1622, "transformX", 0, 'quartInOut');
	__dsModEase(1606, 1622, "transformY", 0, 'quartInOut');
	__dsModEase(1606, 1622, "transformZ", 0, 'quartInOut');

	__dsModEase(1648, 1712, "alpha", 1, 'linear', 0);
	__dsModEase(1872, 1888, "opponentSwap", 0.5, 'backIn');
	__dsModEase(1872, 1888, "alpha", 0.2, 'backIn', 1);

	__dsModEase(2080, 2140, "alpha", 1, 'linear', 1);

	__dsModSet(2368, "alpha", 0, 0);
	__dsModSet(2368, "alpha", 0, 1);
	__dsModSet(2368, "opponentSwap", 0);

	__dsModEase(2416, 2432, "opponentSwap", 0.5, 'quartInOut');
	__dsModEase(2416, 2432, "alpha", 1, 'quartInOut', 1);

	if (!skipIntro) {
		bambino.camera = bgCam;

		monsterAnims = new Character(-62, 198, 'monster-anims');
		monsterAnims.visible = false;
		__dsWatchAnim(monsterAnims, false, (name) -> {
			monsterAnims.visible = false;
			game.dad.visible = true;

			__dsWait(0.5, monsterAnims.kill);
		});
		__dsAddBehind(monsterAnims);
		game.gfGroup.camera = bgCam;

		bfAnim = __dsSetFrames(new FlxSprite(game.boyfriendGroup.x + 55, game.boyfriendGroup.y + game.boyfriend.y - 150), Paths.getSparrowAtlas('cutscenes/monster/BFAnims'));
		bfAnim.animation.addByPrefix('taunt', 'BFCooCoo', 24, true);
		bfAnim.animation.addByPrefix('laugh', 'BFLaugh', 24, true);
		bfAnim.animation.addByPrefix('blah', 'BFBlah', 24, true);
		bfAnim.animation.play('taunt');
		bfAnim.visible = false;
		__dsAddBehind(bfAnim);

		thoughtBubble = __dsSetFrames(new FlxSprite(500, 150), Paths.getSparrowAtlas('cutscenes/monster/bubble'));
		thoughtBubble.animation.addByPrefix('bubble', 'bub', 24, false);
		thoughtBubble.animation.addByPrefix('pop', 'pop', 24, false);
		thoughtBubble.animation.play('bubble');
		thoughtBubble.visible = false;
		__dsAddBehind(thoughtBubble);

		cutscene = __dsNewVideoSprite();
		__dsVideoOnFormat(cutscene, () -> {
			cutscene.camera = game.camOther;
			cutscene.setGraphicSize(1290);
			cutscene.updateHitbox();
		});
		__dsLoad(cutscene, Paths.video('Chester'), [2]);
		__dsVideoOnEnd(cutscene, () -> {
			game.camHUD.flash(FlxColor.RED, 2);
		});
		__dsAddBehind(cutscene);

		cutscene2 = __dsNewVideoSprite();
		__dsVideoOnFormat(cutscene2, () -> {
			cutscene2.camera = game.camOther;
			cutscene2.setGraphicSize(1290);
			cutscene2.updateHitbox();
		});
		__dsLoad(cutscene2, Paths.video('ChesterEnd'), [2]);
		__dsAddBehind(cutscene2);

		game.skipCountdown = true;
		game.camHUD.zoom = 1.8;
		defaultHudZoom = 1.8;

		if (ClientPrefs.data.shaders && ClientPrefs.data.flashing)
			game.camGame.filters = [new ShaderFilter(grayscale.shader), new ShaderFilter(wave.shader)];

		game.dad.visible = false;
		__dsFieldSet(game.gf, 'danceEveryNumBeats', 4);
		__dsFieldSet(game.boyfriend, 'danceEveryNumBeats', 4);

		game.isCameraOnForcedPos = true;
		game.camFollow.x = (800);
		game.camFollow.y = (450);
		var time = 20;
		__dsTween(FlxG.camera, {zoom: 1.3}, time);
		__dsTween(game.camFollow, {x: 0, y: 500}, time * 0.5, {startDelay: time * 0.5});

		__dsModFuncOnce(240 - 16, (s, s2) -> {
			monsterAnims.visible = true;
			__dsPlayAnim(monsterAnims, 'intro');
		});
		__dsModFuncOnce(256, (s, s2) -> {
			game.camZooming = true;
			game.defaultCamZoom = 1.105;
		});
		__dsModFuncOnce(288, (s, s2) -> {
			__dsTween(game.camFollow, {x: 200}, 5);
			__dsTween(FlxG.camera, {zoom: 1}, 5);
			__dsFieldSet(game.boyfriend, 'danceEveryNumBeats', 4);
		});
		__dsModFuncOnce(368, (s, s2) -> {
			FlxG.camera.zoom = 1.3;
			game.defaultCamZoom = 1.3;
			__dsSnapCam(1250, 575);
			__dsPlayAnim(game.boyfriend, 'singUP');
		});
		__dsModFuncOnce(372, (s, s2) -> {
			__dsSnapCam(200, 450);
		});
		__dsModFuncOnce(384, (s, s2) -> {
			game.camZooming = true;
			game.isCameraOnForcedPos = false;
			cameraSpeed = 0.5;
			__dsTween(PlayState.instance, {defaultHudZoom: 1}, 2);
		});
		__dsModFuncOnce(415, (s, s2) -> {
			cameraSpeed = 1;
			game.defaultCamZoom = 0.75;
			__dsFieldSet(game.gf, 'danceEveryNumBeats', 2);
			__dsFieldSet(game.boyfriend, 'danceEveryNumBeats', 2);
		});

		__dsModFuncOnce(1072, () -> {
			game.camGame.filters = [];

			var pos = ClientPrefs.data.downScroll ? -200 : 200;
			for (i in [game.healthBar, game.iconP1, game.iconP2])
				__dsTween(i, {y: i.y + pos}, 1, {ease: FlxEase.backIn});

			var pos = ClientPrefs.data.downScroll ? 200 : -200;
			for (i in [game.timeBar, game.timeTxt])
				__dsTween(i, {y: i.y + pos}, 1, {ease: FlxEase.backIn});

			wave.waveFrequency = 8;
			wave.waveSpeed = 4;
			__dsTween(wave, {waveAmplitude: 0.06125 * 1.25}, 1);
			__dsTween(grayscale, {saturation: -0.25, brightness: 0.5}, 1);

			game.isCameraOnForcedPos = true;
			game.camZooming = true;
			__dsTween(game.camFollow, {x: __dsCharCamPos(game.gf).x, y: __dsCharCamPos(game.gf).y + 90}, 1, {ease: FlxEase.quartInOut});
			__dsTween(PlayState.instance, {defaultCamZoom: 0.5}, 1, {ease: FlxEase.backIn});
		});

		__dsModFuncOnce(1087, () -> {
			geeked = true;
			highamnt = 0.25;
			game.camZoomingMult = 1.625;

			__dsCancelTween(PlayState.instance, ["defaultCamZoom"]);
			__dsTween(PlayState.instance, {defaultCamZoom: 0.625}, 0.25, {ease: FlxEase.circOut});
		});

		__dsModFuncOnce(1344, () -> {
			__dsTween(wave, {waveAmplitude: 0}, 1);
			__dsTween(grayscale, {saturation: 0, brightness: 0}, 1);
			game.isCameraOnForcedPos = false;
			cameraSpeed = 0.5;
			game.camZoomingMult = 1;
			geeked = false;
		});

		__dsModFuncOnce(1638, (s, s2) -> {
			game.isCameraOnForcedPos = true;
			__dsTween(game.camFollow, {x: __dsCharCamPos(game.gf).x - 50, y: __dsCharCamPos(game.dad).y - 50}, 8.5, {ease: FlxEase.quadInOut});
			__dsTween(PlayState.instance, {defaultCamZoom: 0.6}, 8.5, {ease: FlxEase.quadInOut});

			for (i in creatureFeature.members)
				__dsTween(i, {alpha: 0.9}, 12);
		});

		__dsModFuncOnce(1872, (s, s2) -> {
			__dsTween(game.camFollow, {x: __dsCharCamPos(game.gf).x, y: __dsCharCamPos(game.gf).y}, 1.5, {ease: FlxEase.quartOut});
			__dsTween(PlayState.instance, {defaultCamZoom: 0.5}, 1.5, {ease: FlxEase.quadInOut});
		});
		if (ClientPrefs.data.flashing) {
			var rhymeSteps = [1888, 1920, 2016, 2048];
			var fuck = 1;
			for (i in rhymeSteps) {
				for (j in [i, i + 4]) {
					__dsModFuncOnce(j, (s, s2) -> {
						fuck *= -1;
						game.camGame.zoom += 0.025;
						for (h in [bgCam, game.camGame, game.camHUD]) {
							h.angle = 2 * fuck;
							__dsCancelTween(h);
							__dsTween(h, {angle: 0}, 0.75, {startDelay: 0.02, ease: FlxEase.quadOut});
						}

						for (i in creatureFeature.members) {
							i.animation.play('cheer', true);
							i.animation.finishCallback = () -> {
								i.animation.play('idle', true);
								i.animation.finishCallback = null;
							}
						}
					});
				}
			}
		}

		__dsModFuncOnce(2074, (s, s2) -> {
			game.isCameraOnForcedPos = false;
			game.defaultCamZoom = 0.7;
		});

		__dsModFuncOnce(2086, (s, s2) -> {
			game.dad.visible = false;
			monsterAnims.revive();
			monsterAnims.visible = true;
			__dsPlayAnim(monsterAnims, 'anim2');

			__dsTween(PlayState.instance, {defaultCamZoom: 1.125}, 5.25, {ease: FlxEase.quadInOut});
			for (i in creatureFeature.members)
				__dsTween(i, {alpha: 0}, 6);

			__dsWait(3, () -> {
				thoughtBubble.visible = true;
				thoughtBubble.animation.play('bubble', true);
			});

			__dsWait(5, () -> {
				game.boyfriend.visible = false;
			});
		});

		__dsModFuncOnce(2144, (s, s2) -> {
			game.camFollow.y += 100;
			__dsTween(game.camHUD, {alpha: 0}, 0.125);
			__dsCancelTween(PlayState.instance, ['defaultCamZoom']);
			game.defaultCamZoom = 0.9;

			thoughtBubble.animation.play('pop', true);
			__dsSnapCam(325, 450, true);

			__dsWait(0.5, () -> {
				thoughtBubble.visible = false;
				thoughtBubble.kill();
			});
		});

		__dsModFuncOnce(2170, (s, s2) -> {
			__dsSnapCam(1250, 635, true);
			game.boyfriend.visible = true;
			__dsPlayAnimForDuration(game.boyfriend, 'hey', 0.6, true);
		});

		__dsModFuncOnce(2176, (s, s2) -> {
			__dsSnapCam(325, 525);
		});

		__dsModFuncOnce(2218, (s, s2) -> {
			__dsSnapCam(1250, 635, true);
			game.camGame.zoom = 0.9;
			game.defaultCamZoom = 0.9;

			game.boyfriend.visible = false;
			bfAnim.visible = true;
			bfAnim.animation.play('blah', true);
		});

		__dsModFuncOnce(2232, (s, s2) -> {
			__dsSnapCam(325, 525);

			game.camGame.zoom = 0.7;
			game.defaultCamZoom = 0.7;
		});

		__dsModFuncOnce(2246, (s, s2) -> {
			__dsSnapCam(1250, 615, true);
			game.defaultCamZoom = 0.9;
			game.camGame.zoom = 0.9;
			game.camGame.zoom += 0.1;

			bfAnim.animation.play('laugh', true);
		});
		__dsModFuncOnce(2250, (s, s2) -> {
			game.camGame.zoom += 0.1;

			bfAnim.animation.play('laugh', true);
		});
		__dsModFuncOnce(2254, (s, s2) -> {
			__dsSnapCam(325, 525);

			game.camGame.zoom = 0.8;
			game.defaultCamZoom = 0.8;
		});

		__dsModFuncOnce(2286, (s, s2) -> {
			__dsSnapCam(1250, 615, true);

			bfAnim.animation.play('taunt', true);
		});

		__dsModFuncOnce(2296, (s, s2) -> {
			__dsSnapCam(325, 525);
			game.defaultCamZoom = 0.7;
			game.camGame.zoom = 0.7;
			game.boyfriend.visible = true;
			bfAnim.visible = false;
		});

		__dsModFuncOnce(2272, (s, s2) -> {
			__dsTween(PlayState.instance, {defaultCamZoom: 0.8}, 4, {ease: FlxEase.quadInOut});
		});

		__dsModFuncOnce(2316, (s, s2) -> {
			__dsCancelTween(PlayState.instance, ['defaultCamZoom']);
			FlxG.camera.shake(0.005, 0.125);
			bgCam.shake(0.005, 0.125);
			game.defaultCamZoom = 1;
		});

		__dsModFuncOnce(2336, (s, s2) -> {
			game.defaultCamZoom = 0.825;
			game.camFollow.x += 325;
			FlxG.camera.shake(0.005, 0.125);
			bgCam.shake(0.005, 0.125);

			black.camera = game.camOther;
			__dsTween(black, {alpha: 1}, 1, {startDelay: 0.2});
			__dsTween(PlayState.instance, {defaultCamZoom: 0.7}, 1.75, {ease: FlxEase.quadInOut, startDelay: 0.2});
		});

		__dsModFuncOnce(2364, (s, s2) -> {
			game.camGame.filters = [new ShaderFilter(high)];
			game.camGame.zoom = 1;
			game.defaultCamZoom = 1;
			__dsTween(game.camHUD, {alpha: 1}, 1);
			__dsVideoPlay(cutscene);

			monsterAnims.visible = false;
			game.dad.visible = true;

			__dsWait(0.5, monsterAnims.kill);

			changeCharacter('bf-monster-dark', 0);
			changeCharacter('monster-dark', 1);
			changeCharacter('gf-monster-dark', 2);
		});

		__dsModFuncOnce(2432, (s, s2) -> {
			game.isCameraOnForcedPos = false;
			game.defaultCamZoom = 0.625;
			game.camZoomingMult = 2.25;

			FlxG.camera.flash(FlxColor.WHITE, 1);
			black.alpha = 0;
			bg.animation.play('evil', true);

			__dsSnapCam(__dsCharCamPos(game.gf).x, __dsCharCamPos(game.gf).y, true);

			bambino.visible = false;
			for (i in creatureFeature.members)
				i.visible = true;

			game.dad.camera = game.camHUD;
			game.dad.setPosition(0, FlxG.height);

			game.boyfriend.camera = game.camHUD;
			game.boyfriend.setPosition(825, FlxG.height);

			__dsTween(game.dad, {y: 90}, 1, {ease: FlxEase.circOut});
			__dsTween(game.boyfriend, {y: 350}, 1, {startDelay: 1.625, ease: FlxEase.circOut});

			wave.waveFrequency = 8;
			wave.waveAmplitude = 0.06125 * 1.25;
			wave.waveSpeed = 2.5;
			geeked = true;
			highamnt = 0.425;
		});

		__dsModFuncOnce(2640, () -> {
			geeked = false;
			game.defaultCamZoom = 0.5;
			game.camGame.visible = false;
			bgCam.visible = false;
			bambino.visible = false;

			bg.animation.play('week_2monster', true);
			grayscale.saturation = 0;
			grayscale.brightness = 0;
			grayscale.hue = 0;

			wave.waveFrequency = 4;
			wave.waveAmplitude = 0.06125 * 1.25;
			wave.waveSpeed = 0.75;
			game.camZooming = false;

			beatsPerZoom = 99999;
			game.dad.visible = false;
			game.boyfriend.visible = false;
		});

		__dsModFuncOnce(2672, () -> {
			__dsTween(game.camHUD, {alpha: 0}, 1);
			game.gf.visible = false;
			__dsSnapCam(__dsCharCamPos(game.gf).x, __dsCharCamPos(game.dad).y, true);
			bgCam.visible = true;

			bgOld.alpha = 0;
			bg.alpha = 0;
			__dsTween(bg, {alpha: 1}, 15, {
				onComplete: () -> {
					bgOld.alpha = 1;
					__dsTween(bg, {alpha: 0}, 30);
				}
			});
		});

		__dsModFuncOnce(3120, () -> {
			bgCam.visible = false;
		});

		__dsModFuncOnce(3152, () -> {
			__dsVideoPlay(cutscene2);
		});

		__dsModSetValue("tipsySpeed", 3);
		__dsModEase(1072, 1088, "opponentSwap", 0.5, 'quartInOut');
		__dsModEase(1072, 1088, "alpha", 1, 'quartInOut', 1);

		if (true) {
			__dsModEase(1072, 1088, "tipsy", 0.25, 'quartInOut');

			__dsModFunc(1088 - 4, 1344 + 12, function(event, step) {
				var prog = 0;
				var inLen = 8;
				var outLen = 12;

				var localStep = step - (1088 - 4);
				var endStep = 1344 - 1088;
				if (localStep <= inLen) {
					prog = localStep / inLen;
				} else if (localStep >= endStep + outLen) {
					prog = 0;
				} else if (localStep >= endStep) {
					prog = 1 - ((localStep - endStep) / outLen);
				} else
					prog = 1;

				var s = FlxMath.fastSin(3.14 * (step / 4));
				var c = FlxMath.fastCos(3.14 * (step / 4));

				__dsModSetValue("transformX", c * 45 * prog);
				__dsModSetValue("transformY", -Math.abs(s * 45 * prog));
				__dsModSetValue("confusion", c * (45 / 4) * prog);
				__dsModSetValue("flip", s * (0.125) * prog);
				__dsModSetValue("stretch", c * (0.25) * prog);
				__dsModSetValue("squish", s * (0.25 * 0.75) * prog);
			});
		}

		__dsModEase(1344, 1360, "opponentSwap", 0, 'quartInOut');
		__dsModEase(1344, 1360, "alpha", 0, 'quartInOut', 1);
		__dsModEase(1344, 1360, "tipsy", 0, 'quartInOut');

		if (true) {
			__dsModEase(2416, 2432, "tipsy", 0.25, 'quartInOut');

			__dsModFunc(2432 - 4, 2640 + 12, function(event, step) {
				var prog = 0;
				var inLen = 8;
				var outLen = 12;

				var localStep = step - (2432 - 4);
				var endStep = 2640 - 2432;
				if (localStep <= inLen) {
					prog = localStep / inLen;
				} else if (localStep >= endStep + outLen) {
					prog = 0;
				} else if (localStep >= endStep) {
					prog = 1 - ((localStep - endStep) / outLen);
				} else
					prog = 1;

				var s = FlxMath.fastSin(3.14 * (step / 4));
				var c = FlxMath.fastCos(3.14 * (step / 4));

				__dsModSetValue("transformX", c * 45 * prog);
				__dsModSetValue("transformY", -Math.abs(s * 45 * prog));
				__dsModSetValue("confusion", c * (45 / 4) * prog);
				__dsModSetValue("flip", s * (0.125) * prog);
				__dsModSetValue("stretch", c * (0.25) * prog);
				__dsModSetValue("squish", s * (0.25 * 0.75) * prog);
			});
		}

		__dsNoop('bf-monster-dark', 0);
		__dsNoop('monster-dark', 1);
		__dsNoop('gf-monster-dark', 2);
	} else {
		game.defaultCamZoom = 0.75;
		game.camZooming = true;
		grayscale.saturation = 0;
	}
} catch(__dsErr:Dynamic) { trace("__ds onCreatePost error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreatePost", __dsErr); }}

function onSongStart() {try {
	if (!skipIntro) {
		__dsTween(black, {alpha: 0}, 22, {ease: FlxEase.quadInOut});
		__dsTween(wave, {waveFrequency: 0, waveAmplitude: 0}, 17, {ease: FlxEase.quadInOut, startDelay: 8});
		__dsTween(grayscale, {saturation: 0}, 17, {
			ease: FlxEase.quadInOut,
			startDelay: 8,
			onComplete: () -> {
				grayscale.saturation = 0;
				game.camGame.filters = [new ShaderFilter(wave.shader), new ShaderFilter(high)];
			}
		});
	}
} catch(__dsErr:Dynamic) { trace("__ds onSongStart error @" + __dsMark + ": " + __dsErr); __dsLogErr("onSongStart", __dsErr); }}

f = 1;

function onBeatHit() {try {
	if (skipIntro)
		return;

	if (geeked)
		high_effectiveness = highamnt;

	bambino.onBeatHit(curBeat);

	if (beatsPerZoom == 1) {
		f *= -1;
		for (i in [game.camGame, bgCam]) {
			__dsCancelTween(i, ["scrollAngle"]);
			i.angle = f;
			__dsTween(i, {angle: 0}, 0.2, {ease: FlxEase.circOut});
		}
	}
} catch(__dsErr:Dynamic) { trace("__ds onBeatHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("onBeatHit", __dsErr); }}

timer = 0;

function onUpdate(elapsed) {try {
	if (warningTxt.alpha > 0 && warningTxt != null) {
		var curTime:Float = Math.max(0, Conductor.songPosition - ClientPrefs.data.noteOffset);
		var songCalc:Float = (156000 - curTime);
		var secondsTotal:Int = Math.floor(songCalc / 1000);
		if (secondsTotal < 0)
			secondsTotal = 0;

		warningTxt.text = FlxStringUtil.formatTime(secondsTotal, false);
		warningTxt.x = warning.x + (warning.width - warningTxt.width) / 2;
	}

	if (skipIntro)
		return;

	wave.update(elapsed);
	high_effectiveness = FlxMath.lerp(high_effectiveness, geeked ? 0.1 : 0, FlxMath.bound(elapsed * 3, 0, 1));

	timer += elapsed;
	high.setFloat('iTime', timer);
	high.setFloat('effectiveness', high_effectiveness);

	for (i in __dsPlayFields().members[2].members) {
		i.setColors([0xFFfe600, FlxColor.WHITE, 0xFF7d6919]);
	}
} catch(__dsErr:Dynamic) { trace("__ds onUpdate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onUpdate", __dsErr); }}

function onSpawnNotePost(note) {
	if (__dsLane(note) == 2)
		note.setCustomColor([0xFFfe600, FlxColor.WHITE, 0xFF7d6919]);
}

function onEvent(eventName, value1, value2) {try {
	if (eventName == 'Song Events') {
		switch (value1) {
			case 'Evil Swirl':
				var time = (Conductor.stepCrotchet / 1000) * 16;

				game.camGame.filters = [];
				wave.waveSpeed = 5;

				__dsTween(wave, {waveFrequency: 20, waveAmplitude: 0.125 / 4}, time, {ease: FlxEase.quadInOut});
				__dsTween(grayscale, {saturation: -0.5, brightness: -0.125}, time, {ease: FlxEase.quadOut});
				FlxTween.num(game.defaultCamZoom, 0.65, time, {
					ease: FlxEase.quadOut,
					onUpdate: (t) -> {
						game.defaultCamZoom = t.value;
					}
				});
		}
	}
	if (eventName == 'Middle Camera') {
		switch (value1) {
			case 'on':
				__dsFieldSet(game.gf, 'danceEveryNumBeats', 1);
				game.defaultCamZoom = 0.47;
				beatsPerZoom = 1;
				game.camZoomingMult = 1.5;
				for (m in [game.healthBar, game.iconP1, game.iconP2, game.scoreTxt])
					__dsTween(m, {y: m.y + 200}, 1, {ease: FlxEase.quadIn});
				for (m in [game.timeBar, game.timeTxt])
					__dsTween(m, {y: m.y - 100}, 1, {ease: FlxEase.quadIn});

			case 'off':
				game.defaultCamZoom = 0.7;
		}
	}
} catch(__dsErr:Dynamic) { trace("__ds onEvent error @" + __dsMark + ": " + __dsErr); __dsLogErr("onEvent", __dsErr); }}



function deathAnimStart() {
	__dsTween(FlxG.sound.music, {volume: 0.5}, 0.2);
	__dsWait(0.2, () -> {
		gameovervoiceline = FlxG.sound.play(Paths.sound('gameoverlines/chester/chester_line_' + FlxG.random.int(1, 11)));
		__dsVideoPlay(gameovervoiceline);
		gameovervoiceline.onComplete = end_voiceline;
	});
}

function onGameOverCancel() {
	if (gameovervoiceline != null)
		gameovervoiceline.stop();

	__dsCancelTween(FlxG.sound.music);
	FlxG.sound.music.volume = 1;

	return Function_Continue;
}

function end_voiceline() {
	__dsTween(FlxG.sound.music, {volume: 1}, 0.2);
}

function noteMiss(note)
{try {
	if(note.noteType == "Achievement Check" && !__dsPluginCall('AchievementManager', 'get', ["I'm an FNF fan and I don't know how to read!"]))
	{
		var card = __dsPluginCall('AchievementManager', 'makeCard', ["I'm an FNF fan and I don't know how to read!", false, true]);
		card.y = FlxG.height;
		__dsAddBehind(card);
		                 
	}
} catch(__dsErr:Dynamic) { trace("__ds noteMiss error @" + __dsMark + ": " + __dsErr); __dsLogErr("noteMiss", __dsErr); }}
