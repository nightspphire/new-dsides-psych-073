// Converted from NightmareVision HScript for Psych Engine 0.7.3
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

var chud_shader = null;
var cloud_shader = null;
var glitch = null;
var illegaleffect = null;
var hudGlitch = null;
var stageshit = null;
var totalElapsed = null;
var fakebg = null;
var realbg = null;
var can = null;
var bg1 = null;
var bg2 = null;
var meat1 = null;
var meat2 = null;
var fire = null;
var firecolor = null;
var illegal1 = null;
var illegal2 = null;
var floor = null;
var spikes = null;
var tube1 = null;
var tube2 = null;
var bushes = null;
var deathegg = null;
var ocean = null;
var mountain = null;
var cloud = null;
var sky = null;
var tailscorpse = null;
var amycorpse = null;
var orgh = null;
var orgh2 = null;
var cooleffect = null;
var cooleffect2 = null;
var death = null;
var volumeMult = null;
                                     




chud_shader = __dsNewShader('colorcorrection');
cloud_shader = __dsNewShader('cloud');
glitch = __dsNewShader('glitch');
illegaleffect = __dsNewShader('illegal');
hudGlitch = __dsNewShader('glitch');
stageshit = 0;
totalElapsed = 0;
fakebg = [];
realbg = [];

function onCreate() {try {
	          
	bg1 = new FlxSprite(-800, -500);
	bg1.loadGraphic(Paths.image("backgrounds/exe/execution/execbg"));
	bg1.scrollFactor.set(1, 1);
	bg1.setGraphicSize(Std.int(bg1.width * 1.0));
	__dsSetZ(bg1, -10);

	bg2 = new FlxSprite(1300, 500);
	bg2.loadGraphic(Paths.image("backgrounds/exe/execution/execspikes"));
	bg2.scrollFactor.set(1, 1);
	bg2.setGraphicSize(Std.int(bg2.width * 0.9));
	__dsSetZ(bg2, 10);

	fakebg.push(bg1);
	fakebg.push(bg2);
	if (!ClientPrefs.data.lowQuality) {
		meat1 = __dsLoadAtlas(__dsNewBopper(1375, -385), 'backgrounds/exe/execution/trees');
		__dsAddAnimPrefix(meat1, 'idle', 'BG/BG1', 28, true);
		__dsPlayAnim(meat1, 'idle');
		meat1.scale.set(0.9, 0.9);
		__dsSetZ(meat1, -5);

		meat2 = __dsLoadAtlas(__dsNewBopper(-885, -385), 'backgrounds/exe/execution/trees');
		__dsAddAnimPrefix(meat2, 'idle', 'BG/BG2', 28, true);
		__dsPlayAnim(meat2, 'idle');
		meat2.scale.set(0.9, 0.9);
		__dsSetZ(meat2, -5);

		fire = new FlxSprite(-140, -100);
		fire.frames = Paths.getSparrowAtlas("backgrounds/exe/execution/awesome fire");
		fire.animation.addByPrefix('idle', 'awesome fire', 24, true);
		fire.animation.play('idle');
		fire.scrollFactor.set(0, 0);
		fire.setGraphicSize(Std.int(meat1.width * 1.7));
		fire.blend = 0;
		fire.alpha = 0.001;
		__dsSetZ(fire, 20);

		firecolor = new FlxSprite(-550, -300).makeGraphic(2500, 1500, 0xFF663C33);
		firecolor.scrollFactor.set(0, 0);
		__dsSetZ(firecolor, 19);
		firecolor.blend = 9;

		illegal1 = new FlxSprite(-500, -500).makeGraphic(4980, 4020, 0xFF000000);
		illegal1.scrollFactor.set(0, 0);
		__dsSetZ(illegal1, 5);
		illegal1.alpha = 0.5;
		illegal1.visible = false;

		illegal2 = new FlxSprite(-500, -500).makeGraphic(4980, 4020, 0xFF1500FF);
		illegal2.scrollFactor.set(0, 0);
		__dsSetZ(illegal2, 6);
		illegal2.blend = 9;
		illegal2.visible = false;

		fakebg.push(meat1);
		fakebg.push(meat2);
		fakebg.push(fire);
		fakebg.push(firecolor);
		fakebg.push(illegal1);
		fakebg.push(illegal2);
	}
	for (item in fakebg)
		__dsAddBehind(item);

	          
	floor = new FlxSprite(-597, 312);
	floor.loadGraphic(Paths.image("backgrounds/exe/execution/RealBG/Floor"));
	floor.scrollFactor.set(1, 1);
	floor.setGraphicSize(Std.int(floor.width * 1.0));
	__dsSetZ(floor, -10);
	floor.shader = hudGlitch;
	realbg.push(floor);

	spikes = new FlxSprite(1258, 886);
	spikes.loadGraphic(Paths.image("backgrounds/exe/execution/RealBG/Spikes"));
	spikes.scrollFactor.set(1, 1);
	spikes.setGraphicSize(Std.int(spikes.width * 1.0));
	__dsSetZ(spikes, 10);
	spikes.shader = hudGlitch;
	realbg.push(spikes);

	if (!ClientPrefs.data.lowQuality) {
		tube1 = new FlxSprite(-401, -467);
		tube1.frames = Paths.getSparrowAtlas("backgrounds/exe/execution/RealBG/Tree1");
		tube1.animation.addByPrefix('idle', 'Tree1', 24, true);
		tube1.animation.play('idle');
		tube1.scrollFactor.set(1, 1);
		tube1.setGraphicSize(Std.int(tube1.width * 1.0));
		__dsSetZ(tube1, 0);
		tube1.shader = hudGlitch;
		realbg.push(tube1);

		tube2 = new FlxSprite(1432, -431);
		tube2.frames = Paths.getSparrowAtlas("backgrounds/exe/execution/RealBG/Tree2");
		tube2.animation.addByPrefix('idle', 'Tree2', 24, true);
		tube2.animation.play('idle');
		tube2.scrollFactor.set(1, 1);
		tube2.setGraphicSize(Std.int(tube2.width * 1.0));
		__dsSetZ(tube2, 0);
		tube2.shader = hudGlitch;
		realbg.push(tube2);

		bushes = new FlxSprite(-674, 97);
		bushes.frames = Paths.getSparrowAtlas("backgrounds/exe/execution/RealBG/Bushes");
		bushes.animation.addByPrefix('idle', 'Bushes', 24, true);
		bushes.animation.play('idle');
		bushes.scrollFactor.set(0.8, 0.8);
		bushes.setGraphicSize(Std.int(bushes.width * 1.0));
		__dsSetZ(bushes, -20);
		bushes.shader = hudGlitch;
		realbg.push(bushes);
	}

	deathegg = new FlxSprite(-189, -419);
	deathegg.loadGraphic(Paths.image("backgrounds/exe/execution/RealBG/DeathEgg"));
	deathegg.scrollFactor.set(0.4, 0.4);
	deathegg.setGraphicSize(Std.int(deathegg.width * 1.0));
	__dsSetZ(deathegg, -30);
	deathegg.shader = hudGlitch;
	realbg.push(deathegg);

	ocean = new FlxSprite(-659, 29);
	ocean.frames = Paths.getSparrowAtlas("backgrounds/exe/execution/RealBG/Ocean");
	ocean.animation.addByPrefix('idle', 'Ocean', 24, true);
	ocean.animation.play('idle');
	ocean.scrollFactor.set(0.38, 0.38);
	ocean.setGraphicSize(Std.int(ocean.width * 1.0));
	__dsSetZ(ocean, -31);
	ocean.shader = hudGlitch;
	realbg.push(ocean);

	mountain = new FlxSprite(-752, -286);
	mountain.loadGraphic(Paths.image("backgrounds/exe/execution/RealBG/Mountains"));
	mountain.scrollFactor.set(0.2, 0.2);
	mountain.setGraphicSize(Std.int(mountain.width * 1.0));
	__dsSetZ(mountain, -40);
	mountain.shader = hudGlitch;
	realbg.push(mountain);

	cloud = new FlxSprite(-461, -461);
	cloud.frames = Paths.getSparrowAtlas("backgrounds/exe/execution/RealBG/Clouds");
	cloud.animation.addByPrefix('idle', 'Clouds', 24, true);
	cloud.animation.play('idle');
	cloud.scrollFactor.set(0.28, 0.28);
	cloud.setGraphicSize(Std.int(cloud.width * 1.0));
	__dsSetZ(cloud, -31);
	cloud.shader = hudGlitch;
	realbg.push(cloud);

	sky = new FlxSprite(-901, -415);
	sky.loadGraphic(Paths.image("backgrounds/exe/execution/RealBG/Sky"));
	sky.scrollFactor.set(0.1, 0.1);
	sky.setGraphicSize(Std.int(mountain.width * 1.0));
	__dsSetZ(sky, -50);
	sky.shader = glitch;
	realbg.push(sky);

	tailscorpse = new FlxSprite(-605, 251);
	tailscorpse.frames = Paths.getSparrowAtlas("backgrounds/exe/execution/RealBG/Corpses");
	tailscorpse.animation.addByPrefix('idle', 'TailsIdle', 24, true);
	tailscorpse.animation.addByPrefix('turn', 'TailsTurn', 15, false);
	tailscorpse.animation.play('idle');
	tailscorpse.scrollFactor.set(1, 1);
	tailscorpse.setGraphicSize(Std.int(tailscorpse.width * 0.78));
	__dsSetZ(tailscorpse, 0);
	tailscorpse.shader = hudGlitch;
	realbg.push(tailscorpse);

	amycorpse = new FlxSprite(1425, 551);
	amycorpse.frames = Paths.getSparrowAtlas("backgrounds/exe/execution/RealBG/Corpses");
	amycorpse.animation.addByPrefix('idle', 'AmyIdle', 24, true);
	amycorpse.animation.addByPrefix('turn', 'AmyTurn', 15, false);
	amycorpse.animation.play('idle');
	amycorpse.scrollFactor.set(1, 1);
	amycorpse.setGraphicSize(Std.int(amycorpse.width * 0.9));
	__dsSetZ(amycorpse, 0);
	amycorpse.shader = hudGlitch;
	realbg.push(amycorpse);

	orgh = new FlxSprite(0, 0);
	orgh.loadGraphic(Paths.image("backgrounds/exe/execution/RealBG/orgh"));
	orgh.scrollFactor.set(0.1, 0.1);
	orgh.setGraphicSize(Std.int(orgh.width * 1.0));
	orgh.cameras = [game.camHUD];
	__dsSetZ(orgh, -50);
	orgh.blend = 11;
	realbg.push(orgh);

	orgh2 = new FlxSprite(0, 0);
	orgh2.loadGraphic(Paths.image("backgrounds/exe/execution/RealBG/orgh"));
	orgh2.scrollFactor.set(0.1, 0.1);
	orgh2.setGraphicSize(Std.int(orgh2.width * 1.0));
	orgh2.cameras = [game.camHUD];
	__dsSetZ(orgh2, -5);
	orgh2.alpha = 0.7;
	realbg.push(orgh2);

	cooleffect = new FlxSprite(-700, -300).makeGraphic(3680, 2920, 0xFFFF0000);
	cooleffect.scrollFactor.set(2, 2);
	__dsSetZ(cooleffect, 998);
	cooleffect.blend = 0;
	realbg.push(cooleffect);

	cooleffect2 = new FlxSprite(-700, -300).makeGraphic(3680, 2920, 0x5F9EA0FF);
	cooleffect2.scrollFactor.set(2, 2);
	__dsSetZ(cooleffect2, 999);
	cooleffect2.blend = 9;
	realbg.push(cooleffect2);

	cooleffect.shader = cloud_shader;

	for (item in realbg) {
		item.visible = false;
		__dsAddBehind(item);
	}
} catch(__dsErr:Dynamic) { trace("__ds onCreate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreate", __dsErr); }}

function onCreatePost() {try {
	__dsInitScript('data/scripts/achievements/EXE');

	__dsModFuncOnce(22, (s, s2) -> {
		game.defaultCamZoom += 0.1;
		__dsTween(game.camGame, {zoom: game.defaultCamZoom}, 0.2, {ease: FlxEase.quadIn});
	});

	chud_shader.setFloat('brightness', 0.0);
	chud_shader.setFloat('contrast', 1.35);
	chud_shader.setFloat('saturation', 0.40);

	chud_shader.setFloat('customred', 0.15);
	chud_shader.setFloat('customgreen', 0.05);
	chud_shader.setFloat('customblue', 0.05);

	cloud_shader.setFloat('red_amt', 0.26);
	cloud_shader.setFloat('green_amt', 0.05);
	cloud_shader.setFloat('blue_amt', 0.1);

	glitch.setFloat('GlitchAmount', 0.0001);
	hudGlitch.setFloat('GlitchAmount', 0.00005);
	                       

	death = __dsNewVideoSprite();
	__dsVideoOnFormat(death, () -> {
		death.camera = game.camOther;
		death.screenCenter();
	});
	__dsLoad(death, Paths.video('execution game over'));
	__dsVideoOnEnd(death, FlxG.resetState);
	__dsAddBehind(death);
} catch(__dsErr:Dynamic) { trace("__ds onCreatePost error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreatePost", __dsErr); }}

function onEvent(eventName, value1, value2) {try {
	switch (eventName) {
		case 'Execution Events':
			switch (value1.toLowerCase()) {
				case 'aura':
					if (ClientPrefs.data.lowQuality)
						return;

					__dsTween(fire, {alpha: 1}, 30, {ease: FlxEase.quintOut});

				case 'aura loss':
					if (ClientPrefs.data.lowQuality)
						return;

					__dsCancelTween(fire);
					__dsTween(fire, {alpha: 0}, 7, {ease: FlxEase.quintOut});

				case 'he transforms':
					__dsPlayAnim(game.dad, 'Transform1');
					game.dad.specialAnim = true;

					notes.forEachAlive((note) -> {
						note.canMiss = true;
						note.reloadNote();
					});

				case 'error':
					for (i in fakebg) {
						if (i.frames != null)
							i.animation.pause();
					}

					var poop = ClientPrefs.data.lowQuality ? [bg1, bg2] : [bg1, bg2, meat1, meat2, game.boyfriend, game.gf];
					for (fat in poop)
						fat.shader = illegaleffect;

					game.camHUD.filters = [new ShaderFilter(illegaleffect)];

					game.boyfriend.visible = false;
					game.gf.visible = false;

					notes.forEachAlive((note) -> {
						note.canMiss = true;
						note.reloadNote();
					});

					__dsPlayAnim(game.dad, 'Transform2');
					game.dad.specialAnim = true;

					if (!ClientPrefs.data.lowQuality) {
						illegal1.visible = true;
						illegal2.visible = true;
					}

					__dsSetZ(game.dadGroup, 10);
					__dsRefreshZ(game);

				case 'real intro':
					glitch.setFloat('GlitchAmount', 4);
					game.dad.shader = glitch;
					game.camHUD.filters = [];

					var poop = ClientPrefs.data.lowQuality ? [bg1, bg2, game.boyfriend, game.gf] : [bg1, bg2, meat1, meat2, game.boyfriend, game.gf];
					for (fat in poop)
						fat.shader = null;

					if (!ClientPrefs.data.lowQuality)
						illegal1.visible = illegal2.visible = false;

					__dsSetZ(game.dadGroup, 0);
					__dsRefreshZ(game);

				case 'real intro fade':
					FlxTween.num(4, 0.000001, 12, {
						onUpdate: (t) -> {
							glitch.setFloat('GlitchAmount', t.value);
						}
					});

					FlxTween.num(1.6, 0.000001, 10, {
						startDelay: 3,
						onUpdate: (t) -> {
							hudGlitch.setFloat('GlitchAmount', t.value);
						}
					});

				case 'bg':
					stageshit = 1;
					game.camGame.filters = [new ShaderFilter(chud_shader)];

					for (item in fakebg)
						item.visible = false;

					for (item in realbg)
						item.visible = true;

					game.boyfriend.visible = true;
					game.gf.visible = true;

					game.gfGroup.x += 200;
					game.gfGroup.y += 150;

					game.boyfriendGroup.x += 150;
					game.boyfriendGroup.y += 20;

					game.dadGroup.x += 130;

				                           

				case 'tails':
					tailscorpse.animation.play('turn');

				case 'amy':
					amycorpse.animation.play('turn');
			}
	}
} catch(__dsErr:Dynamic) { trace("__ds onEvent error @" + __dsMark + ": " + __dsErr); __dsLogErr("onEvent", __dsErr); }}

function onSpawnNote(note) {try {
	note.reloadNote();
} catch(__dsErr:Dynamic) { trace("__ds onSpawnNote error @" + __dsMark + ": " + __dsErr); __dsLogErr("onSpawnNote", __dsErr); }}

function onUpdate(elapsed) {try {
	totalElapsed += elapsed;
	cloud_shader.setFloat('iTime', totalElapsed);

	if (ClientPrefs.data.lowQuality)
		return;
	firecolor.alpha = fire.alpha;
} catch(__dsErr:Dynamic) { trace("__ds onUpdate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onUpdate", __dsErr); }}

function onDestroy() {try {
	FlxG.game.setFilters([]);
} catch(__dsErr:Dynamic) { trace("__ds onDestroy error @" + __dsMark + ": " + __dsErr); __dsLogErr("onDestroy", __dsErr); }}

can = true;

function onGameOver() {
	if (can) {
		can = false;

		KillNotes();
		volumeMult = 0;

		__dsVideoPlay(death);
	}
	return Function_Stop;
}

