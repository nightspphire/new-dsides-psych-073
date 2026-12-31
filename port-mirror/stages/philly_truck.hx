// Converted from NightmareVision HScript for Psych Engine 0.7.3
import flixel.addons.display.FlxTiledSprite;
import flixel.addons.display.FlxBackdrop;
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

var megaphone = null;
var building_back = null;
var building_middle = null;
var building_front = null;
var buildings_y = null;
var AnimateSprite = null;
var rainIntensity = null;
var rainShader = null;
var rainTime = null;
var rain2 = null;
var pico_intro_anim = null;
var can = null;
var cutsceneSounds = null;
var cutscene = null;
var cutsceneSong = null;
var eventTimer = null;
var weirdTween = null;
var weirdTween2 = null;
var skipTxt = null;
var nene_readytokill = null;
var inTunnel = null;
var rt2 = null;
var ad = null;
var previous_combo = null;
var middle_cam = null;
var confirmed = null;
var sign = null;
var light_back = null;
var street = null;
var light_front = null;
var tunnelbg = null;
var truck = null;
var truckdark = null;
var blend_bg = null;
var darnell_cutscene = null;
var pico_cutscene = null;
var black_screen = null;
var songStartCallback = null;
var transition = null;
var transition2 = null;
var cameraSpeed = null;
var songtxt = null;
var nene_death = null;
var death_retry = null;











buildings_y = -40;

rainIntensity = 0;

rainTime = 0;
rain2 = __dsNewShader('rain2');

can = true;
cutsceneSounds = [];

function onStartCountdown() {try {
	if (ClientPrefs.data.lowQuality)
		return;

	if (can) {
		can = false;
		playCutscene();
		return Function_Stop;
	}
} catch(__dsErr:Dynamic) { trace("__ds onStartCountdown error @" + __dsMark + ": " + __dsErr); __dsLogErr("onStartCountdown", __dsErr); }}

function makeStageSprite(x, y, name, dir) {
	var sprite = new FlxSprite(x, y);
	__dsSetFrames(sprite, Paths.getSparrowAtlas('backgrounds/weekend1/' + dir));
	sprite.animation.addByPrefix(name, name, 24, false);
	sprite.animation.play(name);

	return sprite;
}

function onCreate() {try {
	var sky = makeStageSprite(-620, -420, 'sky', 'weekend1');
	sky.scale.set(1.4, 1.4);
	sky.scrollFactor.set(0, 0);
	__dsAddBehind(sky);

	building_back = __dsSetFrames(__dsNewBackdrop(null, 1, 0), Paths.getSparrowAtlas('backgrounds/weekend1/weekend1'));
	building_back.animation.addByPrefix('buildin_last', 'buildin_last', 24, true);
	building_back.animation.play('buildin_last');
	building_back.y += buildings_y - 180;
	building_back.scrollFactor.set(0.3, 0.3);
	building_back.scale.set(1.4, 1.4);
	__dsAddBehind(building_back);

	building_middle = __dsSetFrames(__dsNewBackdrop(null, 1, 0), Paths.getSparrowAtlas('backgrounds/weekend1/weekend1'));
	building_middle.animation.addByPrefix('buildin_second', 'buildin_second', 24, true);
	building_middle.animation.play('buildin_second');
	building_middle.y += buildings_y - 120;
	building_middle.scrollFactor.set(0.4, 0.4);
	building_middle.scale.set(1.4, 1.4);
	__dsAddBehind(building_middle);

	building_front = __dsSetFrames(__dsNewBackdrop(null, 1, 0), Paths.getSparrowAtlas('backgrounds/weekend1/weekend1'));
	building_front.animation.addByPrefix('buildinn_first', 'buildinn_first', 24, true);
	building_front.animation.play('buildinn_first');
	building_front.y += buildings_y - 50;
	building_front.scrollFactor.set(0.6, 0.6);
	building_front.scale.set(1.4, 1.4);
	__dsAddBehind(building_front);

	sign = makeStageSprite(700, -170, 'sign1', 'signs');
	sign.scale.set(1.4, 1.4);
	sign.scrollFactor.set(0.7, 0.7);
	__dsAddBehind(sign);

	for (i in 1...7) {
		sign.animation.addByPrefix('sign' + i, 'sign' + i, 24, false);
		sign.animation.addByPrefix('ad' + i, 'ad' + i, 24, false);
	}

	reload_sign();

	light_back = __dsSetFrames(__dsNewBackdrop(null, 1, 4000), Paths.getSparrowAtlas('backgrounds/weekend1/weekend1'));
	light_back.animation.addByPrefix('light_back', 'light_back', 24, true);
	light_back.animation.play('light_back');
	light_back.y = 10;
	light_back.scrollFactor.set(0.93, 0.93);
	light_back.scale.set(1.4, 1.4);
	__dsAddBehind(light_back);

	street = __dsSetFrames(__dsNewBackdrop(null, 1, 0), Paths.getSparrowAtlas('backgrounds/weekend1/weekend1'));
	street.animation.addByPrefix('street', 'street', 24, true);
	street.animation.play('street');
	street.y = 600;
	street.scrollFactor.set(0.95, 0.95);
	__dsAddBehind(street);

	light_front = __dsSetFrames(__dsNewBackdrop(null, 1, 2000), Paths.getSparrowAtlas('backgrounds/weekend1/weekend1'));
	light_front.animation.addByPrefix('light_front', 'light_front', 24, true);
	light_front.animation.play('light_front');
	light_front.y = 170;
	light_front.scrollFactor.set(1.2, 1.2);
	light_front.scale.set(1.4, 1.4);
	__dsSetZ(light_front, 20);
	__dsAddBehind(light_front);

	if (!ClientPrefs.data.lowQuality) {
		tunnelbg = __dsNewBackdrop(Paths.image('backgrounds/weekend1/tunnelbg'), 1, 0);
		tunnelbg.scrollFactor.set(0.95, 0.95);
		tunnelbg.y -= 130;
		tunnelbg.visible = false;
		__dsAddBehind(tunnelbg);
	}

	truck = makeStageSprite(-600, 270, 'truck', 'weekend1');
	truck.scale.set(1.4, 1.4);
	__dsAddBehind(truck);

	if (!ClientPrefs.data.lowQuality) {
		truckdark = makeStageSprite(-600, 270, 'darktruck', 'weekend1');
		truckdark.scale.set(1.4, 1.4);
		truckdark.alpha = 0.00001;
		__dsAddBehind(truckdark);

		megaphone = makeStageSprite(1875, 275, 'megaphoneanim', 'weekend1');
		megaphone.scale.set(1.4, 1.4);
		__dsAddBehind(megaphone);

		blend_bg = makeStageSprite(100, 300, 'darnell_gradient', 'weekend1');
		blend_bg.scrollFactor.set(0.15, 0.15);
		blend_bg.antialiasing = ClientPrefs.data.antialiasing;
		blend_bg.blend = 0;
		blend_bg.scale.set(2.5, 2.5);
		blend_bg.updateHitbox();
		blend_bg.screenCenter();
		__dsSetZ(blend_bg, 21);
		blend_bg.alpha = 0.15;
		__dsAddBehind(blend_bg);

		darnell_cutscene = new Character(0, 0, 'darnell-cutscene');
		                                             
		game.dadGroup.add(darnell_cutscene);

		pico_cutscene = new Character(0, 0, 'pico-playable-cutscene', true);
		                                          
		game.boyfriendGroup.add(pico_cutscene);

		darnell_cutscene.alpha = 0;
		pico_cutscene.alpha = 0;
	}

	black_screen = new FlxSprite().makeGraphic(1280, 720, FlxColor.BLACK);
	black_screen.camera = game.camOther;

	songStartCallback = game.startCountdown;
} catch(__dsErr:Dynamic) { trace("__ds onCreate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreate", __dsErr); }}

function onCreatePost() {try {
	if (ClientPrefs.data.lowQuality)
		return;

	__dsNoop('pico-playable-tunnel', 0);
	__dsNoop('darnell-tunnel', 1);

	rainIntensity = 0.1;

	if (ClientPrefs.data.shaders) {
		rainShader = __dsNewShader('rain');
		rainShader.setFloatArray('uScreenResolution', [FlxG.width, FlxG.height]);
		rainShader.setFloat('uTime', 0);
		rainShader.setFloat('uScale', FlxG.height / 300);
		rainShader.setFloat('uIntensity', rainIntensity);
	}

	                                                                 
	                             
	                              
	                              
	                                

	if (ClientPrefs.data.shaders)
		game.camGame.filters = [new ShaderFilter(rainShader)                              ];

	transition = makeStageSprite(0, -70, 'transition1', 'weekend1');
	transition.cameras = [game.camHUD];
	transition.scale.set(0.5, 0.5);
	transition.updateHitbox();
	transition.x += transition.width;
	__dsAddBehind(transition);

	transition2 = makeStageSprite(0, -70, 'transition2', 'weekend1');
	transition2.cameras = [game.camHUD];
	transition2.scale.set(0.5, 0.5);
	transition2.updateHitbox();
	transition2.x += transition2.width;
	__dsAddBehind(transition2);
} catch(__dsErr:Dynamic) { trace("__ds onCreatePost error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreatePost", __dsErr); }}

cutscene = false;






function playCutscene() {
	if (ClientPrefs.data.lowQuality)
		return;

	if (__dsHasCompleted('darnell')) {
		skipTxt = __dsNewText(20);
		__dsSetFormat(skipTxt, Paths.font('Pixim.otf'), 32, FlxColor.WHITE, __dsEnumVal("flixel.text.FlxTextAlign", "CENTER", 0), __dsEnumVal("flixel.text.FlxTextBorderStyle", "OUTLINE", 0), FlxColor.BLACK);
		skipTxt.camera = game.camOther;
		skipTxt.text = 'Press space to skip!';
		skipTxt.borderSize = 3;
		skipTxt.alpha = 0;
		skipTxt.y = FlxG.height;
		__dsAddBehind(skipTxt);
		__dsTween(skipTxt, {alpha: 1, y: FlxG.height - skipTxt.height - 10}, 2, {ease: FlxEase.quadOut});
	}

	cutscene = true;
	game.dad.alpha = 0;
	game.boyfriend.alpha = 0;
	darnell_cutscene.alpha = 1;
	pico_cutscene.alpha = 1;

	game.camGame.flash(FlxColor.BLACK, 4);
	game.camFollow.setPosition(1350, 660);
	FlxG.camera.snapToTarget();

	game.defaultCamZoom = 1.5;
	FlxG.camera.zoom = game.defaultCamZoom;

	game.isCameraOnForcedPos = true;

	game.camHUD.alpha = 0;
	black_screen.alpha = 1;

	cameraSpeed = 5;
	cutsceneSong = __dsNewSound();
	cutsceneSong.loadEmbedded(Paths.music("talkin_smack"), false, true);
	cutsceneSong.volume = 0.1;
	cutsceneSong.pause();
	FlxG.sound.list.add(cutsceneSong);

	doNeneShit();

	var sound1 = __dsNewSound().loadEmbedded(Paths.sound("dPICO_Cig"));
	sound1.pause();
	cutsceneSounds.push(sound1);

	var sound2 = __dsNewSound().loadEmbedded(Paths.sound("dPICO_FireShoot"));
	sound2.pause();
	cutsceneSounds.push(sound2);

	__dsWait(0.3, () -> {
		__dsVideoPlay(cutsceneSong);
		cutsceneSong.fadeIn(1, 0, 0.5);
	});
	eventTimer = new FlxTimer().start(0.9, () -> {
		__dsTween(black_screen, {alpha: 0}, 3);

		__dsTween(FlxG.camera, {zoom: 0.6}, 7, {ease: FlxEase.quadOut});
		__dsTween(game.camFollow, {x: 880}, 5.3, {ease: FlxEase.quadInOut});
		__dsTween(game.camFollow, {y: 500}, 5.3, {ease: FlxEase.quadInOut});

		eventTimer = __dsWait(2.7, () -> {
			__dsPlayAnim(pico_cutscene, 'Intro');
			__dsWait(2.75, () -> {
				__dsVideoPlay(sound1);
			});

			__dsWait(5.5, () -> {
				__dsVideoPlay(sound2);
			});

			__dsWait(5.7, () -> {
				__dsPlayAnim(darnell_cutscene, 'intro');
			});

			__dsWait(6.54, () -> {
				if (cutscene) {
					weirdTween = __dsTween(FlxG.camera, {zoom: 0.77}, 0.3, {ease: FlxEase.elasticIn});
					weirdTween2 = __dsTween(game.camFollow, {y: game.camFollow.y + 20}, 0.23, {ease: FlxEase.elasticIn});
				}
			});

			__dsWait(8, () -> {
				FlxG.sound.play(Paths.sound('nene_laugh'), 0.6);
				__dsPlayAnim(game.gf, 'scene1', true);
				game.gf.specialAnim = true;
			});

			eventTimer = __dsWait(10.5, () -> {
				endCutscene(false);
				eventTimer = null;
			});
		});
	});

	songtxt = __dsPluginCall('Utils', 'menuIntroCard', ["Talkin' Smack", 'squishyzumorizu', [26, 7]]);
	__dsAddBehind(songtxt);
}

function doNeneShit() {
	if (cutscene && !game.gf.specialAnim) {
		__dsDance(game.gf);
		__dsWait(0.645, doNeneShit);
	}
}

function endCutscene(skip) {
	if (ClientPrefs.data.lowQuality)
		return;

	cutscene = false;
	__dsCancelTween(FlxG.camera);
	__dsCancelTween(game.camFollow);
	eventTimer.cancel();
	if (weirdTween2 != null) {
		weirdTween.cancel();
		weirdTween2.cancel();
	}

	if (cutsceneSounds.length > 0) {
		for (i in cutsceneSounds) {
			if (i != null) {
				i.volume = 0;
				i.stop();
			}
		}
	}

	if (skipTxt != null) {
		__dsCancelTween(skipTxt);
		__dsTween(skipTxt, {y: FlxG.height}, 1, {ease: FlxEase.circIn});
	}

	cameraSpeed = 1;
	game.dad.alpha = 1;
	game.boyfriend.alpha = 1;
	darnell_cutscene.alpha = 0;
	pico_cutscene.alpha = 0;
	game.isCameraOnForcedPos = false;

	__dsTween(FlxG.camera, {zoom: __dsStageData().defaultZoom}, skip ? 0.1 : 0.9, {ease: FlxEase.quartInOut});
	game.defaultCamZoom = __dsStageData().defaultZoom;

	__dsTween(game.camHUD, {alpha: 1}, 0.6);

	if (songtxt != null) {
		__dsCancelTween(songtxt);
		__dsTween(songtxt, {y: (FlxG.height)}, 0.5, {ease: FlxEase.quintIn});
	}

	cutsceneSong.fadeOut(1.4, 0);
	__dsWait(1.4, () -> {
		cutsceneSong.stop();
	});
	game.startCountdown();
}

nene_readytokill = false;
inTunnel = false;
rt2 = 0;

function onUpdate(elapsed) {try {
	building_back.x = FlxMath.lerp(building_back.x, building_back.x - 21, FlxMath.bound(elapsed * 9, 0, 1));
	building_middle.x = FlxMath.lerp(building_middle.x, building_middle.x - 27, FlxMath.bound(elapsed * 9, 0, 1));
	building_front.x = FlxMath.lerp(building_front.x, building_front.x - 50, FlxMath.bound(elapsed * 9, 0, 1));
	light_back.x = FlxMath.lerp(light_back.x, light_back.x - 270, FlxMath.bound(elapsed * 9, 0, 1));
	street.x = FlxMath.lerp(street.x, street.x - 270, FlxMath.bound(elapsed * 9, 0, 1));
	light_front.x = FlxMath.lerp(light_front.x, light_front.x - 270, FlxMath.bound(elapsed * 9, 0, 1));

	sign.x = FlxMath.lerp(sign.x, sign.x - 140, FlxMath.bound(elapsed * 9, 0, 1));

	if (sign.x < -1280 && inTunnel != true)
		reload_sign();

	if (ClientPrefs.data.lowQuality)
		return;

	if (eventTimer != null && !cutscene)
		eventTimer.cancel();

	tunnelbg.x = FlxMath.lerp(tunnelbg.x, tunnelbg.x - 270, FlxMath.bound(elapsed * 9, 0, 1));

	rainTime += elapsed;
	rainTime++;

	if (ClientPrefs.data.shaders) {
		rainShader.setFloatArray('uCameraBounds', [
			game.camGame.scroll.x + game.camGame.viewMarginX,
			game.camGame.scroll.y + game.camGame.viewMarginY,
			game.camGame.scroll.x + game.camGame.viewMarginX + game.camGame.width,
			game.camGame.scroll.y + game.camGame.viewMarginY + game.camGame.height
		]);
		rainShader.setFloat('uTime', rainTime);
		rainShader.setFloat('uIntensity', rainIntensity);
	}

	if (cutscene && skipTxt != null) {
		if (FlxG.keys.justPressed.SPACE) {
			endCutscene(true);
		}
	}
} catch(__dsErr:Dynamic) { trace("__ds onUpdate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onUpdate", __dsErr); }}

function onUpdatePost(elapsed) {try {
	if (0.4 >= game.health && !nene_readytokill) {
		game.gf.stunned = true;
		nene_readytokill = true;
		__dsPlayAnim(game.gf, 'knife1', true);
		__dsWait(0.36, () -> {
			__dsPlayAnim(game.gf, 'knife2', true);
		});
	} else if (game.health > 0.4 && nene_readytokill) {
		game.gf.stunned = false;
		nene_readytokill = false;
		__dsPlayAnimForDuration(game.gf, 'knife3', 0.5, true);
	}
} catch(__dsErr:Dynamic) { trace("__ds onUpdatePost error @" + __dsMark + ": " + __dsErr); __dsLogErr("onUpdatePost", __dsErr); }}

ad = false;

function reload_sign() {
	sign.x = 2000;
	ad = FlxG.random.bool(50);
	sign.y = ad ? -170 : 200;
	sign.animation.play((ad ? 'ad' : 'sign') + FlxG.random.int(1, 6), true);
}



function goodNoteHit(note) {try {
	previous_combo = combo;

	if (combo < 50)
		return Function_Continue;

	if (combo % 50 == 0 && !note.isSustainNote && !nene_readytokill)
		__dsPlayAnimForDuration(game.gf, combo >= 100 ? 'cheer2' : 'cheer1', 0.7, true);
} catch(__dsErr:Dynamic) { trace("__ds goodNoteHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("goodNoteHit", __dsErr); }}

function noteMiss(note) {try {
	if (previous_combo > 10 && !nene_readytokill) {
		__dsPlayAnimForDuration(game.gf, 'sad', 1.1, true);
	}
	previous_combo = combo;
} catch(__dsErr:Dynamic) { trace("__ds noteMiss error @" + __dsMark + ": " + __dsErr); __dsLogErr("noteMiss", __dsErr); }}

middle_cam = false;

function onEvent(eventName, value1, value2) {try {
	switch (eventName) {
		case 'Song Events':
			if (ClientPrefs.data.lowQuality)
				return;

			switch (value1) {
				case 'Honk Horn':
					megaphone.animation.play('megaphoneanim', true);

				case 'Tunnel':
					var trans_speed:Float = 0.3;
					switch (value2.toLowerCase()) {
						case 'on':
							inTunnel = true;
							transition.x = transition.width;
							__dsTween(transition, {x: 0}, trans_speed, {
								onComplete: function(thegrandestgoon:FlxTween) {
									game.camGame.filters = [];
									tunnelbg.visible = true;
									light_front.visible = false;
									blend_bg.visible = false;

									truck.alpha = 0.00001;
									truckdark.alpha = 1;
									megaphone.color = 0xFF2a2471;

									changeCharacter('pico-playable-tunnel', 0);
									changeCharacter('darnell-tunnel', 1);
									game.gf.color = 0xFF475365;

									__dsTween(transition, {x: transition.width * -1}, trans_speed);
								}
							});

						case 'off':
							transition2.x = transition2.width;
							__dsTween(transition2, {x: 0}, trans_speed, {
								onComplete: () -> {
									if (ClientPrefs.data.shaders)
										game.camGame.filters = [new ShaderFilter(rainShader)                              ];

									tunnelbg.visible = false;
									light_front.visible = true;
									blend_bg.visible = true;

									truck.alpha = 1;
									truckdark.alpha = 0.00001;
									megaphone.color = 0xFFFFFFFF;

									changeCharacter('pico-playable', 0);
									changeCharacter('darnell', 1);
									game.gf.color = FlxColor.WHITE;

									inTunnel = false;

									__dsTween(transition2, {x: transition2.width * -1}, trans_speed);
								}
							});
					}
			}
	}
} catch(__dsErr:Dynamic) { trace("__ds onEvent error @" + __dsMark + ": " + __dsErr); __dsLogErr("onEvent", __dsErr); }}

confirmed = false;

function onGameOverStart() {try {
	if(cutsceneSong != null)
	{
		__dsCancelTween(cutsceneSong);
		cutsceneSong.volume = 0;
	}
	
	game.camGame.filters = [];

	nene_death = new FlxSprite();
	nene_death.frames = Paths.getSparrowAtlas('characters/PicoSchool/Nene/NeneKnifeToss');
	nene_death.animation.addByPrefix('idle', 'NeneGameOverDeath', 24, false);
	nene_death.animation.play('idle');
	nene_death.scrollFactor.set(1, 1);
	nene_death.setPosition(game.gf.x + 100, game.gf.y - 40);
	GameOverSubstate.instance.add(nene_death);

	nene_death.animation.finishCallback = function(hairfall:String) {
		nene_death.visible = false;
	}

	death_retry = new FlxSprite();
	death_retry.frames = Paths.getSparrowAtlas('characters/PicoSchool/Pico/playable/death');
	death_retry.animation.addByPrefix('red', 'FUCK loop red', 24, true);
	death_retry.animation.addByPrefix('retry', 'FUCK loop retry', 24, false);
	death_retry.animation.play('red');
	death_retry.scrollFactor.set(1, 1);
	death_retry.alpha = 0.0001;

	__dsWait(1.4, () -> {
		if (confirmed)
			return;
		death_retry.alpha = 1;
		death_retry.setPosition(GameOverSubstate.instance.boyfriend.x + 530, GameOverSubstate.instance.boyfriend.y + 50);
		GameOverSubstate.instance.add(death_retry);
	});
} catch(__dsErr:Dynamic) { trace("__ds onGameOverStart error @" + __dsMark + ": " + __dsErr); __dsLogErr("onGameOverStart", __dsErr); }}


function onGameOverConfirm() {try {
	confirmed = true;
	death_retry.setPosition(GameOverSubstate.instance.boyfriend.x + 160, GameOverSubstate.instance.boyfriend.y - 190);
	death_retry.animation.play('retry');
	death_retry.alpha = 1;

	FlxG.camera.fade(2, FlxColor.BLACK, FlxG.resetState);
} catch(__dsErr:Dynamic) { trace("__ds onGameOverConfirm error @" + __dsMark + ": " + __dsErr); __dsLogErr("onGameOverConfirm", __dsErr); }}

