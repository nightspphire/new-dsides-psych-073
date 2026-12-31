// Converted from NightmareVision HScript for Psych Engine 0.7.3
import openfl.filters.ShaderFilter;
import openfl.filters.BlurFilter;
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

var bgX = null;
var bgY = null;
var bg_size = null;
var bg_string = null;
var dark = null;
var high_shader = null;
var contrast = null;
var blammed_lights = null;
var high_timer = null;
var high_effectiveness = null;
var car_beat_to_drive_on = null;
var car_sound = null;
var canDrive = null;
var cT = null;
var gameovervoiceline = null;
var lights = null;
var overlay3 = null;
var cyclops = null;
var alucard = null;
var nene = null;
var darnell = null;
var overlay2 = null;
var scene = null;
var cars = null;
var blur = null;






bgX = -800;
bgY = -500;
bg_size = 1.4;
bg_string = 'backgrounds/week3/week3';
dark = PlayState.SONG.song.toLowerCase() == 'blammed';

function makeStageSprite(x, y, name, path) {
	var sprite = new FlxSprite(x, y);
	__dsSetFrames(sprite, Paths.getSparrowAtlas(path));
	sprite.animation.addByPrefix(name, name, 24, false);
	sprite.animation.play(name);

	return sprite;
}

function onCreate() {try {
	if (dark)
		bg_string = 'backgrounds/week3/week3dark';

	var sky = makeStageSprite(bgX, bgY, 'week_3sky', bg_string);
	sky.scale.set(bg_size, bg_size);
	sky.scrollFactor.set(0.1, 0.1);
	__dsAddBehind(sky);

	var buildingsback = makeStageSprite(bgX, bgY, 'week_3buildings_2', bg_string);
	buildingsback.scale.set(bg_size, bg_size);
	buildingsback.scrollFactor.set(0.3, 0.3);
	__dsAddBehind(buildingsback);

	var buildings = makeStageSprite(bgX, bgY, 'build_week3', bg_string);
	buildings.scale.set(bg_size, bg_size);
	buildings.scrollFactor.set(0.4, 0.4);
	__dsAddBehind(buildings);

	var streets = makeStageSprite(bgX, bgY - (dark ? -200 : 100), 'week_3streets', bg_string);
	streets.scale.set(bg_size, bg_size);
	streets.scrollFactor.set(0.65, 0.65);
	__dsAddBehind(streets);

	lights = makeStageSprite(bgX, bgY + 59, 'week_3lights', bg_string);
	lights.scale.set(bg_size, bg_size);
	lights.scrollFactor.set(0.9, 0.9);
	__dsAddBehind(lights);

	if(dark){
		overlay3 = new FlxSprite(-500, -600).loadGraphic(Paths.image('backgrounds/week3/purple_mult2'));
		overlay3.scrollFactor.set();
		overlay3.setGraphicSize(2400, 2000);
		overlay3.updateHitbox();
		overlay3.blend = 0;
		overlay3.alpha = 0;
		__dsAddBehind(overlay3);
	}


	var floor = makeStageSprite(bgX, lights.y + (dark ? 835 : -65), 'week_3floor', bg_string);
	floor.scale.set(bg_size, bg_size);
	floor.scrollFactor.set(1, 1);
	__dsAddBehind(floor);

	var props = makeStageSprite(floor.x, floor.y - (dark ? 835 : 0), 'week_3props', bg_string);
	props.scale.set(bg_size, bg_size);
	props.scrollFactor.set(1, 1);
	__dsAddBehind(props);

	if (ClientPrefs.data.lowQuality)
		return;

	if (PlayState.SONG.song.toLowerCase() != 'pico') {
		cyclops = new FlxSprite();
		cyclops.frames = Paths.getSparrowAtlas('backgrounds/week3/props');
		cyclops.animation.addByPrefix('idle', 'CyclopsIdle', 24, false);
		cyclops.animation.play('idle');
		__dsAddBehind(cyclops);

		alucard = new FlxSprite();
		alucard.frames = Paths.getSparrowAtlas('backgrounds/week3/props');
		alucard.animation.addByPrefix('idle', 'AlucardIdle', 24, false);
		alucard.animation.play('idle');
		__dsAddBehind(alucard);

		nene = new FlxSprite();
		nene.frames = Paths.getSparrowAtlas('backgrounds/week3/props');
		nene.animation.addByIndices('danceLeft', 'NeneIdle', [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13], "", 24, false);
		nene.animation.addByIndices('danceRight', 'NeneIdle', [14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27], "", 24, false);
		nene.animation.play('danceLeft');
		__dsSetZ(nene, 1);
		__dsAddBehind(nene);

		darnell = new FlxSprite();
		darnell.frames = Paths.getSparrowAtlas('backgrounds/week3/props');
		darnell.animation.addByPrefix('idle', 'DarnellIdle', 24, false);
		darnell.animation.play('idle');
		__dsSetZ(darnell, 1);
		__dsAddBehind(darnell);

		if (dark) {
			for (i in [cyclops, alucard, nene, darnell]) {
				i.color = 0xff7266c1;

				var rim = __dsNewDropShadow();
				__dsFieldSet(rim, 'color', 0x90606059);
				__dsFieldSet(rim, 'distance', 22);
				__dsFieldSet(rim, 'angle', 90);
				__dsFieldSet(rim, 'attachedSprite', i);

				i.animation.onFrameChange.add(() -> {
					__dsNoop(i.frame);
				});

				i.shader = rim;
			}
		}
	}

	if (!dark) {
		var overlay = makeStageSprite(bgX, bgY + 50, 'week_3overlay', bg_string);
		overlay.scale.set(bg_size, bg_size);
		overlay.scrollFactor.set(1, 1);
		__dsSetZ(overlay, 999);
		overlay.blend = 9;
		__dsAddBehind(overlay);

		__dsNoop('bf-cutscene', 0);
		__dsNoop('pico-cutscene', 1);
	} else {
		overlay = new FlxSprite().loadGraphic(Paths.image('backgrounds/week3/purple_mult'));
		overlay.camera = game.camHUD;
		overlay.setGraphicSize(1280, 720);
		overlay.updateHitbox();
		overlay.blend = 0;
		overlay.alpha = 0.125;
		__dsAddBehind(overlay);

		overlay2 = new FlxSprite().loadGraphic(Paths.image('backgrounds/week3/purple_mult'));
		overlay2.camera = game.camHUD;
		overlay2.setGraphicSize(1280, 720);
		overlay2.updateHitbox();
		overlay2.blend = 9;
		overlay2.alpha = 0.5;
		__dsAddBehind(overlay2);
	}

} catch(__dsErr:Dynamic) { trace("__ds onCreate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreate", __dsErr); }}

high_shader = null;
contrast = null;

function onCreatePost() {try {
	__dsInitScript('data/scripts/NoteWarning');
	__dsInitScript('data/scripts/achievements/Week_3');

	if (dark) {
		var p = [game.dadGroup, game.boyfriendGroup, game.gfGroup];
		if (!ClientPrefs.data.lowQuality) {
			p.push(nene);
			p.push(cyclops);
			p.push(alucard);
			p.push(darnell);
		}
		for (i in p)
			i.y -= 75;

		lights.y += 200;

		if (ClientPrefs.data.shaders && ClientPrefs.data.flashing && !ClientPrefs.data.lowQuality) {
			high_shader = __dsNewShader('high');
			__dsCamAddShader(game.camGame, high_shader);

			contrast = __dsNewShader('colorcorrection');
			contrast.setFloat('customred', 0.1);
			contrast.setFloat('customgreen', 0.1);
			contrast.setFloat('customblue', 0.1);
			contrast.setFloat('brightness', -0.1);
			contrast.setFloat('contrast', 1.0);
			contrast.setFloat('saturation', 1.0);
			__dsCamAddShader(game.camGame, contrast);
		}
	}

	if (dark) {
		scene = __dsNewBopper();
		__dsLoadAtlas(scene, 'cutscenes/blammed');
		__dsAddAnimPrefix(scene, 'idle', 'blamletters', 24, false);
		__dsPlayAnim(scene, 'idle');
		scene.visible = false;
		__dsSetZ(scene, 2);
		scene.x += 280;
		__dsAddBehind(scene);

		__dsModFuncOnce(960, endCutscene);
		__dsModFuncOnce(1024, () -> {
			game.camGame.fade(FlxColor.BLACK, 2);
		});
	}

	if (ClientPrefs.data.lowQuality)
		return;

	if (PlayState.SONG.song.toLowerCase() != 'pico') {
		cyclops.setPosition(game.gf.x - 390, game.gf.y + 160);
		alucard.setPosition(game.gf.x + 820, game.gf.y + 230);

		nene.setPosition(game.gf.x - 120, game.gf.y + 240);
		darnell.setPosition(game.gf.x + 550, game.gf.y + 263);
	}
	__dsSetZ(game.boyfriendGroup, 12);
	__dsSetZ(game.dadGroup, 12);

	cars = new FlxSprite(-900, 790);
	cars.frames = Paths.getSparrowAtlas('backgrounds/week3/props');
	cars.animation.addByPrefix('idle', 'CarsAnim', 24, false);
	cars.animation.play('idle');
	cars.setGraphicSize(Std.int(cars.width * 1.2));
	cars.alpha = 0;
	cars.antialiasing = true;
	__dsSetZ(cars, 16);
	cars.flipX = true;
	__dsAddBehind(cars);

	__dsRefreshZ(game);

	blur = __dsNewBlurFilter(0,0);
	game.camHUD.filters = [blur];

} catch(__dsErr:Dynamic) { trace("__ds onCreatePost error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreatePost", __dsErr); }}

blammed_lights = false;
high_timer = 0;
high_effectiveness = 0;

function onUpdate(elapsed) {try {
	if (ClientPrefs.data.lowQuality)
		return;

	if (dark) {
		overlay.alpha = (Conductor.songPosition / songLength) * (0.125);
		overlay2.alpha = (Conductor.songPosition / songLength) * (0.5);
	}

	blur.blurX = FlxMath.lerp(blur.blurX, blammed_lights ? 1 : 0, FlxMath.bound(elapsed * 3, 0, 1));
	blur.blurY = FlxMath.lerp(blur.blurY, blammed_lights ? 1 : 0, FlxMath.bound(elapsed * 3, 0, 1));
	
	if (high_shader != null) {
		high_timer = Conductor.songPosition / 1000;

		high_shader.setFloat('iTime', high_timer);
		high_shader.setFloat('effectiveness', high_effectiveness);

		if (ClientPrefs.data.flashing) {
			high_effectiveness = FlxMath.lerp(high_effectiveness, blammed_lights ? 0.1 : 0, FlxMath.bound(elapsed * 3, 0, 1));
		}
	}
} catch(__dsErr:Dynamic) { trace("__ds onUpdate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onUpdate", __dsErr); }}

function endCutscene() {
	for (i in game.members)
		i.visible = false;

	game.camHUD.visible = false;

	changeCharacter('bf-cutscene', 0);
	__dsPlayAnim(game.boyfriend, 'bf', true);
	game.boyfriend.specialAnim = true;

	changeCharacter('pico-cutscene', 1);
	__dsPlayAnim(game.dad, 'pico', true);
	game.dad.specialAnim = true;

	game.dadGroup.visible = true;
	game.boyfriendGroup.visible = true;

	scene.visible = true;
	__dsPlayAnim(scene, 'idle', true);

	__dsSnapCam(845, 500, true);

	__dsWait(1.6, () -> {
		game.camFollow.x += 45;
	});

	game.camZooming = false;
	__dsTween(game.camGame, {zoom: 0.65}, 0.325, {ease: FlxEase.bounceOut});

}

car_beat_to_drive_on = FlxG.random.int(16, 26);

canDrive = true;

function car_drive(local_curBeat) {
	if (ClientPrefs.data.lowQuality)
		return;

	if (canDrive) {
		canDrive = false;
		car_sound = FlxG.sound.play(Paths.sound('policecarslol'));
		__dsVideoPlay(car_sound);

		__dsWait(1.53, () -> {
			__dsPlayAnimForDuration(game.gf, 'hairBlow', 0.6);
			game.gf.skipDance = true;

			__dsWait(0.6, () -> {
				__dsPlayAnimForDuration(game.gf, 'hairFall', 0.7);
				game.gf.skipDance = false;
				game.gf.animation.finishCallback = function(hairfall:String) {
					canDrive = true;
					game.gf.animation.finishCallback = function(hairfall:String) {}
				}
			});

			cars.alpha = 1;
			cars.animation.play('idle');
			car_beat_to_drive_on = local_curBeat + 4 + FlxG.random.int(25, 45);
		});
	}
}

function onPause() {try {
	if (car_sound != null)
		car_sound.pause();
} catch(__dsErr:Dynamic) { trace("__ds onPause error @" + __dsMark + ": " + __dsErr); __dsLogErr("onPause", __dsErr); }}

function onResume() {try {
	if (car_sound != null)
		car_sound.resume();
} catch(__dsErr:Dynamic) { trace("__ds onResume error @" + __dsMark + ": " + __dsErr); __dsLogErr("onResume", __dsErr); }}

function onBeatHit() {try {
	if (ClientPrefs.data.lowQuality)
		return;

	car_drive(curBeat);

	if (PlayState.SONG.song.toLowerCase() != 'pico') {
		if (nene.animation.curAnim.name == 'danceLeft')
			nene.animation.play('danceRight', true);
		else
			nene.animation.play('danceLeft', true);

		if (curBeat % 2 == 0) {
			for (char in [alucard, cyclops, darnell])
				char.animation.play('idle');
		}

		if (blammed_lights && overlay3 != null) {
			blammed_light();
		}
	}
} catch(__dsErr:Dynamic) { trace("__ds onBeatHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("onBeatHit", __dsErr); }}

function opponentNoteHit(note) {try {
	switch (note.noteType) {
		case 'GunshotNote':
			__dsPlayAnim(game.dad, 'shoot', true);
			game.dad.specialAnim = true;
		case 'ReloadNote':
			__dsPlayAnim(game.dad, 'singRELOAD', true);
			game.dad.specialAnim = true;

			__dsWatchAnim(game.dad, true, () -> {
				__dsPlayAnim(game.dad, 'singRELOAD', true);
				game.dad.specialAnim = true;
			});
	}
} catch(__dsErr:Dynamic) { trace("__ds opponentNoteHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("opponentNoteHit", __dsErr); }}

function onEvent(eventName, value1, value2) {try {
	switch (eventName) {
		case 'Song Events':
			if (ClientPrefs.data.lowQuality)
				return;

			switch (value1) {
				case 'Blammed Lights':
					if (!ClientPrefs.data.flashing)
						return;

					blammed_light();
					blammed_lights = !blammed_lights;
			}
		case 'Play Animation':
			if (value1 == 'burp') {
				__dsWatchAnim(game.dad, true, () -> {
					__dsPlayAnim(game.dad, 'shit', true);
					game.dad.specialAnim = true;
					game.dad.skipDance = true;
				});
			}
	}
} catch(__dsErr:Dynamic) { trace("__ds onEvent error @" + __dsMark + ": " + __dsErr); __dsLogErr("onEvent", __dsErr); }}

cT = null;
function blammed_light() {
	if (overlay3 == null)
		return;
	__dsCancelTween(overlay3);
	overlay3.alpha = 0.9;
	__dsTween(overlay3, {alpha: 0}, 0.625);

	high_effectiveness += 0.15;

	blur.blurX += 3;
	blur.blurY += 3;

	if(contrast != null){
		if(cT != null){
			cT.cancel();
			cT = null;
		}

		cT = FlxTween.num(1.56, 1, 0.3, {onUpdate: (t)->{
			contrast.setFloat('contrast', t.value);
		}});
	}
}



function deathAnimStart() {
	__dsTween(FlxG.sound.music, {volume: 0.5}, 0.2);
	__dsWait(0.2, () -> {
		gameovervoiceline = FlxG.sound.play(Paths.sound('gameoverlines/pico/pico_line_' + FlxG.random.int(1, 10)));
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

