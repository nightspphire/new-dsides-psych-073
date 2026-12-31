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



var platform:FlxSprite;
var lava:FlxSprite;

var lavaShader = __dsNewShader('heat');
lavaShader.setFloat('force', 0.4);

var teleporters = [];
var circles = [];
var bg2 = [];

final doIntro = true;
game.skipCountdown = true;

var silhouette = __dsNewShader('silhouette');

function onCreate()
{try {
	var sky1 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/clouds'));
	sky1.scrollFactor.set(0.2,0.2);
	sky1.screenCenter();
	sky1.alpha = 0.925;

	var sky2 = new FlxSprite().makeGraphic(sky1.width, sky1.height, 0xFF310000);
	sky2.scrollFactor.set(0.2,0.2);
	sky2.screenCenter();

	add(sky2);

	ifuCore = new FlxSprite(0,-480);
	ifuCore.frames = (Paths.getSparrowAtlas('backgrounds/crunchin/legacy/ifunnycore'));
	ifuCore.animation.addByPrefix("idle", "idle", 24, true);
	ifuCore.animation.play('idle');
	ifuCore.scrollFactor.set(0.1,0.1);
	add(ifuCore);

	add(sky1);

	bgIfu = new FlxSprite();
	bgIfu.frames = (Paths.getSparrowAtlas('backgrounds/crunchin/legacy/Background_Ifu'));
	bgIfu.animation.addByPrefix('idle', 'Background Face', 24, true);
	bgIfu.animation.addByPrefix('tele', 'Tele', 24, false);
	bgIfu.animation.play('idle');
	bgIfu.setScale(0.66,0.66);
	bgIfu.scrollFactor.set(0.11,0.11);
	bgIfu.centerOnObject(ifuCore);
	bgIfu.y += 110;
	add(bgIfu);

	var add1 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/add'));
	add1.scrollFactor.set(0.2,0.2);
	add1.screenCenter();
	add1.blend = 0;
	add(add1);

	if(!ClientPrefs.data.lowQuality){
		pillar1 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/pillar1'));
		pillar1.scrollFactor.set(0.225, 0.225);
		pillar1.screenCenter();
		add(pillar1);
	}

	var mountains = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/mountains'));
	mountains.scrollFactor.set(0.32,0.32);
	mountains.screenCenter();
	add(mountains);

	if(!ClientPrefs.data.lowQuality){
		pillar2 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/pillar2'));
		pillar2.scrollFactor.set(0.35, 0.35);
		pillar2.screenCenter();
		add(pillar2);

		idi_small = new FlxSprite();
		__dsLoadAtlas(idi_small, 'backgrounds/crunchin/legacy/idi');
		idi_small.setPosition(1100, 0);
		idi_small.animation.addByPrefix("idi", 'idismallfull', 16, false);
		__dsPlayAnim(idi_small, 'idi');
		idi_small.alpha = 0;
		idi_small.setScale(1.6, 1.6);
		idi_small.scrollFactor.set(0.4,0.4);
		add(idi_small);	
	}
	
	black = new FlxSprite().makeGraphic(FlxG.width * 3, FlxG.height * 3, FlxColor.BLACK);
	black.scrollFactor.set();
	black.screenCenter();
	black.alpha = 0;
	add(black);

	lava = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/lava'));
	lava.scrollFactor.set(0.45,0.5);
	lava.screenCenter();
	lava.y += lava.height + 20; 
	if(ClientPrefs.data.shaders && !ClientPrefs.data.lowQuality) lava.shader = lavaShader;
	add(lava);

	var cave = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/cave'));
	cave.scrollFactor.set(0.5,0.5);
	cave.screenCenter();
	add(cave);

	if(!ClientPrefs.data.lowQuality){
		toaster = new FlxSprite();
		toaster.frames = (Paths.getSparrowAtlas('backgrounds/crunchin/legacy/legacy_animated_assets'));
		toaster.setPosition(-600, 680);
		toaster.angle = -120;
		toaster.animation.addByPrefix("toaster", 'Toast Pop Out', 24, false);
		toaster.scale.set(0.7, 0.7);
		toaster.scrollFactor.set(0.54,0.54);
		add(toaster);

		pillar3 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/pillar3'));
		pillar3.scrollFactor.set(0.55, 0.55);
		pillar3.screenCenter();
		pillar3.scale.set(1.2, 1);
		add(pillar3);

		imp_group = __dsNewTypedGroup();
		add(imp_group);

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

			face.setScale(sizes[i - 1], sizes[i - 1]);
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

			add(face);
			add(circle);

			circle.alpha = face.alpha = 0;
			__dsSetZ(circle, i >= 4 ? 9999 : 0); __dsSetZ(face, i >= 4 ? 9999 : 0);
		}

		idi_medium = new FlxSprite();
		__dsLoadAtlas(idi_medium, 'backgrounds/crunchin/legacy/idi');
		idi_medium.setPosition(-1200, -450);
		idi_medium.animation.addByPrefix("idi", 'idimeidumfull', 24, false);
		__dsPlayAnim(idi_medium, 'idi');
		idi_medium.setScale(1.4, 1.4);
		idi_medium.scrollFactor.set(0.58,0.58);
		idi_medium.alpha = 0;

		idi_big = new FlxSprite();
		__dsLoadAtlas(idi_big, 'backgrounds/crunchin/legacy/idi');
		idi_big.setPosition(500, -700);
		idi_big.ID = 1;

		idi_big2 = new FlxSprite();
		__dsLoadAtlas(idi_big2, 'backgrounds/crunchin/legacy/idi');
		idi_big2.setPosition(-300, -100);
		idi_big2.ID = 2;

		idi_big3 = new FlxSprite();
		__dsLoadAtlas(idi_big3, 'backgrounds/crunchin/legacy/idi');
		idi_big3.setPosition(700, -320);
		idi_big3.ID = 3;

		for(i in [idi_big, idi_big2, idi_big3]){
			i.animation.addByPrefix("idi", 'idibig' + i.ID, 16, false);
			__dsPlayAnim(i, 'idi');
			i.setScale(0.8, 0.8);
			__dsSetZ(i, 100);
			i.scrollFactor.set();
			i.alpha = 0;
			i.camera = game.camHUD;
			add(i);
		}
	}

	var cobson = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/cobson'));
	cobson.scrollFactor.set(0.5125,0.5125);
	cobson.screenCenter();
	cobson.y -= 500;
	add(cobson);

	if(!ClientPrefs.data.lowQuality)	add(idi_medium);

	platform = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/platform'));
	platform.setScale(1.2,1.2);
	__dsSetZ(platform, 1);
	add(platform);
	__dsSetZ(game.boyfriendGroup, 2);

	add2 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/add2'));
	add2.scrollFactor.set(0.2,0.2);
	add2.screenCenter();
	add2.blend = 0;
	__dsSetZ(add2, 999);
	add(add2);

	fucker1 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/end/bg'));
	fucker1.scrollFactor.set(0.3,0.3);
	fucker1.screenCenter();
	fucker1.x -= 60;
	add(fucker1);

	black_bg = new FlxSprite(-FlxG.width * 1.5, -FlxG.height * 1.5).makeGraphic(FlxG.width * 6, FlxG.height * 4, FlxColor.RED);
	black_bg.alpha = 0;
	add(black_bg);

	final scale = 2.0;

	fatty = new Character(0,-100,'ifu_big');

	dress = new FlxSprite(fatty.x - 500, fatty.y + 750);
	dress.frames = Paths.getSparrowAtlas('backgrounds/crunchin/legacy/end/fat');
	dress.animation.addByPrefix('idle', 'Dress', 24, true);
	dress.animation.play('idle');
	dress.setScale(scale,scale);

	                                                      
	palm = new Character(fatty.x + 880, fatty.y + 390, 'fingers');
	__dsPlayAnim(palm, 'palm', true);
	__dsNoop((anim, frame)->{
		if(anim == 'palm close' && frame == 11) game.boyfriendGroup.visible = false;
	});

	spotlight = new FlxSprite(palm.x + 30, palm.y - 800).loadGraphic(Paths.image('backgrounds/crunchin/legacy/end/spotlight'));
	spotlight.scrollFactor.set(1, -0.05);
	__dsSetZ(spotlight, 5);
	spotlight.blend = 0;

	                                                      
	fingers = new Character(palm.x - 90, palm.y + 300, 'fingers');
	__dsPlayAnim(fingers, 'fingers', true);
	__dsSetZ(fingers, 6);

	add(dress);
	add(fatty);
	add(palm);
	add(spotlight);
	add(fingers);

	fatty.x += 415;
	fatty.y += 190;

	fucker2 = new FlxSprite().loadGraphic(Paths.image('backgrounds/crunchin/legacy/end/overlay'));
	__dsSetZ(fucker2, 999);
	fucker2.screenCenter();
	fucker2.scrollFactor.set(0,1);
	add(fucker2);

	for(i in [black_bg, fatty, dress, palm, spotlight, fingers, fucker1, fucker2])
	{
		i.visible = false;
		bg2.push(i);
	}
	vig = new FlxSprite().loadGraphic(Paths.image("vignette"));
	vig.color = FlxColor.BLACK;
	vig.camera = game.camOther;
	add(vig);

	fx = new FlxSprite().makeGraphic(1280*3,720*3,0xFFf7b783);
	fx.screenCenter();
	fx.scrollFactor.set();
	fx.blend = 0;
	__dsSetZ(fx, 999);
	fx.alpha = 0;
	add(fx);

	if(!ClientPrefs.data.lowQuality){
		for(i in [pillar1, pillar2, pillar3]) i.y += i.height;
	
		idi_chudlings = new Character(-100, -170, 'idi_chudlings');
		idi_chudlings.camera = game.camOther;
		idi_chudlings.alpha = 0;
		add(idi_chudlings);
	
	}

	game.camOther.crossCameraBlending = true;
} catch(__dsErr:Dynamic) { trace("__ds onCreate error: " + __dsErr); }}

var cutscene:FunkinVideoSprite;

function onCreatePost()
{
	__dsInitScript('data/scripts/achievements/Misc');
	__dsInitScript('data/scripts/crunchin_hud');

	game.gfGroup.scrollFactor.set(0.4, 0.4);
	game.gfGroup.visible = false;

	platform.centerOnObject(game.boyfriend);
	platform.x += 45;
	platform.y += platform.height*1.1;

	if(ClientPrefs.data.shaders && !ClientPrefs.data.lowQuality)
	{
		var rim1 = new DropShadowShader();
		rim1.color = 0xFFde5a00;
		rim1.distance = 50;
		rim1.angle = -90;
		rim1.attachedSprite = game.members[0];
		rim1.antialiasAmt = 3;

		var rim2 = new DropShadowShader();
		rim2.color = 0xFFde5a00;
		rim2.distance = 18;
		rim2.angle = -70;
		rim2.attachedSprite = game.members[0];
		rim2.threshold = 0.0;
		rim2.strength = 1.3;

		game.dad.useRenderTexture = true;
		game.dad.shader = rim2;

		game.boyfriend.useRenderTexture = true;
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
			for(item in [iconP1, iconP2, healthBar, scoreTxt]) FlxTween.tween(item, {y: item.y - 170}, 2, {ease: FlxEase.sineInOut});
			for(item in [timeBar, timeTxt]) FlxTween.tween(item, {y: item.y + 170}, 2, {ease: FlxEase.sineInOut});
			if (ClientPrefs.data.downScroll)
			{
				for(item in [iconP1, iconP2, healthBar, scoreTxt]) FlxTween.tween(item, {y: item.y + 170}, 2, {ease: FlxEase.sineInOut});
				for(item in [timeBar, timeTxt]) FlxTween.tween(item, {y: item.y - 170}, 2, {ease: FlxEase.sineInOut});
			}
		});
		add(cutscene);

		                    
		add2.alpha = 0.5;
		black.alpha = 0.975;

		__dsModFuncOnce(0, ()->{
			__dsSnapCam(__dsCharCamPos(game.dad).x - 110, __dsCharCamPos(game.dad).y - 300, true);
			game.camGame.zoom = game.defaultCamZoom = 0.6;
			__dsVideoPlay(cutscene);

			toaster.velocity.set(-75, -7);
			toaster.angularVelocity = 20;

			FlxTween.tween(game.camFollow, {y: __dsCharCamPos(game.dad).y}, 15, {ease: FlxEase.quartOut});
		});

		__dsModFuncOnce(54, ()->{
			FlxTween.tween(game.camHUD, {alpha: 1}, 1);
		});

		__dsModFuncOnce(64, ()->{
			FlxTween.cancelTweensOf(game.camFollow);
			FlxTween.tween(game.camFollow, {x: __dsCharCamPos(game.boyfriend).x, y: __dsCharCamPos(game.boyfriend).y}, 11, {ease: FlxEase.quartOut});

			zoomTwn(0.5125, 11, FlxEase.quartOut, () -> {});
		});

		__dsModFuncOnce(128, ()->{
			FlxTween.cancelTweensOf(game.camFollow);
			FlxTween.tween(game.camFollow, {x: __dsCharCamPos(game.dad).x, y: __dsCharCamPos(game.dad).y}, 11, {ease: FlxEase.quartOut});
		});

		__dsModFuncOnce(192, ()->{
			FlxTween.cancelTweensOf(game.camFollow);
			FlxTween.tween(game.camFollow, {x: __dsCharCamPos(game.boyfriend).x, y: __dsCharCamPos(game.boyfriend).y}, 11, {ease: FlxEase.quartOut});
		});

		__dsModFuncOnce(230, ()->{
			zoomTwn(0.425, 11, FlxEase.quartOut, () -> {});
			FlxTween.cancelTweensOf(game.camFollow);
			FlxTween.tween(game.camFollow, {x: __dsCharCamPos(game.dad).x + 350, y: __dsCharCamPos(game.dad).y}, 11, {ease: FlxEase.quartOut});			
		});

		__dsModFuncOnce(280, ()->{
			game.camGame.visible = false;
		});
	}

	__dsModFuncOnce(288, ()->{
		game.camGame.visible = true;
		shake(0.005, 7.5);

		FlxTween.cancelTweensOf(game.camGame);
		game.camGame.zoom = 0.9;
		game.defaultCamZoom = 0.4125;

		fx.alpha = 1;
		FlxTween.tween(fx, {alpha: 0}, 1.8);

		vig.color = 0xFFde5a00;
		vig.blend = 11;

		black.alpha = 0;
		add2.alpha = 1;
		game.isCameraOnForcedPos = false;

		if(!ClientPrefs.data.lowQuality)
			FlxTween.tween(pillar1, {y: pillar1.y - pillar1.height}, 7.5);
	});

	__dsModFuncOnce(576, ()->{
		cameraSpeed = 12;
		game.camGame.zoom = game.defaultCamZoom = 0.8;
	});

	__dsModFuncOnce(579, ()->{
		cameraSpeed = 1;
		game.defaultCamZoom = 0.45;

		fx.alpha = 0.6;
		FlxTween.tween(fx, {alpha: 0}, 1.8);

		shake(0.005, 7.5);
		if(!ClientPrefs.data.lowQuality)
			FlxTween.tween(pillar2, {y: pillar2.y - pillar2.height}, 7.5);
	});

	__dsModFuncOnce(832, ()->{
		game.camGame.zoom += 0.4;

		fx.alpha = 0.6;
		FlxTween.tween(fx, {alpha: 0}, 1.8);

		shake(0.005, 7.5);
		if(!ClientPrefs.data.lowQuality){
			FlxTween.tween(pillar3, {y: pillar3.y - pillar3.height}, 7.5);
			FlxTween.tween(imp_group.members[0], {y: imp_group.members[0].y - FlxG.height * 2}, 3.5, {ease: FlxEase.backOut});
		}
	});

	if(!ClientPrefs.data.lowQuality){
		__dsModFuncOnce(864, ()->{
			FlxTween.tween(imp_group.members[1], {y: imp_group.members[1].y - FlxG.height * 2}, 3.5, {ease: FlxEase.backOut});
		});

		__dsModFuncOnce(912, ()->{
			FlxTween.tween(imp_group.members[2], {y: imp_group.members[2].y - FlxG.height * 2}, 3.5, {ease: FlxEase.backOut});
		});

		__dsModFuncOnce(944, ()->{
			FlxTween.tween(imp_group.members[3], {y: imp_group.members[3].y - FlxG.height * 2}, 3.5, {ease: FlxEase.backOut});
		});

		__dsModFuncOnce(1090, ()->{
			for(imp in imp_group.members){
				FlxTween.tween(imp, {y: imp.y - FlxG.height * 2.4}, FlxG.random.float(4.5, 5.5), {startDelay: FlxG.random.float(0, 0.5), ease: FlxEase.backIn});
				FlxTween.tween(imp, {x: imp.x + 1600 * (imp.flipX ? -1 : 1)}, 5.5, {startDelay: 0.5, ease: FlxEase.expoIn});
			}
		});
	}

	__dsModFuncOnce(1216, ()->{
		game.isCameraOnForcedPos = true;
		zoomTwn(0.4, 8, FlxEase.quartOut, () -> {});
		FlxTween.cancelTweensOf(game.camFollow);
		FlxTween.tween(game.camFollow, {x: __dsCharCamPos(game.dad).x + 620, y: __dsCharCamPos(game.dad).y}, 11, {ease: FlxEase.quartOut});
		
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

					FlxTween.tween(pulse, {alpha: 0}, time * 0.8, {startDelay: 0.15});
					FlxTween.tween(pulse.scale, {x: pulse.scale.x * 6, y: pulse.scale.y * 6}, time, {ease: FlxEase.quadOut});
					FlxTween.color(face, time * 0.3, FlxColor.WHITE, 0xFFFF43B9);

					final xMove = face.x + (Math.pow(-1, face.ID) * (120 * (face.scale.x / 2)));
					final yMove = face.y - (Math.pow(-1, face.ID) * (130 * (face.scale.x / 2)));

					FlxTween.tween(face, {x: xMove, y: yMove}, time, {ease: FlxEase.cubeOut, onUpdate: ()->{
						pulse.centerOnObject(face);
					}});

					FlxTween.tween(face, {alpha: ClientPrefs.data.flashing ? 1 : 0.3}, time * 0.1, {onComplete: ()->{
						FlxTween.tween(face, {alpha: 0}, time * 0.7);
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

		FlxTween.tween(game.gfGroup, {y: game.gfGroup.y - 350}, 1.5, {ease: FlxEase.quadInOut});
		FlxTween.tween(game.gfGroup, {x: game.gfGroup.x - 130}, 0.9, {startDelay: 0.45, ease: FlxEase.quadInOut});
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

		FlxTween.tween(game.camHUD, {alpha: 0}, 0.4);
		FlxTween.tween(game.camHUD, {alpha: 1}, 0.4, {startDelay: 2.0});

		game.camGame.zoom = game.defaultCamZoom = 0.7;
		game.camGame.bgColor = FlxColor.RED;
		__dsSnapCam(__dsCharCamPos(game.dad).x - 180, __dsCharCamPos(game.dad).y);
		for(i in game.members) if(i != null && i.visible != null)
			i.visible = false;

		game.dadGroup.visible = true;

		FlxTween.tween(game.dad, {alpha: 0}, 0.65, {startDelay: 1.6});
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
}
function onEvent(name, v1, v2)
{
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
}

function zoomTwn(zoom:Float, time:Float, ease:FlxEase, complete:Void->Void = null) {
	FlxTween.tween(game.camGame, {zoom: zoom}, time, {
		ease: ease,
		onUpdate: (t) -> {
			game.defaultCamZoom = game.camGame.zoom;
		},
		onComplete: complete
	});
}

final fade = 0.1;
var shakeTime:Float = 0;
var shakeAmount:Float = 0;

function shake(amnt:Float, time:Float) {
	shakeTime = time;
	shakeAmount = amnt;
}

var e = 0;
function onUpdate(elapsed)
{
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
}

function onSectionHit()
{
	if(curSection % 2 == 0)
	{
		                                                 
		for(i in 0...4)
			FlxTween.num(__dsModGetValue('xmod$i', 1), FlxG.random.float(0.6, 2.7), 2, {ease: FlxEase.quadInOut, onUpdate: (t)->{__dsModSetValue('xmod$i', t.value, 1);}});
	}
}

function onBeatHit()
{
	fatty.onBeatHit(curBeat);
}
