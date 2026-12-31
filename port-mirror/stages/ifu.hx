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
{try {
	var sky1 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/clouds'));
	sky1.scrollFactor.set(0.2,0.2);
	sky1.screenCenter();
	sky1.alpha = 0.925;

	var sky2 = new FlxSprite().makeGraphic(sky1.width, sky1.height, 0xFF310000);
	sky2.scrollFactor.set(0.2,0.2);
	sky2.screenCenter();

	__dsAddBehind(sky2);

	ifuCore = new FlxSprite(0,-480);
	ifuCore.frames = (Paths.getSparrowAtlas('backgrounds/crunchin/legacy/ifunnycore'));
	ifuCore.animation.addByPrefix("idle", "idle", 24, true);
	ifuCore.animation.play('idle');
	ifuCore.scrollFactor.set(0.1,0.1);
	__dsAddBehind(ifuCore);

	__dsAddBehind(sky1);

	bgIfu = new FlxSprite();
	bgIfu.frames = (Paths.getSparrowAtlas('backgrounds/crunchin/legacy/Background_Ifu'));
	bgIfu.animation.addByPrefix('idle', 'Background Face', 24, true);
	bgIfu.animation.addByPrefix('tele', 'Tele', 24, false);
	bgIfu.animation.play('idle');
	__dsSetScale(bgIfu, 0.66,0.66);
	bgIfu.scrollFactor.set(0.11,0.11);
	bgIfu.centerOnObject(ifuCore);
	bgIfu.y += 110;
	__dsAddBehind(bgIfu);

	var add1 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/add'));
	add1.scrollFactor.set(0.2,0.2);
	add1.screenCenter();
	add1.blend = 0;
	__dsAddBehind(add1);

	if(!ClientPrefs.data.lowQuality){
		pillar1 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/pillar1'));
		pillar1.scrollFactor.set(0.225, 0.225);
		pillar1.screenCenter();
		__dsAddBehind(pillar1);
	}

	var mountains = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/mountains'));
	mountains.scrollFactor.set(0.32,0.32);
	mountains.screenCenter();
	__dsAddBehind(mountains);

	if(!ClientPrefs.data.lowQuality){
		pillar2 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/pillar2'));
		pillar2.scrollFactor.set(0.35, 0.35);
		pillar2.screenCenter();
		__dsAddBehind(pillar2);

		idi_small = __dsNewBopper();
		__dsLoadAtlas(idi_small, 'backgrounds/crunchin/legacy/idi');
		idi_small.setPosition(1100, 0);
		__dsAddAnimPrefix(idi_small, "idi", 'idismallfull', 16, false);
		__dsPlayAnim(idi_small, 'idi');
		idi_small.alpha = 0;
		__dsSetScale(idi_small, 1.6, 1.6);
		idi_small.scrollFactor.set(0.4,0.4);
		__dsAddBehind(idi_small);	
	}
	
	black = new FlxSprite().makeGraphic(FlxG.width * 3, FlxG.height * 3, FlxColor.BLACK);
	black.scrollFactor.set();
	black.screenCenter();
	black.alpha = 0;
	__dsAddBehind(black);

	lava = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/lava'));
	lava.scrollFactor.set(0.45,0.5);
	lava.screenCenter();
	lava.y += lava.height + 20; 
	if(ClientPrefs.data.shaders && !ClientPrefs.data.lowQuality) lava.shader = lavaShader;
	__dsAddBehind(lava);

	var cave = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/cave'));
	cave.scrollFactor.set(0.5,0.5);
	cave.screenCenter();
	__dsAddBehind(cave);

	if(!ClientPrefs.data.lowQuality){
		toaster = new FlxSprite();
		toaster.frames = (Paths.getSparrowAtlas('backgrounds/crunchin/legacy/legacy_animated_assets'));
		toaster.setPosition(-600, 680);
		toaster.angle = -120;
		toaster.animation.addByPrefix("toaster", 'Toast Pop Out', 24, false);
		toaster.scale.set(0.7, 0.7);
		toaster.scrollFactor.set(0.54,0.54);
		__dsAddBehind(toaster);

		pillar3 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/pillar3'));
		pillar3.scrollFactor.set(0.55, 0.55);
		pillar3.screenCenter();
		pillar3.scale.set(1.2, 1);
		__dsAddBehind(pillar3);

		imp_group = __dsNewTypedGroup();
		__dsAddBehind(imp_group);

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

			__dsAddBehind(face);
			__dsAddBehind(circle);

			circle.alpha = face.alpha = 0;
			__dsSetZ(circle, i >= 4 ? 9999 : 0); __dsSetZ(face, i >= 4 ? 9999 : 0);
		}

		idi_medium = __dsNewBopper();
		__dsLoadAtlas(idi_medium, 'backgrounds/crunchin/legacy/idi');
		idi_medium.setPosition(-1200, -450);
		__dsAddAnimPrefix(idi_medium, "idi", 'idimeidumfull', 24, false);
		__dsPlayAnim(idi_medium, 'idi');
		__dsSetScale(idi_medium, 1.4, 1.4);
		idi_medium.scrollFactor.set(0.58,0.58);
		idi_medium.alpha = 0;

		idi_big = __dsNewBopper();
		__dsLoadAtlas(idi_big, 'backgrounds/crunchin/legacy/idi');
		idi_big.setPosition(500, -700);
		idi_big.ID = 1;

		idi_big2 = __dsNewBopper();
		__dsLoadAtlas(idi_big2, 'backgrounds/crunchin/legacy/idi');
		idi_big2.setPosition(-300, -100);
		idi_big2.ID = 2;

		idi_big3 = __dsNewBopper();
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
			i.camera = game.camHUD;
			__dsAddBehind(i);
		}
	}

	var cobson = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/cobson'));
	cobson.scrollFactor.set(0.5125,0.5125);
	cobson.screenCenter();
	cobson.y -= 500;
	__dsAddBehind(cobson);

	if(!ClientPrefs.data.lowQuality)	__dsAddBehind(idi_medium);

	platform = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/platform'));
	__dsSetScale(platform, 1.2,1.2);
	__dsSetZ(platform, 1);
	__dsAddBehind(platform);
	__dsSetZ(game.boyfriendGroup, 2);

	add2 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/add2'));
	add2.scrollFactor.set(0.2,0.2);
	add2.screenCenter();
	add2.blend = 0;
	__dsSetZ(add2, 999);
	__dsAddBehind(add2);

	fucker1 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/end/bg'));
	fucker1.scrollFactor.set(0.3,0.3);
	fucker1.screenCenter();
	fucker1.x -= 60;
	__dsAddBehind(fucker1);

	black_bg = new FlxSprite(-FlxG.width * 1.5, -FlxG.height * 1.5).makeGraphic(FlxG.width * 6, FlxG.height * 4, FlxColor.RED);
	black_bg.alpha = 0;
	__dsAddBehind(black_bg);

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

	__dsAddBehind(dress);
	__dsAddBehind(fatty);
	__dsAddBehind(palm);
	__dsAddBehind(spotlight);
	__dsAddBehind(fingers);

	fatty.x += 415;
	fatty.y += 190;

	fucker2 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/end/overlay'));
	__dsSetZ(fucker2, 999);
	fucker2.screenCenter();
	fucker2.scrollFactor.set(0,1);
	__dsAddBehind(fucker2);

	for(i in [black_bg, fatty, dress, palm, spotlight, fingers, fucker1, fucker2])
	{
		i.visible = false;
		bg2.push(i);
	}
	vig = new FlxSprite().loadGraphic(Paths.image("vignette"));
	vig.color = FlxColor.BLACK;
	vig.camera = game.camOther;
	__dsAddBehind(vig);

	fx = new FlxSprite().makeGraphic(1280*3,720*3,0xFFf7b783);
	fx.screenCenter();
	fx.scrollFactor.set();
	fx.blend = 0;
	__dsSetZ(fx, 999);
	fx.alpha = 0;
	__dsAddBehind(fx);

	if(!ClientPrefs.data.lowQuality){
		for(i in [pillar1, pillar2, pillar3]) i.y += i.height;
	
		idi_chudlings = new Character(-100, -170, 'idi_chudlings');
		idi_chudlings.camera = game.camOther;
		idi_chudlings.alpha = 0;
		__dsAddBehind(idi_chudlings);
	
	}

	__dsNoop();
} catch(__dsErr:Dynamic) { trace("__ds onCreate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreate", __dsErr); }}



function onCreatePost()
{try {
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
			cutscene.camera = game.camHUD;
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
		__dsAddBehind(cutscene);

		                    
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
				changeCharacter('ifu_human', 2);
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
} catch(__dsErr:Dynamic) { trace("__ds onCreatePost error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreatePost", __dsErr); }}
function onEvent(name, v1, v2)
{try {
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
} catch(__dsErr:Dynamic) { trace("__ds onEvent error @" + __dsMark + ": " + __dsErr); __dsLogErr("onEvent", __dsErr); }}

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
{try {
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
} catch(__dsErr:Dynamic) { trace("__ds onUpdate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onUpdate", __dsErr); }}

function onSectionHit()
{try {
	if(curSection % 2 == 0)
	{
		                                                 
		for(i in 0...4)
			FlxTween.num(__dsModGetValue('xmod$i', 1), FlxG.random.float(0.6, 2.7), 2, {ease: FlxEase.quadInOut, onUpdate: (t)->{__dsModSetValue('xmod$i', t.value, 1);}});
	}
} catch(__dsErr:Dynamic) { trace("__ds onSectionHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("onSectionHit", __dsErr); }}

function onBeatHit()
{try {
	fatty.onBeatHit(curBeat);
} catch(__dsErr:Dynamic) { trace("__ds onBeatHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("onBeatHit", __dsErr); }}
