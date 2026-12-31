// Converted from NightmareVision HScript for Psych Engine 0.7.3
import backend.Conductor;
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

var family = null;
var mario = null;
var black = null;
var flash = null;
var peppino = null;
var dust = null;
var truckLights = null;
var banner = null;
var upnext = null;
var countdownDelay = null;
var skipTxt = null;



var str = 'backgrounds/spag/';
var cutscene = PlayState.isStoryMode;

function onCreate() {try {
	var bg = new FlxSprite(-900, -300).loadGraphic(Paths.image(str + 'bg'));
	bg.setScale(0.85, 0.85);
	add(bg);

	family = new Character(2380, 580, 'spaghetti-people');
	family.scale.set(1.3, 1.3);
	family.updateHitbox();
	__dsDance(family);
	add(family);

	var table = new FlxSprite(1820, 670).loadGraphic(Paths.image(str + 'table'));
	table.setScale(0.85, 0.85);
	add(table);

	mario = new FlxSprite(-732, 463);
	mario.frames = Paths.getSparrowAtlas(str + 'Mario');
	mario.animation.addByPrefix('idle', 'Marios', 12, true);
	mario.animation.play('idle');
	mario.scrollFactor.set(1, 1);
	mario.setGraphicSize(Std.int(mario.width * 1.14));
	__dsSetZ(mario, 0);
	add(mario);

	black = new FlxSprite().makeGraphic(3000, 3000, FlxColor.BLACK);
	black.scrollFactor.set();
	black.screenCenter();
	black.alpha = 0.4;
	__dsSetZ(black, 3);
	add(black);

	flash = new FlxSprite(-1150, -400).loadGraphic(Paths.image(str + 'truckGlow'));
	                                    
	flash.blend = 12;
	flash.alpha = 0;
	__dsSetZ(flash, 1);
	add(flash);

	var truck = new FlxSprite(-490, 90).loadGraphic(Paths.image(str + 'truck'));
	truck.setScale(0.85, 0.85);
	__dsSetZ(truck, 2);
	add(truck);

	var light = new FlxSprite().loadGraphic(Paths.image(str + 'spaget_light'));
	light.scrollFactor.set(0.8, 1);
	light.setScale(0.85, 0.85);
	__dsSetZ(light, 3);
	add(light);

	peppino = new Character(-975, 730, 'spaghetti-people');
	peppino.setScale(1.25, 1.25);
	__dsPlayAnim(peppino, 'walk-right', true);
	__dsSetZ(peppino, 3);
	add(peppino);

	dust = new FlxSprite(-550).loadGraphic(Paths.image(str + "DUSTFINAL"));
	dust.velocity.x = 50;
	dust.alpha = 0.95;
	__dsSetZ(dust, 999);
	add(dust);

	truckLights = new FlxSprite().loadGraphic(Paths.image(str + 'lights'));
	truckLights.setPosition(truck.x + 150, truck.y + 565);
	truckLights.setScale(.85, .85);
	__dsSetZ(truckLights, __dsZ(black) + 1);
	truckLights.blend = 0;
	add(truckLights);

	__dsSetZ(game.dadGroup, 4);
	__dsSetZ(game.gfGroup, 5);
	__dsSetZ(game.boyfriendGroup, 6);

	Paths.sound('spaghetti/end1');
	Paths.sound('spaghetti/end2');

	banner = new FlxSprite().loadGraphic(Paths.image(str + 'banner'));
	banner.camera = game.camOther;
	banner.setScale(.225, .225);
	banner.screenCenter();
	banner.alpha = 0.00001;
	add(banner);

	upnext = new FlxSprite().loadGraphic(Paths.image(str + 'upnext'));
	upnext.camera = game.camOther;
	upnext.setPosition(FlxG.width - upnext.width, FlxG.height - upnext.height);
	upnext.alpha = 0.00001;
	add(upnext);

	countdownDelay = 1;
} catch(__dsErr:Dynamic) { trace("__ds onCreate error: " + __dsErr); }}

function onCreatePost() {
	__dsInitScript('data/scripts/achievements/Modcharts');
	__dsInitScript('data/scripts/achievements/Spaghetti');

	if (!cutscene)
		intro();

	__dsModFuncOnce(87, () -> {
		FlxTween.tween(game.camFollow, {x: __dsCharCamPos(game.dad).x - 150}, 1.2, {ease: FlxEase.quadOut});
		game.isCameraOnForcedPos = true;
	});

	__dsModFuncOnce(158, () -> {
		game.isCameraOnForcedPos = false;
	});

	__dsModFuncOnce(1330, () -> {
		FlxTween.tween(peppino, {x: -300}, 2.5, {
			onComplete: () -> {
				__dsPlayAnim(peppino, 'shock', true);

				__dsWatchAnim(peppino, true, () -> {
					__dsPlayAnim(peppino, 'walk-left');
					FlxTween.tween(peppino, {x: -1000}, 2.5);
				});
			}
		});
	});
	__dsModFuncOnce(1436, end1);
}

function end1() {
	game.camGame.fade(FlxColor.BLACK, 0.25);
	game.camHUD.fade(FlxColor.BLACK, 0.25);

	banner.angle = -6;
	banner.scale.set(.2, .2);
	banner.alpha = 0.00001;

	FlxTween.tween(banner.scale, {x: .225, y: .225}, 0.25, {ease: FlxEase.circOut});
	FlxTween.tween(banner, {alpha: 1, angle: 0}, 0.25, {ease: FlxEase.circOut});

	FlxTween.tween(banner, {y: banner.y + 75, angle: 5, alpha: 0.1}, 3.4, {startDelay: 0.65, ease: FlxEase.quartIn});

	FlxG.sound.play(Paths.sound('spaghetti/end1'), 0.4);
}

function end2() {
	FlxTween.cancelTweensOf(banner);
	banner.alpha = 0.0;
	upnext.alpha = 1.0;

	FlxG.sound.play(Paths.sound('spaghetti/end2'), 0.4);

	__dsWait(5, __dsEndSongCb);
}

var can = false;
var scene:Bopper;
var sounds = [];

function onStartCountdown() {
	if (!can && cutscene) {
		skipTxt = __dsNewText(20);
		skipTxt.setFormat(Paths.font('Pixim.otf'), 32, FlxColor.WHITE, FlxTextAlign.CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		skipTxt.camera = game.camOther;
		skipTxt.text = 'Press space to skip!';
		skipTxt.borderSize = 3;
		skipTxt.alpha = 0;
		skipTxt.y = FlxG.height;
		FlxTween.tween(skipTxt, {alpha: 1, y: FlxG.height - skipTxt.height - 10}, 2, {ease: FlxEase.quadOut});

		scene = __dsLoadAtlas(new FlxSprite(), 'cutscenes/spaghetti');
		scene.animation.addByPrefix('play', 'cutscene', 24, false);
		scene.camera = game.camOther;
		scene.setScale(.65, .65);
		scene.screenCenter();
		scene.x += 250;
		scene.y -= 100;
		add(scene);

		add(skipTxt);

		game.camGame.visible = false;
		game.camHUD.visible = false;
		scene.animateAtlas.useRenderTexture = true;
		scene.alpha = 0;
		FlxTween.tween(scene, {alpha: 1}, 2);

		__dsWatchAnim(scene, false, () -> {
			__dsWait(0.5, () -> {
				endCutscene();
			});
		});

		Paths.sound('spaghetti/cutscene');

		__dsWait(0.05, () -> {
			__dsPlayAnim(scene, 'play');
			__dsWait(0.05, () -> {
				sounds.push(FlxG.sound.play(Paths.sound('spaghetti/cutscene')));
			});
		});

		return Function_Stop;
	}
}

function endCutscene() {
	cutscene = false;
	can = true;
	scene.visible = false;
	intro();
	game.startCountdown();

	for (i in sounds)
		i.time = 34479;

	__dsWait(0.5, scene.destroy);

	game.camGame.visible = true;
	game.camHUD.visible = true;

	if (skipTxt != null) {
		FlxTween.cancelTweensOf(skipTxt);
		FlxTween.tween(skipTxt, {y: FlxG.height}, 1, {ease: FlxEase.circIn});
	}
}

function intro() {
	final pos = __dsCharCamPos(game.boyfriend);
	__dsSnapCam(pos.x + 250, pos.y + 90, true);

	game.camHUD.alpha = 0;

	game.camGame.zoom += 0.5;
	game.camGame.flash(FlxColor.BLACK, 3);
	FlxTween.tween(game.camGame, {zoom: 0.9}, 4, {ease: FlxEase.quartOut});

	FlxTween.tween(black, {alpha: 0}, 6, {startDelay: 1});
	FlxTween.tween(dust, {alpha: 0}, 6, {startDelay: 1});

	__dsWait(5, () -> {
		game.defaultCamZoom = 0.675;
		game.camZooming = true;

		final pos = __dsCharCamPos(game.dad);
		game.camFollow.setPosition(pos.x, pos.y + 115);
	});

	__dsWait(6, () -> {
		FlxTween.tween(game.camHUD, {alpha: 1}, 1);
	});

	for (i in [game.gf, game.boyfriend]) {
		__dsPlayAnim(i, 'spaghetti', true);
		i.specialAnim = true;

		__dsWatchAnim(i, true, () -> {
			game.isCameraOnForcedPos = false;
			game.defaultCamZoom = 0.7125;
		});
	}
}

var isFlashing = false;
var isDark = false;
var isRapping = false;
var bouncing = false;

function onEvent(name, v1, v2) {
	switch (name) {
		case 'Song Events':
			switch (v1) {
				case 'Fade':
					isDark = !isDark;

					FlxTween.tween(black, {alpha: isDark ? (isRapping ? 0.6 : 0.4) : 0}, (isRapping ? 1.5 : 0.5), {ease: FlxEase.quadOut});
				case 'Flashing':
					isFlashing = !isFlashing;
				case 'Rapping':
					isRapping = !isRapping;
					game.isCameraOnForcedPos = isRapping;
					game.boyfriendCameraOffset = isRapping ? [150, 0] : [0, -115];

					__dsSetZ(black, isRapping ? 5 : 0);
					__dsSetZ(truckLights, __dsZ(black) + 2);
					__dsRefreshZ();

					if (isRapping) {
						final pos = __dsCharCamPos(game.boyfriend);

						FlxTween.tween(game.camFollow, {x: pos.x, y: pos.y}, 2, {ease: FlxEase.quartOut});
						FlxTween.tween(game, {defaultCamZoom: 0.8}, 3, {ease: FlxEase.quartOut});

						for (i in [game.healthBar, game.iconP1, game.iconP2])
							FlxTween.tween(i, {alpha: 0}, 1.5, {ease: FlxEase.quadOut});

						FlxTween.num(0, 1, 1.5, {
							ease: FlxEase.quadOut,
							onUpdate: (t) -> {
								__dsModSetValue("alpha", t.value, 1);
							}
						});
					} else {
						for (i in [game.healthBar, game.iconP1, game.iconP2])
							FlxTween.tween(i, {alpha: 1}, 1.5, {ease: FlxEase.quadOut});

						FlxTween.num(1, 0, 1.5, {
							ease: FlxEase.quadOut,
							onUpdate: (t) -> {
								__dsModSetValue("alpha", t.value, 1);
							}
						});
					}
				case 'Rapping Pan':
					final pos = __dsCharCamPos(game.boyfriend);
					final stepTime = Conductor.stepCrotchet / 1000;
					game.isCameraOnForcedPos = true;

					FlxTween.cancelTweensOf(game.camFollow);

					var data = v2.split(', ');

					final whateverTime = stepTime * data[1];

					switch (data[0]) {
						case 'up':
							__dsSnapCam(pos.x, pos.y - 150);

							FlxTween.tween(game.camFollow, {y: pos.y}, whateverTime);
						case 'left':
							__dsSnapCam(pos.x - 150, pos.y);

							FlxTween.tween(game.camFollow, {x: pos.x}, whateverTime);
						case 'right':
							__dsSnapCam(pos.x + 150, pos.y);

							FlxTween.tween(game.camFollow, {x: pos.x}, whateverTime);
					}

				case 'Rapping Bounce':
					                        
					bouncing = !bouncing;
				case 'cam gf':
					final pos = __dsCharCamPos(game.gf);
					game.isCameraOnForcedPos = false;

					if (v2 == 'snap') __dsSnapCam(pos.x, pos.y + 115, true); else game.camFollow.setPosition(pos.x, pos.y + 115);
				case 'die':
					game.isCameraOnForcedPos = false;
				case 'Owner':
					final field = __dsField(0);

					switch (v2) {
						case 'bf':
							field.owner = game.boyfriend;
							field.singers = [game.boyfriend];
						case 'gf':
							field.owner = game.gf;
							field.singers = [game.gf];
						case 'duet':
							field.owner = game.boyfriend;
							field.singers = [game.boyfriend, game.gf];
					}
			}
	}
}

var colors = [0xFFC24B99, 0xFF00FFFF, 0xFF12FA05, 0xFFF9393F];
var colorInd = -1;
var dir = 1;
var add = 0;

function onBeatHit() {
	if (isFlashing) {
		colorInd += 1;
		if (colorInd > 3)
			colorInd = 0;

		flash.color = colors[colorInd];
		flash.alpha = 1;
	}
}

var t = 0;

function onUpdate(elapsed) {
	flash.alpha = FlxMath.lerp(flash.alpha, 0, FlxMath.bound(0, 1, elapsed * 2));
	truckLights.alpha = FlxMath.lerp(flash.alpha, 0, FlxMath.bound(0, 1, elapsed * 5));

	if (cutscene && skipTxt != null) {
		if (FlxG.keys.justPressed.SPACE) {
			endCutscene();
		}
	}

	if (bouncing) {
		final pos = __dsCharCamPos(game.boyfriend);

		t += elapsed * (Conductor.stepCrotchet) / 16;

		var amplitudeY:Float = 90;               
		var amplitudeX:Float = 55;                 

		game.camFollow.y = pos.y + Math.abs(Math.sin(t)) * -amplitudeY;
		game.camFollow.x = pos.x + Math.cos(t) * amplitudeX;

		game.camHUD.y = (Math.abs(Math.sin(t)) * -15);
	} else
		game.camHUD.y = 0;
}

