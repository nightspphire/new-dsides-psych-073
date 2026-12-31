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

function fromHenchmen()
{
	var henchmen = __dsNewBopper();
	__dsLoadAtlas(henchmen, 'backgrounds/week4/henchmen');

	return henchmen;
}

function onCreate()
{try {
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
	__dsAddBehind(sky);
	
	cloudSky = new FlxSprite().loadGraphic(Paths.image(("backgrounds/week4/" + (darkPrefix) + "cloud_sky")));
	cloudSky.scrollFactor.set(0.225, 0.225);
	cloudSky.screenCenter();
	cloudSky.y -= (cloudSky.height) / 2;
	__dsSetZ(cloudSky, -7);
	__dsAddBehind(cloudSky);
	
	cloudBack = new FlxSprite().loadGraphic(Paths.image(("backgrounds/week4/" + (darkPrefix) + "cloud_back")));
	cloudBack.scrollFactor.set(0.15, 0.15);
	cloudBack.screenCenter();
	cloudBack.y -= (cloudBack.height) / 4;
	__dsSetZ(cloudBack, -5);
	__dsAddBehind(cloudBack);
	
	cloud4 = __dsNewBackdrop(Paths.image('backgrounds/week4/cloud'), 1, 0);
	cloud4.scrollFactor.set(0.1, 0.4);
	cloud4.y = -80;
	cloud4.scale.set(3, 2);
	cloud4.blend = 0;
	cloud4.alpha = 0.2;
	cloud4.color = 0xffFFABB8;
	cloud4.velocity.x = 3000;
	cloud4.y += 200;
	__dsAddBehind(cloud4);
	
	if (!dark)
	{
		sun = new FlxSprite().loadGraphic(Paths.image('backgrounds/week4/sun'));
		sun.scrollFactor.set(0.125, 0.125);
		sun.screenCenter();
		sun.y += 50;
		__dsSetZ(sun, -4);
		__dsAddBehind(sun);
	}
	
	cloudFront = new FlxSprite().loadGraphic(Paths.image(("backgrounds/week4/" + (darkPrefix) + "cloud_front")));
	cloudFront.scrollFactor.set(0.35, 0.35);
	cloudFront.screenCenter();
	__dsSetZ(cloudFront, -4);
	__dsAddBehind(cloudFront);

	if (!ClientPrefs.data.lowQuality) {
			bgHenchmen = __dsNewGroup(825, -40);
		bgHenchmen.scrollFactor.set(0.2, 0.175);
		__dsAddBehind(bgHenchmen);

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
		__dsAddBehind(bgPlane);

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
			__dsAddBehind(dood);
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
			__dsAddBehind(cloud3);
		}

		if (PlayState.SONG.song.toLowerCase() == 'satin panties')
		{
			bgHenchmen.x -= 45;
			bgHenchmen.y -= 800;
			henchmenMoving = false;
			
			henchmenIntro = __dsNewBopper(450, -700);
			__dsLoadAtlas(henchmenIntro, 'backgrounds/week4/henchmen');
			__dsAddAnimPrefix(henchmenIntro, 'intro', 'INTRO', 24, false);
			__dsPlayAnim(henchmenIntro, 'intro');
			__dsPauseAnim(henchmenIntro);
			__dsAddBehind(henchmenIntro);

			henchmenIntro.y += 500;

			__dsWatchFrame(henchmenIntro, (anim, frame)->{
				switch(frame){
					case 185:
						__dsTween(henchmenIntro, {y: henchmenIntro.y - 900}, 2, {ease: FlxEase.backIn, onComplete: ()->{
							__dsTween(bgHenchmen, {x: 825, y: -40}, 2.4, {ease: FlxEase.quadIn, onComplete: ()->{
								henchmenMoving = true;
								FlxTween.num(0.7, 1.0, 1.5, {onUpdate: (t)->{moveEase = t.value;}});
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
				__dsAddBehind(firework);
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

	frontPlane = __dsLoadAtlas(__dsNewBopper(-640, 650), 'backgrounds/week4/frontPlane');
	__dsAddAnimPrefix(frontPlane, 'idle', 'Henchmen/limoDrive', 20, true);
	__dsPlayAnim(frontPlane, 'idle');
	__dsAddBehind(frontPlane);

	frontDoods = new Character(520, -70, 'henchmen');
	__dsAddBehind(frontDoods);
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
	__dsAddBehind(cloud1);
	
	cloud2 = __dsNewBackdrop(Paths.image('backgrounds/week4/cloud'), 1, 0);
	cloud2.scrollFactor.set(0.45, 1);
	__dsSetZ(cloud2, 999);
	cloud2.y = 700;
	cloud2.scale.set(3.7, 2.7);
	cloud2.blend = 0;
	cloud2.color = 0xff73271E;
	cloud2.velocity.x = 20005;
	cloud2.alpha = 0.3;
	__dsAddBehind(cloud2);
	
	clouds = [cloud1, cloud2];
	
	overlayLight = new FlxSprite().makeGraphic(1280 / 0.5, 720 / 0.5, FlxColor.WHITE);
	overlayLight.scrollFactor.set();
	overlayLight.screenCenter();
	__dsSetZ(overlayLight, 999);
	overlayLight.blend = 10;
	overlayLight.color = OVERLAYCOLORS[0];
	overlayLight.alpha = dark ? 0 : 0.3;
	__dsAddBehind(overlayLight);
		
	overlayDark = new FlxSprite().makeGraphic(1280 / 0.5, 720 / 0.5, FlxColor.WHITE);
	overlayDark.scrollFactor.set();
	overlayDark.screenCenter();
	__dsSetZ(overlayDark, 999);
	overlayDark.blend = 10;
	overlayDark.color = OVERLAYCOLORS[1];
	overlayDark.alpha = dark ? 0.3 : 0.0;
	__dsAddBehind(overlayDark);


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
} catch(__dsErr:Dynamic) { trace("__ds onCreate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreate", __dsErr); }}

function onBeatHit()
{try {
	for (i in bgDoods)
		__dsDance(i, true);
} catch(__dsErr:Dynamic) { trace("__ds onBeatHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("onBeatHit", __dsErr); }}

function onCountdownTick()
{try {
	for (i in bgDoods)
		__dsDance(i, true);
} catch(__dsErr:Dynamic) { trace("__ds onCountdownTick error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCountdownTick", __dsErr); }}

function onUpdate(elapsed)
{try {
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
} catch(__dsErr:Dynamic) { trace("__ds onUpdate error @" + __dsMark + ": " + __dsErr); __dsLogErr("onUpdate", __dsErr); }}

function onSongStart()
{try {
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
} catch(__dsErr:Dynamic) { trace("__ds onSongStart error @" + __dsMark + ": " + __dsErr); __dsLogErr("onSongStart", __dsErr); }}

function onStepHit()
{try {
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
} catch(__dsErr:Dynamic) { trace("__ds onStepHit error @" + __dsMark + ": " + __dsErr); __dsLogErr("onStepHit", __dsErr); }}


function onCreatePost()
{try {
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

				FlxTween.num(1, 0.0, 1.5, {onUpdate: (t)->{moveEase = t.value;}, onComplete: (t)->{ 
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
			__dsAddBehind(flowers_group);

			var black_overlay = new FlxSprite(-FlxG.width, -FlxG.height).makeGraphic(FlxG.width * 3, FlxG.height * 3, FlxColor.BLACK);
			black_overlay.alpha = 0;
			black_overlay.scrollFactor.set(0, 0);
			__dsAddBehind(black_overlay);

			var spotlightmm = new FlxSprite(230, -300).loadGraphic(Paths.image('backgrounds/week4/awooga_flair/spotlightmm'));
			spotlightmm.blend = 0;
			spotlightmm.scale.set(2.2, 2.2);
			spotlightmm.alpha = 0;
			__dsAddBehind(spotlightmm);

			var spotlightbf = new FlxSprite(1470, -300).loadGraphic(Paths.image('backgrounds/week4/awooga_flair/spotlightbf'));
			spotlightbf.blend = 0;
			spotlightbf.scale.set(2.2, 2.2);
			spotlightbf.alpha = 0;
			__dsAddBehind(spotlightbf);

			for(i in 0...flower_data.length){
				var flower = new FlxSprite(flower_data[i][0], flower_data[i][1]).loadGraphic(Paths.image('backgrounds/week4/awooga_flair/flowers' + Std.string(FlxG.random.int(1, 4))));
				flower.camera = game.camHUD;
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
					FlxTween.num(0.2, 1.0, 1.5, {ease: FlxEase.quintOut, onUpdate: (t)->{moveEase = t.value;}});						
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
						FlxTween.num(-0.10, -0.3, 1.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('brightness', t.value); }});							
						FlxTween.num(1.15, 1.3, 1.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('contrast', t.value); }});							
						FlxTween.num(0.78, 0.6, 1.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('saturation', t.value); }});							
						FlxTween.num(0.165, 0.18, 1.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('customred', t.value); }});							
						FlxTween.num(0.09, 0.04, 1.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('customgreen', t.value); }});							
						FlxTween.num(0.155, 0.2, 1.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('customblue', t.value); }});	
					}				
				});
			}			

			for(i in [512, 1160]){
				__dsModFuncOnce(i, () -> {
					for(flower in flowers_group.members) __dsTween(flower, {alpha: 0}, 1.8);
					for(i in [spotlightbf, spotlightmm]) __dsTween(i, {alpha: 0}, 3);
					__dsTween(black_overlay, {alpha: 0}, 4);

					if(ClientPrefs.data.shaders){
						FlxTween.num(-0.3, -0.10, 2.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('brightness', t.value); }});							
						FlxTween.num(1.3, 1.15, 2.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('contrast', t.value); }});							
						FlxTween.num(0.6, 0.78, 2.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('saturation', t.value); }});							
						FlxTween.num(0.18, 0.165, 2.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('customred', t.value); }});							
						FlxTween.num(0.04, 0.09, 2.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('customgreen', t.value); }});							
						FlxTween.num(0.2, 0.155, 2.5, {ease: FlxEase.quintOut, onUpdate: (t)->{ colorcorrection.setFloat('customblue', t.value); }});		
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
} catch(__dsErr:Dynamic) { trace("__ds onCreatePost error @" + __dsMark + ": " + __dsErr); __dsLogErr("onCreatePost", __dsErr); }}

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
	__dsSetZ(spr, copy.zIndex + 1);
	spr.alpha = 0.001;
	__dsAddBehind(spr);
	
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

