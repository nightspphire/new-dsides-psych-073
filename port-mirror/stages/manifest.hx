// Converted from NightmareVision HScript for Psych Engine 0.7.3
import backend.Conductor;
import openfl.filters.ShaderFilter;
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

var bgFuck = null;
var bg1 = null;
var bg2 = null;
var black = null;
var intro = null;
var sat = null;
var sat2 = null;
var sat3 = null;
var sat2Bg = null;
var goldShader = null;
var directions = null;
var spitGrp = null;
var positions = null;
var twns = null;
var sky = null;
var sun = null;
var tower1 = null;
var bridge = null;
var tower2 = null;
var light = null;
var tower3 = null;
var floor = null;
var sky2 = null;
var ground = null;
var yellow = null;
var fuck = null;





bgFuck = [];
bg1 = [];
bg2 = [];

intro = true;

sat = null;
sat2 = null;
sat3 = null;
sat2Bg = null;
goldShader = null;

function setupShaders()
{
	sat = __dsNewShader('colorcorrection');
	sat.setFloat('brightness', -0.3);
	sat.setFloat('contrast', 1);
	sat.setFloat('saturation', 0);

	sat2 = __dsNewShader('color-BLACK');
	sat2.setFloat('dist', 0.525);
	sat2.setFloat('intensity', 1);
	sat2.setFloat('red', 0.9);
	sat2.setFloat('green', 0.9);
	sat2.setFloat('blue', 0.9);
	sat2.setFloat('red2', 0.0);
	sat2.setFloat('green2', 0.0);
	sat2.setFloat('blue2', 0.0);

	sat3 = __dsNewShader('colorcorrection');
	sat3.setFloat('brightness', 0);
	sat3.setFloat('contrast', 1);
	sat3.setFloat('saturation', 1);

	sat2Bg = __dsNewShader('color-BLACK');
	sat2Bg.setFloat('dist', 0.525);
	sat2Bg.setFloat('intensity', 1);
	sat2Bg.setFloat('red', 0.9);
	sat2Bg.setFloat('green', 0.9);
	sat2Bg.setFloat('blue', 0.9);
	sat2Bg.setFloat('red2', 0.0);
	sat2Bg.setFloat('green2', 0.0);
	sat2Bg.setFloat('blue2', 0.0);

	goldShader = __dsNewShader('color-replace');
	goldShader.data.uReplaceColor.value = [252 / 255, 230 / 255, 80 / 255, 1];
	goldShader.data.uReplaceBorder.value = [100 / 255, 60 / 255, 0 / 255, 0.5];
	goldShader.setFloat('uAlpha', 0.0);
}

directions = ['left', 'down', 'up', 'right'];
spitGrp = __dsNewTypedGroup();

function onCreate() {try {
	if(ClientPrefs.data.shaders)
		setupShaders();
	game.skipCountdown = intro;

	sky = new FlxSprite(-520, -400).loadGraphic(Paths.image('backgrounds/dusk/manifest/1/sky'));
	sky.scrollFactor.set(0.1, 0.1);
	__dsSetScale(sky, 1.1, 1.1);
	__dsAddBehind(sky);

	sun = new FlxSprite(-350, -400).loadGraphic(Paths.image('backgrounds/dusk/manifest/1/sun'));
	sun.scrollFactor.set(0.1125, 0.1125);
	__dsSetScale(sun, 1.1, 1.1);
	__dsAddBehind(sun);

	tower1 = new FlxSprite(-220, -140).loadGraphic(Paths.image('backgrounds/dusk/manifest/1/tower1'));
	tower1.scrollFactor.set(0.2, 0.2);
	__dsSetScale(tower1, 1.1, 1.1);
	__dsAddBehind(tower1);

	bridge = new FlxSprite(-40, -50).loadGraphic(Paths.image('backgrounds/dusk/manifest/1/bridge'));
	bridge.scrollFactor.set(0.3, 0.3);
	__dsSetScale(bridge, 1.1, 1.1);
	__dsAddBehind(bridge);

	tower2 = new FlxSprite(-150, 20).loadGraphic(Paths.image('backgrounds/dusk/manifest/1/tower2'));
	tower2.scrollFactor.set(0.33, 0.33);
	__dsSetScale(tower2, 1.3, 1.3);
	__dsAddBehind(tower2);

	light = new FlxSprite(-480, 90).loadGraphic(Paths.image('backgrounds/dusk/manifest/1/poop'));
	light.scrollFactor.set(0.5, 0.5);
	__dsSetScale(light, 1.1, 1.1);
	light.blend = 0;
	light.alpha = intro ? 0.0001 : 1;
	__dsAddBehind(light);

	tower3 = new FlxSprite(-350, -200).loadGraphic(Paths.image('backgrounds/dusk/manifest/1/tower3'));
	tower3.scrollFactor.set(0.4, 0.4);
	__dsSetScale(tower3, 1.1, 1.1);
	__dsAddBehind(tower3);

	floor = new FlxSprite(-600, -290).loadGraphic(Paths.image('backgrounds/dusk/manifest/1/stage'));
	__dsSetScale(floor, 1.25, 1.25);
	__dsAddBehind(floor);

	var spit = new FlxSprite();
	setupSpit(spit);
	spit.alpha = 0.001;
	spitGrp.add(spit);

	__dsSetZ(spitGrp, 999);
	__dsAddBehind(spitGrp);

	bgFuck = [bridge, tower2, tower3, floor];
	for (i in bgFuck)
		i.alpha = intro ? 0.001 : 1;

	                                                                  
	                
	                      

	sky2 = new FlxSprite(-540, -550).loadGraphic(Paths.image('backgrounds/dusk/manifest/2/sky'));
	sky2.scrollFactor.set(0.4, 0.4);
	__dsSetScale(sky2, 1.35, 1.35);
	__dsAddBehind(sky2);

	ground = new FlxSprite(-720, -300).loadGraphic(Paths.image('backgrounds/dusk/manifest/2/debris'));
	__dsSetScale(ground, 1.4, 1.4);
	__dsAddBehind(ground);

	bg2 = [sky2, ground];
	for (i in bg2)
		i.visible = false;

	if(ClientPrefs.data.flashing)
	{
		yellow = new FlxSprite().makeGraphic(2500,2000, FlxColor.fromRGB(255,230,80));
		yellow.scrollFactor.set();
		yellow.screenCenter();
		yellow.blend = 2;
		__dsSetZ(yellow, 999);
		yellow.alpha = 0.001;
		__dsAddBehind(yellow);
	}

	black = new FlxSprite().makeGraphic(3000, 3000, FlxColor.BLACK);
	black.alpha = 0.001;
	black.scrollFactor.set();
	black.screenCenter();
	__dsAddBehind(black);

	if(ClientPrefs.data.shaders)
		__dsCamAddShader(game.camGame, sat3);
} catch(__dsErr:Dynamic) { trace("__ds onCreate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreate", __dsErr); }}

function setupSpit(spit) {
	spit.frames = (Paths.getSparrowAtlas('characters/Dusk/manifest/spit'));
	for (thing in directions)
		__dsAddAnimPrefix(spit, thing, thing, 24, false);

	__dsWatchAnim(spit, false, () -> {
		spit.kill();
	});
}

positions = [[-750, 130], [-140, 290], [-290, 100], [85, 190]];

function opponentNoteHit(note) {try {
	if (note.isSustainNote || game.dad.curCharacter != 'mani2')
		return;

	final dir = directions[note.noteData];

	var spit = spitGrp.recycle(Bopper);
	setupSpit(spit);
	spitGrp.add(spit);

	__dsPlayAnim(spit, dir);
	spit.setPosition(game.dad.x + positions[note.noteData][0], game.dad.y + positions[note.noteData][1]);
} catch(__dsErr:Dynamic) { trace("__ds opponentNoteHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("opponentNoteHit", __dsErr); }}

function onSpawnNotePost(note)
	if (__dsLane(note) == 1)
		note.setCustomColor([0xFFf8c617, FlxColor.WHITE, 0xFFd9940b]);

function onSongStart() {try {
	if (intro) {
		if(ClientPrefs.data.shaders)
		{
			__dsCamAddShader(game.camGame, sat);

			__dsNoop();
			game.boyfriend.shader = game.dad.shader = game.gf.shader = goldShader;

			goldShader.setFloat('uBlackMax', 0.3);
			goldShader.setFloat('uBlackMin', 0.0);
		}

		__dsModSetValue("alpha", 1, 1);
		game.camGame.alpha = 0;

		game.camHUD.alpha = 0.001;

		game.camGame.flash(FlxColor.BLACK, 15);
		game.camGame.zoom = 1.4;
		__dsSnapCam(650, -4400, true);
		game.camGame.visible = true;

		for (i in bgFuck)
			i.visible = false;

		__dsTween(game.camFollow, {y: -2250}, 13, {startDelay: 2, ease: FlxEase.quartInOut});
		__dsTween(game.camGame, {zoom: 0.7}, 18, {ease: FlxEase.quadInOut});
	}
} catch(__dsErr:Dynamic) { trace("__ds onSongStart error @" + __dsMark + ": " + __dsErr); __dsLogErr("onSongStart", __dsErr); }}

function onCreatePost() {try {
	__dsInitScript('data/scripts/achievements/Dusk');
	__dsNoop('mani2', 1);

	fuck = new FlxSprite().makeGraphic(1280, 720, 0xFFf8c617);
	fuck.camera = game.camOther;
	fuck.alpha = 0.0001;
	fuck.blend = 0;
	__dsAddBehind(fuck);

	if (intro) {
		__dsModFuncOnce(124, () -> {
			game.camGame.visible = false;
		});
		__dsModFuncOnce(128, () -> {
			sky.visible = sun.visible = tower1.visible = false;
			for (i in bgFuck) {
				if(ClientPrefs.data.shaders)
					i.shader = sat2Bg;
	
				i.visible = true;
			}

			game.camGame.zoom = game.defaultCamZoom = 1.1;
			game.camGame.flash(FlxColor.BLACK, 3);
			game.camGame.visible = true;
			if(ClientPrefs.data.shaders)
			{
				__dsCamRemoveShader(game.camGame, sat);

				FlxTween.num(0, 1, 4, {
					ease: FlxEase.quadOut,
					onUpdate: (t) -> {
						goldShader.setFloat('uAlpha', t.value);
					}
				});
			}

			__dsTween(floor, {alpha: 1}, 6, {ease: FlxEase.quadOut});

			FlxTween.num(1.1, 0.8, 10, {
				ease: FlxEase.quadOut,
				onUpdate: (t) -> {
					game.defaultCamZoom = t.value;
				}
			});

			__dsCancelTween(game.camGame);
			__dsCancelTween(game.camFollow);
			__dsSnapCam(__dsCharCamPos(game.dad).x - 200, __dsCharCamPos(game.dad).y - 150, true);

			game.dad.alpha = 0.7;
			__dsTween(game.dad, {alpha: 1}, 7);

			__dsTween(game.camFollow, {y: __dsCharCamPos(game.dad).y + 50}, 10, {ease: FlxEase.circOut});
		});

		__dsModFuncOnce(192, () -> {
			__dsTween(tower3, {alpha: 1}, 8);

			__dsTween(game.camHUD, {alpha: 1}, 5, {startDelay: 4});
		});

		__dsModFuncOnce(256, () -> {
			game.boyfriend.alpha = 0.7;
			__dsTween(game.boyfriend, {alpha: 1}, 7);

			FlxTween.num(0.8, 0.6, 10, {
				ease: FlxEase.quadOut,
				onUpdate: (t) -> {
					game.defaultCamZoom = t.value;
				}
			});
			__dsTween(game.camFollow, {x: __dsCharCamPos(game.boyfriend).x, y: __dsCharCamPos(game.boyfriend).y}, 10, {ease: FlxEase.quadInOut});

			__dsTween(tower2, {alpha: 1}, 8);
		});

		__dsModFuncOnce(320, () -> {
			__dsTween(bridge, {alpha: 1}, 8);
		});

		__dsModFuncOnce(380, () -> {
			game.camGame.visible = false;

			sky.visible = sun.visible = tower1.visible = true;
			for (i in bgFuck) {
				i.shader = null;
				i.alpha = 1;
			}
			light.alpha = 1;
			game.dad.shader = game.boyfriend.shader = game.gf.shader = null;

			game.defaultCamZoom = 0.6;
			__dsSnapCam(__dsCharCamPos(game.dad).x, __dsCharCamPos(game.dad).y, true);
		});

		__dsModFuncOnce(384, () -> {
			fuck.alpha = 1;
			__dsTween(fuck, {alpha: 0}, 0.5);

			game.camGame.visible = true;
			game.camGame.zoom += 0.8;
			game.isCameraOnForcedPos = false;

			__dsModSetValue("alpha", 0, 1);
			game.camGame.alpha = 1;
		});
	}

	if(ClientPrefs.data.shaders)
	{
		__dsModFuncOnce(385, () -> {
			__dsCamAddShader(game.camGame, sat2);
			sat2.setFloat('dist', 0.625);
			sat2.setFloat('intensity', 0.0);
			sat2.setFloat('red', 1.1);
			sat2.setFloat('green', 1.1);
			sat2.setFloat('blue', 0.4);
			sat2.setFloat('red2', -0.2);
			sat2.setFloat('green2', -0.2);
			sat2.setFloat('blue2', -0.2);

			sat2Bg.setFloat('dist', 0.625);
			sat2Bg.setFloat('intensity', 0.0);
			sat2Bg.setFloat('red', 1.1);
			sat2Bg.setFloat('green', 1.1);
			sat2Bg.setFloat('blue', 0.4);
			sat2Bg.setFloat('red2', -0.2);
			sat2Bg.setFloat('green2', -0.2);
			sat2Bg.setFloat('blue2', -0.2);
		});
	}

	__dsModFuncOnce(1624, () -> {
		game.defaultCamZoom += 0.125;

		if(ClientPrefs.data.shaders)
		{
			sat2.setFloat('dist', 0.6);
			sat2.setFloat('intensity', 0.0);
			sat2.setFloat('red', 2);
			sat2.setFloat('green', 2);
			sat2.setFloat('blue', 0.3);
			sat2.setFloat('red2', 0.0);
			sat2.setFloat('green2', 0.0);
			sat2.setFloat('blue2', 0.0);

			sat2Bg.setFloat('dist', 0.6);
			sat2Bg.setFloat('intensity', 0.0);
			sat2Bg.setFloat('red', 2);
			sat2Bg.setFloat('green', 2);
			sat2Bg.setFloat('blue', 0.3);
			sat2Bg.setFloat('red2', 0.0);
			sat2Bg.setFloat('green2', 0.0);
			sat2Bg.setFloat('blue2', 0.0);			
		}
	});

	                                    
	                                                                                  
} catch(__dsErr:Dynamic) { trace("__ds onCreatePost error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreatePost", __dsErr); }}
twns = [];

function onEvent(name, v1, v2) {try {
	switch (name) {
		case 'Play Animation':
			if (v1 == 'gold' || v1 == 'freedom')
				(!__dsCanDance(game.dad)) = game.gf.skipDance = true;

		case 'Song Events':
			switch (v1) {
				case 'yeller':
					if(ClientPrefs.data.flashing && ClientPrefs.data.shaders)
					{
						yellow.alpha = sat2.getFloat('intensity') >= 0.1 ? 0.35 : 0.5;

						for(i in twns)
							i.cancel();

						sat3.setFloat('brightness', -0.1);
						sat3.setFloat('saturation', 1.2);
						sat3.setFloat('contrast', 1.5);

						tweenColorThing('saturation', 1, 0.3);
						tweenColorThing('contrast', 1, 0.3);
						tweenColorThing('brightness', 0, 0.3);
					}

				case 'middle':
					game.isCameraOnForcedPos = v2.toLowerCase() == 'on';
					game.camFollow.setPosition(__dsCharCamPos(game.gf).x, __dsCharCamPos(game.gf).y);

				case 'snap':
					game.isCameraOnForcedPos = true;

					game.defaultCamZoom = game.camGame.zoom = 0.8;
					final char = (v2 == 'dad' ? dad : game.boyfriend);
					final pos = __dsCharCamPos(char);
					final offset = (v2 == 'dad' ? (game.dad.curCharacter == 'mani2' ? [0, 0] : game.opponentCameraOffset) : game.boyfriendCameraOffset);

					__dsSnapCam(pos.x - offset[0], pos.y - offset[1]);

				case 'reset':
					game.isCameraOnForcedPos = false;
					game.defaultCamZoom = 0.6;
				case 'change':
					game.defaultCamZoom = 0.625;

					game.camGame.shake(0.006125, 2.125);
					game.camGame.flash(FlxColor.YELLOW, 2);
					if(ClientPrefs.data.shaders)
					{
						__dsCamRemoveShader(game.camGame, sat2);

						sat.setFloat('customred', 0.1);
						sat.setFloat('customgreen', 0.1);
						sat.setFloat('customblue', -0.05);
						sat.setFloat('brightness', 0);
						sat.setFloat('contrast', 1.3);
						sat.setFloat('saturation', 1.0);
						__dsCamAddShader(game.camGame, sat);
					}

					game.opponentCameraOffset[0] = -40;

					for (i in bg2)
						i.visible = true;
					for (i in bg1)
						i.visible = false;

				case 'intensity lerp':
					if(ClientPrefs.data.shaders)
					{
						FlxTween.num(sat2.getFloat('intensity'), Std.parseFloat(v2), 0.4, {
							ease: FlxEase.quintOut,
							onUpdate: (t) -> {
								sat2.setFloat('intensity', t.value);
								sat2Bg.setFloat('intensity', t.value);
							}
						});
					}
					__dsTween(black, {alpha: Std.parseFloat(v2) * 0.5}, 0.4);

				case 'intensity':
					if(ClientPrefs.data.shaders)
					{
						sat2.setFloat('intensity', Std.parseFloat(v2));
						sat2Bg.setFloat('intensity', Std.parseFloat(v2));
					}
					game.camGame.angle = (Std.parseFloat(v2) != 0.0) ? (game.camGame.angle - 2) : 0;
			}
	}
} catch(__dsErr:Dynamic) { trace("__ds onEvent error @" + __dsMark + ": " + __dsErr); __dsLogErr("onEvent", __dsErr); }}

function onUpdate(e)
{try {
	if(ClientPrefs.data.flashing)
		yellow.alpha = MathUtil.fpsLerp(yellow.alpha, 0.001, e*12);
} catch(__dsErr:Dynamic) { trace("__ds onUpdate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onUpdate", __dsErr); }}


function tweenColorThing(variable, value, time)
{
	var twn;
	twn = FlxTween.num(sat3.getFloat(variable), value, time,
	{
		onUpdate: (t) -> {
			sat3.setFloat(variable, t.value);
		}, onComplete: ()->{
			twns.remove(twn);
		}
	});

	twns.push(twn);
}
