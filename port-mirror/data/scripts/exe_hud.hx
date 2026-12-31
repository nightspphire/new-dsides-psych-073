// Converted from NightmareVision HScript for Psych Engine 0.7.3
import flixel.text.FlxText;
import flixel.math.FlxMath;
import flixel.util.FlxStringUtil;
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

var barOverlay = null;
var healthbarSonic = null;
var scoreGraphic = null;
var scoreTextA = null;
var scoreTextB = null;
var missGraphic = null;
var missTextA = null;
var missTextB = null;
var accGraphic = null;
var accTextA = null;
var accTextB = null;
var clock = null;
var timeGraphic = null;
var zeroScore = null;
var curRating = null;
var clockAngle = null;
var clockTuah = null;
var timeText = null;
var timeShadow = null;
var clockStick = null;
var ratingsText = null;
var scorePenis = null;
var centerReference = null;
var chud = null;


















zeroScore = 0;
curRating = "N/A";
clockAngle = 0;
clockTuah = 0;

function onCreatePost() {try {
	if (ClientPrefs.data.hideHud)
		return;

	__dsHudRemove(game.scoreTxt);
	__dsHudRemove(game.healthBar.bg);
	__dsHudRemove(game.timeBar);
	__dsHudRemove(game.timeTxt);

	barOverlay = new FlxSprite(0, 0);
	barOverlay.loadGraphic(Paths.image("UI/game/exe/ui/bar overlay"));
	__dsSetZ(barOverlay, 0);
	barOverlay.cameras = [game.camHUD];
	barOverlay.scrollFactor.set(1, 1);
	barOverlay.scale.set(43, 0.7);
	barOverlay.updateHitbox();
	barOverlay.blend = 9;
	__dsHudAdd(barOverlay);

	healthbarSonic = new FlxSprite(0, 0);
	healthbarSonic.loadGraphic(Paths.image("UI/game/exe/ui/ExeHealthbar"));
	healthbarSonic.scrollFactor.set(1, 1);
	healthbarSonic.cameras = [game.camHUD];
	__dsSetZ(healthbarSonic, 0);
	healthbarSonic.setGraphicSize(Std.int(healthbarSonic.width * 0.671));
	__dsHudAdd(healthbarSonic);

	barOverlay.alpha *= ClientPrefs.data.healthBarAlpha;
	healthbarSonic.alpha *= ClientPrefs.data.healthBarAlpha;

	             

	scoreGraphic = new FlxSprite(0, 0);
	scoreGraphic.loadGraphic(Paths.image("UI/game/exe/ui/score"));
	scoreGraphic.scrollFactor.set(1, 1);
	scoreGraphic.cameras = [game.camHUD];
	__dsSetZ(scoreGraphic, 10);
	scoreGraphic.setGraphicSize(Std.int(scoreGraphic.width * 0.65));
	                                           
	                                            
	__dsHudAdd(scoreGraphic);

	scoreTextB = __dsNewText(0, 0, 0, "99999", 32);
	scoreTextB.scrollFactor.set(0, 0);
	__dsSetFormat(scoreTextB, Paths.font("Sonic Advanced 2.ttf"), 28, FlxColor.BLACK, __dsEnumVal("flixel.text.FlxTextAlign", "LEFT", 0));
	scoreTextB.borderSize = 2.7;
	scoreTextB.cameras = [game.camHUD];
	__dsSetZ(scoreTextB, 10);
	__dsHudAdd(scoreTextB);

	scoreTextA = __dsNewText(0, 0, 0, "99999", 32);
	scoreTextA.scrollFactor.set(0, 0);
	__dsSetFormat(scoreTextA, Paths.font("Sonic Advanced 2.ttf"), 28, FlxColor.WHITE, __dsEnumVal("flixel.text.FlxTextAlign", "LEFT", 0));
	scoreTextA.borderSize = 2.7;
	scoreTextA.cameras = [game.camHUD];
	__dsSetZ(scoreTextA, 997);
	                                      
	                                   
	__dsHudAdd(scoreTextA);

	              

	missGraphic = new FlxSprite(0, 0);
	missGraphic.loadGraphic(Paths.image("UI/game/exe/ui/misses"));
	missGraphic.scrollFactor.set(1, 1);
	missGraphic.cameras = [game.camHUD];
	__dsSetZ(missGraphic, 10);
	missGraphic.setGraphicSize(Std.int(missGraphic.width * 0.65));
	                                           
	                                           
	__dsHudAdd(missGraphic);

	missTextB = __dsNewText(0, 0, 0, "99999", 32);
	missTextB.scrollFactor.set(0, 0);
	__dsSetFormat(missTextB, Paths.font("Sonic Advanced 2.ttf"), 28, FlxColor.BLACK, __dsEnumVal("flixel.text.FlxTextAlign", "LEFT", 0));
	missTextB.borderSize = 2.7;
	missTextB.cameras = [game.camHUD];
	__dsSetZ(missTextB, 10);
	__dsHudAdd(missTextB);

	missTextA = __dsNewText(0, 0, 0, "99999", 32);
	missTextA.scrollFactor.set(0, 0);
	__dsSetFormat(missTextA, Paths.font("Sonic Advanced 2.ttf"), 28, FlxColor.WHITE, __dsEnumVal("flixel.text.FlxTextAlign", "LEFT", 0));
	missTextA.borderSize = 2.7;
	missTextA.cameras = [game.camHUD];
	__dsSetZ(missTextA, 997);
	                                    
	                                 
	__dsHudAdd(missTextA);

	                

	accGraphic = new FlxSprite(0, 0);
	accGraphic.loadGraphic(Paths.image("UI/game/exe/ui/acc"));
	accGraphic.scrollFactor.set(1, 1);
	accGraphic.cameras = [game.camHUD];
	__dsSetZ(accGraphic, 10);
	accGraphic.setGraphicSize(Std.int(accGraphic.width * 0.65));
	                                          
	                                          
	__dsHudAdd(accGraphic);

	accTextB = __dsNewText(0, 0, 0, "99999", 32);
	accTextB.scrollFactor.set(0, 0);
	__dsSetFormat(accTextB, Paths.font("Sonic Advanced 2.ttf"), 28, FlxColor.BLACK, __dsEnumVal("flixel.text.FlxTextAlign", "LEFT", 0));
	accTextB.borderSize = 2.7;
	accTextB.cameras = [game.camHUD];
	__dsSetZ(accTextB, 10);
	__dsHudAdd(accTextB);

	accTextA = __dsNewText(0, 0, 0, "99999", 32);
	accTextA.scrollFactor.set(0, 0);
	__dsSetFormat(accTextA, Paths.font("Sonic Advanced 2.ttf"), 28, FlxColor.WHITE, __dsEnumVal("flixel.text.FlxTextAlign", "LEFT", 0));
	accTextA.borderSize = 2.7;
	accTextA.cameras = [game.camHUD];
	__dsSetZ(accTextA, 997);
	                                   
	                               
	__dsHudAdd(accTextA);

	        

	clock = new FlxSprite(0, 0);
	clock.loadGraphic(Paths.image("UI/game/exe/ui/clock"));
	clock.scrollFactor.set(1, 1);
	clock.cameras = [game.camHUD];
	__dsSetZ(clock, 0);
	clock.setGraphicSize(Std.int(clock.width * 0.8));
	                                            
	                                  
	__dsHudAdd(clock);

	clock.angle = -6;
	                                                                                                    

	timeGraphic = new FlxSprite(0, 0);
	timeGraphic.loadGraphic(Paths.image("UI/game/exe/ui/Time"));
	timeGraphic.scrollFactor.set(1, 1);
	timeGraphic.cameras = [game.camHUD];
	__dsSetZ(timeGraphic, 0);
	timeGraphic.setGraphicSize(Std.int(timeGraphic.width * 0.7));
	                              
	                              
	__dsHudAdd(timeGraphic);

	timeText = __dsNewText(0, 0, 0, "99999", 32);
	                                  
	__dsSetFormat(timeText, Paths.font("Sonic Advanced 2.ttf"), 50, FlxColor.WHITE, __dsEnumVal("flixel.text.FlxTextAlign", "CENTER", 0), __dsEnumVal("flixel.text.FlxTextBorderStyle", "OUTLINE", 0), FlxColor.BLACK);
	timeText.borderSize = 3.0;
	timeText.cameras = [game.camHUD];
	__dsSetZ(timeText, 997);
	                                  
	                            
	__dsHudAdd(timeText);

	timeShadow = __dsNewText(0, 0, 0, "99999", 32);
	                                    
	__dsSetFormat(timeShadow, Paths.font("Sonic Advanced 2.ttf"), 50, FlxColor.BLACK, __dsEnumVal("flixel.text.FlxTextAlign", "CENTER", 0), __dsEnumVal("flixel.text.FlxTextBorderStyle", "OUTLINE", 0), FlxColor.BLACK);
	timeShadow.borderSize = 3.0;
	timeShadow.cameras = [game.camHUD];
	__dsSetZ(timeShadow, 995);
	                                 
	                              
	__dsHudAdd(timeShadow);

	clockStick = new FlxSprite(0, 0);
	clockStick.loadGraphic(Paths.image("UI/game/exe/ui/stick"));
	clockStick.scrollFactor.set(1, 1);
	clockStick.cameras = [game.camHUD];
	__dsSetZ(clockStick, 1);
	clockStick.setGraphicSize(Std.int(clockStick.width * 0.8));
	                              
	                              
	clockStick.origin.set(clockStick.width / 2, clockStick.height);
	                             
	__dsHudAdd(clockStick);

	for (i in [clockStick, timeShadow, timeText, timeGraphic, clock])
		i.visible = ClientPrefs.data.timeBarType != 'Disabled';

	ratingsText = __dsNewText(0, 0, 0, "DIDY", 32);
	__dsSetFormat(ratingsText, Paths.font("Sonic Advanced 2.ttf"), 50, FlxColor.WHITE, __dsEnumVal("flixel.text.FlxTextAlign", "CENTER", 0), __dsEnumVal("flixel.text.FlxTextBorderStyle", "OUTLINE", 0), FlxColor.BLACK);
	ratingsText.borderSize = 4.0;
	ratingsText.cameras = [game.camHUD];
	__dsSetZ(ratingsText, 997);
	ratingsText.y = (FlxG.height / 1.2);
	ratingsText.x = -200;
	                         
	__dsHudAdd(ratingsText);

	scorePenis = __dsNewText(0, 0, 0, "DIDY", 32);
	__dsSetFormat(scorePenis, Paths.font("Sonic Advanced 2.ttf"), 30, FlxColor.WHITE, __dsEnumVal("flixel.text.FlxTextAlign", "CENTER", 0), __dsEnumVal("flixel.text.FlxTextBorderStyle", "OUTLINE", 0), FlxColor.BLACK);
	scorePenis.borderSize = 4.0;
	scorePenis.cameras = [game.camHUD];
	__dsSetZ(scorePenis, 997);
	scorePenis.y = (FlxG.height / 1.2) + 50;
	scorePenis.x = 30;
	__dsHudAdd(scorePenis);

	centerReference = new FlxSprite(0, 0).makeGraphic(1, 1, FlxColor.BLACK);
	__dsSetZ(centerReference, 990);
	centerReference.cameras = [game.camHUD];
	                                   
	__dsHudAdd(centerReference);

	chud = new FlxSprite(0, 0);
	chud.loadGraphic(Paths.image("UI/game/exe/ui/gradient"));
	chud.scrollFactor.set(1, 1);
	chud.cameras = [game.camHUD];
	__dsSetZ(chud, 999);
	chud.blend = 9;
	                                                  
	                       
	                       
	__dsHudAdd(chud);

	                                      
	__dsSetZ(game.iconP1, 3); __dsSetZ(game.iconP2, 3);

	__dsRefreshZ(game);

	if (PlayState.SONG.song.toLowerCase() == 'execution') {
		final poop = [
			barOverlay,
			healthbarSonic,
			scoreGraphic,
			scoreTextB,
			scoreTextA,
			missGraphic,
			missTextA,
			missTextB,
			accGraphic,
			accTextB,
			accTextA,
			clock,
			timeGraphic,
			timeText,
			timeShadow,
			clockStick,
			ratingsText,
			scorePenis,
			centerReference,
			chud
		];

		for (i in poop)
			i.visible = false;
	}
} catch(__dsErr:Dynamic) { trace("__ds onCreatePost error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreatePost", __dsErr); }}

function onEvent(eventName, value1, value2) {try {
	if (value2 == 'mobian_bf' && !ClientPrefs.data.hideHud) {
		final poop = [
			barOverlay,
			healthbarSonic,
			scoreGraphic,
			scoreTextB,
			scoreTextA,
			missGraphic,
			missTextA,
			missTextB,
			accGraphic,
			accTextB,
			accTextA,
			clock,
			timeGraphic,
			timeText,
			timeShadow,
			clockStick,
			ratingsText,
			scorePenis,
			centerReference,
			chud
		];

;
;
		game.ratingGraphic.visible = false;
		__dsHudRemove(__dsRatingGroup());

		                                         

		for (i in poop)
			i.visible = true;

		for (i in [clockStick, timeShadow, timeText, timeGraphic, clock])
			i.visible = ClientPrefs.data.timeBarType != 'Disabled';
	}
} catch(__dsErr:Dynamic) { trace("__ds onEvent error @" + __dsMark + ": " + __dsErr); __dsLogErr("onEvent", __dsErr); }}

function onCreate() {try {
	                     
} catch(__dsErr:Dynamic) { trace("__ds onCreate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreate", __dsErr); }}

function onUpdate(elapsed) {try {
	if (!ClientPrefs.data.hideHud) {
		var acc = MathUtil.floorDecimal(game.ratingPercent * 100, 2);

		           

;
;

		clock.angle = FlxMath.lerp(clock.angle, clockAngle, FlxMath.bound(elapsed * 5, 0, 1));

		barOverlay.x = game.healthBar.x;
		barOverlay.y = game.healthBar.y;

		healthbarSonic.x = game.healthBar.x - 187;
		healthbarSonic.y = game.healthBar.y - 50;

		scoreGraphic.x = game.healthBar.x + 30;
		scoreGraphic.y = game.healthBar.y + 37;

		scoreTextA.x = scoreGraphic.x + 90;
		scoreTextA.y = scoreGraphic.y - 5;

		scoreTextB.x = scoreTextA.x + 2.5;
		scoreTextB.y = scoreTextA.y + 2.5;

		missGraphic.x = game.healthBar.x + 200;
		missGraphic.y = game.healthBar.y + 37;

		missTextA.x = missGraphic.x + 90;
		missTextA.y = missGraphic.y - 5;

		missTextB.x = missTextA.x + 2.5;
		missTextB.y = missTextA.y + 2.5;

		accGraphic.x = game.healthBar.x + 330;
		accGraphic.y = game.healthBar.y + 37;

		accTextA.x = accGraphic.x + 130;
		accTextA.y = accGraphic.y - 5;

		accTextB.x = accTextA.x + 2.5;
		accTextB.y = accTextA.y + 2.5;

		clock.x = (FlxG.width / 2) - (clock.width / 2);
		clock.y = game.timeTxt.y + (ClientPrefs.data.downScroll ? -130 : -10);

		timeGraphic.x = clock.x + 25;
		timeGraphic.y = clock.y + 17;

		timeText.x = (FlxG.width / 2) - (timeText.width / 2);
		timeText.y = timeGraphic.y + 30;

		timeShadow.x = timeText.x + 4;
		timeShadow.y = timeText.y + 4;
		timeShadow.text = timeText.text;

		clockStick.x = clock.x + 61;
		clockStick.y = clock.y + 40;

		scoreTextA.color = scoreGraphic.color;

		scoreTextA.text = scoreTextB.text = game.songScore;
		missTextA.text = missTextB.text = game.songMisses;

		timeGraphic.alpha = timeText.alpha = timeShadow.alpha = clock.alpha = clockStick.alpha = game.timeTxt.alpha;
		timeText.text = game.timeTxt.text + "\'\'";

		clockStick.angle = Conductor.songPosition / 50;

		chud.x = ratingsText.x - 2;
		chud.y = ratingsText.y + 14;
		chud.updateHitbox();
		chud.scale.set(ratingsText.width * 0.5, 1.2);

		centerReference.scale.set(ratingsText.width + 1, ratingsText.height / 1.5);
		centerReference.updateHitbox();
		centerReference.x = ratingsText.x - 2;
		centerReference.y = ratingsText.y + 13;

		scorePenis.x = ratingsText.x;
		scorePenis.text = combo;

		if (clockTuah == 0) {
			clockAngle = -6;
		}

		if (clockTuah == 1) {
			clockAngle = 6;
		}

		if (ratingFC != "") {
			final acc = MathUtil.floorDecimal(game.ratingPercent * 100, 2);

			accTextA.text = accTextB.text = '$acc% - ($ratingFC)';
		} else {
			accTextA.text = accTextB.text = "N/A";
		}

		if (zeroScore == 0 && game.songScore <= 0) {
			scoreGraphic.color = FlxColor.RED;
		} else if (zeroScore > 0 && game.songScore <= 0 || game.songScore > 0) {
			scoreGraphic.color = FlxColor.WHITE;
		}

		if (curRating == "epic") {
			ratingsText.text = "BADASS!!!";
			chud.color = 0xffD461BF;
		} else if (curRating == "sick") {
			ratingsText.text = "COOL!!";
			chud.color = 0xffC23AD6;
		} else if (curRating == "good") {
			ratingsText.text = "GOOD!";
			chud.color = 0xff59FFD0;
		} else {
			ratingsText.text = curRating.toUpperCase();
			chud.color = 0xffB7FF59;
		}
	}
} catch(__dsErr:Dynamic) { trace("__ds onUpdate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onUpdate", __dsErr); }}

function goodNoteHit(note) {try {
	if (note.isSustainNote == false && !ClientPrefs.data.hideHud) {
		__dsCancelTween(chud);
		chud.alpha = 0;
		__dsTween(chud, {alpha: 1}, 1, {ease: FlxEase.expoOut});

		__dsCancelTween(ratingsText);
		__dsTween(ratingsText, {x: 30}, 1, {ease: FlxEase.expoOut});
		__dsTween(ratingsText, {x: -200}, 1, {startDelay: 1, ease: FlxEase.quadIn});
	}
} catch(__dsErr:Dynamic) { trace("__ds goodNoteHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("goodNoteHit", __dsErr); }}

function onBeatHit() {try {
	if (!ClientPrefs.data.hideHud) {
		if (curBeat % 1 == 0) {
			zeroScore += 1;
		}

		if (zeroScore > 1) {
			zeroScore = 0;
		}
		if (curBeat % 2 == 0) {
			clockTuah += 1;
		}

		if (clockTuah > 1) {
			clockTuah = 0;
		}
	}
} catch(__dsErr:Dynamic) { trace("__ds onBeatHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("onBeatHit", __dsErr); }}

function onPopUpScore(note, rating) {
	if (!ClientPrefs.data.hideHud)
		curRating = rating.name;
}

