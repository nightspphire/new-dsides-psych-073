// Converted from NightmareVision HScript for Psych Engine 0.7.3
import openfl.filters.ShaderFilter;
import flixel.util.FlxDestroyUtil;
import flixel.math.FlxAngle;
import flixel.text.FlxText;
import flixel.text.FlxTextAlign;
import flixel.text.FlxTextBorderStyle;
import flixel.util.FlxAxes;
import flixel.group.FlxSpriteGroup;
import flixel.system.FlxSound;
import flixel.FlxObject;
import flixel.math.FlxPoint;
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

var bg_pos = null;
var bg_string = null;
var eb1 = null;
var eb2 = null;
var lcd = null;
var heat = null;
var distort = null;
var screenshader = null;
var glitch = null;
var chroma = null;
var angel = null;
var bgScreenshader = null;
var didy = null;
var dies = null;
var FULLSHADERS = null;
var popupcounter = null;
var bgCam = null;
var diddyPoses = null;
var computer = null;
var atem = null;
var effectdidy = null;
var hudCameraThing = null;
var glitchvalue = null;
var glitchvalue2 = null;
var yeah = null;
var epic = null;
var camrotation = null;
var bgpoop = null;
var housepoop = null;
var eyespoop = null;
var isEnding = null;
var glitch_ending = null;
var sonicColor = null;
var amyColor = null;
var cols = null;
var counter = null;
var e = null;
var bgCam2 = null;
var bgCam3 = null;
var bgCam4 = null;
var monitor = null;
var staticCam = null;
var overlayCam = null;
var overlayCam2 = null;
var bg = null;
var cactus = null;
var house1 = null;
var house2 = null;
var house3 = null;
var house4 = null;
var house5 = null;
var door = null;
var gradientBg = null;
var blackOverlay = null;
var fadeEnd = null;
var introText = null;
var logo = null;
var scare = null;
var computer2 = null;
var blackfade = null;
var colorbg3 = null;
var colorbg1 = null;
var invert = null;
var colorbg2 = null;
var bgblack1 = null;
var vid = null;
var ending = null;
var heads = null;
var didy2 = null;
var didy3 = null;
var sonisending = null;
var dance2 = null;
var dance = null;
var poop = null;
var spawnTime = null;
var eye = null;
var staticOverlay = null;
var messages = null;
var cameraSpeed = null;
var beatsPerZoom = null;
var i = null;
var defaultHudZoom = null;









bg_pos = [-630, -270];
bg_string = "backgrounds/week1";

eb1 = null;
eb2 = null;
lcd = null;
heat = null;
distort = null;
screenshader = null;
glitch = null;
chroma = null;
angel = null;
bgScreenshader = null;
didy = null;
dies = null;

FULLSHADERS = !ClientPrefs.data.lowQuality && ClientPrefs.data.shaders;


function setupShaders()
{
	eb1 = __dsNewShader('takebacks/eb1');
	eb1.setFloatArray('i_colour1', [137 / 255, 0, 137 / 255]);
	eb1.setFloatArray('i_colour2', [55 / 255, 89 / 255, 150 / 255]);

	eb2 = __dsNewShader('takebacks/eb2');
	eb2.setFloatArray('i_colour1', [37 / 255, 150 / 255, 190 / 255]);
	eb2.setFloatArray('i_colour2', [137 / 255, 0, 137 / 255]);
	eb2.setFloatArray('i_colour3', [55 / 255, 0, 55 / 255]);

	bgScreenshader = __dsNewShader('barrel');
	bgScreenshader.setFloat('dis1', -1.5);
	bgScreenshader.setFloat('dis2', -1.5);
	bgScreenshader.setFloat('zoom', -0.3);
	screenshader = __dsNewShader('barrel');

	if(FULLSHADERS)
	{
		lcd = __dsNewShader('lcd');
		heat = __dsNewShader('heat');
		distort = __dsNewShader('PanoPerspective');
		glitch = __dsNewShader('glitch');
		chroma = __dsNewShader('chromaticaberration');

		angel = __dsNewShader('angel');
		angel.setFloat('stronk', 1);
		angel.setFloatArray('pixel', [2, 2]);

		didy = __dsNewShader('takebacks/didy');
		didy.setFloat('iTime', 0);

		dies = __dsNewShader('takebacks/disintegrate');
		dies.setFloat('iTime', 0);
	}
}

popupcounter = 1;

bgCam = FlxCamera;
diddyPoses = FlxString = "-ALT";
computer = FlxSprite;
atem = FlxSprite;
effectdidy = 0;
hudCameraThing = 0.85;



epic = false;
camrotation = true;
bgpoop = [];
housepoop = [];
eyespoop = [];

isEnding = false;
glitch_ending = 0.1;

function onCreate()
{try {
	setupShaders();
	game.camZooming = true;
	
	game.defaultCamZoom = 0.40;
	
	bgCam = new FlxCamera(0, 0, 1280, 720, 1);
	__dsCamInsert(bgCam, FlxG.cameras.list.indexOf(game.camGame), false);
	game.camGame.bgColor = 0x0;
	followingCams.push(bgCam);
	
	bgCam2 = new FlxCamera(0, 0, 1280, 720, 1);
	__dsCamInsert(bgCam2, FlxG.cameras.list.indexOf(game.camGame), false);
	bgCam2.bgColor = 0x0;
	followingCams.push(bgCam2);
	
	bgCam3 = new FlxCamera(0, 0, 1280, 720, 1);
	__dsCamInsert(bgCam3, FlxG.cameras.list.indexOf(game.camGame), false);
	bgCam3.bgColor = 0x0;
	followingCams.push(bgCam3);
	
	bgCam4 = new FlxCamera(0, 0, 1280, 720, 1);
	__dsCamInsert(bgCam4, FlxG.cameras.list.indexOf(game.camGame), false);
	bgCam4.bgColor = 0x0;
	                              
	
	monitor = new FlxCamera(0, 0, 1280, 720, 1);
	__dsCamInsert(monitor, FlxG.cameras.list.indexOf(game.camOther), false);
	monitor.bgColor = 0x0;
	
	staticCam = new FlxCamera(0, 0, 1280, 720, 1);                                        
	staticCam.bgColor = 0x0;
	__dsNoop();
	__dsCamInsert(staticCam, FlxG.cameras.list.indexOf(monitor) + 1, false);

	
	overlayCam = new FlxCamera(0, 0, 1280, 720, 1);
	__dsCamInsert(overlayCam, FlxG.cameras.list.indexOf(game.camHUD), false);
	overlayCam.bgColor = 0x0;
	                               
	
	overlayCam2 = new FlxCamera(0, 0, 1280, 720, 1);
	__dsCamInsert(overlayCam2, FlxG.cameras.list.indexOf(overlayCam), false);
	overlayCam2.bgColor = 0x0;
		
	bg = new FlxSprite().loadGraphic(Paths.image('backgrounds/roots/no-take-backs/floor'));
	__dsSetScale(bg, 1.8, 1.8);
	__dsCenterX(bg);
	bg.x += 80;
	bg.y -= 600;
	bg.antialiasing = false;
	__dsAddBehind(bg);

	cactus = new FlxSprite().loadGraphic(Paths.image('backgrounds/roots/no-take-backs/cactu'));
	__dsSetZ(cactus, -3);
	housepoop.push(cactus);

	house1 = new FlxSprite().loadGraphic(Paths.image('backgrounds/roots/no-take-backs/house1'));
	__dsSetZ(house1, -4);
	housepoop.push(house1);

	house2 = new FlxSprite().loadGraphic(Paths.image('backgrounds/roots/no-take-backs/house2'));
	__dsSetZ(house2, -5);
	housepoop.push(house2);

	house3 = new FlxSprite().loadGraphic(Paths.image('backgrounds/roots/no-take-backs/house3'));
	__dsSetZ(house3, -6);
	housepoop.push(house3);

	house4 = new FlxSprite().loadGraphic(Paths.image('backgrounds/roots/no-take-backs/house4'));
	__dsSetZ(house4, -5);
	housepoop.push(house4);

	house5 = new FlxSprite().loadGraphic(Paths.image('backgrounds/roots/no-take-backs/house5'));
	__dsSetZ(house5, -6);
	housepoop.push(house5);

	door = new FlxSprite().loadGraphic(Paths.image('backgrounds/roots/no-take-backs/door'));
	__dsSetZ(door, -1);
	__dsSetScale(door, 1.8, 1.8);
	__dsCenterX(door);
	door.x += 80;
	door.y -= 600;
	door.antialiasing = false;
	__dsAddBehind(door);

	for(i in housepoop){
		__dsSetScale(i, 1.8, 1.8);
		__dsCenterX(i);
		i.x += 80;
		i.y -= 600;
		i.antialiasing = false;
		i.shader = dies;
		__dsAddBehind(i);
	}
	
	gradientBg = new FlxSprite(600, 150).loadGraphic(Paths.image('gradient'));
	__dsSetZ(gradientBg, -1);
	gradientBg.scrollFactor.set(0.5, 0.5);
	gradientBg.scale.set(100, 0.8);
	gradientBg.color = FlxColor.BLACK;
	__dsAddBehind(gradientBg);
	
	blackOverlay = new FlxSprite(0, 0).makeGraphic(FlxG.height * 3.5, FlxG.height * 3, FlxColor.BLACK);
	                                                
	                                                     
	blackOverlay.scrollFactor.set(0, 0);
	blackOverlay.screenCenter();
	__dsSetZ(blackOverlay, 10);
	blackOverlay.cameras = [overlayCam];
	                                
	__dsAddBehind(blackOverlay);
	
	fadeEnd = new FlxSprite(300, 10).makeGraphic(gradientBg.width * 200, 500, FlxColor.BLACK);
	fadeEnd.y = gradientBg.y + gradientBg.height;
	fadeEnd.x = gradientBg.x - (gradientBg.width * 100);
	__dsSetZ(fadeEnd, -1);
	__dsAddBehind(fadeEnd);
	
	introText = __dsNewText(0, 0, 0, "", 32);
	introText.scrollFactor.set(0, 0);
	__dsSetFormat(introText, Paths.font("snes.ttf"), 15, FlxColor.WHITE, __dsEnumVal("flixel.text.FlxTextAlign", "CENTER", 0));
	introText.cameras = [overlayCam];
	__dsSetZ(introText, 10);
	__dsAddBehind(introText);
	
	atem = new FlxSprite().loadGraphic(Paths.image('backgrounds/roots/no-take-backs/intro/atem'));
	atem.scrollFactor.set(0, 0);
	atem.setGraphicSize(Std.int(atem.width * 0.3));
	atem.screenCenter();
	atem.antialiasing = false;
	atem.cameras = [overlayCam];
	__dsSetZ(atem, 11);
	atem.alpha = 0;
	                               
	                           
	__dsAddBehind(atem);
	
	logo = new FlxSprite().loadGraphic(Paths.image('backgrounds/roots/no-take-backs/intro/logo'));
	logo.scrollFactor.set(0, 0);
	logo.screenCenter();
	logo.x -= 10;
	logo.y -= 10;
	logo.antialiasing = false;
	logo.cameras = [overlayCam];
	__dsSetZ(logo, 11);
	logo.visible = false;
	__dsAddBehind(logo);
	
	scare = new FlxSprite().loadGraphic(Paths.image('backgrounds/roots/no-take-backs/intro/scare'));
	scare.scrollFactor.set(0, 0);
	                                                   
	scare.screenCenter();
	scare.y += 10;
	scare.antialiasing = false;
	scare.cameras = [overlayCam];
	__dsSetZ(scare, 11);
	scare.visible = false;
	__dsAddBehind(scare);

	computer2 = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, 0xff0C0C0F);
	computer2.blend = 0;
	computer2.cameras = [monitor];
	                      
	__dsAddBehind(computer2);

	blackfade = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
	blackfade.cameras = [staticCam];
	blackfade.alpha = 1;
	__dsSetZ(blackfade, 999);
	__dsAddBehind(blackfade);
	
	computer = new FlxSprite().loadGraphic(Paths.image('backgrounds/roots/no-take-backs/intro/screen'));
	computer.origin.set(computer.width / 2, computer.height / 2);
	__dsCenterX(computer);
	computer.x -= 20;
	computer.cameras = [monitor];
	                     
	__dsAddBehind(computer);

	game.camHUD.bgColor = 0x0;

	__dsNoop();
	__dsNoop();
	
	colorbg3 = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, FlxColor.WHITE);
	colorbg3.cameras = [overlayCam2];
	colorbg3.alpha = 0;
	__dsAddBehind(colorbg3);
	
	colorbg1 = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, FlxColor.RED);
	                         
	colorbg1.blend = 9;
	colorbg1.cameras = [overlayCam2];
	colorbg1.alpha = 0;
	__dsAddBehind(colorbg1);
	
	invert = new FlxSprite().makeGraphic(1280, 720 / 0.25, FlxColor.WHITE);
	invert.scrollFactor.set();
	invert.screenCenter();
	invert.x = (FlxG.width / 2);
	invert.blend = 3;
	invert.camera = overlayCam2;
	invert.alpha = 0.0;
	invert.origin.set(0, invert.height /2);
	invert.angle = 45;
	__dsAddBehind(invert);
	
	colorbg2 = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, FlxColor.WHITE);
	colorbg2.blend = 2;
	colorbg2.cameras = [overlayCam2];
	colorbg2.alpha = 0;
	__dsAddBehind(colorbg2);
	
	bgblack1 = new FlxSprite(0, 0).makeGraphic(FlxG.width * 4, FlxG.height * 4, FlxColor.BLACK);
	bgblack1.cameras = [bgCam2];
	__dsSetZ(bgblack1, -999);
	bgblack1.screenCenter();
	bgblack1.alpha = 0;
	__dsAddBehind(bgblack1);
	
	vid = __dsNewVideoSprite();
	__dsVideoOnFormat(vid, () -> {
		vid.setGraphicSize(FlxG.width*1.01);
	});
	__dsLoad(vid, Paths.video("NTB1"), [2]);
	vid.alpha = 0;
	__dsSetZ(vid, 991);
	vid.cameras = [bgCam4];
	vid.blend = 0;
	vid.y -= 30;
	__dsAddBehind(vid);

	ending = __dsNewVideoSprite();
	__dsVideoOnFormat(ending, () -> {
		ending.setGraphicSize(FlxG.width);
	});
	__dsLoad(ending, Paths.video("NTB2"), [2]);
	__dsSetZ(ending, 991);
	ending.cameras = [game.camHUD];
	                        
	__dsAddBehind(ending);

	heads = __dsNewBackdrop(Paths.image(""), 0, 0, 0);
	                           
	heads.frames = Paths.getSparrowAtlas("backgrounds/roots/no-take-backs/head spin");
	heads.scale.set(1.5, 1.5);
	heads.antialiasing = false;
	heads.animation.addByPrefix('idle', 'Headspin', 24, true);
	heads.animation.play('idle');
	                      
	heads.blend = 3;
	                    
	                     
	heads.velocity.x = 200;
	heads.y += 10;
	                     
	heads.visible = false;
	heads.cameras = [overlayCam2];
	__dsAddBehind(heads);

	didy2 = new FlxSprite().makeGraphic(FlxG.width*3,FlxG.height*3,FlxColor.BLACK);
	didy2.scrollFactor.set(0,0);
	didy2.screenCenter();
	didy2.alpha = 0;
	didy2.cameras = [overlayCam2];
	__dsSetZ(didy2, 999);
	__dsAddBehind(didy2);

	didy3 = new FlxSprite().makeGraphic(FlxG.width*3.5,FlxG.height*3.5,FlxColor.BLACK);
	didy3.scrollFactor.set(0,0);
	didy3.screenCenter();
	didy3.alpha = 0;
	didy3.x += 200;
	didy3.cameras = [game.camGame];
	__dsSetZ(didy3, 999);
	__dsAddBehind(didy3);

	sonisending = new FlxSprite().loadGraphic(Paths.image('backgrounds/roots/no-take-backs/ending'));
	                          
	                                         
	sonisending.cameras = [game.camHUD];
	sonisending.screenCenter();
	sonisending.alpha = 0;
	__dsAddBehind(sonisending);

	dance2 = __dsNewBackdrop(Paths.image(""), 1, 50, 0);
	dance2.frames = Paths.getSparrowAtlas("backgrounds/roots/no-take-backs/ntb dance");
	dance2.scale.set(0.9, 0.9);
	dance2.antialiasing = false;
	dance2.animation.addByPrefix('idle', 'Dance', 5, true);
	dance2.animation.play('idle');
	dance2.velocity.x = 50;
	dance2.y += 120;
	dance2.color = 0xff632020;
	__dsSetZ(dance2, -1);
	dance2.visible = false;
	__dsAddBehind(dance2);

	dance = __dsNewBackdrop(Paths.image(""), 1, 150, 0);
	dance.frames = Paths.getSparrowAtlas("backgrounds/roots/no-take-backs/ntb dance");
	dance.scale.set(1.1, 1.1);
	dance.antialiasing = false;
	dance.animation.addByPrefix('idle', 'Dance', 5, true);
	dance.animation.play('idle');
	dance.velocity.x = 100;
	dance.y += 120;
	dance.color = 0xffFA5C5C;
	__dsSetZ(dance, -1);
	dance.visible = false;
	__dsAddBehind(dance);

	for (i in 0...600)
	{
		poop = new FlxSprite(30, 10).makeGraphic(10, 500, FlxColor.WHITE);
		poop.scale.set(1, 0.5 + (FlxG.random.float(0, 10) * 0.02));
		poop.scrollFactor.set(0.3, 0.3);
		                               
		poop.origin.set(poop.width / 2, poop.height);
		poop.cameras = [bgCam2];
		__dsSetZ(poop, -20);
		poop.ID = i;
		poop.setPosition(-680 + (poop.ID * poop.width), poop.y + 300);
		
		__dsTween(poop, {alpha: 0 + (FlxG.random.float(0, 10) * 0.05)}, 2 + ((FlxG.random.float(0, 20) * 0.5)), {type: 4, ease: FlxEase.expoInOut});
		__dsTween(poop.scale, {x: 1, y: 0.5 + ((FlxG.random.float(0, 20) * 0.05))}, 1
			+ ((FlxG.random.float(0, 20) * 0.5)), {type: 4, ease: FlxEase.quintInOut});
		__dsTween(poop, {x: poop.x - 1600}, 20, {type: 4});
		
		bgpoop.push(poop);
		__dsAddBehind(poop);
	}
	
	for (i in bgpoop)
	{
		i.color = FlxColor.BLACK;
	}
	
	spawnTime = 5000;
	swapColors();
	
	for (i in 0...20)
	{
		eye = __dsLoadAtlas(__dsNewBopper(0, 250), 'backgrounds/roots/no-take-backs/eyes');
		__dsAddAnimPrefix(eye, 'open', 'Intro', 20, false);
		__dsAddAnimPrefix(eye, '1', 'Loop1', 10 + FlxG.random.int(0, 15), true);
		__dsAddAnimPrefix(eye, '2', 'Loop2', 10 + FlxG.random.int(0, 15), true);
		__dsAddAnimPrefix(eye, '3', 'Loop4', 10 + FlxG.random.int(0, 15), true);
		__dsAddAnimPrefix(eye, 'close', 'Close', 20, false);
		eye.alpha = FlxG.random.float(0.3, 1);
		eye.setGraphicSize(Std.int(((eye.width * eye.alpha) + FlxG.random.float(0.0, 0.5)) * 3));
		eye.scrollFactor.set(eye.alpha + FlxG.random.float(0.0, 0.5), 0.3);
		__dsSetZ(eye, -1);
		eye.ID = i;
		eye.x = -180 + (FlxG.random.int(0, 40) * 50);
		eye.y = 25 + (FlxG.random.int(-10, 10) * 30);
		eye.visible = false;
		
		eyespoop.push(eye);
		__dsAddBehind(eye);
	}
	
	staticOverlay = __dsLoadAtlas(__dsNewBopper(0, 0), 'backgrounds/roots/no-take-backs/staticNTB');
	__dsAddAnimPrefix(staticOverlay, 'idle', 'static', 30, true);
	__dsPlayAnim(staticOverlay, 'idle');
	__dsSetZ(staticOverlay, 5);
	staticOverlay.cameras = [staticCam];
	staticOverlay.blend = 11;
	staticOverlay.setGraphicSize(FlxG.width, FlxG.height);
	staticOverlay.updateHitbox();
	staticOverlay.screenCenter();
	staticOverlay.alpha = 0.3;
	__dsAddBehind(staticOverlay);

	
	__dsCamAddShader(bgCam, eb1);
	
	if(FULLSHADERS)
	{
		heat.setFloat('force', 0.5);
		__dsCamAddShader(game.camGame, distort);
		__dsCamAddShader(bgCam, lcd);                      
		
		__dsCamAddShader(game.camGame, lcd);
		
		__dsCamAddShader(game.camHUD, lcd);
	}

		__dsCamAddShader(game.camHUD, screenshader);
	
	if(FULLSHADERS)
	{

		__dsCamAddShader(bgCam2, heat);
		__dsCamAddShader(bgCam2, distort);
		__dsCamAddShader(bgCam2, lcd);

		__dsCamAddShader(bgCam3, glitch);
		__dsCamAddShader(bgCam3, lcd);
		__dsCamAddShader(overlayCam, lcd);
	}		
	__dsCamAddShader(bgCam, bgScreenshader);
	__dsCamAddShader(bgCam2, bgScreenshader);
	__dsCamAddShader(bgCam3, bgScreenshader);
	__dsCamAddShader(game.camGame, bgScreenshader);
	

	screenshader.setFloat('dis1', 0.6);
	screenshader.setFloat('dis2', 2.0);
	screenshader.setFloat('zoom', 0.15);
		
	if(FULLSHADERS)
	{
		distort.data.hr.value = [0.5];
		distort.data.vr.value = [1];
		distort.data.hfov.value = [220];
		distort.data.vfov.value = [61.875038];
		distort.data.z.value = [1];
		distort.data.ho.value = [(0.1 - (0 + 640) / 2560) * 0.25 + 0.5];
		distort.data.vo.value = [0.5];
		distort.data.to.value = [0];
		distort.data.to2.value = [0];
	}
	bgCam2.visible = false;
} catch(__dsErr:Dynamic) { trace("__ds onCreate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreate", __dsErr); }}

function onSpawnNotePost(note)
{
	if (__dsLane(note) == 1)
	{
		note.camera = bgCam3;
		note.scrollFactor.set(0.2, 0.2);
		note.setCustomColor([FlxColor.fromRGB(36, 186, 255), FlxColor.WHITE, FlxColor.fromRGB(137, 0, 137)]);
		
		note.alpha = 0;
		__dsTween(note, {alpha: 1}, 1, {startDelay: (note.isSustainNote ? 1 : 0.001)});
	}
}

function onSpawnSustainSplash(splash)
{
	if (splash.player == 1) splash.visible = false;
}

function onCreatePost()
{try {
	messages = __dsLoadAtlas(__dsNewBopper(0, 250), "backgrounds/roots/no-take-backs/messages");
	__dsAddAnimPrefix(messages, 'intro', 'Intro', 24, false);
	__dsAddAnimPrefix(messages, 'idle', 'Message1', 24, true);
	__dsAddAnimPrefix(messages, 'delete', 'Delete', 24, false);

	__dsAddAnimPrefix(messages, 'idle1', 'Message1', 24, true);
	__dsAddAnimPrefix(messages, 'idle2', 'Message2', 24, true);
	__dsAddAnimPrefix(messages, 'idle3', 'Message3', 24, true);
	__dsAddAnimPrefix(messages, 'idle4', 'Message4', 24, true);
	__dsAddAnimPrefix(messages, 'idle5', 'Message5', 24, true);
	__dsAddAnimPrefix(messages, 'idle6', 'Message6', 24, true);
	                            
	                                                         
	__dsSetZ(messages, 5);
	messages.cameras = [game.camHUD];
	messages.visible = false;
	__dsHudAdd(messages);

	__dsNoop('PlayerAmy2', 0);
	__dsNoop('S0NIC2', 1);
	__dsNoop('S0NIC3', 1);
		
	__dsField(1).camera = bgCam3;
	for (i in __dsField(1).members)
	{
		i.scrollFactor.set(0.2, 0.2);
	}
	__dsModSetValue("reverse", (ClientPrefs.data.downScroll ? 0 : 1), 1);
	__dsModSetValue("transformX", 280, 1);
	__dsModSetValue("transformY", 120, 1);
	__dsModSetValue("flip", -2.4, 1);
	__dsModSetValue("mini", -1.8, 1);
	__dsModSetValue("alpha", 0.1, 1);
	__dsModSetValue("dark", 1, 1);
	
	__dsModSetValue("localrotate0X", -60 * FlxAngle.TO_RAD, 1);
	__dsModSetValue("localrotate0Y", 30 * FlxAngle.TO_RAD, 1);
	__dsModSetValue("transform0X", -100, 1);
	__dsModSetValue("transform0Y", -280, 1);
	
	__dsModSetValue("localrotate1X", -55 * FlxAngle.TO_RAD, 1);
	__dsModSetValue("localrotate1Y", 15 * FlxAngle.TO_RAD, 1);
	__dsModSetValue("transform1X", -100, 1);
	
	__dsModSetValue("localrotate2X", -55 * FlxAngle.TO_RAD, 1);
	__dsModSetValue("localrotate2Y", -15 * FlxAngle.TO_RAD, 1);
	__dsModSetValue("transform2X", 100, 1);
	
	__dsModSetValue("localrotate3X", -60 * FlxAngle.TO_RAD, 1);
	__dsModSetValue("localrotate3Y", -30 * FlxAngle.TO_RAD, 1);
	__dsModSetValue("transform3X", 100, 1);
	__dsModSetValue("transform3Y", -280, 1);
	
	game.dad.shader = chroma;
	
	game.camHUD.y -= 20;
	__dsModSetValue("opponentSwap", 0.5, 0);
	game.camHUD.alpha = 0;
	
	cameraSpeed = 2;
	beatsPerZoom = 0;
	overlayCam.zoom = 0.8;
} catch(__dsErr:Dynamic) { trace("__ds onCreatePost error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreatePost", __dsErr); }}

sonicColor = [137 / 255, 0, 137 / 255];
amyColor = [55 / 255, 89 / 255, 150 / 255];
cols = [sonicColor, amyColor];
counter = 1;

function swapColors()
{
	counter *= -1;
	final toColors = counter == 1 ? [sonicColor, amyColor] : [amyColor, sonicColor];
	
	for (i in 0...2)
	{
		for (j in 0...toColors[i].length)
		{
			FlxTween.num(cols[i][j], toColors[i][j], 0.9,
				{
					startDelay: 0.25 * (i + 1),
					onUpdate: (t) -> {
						cols[i][j] = t.value;
					}
				});
		}
	}
	
	__dsWait(1.41, swapColors);
}

function onEvent(eventName, value1, value2)
{try {
	switch (eventName)
	{
		case 'Song Events':
			switch (value1)
			{
				case 'NTB':
					switch (value2)
					{
						case "text1":
							introText.text = "ARE YOU LOST?";
							introText.screenCenter();
						case "text2":
							introText.text = "DO NOT FIGHT ME.";
							introText.screenCenter();
						case "text3":
							introText.text = "I CAN GUIDE YOU.";
							introText.screenCenter();
						case "text4":
							introText.text = "FOLLOW MY LEAD...";
							introText.screenCenter();
						case "text5":
							introText.text = "";
						case "atem":
							__dsTween(atem, {alpha: 1}, 12, {ease: FlxEase.expoOut});
							__dsTween(atem.scale, {x: 1, y: 1}, 24, {ease: FlxEase.expoOut});
						case "fadeout":
							__dsTween(atem, {alpha: 0}, 4, {ease: FlxEase.expoIn});
						case "logo":
							logo.visible = true;
						case "logonot":
							logo.visible = false;
						case "songstart":
							for (i in [blackOverlay, atem, computer2])
								i.visible = false;
							
						case "zoomin":
							if(FULLSHADERS)
							{
								FlxTween.num(0, 5.55, 13.5, {ease: FlxEase.quadIn, onUpdate: (t)->{
									dies.setFloat('iTime', t.value);
								}, onComplete: ()->{
									dies = null;
									for(i in housepoop)
										i = FlxDestroyUtil.destroy(i);
								}});
							} else {
								for(i in housepoop)
								{
									__dsTween(i, {alpha: 0, y: i.y + 125}, 13.5);
									__dsWait(14, ()->{i = FlxDestroyUtil.destroy(i);});
								}
							}

							__dsTween(computer.scale, {x: 3, y: 3}, 13.5, {ease: FlxEase.expoIn});
							                                                                                  
							__dsTween(game.camHUD, {y: 0}, yeah * 32, {ease: FlxEase.quadIn});
							FlxTween.num(hudCameraThing, 1, yeah * 32,
								{
									ease: FlxEase.quadIn,
									onUpdate: (t) -> {
										hudCameraThing = t.value;
									}
								});
								
							tweenShaderThing('dis1', 0, yeah * 32);
							tweenShaderThing('dis2', 0, yeah * 32);
							tweenShaderThing('zoom', 0, yeah * 32);
						case "stop":
							camrotation = false;
						case "okay":
							camrotation = true;
						case "bgchange1":
							bgCam2.flash(FlxColor.WHITE, 3);
							
							__dsCamRemoveShader(bgCam, eb1);
							eb1 = null;

							if(lcd != null)
								__dsCamRemoveShader(bgCam, lcd);

							__dsCamAddShader(bgCam, eb2);
							if(lcd != null)
							{
								__dsCamAddShader(bgCam2, lcd);
								__dsCamAddShader(bgCam, lcd);
							}
							bgCam2.visible = true;
						case "bgchange2":
							camrotation = false;
							game.isCameraOnForcedPos = true;
							__dsTween(game.camGame, {angle: 0}, yeah * 8, {ease: FlxEase.quartInOut});
							__dsTween(game.camFollow, {x: game.dad.x + 460, y: game.dad.y + 150}, yeah * 8, {ease: FlxEase.cubeInOut});
							__dsTween(game, {defaultCamZoom: 0.4}, yeah * 8, {ease: FlxEase.quartOut, startDelay: yeah * 2});
	
							for (i in bgpoop)
								colorTween(i, 6, i.color, FlxColor.RED, {ease: FlxEase.cubeInOut});
							
							__dsTween(colorbg1, {alpha: 1}, yeah * 8, {ease: FlxEase.cubeInOut});
							__dsTween(bgblack1, {alpha: 1}, yeah * 8, {ease: FlxEase.cubeOut});

							__dsWait(yeah * 10, ()->{
								eb2 = null;
							});
						case "bgvideo":
							__dsTween(vid, {alpha: 1}, 4, {ease: FlxEase.quartOut});
							__dsVideoPlay(vid);

						case "bgchange3":
							__dsTween(vid, {alpha: 0}, 2, {ease: FlxEase.quintOut});
							__dsTween(game, {defaultCamZoom: 0.56}, 2, {ease: FlxEase.quartOut});
							game.isCameraOnForcedPos = false;
							
							for (i in eyespoop)
							{
								__dsWait(i.ID, () -> {
									i.visible = true;
									__dsPlayAnim(i, "open");
									i.animation.onFinish.add((anim) -> {
										__dsPlayAnim(i, FlxG.random.int(1, 3));
									});
								});
							}
						case "fadeout1":
							                                         
							__dsTween(didy3, {alpha: 1}, yeah * 4, {ease: FlxEase.quartOut});
							__dsTween(game, {defaultCamZoom: game.defaultCamZoom - 0.05}, 0.5, {ease: FlxEase.quartOut});
						case "epic1":

							changeCharacter('PlayerAmy2', 0);
							changeCharacter('S0NIC2', 1);
							game.boyfriendGroup.camera = game.camHUD;
							game.dadGroup.camera = game.camHUD;
							game.dad.x -= 55;
							game.boyfriend.x -= 70;
							game.dad.y = 1000;
							game.boyfriend.y = 1000;
							__dsTween(game.dad, {y: -120}, yeah * 4, {ease: FlxEase.expoOut});
							__dsTween(game.boyfriend, {y: 350}, yeah * 4, {ease: FlxEase.expoOut});

							
						case "epic2":
							colorbg2.alpha = 1;
							colorbg3.alpha = 1;
							__dsTween(colorbg3, {alpha: 0}, yeah * 4, {ease: FlxEase.expoOut});
							__dsTween(colorbg2, {alpha: 0}, yeah * 4, {ease: FlxEase.expoOut});
							
							__dsTween(invert, {alpha: 1}, yeah * 4, {ease: FlxEase.expoOut});

							if(lcd != null)
								__dsCamRemoveShader(bgCam, lcd);

							game.camGame.visible = false;
							__dsNoop();	
							                         
							                          
		
							if(FULLSHADERS)
							{
								__dsCamAddShader(bgCam3, didy);
								__dsCamAddShader(bgCam3, angel);
								__dsCamAddShader(bgCam3, lcd);
								angel.setFloat('stronk', 0.2);
							}
							epic = true;


						case "epic3":
							colorbg2.alpha = 1;
							colorbg3.alpha = 1;
							__dsTween(colorbg3, {alpha: 0}, yeah * 4, {ease: FlxEase.expoOut});
							__dsTween(colorbg2, {alpha: 0}, yeah * 4, {ease: FlxEase.expoOut});
							
							if(FULLSHADERS)
								angel.setFloat('stronk', 0.2);
							heads.visible = true;

						case "bg fade ending":
							__dsTween(didy2, {alpha: 1}, yeah * 16, {ease: FlxEase.cubeInOut});

						case "vid ending":
							__dsVideoPlay(ending);
							isEnding = true;

							game.boyfriend.visible = false;
							game.dadGroup.camera = game.camGame;

							game.defaultCamZoom = 0.55;
							game.camGame.zoom = 0.55;
							game.camGame.visible = true;
							game.camGame.color = FlxColor.WHITE;

							game.isCameraOnForcedPos = true;
							                                                                                             
							game.camFollow.setPosition(746, 23);
							FlxG.camera.snapToTarget();


							for (i in [bgCam,bgCam2,bgCam3,bgCam4,overlayCam2,bg,didy2,door]){
								i.visible = false;
							}

							changeCharacter('S0NIC3', 1);
							epic = false;
							                     
							                                        
							game.dad.shader = glitch;

							for(i in [dance,dance2]){
								i.visible = true;
								i.shader = glitch;
							}

						case "ending1":
							ending.visible = false;
							game.camZooming = false;
							                        
							__dsTween(didy3, {alpha: 0}, yeah * 24, {ease: FlxEase.cubeOut});
							__dsTween(game, {defaultCamZoom: game.defaultCamZoom - 0.75}, yeah*300, {ease: FlxEase.linear});

							introText.scale.set(0.8, 1);
						case 'popup':
							                      
							messages.visible = true;
							__dsPlayAnim(messages, "intro");
							messages.animation.onFinish.add((anim) ->{
								__dsPlayAnim(messages, "idle"+popupcounter);
								messages.visible = true;
								                                                     
							});

						case 'popup end':
							popupcounter += 1;
							__dsPlayAnim(messages, "delete");
							messages.animation.onFinish.add((anim) ->{
								messages.visible = false;
								__dsPlayAnim(messages, "idle");
							});
													
						case 'scarytrue':
							scare.visible = true;
						case 'scaryfalse':
							scare.visible = false;
							
						case 'none':
							diddyPoses = "";
							game.camZoomingMult = 0;
						case 'alt':
							diddyPoses = "-ALT";
						case 'glitch':
							diddyPoses = "-GLITCH";
						case "fucked 1":
							diddyPoses = "-2";

							__dsTween(computer.scale, {x: 1, y: 1}, yeah * 85, {ease: FlxEase.cubeInOut});
							                                                                                  
							__dsTween(game.camHUD, {y: -20}, yeah * 100, {ease: FlxEase.cubeInOut});
							FlxTween.num(hudCameraThing, 0.85, yeah * 100,
								{
									ease: FlxEase.cubeInOut,
									onUpdate: (t) -> {
										hudCameraThing = t.value;
									}
								});

							__dsWait(yeah * 45, ()->{
								tweenShaderThingEased('dis1', 0.6, yeah * 90);
								tweenShaderThingEased('dis2', 2.0, yeah * 90);
								tweenShaderThingEased('zoom', 0.15, yeah * 90);
							});

							glitch_ending += 0.15;

						case "fucked 2":
							diddyPoses = "-3";
							glitch_ending += 0.15;

						case "ending 2":
							__dsTween(didy3, {alpha: 1}, yeah * 12, {ease: FlxEase.cubeOut});

						case "ending 3":
							FlxTween.num(0, 1, yeah * 24, {onUpdate: (t)->{__dsModSetValue("alpha", t.value); }});
							__dsTween(sonisending, {alpha: 1}, yeah * 24, {ease: FlxEase.cubeOut});
							introText.cameras = [game.camHUD];
							introText.size -=0.2;

						case "textending1":
							introText.text = "YOU KNOW...";
							introText.screenCenter();
						case "textending2":
							introText.text = "YOU WERE VERY PRIVILEDGED.";
							introText.screenCenter();
						case "textending3":
							introText.text = "TO HAVE LIVED FOR THIS LONG.";
							introText.screenCenter();
						case "textending4":
							introText.text = "YOU TOOK EVERYTHING FOR GRANTED...";
							introText.screenCenter();
						case "textending5":
							introText.text = "PATHETIC.";
							introText.screenCenter();
						case "textending6":
							introText.text = "WE WILL ALL ATONE.";
							introText.screenCenter();
						case "textending7":
							introText.text = "AND YOULL PLAY ALONG.";
							introText.screenCenter();
						case "textending8":
							introText.text = "THE WORLD WILL KEEP SPINNING.";
							introText.screenCenter();
						case "textending9":
							introText.text = "WITH OR WITHOUT YOU.";
							introText.screenCenter();
						case "textending10":
							introText.text = "PLAY YOUR PART.";
							introText.screenCenter();
						case "textending11":
							introText.text = "DO NOT TRY TO RUN.";
							introText.screenCenter();
						case "textending12":
							introText.text = "KNOW YOUR PLACE.";
							introText.screenCenter();


							__dsTween(game.camHUD, {alpha: 0}, 2, {startDelay: 1});

					}
			}
	}
} catch(__dsErr:Dynamic) { trace("__ds onEvent error @" + __dsMark + ": " + __dsErr); __dsLogErr("onEvent", __dsErr); }}

e = 0;

function onUpdate(elapsed)
{try {
	e += elapsed;

	if(eb1 != null)
	{
		eb1.setFloat('iTime', e);
		eb1.setFloatArray('i_colour1', cols[0]);
		eb1.setFloatArray('i_colour2', cols[1]);
	}
	if(eb2 != null)
		eb2.setFloat('iTime', e);

	yeah = 60 / Conductor.bpm;
	
	                                      
	effectdidy += elapsed * 0.4;
	
	if(FULLSHADERS)
	{
		heat.setFloat('iTime', e * 2);
		glitch.setFloat('iTime', e / 2);
		didy.setFloat('iTime', FlxMath.lerp(didy.getFloat('iTime'), effectdidy, FlxMath.bound(elapsed * 6, 0, 1)));
		angel.setFloat('stronk', FlxMath.lerp(angel.getFloat('stronk'), 0, FlxMath.bound(elapsed * 6, 0, 1)));

		if(isEnding != true){
			glitch.setFloat('GlitchAmount', glitchvalue2);
		}
		else{
			glitch.setFloat('GlitchAmount', glitch_ending);
		}
		

		chroma.setFloat("distortValue", diddyPoses == "-GLITCH" ? glitchvalue : 0);
	}
	
	if (camrotation)
		game.camGame.angle = (game.dad.x + (game.camGame.scroll.x * 0.025)) - 160;
	bgCam3.angle = game.camGame.angle;
	
	
	game.dad.idleSuffix = game.dad.idleSuffix = diddyPoses;
	
	defaultHudZoom = hudCameraThing;
	
	messages.screenCenter();
} catch(__dsErr:Dynamic) { trace("__ds onUpdate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onUpdate", __dsErr); }}

function onSongStart()
{try {
	__dsTween(blackfade, {alpha: 0}, 24.0, {ease: FlxEase.quadOut});
} catch(__dsErr:Dynamic) { trace("__ds onSongStart error @" + __dsMark + ": " + __dsErr); __dsLogErr("onSongStart", __dsErr); }}

function onBeatHit()
{try {
	if (epic)
	{
		for (i in [game.boyfriend, game.dad])
		{
			__dsCancelTween(i);
			i.y += 15;
			__dsTween(i, {y: i.y - 15}, yeah, {ease: FlxEase.cubeOut});
		}
		effectdidy += 0.7;
	}
	
	if (game.curBeat > 56 && game.curBeat < 100 && game.curBeat % 1 == 0)
	{
		game.camHUD.alpha += 0.05;
		                
	}
	
	glitchvalue2 = FlxG.random.float(0.2, 0.625);
} catch(__dsErr:Dynamic) { trace("__ds onBeatHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("onBeatHit", __dsErr); }}

function onStepHit()
{try {
	glitchvalue = FlxG.random.int(-1, 1) * 10;
} catch(__dsErr:Dynamic) { trace("__ds onStepHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("onStepHit", __dsErr); }}

function tweenShaderThing(variable, value, time)
{
	for (i in [bgScreenshader, screenshader])
	{
		if(i != null)
		{
			FlxTween.num(i.getFloat(variable), value, time,
				{
					onUpdate: (t) -> {
						i.setFloat(variable, t.value);
					}
				});
		}
	}
}


                                 
function tweenShaderThingEased(variable, value, time)
{
	for (i in [bgScreenshader, screenshader])
	{
		if(i != null)
		{
			FlxTween.num(i.getFloat(variable), value, time,
				{
					ease: FlxEase.cubeInOut,
					onUpdate: (t) -> {
						i.setFloat(variable, t.value);
					}
				});
		}
	}
}


function colorTween(spr, time, c1, c2, opts)
{
	var r1 = (c1 >> 16) & 0xFF;
	var g1 = (c1 >> 8) & 0xFF;
	var b1 = c1 & 0xFF;
	var r2 = (c2 >> 16) & 0xFF;
	var g2 = (c2 >> 8) & 0xFF;
	var b2 = c2 & 0xFF;
	
	return FlxTween.num(0, 1, time,
		{
			ease: opts.ease,
			onUpdate: (t) -> {
				var v = t.value;
				spr.color = FlxColor.fromRGB(Std.int(r1 + (r2 - r1) * v), Std.int(g1 + (g2 - g1) * v), Std.int(b1 + (b2 - b1) * v), spr.alpha);
			}
		});
}

                                                                                                                                 
                                                                                                                  
                
