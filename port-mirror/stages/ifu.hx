// Converted from NightmareVision HScript for Psych Engine 0.7.3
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

var platform = null;
var lava = null;
var lavaShader = null;
var teleporters = null;
var circles = null;
var bg2 = null;
var doIntro = null;
var silhouette = null;
var cutscene = null;
var fade = null;
var shakeTime = null;
var shakeAmount = null;
var e = null;
var ifuCore = null;
var bgIfu = null;
var pillar1 = null;
var pillar2 = null;
var idi_small = null;
var black = null;
var toaster = null;
var pillar3 = null;
var imp_group = null;
var imp = null;
var idi_medium = null;
var idi_big = null;
var idi_big2 = null;
var idi_big3 = null;
var add2 = null;
var fucker1 = null;
var black_bg = null;
var fatty = null;
var dress = null;
var palm = null;
var spotlight = null;
var fingers = null;
var fucker2 = null;
var vig = null;
var fx = null;
var idi_chudlings = null;
var beatsPerZoom = null;
var cameraSpeed = null;






lavaShader = __dsNewShader('heat');
lavaShader.setFloat('force', 0.4);

teleporters = [];
circles = [];
bg2 = [];

doIntro = true;
game.skipCountdown = true;

silhouette = __dsNewShader('silhouette');

function onCreate()
{try {__dsLoadingStage = true;
	var sky1 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/clouds'));
	sky1.scrollFactor.set(0.2,0.2);
	sky1.screenCenter();
	sky1.alpha = 0.925;

	var sky2 = new FlxSprite().makeGraphic(sky1.width, sky1.height, 0xFF310000);
	sky2.scrollFactor.set(0.2,0.2);
	sky2.screenCenter();

	__dsAddStage(sky2);

	ifuCore = new FlxSprite(0,-480);
	ifuCore.frames = (Paths.getSparrowAtlas('backgrounds/crunchin/legacy/ifunnycore'));
	ifuCore.animation.addByPrefix("idle", "idle", 24, true);
	ifuCore.animation.play('idle');
	ifuCore.scrollFactor.set(0.1,0.1);
	__dsAddStage(ifuCore);

	__dsAddStage(sky1);

	bgIfu = new FlxSprite();
	bgIfu.frames = (Paths.getSparrowAtlas('backgrounds/crunchin/legacy/Background_Ifu'));
	bgIfu.animation.addByPrefix('idle', 'Background Face', 24, true);
	bgIfu.animation.addByPrefix('tele', 'Tele', 24, false);
	bgIfu.animation.play('idle');
	__dsSetScale(bgIfu, 0.66,0.66);
	bgIfu.scrollFactor.set(0.11,0.11);
	bgIfu.centerOnObject(ifuCore);
	bgIfu.y += 110;
	__dsAddStage(bgIfu);

	var add1 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/add'));
	add1.scrollFactor.set(0.2,0.2);
	add1.screenCenter();
	add1.blend = 0;
	__dsAddStage(add1);

	if(!ClientPrefs.data.lowQuality){
		pillar1 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/pillar1'));
		pillar1.scrollFactor.set(0.225, 0.225);
		pillar1.screenCenter();
		__dsAddStage(pillar1);
	}

	var mountains = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/mountains'));
	mountains.scrollFactor.set(0.32,0.32);
	mountains.screenCenter();
	__dsAddStage(mountains);

	if(!ClientPrefs.data.lowQuality){
		pillar2 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/pillar2'));
		pillar2.scrollFactor.set(0.35, 0.35);
		pillar2.screenCenter();
		__dsAddStage(pillar2);

		idi_small = __dsNewBopper(null, null, 'backgrounds/crunchin/legacy/idi');
		__dsLoadAtlas(idi_small, 'backgrounds/crunchin/legacy/idi');
		idi_small.setPosition(1100, 0);
		__dsAddAnimPrefix(idi_small, "idi", 'idismallfull', 16, false);
		__dsPlayAnim(idi_small, 'idi');
		idi_small.alpha = 0;
		__dsSetScale(idi_small, 1.6, 1.6);
		idi_small.scrollFactor.set(0.4,0.4);
		__dsAddStage(idi_small);	
	}
	
	black = new FlxSprite().makeGraphic(FlxG.width * 3, FlxG.height * 3, FlxColor.BLACK);
	black.scrollFactor.set();
	black.screenCenter();
	black.alpha = 0;
	__dsAddStage(black);

	lava = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/lava'));
	lava.scrollFactor.set(0.45,0.5);
	lava.screenCenter();
	lava.y += lava.height + 20; 
	if(ClientPrefs.data.shaders && !ClientPrefs.data.lowQuality) lava.shader = lavaShader;
	__dsAddStage(lava);

	var cave = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/cave'));
	cave.scrollFactor.set(0.5,0.5);
	cave.screenCenter();
	__dsAddStage(cave);

	if(!ClientPrefs.data.lowQuality){
		toaster = new FlxSprite();
		toaster.frames = (Paths.getSparrowAtlas('backgrounds/crunchin/legacy/legacy_animated_assets'));
		toaster.setPosition(-600, 680);
		toaster.angle = -120;
		toaster.animation.addByPrefix("toaster", 'Toast Pop Out', 24, false);
		toaster.scale.set(0.7, 0.7);
		toaster.scrollFactor.set(0.54,0.54);
		__dsAddStage(toaster);

		pillar3 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/pillar3'));
		pillar3.scrollFactor.set(0.55, 0.55);
		pillar3.screenCenter();
		pillar3.scale.set(1.2, 1);
		__dsAddStage(pillar3);

		imp_group = __dsNewTypedGroup();
		__dsAddStage(imp_group);

		final imp_data = [
			[[-650, 500], 'Clippy', [1, 1], [0.64, 0.64], false],                                             
			[[1500, -100], 'Nyan', [1.1, 1.1], [0.64, 0.64], true],
			[[-800, 100], 'Forever', [0.85, 0.85], [0.59, 0.59], false],
			[[1300, 350], 'Bonzo', [0.7, 0.7], [0.57, 0.57], true]
		];
		for(i in 0...4){
			imp = new FlxSprite(imp_data[i][0][0], imp_data[i][0][1] + FlxG.height * 2);
			imp.frames = (Paths.getSparrowAtlas('backgrounds/crunchin/legacy/legacy_animated_assets'));
			imp.animation.addByPrefix(imp_data[i][1], imp_data[i][1], 24, true);
			imp.animation.play(imp_data[i][1]);
			imp.scale.set(imp_data[i][2][0], imp_data[i][2][1]);
			imp.scrollFactor.set(imp_data[i][3][0], imp_data[i][3][0]);
			imp.flipX = imp_data[i][4];
			imp.ID = i;
			imp_group.add(imp);	
		}

		final spread:Float = 2.5;
		var offsets = [
			[-111, -62],
			[132, -44],
			[15, 136],
			[22,-185],
			[-180, 101],
			[211, 125],
			[215, -95]
		];

		var sizes = [1.1, 1.7, 2.0, 3.1, 4.2, 6.4, 7.8];

		var anim = 0;
		for(i in 1...offsets.length)
		{
			anim++;
			if(anim > 5)
				anim = 0;

			var face = new FlxSprite();
			face.frames = Paths.getSparrowAtlas('backgrounds/crunchin/legacy/Ifu_Teleport_Faces');
			face.animation.addByPrefix('tele', 'Teleport Face $anim', 24, false);
			face.animation.play('tele');
			face.scrollFactor.set(0.11,0.11);
			face.centerOnObject(bgIfu);
			face.blend = 5;
			face.ID = i;
			teleporters.push(face);

			__dsSetScale(face, sizes[i - 1], sizes[i - 1]);
			face.centerOnObject(bgIfu);
			face.x += offsets[i - 1][0] * spread;
			face.y += offsets[i - 1][1] * spread;

			var circle = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/pulse'));
			circle.scrollFactor.set(0.11,0.11);
			circle.setGraphicSize(face.width * 1.4, face.height * 1.4);
			circle.updateHitbox();
			circle.centerOnObject(face);
			circle.blend = 0;
			circles.push(circle);

			__dsAddStage(face);
			__dsAddStage(circle);

			circle.alpha = face.alpha = 0;
			__dsSetZ(circle, i >= 4 ? 9999 : 0); __dsSetZ(face, i >= 4 ? 9999 : 0);
		}

		idi_medium = __dsNewBopper(null, null, 'backgrounds/crunchin/legacy/idi');
		__dsLoadAtlas(idi_medium, 'backgrounds/crunchin/legacy/idi');
		idi_medium.setPosition(-1200, -450);
		__dsAddAnimPrefix(idi_medium, "idi", 'idimeidumfull', 24, false);
		__dsPlayAnim(idi_medium, 'idi');
		__dsSetScale(idi_medium, 1.4, 1.4);
		idi_medium.scrollFactor.set(0.58,0.58);
		idi_medium.alpha = 0;

		idi_big = __dsNewBopper(null, null, 'backgrounds/crunchin/legacy/idi');
		__dsLoadAtlas(idi_big, 'backgrounds/crunchin/legacy/idi');
		idi_big.setPosition(500, -700);
		idi_big.ID = 1;

		idi_big2 = __dsNewBopper(null, null, 'backgrounds/crunchin/legacy/idi');
		__dsLoadAtlas(idi_big2, 'backgrounds/crunchin/legacy/idi');
		idi_big2.setPosition(-300, -100);
		idi_big2.ID = 2;

		idi_big3 = __dsNewBopper(null, null, 'backgrounds/crunchin/legacy/idi');
		__dsLoadAtlas(idi_big3, 'backgrounds/crunchin/legacy/idi');
		idi_big3.setPosition(700, -320);
		idi_big3.ID = 3;

		for(i in [idi_big, idi_big2, idi_big3]){
			__dsAddAnimPrefix(i, "idi", 'idibig' + i.ID, 16, false);
			__dsPlayAnim(i, 'idi');
			__dsSetScale(i, 0.8, 0.8);
			__dsSetZ(i, 100);
			i.scrollFactor.set();
			i.alpha = 0;
			i.cameras = [game.camHUD];
			__dsAddStage(i);
		}
	}

	var cobson = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/cobson'));
	cobson.scrollFactor.set(0.5125,0.5125);
	cobson.screenCenter();
	cobson.y -= 500;
	__dsAddStage(cobson);

	if(!ClientPrefs.data.lowQuality)	__dsAddStage(idi_medium);

	platform = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/platform'));
	__dsSetScale(platform, 1.2,1.2);
	__dsSetZ(platform, 1);
	__dsAddStage(platform);
	__dsSetZ(game.boyfriendGroup, 2);

	add2 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/add2'));
	add2.scrollFactor.set(0.2,0.2);
	add2.screenCenter();
	add2.blend = 0;
	__dsSetZ(add2, 999);
	__dsAddStage(add2);

	fucker1 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/end/bg'));
	fucker1.scrollFactor.set(0.3,0.3);
	fucker1.screenCenter();
	fucker1.x -= 60;
	__dsAddStage(fucker1);

	black_bg = new FlxSprite(-FlxG.width * 1.5, -FlxG.height * 1.5).makeGraphic(FlxG.width * 6, FlxG.height * 4, FlxColor.RED);
	black_bg.alpha = 0;
	__dsAddStage(black_bg);

	final scale = 2.0;

	fatty = new Character(0,-100,'ifu_big');

	dress = new FlxSprite(fatty.x - 500, fatty.y + 750);
	dress.frames = Paths.getSparrowAtlas('backgrounds/crunchin/legacy/end/fat');
	dress.animation.addByPrefix('idle', 'Dress', 24, true);
	dress.animation.play('idle');
	__dsSetScale(dress, scale,scale);

	                                                      
	palm = new Character(fatty.x + 880, fatty.y + 390, 'fingers');
	__dsPlayAnim(palm, 'palm', true);
	__dsWatchFrame(palm, (anim, frame)->{
		if(anim == 'palm close' && frame == 11) game.boyfriendGroup.visible = false;
	});

	spotlight = new FlxSprite(palm.x + 30, palm.y - 800).loadGraphic(Paths.image('backgrounds/crunchin/legacy/end/spotlight'));
	spotlight.scrollFactor.set(1, -0.05);
	__dsSetZ(spotlight, 5);
	spotlight.blend = 0;

	                                                      
	fingers = new Character(palm.x - 90, palm.y + 300, 'fingers');
	__dsPlayAnim(fingers, 'fingers', true);
	__dsSetZ(fingers, 6);

	__dsAddStage(dress);
	__dsAddStage(fatty);
	__dsAddStage(palm);
	__dsAddStage(spotlight);
	__dsAddStage(fingers);

	fatty.x += 415;
	fatty.y += 190;

	fucker2 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/end/overlay'));
	__dsSetZ(fucker2, 999);
	fucker2.screenCenter();
	fucker2.scrollFactor.set(0,1);
	__dsAddStage(fucker2);

	for(i in [black_bg, fatty, dress, palm, spotlight, fingers, fucker1, fucker2])
	{
		i.visible = false;
		bg2.push(i);
	}
	vig = new FlxSprite().loadGraphic(Paths.image("vignette"));
	vig.color = FlxColor.BLACK;
	vig.cameras = [game.camOther];
	__dsAddStage(vig);

	fx = new FlxSprite().makeGraphic(1280*3,720*3,0xFFf7b783);
	fx.screenCenter();
	fx.scrollFactor.set();
	fx.blend = 0;
	__dsSetZ(fx, 999);
	fx.alpha = 0;
	__dsAddStage(fx);

	if(!ClientPrefs.data.lowQuality){
		for(i in [pillar1, pillar2, pillar3]) i.y += i.height;
	
		idi_chudlings = new Character(-100, -170, 'idi_chudlings');
		idi_chudlings.cameras = [game.camOther];
		idi_chudlings.alpha = 0;
		__dsAddStage(idi_chudlings);
	
	}

	__dsNoop();
__dsLoadingStage = false;} catch(__dsErr:Dynamic) { __dsLogErr("onCreate", __dsErr); }}



function onCreatePost()
{try {__dsLoadingStage = false;
	__dsInitScript('data/scripts/achievements/Misc');
	__dsInitScript('data/scripts/crunchin_hud');

	game.gfGroup.scrollFactor.set(0.4, 0.4);
	game.gfGroup.visible = false;

	platform.centerOnObject(game.boyfriend);
	platform.x += 45;
	platform.y += platform.height*1.1;

	if(ClientPrefs.data.shaders && !ClientPrefs.data.lowQuality)
	{
		var rim1 = __dsNewDropShadow();
		__dsFieldSet(rim1, 'color', 0xFFde5a00);
		__dsFieldSet(rim1, 'distance', 50);
		__dsFieldSet(rim1, 'angle', -90);
		__dsFieldSet(rim1, 'attachedSprite', game.members[0]);
		__dsFieldSet(rim1, 'antialiasAmt', 3);

		var rim2 = __dsNewDropShadow();
		__dsFieldSet(rim2, 'color', 0xFFde5a00);
		__dsFieldSet(rim2, 'distance', 18);
		__dsFieldSet(rim2, 'angle', -70);
		__dsFieldSet(rim2, 'attachedSprite', game.members[0]);
		__dsFieldSet(rim2, 'threshold', 0.0);
		__dsFieldSet(rim2, 'strength', 1.3);

		__dsNoop();
		game.dad.shader = rim2;

		__dsNoop();
		game.boyfriend.shader = rim1;
	}
	game.boyfriend.color = 0xFFffd0b0;
	game.dad.color = 0xFFffaf7a;

	__dsField(2).owner = game.gf;
	__dsField(2).singers = [game.gf];
	__dsModSetValue("alpha", 1, 2);
	__dsModSetValue("transformX", -316, 2);
	                                              

	if(doIntro && !ClientPrefs.data.lowQuality)
	{
		game.camGame.visible = game.camHUD.visible = false;

		__dsModSetValue("alpha", 1, 0);
		__dsModEase(56, 64, "alpha", 0, 'quartInOut', 0);
		__dsModSetValue("opponentSwap", 0.5, 0);
		__dsModEase(280, 294, "opponentSwap", 0, 'expoInOut', 0);
		
		__dsModSetValue("alpha", 1, 1);
		__dsModEase(286, 290, "alpha", 0, 'quadInOut', 1);
		__dsModSetValue("transformY", -400, 1);
		__dsModEase(286, 290, "transformY", 0, 'quadInOut', 1);

		if (ClientPrefs.data.downScroll)
		{
		__dsModSetValue("transformY", 400, 1);
		}

		__dsModEase(2262, 2264, "alpha", 0, 'quadInOut', 2);
		__dsModEase(2262, 2264, "alpha", 1, 'quadInOut', 1);

		beatsPerZoom = 9999;

		cutscene = __dsNewVideoSprite();
		__dsVideoOnFormat(cutscene, () -> {
			cutscene.cameras = [game.camHUD];
			cutscene.setGraphicSize(1290);
			cutscene.updateHitbox();

			for(item in [iconP1, iconP2, healthBar, scoreTxt]) item.y += 170;
			for(item in [timeBar, timeTxt]) item.y -= 170;

			if (ClientPrefs.data.downScroll)
			{
				for(item in [iconP1, iconP2, healthBar, scoreTxt]) item.y -= 340;
				for(item in [timeBar, timeTxt]) item.y += 340;
			}

			vig.alpha = 0;
			game.camHUD.flash(FlxColor.BLACK, 1);
			game.camHUD.visible = true;
		});
		__dsLoad(cutscene, Paths.video('Dlegacyintro'), [2]);
		__dsVideoOnEnd(cutscene, () -> {
			if(ClientPrefs.data.flashing) game.camHUD.flash(FlxColor.RED, 2);
			else game.camHUD.flash(FlxColor.BLACK, 2);
			game.camGame.visible = true;
			vig.alpha = 1;
			beatsPerZoom = 2;
			for(item in [iconP1, iconP2, healthBar, scoreTxt]) __dsTween(item, {y: item.y - 170}, 2, {ease: FlxEase.sineInOut});
			for(item in [timeBar, timeTxt]) __dsTween(item, {y: item.y + 170}, 2, {ease: FlxEase.sineInOut});
			if (ClientPrefs.data.downScroll)
			{
				for(item in [iconP1, iconP2, healthBar, scoreTxt]) __dsTween(item, {y: item.y + 170}, 2, {ease: FlxEase.sineInOut});
				for(item in [timeBar, timeTxt]) __dsTween(item, {y: item.y - 170}, 2, {ease: FlxEase.sineInOut});
			}
		});
		__dsAddStage(cutscene);

		                    
		add2.alpha = 0.5;
		black.alpha = 0.975;

		__dsModFuncOnce(0, ()->{
			__dsSnapCam(__dsCharCamPos(game.dad).x - 110, __dsCharCamPos(game.dad).y - 300, true);
			game.camGame.zoom = game.defaultCamZoom = 0.6;
			__dsVideoPlay(cutscene);

			toaster.velocity.set(-75, -7);
			toaster.angularVelocity = 20;

			__dsTween(game.camFollow, {y: __dsCharCamPos(game.dad).y}, 15, {ease: FlxEase.quartOut});
		});

		__dsModFuncOnce(54, ()->{
			__dsTween(game.camHUD, {alpha: 1}, 1);
		});

		__dsModFuncOnce(64, ()->{
			__dsCancelTween(game.camFollow);
			__dsTween(game.camFollow, {x: __dsCharCamPos(game.boyfriend).x, y: __dsCharCamPos(game.boyfriend).y}, 11, {ease: FlxEase.quartOut});

			zoomTwn(0.5125, 11, FlxEase.quartOut, () -> {});
		});

		__dsModFuncOnce(128, ()->{
			__dsCancelTween(game.camFollow);
			__dsTween(game.camFollow, {x: __dsCharCamPos(game.dad).x, y: __dsCharCamPos(game.dad).y}, 11, {ease: FlxEase.quartOut});
		});

		__dsModFuncOnce(192, ()->{
			__dsCancelTween(game.camFollow);
			__dsTween(game.camFollow, {x: __dsCharCamPos(game.boyfriend).x, y: __dsCharCamPos(game.boyfriend).y}, 11, {ease: FlxEase.quartOut});
		});

		__dsModFuncOnce(230, ()->{
			zoomTwn(0.425, 11, FlxEase.quartOut, () -> {});
			__dsCancelTween(game.camFollow);
			__dsTween(game.camFollow, {x: __dsCharCamPos(game.dad).x + 350, y: __dsCharCamPos(game.dad).y}, 11, {ease: FlxEase.quartOut});			
		});

		__dsModFuncOnce(280, ()->{
			game.camGame.visible = false;
		});
	}

	__dsModFuncOnce(288, ()->{
		game.camGame.visible = true;
		shake(0.005, 7.5);

		__dsCancelTween(game.camGame);
		game.camGame.zoom = 0.9;
		game.defaultCamZoom = 0.4125;

		fx.alpha = 1;
		__dsTween(fx, {alpha: 0}, 1.8);

		vig.color = 0xFFde5a00;
		vig.blend = 11;

		black.alpha = 0;
		add2.alpha = 1;
		game.isCameraOnForcedPos = false;

		if(!ClientPrefs.data.lowQuality)
			__dsTween(pillar1, {y: pillar1.y - pillar1.height}, 7.5);
	});

	__dsModFuncOnce(576, ()->{
		cameraSpeed = 12;
		game.camGame.zoom = game.defaultCamZoom = 0.8;
	});

	__dsModFuncOnce(579, ()->{
		cameraSpeed = 1;
		game.defaultCamZoom = 0.45;

		fx.alpha = 0.6;
		__dsTween(fx, {alpha: 0}, 1.8);

		shake(0.005, 7.5);
		if(!ClientPrefs.data.lowQuality)
			__dsTween(pillar2, {y: pillar2.y - pillar2.height}, 7.5);
	});

	__dsModFuncOnce(832, ()->{
		game.camGame.zoom += 0.4;

		fx.alpha = 0.6;
		__dsTween(fx, {alpha: 0}, 1.8);

		shake(0.005, 7.5);
		if(!ClientPrefs.data.lowQuality){
			__dsTween(pillar3, {y: pillar3.y - pillar3.height}, 7.5);
			__dsTween(imp_group.members[0], {y: imp_group.members[0].y - FlxG.height * 2}, 3.5, {ease: FlxEase.backOut});
		}
	});

	if(!ClientPrefs.data.lowQuality){
		__dsModFuncOnce(864, ()->{
			__dsTween(imp_group.members[1], {y: imp_group.members[1].y - FlxG.height * 2}, 3.5, {ease: FlxEase.backOut});
		});

		__dsModFuncOnce(912, ()->{
			__dsTween(imp_group.members[2], {y: imp_group.members[2].y - FlxG.height * 2}, 3.5, {ease: FlxEase.backOut});
		});

		__dsModFuncOnce(944, ()->{
			__dsTween(imp_group.members[3], {y: imp_group.members[3].y - FlxG.height * 2}, 3.5, {ease: FlxEase.backOut});
		});

		__dsModFuncOnce(1090, ()->{
			for(imp in imp_group.members){
				__dsTween(imp, {y: imp.y - FlxG.height * 2.4}, FlxG.random.float(4.5, 5.5), {startDelay: FlxG.random.float(0, 0.5), ease: FlxEase.backIn});
				__dsTween(imp, {x: imp.x + 1600 * (imp.flipX ? -1 : 1)}, 5.5, {startDelay: 0.5, ease: FlxEase.expoIn});
			}
		});
	}

	__dsModFuncOnce(1216, ()->{
		game.isCameraOnForcedPos = true;
		zoomTwn(0.4, 8, FlxEase.quartOut, () -> {});
		__dsCancelTween(game.camFollow);
		__dsTween(game.camFollow, {x: __dsCharCamPos(game.dad).x + 620, y: __dsCharCamPos(game.dad).y}, 11, {ease: FlxEase.quartOut});
		
	});

	__dsModFuncOnce(1248, ()->{
		bgIfu.animation.play('tele', true);
		__dsWait(0.3, ()->{bgIfu.visible = false;});
	});

	if(!ClientPrefs.data.lowQuality){
		Paths.sound('crunchin/tele1');
		Paths.sound('crunchin/tele2');

		__dsModFuncOnce(1256, ()->{
			final delay = 0.125; 
			final time = 0.5;
			for(i in 0...teleporters.length)
			{
				final face = teleporters[i];
				final pulse = circles[i];
			
				__dsWait(delay * i, ()->{
					face.alpha = 0.3;
					pulse.alpha = ClientPrefs.data.flashing ? 1 : 0.3;
					face.animation.play('tele', true);

					__dsTween(pulse, {alpha: 0}, time * 0.8, {startDelay: 0.15});
					__dsTween(pulse.scale, {x: pulse.scale.x * 6, y: pulse.scale.y * 6}, time, {ease: FlxEase.quadOut});
					__dsColor(face, time * 0.3, FlxColor.WHITE, 0xFFFF43B9);

					final xMove = face.x + (Math.pow(-1, face.ID) * (120 * (face.scale.x / 2)));
					final yMove = face.y - (Math.pow(-1, face.ID) * (130 * (face.scale.x / 2)));

					__dsTween(face, {x: xMove, y: yMove}, time, {ease: FlxEase.cubeOut, onUpdate: ()->{
						pulse.centerOnObject(face);
					}});

					__dsTween(face, {alpha: ClientPrefs.data.flashing ? 1 : 0.3}, time * 0.1, {onComplete: ()->{
						__dsTween(face, {alpha: 0}, time * 0.7);
					}});

					FlxG.sound.play(Paths.sound('crunchin/tele1'), 0.7);
				});
			}
		});
	}

	__dsModFuncOnce(1262, ()->{
		__dsPlayAnim(game.gf, 'tele', true);
		game.gf.specialAnim = true;
		game.gfGroup.visible = true;
		if(!ClientPrefs.data.lowQuality) FlxG.sound.play(Paths.sound('crunchin/tele2'), 1.3);
	});

	__dsModFuncOnce(1584, ()->{
		game.isCameraOnForcedPos = false;
		game.defaultCamZoom = 0.475;
	});

	__dsNoop('ifu_human', 2);
	__dsWatchAnim(game.gf, false, (anim)->{
		switch(anim)
		{
			case 'trans':
				game.gf.canPlayAnimations = true;
				__dsChangeCharacter('ifu_human', 2);
		}
	});

	__dsModFuncOnce(1976, ()->{
		__dsPlayAnim(game.gf, 'trans', true);
		game.gf.canPlayAnimations = false;
		game.gf.specialAnim = true;

		__dsTween(game.gfGroup, {y: game.gfGroup.y - 350}, 1.5, {ease: FlxEase.quadInOut});
		__dsTween(game.gfGroup, {x: game.gfGroup.x - 130}, 0.9, {startDelay: 0.45, ease: FlxEase.quadInOut});
	});

	if(!ClientPrefs.data.lowQuality){
		__dsModFuncOnce(1987, ()->{
			__dsPlayAnim(idi_small, 'idi');
			idi_small.alpha = 1;
		});

		__dsModFuncOnce(2006, ()->{
			__dsPlayAnim(idi_medium, 'idi');
			idi_medium.alpha = 1;
		});

		__dsModFuncOnce(2032, ()->{
			for(i in [idi_big, idi_big2, idi_big3]){
				__dsPlayAnim(i, 'idi');
				i.alpha = 1;
			}
		});

		__dsModFuncOnce(2040, ()->{
			idi_chudlings.alpha = 1;
			__dsPlayAnim(idi_chudlings, 'intro');
			__dsWatchAnim(idi_chudlings, false, (anim)->{
				__dsPlayAnim(idi_chudlings, 'idle');
			});
		});

		__dsModFuncOnce(2112, ()->{
			__dsPlayAnim(idi_chudlings, 'outro');
			__dsWatchAnim(idi_chudlings, false, (anim)->{
				idi_chudlings.alpha = 0;
			});
		});
	}

	__dsModFuncOnce(2256, ()->{
		__dsPlayAnim(game.dad, 'slash', true);
		game.dad.specialAnim = true;
		game.dad.shader = null;
		game.dad.color = FlxColor.WHITE;
		game.dad.skipDance = true;

		__dsTween(game.camHUD, {alpha: 0}, 0.4);
		__dsTween(game.camHUD, {alpha: 1}, 0.4, {startDelay: 2.0});

		game.camGame.zoom = game.defaultCamZoom = 0.7;
		game.camGame.bgColor = FlxColor.RED;
		__dsSnapCam(__dsCharCamPos(game.dad).x - 180, __dsCharCamPos(game.dad).y);
		for(i in game.members) if(i != null && i.visible != null)
			i.visible = false;

		game.dadGroup.visible = true;

		__dsTween(game.dad, {alpha: 0}, 0.65, {startDelay: 1.6});
	});

	__dsModFuncOnce(2272, ()->{
		game.dadGroup.visible = false;
		game.boyfriendGroup.visible = true;
		game.boyfriendGroup.x -= 240;
		game.boyfriendGroup.y -= 50;

		ifuCore.visible = true;
		for(i in bg2)
			i.visible = true;

		game.camGame.bgColor = FlxColor.BLACK;
		game.camGame.flash(FlxColor.RED, 2);

		game.isCameraOnForcedPos = false;
		game.defaultCamZoom = 0.45;

		__dsField(1).owner = fatty;
		__dsField(2).owner = fatty;
		__dsField(2).singers = [fatty];
	});

	__dsModFuncOnce(2418, ()->{
		beatsPerZoom = 999999;
		__dsPlayAnim(fatty, 'smile', true);
		fatty.specialAnim = true;
		fatty.skipDance = true;
		fatty.canPlayAnimations = false;

		__dsPlayAnim(fingers, 'close fingers', true);
		__dsPlayAnim(palm, 'palm close', true);
	});

	__dsModFuncOnce(2434, ()->{
		black_bg.alpha = 1;
		game.camHUD.visible = false;
		beatsPerZoom = 9999999;
		game.isCameraOnForcedPos = true;
		var ifu_array = [fatty, dress, palm, fingers];
		if(ClientPrefs.data.shaders && !ClientPrefs.data.lowQuality) {
			silhouette.data.col.value = [255 / 255, 0 / 255, 0 / 255];
			silhouette.setFloat("amount", 1);
			black_bg.color = FlxColor.BLACK;
			for(i in ifu_array){			
				i.shader = silhouette;
				i.active = false;
			}
		}
		else{
			for(i in ifu_array){
				i.color = FlxColor.BLACK;
				i.active = false;
			}
		}
	
		for(i in [spotlight, add2, fucker2]){
			i.visible = false;
		}

		__dsWait(1.5, () -> {
			game.camOther.fade(FlxColor.BLACK, 2, false);
		});
	});
} catch(__dsErr:Dynamic) { __dsLogErr("onCreatePost", __dsErr); }}
function onEvent(name, v1, v2)
{try {__dsLoadingStage = false;
	switch(name)
	{
		case 'Song Events':
			switch(v1)
			{
				case "toaster": 
					if(!ClientPrefs.data.lowQuality) toaster.animation.play('toaster');
				case 'ifu':
					game.isCameraOnForcedPos = true;
					game.iconP2.changeIcon("ifu");
					game.healthBar.setColors(__dsHealthColour(game.gf));
					game.timeBar.setColors(__dsHealthColour(game.gf), FlxColor.BLACK);
					game.camFollow.setPosition(
						__dsCharCamPos(game.dad).x + 620,
						__dsCharCamPos(game.dad).y
					);
				case 'gemjak':
					game.iconP2.changeIcon("gem");
					game.healthBar.setColors(__dsHealthColour(game.dad));
					game.timeBar.setColors(__dsHealthColour(game.dad), FlxColor.BLACK);
			}
	}
} catch(__dsErr:Dynamic) { __dsLogErr("onEvent", __dsErr); }}

function zoomTwn(zoom:Float, time:Float, ease:FlxEase, complete:Void->Void = null) {
	__dsTween(game.camGame, {zoom: zoom}, time, {
		ease: ease,
		onUpdate: (t) -> {
			game.defaultCamZoom = game.camGame.zoom;
		},
		onComplete: complete
	});
}

fade = 0.1;
shakeTime = 0;
shakeAmount = 0;

function shake(amnt:Float, time:Float) {
	shakeTime = time;
	shakeAmount = amnt;
}

e = 0;
function onUpdate(elapsed)
{try {__dsLoadingStage = false;
	e += elapsed;
	if (shakeTime > 0)
		shakeTime -= elapsed;
	else if (shakeTime <= 0 && shakeAmount > 0) {
		shakeTime = 0;
		shakeAmount -= elapsed / 500;
	}
	if (shakeAmount < 0)
		shakeAmount = 0;

	game.camGame.shake(shakeAmount, 0.5);

	if(!ClientPrefs.data.lowQuality){
		if(ClientPrefs.data.shaders) lavaShader.setFloat('iTime', e);

		if((toaster.x > 2900 && toaster.velocity.x > 0) || (toaster.x < -1700 && toaster.velocity.x < 0)){
			toaster.velocity.x *= -1;
		}
	}
	
	__dsField(2).autoPlayed = true;
	__dsField(2).playerControls = false;
} catch(__dsErr:Dynamic) { __dsLogErr("onUpdate", __dsErr); }}

function onSectionHit()
{try {__dsLoadingStage = false;
	if(curSection % 2 == 0)
	{
		                                                 
		for(i in 0...4)
			__dsTweenNum(__dsModGetValue('xmod$i', 1), FlxG.random.float(0.6, 2.7), 2, {ease: FlxEase.quadInOut, onUpdate: (t)->{__dsModSetValue('xmod$i', t.value, 1);}});
	}
} catch(__dsErr:Dynamic) { __dsLogErr("onSectionHit", __dsErr); }}

function onBeatHit()
{try {__dsLoadingStage = false;
	fatty.onBeatHit(curBeat);
} catch(__dsErr:Dynamic) { __dsLogErr("onBeatHit", __dsErr); }}
