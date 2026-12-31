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

var lights = null;
var screens = null;
var pulse = null;
var totalElapsed = null;
var extraBopping = null;
var canMoveLeft = null;
var canMoveRight = null;
var colors = null;
var speaker = null;
var girl = null;
var sanford = null;
var gf2 = null;
var l5 = null;
var l7 = null;
var l6 = null;
var l8 = null;
var bl = null;
var redTricky = null;
var lightTricky1 = null;
var lightTricky2 = null;
var whit = null;
var l1 = null;
var l3 = null;
var l2 = null;
var l4 = null;
var fgGrunt = null;
var fgGrunt2 = null;
var jeebus = null;
var agent1 = null;
var scrape = null;
var yellow_sub = null;
var fadeActive = null;



lights = [];
screens = [];
pulse = 0;
totalElapsed = 0;
extraBopping = false;

function onCreate() {try {
	var bg = new FlxSprite(-1050, -400).loadGraphic(Paths.image('backgrounds/accel/bg'));
	__dsSetScale(bg, 1.125, 1.125);
	bg.scrollFactor.set(0.7, 0.6);
	__dsAddBehind(bg);

	speaker = __dsLoadAtlas(__dsNewBopper(75, 50), 'backgrounds/accel/GruntSpeakers');
	__dsAddAnimPrefix(speaker, 'idle', 'DJ Set', 24, false);
	__dsSetScale(speaker, 0.7, 0.7);
	speaker.scrollFactor.set(0.7, 0.6);
	__dsAddBehind(speaker);

	if (!ClientPrefs.data.lowQuality) {
		var path = Paths.getSparrowAtlas('backgrounds/accel/AccelerantScreens');

		var screen = __dsSetFrames(new FlxSprite(-810, -205), path);
		__dsAddAnimPrefix(screen, 'idle', 'ScreensLeftHank', 24, true);
		__dsAddAnimPrefix(screen, 'static', 'ScreensLeftStatic', 24, true);
		__dsAddAnimPrefix(screen, 'tricky', 'ScreensLeftTricky', 24, true);
		__dsPlayAnim(screen, 'idle');
		screen.scrollFactor.set(0.7, 0.6);
		__dsSetScale(screen, 1.125, 1.125);
		screen.alpha = !ClientPrefs.data.flashing ? 0.2 : 1;
		__dsAddBehind(screen);

		var screen2 = __dsSetFrames(new FlxSprite(1235, -300), path);
		__dsAddAnimPrefix(screen2, 'idle', 'ScreensRightHank', 24, true);
		__dsAddAnimPrefix(screen2, 'static', 'ScreensRightStatic', 24, true);
		__dsAddAnimPrefix(screen2, 'tricky', 'ScreensRightTricky', 24, true);
		__dsAddOffset(screen2, 'tricky', 32, -5);
		__dsAddOffset(screen2, 'static', -40, -52);
		__dsAddOffset(screen2, 'idle', -40, -60);
		__dsPlayAnim(screen2, 'idle');
		screen2.scrollFactor.set(0.7, 0.6);
		__dsSetScale(screen2, 1.125, 1.125);
		screen2.alpha = !ClientPrefs.data.flashing ? 0.2 : 1;
		__dsAddBehind(screen2);

		screens = [screen, screen2];
	}

	girl = new Character(0, 0, 'grunt_gf_accel');
	girl.scrollFactor.set(0.7, 0.6);
	__dsPlayAnim(girl, 'dieTRICK-2');
	__dsAddBehind(girl);

	if (!ClientPrefs.data.lowQuality) {
		sanford = new Character(-240, 238, 'grunt_bonus');
		sanford.idleSuffix = '-sanford';
		sanford.recalculateDanceIdle();
		sanford.scrollFactor.set(0.7, 0.6);
		sanford.visible = false;
		__dsAddBehind(sanford);

		gf2 = new Character(-240, 238, 'grunt_bonus');
		gf2.idleSuffix = '-gf';
		gf2.recalculateDanceIdle();
		gf2.scrollFactor.set(0.7, 0.6);
		gf2.visible = false;
		__dsAddBehind(gf2);

		l5 = new FlxSprite(-142, 225).loadGraphic(Paths.image('backgrounds/accel/l5'));
		__dsSetScale(l5, 1.125, 1.125);
		l5.scrollFactor.set(0.7, 0.6);
		l5.blend = 0;
		__dsAddBehind(l5);

		l7 = new FlxSprite(-142, 225).loadGraphic(Paths.image('backgrounds/accel/l7'));
		__dsSetScale(l7, 1.125, 1.125);
		l7.scrollFactor.set(0.7, 0.6);
		l7.blend = 0;
		__dsAddBehind(l7);

		l6 = new FlxSprite(1164, 340).loadGraphic(Paths.image('backgrounds/accel/l6'));
		__dsSetScale(l6, 1.125, 1.125);
		l6.scrollFactor.set(0.7, 0.6);
		l6.blend = 0;
		__dsAddBehind(l6);

		l8 = new FlxSprite(850, 340).loadGraphic(Paths.image('backgrounds/accel/l8'));
		__dsSetScale(l8, 1.125, 1.125);
		l8.scrollFactor.set(0.7, 0.6);
		l8.blend = 0;
		__dsAddBehind(l8);

		bl = new FlxSprite().makeGraphic(4000, 2000, FlxColor.WHITE);
		bl.alpha = 0;
		bl.scrollFactor.set();
		bl.screenCenter();
		bl.blend = 0;
		__dsAddBehind(bl);

		redTricky = new FlxSprite(-1000, 340).loadGraphic(Paths.image('backgrounds/accel/stageGradient'));
		                       
		redTricky.blend = 0;
		redTricky.color = 0xffFF0000;
		__dsSetScale(redTricky, 2.25, 1.025);

		redTricky.alpha = 0;
		__dsAddBehind(redTricky);

		lightTricky1 = new FlxSprite(-400, -240).loadGraphic(Paths.image('backgrounds/accel/Light'));
		                       
		lightTricky1.blend = 0;
		__dsSetScale(lightTricky1, 1.5, 1.5);
		lightTricky1.alpha = 0;
		lightTricky1.color = 0xffFF0000;
		__dsAddBehind(lightTricky1);

		lightTricky2 = new FlxSprite(1200, -240).loadGraphic(Paths.image('backgrounds/accel/Light'));
		                       
		lightTricky2.blend = 0;
		__dsSetScale(lightTricky2, 1.5, 1.5);
		lightTricky2.alpha = 0;
		lightTricky2.color = 0xffFF0000;
		__dsAddBehind(lightTricky2);

		whit = new FlxSprite().makeGraphic(4000, 2000, 0xFF00FFFF);
		whit.alpha = 0;
		whit.blend = 0;
		whit.scrollFactor.set();
		whit.screenCenter();
		__dsAddBehind(whit);
	}

	var floor = new FlxSprite(-650, 625).loadGraphic(Paths.image('backgrounds/accel/stage'));
	__dsSetScale(floor, 1.125, 1.125);
	__dsAddBehind(floor);

	if (!ClientPrefs.data.lowQuality) {
		l1 = new FlxSprite(-830, 420).loadGraphic(Paths.image('backgrounds/accel/l1'));
		__dsSetScale(l1, 1.125, 1.125);
		l1.scrollFactor.set(0.7, 0.6);
		l1.blend = 0;
		__dsAddBehind(l1);

		l3 = new FlxSprite(-830, 420).loadGraphic(Paths.image('backgrounds/accel/l3'));
		__dsSetScale(l3, 1.125, 1.125);
		l3.scrollFactor.set(0.7, 0.6);
		l3.blend = 0;
		__dsAddBehind(l3);

		l2 = new FlxSprite(1080, 500).loadGraphic(Paths.image('backgrounds/accel/l2'));
		__dsSetScale(l2, 1.125, 1.125);
		l2.scrollFactor.set(0.7, 0.6);
		l2.blend = 0;
		__dsAddBehind(l2);

		l4 = new FlxSprite(1460, 500).loadGraphic(Paths.image('backgrounds/accel/l4'));
		__dsSetScale(l4, 1.125, 1.125);
		l4.scrollFactor.set(0.7, 0.6);
		l4.blend = 0;
		__dsAddBehind(l4);

		for (i in [l1, l2, l3, l4, l5, l6, l7, l8]) {
			i.alpha = 0;
			lights.push(i);
		}

		fgGrunt = new Character(-950, 600, 'grunt_fg');
		fgGrunt.scrollFactor.set(1.2, 1.1);
		__dsAddBehind(fgGrunt);

		fgGrunt2 = new Character(1550, 600, 'grunt_fg');
		fgGrunt2.scrollFactor.set(1.2, 1.1);
		__dsAddBehind(fgGrunt2);

		jeebus = __dsNewBopper(260, -800);
		__dsLoadAtlas(jeebus, 'backgrounds/accel/ending');
		__dsAddAnimPrefix(jeebus, 'braaap', 'JebusFullEntrance', 24, false);
		__dsPlayAnim(jeebus, 'braaap', true);
		__dsAddBehind(jeebus);

		agent1 = __dsNewBopper(1600, -800);
		__dsLoadAtlas(agent1, 'backgrounds/accel/ending');
		__dsAddAnimPrefix(agent1, 'braaap', 'Agent1Cameo', 24, false);
		__dsPlayAnim(agent1, 'braaap', true);
		agent1.scrollFactor.set(0.7, 0.6);
		__dsAddBehind(agent1);

		scrape = __dsNewBopper(-750, -1060);
		__dsLoadAtlas(scrape, 'backgrounds/accel/ending');
		__dsAddAnimPrefix(scrape, 'braaap', 'ScrapefaceCameo', 24, false);
		__dsPlayAnim(scrape, 'braaap', true);
		scrape.scrollFactor.set(0.7, 0.6);
		__dsAddBehind(scrape);

		for (i in [jeebus, agent1, scrape]) {
			i.visible = false;
		}
	}

	yellow_sub = new FlxSprite().makeGraphic(1280, 720, 0xFFb26e0d);
	yellow_sub.camera = game.camHUD;
	yellow_sub.blend = 14;
	yellow_sub.alpha = 0.1;
	__dsAddBehind(yellow_sub);

	if (!ClientPrefs.data.lowQuality) {
		__dsSetZ(speaker, 1);
		__dsSetZ(girl, 2);
		__dsSetZ(sanford, 2);
		__dsSetZ(gf2, 2);
		for (i in [l1, l2, l3, l4, l5, l6, l7, l8])
			__dsSetZ(i, 3);
		__dsSetZ(redTricky, 4);
		__dsSetZ(lightTricky1, 4);
		__dsSetZ(lightTricky2, 4);
		__dsSetZ(agent1, 4);
		__dsSetZ(scrape, 4);
		__dsSetZ(floor, 4);
		__dsSetZ(game.boyfriendGroup, 5);
		__dsSetZ(jeebus, 5);
		__dsSetZ(game.dadGroup, 6);
		__dsSetZ(whit, 999);
		__dsSetZ(fgGrunt2, 999);
		__dsSetZ(fgGrunt, 999);
	} else {
		__dsSetZ(speaker, 1);
		__dsSetZ(girl, 2);
		__dsSetZ(game.boyfriendGroup, 5);
		__dsSetZ(game.dadGroup, 6);
	}
} catch(__dsErr:Dynamic) { trace("__ds onCreate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreate", __dsErr); }}

canMoveLeft = true;
canMoveRight = true;

function triggerFGGrunt(dir:String) {
	var grunt = dir == 'left' ? fgGrunt : fgGrunt2;
	var enemy = dir == 'left' ? sanford : gf2;
	var enemyAnim = dir == 'left' ? 'sanford' : 'gf';

	__dsClearWatch(grunt);

	__dsPlayAnim(grunt, 'enter-' + dir, true);
	grunt.visible = true;

	__dsWatchAnim(grunt, true, () -> {
		__dsWait(0.2, () -> {
			enemy.skipDance = true;
			__dsPlayAnim(enemy, enemyAnim + 'gun', true);
			__dsPlayAnim(grunt, 'die-' + dir, true);
			__dsWatchAnim(grunt, true, () -> {
				grunt.visible = false;
				enemy.skipDance = false;
				__dsClearWatch(grunt);
			});
		});
	});
}

function onCreatePost() {try {
	__dsInitScript('data/scripts/achievements/Madness');
	__dsInitScript('data/scripts/NoteWarning');

	__dsSnapCam(__dsCharCamPos(game.gf).x, __dsCharCamPos(game.gf).y);

	game.gfGroup.scrollFactor.set(0.7, 0.6);
	girl.setPosition(game.gf.x - 140, game.gf.y);
	girl.visible = false;

	__dsModFuncOnce(528, () -> {
		__dsTween(game.camHUD, {alpha: 0.4}, 2);

		game.isCameraOnForcedPos = true;
		game.camFollow.setPosition(__dsCharCamPos(game.gf).x, __dsCharCamPos(game.gf).y + 215);

		__dsPlayAnim(game.boyfriend, 'scene', true);
		game.boyfriend.specialAnim = true;

		__dsPlayAnim(game.gf, 'scene', true);
		game.gf.specialAnim = true;
		game.gf.idleSuffix = '-tricky';
		game.gf.recalculateDanceIdle();
	});
} catch(__dsErr:Dynamic) { trace("__ds onCreatePost error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreatePost", __dsErr); }}

function onEvent(name, v1, v2) {try {
	if (name == 'Song Events') {
		switch (v1) {
			case 'end':
				if (!ClientPrefs.data.lowQuality) {
					for (i in [agent1, scrape]) {
						__dsPlayAnim(i, 'braaap', true);
						i.visible = true;
					}
				}

				canMoveLeft = canMoveRight = false;

				__dsPlayAnim(game.boyfriend, 'end', true);
				game.boyfriend.specialAnim = true;
				game.boyfriend.skipDance = true;

				game.dad.skipDance = true;
				__dsWatchAnim(game.dad, true, () -> {
					__dsPlayAnim(game.dad, 'End', true);
					game.dad.specialAnim = true;

					if (!ClientPrefs.data.lowQuality) {
						__dsPlayAnim(jeebus, 'braaap', true);
						jeebus.visible = true;
					}
				});
			case 'screen':
				for (i in screens)
					__dsPlayAnim(i, v2, true);
			case 'tricky die':
				girl.visible = true;
				__dsPlayAnim(girl, 'dieTRICK-2', true);
				girl.specialAnim = true;

				if (!ClientPrefs.data.lowQuality) {
					__dsWait(1, () -> {
						sanford.visible = true;
						__dsPlayAnim(sanford, 'entrance', true);
						__dsWatchAnim(sanford, true, () -> {
							__dsDance(sanford);
							__dsDance(gf2);
							gf2.visible = true;

							extraBopping = true;
						});
					});
				}

			case 'gf die':
				girl.visible = true;
				__dsPlayAnim(girl, 'dieGF', true);
				girl.specialAnim = true;
		}
		__dsWatchAnim(girl, false, () -> {
			girl.visible = false;
		});
	}
} catch(__dsErr:Dynamic) { trace("__ds onEvent error @" + __dsMark + ": " + __dsErr); __dsLogErr("onEvent", __dsErr); }}

colors = [FlxColor.RED, FlxColor.GREEN, FlxColor.BLUE, FlxColor.PURPLE, FlxColor.ORANGE];

function onSectionHit() {try {
	if (ClientPrefs.data.lowQuality)
		return Function_Continue;

	var poop = [];
	for (i in 0...4) {
		poop.push(FlxG.random.int(0, 7), [poop]);
		           
	}

	var prevColors = [];
	for (i in poop) {
		var col = FlxG.random.int(0, 4, prevColors);
		prevColors.push(col);

		lights[i].color = colors[col];
		lights[i].alpha = 1;
		__dsTween(lights[i], {alpha: 0}, 1);
	}
} catch(__dsErr:Dynamic) { trace("__ds onSectionHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("onSectionHit", __dsErr); }}

function opponentNoteHit(note) {try {
	if (!note.isSustainNote && note.noteType == 'Accelerant Gun' && !ClientPrefs.data.lowQuality && ClientPrefs.data.flashing) {
		__dsCancelTween(whit);
		whit.alpha = 0.3;
		__dsTween(whit, {alpha: 0}, 0.4);

		__dsCancelTween(bl);
		bl.alpha = 0.1;
		__dsTween(bl, {alpha: 0}, 0.4);
	}
} catch(__dsErr:Dynamic) { trace("__ds opponentNoteHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("opponentNoteHit", __dsErr); }}

function onBeatHit() {try {
	__dsDance(speaker, true);

	if (ClientPrefs.data.lowQuality)
		return Function_Continue;

	if (extraBopping) {
		__dsDance(sanford);
		__dsDance(gf2);

		if (FlxG.random.bool(20)) {
			var choice = ['left', 'right'][FlxG.random.int(0, 1)];
			var can = (choice == 1 ? canMoveLeft : canMoveRight);

			if (can) {
				can = false;
				triggerFGGrunt(choice);
				                         
				                  
				      
			}
		}
	}

	switch (curBeat) {
		case 164:
			for (i in [lightTricky1, lightTricky2]) {
				i.angle = -10;
				__dsTween(i, {alpha: 1}, 1 - (FlxG.random.float(0, 5) * 0.2), {type: 4, ease: FlxEase.cubeInOut});
				__dsTween(i, {angle: 10}, 2.8 - (FlxG.random.float(0, 5) * 0.2), {type: 4, ease: FlxEase.quartInOut});
			}
		case 236:
			fadeActive = true;
			__dsCancelTween(lightTricky1);
			__dsCancelTween(lightTricky2);

			for (i in [lightTricky1, lightTricky2])
				__dsTween(i, {alpha: 0}, 2, {ease: FlxEase.cubeInOut});

			__dsTween(redTricky, {alpha: 1}, 4, {type: 4});
	}
} catch(__dsErr:Dynamic) { trace("__ds onBeatHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("onBeatHit", __dsErr); }}

