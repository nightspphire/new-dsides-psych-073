// Converted from NightmareVision HScript for Psych Engine 0.7.3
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

var holdSubdivisions = null;
function numericForInterval(start, end, interval, func) {
	var index = start;
	while (index < end) {
		func(index);
		index += interval;
	}
}

function tr(deg) {
	return deg * (3.141592653595 / 180);
}

function onCreate() {try {
	holdSubdivisions = ClientPrefs.data.lowQuality ? 1 : 4;
} catch(__dsErr:Dynamic) { trace("__ds onCreate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreate", __dsErr); }}

function onCreatePost() {try {
	if (true)
		loadModchart();
} catch(__dsErr:Dynamic) { trace("__ds onCreatePost error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreatePost", __dsErr); }}

function loadModchart() {
	for (i in 0...4) {
		__dsModSetValue("transform" + i + "Y", -200, 0);
		__dsModSetValue("alpha" + i, 1, 0);
		__dsModSetValue("confusion" + i, 180, 0);
	}

	__dsModSet(16, "squish", 0.5);
	__dsModEase(16, 20, "squish", 0, 'circOut');

	for (i in 0...4) {
		__dsModEase(72 + i, 80 + i, "transform" + i + "Y", 0, 'quartOut');
		__dsModEase(72 + i, 80 + i, "alpha" + i, 0, 'quadOut');
		__dsModEase(72 + i, 80 + i, "confusion" + i, 0, 'quartOut');
	}

	                                                    
	                                                              

	numericForInterval(16, 135, 16, (s) -> {
		__dsModSet(s, "drunk", .45);
		__dsModEase(s, s + 4, "drunk", 0, 'expoOut');

		__dsModSet(s + 6, "tipsy", -.45);
		__dsModEase(s + 6, s + 8, "tipsy", 0, 'quadOut');

		__dsModSet(s + 8, "drunk", .85);
		__dsModEase(s + 8, s + 14, "drunk", 0, 'expoOut');
		__dsModSet(s + 8, "tipsy", .85);
		__dsModEase(s + 8, s + 14, "tipsy", 0, 'expoOut');
	});

	                                             

	__dsModSet(144, "localrotateY", tr(360 * 3));
	__dsModEase(144, 148, "localrotateY", 0, 'circOut');

	var f = 1;
	numericForInterval(144, 400, 8, (s) -> {
		f *= -1;
		__dsModSet(s, 'transformX', -85 * f);
		__dsModSetP(s, 'mini', -50);
		__dsModEase(s, s + 4, 'transformX', 0, 'cubeOut');
		__dsModEaseP(s, s + 4, "mini", 0, "quadOut");

		__dsModSet(s, "drunk", 1 * f);
		__dsModEase(s, s + 4, "drunk", 0, 'cubeOut');

		__dsModSet(s, "localrotateZ", tr(15) * -f, 0);
		__dsModSet(s, "localrotateZ", tr(15) * f, 1);
		__dsModEase(s, s + 4, "localrotateZ", 0, 'circOut');
		__dsModSet(s, "confusion", 15 * -f, 0);
		__dsModSet(s, "confusion", 15 * f, 1);
		__dsModEase(s, s + 4, "confusion", 0, 'circOut');

		var step = s + 4;

		__dsModSetP(step, 'tipsy', 125);
		__dsModSetP(step, 'tipsyOffset', 25);
		__dsModSet(step, 'transformX', -75);
		__dsModSetP(step, 'mini', -50);
		__dsModEase(step, step + 4, 'transformX', 0, 'cubeOut');
		__dsModEaseP(step, step + 4, 'tipsy', 0, 'cubeOut');
		__dsModEaseP(step, step + 4, 'tipsyOffset', 0, 'cubeOut');
		__dsModEaseP(step, step + 4, "mini", 0, "quadOut");

		__dsModSet(step, "tipsy", 1 * f);
		__dsModEase(step, step + 4, "tipsy", 0, 'cubeOut');

		                                                                          
	});

	var y = ClientPrefs.data.downScroll ? 200 : -200;
	for (i in 0...2) {
		__dsModEase(302, 302 + 3, "transform" + i + "Y", y, 'backIn');
		__dsModSet(302 + 3, 'reverse' + i, 1);
		__dsModSet(302 + 3, "transform" + i + "Y", -y);
		__dsModEase(302 + 3, 302 + 6, "transform" + i + "Y", 0, 'backOut');

		__dsModEase(302, 302 + 3, "transform" + i + "Y", y, 'backIn');
		__dsModSet(302 + 3, 'reverse' + i, 1);
		__dsModSet(302 + 3, "transform" + i + "Y", -y);
		__dsModEase(302 + 3, 302 + 6, "transform" + i + "Y", 0, 'backOut');

		__dsModEase(365, 365 + 3, "transform" + i + "Y", -y, 'backIn');
		__dsModSet(365 + 3, 'reverse' + i, 1);
		__dsModSet(365 + 3, "transform" + i + "Y", y);
		__dsModEase(365 + 3, 365 + 6, "transform" + i + "Y", 0, 'backOut');

		__dsModEase(365, 365 + 3, "transform" + i + "Y", -y, 'backIn');
		__dsModSet(365 + 3, 'reverse' + i, 1);
		__dsModSet(365 + 3, "transform" + i + "Y", y);
		__dsModEase(365 + 3, 365 + 6, "transform" + i + "Y", 0, 'backOut');
	}
	for (i in 2...4) {
		__dsModEase(318, 318 + 3, "transform" + i + "Y", y, 'backIn');
		__dsModSet(318 + 3, 'reverse' + i, 1);
		__dsModSet(318 + 3, "transform" + i + "Y", -y);
		__dsModEase(318 + 3, 318 + 6, "transform" + i + "Y", 0, 'backOut');

		__dsModEase(380, 380 + 3, "transform" + i + "Y", -y, 'backIn');
		__dsModSet(380 + 3, 'reverse' + i, 1);
		__dsModSet(380 + 3, "transform" + i + "Y", y);
		__dsModEase(380 + 3, 380 + 6, "transform" + i + "Y", 0, 'backOut');
	}

	__dsModEase(368, 369, "reverse0", 0, 'cubeInOut');
	__dsModEase(368, 369, "reverse1", 0, 'cubeInOut');
	__dsModEase(383, 386, "reverse2", 0, 'cubeInOut');
	__dsModEase(383, 386, "reverse3", 0, 'cubeInOut');

	var f = 1;
	numericForInterval(400, 650, 8, (s) -> {
		f *= -1;
		__dsModSet(s, 'transformX', -30 * f);
		__dsModSetP(s, 'mini', -25);
		__dsModEase(s, s + 4, 'transformX', 0, 'cubeOut');
		__dsModEaseP(s, s + 4, "mini", 0, "quadOut");

		__dsModSet(s, "drunk", 0.5 * f);
		__dsModEase(s, s + 4, "drunk", 0, 'cubeOut');
		var step = s + 4;

		__dsModSetP(step, 'tipsy', 125);
		__dsModSetP(step, 'tipsyOffset', 25);
		__dsModSet(step, 'transformX', -75);
		__dsModSetP(step, 'mini', -25);
		__dsModEase(step, step + 4, 'transformX', 0, 'cubeOut');
		__dsModEaseP(step, step + 4, 'tipsy', 0, 'cubeOut');
		__dsModEaseP(step, step + 4, 'tipsyOffset', 0, 'cubeOut');
		__dsModEaseP(step, step + 4, "mini", 0, "quadOut");

		__dsModSet(step, "tipsy", 0.5 * f);
		__dsModEase(step, step + 4, "tipsy", 0, 'cubeOut');

		                                                                          
	});

	__dsModEase(400, 408, "opponentSwap", 0.5, 'quartOut');
	__dsModEase(400, 408, "alpha", 0.5, 'quartOut', 1);
	__dsModEase(400, 408, "stealth", 0.125, 'quartOut', 1);
	__dsModEase(400, 408, "transform0X", -112 * 3.25, 'quartOut', 0);
	__dsModEase(400, 408, "transform1X", -112 * 3, 'quartOut', 0);
	__dsModEase(400, 408, "transform2X", 112 * 3, 'quartOut', 0);
	__dsModEase(400, 408, "transform3X", 112 * 3.25, 'quartOut', 0);

	for (i in 0...4)
		__dsModEase(456, 464, "transform" + i + "X", 0, 'quartInOut', 0);

	__dsModEase(456, 464, "transform0X", -112 * 3.25, 'quartOut', 1);
	__dsModEase(456, 464, "transform1X", -112 * 3, 'quartOut', 1);
	__dsModEase(456, 464, "transform2X", 112 * 3, 'quartOut', 1);
	__dsModEase(456, 464, "transform3X", 112 * 3.25, 'quartOut', 1);

	__dsModEase(526, 528, "transformY", y, 'backIn');
	__dsModSet(528, "opponentSwap", 0);
	__dsModSet(528, "reverse", 1);
	__dsModSet(528, "alpha", 0, 1);
	__dsModSet(528, "stealth", 0, 1);
	__dsModSet(528, "transformY", -y);
	for (i in 0...4)
		__dsModSet(528, "transform" + i + "X", 0, 1);
	__dsModEase(528, 530, "transformY", 0, 'backOut');

	__dsModSet(550, "localrotateX", tr(360));
	__dsModEase(550, 555, "localrotateX", 0, 'backInOut');
	__dsModEase(550, 555, "reverse", 0, 'backInOut');

	__dsModEase(592, 594, "opponentSwap", -0.125, 'quartOut');
	__dsModEase(592, 594, "stretch", 0.325, 'quintOut');
	__dsModEase(592, 594, "confusion", 20, 'quintOut');
	__dsModEase(596, 598, "opponentSwap", 0, 'bounceOut');
	__dsModEase(596, 598, "stretch", 0, 'bounceOut');
	__dsModEase(596, 598, "confusion", 0, 'bounceOut');

	__dsModEase(616, 618, "opponentSwap", 0.125, 'quartOut');
	__dsModEase(616, 618, "stretch", 0.25, 'quintOut');
	__dsModEase(616, 618, "flip", 0.125, 'quintOut');
	__dsModEase(616, 618, "confusion", -20, 'quintOut');

	__dsModEase(622, 626, "opponentSwap", -0.125, 'quintOut');
	__dsModEase(622, 626, "confusion", 20, 'quintOut');

	__dsModEase(626, 628, "flip", 0, 'bounceOut');
	__dsModEase(626, 628, "stretch", 0, 'bounceOut');
	__dsModEase(626, 628, "opponentSwap", 0, 'bounceOut');
	__dsModEase(626, 628, "confusion", 0, 'bounceOut');

	__dsModEase(654, 656, "alpha", 0.5, 'quartInOut', 1);
	__dsModEase(654, 656, "stealth", 0.25, 'quartInOut', 1);
	__dsModEase(654, 656, "transformX", -50, 'quartInOut');
	__dsModSet(656, "transformX", 0);

	__dsModFunc(656, 788, function(event:CallbackEvent, cDS:Float) {
		var pos = (cDS - 656) / 4;

		for (pn in 1...3) {
			for (col in 0...4) {
				var cPos = col * -112;
				if (pn == 2)
					cPos = cPos - 620;
				var c = (pn - 1) * 4 + col;
				var mn = pn == 2 ? 0 : 1;

				var cSpacing = 112;
				var newPos = (((col * cSpacing + (pn - 1) * 640 + pos * cSpacing) % (1280))) - 176;
				__dsModSetValue("transform" + col + "X", cPos + newPos, mn);
			}
		}
	});

	var poop = 1;
	numericForInterval(656, 904, 4, (step) -> {
		poop *= -1;
		__dsModSet(step, "confusion", 10 * poop);
		__dsModEase(step, step + 4, "confusion", 0);

		__dsModSet(step, "squish", 0.2);
		__dsModEase(step, step + 4, 'squish', 0, 'quintOut');
	});

	__dsModEase(717, 720, "transformY", y, 'backIn');
	__dsModSet(720, "reverse", 1);
	__dsModSet(720, "transformY", -y);
	__dsModEase(720, 723, "transformY", 0, 'backOut');

	__dsModEase(782, 790, "reverse", 0, 'backInOut');
	__dsModEase(782, 790, "receptorScroll", 1, 'backInOut');
	__dsModEase(782, 790, "sudden", 0.85, 'backInOut');
	__dsModEase(782, 790, "suddenOffset", 0.85, 'backInOut');

	for (i in 0...4)
		__dsModEase(894, 906, "transform" + i + "X", 0, 'backInOut');
	__dsModEase(900, 904, "receptorScroll", 0, 'backInOut');

	__dsModEase(912, 916, "beat", 0.25, 'backInOut');
	__dsModEase(912, 916, "alpha", 0.85, 'backInOut', 1);
	__dsModEase(912, 916, "opponentSwap", 0.5, 'backInOut');

	__dsModSet(912, "localrotateY", (360 * 2) * (3.14159265359 / 180));
	__dsModEase(912, 920, "localrotateY", 0, 'quartOut');

	var poop = 1;
	numericForInterval(912, 1168, 4, (step) -> {
		poop *= -1;
		__dsModSet(step, "confusion", 10 * poop);
		__dsModEase(step, step + 4, "confusion", 0);

		__dsModSet(step, "squish", 0.2);
		__dsModEase(step, step + 4, 'squish', 0, 'quintOut');
	});

	var counter = -1;
	var counter2 = -1;
	numericForInterval(912, 1168, 8, (step) -> {
		counter *= -1;
		counter2 += 1;
		if (counter2 >= 8)
			counter2 = 0;

		__dsModSet(step, "mini", -0.625);
		__dsModEase(step, step + 4, "mini", 0, "quartOut");
		__dsModSet(step, "drunk", -1.25 * counter);
		__dsModEase(step, step + 4, "drunk", 0, "quartOut");

		__dsModSet(step + 4, "mini", -0.625);
		__dsModEase(step + 4, step + 8, "mini", 0, "quartOut");
		__dsModSet(step + 4, "tipsy", 0.75 * counter);
		__dsModEase(step + 4, step + 8, "tipsy", 0, "quartOut");
		__dsModSet(step + 4, "drunk", 1.25 * counter);
		__dsModEase(step + 4, step + 8, "drunk", 0, "quartOut");
	});

	__dsModSet(1040, "localrotateX", tr(360));
	__dsModEase(1040, 1048, "localrotateX", 0, 'backInOut');
	__dsModEase(1040, 1048, "reverse", 1, 'backInOut');

	                                                     
	__dsModEase(1168, 1168 + 16, "reverse", 0, 'quadOut');
	__dsModEase(1168, 1168 + 16, "opponentSwap", 0, 'quadOut');
	__dsModEase(1168, 1200, "beat", 0, 'quadInOut');
	__dsModEase(1168, 1200, "alpha", 0, 'quadInOut');
	__dsModEase(1168, 1200, "stealth", 0, 'quadInOut');

	__dsModSet(1296, "localrotateY", (360 * 2) * (3.14159265359 / 180));
	__dsModEase(1296, 1304, "localrotateY", 0, 'quartOut');

	var f = 1;
	numericForInterval(1296, 1550, 8, (s) -> {
		f *= -1;
		__dsModSet(s, 'transformX', -85 * f);
		__dsModSetP(s, 'mini', -50);
		__dsModEase(s, s + 4, 'transformX', 0, 'cubeOut');
		__dsModEaseP(s, s + 4, "mini", 0, "quadOut");

		__dsModSet(s, "drunk", 1 * f);
		__dsModEase(s, s + 4, "drunk", 0, 'cubeOut');

		__dsModSet(s, "localrotateZ", tr(15) * -f, 0);
		__dsModSet(s, "localrotateZ", tr(15) * f, 1);
		__dsModEase(s, s + 4, "localrotateZ", 0, 'circOut');
		__dsModSet(s, "confusion", 15 * -f, 0);
		__dsModSet(s, "confusion", 15 * f, 1);
		__dsModEase(s, s + 4, "confusion", 0, 'circOut');

		var step = s + 4;

		__dsModSetP(step, 'tipsy', 125);
		__dsModSetP(step, 'tipsyOffset', 25);
		__dsModSet(step, 'transformX', -75);
		__dsModSetP(step, 'mini', -50);
		__dsModEase(step, step + 4, 'transformX', 0, 'cubeOut');
		__dsModEaseP(step, step + 4, 'tipsy', 0, 'cubeOut');
		__dsModEaseP(step, step + 4, 'tipsyOffset', 0, 'cubeOut');
		__dsModEaseP(step, step + 4, "mini", 0, "quadOut");

		__dsModSet(step, "tipsy", 1 * f);
		__dsModEase(step, step + 4, "tipsy", 0, 'cubeOut');
	});

	for (i in 0...2) {
		__dsModEase(1455, 1455 + 3, "transform" + i + "Y", y, 'backIn');
		__dsModSet(1455 + 3, 'reverse' + i, 1);
		__dsModSet(1455 + 3, "transform" + i + "Y", -y);
		__dsModEase(1455 + 3, 1455 + 6, "transform" + i + "Y", 0, 'backOut');

		__dsModEase(1455, 1455 + 3, "transform" + i + "Y", y, 'backIn');
		__dsModSet(1455 + 3, 'reverse' + i, 1);
		__dsModSet(1455 + 3, "transform" + i + "Y", -y);
		__dsModEase(1455 + 3, 1455 + 6, "transform" + i + "Y", 0, 'backOut');
	}
	for (i in 2...4) {
		__dsModEase(1471, 1471 + 3, "transform" + i + "Y", y, 'backIn');
		__dsModSet(1471 + 3, 'reverse' + i, 1);
		__dsModSet(1471 + 3, "transform" + i + "Y", -y);
		__dsModEase(1471 + 3, 1471 + 6, "transform" + i + "Y", 0, 'backOut');
	}

	for (i in 0...4) {
		__dsModEase(1515, 1515 + 3, "transform" + i + "Y", y, "backIn");
		__dsModSet(1513 + 3, "transform" + i + "Y", -y);
		__dsModSet(1513 + 3, "reverse" + i, 0);
		__dsModEase(1513 + 3, 1513 + 6, "transform" + i + "Y", 0, 'backOut');
	}

	__dsModEase(1550, 1584, "alpha", 1);
	__dsModEase(1550, 1584, "confusion", 360);
	__dsModEase(1550, 1584, "centerrotateY", tr(360 * 1.5));
}

