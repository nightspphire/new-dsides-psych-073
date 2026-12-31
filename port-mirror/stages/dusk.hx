// Converted from NightmareVision HScript for Psych Engine 0.7.3
import backend.Conductor;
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
var __dsAnimTimer = null;
var __dsVideoEnds = [];

function __dsNoop() { return null; }
function __dsLane(n) { return 0; }
function __dsZ(s) { return 0; }
function __dsSetZ(s, v) { return v; }
function __dsSongName() { return PlayState.SONG.song.toLowerCase(); }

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

function __dsNewGroup(?x, ?y, ?maxSize) {
	try {
		var c = __dsTryClass("flixel.group.FlxSpriteGroup", game.boyfriendGroup);
		if (c != null) {
			var xx = x == null ? 0 : x;
			var yy = y == null ? 0 : y;
			if (maxSize != null) return Type.createInstance(c, [xx, yy, maxSize]);
			return Type.createInstance(c, [xx, yy]);
		}
	} catch(e:Dynamic) {}
	return new FlxSprite(x == null ? 0 : x, y == null ? 0 : y);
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
	try { s.playAnim(name, force == true, rev == true, frame == null ? 0 : frame); }
	catch(e:Dynamic) {
		try { s.animation.play(name, force == true); } catch(e2:Dynamic) {}
	}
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
	try { return c.animation.curAnim.curFrame; } catch(e:Dynamic) {}
	try { return c.atlas.anim.curFrame; } catch(e2:Dynamic) {}
	return 0;
}

function __dsAnimName(c) {
	if (c == null) return "";
	try { return c.getAnimationName(); } catch(e:Dynamic) {}
	try { return c.animation.curAnim.name; } catch(e2:Dynamic) {}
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
	try { if (c.isAnimationFinished()) return true; } catch(e:Dynamic) {}
	try { if (c.animation != null && c.animation.finished) return true; } catch(e2:Dynamic) {}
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
	} catch(e2:Dynamic) {}
}

function __dsWatchAnim(c, once, cb) {
	__dsAnimWatchers.push({ c: c, once: once, cb: cb });
	__dsEnsureAnimTimer();
}

function __dsClearWatch(c) {
	var keep = [];
	for (w in __dsAnimWatchers) { if (w.c != c) keep.push(w); }
	__dsAnimWatchers = keep;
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
	try {
		var xml = Paths.modFolders("images/" + path + ".xml");
		if (FileSystem.exists(xml)) spr.frames = Paths.getAtlas(path);
		else spr.loadGraphic(Paths.image(path));
	} catch(e:Dynamic) {}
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

function __dsAddAnimByIndices(s, name, prefix, indices, fps, loop, ?flipX, ?flipY) {
	try { s.animation.addByIndices(name, prefix, indices, "", fps, loop); } catch(e:Dynamic) {}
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

var purple2 = null;
var uber = null;
var black = null;
var purple = null;
var overlay = null;
var countdownDelay = null;
var greenHUD = null;
var mosaic = null;




var bgFuck = [];
var pix:Float = 0;
var intAngle:Float = 0;
var isPink:Bool = false;
var vig:FlxSprite;
var isBumpVig:Bool = false;

function onCreate() {try {
	var sky = __dsLoadFromSheet(new FlxSprite(-520, -400), 'backgrounds/dusk/dusk', 'skysky');
	sky.scrollFactor.set(0.4, 0.4);
	sky.setScale(1.1, 1.1);

	var back = __dsLoadFromSheet(new FlxSprite(-550), 'backgrounds/dusk/dusk', 'skybackity');
	back.scrollFactor.set(0.6, 0.6);
	back.setScale(1.1, 1.1);

	purple2 = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, 0xFF81009A);
	purple2.scrollFactor.set();
	purple2.setScale(1.9, 1.9);
	purple2.screenCenter();
	purple2.blend = 9;
	purple2.alpha = 0.3;

	var floor = __dsLoadFromSheet(new FlxSprite(-550, -290), 'backgrounds/dusk/dusk', 'skyfront');
	floor.setScale(1.1, 1.1);

	var cream = __dsLoadFromSheet(new FlxSprite(700, -60), 'backgrounds/dusk/dusk', 'skycreampng');
	cream.setScale(0.9, 0.9);

	uber = new FlxSprite(1200, 196);
	__dsLoadAtlas(uber, 'backgrounds/dusk/uberkid');
	uber.animation.addByPrefix('idle', 'uberkid', 24, false);
	uber.danceEveryNumBeats = 1;

	black = new FlxSprite(-2000, -1700).makeGraphic(1280 * 4, 720 * 4, FlxColor.BLACK);
	black.scrollFactor.set();
	black.alpha = 0;

	purple = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, 0xFF81009A);
	purple.scrollFactor.set();
	purple.setScale(1.9, 1.9);
	purple.screenCenter();
	__dsSetZ(purple, 999);
	purple.blend = 9;
	purple.alpha = 0.2;

	for (i in [sky, back, purple2, floor, cream, uber, black, purple]) {
		bgFuck.push(i);
		add(i);
	}
	overlay = new FlxSprite().loadGraphic(Paths.image('backgrounds/week3/purple_mult'));
	overlay.setGraphicSize(1280 * 3, 720 * 3);
	overlay.updateHitbox();
	overlay.screenCenter();
	overlay.alpha = 0;
	overlay.blend = 0;
	__dsSetZ(overlay, 1);
	add(overlay);

	if (!ClientPrefs.data.lowQuality) {
		vig = new FlxSprite().loadGraphic(Paths.image('backgrounds/Vignette'));
		vig.setGraphicSize(1280, 720);
		vig.updateHitbox();
		vig.camera = game.camOther;
		vig.color = 0xFFFF0000;
		vig.alpha = 0;
		add(vig);
	}
} catch(__dsErr:Dynamic) { trace("__ds onCreate error: " + __dsErr); }}

var poo2 = -1;

function onBeatHit() {
	if (curBeat % 2 == 0)
		__dsDance(uber);

	if (!ClientPrefs.data.lowQuality) {
		if (isBumpVig && curBeat % 2 == 0)
			vig.alpha = 0.4;
	}

	if (isPink) {
		overlay.alpha = ClientPrefs.data.flashing ? 0.6 : 0.1;
		if (!ClientPrefs.data.lowQuality) {
			if (ClientPrefs.data.shaders)
				pix = 3;

			vig.alpha = 0.4;

			poo2 *= -1;
			intAngle = poo2;
		}
	}
}

game.skipCountdown = true;
countdownDelay = 0.8;
var bfShader = __dsNewShader('color-replace');
var gfShader = __dsNewShader('color-replace');
var duskShader = __dsNewShader('color-replace');
var bgShader = __dsNewShader('color-replace');
var shaders = [bfShader, gfShader, duskShader, bgShader];

function onCreatePost() {
	__dsInitScript('data/scripts/achievements/Dusk');

	if (!ClientPrefs.data.lowQuality) {
		__dsSnapCam(__dsCharCamPos(game.dad).x + 500, __dsCharCamPos(game.dad).y - 500, true);
		FlxG.camera.zoom = 1.4;

		game.camGame.alpha = 0;
		game.camHUD.alpha = 0;

		__dsModFuncOnce(16, () -> {
			game.camGame.alpha = 1;
			game.camGame.flash(FlxColor.BLACK, 4);
			FlxTween.tween(game.camFollow, {x: __dsCharCamPos(game.boyfriend).x, y: __dsCharCamPos(game.boyfriend).y}, 10);
			FlxTween.tween(game.camGame, {zoom: 1.25}, 10, {ease: FlxEase.quartOut});
		});

		__dsModFuncOnce(98, () -> {
			FlxTween.tween(game.camFollow, {x: __dsCharCamPos(game.dad).x, y: __dsCharCamPos(game.dad).y}, 5, {ease: FlxEase.quartInOut});
			FlxTween.tween(game.camGame, {zoom: 0.7}, 5, {ease: FlxEase.quartInOut});
		});

		__dsModFuncOnce(112, () -> {
			FlxTween.tween(game.camHUD, {alpha: 1}, 2, {ease: FlxEase.quartInOut});
		});

		__dsModFuncOnce(128, () -> {
			game.isCameraOnForcedPos = false;
		});

		if (ClientPrefs.data.shaders) {
			var col = [253, 129, 207];
			for (i in 0...shaders.length) {
				shaders[i].data.uReplaceColor.value = [col[0] / 255, col[1] / 255, col[2] / 255, 1];
				shaders[i].data.uReplaceBorder.value = [0, 0, 0, 1];
				shaders[i].data.uAlpha.value = [1];
			}

			bfShader.setFloat('uBlackMax', 0.5);
			bfShader.setFloat('uBlackMin', 0.0);
			game.boyfriend.animateAtlas.useRenderTexture = true;

			duskShader.setFloat('uBlackMax', 0.45);
			duskShader.setFloat('uBlackMin', 0.0);
			game.dad.animateAtlas.useRenderTexture = true;

			gfShader.setFloat('uBlackMax', 0.45);
			gfShader.setFloat('uBlackMin', 0.0);
			game.gf.animateAtlas.useRenderTexture = true;

			bgShader.setFloat('uBlackMax', 0.75);
			bgShader.setFloat('uBlackMin', 0.2);

			greenHUD = __dsNewShader('blue');
			greenHUD.setFloat('hue', 0.65);
			greenHUD.setFloat('hueBlend', 1.0);
			greenHUD.setFloat('pix', 0.000001);

			mosaic = __dsNewShader('mosaic');
			mosaic.setFloatArray('uBlocksize', [1, 1]);
		}
	}
}

function onUpdate(elapsed) {
	purple.alpha = (Conductor.songPosition / songLength) * 0.17;
	purple2.alpha = (Conductor.songPosition / songLength) * 0.2;
	overlay.alpha = FlxMath.lerp(overlay.alpha, 0, FlxMath.bound(elapsed * 2.125, 0, 1));

	intAngle = FlxMath.lerp(intAngle, 0, FlxMath.bound(elapsed * 10, 0, 1));
	game.camHUD.scrollAngle = game.camGame.scrollAngle = intAngle;

	if (!ClientPrefs.data.lowQuality) {
		if (isBumpVig)
			vig.alpha = FlxMath.lerp(vig.alpha, 0, FlxMath.bound(elapsed, 0, 1));

		if (isPink)
			vig.alpha = FlxMath.lerp(vig.alpha, 0, FlxMath.bound(elapsed * 4, 0, 1));

		if (ClientPrefs.data.shaders) {
			pix = FlxMath.lerp(pix, 1, FlxMath.bound(elapsed * 6, 0, 1));
			mosaic.setFloatArray('uBlocksize', [pix, pix]);
		}
	}
}

function onEvent(name, v1, v2) {
	switch (name) {
		case 'Play Animation':
			if (v1 == 'throw') {
				game.dad.specialAnim = true;
				__dsWatchAnim(game.dad, true, () -> {
					__dsPlayAnim(game.dad, 'throw-loop', true);
					game.dad.specialAnim = true;
				});
			}
		case 'Song Events':
			switch (v1) {
				case 'pink':
					switch (v2) {
						case 'start':
							game.isCameraOnForcedPos = true;
							game.camFollow.setPosition(__dsCharCamPos(game.gf).x, __dsCharCamPos(game.gf).y);

							game.defaultCamZoom = 0.675;

							FlxTween.tween(PlayState.instance, {defaultCamZoom: 1.8}, (Conductor.stepCrotchet / 1000) * 8, {
								ease: FlxEase.backIn,
								onComplete: () -> {
									pink();
									pix = 10;
									game.camGame.flash(FlxColor.PINK, 3);

									                               
									game.defaultCamZoom = 0.7;
									                      
								}
							});
						          
						case 'off':
							game.camGame.flash(FlxColor.PINK, 3);
							game.isCameraOnForcedPos = false;
							game.camZoomingMult = 1;
							isPink = false;

							if (!ClientPrefs.data.lowQuality) {
								vig.alpha = 0;
								if (ClientPrefs.data.shaders) {
									game.camGame.removeShader(mosaic);
									game.camHUD.removeShader(mosaic);

									FlxTween.num(1, 0.00001, 3, {
										onUpdate: (t) -> {
											greenHUD.setFloat('hueBlend', t.value);
										}
									});
									for (i in [game.dad, game.boyfriend, game.gf]) {
										i.shader = null;
										i.color = FlxColor.WHITE;
									}
									for (i in bgFuck) {
										i.shader = null;
										i.color = FlxColor.WHITE;
									}
								}
							}

							intAngle = 0;
					}
				case 'vig automate':
					isBumpVig = !isBumpVig;
				case 'vig':
					if (ClientPrefs.data.lowQuality)
						return;
					FlxTween.cancelTweensOf(vig);

					var poop:Array<Dynamic> = v2.split(', ');
					FlxTween.tween(vig, {alpha: poop[0]}, poop[1], {ease: FlxEase.circOut});
				case 'vig color':
					if (ClientPrefs.data.lowQuality)
						return;

					vig.color = FlxColor.fromString(v2);

				case 'black':
					FlxTween.cancelTweensOf(black);

					var poop:Array<Dynamic> = v2.split(', ');
					FlxTween.tween(black, {alpha: poop[0]}, poop[1], {ease: FlxEase.circOut});
			}
	}
}

function pink() {
	isPink = true;
	isBumpVig = false;

	game.camZoomingMult = 1.4;

	purple.visible = false;
	purple2.visible = false;

	if (!ClientPrefs.data.lowQuality) {
		vig.color = FlxColor.PINK;

		if (ClientPrefs.data.shaders) {
			for (i in bgFuck) {
				i.color = 0xFFe60505;
				i.shader = bgShader;
			}
			var col:FlxColor = FlxColor.fromRGB(253, 129, 207);

			game.boyfriend.shader = bfShader;
			game.gf.shader = duskShader;
			game.dad.shader = duskShader;
			game.dad.color = col;

			game.camGame.addShader(mosaic);
			game.camHUD.addShader(mosaic);
			game.camHUD.addShader(greenHUD);
		}
	}

	game.camGame.scrollAngle = -1;
	game.camHUD.scrollAngle = -1;
}

