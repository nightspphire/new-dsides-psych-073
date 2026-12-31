// Converted from NightmareVision HScript for Psych Engine 0.7.3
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

var col = null;
var colors = null;
var colorHUD = null;
var glitch = null;
var glitch2 = null;
var chroma = null;
var mosaic = null;
var pix = null;
var black = null;
var charCam = null;
var starCam = null;
var stars = null;
var bitchMode = null;
var STOPIT = null;
var e = null;
var lastFirework = null;
var scale_amnt = null;
var fuck = null;
var flip = null;
var cameraSpeed = null;
var canFirework = null;
var firework = null;



col = [255, 50, 230];

colors = __dsNewShader('color-BLACK');
colors.setFloat('dist', 0.125);
colors.setFloat('intensity', 1.0);
colors.setFloat('red', 0.0);
colors.setFloat('green', 0.0);
colors.setFloat('blue', 0.0);
colors.setFloat('red2', col[0] / 255);
colors.setFloat('green2', col[1] / 255);
colors.setFloat('blue2', col[2] / 255);

colorHUD = null;
glitch = null;
glitch2 = null;
chroma = null;
mosaic = null;

function setupShaders()
{
	colorHUD = __dsNewShader('blue');
	colorHUD.setFloat('hue', 1.7);
	colorHUD.setFloat('hueBlend', 0.0);
	colorHUD.setFloat('pix', 0.0001);

	glitch = __dsNewShader('glitch');
	glitch.setFloat('GlitchAmount', 0.6);

	glitch2 = __dsNewShader('glitch');
	glitch2.setFloat('GlitchAmount', 0.6);

	chroma = __dsNewShader('chromaticaberration');
	chroma.setFloat('distortValue', 1.0);

	mosaic = __dsNewShader('mosaic');
	mosaic.setFloatArray('uBlocksize', [15, 15]);
}

pix = 1;





bitchMode = false;
STOPIT = false;

function onCreatePost() {try {
	if(true) loadModchart();
	if(ClientPrefs.data.lowQuality) return;

	starCam = new FlxCamera(0, 0, 1280, 720, 1);
	__dsCamInsert(starCam, FlxG.cameras.list.indexOf(game.camHUD), false);
	starCam.bgColor = 0x0;
	starCam.visible = false;

	charCam = new FlxCamera(0, 0, 1280, 720, 1);
	__dsCamInsert(charCam, FlxG.cameras.list.indexOf(game.camHUD), false);
	followingCams.push(charCam);
	charCam.bgColor = 0x0;
	charCam.visible = false;

	black = new FlxSprite().makeGraphic(1280 * 3, 720 * 3, FlxColor.BLACK);
	black.screenCenter();
	black.scrollFactor.set();
	black.alpha = 0.0001;
	__dsAddBehind(black);

	stars = __dsNewBackdrop(null, 0, -30, -15);
	stars.frames = Paths.getSparrowAtlas("backgrounds/week4/stars");
	stars.animation.addByPrefix("idle", 'PATTERN', 24, true);
	stars.animation.play('idle');
	stars.color = FlxColor.fromRGB(col[0], col[1], col[2]);
	stars.camera = starCam;
	__dsSetScale(stars, 0.5, 0.5);
	stars.alpha = 0.3;
	stars.velocity.set(90, 90);
	__dsAddBehind(stars);


	if(ClientPrefs.data.shaders){
		setupShaders();
		__dsCamAddShader(game.camHUD, colorHUD);

		var barrel = __dsNewShader('barrel');
		barrel.setFloat('dis1', -0.5);
		__dsCamAddShader(starCam, barrel);
		__dsCamAddShader(starCam, chroma);
		__dsCamAddShader(starCam, mosaic);
		__dsCamAddShader(starCam, glitch);

		__dsCamAddShader(charCam, colors);
		__dsCamAddShader(charCam, chroma);
		__dsCamAddShader(charCam, glitch2);
	}

	                    
	game.camGame.visible = false;

	__dsModFuncOnce(0, () -> {
		game.camGame.flash(FlxColor.BLACK, 2);

		game.camGame.zoom = 1.1;
		__dsTween(game.camGame, {zoom: game.defaultCamZoom}, 1.3, {ease: FlxEase.quadOut});
		game.camGame.visible = true;
	});

	__dsModFuncOnce(1196, () -> {
		__dsTween(black, {alpha: 1}, 0.1);
	});

	__dsModFuncOnce(1200, () -> {
		bitch(true);
		if(ClientPrefs.data.lowQuality || !ClientPrefs.data.shaders)
			game.defaultCamZoom = 0.6;

		if(ClientPrefs.data.shaders)
			colorHUD.setFloat('hueBlend', 2.0);
	
		starCam.visible = charCam.visible = true;

		game.camGame.zoom = game.defaultCamZoom = 0.9;
		__dsSnapCam(__dsCharCamPos(game.dad).x - 175, __dsCharCamPos(game.dad).y + 20, true);
		game.camZoomingMult = 1.4;

		game.camHUD.flash(FlxColor.fromRGB(col[0], col[1], col[2]));
		game.camGame.alpha = 0;

		game.boyfriend.visible = false;
	});

	var counter = 1;
	numericForInterval(1200, 1263, 4, (step) -> {
		__dsModFuncOnce(step, () -> {
			counter *= -1;

			__dsCancelTween(charCam);
			game.camGame.angle = 5 * counter;
			__dsTween(game.camGame, {angle: 0}, 0.2, {ease: FlxEase.circOut});

			__dsCancelTween(PlayState.instance);
			game.defaultCamZoom = game.camGame.zoom = 0.525;
			__dsTween(PlayState.instance, {defaultCamZoom: 0.65}, 0.3, {ease: FlxEase.quadOut});

			starCam.shake(0.005, 0.2);
			charCam.shake(0.005, 0.2);
		});
	});

	__dsModFuncOnce(1264, () -> {
		game.boyfriend.visible = true;
		game.dad.visible = false;
		__dsSnapCam(__dsCharCamPos(game.boyfriend).x + 325, __dsCharCamPos(game.boyfriend).y + 20, true);
	});

	var counter = 1;
	numericForInterval(1264, 1311, 4, (step) -> {
		__dsModFuncOnce(step, () -> {
			counter *= -1;

			__dsCancelTween(game.camGame);
			game.camGame.angle = 5 * counter;
			__dsTween(game.camGame, {angle: 0}, 0.2, {ease: FlxEase.circOut});

			__dsCancelTween(PlayState.instance);
			game.defaultCamZoom = game.camGame.zoom = 0.6125;
			__dsTween(PlayState.instance, {defaultCamZoom: 0.7125}, 0.3, {ease: FlxEase.quadOut});

			starCam.shake(0.00325, 0.2);
			charCam.shake(0.00325, 0.2);
		});
	});

	__dsModFuncOnce(1311, () -> {
		bitchMode = false;

		__dsCancelTween(PlayState.instance);
		__dsCancelTween(charCam);

		if(ClientPrefs.data.shaders)
		{
			FlxTween.num(colorHUD.getFloat('hueBlend'), 0.0, 0.3, {
				onUpdate: (t) -> {
					colorHUD.setFloat('hueBlend', t.value);
				}
			});
		}

		game.dad.visible = true;
		game.dad.alpha = 0;
		__dsTween(game.dad, {alpha: 1}, 0.3);

		game.camGame.visible = true;
		__dsTween(game.camGame, {angle: 0}, 0.2, {ease: FlxEase.circOut});

		__dsTween(black, {alpha: 0.001}, 0.3, {startDelay: 0.1});

		__dsTween(charCam, {alpha: 0.001}, 0.3);
		__dsTween(starCam, {alpha: 0.001}, 0.3);

		cameraSpeed = 3;

		__dsTween(PlayState.instance, {defaultCamZoom: 0.645}, 0.3, {ease: FlxEase.bounceOut});
		__dsTween(game.camFollow, {x: __dsCharCamPos(game.boyfriend).x - 250, y: __dsCharCamPos(game.boyfriend).y - 75}, 0.075, {ease: FlxEase.backOut});
		                                         
	});

	__dsModFuncOnce(1323, () -> {
		cameraSpeed = 1;
		__dsTween(PlayState.instance, {defaultCamZoom: 0.725}, 0.4, {ease: FlxEase.backIn});
		__dsTween(black, {alpha: 1}, 0.4);
	});

	__dsModFuncOnce(1328, () -> {
		bitchMode = true;

		for (i in [charCam, starCam])
			__dsTween(i, {alpha: 1}, 0.4);

		if(ClientPrefs.data.shaders)
		{
			FlxTween.num(colorHUD.getFloat('hueBlend'), 3.0, 0.3, {
				onUpdate: (t) -> {
					colorHUD.setFloat('hueBlend', t.value);
				}
			});
		}

		stars.velocity.set(150, 150);

		__dsCancelTween(PlayState.instance);
		game.defaultCamZoom = 0.4;
	});

	__dsModFuncOnce(1584, () -> {
		__dsTween(game.camGame, {angle: 0}, 0.2, {ease: FlxEase.circOut});

		__dsTween(black, {alpha: 0.001}, 0.3, {startDelay: 0.1});

		__dsTween(charCam, {alpha: 0.001}, 0.3);
		__dsTween(starCam, {alpha: 0.001}, 0.3);

		if(ClientPrefs.data.shaders)
		{
			FlxTween.num(colorHUD.getFloat('hueBlend'), 0.5, 0.3, {
				onUpdate: (t) -> {
					colorHUD.setFloat('hueBlend', t.value);
				}
			});
		}

		game.camGame.alpha = 1;

		__dsTween(PlayState.instance, {defaultCamZoom: 0.675}, 0.25, {ease: FlxEase.bounceOut});
		__dsTween(game.camFollow, {x: __dsCharCamPos(game.dad).x, y: __dsCharCamPos(game.dad).y}, 0.3, {
			ease: FlxEase.bounceOut,
			onComplete: () -> {
				game.isCameraOnForcedPos = false;
			}
		});
	});

	__dsModFuncOnce(2060, ()->{
		for(i in fireworks)
		{
			__dsCancelTween(i);
			i.visible = false;
			i.y = 800;
		}
		STOPIT = true;
	});
	                        
	                                                              

	__dsModFuncOnce(2092, ()->{
		canFirework = false;
		
		for(i in [fireworks[0], fireworks[3]])
		{
			i.x -= 150;
			i.color = FlxColor.WHITE;
			i.visible = true;
			__dsPlayAnim(i, 'start', true);
		}

		__dsWait(1.1, ()->{
			fireworks[0].playAnim('mom', true);
			fireworks[3].playAnim('bf', true);
		});	});

	__dsModFuncOnce(2096, ()->{
		game.defaultCamZoom = 0.615;
		game.camFollow.y -= 85;
		canFirework = false;

		__dsTween(game.camHUD, {alpha: 0}, 1);
	});
} catch(__dsErr:Dynamic) { trace("__ds onCreatePost error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreatePost", __dsErr); }}

function bitch(val) {
	bitchMode = val;

	if (val) {
		game.camGame.visible = false;

		game.dad.cameras = game.boyfriend.cameras = [charCam, game.camGame];
	}
}

e = 0;

function onUpdate(elapsed) {try {
	if(ClientPrefs.data.lowQuality) return;

	if (bitchMode) {
		stars.alpha = FlxMath.lerp(stars.alpha, ClientPrefs.data.flashing ? 0 : 0.8, FlxMath.bound(0, 1, elapsed * 6));

		e += elapsed * 0.8;

		if(ClientPrefs.data.shaders)
		{
			chroma.setFloat('iTime', e);
			chroma.setFloat('distortValue', FlxMath.lerp(chroma.getFloat('distortValue'), 0, FlxMath.bound(0, 1, elapsed * 2.5)));

			glitch.setFloat('iTime', e);
			glitch.setFloat('GlitchAmount', FlxMath.lerp(glitch.getFloat('GlitchAmount'), 0, FlxMath.bound(0, 1, elapsed * 2.5)));

			glitch2.setFloat('iTime', e);
			glitch2.setFloat('GlitchAmount', glitch.getFloat('GlitchAmount') * 0.3);

			pix = FlxMath.lerp(pix, 1, FlxMath.bound(elapsed * 6, 0, 1));
			mosaic.setFloatArray('uBlocksize', [pix, pix]);
		}
	}

	charCam.angle = game.camGame.angle;
} catch(__dsErr:Dynamic) { trace("__ds onUpdate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onUpdate", __dsErr); }}

lastFirework = 0;
function onBeatHit() {try {
	if(ClientPrefs.data.lowQuality) return;
	if (bitchMode) {
		stars.alpha = 1.0;
		pix = 6;

		if(ClientPrefs.data.shaders)
		{
			glitch.setFloat('GlitchAmount', 0.45);
			chroma.setFloat('distortValue', 3);
		}
	} 
	
	if(canFirework && !STOPIT)
	{
		canFirework = false;
		lastFirework = FlxG.random.int(0, fireworks.length - 1, [lastFirework]);
		firework = fireworks[lastFirework];
		
		final choice = FlxG.random.int(0,3);
		firework.visible = true;
		firework.color = __dsDefaultNoteColors[choice].r;
		__dsPlayAnim(firework, 'start', true);
		__dsWait(1.1, ()->{
			__dsPlayAnim(firework, choice+1, true);
			__dsWait(0.3, ()->{canFirework = !STOPIT;});
		});
	}
} catch(__dsErr:Dynamic) { trace("__ds onBeatHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("onBeatHit", __dsErr); }}

function loadModchart() {
	__dsInitScript('data/scripts/achievements/Modcharts');
	__dsModSetValue("suddenOffset", 1.3);
	__dsModSetValue("spiralZPeriod", 0.7);
	__dsModSetValue("spiralXPeriod", 0.7);

	for (i in 0...4) {
		__dsModSetValue('alpha$i', 1);
		__dsModSetValue('confusion$i', -22.5 * i);

		__dsModSet(12 + (i / 2), 'alpha$i', 0);
		__dsModEase(12 + (i / 2), 13 + (i / 2), 'confusion$i', 0, 'quadOut');
	}

	var flip = 1;
	numericForInterval(16, 125, 16, (step) -> {
		flip *= -1;

		__dsModEase(step + 3, step + 13, "flip", -0.225, 'quadIn');
		__dsModEase(step + 13, step + 15.5, "flip", 0, 'circOut');

		for (i in 0...4) {
			__dsModEase(step + 3, step + 13, 'confusion$i', (15 + (i * 1.5)) * flip, 'quartIn');
			__dsModEase(step + 13, step + 15.5, 'confusion$i', 0, 'bounceOut');
		}
	});

	__dsModSet(126, "stretch", 0.3);

	__dsModSet(127, "stretch", 0.0);
	__dsModSet(127, "squish", 0.3);

	__dsModSet(128, "squish", 0.0);
	__dsModSet(128, "mini", -0.3);
	__dsModEase(128, 131, "mini", 0, 'circOut');

	__dsModEase(138, 144, "mini", -0.125, "quadIn");
	__dsModEase(138, 144, "transformZ", 0.125, "quadIn");

	__dsModSet(144, "localrotateY", FlxAngle.TO_RAD * 360);
	__dsModEase(144, 148, "localrotateY", 0, 'elasticOut');
	__dsModEase(144, 148, "mini", 0, 'elasticOut');
	__dsModEase(144, 148, "transformZ", 0, 'elasticOut');

	numericForInterval(144, 272, 4, (step) -> {
		bounce(step);
	});

	__dsModEase(272, 276, "transformX", 0, 'quadOut');
	__dsModEase(272, 336, "drunk", 0.7, 'quadInOut');
	__dsModEase(272, 336, "tipsy", 0.675, 'quadInOut');

	__dsModEase(390, 400, "opponentSwap", 0.5, 'quadInOut');
	__dsModEase(390, 400, "alpha", 0.8, 'quadInOut', 1);

	__dsModSet(400, "localrotateZ", FlxAngle.TO_RAD * 22.5);
	__dsModSet(400, "confusion", 22.5);
	__dsModSet(400, "reverse", 1, 1);

	__dsModSet(404, "localrotateZ", FlxAngle.TO_RAD * -22.5);
	__dsModSet(404, "confusion", -22.5);

	__dsModSet(408, "localrotateZ", 0);
	__dsModSet(408, "confusion", 0);
	__dsModSet(408, "localrotateY", FlxAngle.TO_RAD * 22.5);

	__dsModSet(411, "tipsy", 0);
	__dsModSet(411, "drunk", 0);
	__dsModSet(411, "localrotateY", FlxAngle.TO_RAD * -45);
	__dsModSet(414, "localrotateY", FlxAngle.TO_RAD * 45 * 0.5);
	__dsModSet(415, "localrotateY", FlxAngle.TO_RAD * 22.5 * -0.25);
	__dsModSet(416, "localrotateY", 0);
	__dsModSet(417, "flip", 1);
	__dsModSet(418, "flip", 0);
	__dsModSet(418, "invert", 1);
	__dsModSet(420, "invert", 0);

	__dsModSet(424, "stretch0", 0.3);
	__dsModSet(424, "squish1", 0.3);
	__dsModSet(424, "stretch2", 0.3);
	__dsModSet(424, "squish3", 0.3);

	__dsModSet(427, "stretch0", 0.0);
	__dsModSet(427, "squish0", 0.3);

	__dsModSet(427, "stretch1", 0.3);
	__dsModSet(427, "squish1", 0.0);

	__dsModSet(427, "stretch2", 0.0);
	__dsModSet(427, "squish2", 0.3);

	__dsModSet(427, "stretch3", 0.3);
	__dsModSet(427, "squish3", 0.0);

	for (i in 0...4) {
		__dsModSet(430, 'confusion$i', 360);

		__dsModEase(430 + (i / 2), 431 + (i / 2), 'confusion$i', 0, 'elasticOut');
		__dsModEase(430 + (i / 2), 431 + (i / 2), 'stretch$i', 0, 'elasticOut');
		__dsModEase(430 + (i / 2), 431 + (i / 2), 'squish$i', 0, 'elasticOut');
	}
	__dsModEase(430, 432, "alpha", 0, 'quadOut', 1);
	__dsModEase(430, 432, "opponentSwap", -0.075, 'quadOut');
	__dsModEase(430, 432, "reverse", 0, 'quadOut');
	__dsModEase(430, 432, "transformY", ClientPrefs.data.downScroll ? 55 : -35, 'quadOut');

	numericForInterval(432, 687, 4, (step) -> {
		bang(step);
	});

	__dsModFunc(430, 688 + 12, (event, step) -> {
		var prog = 0;
		var inLen = 2;
		var outLen = 12;
		var localStep = step - (428 - 4);
		var endStep = 688 - 428;

		if (localStep <= inLen)
			prog = localStep / inLen;
		else if (localStep >= endStep + outLen)
			prog = 0;
		else if (localStep >= endStep)
			prog = 1 - ((localStep - endStep) / outLen);
		else
			prog = 1;

		final s = FlxMath.fastSin(Math.PI * 0.5 * (step / 2));
		final c = FlxMath.fastCos(Math.PI * 0.5 * (step / 2));

		__dsModSetValue("transformX", c * 15 * prog, 0);
		__dsModSetValue("transformX", c * -15 * prog, 1);
		__dsModSetValue("transformY-a", -Math.abs(s * 45 * prog));

		final rad = (c / 7) * prog;

		__dsModSetValue("localrotateZ", rad, 0);
		__dsModSetValue("confusion", rad / FlxAngle.TO_RAD, 0);

		__dsModSetValue("localrotateZ", -1 * rad, 1);
		__dsModSetValue("confusion", -1 * rad / FlxAngle.TO_RAD, 1);
	});

	__dsModEase(700, 704, "transformX", 0, 'quadInOut');
	__dsModEase(700, 704, "transformY-a", 0, 'quadInOut');
	__dsModEase(700, 704, "confusion", 0, 'quadInOut');
	__dsModEase(700, 704, "localrotateZ", 0, 'quadInOut');

	__dsModEase(688, 700, "tipsy", 0.2, 'quadInOut');
	__dsModEase(688, 700, "drunk", 0.2, 'quadInOut');
	__dsModEase(688, 700, "tornado", 0.6, 'quadInOut');
	__dsModEase(688, 700, "spiralZ", 0.8, 'quadInOut');
	__dsModEase(688, 700, "localrotateX", 45 * FlxAngle.TO_RAD * (ClientPrefs.data.downScroll ? -1 : 1), 'quadInOut');

	__dsModEase(688, 700, "sudden", 1.0, 'quadInOut');
	__dsModEase(688, 700, "transformY", ClientPrefs.data.downScroll ? 50 : -50, 'quadInOut');
	__dsModEase(688, 700, "opponentSwap", 0, 'quadInOut');

	numericForInterval(816, 943, 4, (step) -> {
		bounce(step);
	});

	__dsModSet(944, "localrotateY", FlxAngle.TO_RAD * 360);
	__dsModEase(944, 948, "localrotateY", 0, 'elasticOut');

	for (i in [
		'localrotateX',
		'tipsy',
		'drunk',
		'tornado',
		'spiralZ',
		'sudden',
		'transformY',
		'transformZ'
	])
		__dsModEase(944, 948, i, 0, 'bounceOut');

	var h = 1.5;
	numericForInterval(944, 1176, 16, (step) -> {
		final isReverse = Math.floor(step / 16) % 2 == 1;

		for (i in 0...4) {
			final ID = isReverse ? (3 - i) : i;

			final start = (step + (1.7 * ID));
			final end = (step + (5.2 + (2.8 * ID)));
			final half = (start + end) / 2;

			__dsModSet(step, 'confusion$ID', 360);
			__dsModEase(start, end, 'confusion$ID', 0, 'backInOut');

			__dsModEase(start, half, ("mini" + (ID) + "X"), -0.3, 'quintIn');
			__dsModEase(half, end, ("mini" + (ID) + "X"), 0.0, 'quadOut');
			__dsModEase(start, half, ("mini" + (ID) + "Y"), -0.3, 'quintIn');
			__dsModEase(half, end, ("mini" + (ID) + "Y"), 0.0, 'quadOut');
		}

		__dsModEase(step, step + 8, 'flip', -0.1, 'quadIn');
		__dsModEase(step + 8, step + 13.5, 'flip', 0.0, 'circOut');
		__dsModEase(step, step + 8, 'drunk', 0.3, 'quadIn');
		__dsModEase(step + 8, step + 13.5, 'drunk', 0.0, 'backOut');

		__dsModEase(step, step + 8, 'xmod', 0.5, 'quadIn');
		__dsModEase(step + 8, step + 16, 'xmod', 1.0, 'quadOut');

		__dsModEase(step, step + 8, 'hidden', 0.5, 'quartInOut');
		__dsModEase(step + 8, step + 16, 'hidden', 0.0, 'quartInOut');

		__dsModEase(step, step + 8, 'tornado', -0.6, 'quadIn');
		__dsModEase(step + 8, step + 16, 'tornado', 0.0, 'quadOut');
		                                                                         
	});

	__dsModEase(1196, 1198, "boost", 0);
	__dsModEase(1196, 1198, "alpha", 1);

	__dsModSet(1200, "alpha", 0, 1);
    
	var fuck = -1;
	numericForInterval(1200, 1311, 4, (step) -> {
		fuck *= -1;

		__dsModSet(step, "localrotateZ", (FlxAngle.TO_RAD * 15) * fuck);
		__dsModSet(step, "confusion", 15 * fuck);

		__dsModEase(step, step + 3.2, 'localrotateZ', (FlxAngle.TO_RAD * 8) * fuck, 'quartOut');
		__dsModEase(step, step + 3.2, 'confusion', 8 * fuck, 'quartOut');

		__dsModSet(step, "mini", -0.4);
		__dsModSet(step, "brake", 0.8);
		__dsModSet(step, "tornado", 1.1);
        __dsModSet(step, "spiralX", 1.1);


		__dsModSet(step, "xmod", 1.3);
		__dsModEase(step, step + 3, "xmod", 1.0, 'circOut');

		for (i in ['tornado', 'brake', 'mini', 'spiralX'])
			__dsModEase(step, step + 3.5, i, 0, 'quadOut');
	});

	__dsModEase(1256, 1260, "alpha", 1, 'linear', 1);
	__dsModEase(1256, 1260, "alpha", 0, 'linear', 0);

	__dsModEase(1312, 1316, "xmod", 1.0, 'quadOut');
	__dsModEase(1312, 1316, "spiralX", 0, 'quadOut');
	__dsModEase(1312, 1316, "localrotateZ", 0, 'quadOut');
	__dsModEase(1312, 1316, "confusion", 0, 'quadOut');

	__dsModEase(1315, 1328, "opponentSwap", 1.0, 'quartInOut');
	__dsModEase(1324, 1328, "alpha", 0.6, 'linear', 1);
	__dsModEase(1324, 1328, "reverse", 1, 'bounceOut', 1);

	  
                                                              
                                                                       
                                                         
                                                                                                          
    
	var e = 0;
	__dsModFunc(1328, 1584, (ev, step) -> {
		e += FlxG.elapsed;

		final speed = 2;
		final t = e * speed;

		final formuler = (Math.sin(t - (1.5 * Math.PI)) / 2) + 1 / 2;
		final formuler2 = Math.sin(t) * 0.125;
		final formuler3 = Math.sin(t) * -0.125;

		__dsModSetValue("opponentSwap", formuler);
		__dsModSetValue("transformZ", formuler2, 0);
		__dsModSetValue("transformZ", formuler3, 1);
	});

	var flip = 1;
	numericForInterval(1328, 1584, 4, (step) -> {
		flip *= -1;
		__dsModEase(step, step + 3, "transformX", 15 * flip, 'circOut');

		__dsModSet(step, "confusion", 15 * flip);
		__dsModEase(step, step + 3, "confusion", 0, 'circOut');

		__dsModSet(step, "localrotateZ", (15 * FlxAngle.TO_RAD) * flip);
		__dsModEase(step, step + 3, "localrotateZ", 0, 'circOut');

		__dsModSet(step, "stretch", 0.3);
		__dsModEase(step, step + 3, "stretch", 0, 'circOut');

		__dsModSet(step, "xmod", 0.5);
		__dsModEase(step, step + 3, "xmod", 1.0, 'circOut');
	});

	for (i in ['opponentSwap', 'transformZ', 'alpha'])
		__dsModEase(1584, 1590, i, 0, 'quadInOut');

	__dsModEase(1582, 1584, "beat", 0.5);

	var counter = -1;
	numericForInterval(1584, 1839, 16, (step) -> {
		counter++;
		if (counter > 1)
			counter = 0;

		__dsModSet(step, "flip", -0.2);
		__dsModSet(step, "mini", -0.2);
		for (i in ['flip', 'mini'])
			__dsModEase(step, step + 3, i, 0, 'circOut');

		__dsModSet(step + 4, 'localrotateZ', FlxAngle.TO_RAD * 11);
		__dsModSet(step + 4, 'tipsy', 1.4);
		__dsModSet(step + 4, "flip", 0.1);
		__dsModSet(step + 4, "mini", 0.3);
		__dsModSet(step + 4, "brake", 0.8);
		for (i in ['flip', 'mini', 'tipsy', 'brake', 'localrotateZ'])
			__dsModEase(step + 4, step + 8, i, 0, 'circOut');

		__dsModSet(step + 6, "flip", -0.2);
		__dsModSet(step + 6, "mini", -0.2);
		for (i in ['flip', 'mini'])
			__dsModEase(step + 6, step + 9, i, 0, 'circOut');

		__dsModSet(step + 10, "flip", 0.2);
		__dsModSet(step + 10, "mini", 0.2);
		for (i in ['flip', 'mini'])
			__dsModEase(step + 10, step + 12, i, 0, 'circOut');

		__dsModSet(step + 12, 'localrotateZ', FlxAngle.TO_RAD * -11);
		__dsModSet(step + 12, 'tipsy', -1.4);
		__dsModSet(step + 12, "flip", -0.1);
		__dsModSet(step + 12, "mini", -0.3);
		__dsModSet(step + 12, "brake", 0.8);
		for (i in ['flip', 'mini', 'tipsy', 'brake', 'localrotateZ'])
			__dsModEase(step + 12, step + 16, i, 0, 'circOut');

		if (counter == 1) {
			__dsModSet(step + 14, "flip", 0.2);
			__dsModSet(step + 14, "mini", 0.2);
			for (i in ['flip', 'mini'])
				__dsModEase(step + 14, step + 16, i, 0, 'circOut');
		}
	});

	__dsModSet(1840, "suddenOffset", 1.3);
	__dsModEase(1840, 1848, "beat", 0.0, 'circOut');
	__dsModEase(1840, 1848, "spiralZ", 0.7, 'circOut');
	__dsModEase(1840, 1848, "transformY", ClientPrefs.data.downScroll ? 100 : -100, 'circOut');
	__dsModEase(1840, 1848, "opponentSwap", -0.15, 'circOut');
	__dsModEase(1840, 1848, "transformZ", -0.3, 'circOut');
	__dsModEase(1840, 1848, "sudden", 1.0, 'circOut');

	__dsModEase(1840, 1844, "reverse", 0, 'quadOut');

	numericForInterval(1840, 2095, 16, (step) -> {
		final isReverse = Math.floor(step / 16) % 2 == 1;

		for (i in 0...4) {
			final ID = isReverse ? (3 - i) : i;

			final start = (step + (1.7 * ID));
			final end = (step + (5.2 + (2.8 * ID)));
			final half = (start + end) / 2;

			__dsModSet(step, 'confusion$ID', 360);
			__dsModEase(start, end, 'confusion$ID', 0, 'backInOut');

			__dsModEase(start, half, ("mini" + (ID) + "X"), -0.3, 'quintIn');
			__dsModEase(half, end, ("mini" + (ID) + "X"), 0.0, 'quadOut');
			__dsModEase(start, half, ("mini" + (ID) + "Y"), -0.3, 'quintIn');
			__dsModEase(half, end, ("mini" + (ID) + "Y"), 0.0, 'quadOut');
		}

		__dsModEase(step, step + 8, 'flip', -0.1, 'quadIn');
		__dsModEase(step + 8, step + 13.5, 'flip', 0.0, 'circOut');
		__dsModEase(step, step + 8, 'drunk', 0.3, 'quadIn');
		__dsModEase(step + 8, step + 13.5, 'drunk', 0.0, 'backOut');

		__dsModEase(step, step + 8, 'boost', 0.6, 'quadIn');
		__dsModEase(step + 8, step + 13.5, 'boost', 0.2, 'circOut');
	});

	__dsModSet(2096, "localrotateY", FlxAngle.TO_RAD * 360);
	__dsModEase(2096, 2102, "localrotateY", 0, 'quadOut');
	__dsModEase(2096, 2100, "alpha", 1);
}

scale_amnt = 0.7;
fuck = 1;

function bang(step) {
	fuck *= -1;

	__dsModSet(step, "drunk", 0.8);
	__dsModSet(step, "tornado", 1.6 * fuck);
	__dsModSet(step, "xmod", 0.6);

	for (i in ['drunk', 'tornado'])
		__dsModEase(step, step + 3.5, i, 0, 'quadOut');
	__dsModEase(step, step + 3.5, 'xmod', 1.0, 'quadOut');

	__dsModSet(step, "mini", -0.1);
	__dsModEase(step, step + 3.5, "mini", 0, 'circOut');

	__dsModSet(step, "flip", -0.2);
	__dsModEase(step, step + 3.5, "flip", 0, 'quadOut');

	__dsModSet(step, "transformZ", 0.0);
	__dsModEase(step, step + 3.5, "transformZ", -0.2, 'quadOut');

	switch (fuck) {
		case 1:
			__dsModSet(step, "stretch0", 0.0);
			__dsModSet(step, "squish0", scale_amnt);

			__dsModSet(step, "stretch1", scale_amnt);
			__dsModSet(step, "squish1", 0.0);

			__dsModSet(step, "stretch2", 0.0);
			__dsModSet(step, "squish2", scale_amnt);

			__dsModSet(step, "stretch3", scale_amnt);
			__dsModSet(step, "squish3", 0.0);
		case -1:
			__dsModSet(step, "stretch0", scale_amnt);
			__dsModSet(step, "squish0", 0.0);

			__dsModSet(step, "stretch1", 0.0);
			__dsModSet(step, "squish1", scale_amnt);

			__dsModSet(step, "stretch2", scale_amnt);
			__dsModSet(step, "squish2", 0.0);

			__dsModSet(step, "stretch3", 0.0);
			__dsModSet(step, "squish3", scale_amnt);
	}

	for (i in 0...4) {
		__dsModEase(step + 1 / 2, step + 3.2, 'stretch$i', 0, 'circOut');
		__dsModEase(step + 1 / 2, step + 3.2, 'squish$i', 0, 'circOut');
	}
}

flip = 1;

function bounce(step) {
	flip *= -1;
	__dsModEase(step, step + 3, "transformX", 15 * flip, 'circOut');

	__dsModSet(step, "confusion", 15 * flip);
	__dsModEase(step, step + 3, "confusion", 0, 'circOut');

	__dsModSet(step, "stretch", 0.3);
	__dsModEase(step, step + 3, "stretch", 0, 'circOut');
}

function numericForInterval(start, end, interval, func) {
	var index = start;
	while (index < end) {
		func(index);
		index += interval;
	}
}

