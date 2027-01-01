// Converted from NightmareVision HScript for Psych Engine 0.7.3
import openfl.filters.ShaderFilter;
import flixel.util.FlxDestroyUtil;
import flixel.math.FlxAngle;
import haxe.Json;
import sys.File;
import sys.FileSystem;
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
var __dsLoadingStage = false;
var __dsAnimWatchers = [];
var __dsFrameWatchers = [];
var __dsAnimTimer = null;
var __dsVideoEnds = [];
var __dsErrSeen = {};
var __dsZStore = [];
var __dsModVars = {};
var __dsModEvents = [];
var __dsModQueue = [];
var __dsModFns = [];
var __dsModTimer = null;
var __dsModBases = [];
var __dsModActive = false;
var followingCams = [];
var ratingFC = "";
var ratingName = "?";
var combo = 0;
var DiscordClient = { username: "Unknown", changePresence: function(?a, ?b, ?c, ?d, ?e, ?f, ?g) {} };
var DebugDisplay = { instance: { visible: false, canUpdate: false, displayType: 0, currentFPS: "60", gcMemory: 0 } };

function __dsLogErr(fn, e) {
	try {
		if (Reflect.hasField(__dsErrSeen, fn)) return;
		Reflect.setField(__dsErrSeen, fn, true);
		trace("__ds " + fn + " error: " + e);
	} catch(e2:Dynamic) {}
}

function __dsNoop() { return null; }
function __dsCallCb(cb, a, b) {
	if (cb == null) return null;
	try { return cb(a, b); } catch(e1:Dynamic) {}
	try { return cb(a); } catch(e2:Dynamic) {}
	try { return cb(); } catch(e3:Dynamic) {}
	return null;
}
function __dsFloorDecimal(value, decimals) {
	try {
		var d = decimals == null ? 0 : Std.int(decimals);
		if (d < 1) return Math.floor(value);
		var mult = 1.0;
		for (i in 0...d) mult *= 10;
		return Math.floor(value * mult) / mult;
	} catch(e:Dynamic) {}
	return value;
}
function __dsFpsLerp(a, b, t) {
	try { return a + (b - a) * t; } catch(e:Dynamic) {}
	return b;
}
function __dsDecayLerp(a, b, ratio, elapsed) {
	try { return a + (b - a) * (1 - Math.exp(-ratio * elapsed)); } catch(e:Dynamic) {}
	return b;
}
function __dsFormatBytes(bytes) {
	try {
		var n = bytes == null ? 0 : bytes;
		if (n >= 1073741824) return "" + __dsFloorDecimal(n / 1073741824, 2) + " GB";
		if (n >= 1048576) return "" + __dsFloorDecimal(n / 1048576, 2) + " MB";
		if (n >= 1024) return "" + __dsFloorDecimal(n / 1024, 2) + " KB";
		return "" + n + " B";
	} catch(e:Dynamic) {}
	return "0 B";
}
function __dsDestroy(obj) {
	try { if (obj != null && obj.destroy != null) obj.destroy(); } catch(e:Dynamic) {}
	return null;
}
function __dsNewUniformNode(txt) { return null; }
function __dsAddBehind(obj) {
	if (obj == null) return obj;
	try {
		if (game != null && game.members != null && game.gfGroup != null) {
			var idx = game.members.indexOf(game.gfGroup);
			if (idx >= 0) {
				game.insert(idx, obj);
				return obj;
			}
		}
	} catch(e:Dynamic) {}
	try { if (game != null) game.add(obj); } catch(e2:Dynamic) {}
	return obj;
}
function __dsAddStage(obj) {
	if (obj == null) return obj;
	try {
		if (game != null && game.members != null) {
			if (__dsLoadingStage && game.gfGroup != null) {
				var idx = game.members.indexOf(game.gfGroup);
				if (idx >= 0) {
					game.insert(idx, obj);
					return obj;
				}
			}
			game.add(obj);
			return obj;
		}
	} catch(e:Dynamic) {}
	return obj;
}
function __dsTweenNum(a, b, dur, ?opts) {
	try {
		if (opts != null) return FlxTween.num(a, b, dur, opts);
		return FlxTween.num(a, b, dur);
	} catch(e:Dynamic) {}
	return null;
}
function __dsLane(o) {
	if (o == null) return 0;
	try { if (o.ID != null) return o.ID; } catch(e1:Dynamic) {}
	try { if (o.noteData != null) return o.noteData; } catch(e2:Dynamic) {}
	try { if (o.lane != null) return o.lane; } catch(e3:Dynamic) {}
	return 0;
}
function __dsZ(s) {
	try {
		for (p in __dsZStore) if (p.o == s) return p.z;
	} catch(e:Dynamic) {}
	try { var v = Reflect.field(s, "zIndex"); if (v != null) return v; } catch(e2:Dynamic) {}
	return 0;
}
function __dsSetZ(s, v) {
	try {
		for (p in __dsZStore) { if (p.o == s) { p.z = v; return v; } }
		__dsZStore.push({ o: s, z: v });
	} catch(e:Dynamic) {}
	return v;
}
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

function __dsNewBopper(?x, ?y, ?path) {
	var xx = x == null ? 0 : x;
	var yy = y == null ? 0 : y;
	var isAnim = (path == null);
	if (path != null) {
		try { isAnim = FileSystem.exists(Paths.modFolders("images/" + path + "/Animation.json")); } catch(e0:Dynamic) {}
	}
	if (isAnim) {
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
	}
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

function __dsSetFormat(t, ?font, ?size, ?color, ?align, ?border, ?borderColor, ?shadow) {
	if (t == null) return t;
	var sz = (size == null) ? 8 : size;
	var col = (color == null) ? FlxColor.WHITE : color;
	try {
		if (align != null && border != null && borderColor != null) {
			if (shadow != null) t.setFormat(font, sz, col, align, border, borderColor, true);
			else t.setFormat(font, sz, col, align, border, borderColor);
			return t;
		}
		if (align != null) {
			t.setFormat(font, sz, col, align);
			return t;
		}
		t.setFormat(font, sz, col);
		return t;
	} catch(e:Dynamic) {}
	try { t.setFormat(font, sz, col, align); } catch(e2:Dynamic) {}
	try { t.setFormat(font, sz, col); } catch(e3:Dynamic) {}
	try { t.setFormat(font, sz); } catch(e4:Dynamic) {}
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
	return { members: [__dsField(0), __dsField(1), __dsField(2)] };
}

function __dsWait(t, cb) {
	new FlxTimer().start(t, function(tm) {
		__dsCallCb(cb, tm, tm);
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
			try { __dsCallCb(w.cb, w.c, null); } catch(e:Dynamic) {}
		}
		for (fw in __dsFrameWatchers) {
			if (fw.c == null) continue;
			var fr = __dsCurFrame(fw.c);
			if (fr != fw.last) {
				fw.last = fr;
				var an = __dsAnimName(fw.c);
				try { fw.cb(an, fr, 0); } catch(eF0:Dynamic) {
					try { fw.cb(an, fr); } catch(eF:Dynamic) {
						try { fw.cb(an); } catch(eF1:Dynamic) {
							try { fw.cb(); } catch(eF2:Dynamic) {}
						}
					}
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

function __dsSetBGOffset(bar, x, y) {
	try {
		if (bar != null && bar.bg != null) {
			bar.bg.x += x == null ? 0 : x;
			bar.bg.y += y == null ? 0 : y;
		}
	} catch(e:Dynamic) {}
	return bar;
}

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

function __dsMakeEmitter() {
	var list = [];
	return {
		listeners: list,
		add: function(cb) { try { list.push(cb); } catch(e:Dynamic) {} },
		removeAll: function() { try { while (list.length > 0) list.pop(); } catch(e:Dynamic) {} },
		remove: function(cb) { try { var i = list.indexOf(cb); if (i >= 0) list.splice(i, 1); } catch(e:Dynamic) {} },
		dispatch: function(a, b) {
			try {
				var copy = list.copy();
				for (cb in copy) { try { cb(a, b); } catch(e2:Dynamic) {} }
			} catch(e3:Dynamic) {}
		}
	};
}
function __dsField(id) {
	var key = "__ds_field_" + id;
	var f = null;
	try { f = getVar(key); } catch(e0:Dynamic) {}
	if (f != null) return f;
	f = {
		ID: id,
		inControl: true,
		playerControls: id == 0,
		underlayAlphaMult: 1,
		owner: null,
		singers: [],
		notes: [],
		members: [],
		isPlayer: id != 1,
		autoPlayed: id != 0,
		playAnims: true,
		showRatings: id == 0,
		noteSplashes: true,
		camera: null,
		_skin: { name: "default", susEndOffsets: [{ y: 0 }, { y: 0 }, { y: 0 }, { y: 0 }] },
		disposeNote: function(note) {
			try { if (note != null) { note.kill(); note.visible = false; note.active = false; } } catch(eN:Dynamic) {}
		},
		characterSing: function(c, note, ?danceOnMiss) { __dsCharSing(c, note, danceOnMiss); },
		onNoteHit: __dsMakeEmitter(),
		onNoteMiss: __dsMakeEmitter()
	};
	try { setVar(key, f); } catch(e1:Dynamic) {}
	return f;
}
function __dsCharSing(c, note, ?danceOnMiss) {
	if (c == null || note == null) return;
	try {
		var dirs = ['singLEFT', 'singDOWN', 'singUP', 'singRIGHT'];
		__dsPlayAnim(c, dirs[note.noteData % 4], true);
		c.holdTimer = 0;
	} catch(e:Dynamic) {}
}
function __dsStartCharacterPos(c, ?gfCheck) {
	if (c == null) return;
	try {
		if (c.positionArray != null) {
			c.x += c.positionArray[0];
			c.y += c.positionArray[1];
		}
	} catch(e:Dynamic) {}
}
function __dsChangeCharacter(name, type) {
	try {
		var t = type == null ? 0 : Std.int(type);
		if (t == 0) {
			if (game.boyfriend != null && game.boyfriend.curCharacter == name) return;
			if (game.boyfriend != null) game.boyfriend.alpha = 0.00001;
			game.addCharacterToList(name, 0);
			var c = game.boyfriendMap.get(name);
			if (c != null) { c.alpha = 1; game.boyfriend = c; try { game.iconP1.changeIcon(c.healthIcon); } catch(e1:Dynamic) {} }
		} else if (t == 1) {
			if (game.dad != null && game.dad.curCharacter == name) return;
			if (game.dad != null) game.dad.alpha = 0.00001;
			game.addCharacterToList(name, 1);
			var c2 = game.dadMap.get(name);
			if (c2 != null) { c2.alpha = 1; game.dad = c2; try { game.iconP2.changeIcon(c2.healthIcon); } catch(e2:Dynamic) {} }
		} else if (t == 2) {
			if (game.gf != null && game.gf.curCharacter == name) return;
			if (game.gf != null) game.gf.alpha = 0.00001;
			game.addCharacterToList(name, 2);
			var c3 = game.gfMap.get(name);
			if (c3 != null) { c3.alpha = 1; game.gf = c3; }
		}
		try { game.reloadHealthBarColors(); } catch(e3:Dynamic) {}
	} catch(e:Dynamic) { __dsLogErr("changeCharacter", e); }
}
function __dsGameOverClass() {
	try { var c = Type.resolveClass("substates.GameOverSubstate"); if (c != null) return c; } catch(e1:Dynamic) {}
	try { var c2 = Type.resolveClass("objects.GameOverSubstate"); if (c2 != null) return c2; } catch(e2:Dynamic) {}
	try { var c3 = Type.resolveClass("GameOverSubstate"); if (c3 != null) return c3; } catch(e3:Dynamic) {}
	return null;
}
function __dsGOInst() {
	try { var c = __dsGameOverClass(); if (c != null) return Reflect.field(c, "instance"); } catch(e:Dynamic) {}
	return null;
}
function __dsGOSetChar(v) {
	try { var c = __dsGameOverClass(); if (c != null) Reflect.setField(c, "characterName", v); } catch(e:Dynamic) {}
}
function __dsGOGetChar() {
	try { var c = __dsGameOverClass(); if (c != null) return Reflect.field(c, "characterName"); } catch(e:Dynamic) {}
	return "";
}
function __dsNoteSetColor(note, colors) {
	try {
		if (note != null && colors != null && colors.length > 0) {
			var c0 = colors[0];
			if (c0 != null) {
				try { note.rgbShader.r = c0; } catch(e1:Dynamic) {}
				try { note.color = c0; } catch(e2:Dynamic) {}
			}
		}
	} catch(e:Dynamic) {}
	return note;
}
function __dsNoteReload(n, a, ?b) {
	if (n == null) return;
	try {
		if (a == null) { n.reloadNote(); return; }
		var s = "" + a;
		if (b != null) {
			var folder = s;
			var sheet = "" + b;
			var li = sheet.lastIndexOf("/");
			var baseName = li >= 0 ? sheet.substr(li + 1) : sheet;
			s = (li >= 0 ? sheet.substr(0, li + 1) : "") + folder + baseName;
		} else if (s.length > 0 && s.charAt(s.length - 1) == "/") {
			s = "UI/game/notes/" + s + "NOTE_assets";
		}
		n.reloadNote(s);
	} catch(e:Dynamic) {
		try { n.reloadNote(a == null ? "" : a); } catch(e2:Dynamic) {}
	}
}
function __dsChartFromPath(key) {
	try {
		var k = "" + key;
		if (StringTools.endsWith(k, ".json")) k = k.substr(0, k.length - 5);
		var paths = [];
		paths.push(Paths.modFolders("data/" + k + ".json"));
		paths.push(Paths.modFolders(k + ".json"));
		paths.push(Paths.json(k));
		for (p in paths) {
			try {
				if (FileSystem.exists(p)) {
					var data = Json.parse(File.getContent(p));
					if (data != null && data.song != null) data = data.song;
					if (data != null && data.notes == null) data.notes = [];
					return data;
				}
			} catch(eP:Dynamic) {}
		}
	} catch(e:Dynamic) {}
	return null;
}

function __dsCharMid(c) {
	if (c == null) return { x: 640, y: 360 };
	try {
		if (c.isAnimateAtlas == true && c.atlas != null) {
			var fr = null;
			try { fr = Reflect.field(c.atlas, "_flashRect"); } catch(eFR:Dynamic) {}
			if (fr != null) {
				var fw = fr.width; var fh = fr.height;
				if (fw != null && fh != null && fw > 1 && fh > 1) {
					var cam = null;
					try { cam = FlxG.camera; } catch(eC:Dynamic) {}
					var scx = 0.0; var scy = 0.0;
					try { scx = cam.scroll.x * c.scrollFactor.x; scy = cam.scroll.y * c.scrollFactor.y; } catch(eS0:Dynamic) {}
					return { x: fr.x + scx + fw * 0.5, y: fr.y + scy + fh * 0.5 };
				}
			}
		}
		var w = c.width;
		var h = c.height;
		var isAnim = false;
		try {
			if (c.isAnimateAtlas == true && c.atlas != null && c.atlas.width > 1 && c.atlas.height > 1) {
				w = c.atlas.width;
				h = c.atlas.height;
				isAnim = true;
			}
		} catch(eA:Dynamic) {}
		if (w == null || w < 1) w = 300;
		if (h == null || h < 1) h = 400;
		var sx = 1.0; var sy = 1.0;
		try { sx = c.scale.x; sy = c.scale.y; } catch(eS:Dynamic) {}
		if (isAnim) {
			var ox = 0.0; var oy = 0.0;
			try { ox = c.offset.x; oy = c.offset.y; } catch(eO:Dynamic) {}
			return { x: c.x - ox * sx + w * 0.5, y: c.y - oy * sy + h * 0.5 };
		}
		var p = c.getMidpoint();
		return { x: p.x, y: p.y };
	} catch(e:Dynamic) {}
	return { x: c.x, y: c.y };
}
function __dsCharCamPos(c) {
	if (c == null) return { x: 640, y: 360 };
	var m = __dsCharMid(c);
	var cx = m.x;
	var cy = m.y - 100;
	try {
		var cp = c.cameraPosition;
		var isP = c.isPlayer == true;
		if (cp != null) {
			cy += cp[1];
			if (isP) cx -= 100 + cp[0]; else cx += 100 + cp[0];
		}
		var off = isP ? game.boyfriendCameraOffset : game.opponentCameraOffset;
		if (off != null) { cx += off[0]; cy += off[1]; }
	} catch(e2:Dynamic) {}
	return { x: cx, y: cy };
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
		if (arr == null || arr.length < 2) return;
		var anyZ = false;
		var dec = [];
		var i = 0;
		for (o in arr) {
			var z = __dsZ(o);
			if (z != null && z != 0) anyZ = true;
			dec.push({ o: o, z: z == null ? 0 : z, i: i });
			i++;
		}
		if (!anyZ) return;
		dec.sort(function(a, b) {
			var az = a.z; var bz = b.z;
			if (az < bz) return -1;
			if (az > bz) return 1;
			if (a.i < b.i) return -1;
			if (a.i > b.i) return 1;
			return 0;
		});
		for (j in 0...dec.length) arr[j] = dec[j].o;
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
	try {
		var c = Type.resolveClass("flixel.addons.display.FlxBackdrop");
		if (c == null) c = Type.resolveClass("flixel.addons.effects.FlxBackdrop");
		if (c != null) {
			var ax = 17;
			if (axes == 1 || axes == "x") ax = 1;
			else if (axes == 16 || axes == 2 || axes == "y") ax = 16;
			else if (axes == 0 || axes == "none") ax = 0;
			var b = Type.createInstance(c, [img, ax, spacingX == null ? 0 : spacingX, spacingY == null ? 0 : spacingY]);
			if (b != null) return b;
		}
	} catch(e:Dynamic) {}
	var s = new FlxSprite();
	try { if (img != null) s.loadGraphic(img); } catch(e2:Dynamic) {}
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
	__dsCallCb(cb, s, s);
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
				__dsCallCb(cbLocal, s, s);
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
		__dsModTimer = new FlxTimer().start(0.01, function(t) { __dsModTick(); }, 0);
	}
}
function __dsModKey(name, field) { return "" + name + "|" + (field == null ? -1 : field); }
function __dsModSetRaw(name, value, field) {
	try { Reflect.setField(__dsModVars, __dsModKey(name, field == null ? -1 : field), value); } catch(e:Dynamic) {}
}
function __dsModBaseVal(name, field) {
	var f = field == null ? -1 : field;
	var k = __dsModKey(name, f);
	try { if (Reflect.hasField(__dsModVars, k)) return Reflect.field(__dsModVars, k); } catch(e:Dynamic) {}
	if (f != -1) {
		var kg = __dsModKey(name, -1);
		try { if (Reflect.hasField(__dsModVars, kg)) return Reflect.field(__dsModVars, kg); } catch(e2:Dynamic) {}
	}
	return null;
}
function __dsModExists(name, field) {
	var f = field == null ? -1 : field;
	try { if (Reflect.hasField(__dsModVars, __dsModKey(name, f))) return true; } catch(e:Dynamic) {}
	if (f != -1) {
		try { if (Reflect.hasField(__dsModVars, __dsModKey(name, -1))) return true; } catch(e2:Dynamic) {}
	}
	for (ev in __dsModEvents) {
		if (ev.kind != "ease") continue;
		if (ev.name == name && (ev.field == f || ev.field == -1)) return true;
	}
	return false;
}
function __dsModEaseVal(ez, t) {
	if (t <= 0) return 0;
	if (t >= 1) return 1;
	var n = ez == null ? "linear" : ("" + ez).toLowerCase();
	try {
		switch(n) {
			case "linear": return t;
			case "quadin": return t * t;
			case "quadout": return 1 - (1 - t) * (1 - t);
			case "quadinout": return t < 0.5 ? 2 * t * t : 1 - Math.pow(-2 * t + 2, 2) / 2;
			case "cubein": return t * t * t;
			case "cubeout": return 1 - Math.pow(1 - t, 3);
			case "cubeinout": return t < 0.5 ? 4 * t * t * t : 1 - Math.pow(-2 * t + 2, 3) / 2;
			case "quartin": return t * t * t * t;
			case "quartout": return 1 - Math.pow(1 - t, 4);
			case "quartinout": return t < 0.5 ? 8 * t * t * t * t : 1 - Math.pow(-2 * t + 2, 4) / 2;
			case "quintin": return t * t * t * t * t;
			case "quintout": return 1 - Math.pow(1 - t, 5);
			case "quintinout": return t < 0.5 ? 16 * t * t * t * t * t : 1 - Math.pow(-2 * t + 2, 5) / 2;
			case "sinein": return 1 - Math.cos(t * Math.PI / 2);
			case "sineout": return Math.sin(t * Math.PI / 2);
			case "sineinout": return -(Math.cos(Math.PI * t) - 1) / 2;
			case "circin": return 1 - Math.sqrt(1 - t * t);
			case "circout": return Math.sqrt(1 - Math.pow(t - 1, 2));
			case "circinout": return t < 0.5 ? (1 - Math.sqrt(1 - 4 * t * t)) / 2 : (Math.sqrt(1 - Math.pow(-2 * t + 2, 2)) + 1) / 2;
			case "expoin": return Math.pow(2, 10 * t - 10);
			case "expoout": return 1 - Math.pow(2, -10 * t);
			case "expoinout": return t < 0.5 ? Math.pow(2, 20 * t - 10) / 2 : (2 - Math.pow(2, -20 * t + 10)) / 2;
			case "backin": return 2.70158 * t * t * t - 1.70158 * t * t;
			case "backout": return 1 + 2.70158 * Math.pow(t - 1, 3) + 1.70158 * Math.pow(t - 1, 2);
			case "backinout":
				var c2 = 1.70158 * 1.525;
				return t < 0.5 ? (Math.pow(2 * t, 2) * ((c2 + 1) * 2 * t - c2)) / 2 : (Math.pow(2 * t - 2, 2) * ((c2 + 1) * (t * 2 - 2) + c2) + 2) / 2;
			case "bounceout":
				if (t < 1 / 2.75) return 7.5625 * t * t;
				if (t < 2 / 2.75) { t -= 1.5 / 2.75; return 7.5625 * t * t + 0.75; }
				if (t < 2.5 / 2.75) { t -= 2.25 / 2.75; return 7.5625 * t * t + 0.9375; }
				t -= 2.625 / 2.75;
				return 7.5625 * t * t + 0.984375;
			case "bouncein": return 1 - __dsModEaseVal("bounceOut", 1 - t);
			case "elasticout": return Math.pow(2, -10 * t) * Math.sin((t * 10 - 0.75) * (2 * Math.PI / 3)) + 1;
			case "elasticin": return -Math.pow(2, 10 * t - 10) * Math.sin((t * 10 - 10.75) * (2 * Math.PI / 3));
			case "smootherstepin": return t * t * t * (t * (t * 6 - 15) + 10);
			case "smootherstepout":
				var u = 1 - t;
				return 1 - u * u * u * (u * (u * 6 - 15) + 10);
		}
	} catch(e:Dynamic) {}
	return t;
}
function __dsModEval(name, field, cs) {
	var f = field == null ? -1 : field;
	var base = __dsModBaseVal(name, f);
	if (base == null) base = 0;
	var active = null;
	var bestS1 = -1000000000.0;
	for (ev in __dsModEvents) {
		if (ev.kind != "ease" || ev.name != name) continue;
		if (ev.field != f && ev.field != -1) continue;
		if (ev.s1 <= cs && ev.s1 >= bestS1 && !ev.done) {
			active = ev;
			bestS1 = ev.s1;
		}
	}
	if (active != null) {
		if (!active.fromSet) {
			active.fromSet = true;
			active.from = base;
		}
		if (cs >= active.s2) return active.to;
		var span = active.s2 - active.s1;
		if (span <= 0) return active.to;
		var e = __dsModEaseVal(active.ease, (cs - active.s1) / span);
		return active.from + (active.to - active.from) * e;
	}
	return base;
}
function __dsModSetValue(name, value, ?field) {
	__dsModSetRaw(name, value, field == null ? -1 : field);
	__dsModActive = true;
	__dsModEnsure();
}
function __dsModSet(step, name, value, ?field) {
	if (step != null) {
		var isStr = false;
		try { if (step.length != null) isStr = true; } catch(eT:Dynamic) {}
		if (isStr) {
			__dsModSetRaw("" + step, name, value == null ? -1 : value);
			__dsModActive = true;
			__dsModEnsure();
			return;
		}
	}
	__dsModEvents.push({ kind: "set", step: step, s1: step, s2: step, name: name, value: value, field: field == null ? -1 : field, done: false });
	__dsModActive = true;
	__dsModEnsure();
}
function __dsModSetP(step, name, value, ?field) {
	__dsModSet(step, name, value == null ? 0 : value / 100, field);
}
function __dsModEase(s1, s2, name, value, ?ease, ?field) {
	__dsModEvents.push({ kind: "ease", s1: s1, s2: s2, name: name, to: value, ease: ease, field: field == null ? -1 : field, fromSet: false, from: 0, done: false });
	__dsModActive = true;
	__dsModEnsure();
}
function __dsModEaseP(s1, s2, name, value, ?ease, ?field) {
	__dsModEase(s1, s2, name, value == null ? 0 : value / 100, ease, field);
}
function __dsModFuncOnce(step, cb) {
	__dsModQueue.push({ step: step, cb: cb });
	__dsModEnsure();
}
function __dsModFunc(s1, s2, cb) {
	__dsModFns.push({ s1: s1, s2: s2, cb: cb });
	__dsModEnsure();
}
function __dsModGetValue(name, ?field) {
	return __dsModEval(name, field == null ? -1 : field, Conductor.getStep(Conductor.songPosition));
}
function __dsModFindBase(s, field, lane, player) {
	for (b in __dsModBases) if (b.s == s) return b;
	var ba = 1.0;
	try { if (s.alpha != null && s.alpha > 0.05) ba = s.alpha; } catch(eA:Dynamic) {}
	var bd = 90.0;
	try { if (s.direction != null) bd = s.direction; } catch(eD:Dynamic) {}
	var bangle = 0.0;
	try { if (s.angle != null) bangle = s.angle; } catch(eB:Dynamic) {}
	var b = { s: s, bx: s.x, by: s.y, ba: ba, bangle: bangle, bdir: bd, lane: lane, field: field, player: player };
	__dsModBases.push(b);
	return b;
}
function __dsModApply(cs) {
	try {
		var sides = [];
		try { if (game.playerStrums != null) sides.push({ g: game.playerStrums, field: 0, player: true }); } catch(eP:Dynamic) {}
		try { if (game.opponentStrums != null) sides.push({ g: game.opponentStrums, field: 1, player: false }); } catch(eO:Dynamic) {}
		var playerBaseX = [0, 0, 0, 0];
		try {
			if (game.playerStrums != null && game.playerStrums.members != null) {
				for (k in 0...game.playerStrums.members.length) {
					var ps = game.playerStrums.members[k];
					if (ps != null) {
						var pb = __dsModFindBase(ps, 0, k, true);
						if (k < 4) playerBaseX[k] = pb.bx;
					}
				}
			}
		} catch(ePB:Dynamic) {}
		var songPos = Conductor.songPosition;
		var crochetVal = Conductor.crochet;
		var gcx = 640.0;
		try { gcx = FlxG.width * 0.5; } catch(eW:Dynamic) {}
		var gcy = 360.0;
		try { if (game.height != null) gcy = game.height * 0.5; } catch(eH:Dynamic) {}
		var ySum = 0.0; var yCount = 0;
		for (sdY in sides) {
			try {
				if (sdY.g != null && sdY.g.members != null) {
					for (sy0 in sdY.g.members) {
						if (sy0 == null) continue;
						var by0 = __dsModFindBase(sy0, sdY.field, 0, sdY.player);
						ySum += by0.by; yCount++;
					}
				}
			} catch(eY:Dynamic) {}
		}
		if (yCount > 0) gcy = ySum / yCount;
		for (sd in sides) {
			var grp = sd.g;
			if (grp == null || grp.members == null) continue;
			var mem = grp.members;
			var cx = gcx; var cy = gcy;
			var hasA = __dsModExists("alpha", sd.field);
			var hasRev = __dsModExists("reverse", sd.field);
			var hasConf = __dsModExists("confusion", sd.field);
			var gAlpha = hasA ? __dsModEval("alpha", sd.field, cs) : 1.0;
			var gRev = hasRev ? __dsModEval("reverse", sd.field, cs) : 0.0;
			var gConf = hasConf ? __dsModEval("confusion", sd.field, cs) : 0.0;
			var tX = __dsModEval("transformX", sd.field, cs);
			var tY = __dsModEval("transformY", sd.field, cs);
			var tZ = __dsModEval("transformZ", sd.field, cs);
			var lrX = __dsModEval("localrotateX", sd.field, cs);
			var lrY = __dsModEval("localrotateY", sd.field, cs);
			var lrZ = __dsModEval("localrotateZ", sd.field, cs);
			var drunkV = __dsModEval("drunk", sd.field, cs);
			var tipsyV = __dsModEval("tipsy", sd.field, cs);
			var tipsyOV = __dsModEval("tipsyOffset", sd.field, cs);
			var flipV = __dsModEval("flip", sd.field, cs);
			var beatV = __dsModEval("beat", sd.field, cs);
			var miniV = __dsModEval("mini", sd.field, cs);
			var squishV = __dsModEval("squish", sd.field, cs);
			var stretchV = __dsModEval("stretch", sd.field, cs);
			var swapV = __dsModEval("opponentSwap", sd.field, cs);
			var stealthV = __dsModEval("stealth", sd.field, cs);
			var beatPhase = 0.0;
			try { beatPhase = songPos / crochetVal; beatPhase = beatPhase - Math.floor(beatPhase); } catch(eBP:Dynamic) {}
			for (i in 0...mem.length) {
				var s = mem[i];
				if (s == null) continue;
				var b = __dsModFindBase(s, sd.field, i, sd.player);
				var lane = i;
				var lname = "" + lane;
				var px = tX + __dsModEval("transform" + lname + "X", sd.field, cs);
				var py = tY + __dsModEval("transform" + lname + "Y", sd.field, cs);
				px += __dsModEval("receptorX", sd.field, cs);
				py += __dsModEval("receptorY", sd.field, cs);
				px += __dsModEval("receptor" + lname + "X", sd.field, cs);
				py += __dsModEval("receptor" + lname + "Y", sd.field, cs);
				var pz = tZ;
				var laneAlpha = gAlpha;
				if (__dsModExists("alpha" + lname, sd.field)) laneAlpha = __dsModEval("alpha" + lname, sd.field, cs);
				var laneRev = gRev;
				if (__dsModExists("reverse" + lname, sd.field)) laneRev = __dsModEval("reverse" + lname, sd.field, cs);
				var confDeg = gConf + (__dsModExists("confusion" + lname, sd.field) ? __dsModEval("confusion" + lname, sd.field, cs) : 0.0);
				var offX = b.bx - cx;
				var offY = b.by - cy;
				if (confDeg != 0) {
					var rad = confDeg * Math.PI / 180;
					var cs2 = Math.cos(rad);
					var sn2 = Math.sin(rad);
					var rx = offX * cs2 - offY * sn2;
					var ry = offX * sn2 + offY * cs2;
					offX = rx; offY = ry;
				}
				var nx = cx + offX + px;
				var ny = cy + offY + py;
				if (swapV != 0 && !sd.player && lane < 4) {
					nx += (playerBaseX[lane] - b.bx) * swapV;
				}
				if (drunkV != 0) {
					nx += Math.sin(songPos * 0.002 + lane * 0.55 + (sd.player ? 0 : 1.7)) * drunkV * 55;
					ny += Math.cos(songPos * 0.0017 + lane * 0.4) * drunkV * 12;
				}
				if (tipsyV != 0) {
					var dirSign = (lane % 2 == 0) ? 1 : -1;
					nx += Math.sin(songPos * 0.0035 + lane * 1.3) * tipsyV * 28 * dirSign;
					if (tipsyOV != 0) ny += Math.cos(songPos * 0.0035 + lane * 1.3) * tipsyOV * 22;
				}
				s.x = nx;
				s.y = ny;
				var ang = b.bangle + lrZ * 180 / Math.PI;
				s.angle = ang;
				var sx = 1.0; var sy = 1.0;
				if (miniV != 0) { sx *= 1 + miniV; sy *= 1 + miniV; }
				if (pz != 0) { sx *= 1 + pz; sy *= 1 + pz; }
				if (squishV != 0) { sy *= 1 - squishV * 1.2; }
				if (stretchV != 0) { sy *= 1 + stretchV * 1.2; }
				if (flipV != 0) { sy *= 1 - 2 * flipV; }
				if (lrX != 0) { sy *= Math.cos(lrX); }
				if (lrY != 0) { sx *= Math.cos(lrY); }
				if (beatV != 0) {
					var pulse = 1 + beatV * 0.22 * Math.max(0, 1 - beatPhase);
					sx *= pulse; sy *= pulse;
				}
				if (sx < 0.02 && sx > -0.02) sx = 0.02;
				if (sy < 0.02 && sy > -0.02) sy = 0.02;
				s.scale.set(sx, sy);
				var al = b.ba * Math.max(0, Math.min(1, laneAlpha));
				if (stealthV != 0) al *= Math.max(0, 1 - stealthV * 0.5);
				s.alpha = al;
				var dir = b.bdir + 180 * laneRev;
				try { s.direction = dir; } catch(eDir:Dynamic) {}
			}
		}
	} catch(eM:Dynamic) { __dsLogErr("modApply", eM); }
}
function __dsModTick() {
	try {
		var cs = Conductor.getStep(Conductor.songPosition);
		for (ev in __dsModEvents) {
			if (ev.done) continue;
			var fld = ev.field;
			if (ev.kind == "set") {
				if (cs >= ev.step) {
					ev.done = true;
					__dsModSetRaw(ev.name, ev.value, fld);
				}
			} else {
				if (cs >= ev.s1) {
					if (!ev.fromSet) {
						ev.fromSet = true;
						var cur = 0;
						try { cur = __dsModBaseVal(ev.name, fld); if (cur == null) cur = 0; } catch(eC:Dynamic) {}
						ev.from = cur;
					}
					if (cs >= ev.s2) {
						ev.done = true;
						__dsModSetRaw(ev.name, ev.to, fld);
					}
				}
			}
		}
		var keep = [];
		var fire = [];
		for (q in __dsModQueue) {
			if (cs >= q.step) fire.push(q); else keep.push(q);
		}
		__dsModQueue = keep;
		for (q in fire) __dsCallCb(q.cb, q.step, cs);
		for (fn in __dsModFns) {
			if (cs >= fn.s1 && cs <= fn.s2) __dsCallCb(fn.cb, cs, cs);
		}
		if (__dsModActive) __dsModApply(cs);
	} catch(e2:Dynamic) { __dsLogErr("modTick", e2); }
}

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
{try {__dsLoadingStage = true;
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
	__dsAddStage(bg);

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
	__dsAddStage(door);

	for(i in housepoop){
		__dsSetScale(i, 1.8, 1.8);
		__dsCenterX(i);
		i.x += 80;
		i.y -= 600;
		i.antialiasing = false;
		i.shader = dies;
		__dsAddStage(i);
	}
	
	gradientBg = new FlxSprite(600, 150).loadGraphic(Paths.image('gradient'));
	__dsSetZ(gradientBg, -1);
	gradientBg.scrollFactor.set(0.5, 0.5);
	gradientBg.scale.set(100, 0.8);
	gradientBg.color = FlxColor.BLACK;
	__dsAddStage(gradientBg);
	
	blackOverlay = new FlxSprite(0, 0).makeGraphic(FlxG.height * 3.5, FlxG.height * 3, FlxColor.BLACK);
	                                                
	                                                     
	blackOverlay.scrollFactor.set(0, 0);
	blackOverlay.screenCenter();
	__dsSetZ(blackOverlay, 10);
	blackOverlay.cameras = [overlayCam];
	                                
	__dsAddStage(blackOverlay);
	
	fadeEnd = new FlxSprite(300, 10).makeGraphic(gradientBg.width * 200, 500, FlxColor.BLACK);
	fadeEnd.y = gradientBg.y + gradientBg.height;
	fadeEnd.x = gradientBg.x - (gradientBg.width * 100);
	__dsSetZ(fadeEnd, -1);
	__dsAddStage(fadeEnd);
	
	introText = __dsNewText(0, 0, 0, "", 32);
	introText.scrollFactor.set(0, 0);
	__dsSetFormat(introText, Paths.font("snes.ttf"), 15, FlxColor.WHITE, __dsEnumVal("flixel.text.FlxTextAlign", "CENTER", 0));
	introText.cameras = [overlayCam];
	__dsSetZ(introText, 10);
	__dsAddStage(introText);
	
	atem = new FlxSprite().loadGraphic(Paths.image('backgrounds/roots/no-take-backs/intro/atem'));
	atem.scrollFactor.set(0, 0);
	atem.setGraphicSize(Std.int(atem.width * 0.3));
	atem.screenCenter();
	atem.antialiasing = false;
	atem.cameras = [overlayCam];
	__dsSetZ(atem, 11);
	atem.alpha = 0;
	                               
	                           
	__dsAddStage(atem);
	
	logo = new FlxSprite().loadGraphic(Paths.image('backgrounds/roots/no-take-backs/intro/logo'));
	logo.scrollFactor.set(0, 0);
	logo.screenCenter();
	logo.x -= 10;
	logo.y -= 10;
	logo.antialiasing = false;
	logo.cameras = [overlayCam];
	__dsSetZ(logo, 11);
	logo.visible = false;
	__dsAddStage(logo);
	
	scare = new FlxSprite().loadGraphic(Paths.image('backgrounds/roots/no-take-backs/intro/scare'));
	scare.scrollFactor.set(0, 0);
	                                                   
	scare.screenCenter();
	scare.y += 10;
	scare.antialiasing = false;
	scare.cameras = [overlayCam];
	__dsSetZ(scare, 11);
	scare.visible = false;
	__dsAddStage(scare);

	computer2 = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, 0xff0C0C0F);
	computer2.blend = 0;
	computer2.cameras = [monitor];
	                      
	__dsAddStage(computer2);

	blackfade = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
	blackfade.cameras = [staticCam];
	blackfade.alpha = 1;
	__dsSetZ(blackfade, 999);
	__dsAddStage(blackfade);
	
	computer = new FlxSprite().loadGraphic(Paths.image('backgrounds/roots/no-take-backs/intro/screen'));
	computer.origin.set(computer.width / 2, computer.height / 2);
	__dsCenterX(computer);
	computer.x -= 20;
	computer.cameras = [monitor];
	                     
	__dsAddStage(computer);

	game.camHUD.bgColor = 0x0;

	__dsNoop();
	__dsNoop();
	
	colorbg3 = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, FlxColor.WHITE);
	colorbg3.cameras = [overlayCam2];
	colorbg3.alpha = 0;
	__dsAddStage(colorbg3);
	
	colorbg1 = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, FlxColor.RED);
	                         
	colorbg1.blend = 9;
	colorbg1.cameras = [overlayCam2];
	colorbg1.alpha = 0;
	__dsAddStage(colorbg1);
	
	invert = new FlxSprite().makeGraphic(1280, 720 / 0.25, FlxColor.WHITE);
	invert.scrollFactor.set();
	invert.screenCenter();
	invert.x = (FlxG.width / 2);
	invert.blend = 3;
	invert.cameras = [overlayCam2];
	invert.alpha = 0.0;
	invert.origin.set(0, invert.height /2);
	invert.angle = 45;
	__dsAddStage(invert);
	
	colorbg2 = new FlxSprite(0, 0).makeGraphic(FlxG.width, FlxG.height, FlxColor.WHITE);
	colorbg2.blend = 2;
	colorbg2.cameras = [overlayCam2];
	colorbg2.alpha = 0;
	__dsAddStage(colorbg2);
	
	bgblack1 = new FlxSprite(0, 0).makeGraphic(FlxG.width * 4, FlxG.height * 4, FlxColor.BLACK);
	bgblack1.cameras = [bgCam2];
	__dsSetZ(bgblack1, -999);
	bgblack1.screenCenter();
	bgblack1.alpha = 0;
	__dsAddStage(bgblack1);
	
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
	__dsAddStage(vid);

	ending = __dsNewVideoSprite();
	__dsVideoOnFormat(ending, () -> {
		ending.setGraphicSize(FlxG.width);
	});
	__dsLoad(ending, Paths.video("NTB2"), [2]);
	__dsSetZ(ending, 991);
	ending.cameras = [game.camHUD];
	                        
	__dsAddStage(ending);

	heads = __dsNewBackdrop(Paths.image(""), 17, 0, 0);
	                           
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
	__dsAddStage(heads);

	didy2 = new FlxSprite().makeGraphic(FlxG.width*3,FlxG.height*3,FlxColor.BLACK);
	didy2.scrollFactor.set(0,0);
	didy2.screenCenter();
	didy2.alpha = 0;
	didy2.cameras = [overlayCam2];
	__dsSetZ(didy2, 999);
	__dsAddStage(didy2);

	didy3 = new FlxSprite().makeGraphic(FlxG.width*3.5,FlxG.height*3.5,FlxColor.BLACK);
	didy3.scrollFactor.set(0,0);
	didy3.screenCenter();
	didy3.alpha = 0;
	didy3.x += 200;
	didy3.cameras = [game.camGame];
	__dsSetZ(didy3, 999);
	__dsAddStage(didy3);

	sonisending = new FlxSprite().loadGraphic(Paths.image('backgrounds/roots/no-take-backs/ending'));
	                          
	                                         
	sonisending.cameras = [game.camHUD];
	sonisending.screenCenter();
	sonisending.alpha = 0;
	__dsAddStage(sonisending);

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
	__dsAddStage(dance2);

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
	__dsAddStage(dance);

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
		__dsAddStage(poop);
	}
	
	for (i in bgpoop)
	{
		i.color = FlxColor.BLACK;
	}
	
	spawnTime = 5000;
	swapColors();
	
	for (i in 0...20)
	{
		eye = __dsLoadAtlas(__dsNewBopper(0, 250, 'backgrounds/roots/no-take-backs/eyes'), 'backgrounds/roots/no-take-backs/eyes');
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
		__dsAddStage(eye);
	}
	
	staticOverlay = __dsLoadAtlas(__dsNewBopper(0, 0, 'backgrounds/roots/no-take-backs/staticNTB'), 'backgrounds/roots/no-take-backs/staticNTB');
	__dsAddAnimPrefix(staticOverlay, 'idle', 'static', 30, true);
	__dsPlayAnim(staticOverlay, 'idle');
	__dsSetZ(staticOverlay, 5);
	staticOverlay.cameras = [staticCam];
	staticOverlay.blend = 11;
	staticOverlay.setGraphicSize(FlxG.width, FlxG.height);
	staticOverlay.updateHitbox();
	staticOverlay.screenCenter();
	staticOverlay.alpha = 0.3;
	__dsAddStage(staticOverlay);

	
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
__dsLoadingStage = false;} catch(__dsErr:Dynamic) { __dsLogErr("onCreate", __dsErr); }}

function onSpawnNote(note)
{try {__dsLoadingStage = false;
	if (__dsLane(note) == 1)
	{
		note.cameras = [bgCam3];
		note.scrollFactor.set(0.2, 0.2);
		__dsNoteSetColor(note, [FlxColor.fromRGB(36, 186, 255), FlxColor.WHITE, FlxColor.fromRGB(137, 0, 137)]);
		
		note.alpha = 0;
		__dsTween(note, {alpha: 1}, 1, {startDelay: (note.isSustainNote ? 1 : 0.001)});
	}
} catch(__dsErr:Dynamic) { __dsLogErr("onSpawnNote", __dsErr); }}

function onSpawnSustainSplash(splash)
{
	if (splash.player == 1) splash.visible = false;
}

function onCreatePost()
{try {__dsLoadingStage = false;
	messages = __dsLoadAtlas(__dsNewBopper(0, 250, "backgrounds/roots/no-take-backs/messages"), "backgrounds/roots/no-take-backs/messages");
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
} catch(__dsErr:Dynamic) { __dsLogErr("onCreatePost", __dsErr); }}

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
			__dsTweenNum(cols[i][j], toColors[i][j], 0.9,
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
{try {__dsLoadingStage = false;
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
								__dsTweenNum(0, 5.55, 13.5, {ease: FlxEase.quadIn, onUpdate: (t)->{
									dies.setFloat('iTime', t.value);
								}, onComplete: ()->{
									dies = null;
									for(i in housepoop)
										i = __dsDestroy(i);
								}});
							} else {
								for(i in housepoop)
								{
									__dsTween(i, {alpha: 0, y: i.y + 125}, 13.5);
									__dsWait(14, ()->{i = __dsDestroy(i);});
								}
							}

							__dsTween(computer.scale, {x: 3, y: 3}, 13.5, {ease: FlxEase.expoIn});
							                                                                                  
							__dsTween(game.camHUD, {y: 0}, yeah * 32, {ease: FlxEase.quadIn});
							__dsTweenNum(hudCameraThing, 1, yeah * 32,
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

							__dsChangeCharacter('PlayerAmy2', 0);
							__dsChangeCharacter('S0NIC2', 1);
							game.boyfriendGroup.cameras = [game.camHUD];
							game.dadGroup.cameras = [game.camHUD];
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
							game.dadGroup.cameras = [game.camGame];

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

							__dsChangeCharacter('S0NIC3', 1);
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
							__dsTweenNum(hudCameraThing, 0.85, yeah * 100,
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
							__dsTweenNum(0, 1, yeah * 24, {onUpdate: (t)->{__dsModSetValue("alpha", t.value); }});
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
} catch(__dsErr:Dynamic) { __dsLogErr("onEvent", __dsErr); }}

e = 0;

function onUpdate(elapsed)
{try {__dsLoadingStage = false;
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
} catch(__dsErr:Dynamic) { __dsLogErr("onUpdate", __dsErr); }}

function onSongStart()
{try {__dsLoadingStage = false;
	__dsTween(blackfade, {alpha: 0}, 24.0, {ease: FlxEase.quadOut});
} catch(__dsErr:Dynamic) { __dsLogErr("onSongStart", __dsErr); }}

function onBeatHit()
{try {__dsLoadingStage = false;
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
} catch(__dsErr:Dynamic) { __dsLogErr("onBeatHit", __dsErr); }}

function onStepHit()
{try {__dsLoadingStage = false;
	glitchvalue = FlxG.random.int(-1, 1) * 10;
} catch(__dsErr:Dynamic) { __dsLogErr("onStepHit", __dsErr); }}

function tweenShaderThing(variable, value, time)
{
	for (i in [bgScreenshader, screenshader])
	{
		if(i != null)
		{
			__dsTweenNum(i.getFloat(variable), value, time,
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
			__dsTweenNum(i.getFloat(variable), value, time,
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
	
	return __dsTweenNum(0, 1, time,
		{
			ease: opts.ease,
			onUpdate: (t) -> {
				var v = t.value;
				spr.color = FlxColor.fromRGB(Std.int(r1 + (r2 - r1) * v), Std.int(g1 + (g2 - g1) * v), Std.int(b1 + (b2 - b1) * v), spr.alpha);
			}
		});
}

                                                                                                                                 
                                                                                                                  
                
