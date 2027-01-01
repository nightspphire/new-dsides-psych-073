// Converted from NightmareVision HScript for Psych Engine 0.7.3
import backend.Conductor;
import openfl.filters.ShaderFilter;
import flixel.util.FlxStringUtil;
import flixel.text.FlxText;
import haxe.Json;
import sys.File;
import sys.FileSystem;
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

function onCreate() {try {__dsLoadingStage = true;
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
	__dsAddStage(bgOld);

	bg = makeStageSprite(-514, -313, 'week_2monster');
	bg.animation.addByPrefix('evil', 'week_2darkmonster', 24, false);
	bg.scale.set(1.2, 1.2);
	bg.antialiasing = true;
	__dsAddStage(bg);

	if (!skipIntro) {
		bgOld.cameras = [bgCam];
		bg.cameras = [bgCam];

		creatureFeature = __dsNewGroup();
		__dsSetZ(creatureFeature, 999);
		__dsAddStage(creatureFeature);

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
		black.cameras = [game.camHUD];
		black.scrollFactor.set();
		__dsAddStage(black);
	}
__dsLoadingStage = false;} catch(__dsErr:Dynamic) { __dsLogErr("onCreate", __dsErr); }}

function onCreatePost() {try {__dsLoadingStage = false;
	__dsInitScript('data/scripts/achievements/Modcharts');
	__dsInitScript('data/scripts/achievements/Week_2');

	warning = new FlxSprite().loadGraphic(Paths.image('cutscenes/monster/warn'));
	warning.cameras = [game.camOther];
	warning.scale.set(0.65, 0.65);
	warning.updateHitbox();
	__dsCenterY(warning);
	warning.x = FlxG.width - warning.width - 20;
	warning.alpha = 0;
	__dsAddStage(warning);

	warningTxt = __dsNewText();
	__dsSetFormat(warningTxt, Paths.font('Pixim.otf'), 60, FlxColor.WHITE, __dsEnumVal("flixel.text.FlxTextAlign", "CENTER", 0), __dsEnumVal("flixel.text.FlxTextBorderStyle", "OUTLINE", 0), FlxColor.BLACK);
	warningTxt.text = '0:00';
	warningTxt.cameras = [game.camOther];
	__dsCenterY(warningTxt);
	warningTxt.x = warning.x + (warning.width - warningTxt.width) / 2;
	warningTxt.alpha = 0;
	__dsAddStage(warningTxt);

	bambino = new Character(550, -550, 'monsterlemon');
	bambino.y -= bambino.height;
	__dsAddStage(bambino);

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
		bambino.cameras = [bgCam];

		monsterAnims = new Character(-62, 198, 'monster-anims');
		monsterAnims.visible = false;
		__dsWatchAnim(monsterAnims, false, (name) -> {
			monsterAnims.visible = false;
			game.dad.visible = true;

			__dsWait(0.5, monsterAnims.kill);
		});
		__dsAddStage(monsterAnims);
		game.gfGroup.cameras = [bgCam];

		bfAnim = __dsSetFrames(new FlxSprite(game.boyfriendGroup.x + 55, game.boyfriendGroup.y + game.boyfriend.y - 150), Paths.getSparrowAtlas('cutscenes/monster/BFAnims'));
		bfAnim.animation.addByPrefix('taunt', 'BFCooCoo', 24, true);
		bfAnim.animation.addByPrefix('laugh', 'BFLaugh', 24, true);
		bfAnim.animation.addByPrefix('blah', 'BFBlah', 24, true);
		bfAnim.animation.play('taunt');
		bfAnim.visible = false;
		__dsAddStage(bfAnim);

		thoughtBubble = __dsSetFrames(new FlxSprite(500, 150), Paths.getSparrowAtlas('cutscenes/monster/bubble'));
		thoughtBubble.animation.addByPrefix('bubble', 'bub', 24, false);
		thoughtBubble.animation.addByPrefix('pop', 'pop', 24, false);
		thoughtBubble.animation.play('bubble');
		thoughtBubble.visible = false;
		__dsAddStage(thoughtBubble);

		cutscene = __dsNewVideoSprite();
		__dsVideoOnFormat(cutscene, () -> {
			cutscene.cameras = [game.camOther];
			cutscene.setGraphicSize(1290);
			cutscene.updateHitbox();
		});
		__dsLoad(cutscene, Paths.video('Chester'), [2]);
		__dsVideoOnEnd(cutscene, () -> {
			game.camHUD.flash(FlxColor.RED, 2);
		});
		__dsAddStage(cutscene);

		cutscene2 = __dsNewVideoSprite();
		__dsVideoOnFormat(cutscene2, () -> {
			cutscene2.cameras = [game.camOther];
			cutscene2.setGraphicSize(1290);
			cutscene2.updateHitbox();
		});
		__dsLoad(cutscene2, Paths.video('ChesterEnd'), [2]);
		__dsAddStage(cutscene2);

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

			black.cameras = [game.camOther];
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

			__dsChangeCharacter('bf-monster-dark', 0);
			__dsChangeCharacter('monster-dark', 1);
			__dsChangeCharacter('gf-monster-dark', 2);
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

			game.dad.cameras = [game.camHUD];
			game.dad.setPosition(0, FlxG.height);

			game.boyfriend.cameras = [game.camHUD];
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
} catch(__dsErr:Dynamic) { __dsLogErr("onCreatePost", __dsErr); }}

function onSongStart() {try {__dsLoadingStage = false;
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
} catch(__dsErr:Dynamic) { __dsLogErr("onSongStart", __dsErr); }}

f = 1;

function onBeatHit() {try {__dsLoadingStage = false;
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
} catch(__dsErr:Dynamic) { __dsLogErr("onBeatHit", __dsErr); }}

timer = 0;

function onUpdate(elapsed) {try {__dsLoadingStage = false;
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
} catch(__dsErr:Dynamic) { __dsLogErr("onUpdate", __dsErr); }}

function onSpawnNote(note) {try {__dsLoadingStage = false;
	if (__dsLane(note) == 2)
		__dsNoteSetColor(note, [0xFFfe600, FlxColor.WHITE, 0xFF7d6919]);
} catch(__dsErr:Dynamic) { __dsLogErr("onSpawnNote", __dsErr); }}

function onEvent(eventName, value1, value2) {try {__dsLoadingStage = false;
	if (eventName == 'Song Events') {
		switch (value1) {
			case 'Evil Swirl':
				var time = (Conductor.stepCrotchet / 1000) * 16;

				game.camGame.filters = [];
				wave.waveSpeed = 5;

				__dsTween(wave, {waveFrequency: 20, waveAmplitude: 0.125 / 4}, time, {ease: FlxEase.quadInOut});
				__dsTween(grayscale, {saturation: -0.5, brightness: -0.125}, time, {ease: FlxEase.quadOut});
				__dsTweenNum(game.defaultCamZoom, 0.65, time, {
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
} catch(__dsErr:Dynamic) { __dsLogErr("onEvent", __dsErr); }}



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
{try {__dsLoadingStage = false;
	if(note.noteType == "Achievement Check" && !__dsPluginCall('AchievementManager', 'get', ["I'm an FNF fan and I don't know how to read!"]))
	{
		var card = __dsPluginCall('AchievementManager', 'makeCard', ["I'm an FNF fan and I don't know how to read!", false, true]);
		card.y = FlxG.height;
		__dsAddStage(card);
		                 
	}
} catch(__dsErr:Dynamic) { __dsLogErr("noteMiss", __dsErr); }}
