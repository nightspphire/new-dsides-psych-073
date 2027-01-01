// Converted from NightmareVision HScript for Psych Engine 0.7.3
import openfl.filters.ShaderFilter;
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

var bgDoods = null;
var colorcorrection = null;
var distort = null;
var totalElapsed = null;
var rim = null;
var henchmenIntro = null;
var henchmen = null;
var bgHenchmen = null;
var henchmenMoving = null;
var moveEase = null;
var frontDoods = null;
var frontPlane = null;
var clouds = null;
var fireworks = null;
var canFirework = null;
var rims = null;
var bgbros = null;
var curSong = null;
var dark = null;
var darkPrefix = null;
var offsetDancers = null;
var OVERLAYCOLORS = null;
var FADE_TIME = null;
var gameovervoiceline = null;
var voiceline_stuff = null;
var sky = null;
var cloudSky = null;
var cloudBack = null;
var cloud4 = null;
var sun = null;
var cloudFront = null;
var seat = null;
var speakers = null;
var screen = null;
var bgPlane = null;
var cloud3 = null;
var cloud1 = null;
var cloud2 = null;
var overlayLight = null;
var overlayDark = null;
var countdownDelay = null;
var holdSubdivisions = null;
var flowers_group = null;
var skyDupe = null;
var cloudSkyDupe = null;
var cloudBackDupe = null;
var cloudFrontDupe = null;







bgDoods = [];
colorcorrection = __dsNewShader('colorcorrection');
distort = __dsNewShader('distortion');
totalElapsed = 0;
rim = __dsNewDropShadow();




henchmenMoving = curSong != 'satin-panties';
moveEase = 1;

frontDoods = new FlxSprite();

clouds = [];
fireworks = [];
canFirework = true;
rims = [];
bgbros = [];

curSong = __dsSanitize(PlayState.SONG.song);

dark = curSong == 'm.i.l.f';
                     
darkPrefix = dark ? 'dark/' : 'light/';
offsetDancers = curSong == 'awooga' || curSong == 'satin-panties';
OVERLAYCOLORS = [FlxColor.fromRGB(248, 69, 88, 0.3), FlxColor.fromRGB(94, 71, 197, 0.3)];

function fromHenchmen():FlxSprite
{
	var henchmen = __dsNewBopper(null, null, 'backgrounds/week4/henchmen');
	__dsLoadAtlas(henchmen, 'backgrounds/week4/henchmen');

	return henchmen;
}

function onCreate()
{try {__dsLoadingStage = true;
	if(ClientPrefs.data.shaders){
		__dsCamAddShader(game.camGame, colorcorrection);
		
		colorcorrection.setFloat('brightness', -0.10);
		colorcorrection.setFloat('contrast', 1.15);
		colorcorrection.setFloat('saturation', 0.78);
		colorcorrection.setFloat('customred', 0.165);
		colorcorrection.setFloat('customgreen', 0.09);
		colorcorrection.setFloat('customblue', 0.155);
	}
	
	sky = new FlxSprite().loadGraphic(Paths.image(("backgrounds/week4/" + (darkPrefix) + "sky")));
	sky.scrollFactor.set(0.05, 0.05);
	sky.screenCenter();
	__dsSetZ(sky, -8);
	__dsAddStage(sky);
	
	cloudSky = new FlxSprite().loadGraphic(Paths.image(("backgrounds/week4/" + (darkPrefix) + "cloud_sky")));
	cloudSky.scrollFactor.set(0.225, 0.225);
	cloudSky.screenCenter();
	cloudSky.y -= (cloudSky.height) / 2;
	__dsSetZ(cloudSky, -7);
	__dsAddStage(cloudSky);
	
	cloudBack = new FlxSprite().loadGraphic(Paths.image(("backgrounds/week4/" + (darkPrefix) + "cloud_back")));
	cloudBack.scrollFactor.set(0.15, 0.15);
	cloudBack.screenCenter();
	cloudBack.y -= (cloudBack.height) / 4;
	__dsSetZ(cloudBack, -5);
	__dsAddStage(cloudBack);
	
	cloud4 = __dsNewBackdrop(Paths.image('backgrounds/week4/cloud'), 1, 0);
	cloud4.scrollFactor.set(0.1, 0.4);
	cloud4.y = -80;
	cloud4.scale.set(3, 2);
	cloud4.blend = 0;
	cloud4.alpha = 0.2;
	cloud4.color = 0xffFFABB8;
	cloud4.velocity.x = 3000;
	cloud4.y += 200;
	__dsAddStage(cloud4);
	
	if (!dark)
	{
		sun = new FlxSprite().loadGraphic(Paths.image('backgrounds/week4/sun'));
		sun.scrollFactor.set(0.125, 0.125);
		sun.screenCenter();
		sun.y += 50;
		__dsSetZ(sun, -4);
		__dsAddStage(sun);
	}
	
	cloudFront = new FlxSprite().loadGraphic(Paths.image(("backgrounds/week4/" + (darkPrefix) + "cloud_front")));
	cloudFront.scrollFactor.set(0.35, 0.35);
	cloudFront.screenCenter();
	__dsSetZ(cloudFront, -4);
	__dsAddStage(cloudFront);

	if (!ClientPrefs.data.lowQuality) {
			bgHenchmen = __dsNewGroup(825, -40);
		bgHenchmen.scrollFactor.set(0.2, 0.175);
		__dsAddStage(bgHenchmen);

		seat = fromHenchmen();
		seat.setPosition(seat.x + 75, seat.y - 70);
		__dsAddAnimPrefix(seat, 'idle', 'SpeakerSeatBACK', 24, false);
		__dsPlayAnim(seat, 'idle');
		__dsSetScale(seat, 0.5,0.5);
		bgHenchmen.add(seat);

		speakers = fromHenchmen();
		__dsAddAnimPrefix(speakers, "idle", "HenchmenBoomBoxBACK", 24, false);
		__dsPlayAnim(speakers, 'idle');
		__dsSetScale(speakers, 0.5, 0.5);
		bgHenchmen.add(speakers);
		bgDoods.push(speakers);

		henchmen = fromHenchmen();
		henchmen.setPosition(henchmen.x + 50, henchmen.y - 130);
		__dsAddAnimByIndices(henchmen, offsetDancers ? 'danceLeft' : 'danceRight', 'DJHENCHMENIDLE', [0, 1, 2, 3, 4], 24, false);
		__dsAddAnimByIndices(henchmen, offsetDancers ? 'danceRight' : 'danceLeft', 'DJHENCHMENIDLE', [5, 6, 7, 8, 9], 24, false);
		__dsAddAnimPrefix(henchmen, 'ending', 'DJHENCHMENENDING', 24, false);
		__dsSetScale(henchmen, 0.75, 0.75);
		bgHenchmen.add(henchmen);
		bgDoods.push(henchmen);

		screen = fromHenchmen();
		screen.setPosition(screen.x + 137.5, screen.x + 65);
		__dsAddAnimPrefix(screen, "idle", 'JUMBOTRON', 24, true);
		__dsPlayAnim(screen, 'idle');
		__dsSetScale(screen, 0.5,0.5);
		bgHenchmen.add(screen);
		
		for(i in bgHenchmen.members)
			if(i != screen) i.color = dark ? 0xFF885dc9 : FlxColor.WHITE;

		bgHenchmen.setPosition(825,-40);

		bgPlane = __dsSetFrames(new FlxSprite(200, 250), Paths.getSparrowAtlas('backgrounds/week4/bgPlane'));
		bgPlane.animation.addByPrefix('fuck', 'BG limo PINK', 20, true);
		bgPlane.animation.play('fuck');
		bgPlane.scrollFactor.set(0.3, 0.25);
		                       
		bgPlane.color = dark ? 0xFF5E47C5 : FlxColor.WHITE;
		__dsAddStage(bgPlane);

		final doodCount = 4;
		
		for (i in 0...doodCount)
		{
			final id = ((i + 1) % 2 == 0 ? '2' : '1');
			
			var dood = new FlxSprite();
			dood.frames = (Paths.getSparrowAtlas("backgrounds/week4/back henchmen"));
			__dsAddAnimByIndices(dood, offsetDancers ? 'danceLeft' : 'danceRight', 'HenchmanIdle' + id, [0, 1, 2, 3, 4], 24, false);
			__dsAddAnimByIndices(dood, offsetDancers ? 'danceRight' : 'danceLeft', 'HenchmanIdle' + id, [5, 6, 7, 8, 9], 24, false);
			__dsAddAnimPrefix(dood, "oh", "HenchmanOh" + id, 24, false);
			__dsAddAnimByIndices(dood, "oh-loop", "HenchmanOh" + id, [2,3,4,5], 24, true);
			__dsAddOffset(dood, "oh", -10, -45);
			__dsAddOffset(dood, "oh-loop", -10, -45);
			__dsPlayAnim(dood, 'danceLeft');
			__dsFieldSet(dood, 'danceEveryNumBeats', 2);
			dood.scrollFactor.set(bgPlane.scrollFactor.x, bgPlane.scrollFactor.y);
			dood.setPosition(bgPlane.x + 400 + (350 * i), bgPlane.y - (id == '1' ? 310 : 360));
			dood.color = dark ? 0xffd396ff : 0xffFF96AD;
			__dsNoop();
			__dsAddStage(dood);
			bgDoods.push(dood);
			bgbros.push(dood);

			__dsWatchAnim(dood, false, (anim)->{
				if(anim == 'oh')
					__dsPlayAnim(dood, "oh-loop", true);
			});
		}	
	
		if (!dark)
		{
			cloud3 = __dsNewBackdrop(Paths.image('backgrounds/week4/cloud'), 1, 0);
			cloud3.scrollFactor.set(0.2, 0.6);
			cloud3.y = 150;
			cloud3.scale.set(2.7, 1.8);
			cloud3.alpha = 0.5;
			cloud3.color = 0xffFF9280;
			cloud3.velocity.x = 4000;
			__dsAddStage(cloud3);
		}

		if (PlayState.SONG.song.toLowerCase() == 'satin panties')
		{
			bgHenchmen.x -= 45;
			bgHenchmen.y -= 800;
			henchmenMoving = false;
			
			henchmenIntro = __dsNewBopper(450, -700, 'backgrounds/week4/henchmen');
			__dsLoadAtlas(henchmenIntro, 'backgrounds/week4/henchmen');
			__dsAddAnimPrefix(henchmenIntro, 'intro', 'INTRO', 24, false);
			__dsPlayAnim(henchmenIntro, 'intro');
			__dsPauseAnim(henchmenIntro);
			__dsAddStage(henchmenIntro);

			henchmenIntro.y += 500;

			__dsWatchFrame(henchmenIntro, (anim, frame)->{
				switch(frame){
					case 185:
						__dsTween(henchmenIntro, {y: henchmenIntro.y - 900}, 2, {ease: FlxEase.backIn, onComplete: ()->{
							__dsTween(bgHenchmen, {x: 825, y: -40}, 2.4, {ease: FlxEase.quadIn, onComplete: ()->{
								henchmenMoving = true;
								__dsTweenNum(0.7, 1.0, 1.5, {onUpdate: (t)->{moveEase = t.value;}});
							}});
						}});
						for(i in [game.dad, game.gf, game.boyfriend, frontPlane, frontDoods])
							__dsTween(i, {y: i.y - 450}, 1.5, {ease: FlxEase.circOut});

						__dsTween(game.camGame, {zoom: 0.6}, 1.5, {ease: FlxEase.backInOut});
						__dsTween(game.camFollow, {y: game.camFollow.y + 450}, 1.7, {ease: FlxEase.circOut, onComplete: ()->{game.isCameraOnForcedPos = false;}});
				}
			});

			__dsWatchAnim(henchmenIntro, false, (anim)->{
				henchmenIntro.visible = false;
			});

			henchmenIntro.color = 0xFFebbccf;
			__dsNoop();
			
			if(ClientPrefs.data.shaders){
				var rim = __dsNewDropShadow();
				__dsFieldSet(rim, 'color', 0xffFF5500);
				__dsFieldSet(rim, 'distance', 10);
				__dsFieldSet(rim, 'attachedSprite', game.members[0]);
				__dsFieldSet(rim, 'angle', 90);
				__dsFieldSet(rim, 'uFrameBounds', { value: [-0.2, -0.9, 2, 2] });
				rims.push(rim);
				
				henchmenIntro.shader = rim;
			}
		}
		
		if(curSong == 'm.i.l.f')
		{
			for(i in 0...4)
			{
				var firework = new Character(0,0,'fireworks');
				firework.screenCenter();
				__dsSetScale(firework, 1.5,1.5);
				firework.x += -200 + (500 * i);
				firework.y += 30;
				firework.scrollFactor.set(0.3, 0.3);
				firework.visible = false;
				__dsAddStage(firework);
				fireworks.push(firework);

				__dsWatchAnim(firework, false, (anim)->{
					if(anim != 'start')
						firework.visible = false;
				});
				__dsWatchFrame(firework, (anim, frame)->{
					switch(anim)
					{
						case 'start':
							switch(frame)
							{
								case 0:
									firework.y = 800;
								case 5:
									__dsTween(firework, {y: -75}, 0.5);
							}
					}
				});
			}
		}
	}

	frontPlane = __dsLoadAtlas(__dsNewBopper(-640, 650, 'backgrounds/week4/frontPlane'), 'backgrounds/week4/frontPlane');
	__dsAddAnimPrefix(frontPlane, 'idle', 'Henchmen/limoDrive', 20, true);
	__dsPlayAnim(frontPlane, 'idle');
	__dsAddStage(frontPlane);

	frontDoods = new Character(520, -70, 'henchmen');
	__dsAddStage(frontDoods);
	bgDoods.push(frontDoods);
	
	cloud1 = __dsNewBackdrop(Paths.image('backgrounds/week4/cloud'), 1, 0);
	cloud1.scrollFactor.set(0.45, 1);
	__dsSetZ(cloud1, 998);
	cloud1.y = 500;
	cloud1.scale.set(2.7, 1.7);
	cloud1.blend = 0;
	cloud1.color = 0xff7D5550;
	cloud1.velocity.x = 8000;
	cloud1.alpha = 0.26;
	__dsAddStage(cloud1);
	
	cloud2 = __dsNewBackdrop(Paths.image('backgrounds/week4/cloud'), 1, 0);
	cloud2.scrollFactor.set(0.45, 1);
	__dsSetZ(cloud2, 999);
	cloud2.y = 700;
	cloud2.scale.set(3.7, 2.7);
	cloud2.blend = 0;
	cloud2.color = 0xff73271E;
	cloud2.velocity.x = 20005;
	cloud2.alpha = 0.3;
	__dsAddStage(cloud2);
	
	clouds = [cloud1, cloud2];
	
	overlayLight = new FlxSprite().makeGraphic(1280 / 0.5, 720 / 0.5, FlxColor.WHITE);
	overlayLight.scrollFactor.set();
	overlayLight.screenCenter();
	__dsSetZ(overlayLight, 999);
	overlayLight.blend = 10;
	overlayLight.color = OVERLAYCOLORS[0];
	overlayLight.alpha = dark ? 0 : 0.3;
	__dsAddStage(overlayLight);
		
	overlayDark = new FlxSprite().makeGraphic(1280 / 0.5, 720 / 0.5, FlxColor.WHITE);
	overlayDark.scrollFactor.set();
	overlayDark.screenCenter();
	__dsSetZ(overlayDark, 999);
	overlayDark.blend = 10;
	overlayDark.color = OVERLAYCOLORS[1];
	overlayDark.alpha = dark ? 0.3 : 0.0;
	__dsAddStage(overlayDark);


	for (i in bgDoods)
		__dsDance(i);

	if (PlayState.SONG.song.toLowerCase() == 'satin panties' || PlayState.SONG.song.toLowerCase() == 'awooga')
	{
		game.skipCountdown = true;
		countdownDelay = 0.9;
	}
	
	if (PlayState.SONG.song.toLowerCase() == 'awooga') makeAwoogaFade();
	
	if (dark)
	{
		cloud4.velocity.x = 2200;
		
		cloudBack.y -= 100;
	}
	
	holdSubdivisions = ClientPrefs.data.lowQuality ? 1 : 2;
__dsLoadingStage = false;} catch(__dsErr:Dynamic) { __dsLogErr("onCreate", __dsErr); }}

function onBeatHit()
{try {__dsLoadingStage = false;
	for (i in bgDoods)
		__dsDance(i, true);
} catch(__dsErr:Dynamic) { __dsLogErr("onBeatHit", __dsErr); }}

function onCountdownTick()
{try {__dsLoadingStage = false;
	for (i in bgDoods)
		__dsDance(i, true);
} catch(__dsErr:Dynamic) { __dsLogErr("onCountdownTick", __dsErr); }}

function onUpdate(elapsed)
{try {__dsLoadingStage = false;
	if (!ClientPrefs.data.lowQuality) {
		if(henchmenMoving)
		{
			totalElapsed += elapsed * moveEase;
		
			final f1 = ((Math.sin(totalElapsed) / 2) * moveEase) + 1;
			final f2 = (Math.sin(totalElapsed * 2) * -1.5 * moveEase) + 1;

			bgHenchmen.x = FlxMath.lerp(bgHenchmen.x, 200 + (625 * f1), elapsed * 5);
			bgHenchmen.y = FlxMath.lerp(bgHenchmen.y, 30 + (-70 * f2), elapsed * 5);
		}
	}
} catch(__dsErr:Dynamic) { __dsLogErr("onUpdate", __dsErr); }}

function onSongStart()
{try {__dsLoadingStage = false;
	switch (curSong)
	{
		case 'satin-panties':
			if(ClientPrefs.data.lowQuality) return;
			__dsPlayAnim(henchmenIntro, 'intro');

			                                      

			__dsTween(game.camFollow, {y: __dsCharCamPos(game.boyfriend).y - 1200}, 3.6, {ease: FlxEase.quadOut});
			__dsTween(game.camGame, {zoom: 0.785}, 4, {ease: FlxEase.quadOut});
			__dsTween(henchmenIntro, {y: henchmenIntro.y - 500}, 2, {ease: FlxEase.quintOut, startDelay: 1});

			                        
			game.camGame.flash(0xFF000000, 5);
			game.camGame.visible = true;
			
			__dsWait(7.5, () -> {
				__dsTween(game.camHUD, {alpha: 1}, 1.5);
			});
		
		case 'awooga':
			henchmenMoving = false;
			
			game.camGame.flash(0xFF000000, 5);
			game.camGame.visible = true;
			__dsTween(game.camGame, {zoom: 0.775}, 2.8, {ease: FlxEase.quadOut});
	}
} catch(__dsErr:Dynamic) { __dsLogErr("onSongStart", __dsErr); }}

function onStepHit()
{try {__dsLoadingStage = false;
	if(ClientPrefs.data.lowQuality) return;
	if (curSong == 'awooga')
	{
		switch (curStep)
		{
			case 1280:
				game.camGame.alpha = 0;
		}
	}
	if (curSong == 'high')
	{
		switch (curStep)
		{
			case 1024:
				game.camGame.alpha = 0;
		}
	}
} catch(__dsErr:Dynamic) { __dsLogErr("onStepHit", __dsErr); }}


function onCreatePost()
{try {__dsLoadingStage = false;
	__dsInitScript('data/scripts/achievements/Week_4');
	if(ClientPrefs.data.lowQuality) return;

	switch (curSong)
	{
		case 'satin-panties':
			__dsSnapCam(
				__dsCharCamPos(game.boyfriend).x - 380, 
				__dsCharCamPos(game.boyfriend).y - 600, 
			true);

			for(i in [game.dad, game.gf, game.boyfriend, frontPlane, frontDoods])
				i.y += 450;

			FlxG.camera.zoom = 1.8;
			game.camGame.visible = false;
			game.camHUD.alpha = 0;

			__dsModFuncOnce(744, ()->{
				__dsPlayAnim(henchmen, 'ending', true);
				henchmen.skipDance = true;

				__dsPlayAnim(game.dad, 'fail', true);
				game.dad.specialAnim = true;

				__dsPlayAnim(game.gf, 'fail', true);
				game.gf.specialAnim = true;

				for(i in bgDoods)
				{
					if(i != speakers)
					{
						__dsPlayAnim(i, "oh", true);
						i.skipDance = true;
					}
				}

				__dsTweenNum(1, 0.0, 1.5, {onUpdate: (t)->{moveEase = t.value;}, onComplete: (t)->{ 
					henchmenMoving = false;
					__dsTween(bgHenchmen, {x: 730, y: 70}, 2, {ease: FlxEase.quartInOut});
				 }});
			});

			__dsModFuncOnce(760, ()->{
				__dsTween(game.camHUD, {alpha: 0.1}, 1);

				game.isCameraOnForcedPos = true;
				__dsTween(game, {defaultCamZoom: 1.2}, 2);
				__dsTween(game.camFollow, {x: 2100, y: -1000}, 2);

				                                                         
				                                                                    

				for(i in bgDoods)
					if (i != henchmen && i != bgHenchmen.members[1] && i != frontDoods) __dsTween(i, {alpha: 0.3}, 1.3);

			});

			__dsModFuncOnce(810, ()->{
				game.dad.idleSuffix = '-mad';
				game.dad.idleSuffix = '-mad';
				game.dad.recalculateDanceIdle();

				__dsPlayAnim(game.gf, 'mad', true);
				game.gf.specialAnim = true;
				game.gf.skipDance = true;

			});

			__dsModFuncOnce(830, ()->{
				for(i in bgDoods)
					if (i != henchmen && i != bgHenchmen.members[1] && i != frontDoods) __dsTween(i, {alpha: 1}, 1.3);

				__dsPlayAnim(game.boyfriend, "laugh", true);
				game.boyfriend.specialAnim = true;
				game.dad.idleSuffix = '-mad';

				__dsTween(game.camFollow, {x: __dsCharCamPos(game.boyfriend).x - 150, y: __dsCharCamPos(game.boyfriend).y - 70}, 3, {ease: FlxEase.backInOut});
				__dsTween(game, {defaultCamZoom: 0.75}, 3, {ease: FlxEase.backOut});
			});

			__dsModFuncOnce(860, ()->{
				__dsTween(game.camHUD, {alpha: 1}, 1);
			});

			__dsModFuncOnce(885, ()->{
				__dsPlayAnim(game.gf, 'end', true);
				game.gf.specialAnim = true;
				game.gf.skipDance = false;
			});
		case 'awooga':
			__dsSnapCam(__dsCharCamPos(game.boyfriend).x - 180, __dsCharCamPos(game.boyfriend).y - 350, true);
			FlxG.camera.zoom = 1.3;
			game.camGame.visible = false;
			henchmenMoving = false;

			var fuckers = bgbros.copy();
			fuckers.push(bgPlane);

			for(i in fuckers)
				i.x += 1400;

			bgHenchmen.y -= 500;

			final flower_data = [
				[50, 150, 1],
				[110, 550, 1.1],
				[350, 195, 1.2],
				[620, 435, 1],
				[770, 535, 0.95],
				[1170, 95, 0.95]
			];
			flowers_group = __dsNewTypedGroup();
			__dsAddStage(flowers_group);

			var black_overlay = new FlxSprite(-FlxG.width, -FlxG.height).makeGraphic(FlxG.width * 3, FlxG.height * 3, FlxColor.BLACK);
			black_overlay.alpha = 0;
			black_overlay.scrollFactor.set(0, 0);
			__dsAddStage(black_overlay);

			var spotlightmm = new FlxSprite(230, -300).loadGraphic(Paths.image('backgrounds/week4/awooga_flair/spotlightmm'));
			spotlightmm.blend = 0;
			spotlightmm.scale.set(2.2, 2.2);
			spotlightmm.alpha = 0;
			__dsAddStage(spotlightmm);

			var spotlightbf = new FlxSprite(1470, -300).loadGraphic(Paths.image('backgrounds/week4/awooga_flair/spotlightbf'));
			spotlightbf.blend = 0;
			spotlightbf.scale.set(2.2, 2.2);
			spotlightbf.alpha = 0;
			__dsAddStage(spotlightbf);

			for(i in 0...flower_data.length){
				var flower = new FlxSprite(flower_data[i][0], flower_data[i][1]).loadGraphic(Paths.image('backgrounds/week4/awooga_flair/flowers' + Std.string(FlxG.random.int(1, 4))));
				flower.cameras = [game.camHUD];
				flower.scale.set(flower_data[i][2], flower_data[i][2]);
				flower.blend = 0;
				flower.angularVelocity = FlxG.random.int(10, 30) * (FlxG.random.bool(50) ? 1 : -1);
				flower.alpha = 0;
				flowers_group.add(flower);
			}
			
			__dsModFuncOnce(128, () -> {
				for(i in fuckers)
					__dsTween(i, {x: i.x - 1400}, 5, {ease: FlxEase.quadOut});

				__dsTween(bgHenchmen, {x: 825, y: -40}, 4, {ease: FlxEase.quadIn, onComplete: ()->{
					                
					totalElapsed = 0;
					__dsTweenNum(0.2, 1.0, 1.5, {ease: FlxEase.quintOut, onUpdate: (t)->{moveEase = t.value;}});						
					henchmenMoving = true;
				}});

				if (!dark)
				{
					awoogaSunset();
				}
			});

			for(i in [384, 1024]){
				__dsModFuncOnce(i, () -> {
					for(flower in flowers_group.members) __dsTween(flower, {alpha: 1}, 5);
					for(i in [spotlightbf, spotlightmm]) __dsTween(i, {alpha: 0.95}, 4.5);
					__dsTween(black_overlay, {alpha: 0.3}, 3.5);
	
					if(ClientPrefs.data.shaders){
						__dsTweenNum(-0.10, -0.3, 1.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('brightness', t.value); }});							
						__dsTweenNum(1.15, 1.3, 1.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('contrast', t.value); }});							
						__dsTweenNum(0.78, 0.6, 1.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('saturation', t.value); }});							
						__dsTweenNum(0.165, 0.18, 1.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('customred', t.value); }});							
						__dsTweenNum(0.09, 0.04, 1.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('customgreen', t.value); }});							
						__dsTweenNum(0.155, 0.2, 1.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('customblue', t.value); }});	
					}				
				});
			}			

			for(i in [512, 1160]){
				__dsModFuncOnce(i, () -> {
					for(flower in flowers_group.members) __dsTween(flower, {alpha: 0}, 1.8);
					for(i in [spotlightbf, spotlightmm]) __dsTween(i, {alpha: 0}, 3);
					__dsTween(black_overlay, {alpha: 0}, 4);

					if(ClientPrefs.data.shaders){
						__dsTweenNum(-0.3, -0.10, 2.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('brightness', t.value); }});							
						__dsTweenNum(1.3, 1.15, 2.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('contrast', t.value); }});							
						__dsTweenNum(0.6, 0.78, 2.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('saturation', t.value); }});							
						__dsTweenNum(0.18, 0.165, 2.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('customred', t.value); }});							
						__dsTweenNum(0.04, 0.09, 2.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('customgreen', t.value); }});							
						__dsTweenNum(0.2, 0.155, 2.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('customblue', t.value); }});		
					}								
				});
			}
	}
	__dsModSetValue("drunk", -0.15);
	
	for (i in [game.dad, game.gf, frontDoods])
		__dsNoop();
		
	for (i in [game.gf, game.boyfriend, game.dad, frontDoods])
	{
		i.color = dark ? 0xffa06fa3 : 0xffD199B0;
		
		if(ClientPrefs.data.shaders){
			var rim = __dsNewDropShadow();
			__dsFieldSet(rim, 'color', dark ? 0xFFFFFFFF : 0xffFF5500);
			__dsFieldSet(rim, 'distance', 10);
			__dsFieldSet(rim, 'attachedSprite', i);
			__dsFieldSet(rim, 'angle', 90);
			                                               
			rims.push(rim);
			
			i.shader = rim;
			__dsWatchFrame(i, (anim)->{
				__dsNoop(i.frame);
			});
		}
	}
} catch(__dsErr:Dynamic) { __dsLogErr("onCreatePost", __dsErr); }}

FADE_TIME = 100;

function awoogaSunset()
{
	for (i in [cloudSkyDupe, cloudBackDupe, cloudFrontDupe])
		__dsTween(i, {alpha: 1}, FADE_TIME);
		
	__dsTween(skyDupe, {alpha: 1, y: sky.y}, FADE_TIME * 1.5);
	__dsTween(sky, {alpha: 0}, FADE_TIME);
	
	for (i in [cloudSky, cloudBack, cloudFront])
		__dsTween(i, {alpha: 0}, FADE_TIME / 2, {startDelay: FADE_TIME / 3});

	__dsTween(overlayLight, {alpha: 0}, FADE_TIME / 2);
	__dsTween(overlayDark, {alpha: 0.3}, FADE_TIME / 2, {startDelay: FADE_TIME / 4});
	
	__dsTween(sun, {alpha: 0, y: sun.y + sun.height}, FADE_TIME / 1.5);
	__dsTween(cloud3, {alpha: 0}, FADE_TIME / 4);
	
	for (i in bgDoods)
		if(i != henchmen && i != speakers) __dsColor(i, FADE_TIME, 0xffFF96AD, 0xffd396ff);
	
	for(i in bgHenchmen.members)
		__dsColor(i, FADE_TIME, FlxColor.WHITE, 0xFF885dc9);

	for (i in [game.gf, game.boyfriend, game.dad, frontDoods])
		__dsColor(i, FADE_TIME, 0xffD199B0, 0xffa06fa3);
		
	final fuck = new FlxSprite().makeGraphic(1, 1, FlxColor.WHITE);
	fuck.color = 0xffFF5500;
	
	__dsColor(fuck, FADE_TIME, 0xffFF5500, 0xFFFFFFFF,
		{
			onUpdate: (t) -> {
				for (i in rims)
					i.color = fuck.color;
			}
		});
		
	__dsColor(bgPlane, FADE_TIME, FlxColor.WHITE, 0xFF5E47C5);
}

function makeAwoogaFade()
{
	final pref = 'backgrounds/week4/dark';
	
	skyDupe = makeDupe(sky);
	skyDupe.loadGraphic(Paths.image('$pref/sky'));
	skyDupe.y -= 300;
	
	cloudSkyDupe = makeDupe(cloudSky);
	cloudSkyDupe.loadGraphic(Paths.image('$pref/cloud_sky'));
	
	cloudBackDupe = makeDupe(cloudBack);
	cloudBackDupe.loadGraphic(Paths.image('$pref/cloud_back'));
	
	cloudFrontDupe = makeDupe(cloudFront);
	cloudFrontDupe.loadGraphic(Paths.image('$pref/cloud_front'));
	
	__dsRefreshZ();
}

function makeDupe(copy)
{
	var spr = copy.clone();
	__dsSetScale(spr, spr.scale.x, spr.scale.y);
	spr.scrollFactor.set(copy.scrollFactor.x, copy.scrollFactor.y);
	spr.setPosition(copy.x, copy.y);
	__dsSetZ(spr, __dsZ(copy) + 1);
	spr.alpha = 0.001;
	__dsAddStage(spr);
	
	return spr;
}



voiceline_stuff = [
	["kick'n'scratch", 'ks_line_', 7],
	["kick'n'scratch", 'ks_line_', 7]
];
function deathAnimStart() {	
	var voice_to_play:Int = FlxG.random.int(0, 1);
	__dsTween(FlxG.sound.music, {volume: 0.5}, 0.2);
	__dsWait(0.2, () -> {
		gameovervoiceline = FlxG.sound.play(Paths.sound('gameoverlines/' + voiceline_stuff[voice_to_play][0] + '/' + voiceline_stuff[voice_to_play][1] + FlxG.random.int(1, Std.int(voiceline_stuff[voice_to_play][2]))));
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

