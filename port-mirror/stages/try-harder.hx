// Converted from NightmareVision HScript for Psych Engine 0.7.3
import openfl.filters.ShaderFilter;
import backend.Conductor;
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

var evilness = null;
var blackFG = null;
var totalElapsed = null;
var colorcorrection = null;
var introcc = null;
var fogshader = null;
var cloud_shader = null;
var cooleffect = null;
var fogtuah = null;
var melt = null;
var snow = null;
var intro = null;
var intro_camera = null;
var pov = null;
var snowStorm = null;
var bg = null;
var ice = null;
var fog = null;
var snow3 = null;
var ground = null;
var snow2 = null;
var snow1 = null;
var fgIce = null;
var orgh = null;
var fog1 = null;
var fog2 = null;
var bust = null;
var snowAtlas = null;
var current_focus = null;
var cam_time = null;
var newZoom = null;
var hueval = null;
var p1 = null;
var bg2 = null;
var iceback = null;
var plat = null;
var floor = null;
var icefront = null;
var p2 = null;
var mighty_gameover = null;








totalElapsed = 0;
colorcorrection = __dsNewShader('colorcorrection');
introcc = __dsNewShader('colorcorrection');

fogshader = __dsNewShader('fog epic');
cloud_shader = __dsNewShader('cloud');


melt = __dsNewShader('melt');

snow = __dsNewShader('snowfall');

                          
intro = true;
intro_camera = false;
pov = false;

snowStorm = 0;


















function makeSpr(x, y, name, folder) {
	var sprite = new FlxSprite(x, y);
	__dsSetFrames(sprite, Paths.getSparrowAtlas('backgrounds/exe/zeph/try-harder/' + folder));
	sprite.animation.addByPrefix(name, name, 24, false);
	sprite.animation.play(name);

	return sprite;
}

function onCreate() {try {
	if (ClientPrefs.data.shaders && !ClientPrefs.data.lowQuality) {
		colorcorrection.setFloat('brightness', 0.0);
		colorcorrection.setFloat('contrast', 1.35);
		colorcorrection.setFloat('saturation', 0.40);
		colorcorrection.setFloat('customred', 0.1);
		colorcorrection.setFloat('customgreen', 0.1);
		colorcorrection.setFloat('customblue', 0.15);

		__dsCamAddShader(game.camGame, colorcorrection);
		__dsCamAddShader(game.camHUD, colorcorrection);

		fogshader.setFloat('cloudDensity', 0.85);
		fogshader.setFloat('noisiness', 0.4);
		fogshader.setFloat('speed', 0.03);
		fogshader.setFloat('cloudHeight', 3.5);
		fogshader.setFloat('customred', 0.6);
		fogshader.setFloat('customgreen', 0.6);
		fogshader.setFloat('customblue', 0.5);

		cooleffect = new FlxSprite(-830, -350).makeGraphic(3180, 1720, FlxColor.RED);
		cooleffect.scrollFactor.set(2, 2);
		__dsSetZ(cooleffect, 998);
		cooleffect.angle = 180;
		cooleffect.shader = fogshader;
		cooleffect.blend = 0;
		__dsSetZ(cooleffect, 20);
		cooleffect.antialiasing = true;
		
		snow.setInt('amount', 0);
		snow.setFloat('intensity', 0.325);
	}

	var bg:FlxSprite = makeSpr(-900, -1100, 'background ladders', 'try-harder-1');
	__dsSetZ(bg, -15);
	bg.scrollFactor.set(0.42, 0.65);

	var ice:FlxSprite = makeSpr(-121, -345, 'icicles background', 'try-harder-1');
	__dsSetZ(ice, -10);
	ice.scrollFactor.set(0.75, 1);

	var fog:FlxSprite = makeSpr(-590, -36, 'poop', 'try-harder-1');
	fog.scrollFactor.set(0.6, 0.9);
	__dsSetZ(fog, -5);

	var ground:FlxSprite = makeSpr(-666, 96, 'main stage', 'try-harder-1');
	ground.scrollFactor.set(1, 1);
	__dsSetZ(ground, -1);

	evilness = makeSpr(ground.x + 325, ground.y, 'spoopy main stage', 'try-harder-1');
	evilness.scrollFactor.set(1, 1);
	__dsSetZ(evilness, 0);
	evilness.visible = false;

	if(!ClientPrefs.data.lowQuality){
		snow1 = makeSpr(-675,85,'snow1','snow');
		__dsSetZ(snow1, 4);
		snow2 = makeSpr(1350,500,'snow2','snow');
		snow3 = makeSpr(-900,400,'snow3','snow');

	}

	fgIce = makeSpr( -570, -500, 'icicles foreground', 'try-harder-1');
	fgIce.scrollFactor.set(2, 2);
	__dsSetZ(fgIce, 50);

	blackFG = new FlxSprite(-800, -400).makeGraphic(FlxG.width * 3, FlxG.height * 2.2, FlxColor.BLACK);
	blackFG.scrollFactor.set(0, 0);
	blackFG.alpha = intro ? 1 : 0;
	__dsSetZ(blackFG, 999);
	blackFG.camera = game.camOther;

	orgh = makeSpr(-620, -400, 'orgh', 'try-harder-1');
	orgh.scrollFactor.set(1, 0.1);
	orgh.scale.set(2.2,2.2);
	orgh.updateHitbox();
	orgh.visible = true;
	__dsSetZ(orgh, 998);

	fog1 = new FlxSprite(-200, 100);
	fog1.loadGraphic(Paths.image("backgrounds/exe/zeph/try-harder/fog1"));
	fog1.scrollFactor.set(1.3, 1);
	fog1.setGraphicSize(Std.int(fog1.width * 1.4));
	__dsSetZ(fog1, 10);
	fog1.alpha = 0;

	fog2 = new FlxSprite(-1200, -350);
	fog2.loadGraphic(Paths.image("backgrounds/exe/zeph/try-harder/fog2"));
	fog2.scrollFactor.set(0.5, 0.5);
	fog2.scale.set(1.5,1);
	__dsSetZ(fog2, -10);
	fog2.alpha = 0;

	if(!ClientPrefs.data.lowQuality){
		snowAtlas = __dsNewBopper(-250, -150);
		__dsLoadAtlas(snowAtlas, "backgrounds/exe/zeph/try-harder/Snow");
		__dsAddAnimPrefix(snowAtlas, 'Idle', 'SnowFall', 40, true);
		__dsPlayAnim(snowAtlas, 'Idle');
		snowAtlas.scale.set(1.8,1.8);
		snowAtlas.scrollFactor.set(1.5, 1.5);
		__dsSetZ(snowAtlas, 50);
		snowAtlas.alpha =0;
		__dsAddBehind(snowAtlas);

		if (ClientPrefs.data.shaders)
			__dsAddBehind(cooleffect);


		if (ClientPrefs.data.shaders) {
			cloud_shader.setFloat('red_amt', 0.1);
			cloud_shader.setFloat('green_amt', 0.17);
			cloud_shader.setFloat('blue_amt', 0.3);

			fogtuah = new FlxSprite(-750, -300).makeGraphic(3680, 2920, FlxColor.RED);
			fogtuah.scrollFactor.set(0.7, 0.7);
			__dsSetZ(fogtuah, -5);
			fogtuah.shader = cloud_shader;
			fogtuah.blend = 0;
			fogtuah.antialiasing = true;
			__dsAddBehind(fogtuah);
		}

	}

	for (item in [bg, ice, fog, snow3, ground, snow2, evilness, snow1, fgIce, blackFG, orgh,fog1, fog2]) {
		if(item != null){
			item.antialiasing = true;
			__dsAddBehind(item);
		}
	}

	p1 = [bg, ice, fog, ground, evilness, fgIce, orgh, fog1, fog2];

	bg2 = makeSpr(-1280,-720,'bg','try-harder-2');
	bg2.scrollFactor.set(0.1, 0.1);
	__dsAddBehind(bg2);

	iceback = makeSpr(-350,-720,'ice back', 'try-harder-2');
	iceback.scrollFactor.set(0.5, 0.5);
	__dsAddBehind(iceback);

	plat = makeSpr(-1280,200,'platforms','try-harder-2');
	plat.scrollFactor.set(0.3, 0.3);
	__dsAddBehind(plat);

	floor = makeSpr(-1280,-1280,'main','try-harder-2');
	floor.scrollFactor.set(0.8, 0.8);
	__dsAddBehind(floor);

	icefront = makeSpr(-1280,-720, 'ice front', 'try-harder-2');
	icefront.scrollFactor.set(2,2);
	__dsSetZ(icefront, 999);
	icefront.alpha = 0.8;
	__dsAddBehind(icefront);

	for(i in [snow1,snow2,snow3]){
		if(i != null)		
			i.visible = false;
	}
	
	p2 = [bg2, iceback, plat, floor, icefront];
	for(i in p2) i.visible = false;
} catch(__dsErr:Dynamic) { trace("__ds onCreate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreate", __dsErr); }}

function onCreatePost() {try {
	__dsInitScript('data/scripts/NoteWarning');
	__dsInitScript('data/scripts/achievements/EXE');

	if(!ClientPrefs.data.lowQuality){
		if (ClientPrefs.data.shaders) {
			introcc.setFloat('brightness', 0.0);
			introcc.setFloat('contrast', 0.8);
			introcc.setFloat('saturation', 0.80);
			introcc.setFloat('customred', 0.0);
			introcc.setFloat('customgreen', 0.0);
			introcc.setFloat('customblue', 0.0);

			game.dad.shader = introcc;
			game.boyfriend.shader = introcc;
			game.gf.shader = introcc;
		}

		bust = __dsSetFrames(new FlxSprite(), Paths.getSparrowAtlas('characters/BF/wolf/im boutta nust'));
		bust.animation.addByPrefix('idle', 'fucking', 25, true);
		bust.animation.play('idle');
		bust.setPosition(FlxG.width - (bust.width * 0.8), FlxG.height - (bust.height * 0.8));
		bust.camera = game.camHUD;
		bust.y += bust.height;
		bust.blend = 0;
		__dsSetZ(bust, 0);
		__dsAddBehind(bust);

		__dsSetZ(game.boyfriendGroup, 2);
		__dsRefreshZ(game);
	}
	
	__dsNoop('mobian_bf_firstperson', 0);
	__dsNoop('zeph_firstperson', 1);
	__dsNoop('zeph_rot', 1);
	__dsNoop('zeph_rotREAL', 1);
	__dsNoop('zephRHYME', 1);
	if(!ClientPrefs.data.lowQuality){
		__dsNoop('mobian_bf_COLD', 0);
		__dsNoop('mobian_gf_COLD', 2);

	}

	__dsModEase(1648, 1672, "alpha", 1, FlxEase.linear, 0);
	__dsModEase(1888, 1904, "alpha", 0, FlxEase.linear, 0);
	__dsModEase(1888, 1904, "alpha", 0, FlxEase.linear, 1);

	if (!intro) {
		game.defaultCamZoom = 0.6;
		changeCharacter('zeph', 1);
		game.triggerEventNote('BlackOut', 'false', '');
		
		return;
	}

	game.isCameraOnForcedPos = true;
	game.camFollow.setPosition(730, 100);
	FlxG.camera.snapToTarget();

	game.camGame.zoom = 1.5;

	game.camHUD.alpha = 0;

	game.skipCountdown = true;

	var poop = [game.scoreTxt];
	if(ClientPrefs.data.timeBarType != 'Disabled'){
		poop.push(game.timeBar);
		poop.push(game.timeTxt);
	}
	for (m in poop)
		m.visible = false;

	__dsWait(0.4, ()->{
		onEvent('intro', '', '');
	});
} catch(__dsErr:Dynamic) { trace("__ds onCreatePost error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreatePost", __dsErr); }}

current_focus = '';
cam_time = 3;
newZoom = 0;

function onSectionHit() {try {
	var play = PlayState.SONG.notes[curSection].mustHitSection;

	onMoveCamera(play ? 'boyfriend' : 'dad');
} catch(__dsErr:Dynamic) { trace("__ds onSectionHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("onSectionHit", __dsErr); }}

function onMoveCamera(focus) {
	if (focus != current_focus && intro_camera && game.isCameraOnForcedPos) {
		current_focus = focus;
		switch (focus) {
			case 'dad':
				__dsTween(game.camFollow, {x: 470, y: 462}, cam_time, {ease: FlxEase.smoothStepOut});
				newZoom = 0.6;

			default:
				__dsTween(game.camFollow, {x: 909, y: 516}, cam_time, {ease: FlxEase.smoothStepOut});
				newZoom = 0.62;
		}

		__dsTween(game, {defaultCamZoom: newZoom}, cam_time, {ease: FlxEase.cubeInOut});
	}
}

hueval = 0;

function onUpdate(elapsed) {try {
	if (!ClientPrefs.data.shaders || ClientPrefs.data.lowQuality)
		return;

	totalElapsed += elapsed;
	fogshader.setFloat('iTime', totalElapsed);
	cloud_shader.setFloat('iTime', totalElapsed);
	fog2.x += (0.2 +(snowStorm * 0.2))* (60 * elapsed);
    fog1.x += (0.1 +(snowStorm * 0.3)) * (60 * elapsed);
	snow.setFloat('time', (Conductor.songPosition / 1000));
} catch(__dsErr:Dynamic) { trace("__ds onUpdate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onUpdate", __dsErr); }}

function onEvent(eventName, value1, value2) {try {
	switch (eventName) {
		case 'intro':
			var tweenTime:Float = 17;
			if(intro)
				__dsTween(game.camGame, {zoom: game.defaultCamZoom}, tweenTime, {ease: FlxEase.cubeInOut});
			__dsTween(blackFG, {alpha: 0.1}, tweenTime);
			__dsTween(game.camFollow, {y: 450}, tweenTime, {ease: FlxEase.smoothStepOut});	
		case 'Change Character':
			if(value1 == '1' && value2 == 'zeph')
			{
				__dsWatchFrame(game.dad, (name,frame,index)->{
					switch(name)
					{
						case 'idle':
							game.boyfriend.visible = true;
						case 'Grab':
							switch(frame){
								case 0:
									game.isCameraOnForcedPos = true;
									game.camFollow.x = game.dad.x+560;
									game.camFollow.y = game.dad.y+200;
									game.defaultCamZoom = 0.7;
								case 33:
									game.boyfriend.visible = false;
									callNoteTypeScript('Ice Note', 'forcebreak', []);
							}
					}
				});
			}
		case 'BlackOut':
			switch (value1) {
				case 'true':
					if(intro)
						__dsTween(blackFG, {alpha: 1}, 0.9);

				case 'false':
					var poop = [game.scoreTxt];
					if(ClientPrefs.data.timeBarType != 'Disabled'){
						poop.push(game.timeBar);
						poop.push(game.timeTxt);
					}
					for (m in poop)
						m.visible = true;

					intro_camera = false;
					game.camHUD.flash();
					evilness.visible = true;
					blackFG.alpha = 0;

					game.isCameraOnForcedPos = false;
					if(!ClientPrefs.data.lowQuality && ClientPrefs.data.shaders){
						__dsCamRemoveShader(game.camGame, colorcorrection);
						__dsCamRemoveShader(game.camHUD, colorcorrection);
						orgh.visible = false;
						game.dad.shader = null;
						game.boyfriend.shader = null;
						game.gf.shader = null;
						orgh.alpha = 0;
					}
			}
		case 'Try Harder':
			switch (value1.toLowerCase()) {
				case 'cam on zeph':
					if (!intro)
					return;

					intro_camera = true;
					onMoveCamera('dad');

				case 'hud fade in':
					__dsTween(game.camHUD, {alpha: 1}, 0.8);

				case 'grab intro':
					game.isCameraOnForcedPos = true;

					__dsTween(game.camFollow, {y: __dsCharCamPos(game.dad).y + 900}, 0.9, {ease: FlxEase.circIn});
					__dsTween(blackFG, {alpha: 1}, 0.5);

					__dsTween(blackFG, {alpha: 0}, 0.5, {startDelay: 0.5125});
					__dsWait(0.5, ()->{
						pov = true;
						game.gf.visible = false;
						icefront.y -= 250;
						icefront.alpha = 0;
						__dsTween(icefront, {alpha: 0.8, y: icefront.y + 250}, 2.5, {ease: FlxEase.quadOut});
						for(i in p1) i.visible = false;
						for(i in p2) i.visible = true;

						changeCharacter('zeph_firstperson', 1);
						changeCharacter('mobian_bf_firstperson', 0);
						game.boyfriend.visible = false;

						__dsCancelTween(game.camFollow);
						__dsSnapCam(__dsCharCamPos(game.dad).x, __dsCharCamPos(game.dad).y - 500);
						__dsTween(game.camFollow, {y: __dsCharCamPos(game.dad).y}, 0.5, {ease: FlxEase.circOut, onComplete: ()->{
							game.isCameraOnForcedPos = false;
							game.boyfriendGroup.camera = game.camHUD;
							game.boyfriendCameraOffset = [-335,-200];
							game.boyfriend.visible = true;
							game.boyfriend.y += game.boyfriend.height;
							__dsTween(game.boyfriend, {y: game.boyfriend.y - game.boyfriend.height}, 1, {ease: FlxEase.circOut});			
							if(bust != null)
								__dsTween(bust, {y: (FlxG.height - (bust.height * 0.8))}, 1, {ease: FlxEase.circOut});		
						}});
					});

				case 'grab end':
					game.isCameraOnForcedPos = true;
					__dsTween(game.boyfriend, {y: game.boyfriend.y + game.boyfriend.height}, 1, {ease: FlxEase.circIn});
					
					if(bust != null)
						__dsTween(bust, {y: (FlxG.height)}, 1, {ease: FlxEase.circIn});		

					__dsTween(game.camFollow, {y: __dsCharCamPos(game.dad).y - 900}, 0.8, {ease: FlxEase.circIn});
					__dsTween(icefront, {alpha: 0}, 0.5, {ease: FlxEase.quadOut});

					__dsTween(blackFG, {alpha: 1}, 0.675);

					__dsTween(blackFG, {alpha: 0}, 1, {startDelay: 1});
					__dsWait(1, ()->{
						pov = false;
						game.gf.visible = true;
						changeCharacter('zeph', 1);
						changeCharacter('mobian_bf', 0);
						__dsCancelTween(game.boyfriend);
						game.boyfriend.x = 900;
						game.boyfriend.y = 404;
						game.boyfriend.visible = true;
						for(i in p1) i.visible = true;
						for(i in p2) i.visible = false;
							
						fgIce.y -= 500;
						__dsTween(fgIce, {y: fgIce.y + 500}, 1.4, {ease: FlxEase.quadOut});

						game.boyfriendGroup.camera = game.camGame;

						__dsCancelTween(game.camFollow);
						__dsSnapCam(__dsCharCamPos(game.dad).x, __dsCharCamPos(game.dad).y - 500);
						__dsTween(game.camFollow, {y: __dsCharCamPos(game.dad).y}, 0.5, {ease: FlxEase.circOut, onComplete: ()->{
							game.isCameraOnForcedPos = false;
							game.boyfriendCameraOffset = [0,0];
						}});
					});

				case 'text 1':
					changeCharacter('zephRHYME', 1);

					if(ClientPrefs.data.lowQuality) return;

					colorcorrection.setFloat('customred', 0.125);
					colorcorrection.setFloat('customgreen', 0.145);
					colorcorrection.setFloat('customblue', 0.20);
					colorcorrection.setFloat('saturation', 0.40);
					colorcorrection.setFloat('brightness', -0.2);
					colorcorrection.setFloat('contrast', 1.0);

					__dsCamAddShader(game.camGame, colorcorrection);
					__dsCamAddShader(game.camHUD, colorcorrection);

				case 'text 3':
					if(ClientPrefs.data.lowQuality) return;

					changeCharacter('mobian_bf_COLD', 0);
					changeCharacter('mobian_gf_COLD', 2);

                case 'text 4':
					game.triggerEventNote('Camera Follow Pos', '450', '490');

					fog1.x = -250;
					fog2.x = -564;
					fog1.alpha = 1;
					fog2.alpha = 1;

					__dsPlayAnim(game.dad, "rhyme",true);
					game.dad.specialAnim = true;

				case 'transition tuah':
					if(snowAtlas != null)
						__dsTween(snowAtlas, {alpha: 1}, 0.25, {ease: FlxEase.cubeOut});
					snowStorm = 1;
					game.isCameraOnForcedPos = false;
					changeCharacter('zeph', 1);
					
				case 'screen melt':
					game.isCameraOnForcedPos = true;

					for(i in [game.gf, game.dad, game.boyfriend]){
						__dsPauseAnim(i);
						i.skipDance = true;
					}
					if(snowAtlas != null) __dsPauseAnim(snowAtlas);
					game.camZoomingMult = 0;

					__dsTween(blackFG, {alpha: 1}, 3, {startDelay: 0.75});

					if(ClientPrefs.data.shaders && !ClientPrefs.data.lowQuality)
					{
						melt.setFloat('iTime', 0);
						__dsCamAddShader(game.camGame, melt);
						__dsCamAddShader(game.camHUD, melt);
						FlxTween.num(0, 0.75, 4, {onUpdate: (t)->{
							melt.setFloat('iTime', t.value);
						}});
					}

				case 'ending intro':
					for(i in [snow1,snow2,snow3]){
						if(i != null)						
							i.visible = true;
					}

					for(i in [game.gf, game.dad, game.boyfriend]){
						i.skipDance = false;
						__dsDance(i);
					}

					if(snowAtlas != null)
						snowAtlas.visible = false;
	
					snowStorm = 0;

					game.camZoomingMult = 1;
					__dsTween(blackFG, {alpha: 0}, 10, {ease: FlxEase.quadIn});
					__dsCamRemoveShader(game.camGame, colorcorrection);
					__dsCamRemoveShader(game.camHUD, colorcorrection);
					fog1.alpha = 0;
					fog2.alpha = 0;
	
					if(orgh != null)
						orgh.alpha = 1;
	
					changeCharacter('zeph_rot', 1);
					
					game.defaultCamZoom = 1.6;
					__dsTween(PlayState.instance, {defaultCamZoom: 0.7}, 8, {ease: FlxEase.quadInOut, onComplete: ()->{
						game.isCameraOnForcedPos = false;
					}});
					__dsSnapCam(game.gf.getGraphicMidpoint().x, game.gf.getGraphicMidpoint().y, true);
					__dsTween(game.camHUD, {alpha: 1}, 2, {startDelay: 3});

					if(ClientPrefs.data.lowQuality) return;

					if(ClientPrefs.data.shaders)
					{
						melt.setFloat('iTime', 0);
						__dsCamRemoveShader(game.camGame, melt);

						__dsCamAddShader(game.camGame, snow);
						snow.setInt('amount', 30);

						colorcorrection.setFloat('customred', 0.18);
						colorcorrection.setFloat('customgreen', 0.125);
						colorcorrection.setFloat('customblue', 0.20);
						colorcorrection.setFloat('saturation', 0.20);
						colorcorrection.setFloat('brightness', -0.2);
						colorcorrection.setFloat('contrast', 1.0);
						__dsCamAddShader(game.camGame, colorcorrection);
					}
						
			case 'ending get real':
					changeCharacter('zeph_rotREAL', 1);
					game.defaultCamZoom = 0.55;
					
					if(ClientPrefs.data.lowQuality) return;

					tweenColorThing('saturation', 0.4, 2);
					tweenColorThing('brightness', -0.15, 2);
					tweenColorThing('contrast', 1.2, 2);

	        case 'almost ending':
					game.isCameraOnForcedPos = true;
					game.camFollow.x = game.dad.x+460;
					game.camFollow.y = game.dad.y+200;
                    __dsTween(game,{defaultCamZoom:1.1}, 5, {ease:FlxEase.quadIn});
					__dsTween(game.camHUD, {alpha: 0}, 3.5, {ease:FlxEase.quadIn});
            case 'song end':
					game.camHUD.alpha = 1;
                    game.camHUD.fade(FlxColor.BLACK, 0.01);
			}
	}
} catch(__dsErr:Dynamic) { trace("__ds onEvent error @" + __dsMark + ": " + __dsErr); __dsLogErr("onEvent", __dsErr); }}

function onGameOverStart() {try {
	GameOverSubstate.characterName = 'mobian_bf-dead';

	mighty_gameover = new FlxSprite();
	mighty_gameover.frames = Paths.getSparrowAtlas('backgrounds/exe/zeph/try-harder/GAMEOVER_Mighty');
	mighty_gameover.animation.addByPrefix('idle', 'MightyGameOver', 44, true);
	mighty_gameover.animation.play('idle');
	mighty_gameover.scrollFactor.set(1, 1);
	mighty_gameover.scale.set(1.2, 1.2);
	mighty_gameover.antialiasing = true;
	GameOverSubstate.instance.add(mighty_gameover);

	mighty_gameover.alpha = 0;

	__dsTween(FlxG.camera, {zoom: 0.6}, 1.3, {ease: FlxEase.quadOut});
} catch(__dsErr:Dynamic) { trace("__ds onGameOverStart error @" + __dsMark + ": " + __dsErr); __dsLogErr("onGameOverStart", __dsErr); }}


function deathAnimStart() {
	mighty_gameover.setPosition(GameOverSubstate.instance.boyfriend.x - 110, GameOverSubstate.instance.boyfriend.y - 500);

	__dsTween(mighty_gameover, {alpha: 1}, 1.2);
}

function onGameOverConfirm() {try {
	__dsCancelTween(mighty_gameover);
	__dsTween(mighty_gameover, {alpha: 0}, 0.7);
} catch(__dsErr:Dynamic) { trace("__ds onGameOverConfirm error @" + __dsMark + ": " + __dsErr); __dsLogErr("onGameOverConfirm", __dsErr); }}

function onGameOverPost() {
	GameOverSubstate.instance.camFollow.y -= 200;
}

function tweenColorThing(variable, value, time)
{
	FlxTween.num(colorcorrection.getFloat(variable), value, time, {onUpdate: (t)->{
		colorcorrection.setFloat(variable, t.value);
	}});
}
