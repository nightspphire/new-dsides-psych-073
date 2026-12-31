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

var doIntro = null;
var matt = null;
var tom = null;
var santa = null;
var boppers = null;
var suffixes = null;
var intro = null;
var cage = null;
var screens = null;
var gunshot = null;
var rocks = null;
var black = null;




doIntro = true;



boppers = [];
suffixes = __dsNewStringMap();
suffixes.set('tom', '-eyes');
suffixes.set('matt', '');
suffixes.set('edd', '');



screens = [];
function makeScreen(anim:String)
{
	var screen = __dsNewBopper();
	__dsLoadAtlas(screen, 'backgrounds/zanta/screens');
	__dsAddAnimPrefix(screen, 'idle', anim, 30, true);
	__dsPlayAnim(screen, 'idle', true);
	__dsSetScale(screen, 1.125,1.125);
	screens.push(screen);

	return screen;
}

function onCreate() {try {
	game.camGame.bgColor = 0xFF5F5F5F;

	var bg = __dsNewBopper(-620, 60);
	__dsLoadAtlas(bg, 'backgrounds/zanta/bg');
	__dsAddAnimPrefix(bg, 'idle', 'zantabg', 30, true);
	__dsPlayAnim(bg, 'idle');
	__dsAddBehind(bg);

	if(!ClientPrefs.data.lowQuality)
	{
		var whatever = ['arcade', 'baconCola', 'neighbors-loop', 'asdfland', 'cinema-event', 'eddHouse', 'diner', 'eddDance', 'airport'];
		var row = 0;
		for(i in 0...9)
		{
			row++;
			if(row > 2)
				row = 0;

			var screen = makeScreen(whatever[i]);
			screen.setPosition(-265 + (120 * row), 110 + (Math.floor(i / 3) * 82.5));
			__dsAddBehind(screen);
		}

		final cinema = screens[4];
		__dsAddAnimPrefix(cinema, "idle", "cinema-loop", 30, true);
		__dsAddAnimPrefix(cinema, 'event', 'cinema-event', 30, true);
		__dsPlayAnim(cinema, 'idle');

	}

	santa = new Character(640, 270, 'santa');
	__dsAddBehind(santa);

	cage = __dsNewBopper(690, 170);
	__dsLoadAtlas(cage, 'backgrounds/zanta/cageFront');
	__dsAddAnimPrefix(cage, 'idle', 'cageFront-Static', 30, true);
	__dsAddAnimPrefix(cage, 'fall', 'cageFront-Fall', 30, false);
	__dsPlayAnim(cage, 'idle');
	__dsAddBehind(cage);

	tom = new Character(-40, 310, "tom", true);
	__dsSetZ(tom, 998);
	__dsAddBehind(tom);

	matt = new Character(-180, 270, "matt", true);
	__dsSetZ(matt, 999);
	__dsAddBehind(matt);

	gunshot = new FlxSprite().loadGraphic(Paths.image('backgrounds/zanta/laser'));
	__dsSetZ(gunshot, 1000);
	gunshot.visible = false;
	__dsAddBehind(gunshot);

	rocks = new FlxSprite(-650).loadGraphic(Paths.image('backgrounds/zanta/rocks'));
	__dsSetZ(rocks, 9999);
	rocks.scrollFactor.set(1.3, 1);
	__dsAddBehind(rocks);

	black = new FlxSprite().makeGraphic(1280, 720, FlxColor.BLACK);
	black.screenCenter();
	black.alpha = 0;
	black.camera = game.camOther;
	__dsAddBehind(black);

	intro = __dsNewBopper();
	__dsLoadAtlas(intro, 'backgrounds/zanta/intro_holdIt');
	__dsAddAnimPrefix(intro, 'anim', 'anim', 30, false);
	__dsPlayAnim(intro, 'anim', true);
	intro.camera = game.camOther;
	__dsSetScale(intro, 1.5, 1.5);
	intro.screenCenter();
	intro.visible = false;
	__dsAddBehind(intro);
} catch(__dsErr:Dynamic) { trace("__ds onCreate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreate", __dsErr); }}

function onCreatePost() {try {
	if (doIntro) {
		game.camGame.visible = false;
		game.camHUD.alpha = 0;

		__dsWatchFrame(game.dad, (anim, frame) -> {
			switch (anim) {
				case 'intro-glance':
					switch (frame) {
						case 1:
							__dsPlayAnim(santa, 'intro', true);
							setIS(santa, '-intro', true);

						case 15:
							__dsPlayAnim(intro, 'anim', true);
						case 21:
							intro.visible = true;
							black.alpha = 1;
					}
				case 'intro-hearts':
					switch (frame) {
						case 0:
							__dsSnapCam(__dsCharCamPos(game.dad).x + 220, __dsCharCamPos(game.dad).y + 60, true);

							intro.visible = false;
							black.visible = false;
						case 50:
							__dsTween(game.camGame, {zoom: 1.4}, 2, {ease: FlxEase.quadInOut});
							__dsTween(game.camFollow, {x: __dsCharCamPos(game.dad).x - 100, y: __dsCharCamPos(game.dad).y}, 2, {
								ease: FlxEase.quadInOut,
								onComplete: () -> {
									game.isCameraOnForcedPos = false;
								}
							});
						case 85:
							__dsTween(game.camHUD, {alpha: 1}, 1);
						case 131:
							setIS(santa, '', true);
							setIS(game.dad, '', false);
					}
				case 'swaphats':
					switch (frame) {
						case 89:
							                                               
							__dsPlayAnim(cage, 'fall');
							FlxG.camera.shake(0.0075, 0.05);
							FlxG.sound.play(Paths.sound("metalhit"), 0.6);
							            
							                         
							                                    
							                                             
					}
			}
		});
	} 

	__dsNoop('zanta-hat', 1);
	__dsWatchAnim(game.dad, false, (anim) -> {
		switch(anim)
		{
			case 'intro-hearts':
				setIS(game.dad, '', true);
			case 'swaphats':
				game.isCameraOnForcedPos = false;
				changeCharacter('zanta-hat', 1);
				game.dad.camDisplacement = 5;
				tom.x -= 400;
				tom.cameraPosition[0] -= 100;

		}
	});

	__dsWatchAnim(game.boyfriend, false, (anim) -> {
		switch (anim) {
			case 'dunno':
				if(!ClientPrefs.data.lowQuality)
				{
					final cinema = screens[4];
					__dsPlayAnim(cinema, 'event', true);
					__dsWait(1, ()->{
						__dsPlayAnim(cinema, 'idle');
					});
				}

				__dsPlayAnim(matt, 'gun-to-tom', true);
				setIS(matt, '-tom', false);

				__dsPlayAnim(game.boyfriend, 'dunno-to-look', true);
				game.boyfriend.specialAnim = true;
			case 'turn':
				suffixes.set('edd', '-gun');
				setIS(game.boyfriend, '-gun', true);
			case 'wince':
				suffixes.set('edd', '');
				setIS(game.boyfriend, '', false);

				__dsPlayAnim(game.boyfriend, 'wince-to-idiot', true);
				game.boyfriend.specialAnim = true;
			case 'wince-to-idiot':
				__dsPlayAnim(game.boyfriend, 'idiot', true);
				game.boyfriend.specialAnim = true;

				__dsPlayAnim(matt, 'react3', true);
				matt.specialAnim = true;
			case 'idiot':
				__dsPlayAnim(game.boyfriend, 'idiot-loop', true);
				game.boyfriend.specialAnim = true;
		}
	});

	tom.idleSuffix = '-eyes';
	tom.recalculateDanceIdle();
	__dsDance(tom);

	__dsWatchAnim(tom, false, (anim) -> {
		switch (anim) {
			case 'which':
				setIS(tom, '', true);
			case 'shoot1':
				__dsPlayAnim(tom, 'shoot2', true);
				tom.specialAnim = true;
		}
	});

	__dsWatchFrame(tom, (anim, frame) -> {
		switch (anim) {
			case 'getShot':
				switch (frame) {
					case 6:
						tom.stunned = true;
						onEvent("Song Events", "switch", "");

						game.isCameraOnForcedPos = true;
						game.camFollow.setPosition(__dsCharCamPos(game.boyfriend).x - 300, __dsCharCamPos(game.boyfriend).y);

						tom.healthIcon = 'tomeyeless';
						__dsTween(tom, {x: tom.x - 120, y: tom.y + 400, angle: -16}, 0.8, {ease: FlxEase.sineOut});
				}
		}
	});

	__dsWatchAnim(matt, false, (anim) -> {
		switch (anim) {
			case 'gun':
				__dsPlayAnim(matt, 'gun-loop', true);
			case 'react1':
				__dsWait(0.2, () -> {
					__dsPlayAnim(matt, 'react2', true);
				});
			case 'react2':
				__dsPlayAnim(matt, 'react2-loop', true);
				matt.specialAnim = true;
			case 'react3':
				__dsPlayAnim(matt, 'react3-loop', true);
				matt.specialAnim = true;
			case 'react4':
				__dsPlayAnim(matt, 'react4-loop', true);
				matt.specialAnim = true;

				__dsWait(1, () -> {
					__dsPlayAnim(matt, 'react5', true);
					matt.specialAnim = true;

					setIS(matt, '', false);
				});
		}
	});

	__dsModFuncOnce(2784, ()->{
		game.camGame.visible = false;
		__dsTween(game.camHUD, {alpha: 0}, 1, {startDelay: 0.25});
	});

	game.dad.camDisplacement = game.boyfriend.camDisplacement = matt.camDisplacement = tom.camDisplacement = 5;

	for (char in [game.boyfriend, matt]) {
		__dsWatchAnim(char, false, (anim) -> {
			if (anim == 'idle' && curBeat > 32)
				setIS(char, '-alt', true);
		});
	}

	boppers.push([game.dad, game.dad.y]);
	boppers.push([game.boyfriend, game.boyfriend.y]);
	boppers.push([tom, tom.y]);
	boppers.push([matt, matt.y]);

	__dsNoop();
	game.reloadHealthBarColors();
} catch(__dsErr:Dynamic) { trace("__ds onCreatePost error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreatePost", __dsErr); }}

function bopChar(data, amnt) {
	final char = data[0];
	final y = data[1];

	if (!char.stunned)
		char.y = y + amnt;
}

function onBeatHit() {try {
	if (curBeat > 32) {
		for (data in boppers) {
			if (data[0].getAnimName().contains('idle'))
				if (!data[1].stunned)
					bopChar(data, 7.5);
		}
	}
} catch(__dsErr:Dynamic) { trace("__ds onBeatHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("onBeatHit", __dsErr); }}

function goodNoteHit(note) {try {
	for (data in boppers) {
		final char = data[0];
		final y = data[1];

		for (i in 0...__dsField(0).singers.length) {
			final singer = __dsField(0).singers[i];

			if (singer.curCharacter == char.curCharacter) {
				bopChar(data, 20);
				                     
				setIS(singer, suffixes.get(singer.curCharacter), false);
			}
		}
	}
} catch(__dsErr:Dynamic) { trace("__ds goodNoteHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("goodNoteHit", __dsErr); }}

function opponentNoteHit(note) {try {
	for (data in boppers) {
		final char = data[0];
		final y = data[1];

		if (__dsField(1).owner == char) {
			bopChar(data, 20);
			                    
		}
	}
} catch(__dsErr:Dynamic) { trace("__ds opponentNoteHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("opponentNoteHit", __dsErr); }}

function onUpdate(e) {try {
	for (data in boppers) {
		final char = data[0];
		final y = data[1];

		if (!char.stunned)
			char.y = FlxMath.lerp(char.y, y, e * 5);
	}
} catch(__dsErr:Dynamic) { trace("__ds onUpdate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onUpdate", __dsErr); }}

function setIS(char, suffix, forceDance) {
	char.idleSuffix = suffix;
	char.recalculateDanceIdle();
	if (forceDance)
		__dsDance(char);
}

function onSongStart() {try {
	if (doIntro) {
		game.camGame.flash(FlxColor.BLACK, 3);
		game.camGame.zoom = 3;
		game.camGame.visible = true;

		setIS(game.dad, '-intro', true);
		__dsSnapCam(__dsCharCamPos(game.dad).x + 220, __dsCharCamPos(game.dad).y - 150, true);

		__dsTween(game.camGame, {zoom: 1.75}, 3, {ease: FlxEase.circOut});
		__dsTween(game.camFollow, {y: game.camFollow.y + 190}, 3, {ease: FlxEase.quadOut});
	}
} catch(__dsErr:Dynamic) { trace("__ds onSongStart error @" + __dsMark + ": " + __dsErr); __dsLogErr("onSongStart", __dsErr); }}

function onEvent(name, v1, v2) {try {
	switch (name) {
		case 'Play Animation':
			switch (v1) {
				case 'swaphats':
					game.isCameraOnForcedPos = true;

					game.camFollow.y = __dsCharCamPos(game.dad).y;
					__dsTween(game.camFollow, {x: __dsCharCamPos(game.dad).x + 125}, 2.6, {ease: FlxEase.linear});

					__dsPlayAnim(santa, 'HatSwap', true);
					setIS(santa, '-swap', false);
			}
		case "Song Events":
			switch (v1) {
				case 'santa cam':
					game.isCameraOnForcedPos = true;
					game.camFollow.setPosition(__dsCharCamPos(game.dad).x, __dsCharCamPos(game.dad).y);
				case 'tom cam':
					game.isCameraOnForcedPos = false;

					__dsWait(0.5, () -> {
						if (game.dad.curCharacter != 'zanta')
							changeCharacter('zanta', 1);
					});
				case 'reset':
					suffixes.set('tom', '-lol');
					setIS(tom, '-lol', true);

					tom.idleSuffix = '-lol';
					tom.x += 520;
					tom.angle = 0;
					tom.cameraPosition[0] += 100;

					__dsTween(tom, {y: tom.y - 400}, 0.9, {
						onComplete: () -> {
							tom.stunned = false;
						},
						ease: FlxEase.sineOut
					});
				case 'which':
					__dsPlayAnim(tom, 'which', true);
					tom.specialAnim = true;

					__dsPlayAnim(game.boyfriend, 'turn', true);
					game.boyfriend.specialAnim = true;

					__dsPlayAnim(matt, 'turn-tom', true);
					matt.specialAnim = true;
					setIS(matt, '-tom', false);
				case 'where':
					__dsPlayAnim(matt, 'gun', true);
					matt.specialAnim = true;
				case 'dunno':
					__dsPlayAnim(game.boyfriend, 'dunno', true);
					game.boyfriend.specialAnim = true;

				case 'shoot':
					__dsPlayAnim(game.boyfriend, 'wince', true);
					game.boyfriend.specialAnim = true;

					__dsPlayAnim(tom, 'shoot1', true);
					tom.specialAnim = true;
					tom.skipDance = true;

					gunshot.visible = true;
					gunshot.centerOnObject(tom);
					gunshot.x += 25;
					gunshot.y -= 85;
					__dsTween(gunshot, {x: gunshot.x + 890}, 0.15, {onComplete: ()->{gunshot.visible = false;}});

					__dsPlayAnim(matt, 'react1', true);
					matt.specialAnim = true;

					__dsPlayAnim(santa, 'shot', true);
					santa.specialAnim = true;
					setIS(santa, '-shot', false);
				case 'gun':
					gunshot.visible = true;
					gunshot.flipX = true;
					__dsTween(gunshot, {x: gunshot.x - 890}, 0.15, {onComplete: ()->{gunshot.visible = false;}});

				case 'shot':
					__dsPlayAnim(tom, 'getShot', true);
					tom.specialAnim = true;
					tom.skipDance = false;

					__dsWait(1, () -> {
						__dsPlayAnim(matt, 'react4', true);
						matt.specialAnim = true;
					});

				case 'switch':
					__dsField(0).singers = [];
					var char = game.boyfriend;

					switch (v2) {
						case 'all':
							__dsField(0).owner = tom;
							__dsField(0).singers = [tom, matt, game.boyfriend];
						case 'tom':
							__dsField(0).owner = tom;
							__dsField(0).singers = [tom];
							char = tom;
						case 'matt':
							__dsField(0).owner = matt;
							__dsField(0).singers = [matt];
							char = matt;
						case 'matt, edd':
							__dsField(0).owner = matt;
							__dsField(0).singers = [matt, game.boyfriend];
						default:
							__dsField(0).owner = game.boyfriend;
							__dsField(0).singers = [game.boyfriend];
					}

					game.iconP1.changeIcon(char.healthIcon);
					game.healthBar.setColors(__dsHealthColour(char), __dsHealthColour(game.dad));
			}
	}
} catch(__dsErr:Dynamic) { trace("__ds onEvent error @" + __dsMark + ": " + __dsErr); __dsLogErr("onEvent", __dsErr); }}

