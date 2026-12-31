// Converted from NightmareVision HScript for Psych Engine 0.7.3
import openfl.filters.ShaderFilter;
import openfl.filters.BlurFilter;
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

var lights = null;
var overlay3 = null;
var cyclops = null;
var alucard = null;
var nene = null;
var darnell = null;
var overlay2 = null;
var scene = null;
var cars = null;
var blur = null;






var bgX:Int = -800;
var bgY:Int = -500;
var bg_size:Float = 1.4;
var bg_string:String = 'backgrounds/week3/week3';
var dark = PlayState.SONG.song.toLowerCase() == 'blammed';

function makeStageSprite(x, y, name, path) {
	var sprite = new FlxSprite(x, y);
	__dsSetFrames(sprite, Paths.getSparrowAtlas(path));
	sprite.animation.addByPrefix(name, name, 24, false);
	sprite.animation.play(name);

	return sprite;
}

function onCreate() {try {
	if (dark)
		bg_string = 'backgrounds/week3/week3dark';

	var sky = makeStageSprite(bgX, bgY, 'week_3sky', bg_string);
	sky.scale.set(bg_size, bg_size);
	sky.scrollFactor.set(0.1, 0.1);
	add(sky);

	var buildingsback = makeStageSprite(bgX, bgY, 'week_3buildings_2', bg_string);
	buildingsback.scale.set(bg_size, bg_size);
	buildingsback.scrollFactor.set(0.3, 0.3);
	add(buildingsback);

	var buildings = makeStageSprite(bgX, bgY, 'build_week3', bg_string);
	buildings.scale.set(bg_size, bg_size);
	buildings.scrollFactor.set(0.4, 0.4);
	add(buildings);

	var streets = makeStageSprite(bgX, bgY - (dark ? -200 : 100), 'week_3streets', bg_string);
	streets.scale.set(bg_size, bg_size);
	streets.scrollFactor.set(0.65, 0.65);
	add(streets);

	lights = makeStageSprite(bgX, bgY + 59, 'week_3lights', bg_string);
	lights.scale.set(bg_size, bg_size);
	lights.scrollFactor.set(0.9, 0.9);
	add(lights);

	if(dark){
		overlay3 = new FlxSprite(-500, -600).loadGraphic(Paths.image('backgrounds/week3/purple_mult2'));
		overlay3.scrollFactor.set();
		overlay3.setGraphicSize(2400, 2000);
		overlay3.updateHitbox();
		overlay3.blend = 0;
		overlay3.alpha = 0;
		add(overlay3);
	}


	var floor = makeStageSprite(bgX, lights.y + (dark ? 835 : -65), 'week_3floor', bg_string);
	floor.scale.set(bg_size, bg_size);
	floor.scrollFactor.set(1, 1);
	add(floor);

	var props = makeStageSprite(floor.x, floor.y - (dark ? 835 : 0), 'week_3props', bg_string);
	props.scale.set(bg_size, bg_size);
	props.scrollFactor.set(1, 1);
	add(props);

	if (ClientPrefs.data.lowQuality)
		return;

	if (PlayState.SONG.song.toLowerCase() != 'pico') {
		cyclops = new FlxSprite();
		cyclops.frames = Paths.getSparrowAtlas('backgrounds/week3/props');
		cyclops.animation.addByPrefix('idle', 'CyclopsIdle', 24, false);
		cyclops.animation.play('idle');
		add(cyclops);

		alucard = new FlxSprite();
		alucard.frames = Paths.getSparrowAtlas('backgrounds/week3/props');
		alucard.animation.addByPrefix('idle', 'AlucardIdle', 24, false);
		alucard.animation.play('idle');
		add(alucard);

		nene = new FlxSprite();
		nene.frames = Paths.getSparrowAtlas('backgrounds/week3/props');
		nene.animation.addByIndices('danceLeft', 'NeneIdle', [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13], "", 24, false);
		nene.animation.addByIndices('danceRight', 'NeneIdle', [14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27], "", 24, false);
		nene.animation.play('danceLeft');
		__dsSetZ(nene, 1);
		add(nene);

		darnell = new FlxSprite();
		darnell.frames = Paths.getSparrowAtlas('backgrounds/week3/props');
		darnell.animation.addByPrefix('idle', 'DarnellIdle', 24, false);
		darnell.animation.play('idle');
		__dsSetZ(darnell, 1);
		add(darnell);

		if (dark) {
			for (i in [cyclops, alucard, nene, darnell]) {
				i.color = 0xff7266c1;

				var rim = new DropShadowShader();
				rim.color = 0x90606059;
				rim.distance = 22;
				rim.angle = 90;
				rim.attachedSprite = i;

				i.animation.onFrameChange.add(() -> {
					rim.updateFrameInfo(i.frame);
				});

				i.shader = rim;
			}
		}
	}

	if (!dark) {
		var overlay = makeStageSprite(bgX, bgY + 50, 'week_3overlay', bg_string);
		overlay.scale.set(bg_size, bg_size);
		overlay.scrollFactor.set(1, 1);
		__dsSetZ(overlay, 999);
		overlay.blend = 9;
		add(overlay);

		__dsNoop('bf-cutscene', 0);
		__dsNoop('pico-cutscene', 1);
	} else {
		overlay = new FlxSprite().loadGraphic(Paths.image('backgrounds/week3/purple_mult'));
		overlay.camera = game.camHUD;
		overlay.setGraphicSize(1280, 720);
		overlay.updateHitbox();
		overlay.blend = 0;
		overlay.alpha = 0.125;
		add(overlay);

		overlay2 = new FlxSprite().loadGraphic(Paths.image('backgrounds/week3/purple_mult'));
		overlay2.camera = game.camHUD;
		overlay2.setGraphicSize(1280, 720);
		overlay2.updateHitbox();
		overlay2.blend = 9;
		overlay2.alpha = 0.5;
		add(overlay2);
	}

} catch(__dsErr:Dynamic) { trace("__ds onCreate error: " + __dsErr); }}

var high_shader = null;
var contrast = null;

function onCreatePost() {
	__dsInitScript('data/scripts/NoteWarning');
	__dsInitScript('data/scripts/achievements/Week_3');

	if (dark) {
		var p = [game.dadGroup, game.boyfriendGroup, game.gfGroup];
		if (!ClientPrefs.data.lowQuality) {
			p.push(nene);
			p.push(cyclops);
			p.push(alucard);
			p.push(darnell);
		}
		for (i in p)
			i.y -= 75;

		lights.y += 200;

		if (ClientPrefs.data.shaders && ClientPrefs.data.flashing && !ClientPrefs.data.lowQuality) {
			high_shader = __dsNewShader('high');
			game.camGame.addShader(high_shader);

			contrast = __dsNewShader('colorcorrection');
			contrast.setFloat('customred', 0.1);
			contrast.setFloat('customgreen', 0.1);
			contrast.setFloat('customblue', 0.1);
			contrast.setFloat('brightness', -0.1);
			contrast.setFloat('contrast', 1.0);
			contrast.setFloat('saturation', 1.0);
			game.camGame.addShader(contrast);
		}
	}

	if (dark) {
		scene = new FlxSprite();
		__dsLoadAtlas(scene, 'cutscenes/blammed');
		scene.animation.addByPrefix('idle', 'blamletters', 24, false);
		__dsPlayAnim(scene, 'idle');
		scene.visible = false;
		__dsSetZ(scene, 2);
		scene.x += 280;
		game.add(scene);

		__dsModFuncOnce(960, endCutscene);
		__dsModFuncOnce(1024, () -> {
			game.camGame.fade(FlxColor.BLACK, 2);
		});
	}

	if (ClientPrefs.data.lowQuality)
		return;

	if (PlayState.SONG.song.toLowerCase() != 'pico') {
		cyclops.setPosition(game.gf.x - 390, game.gf.y + 160);
		alucard.setPosition(game.gf.x + 820, game.gf.y + 230);

		nene.setPosition(game.gf.x - 120, game.gf.y + 240);
		darnell.setPosition(game.gf.x + 550, game.gf.y + 263);
	}
	__dsSetZ(game.boyfriendGroup, 12);
	__dsSetZ(game.dadGroup, 12);

	cars = new FlxSprite(-900, 790);
	cars.frames = Paths.getSparrowAtlas('backgrounds/week3/props');
	cars.animation.addByPrefix('idle', 'CarsAnim', 24, false);
	cars.animation.play('idle');
	cars.setGraphicSize(Std.int(cars.width * 1.2));
	cars.alpha = 0;
	cars.antialiasing = true;
	__dsSetZ(cars, 16);
	cars.flipX = true;
	add(cars);

	__dsRefreshZ(game);

	blur = new BlurFilter(0,0);
	game.camHUD.filters = [blur];

}

var blammed_lights:Bool = false;
var high_timer:Float = 0;
var high_effectiveness:Float = 0;

function onUpdate(elapsed) {
	if (ClientPrefs.data.lowQuality)
		return;

	if (dark) {
		overlay.alpha = (Conductor.songPosition / songLength) * (0.125);
		overlay2.alpha = (Conductor.songPosition / songLength) * (0.5);
	}

	blur.blurX = FlxMath.lerp(blur.blurX, blammed_lights ? 1 : 0, FlxMath.bound(elapsed * 3, 0, 1));
	blur.blurY = FlxMath.lerp(blur.blurY, blammed_lights ? 1 : 0, FlxMath.bound(elapsed * 3, 0, 1));
	
	if (high_shader != null) {
		high_timer = Conductor.songPosition / 1000;

		high_shader.setFloat('iTime', high_timer);
		high_shader.setFloat('effectiveness', high_effectiveness);

		if (ClientPrefs.data.flashing) {
			high_effectiveness = FlxMath.lerp(high_effectiveness, blammed_lights ? 0.1 : 0, FlxMath.bound(elapsed * 3, 0, 1));
		}
	}
}

function endCutscene() {
	for (i in game.members)
		i.visible = false;

	game.camHUD.visible = false;

	changeCharacter('bf-cutscene', 0);
	__dsPlayAnim(game.boyfriend, 'bf', true);
	game.boyfriend.specialAnim = true;

	changeCharacter('pico-cutscene', 1);
	__dsPlayAnim(game.dad, 'pico', true);
	game.dad.specialAnim = true;

	game.dadGroup.visible = true;
	game.boyfriendGroup.visible = true;

	scene.visible = true;
	__dsPlayAnim(scene, 'idle', true);

	__dsSnapCam(845, 500, true);

	__dsWait(1.6, () -> {
		game.camFollow.x += 45;
	});

	game.camZooming = false;
	FlxTween.tween(game.camGame, {zoom: 0.65}, 0.325, {ease: FlxEase.bounceOut});

}

var car_beat_to_drive_on:Int = FlxG.random.int(16, 26);
var car_sound:FlxSound;
var canDrive:Bool = true;

function car_drive(local_curBeat) {
	if (ClientPrefs.data.lowQuality)
		return;

	if (canDrive) {
		canDrive = false;
		car_sound = FlxG.sound.play(Paths.sound('policecarslol'));
		__dsVideoPlay(car_sound);

		__dsWait(1.53, () -> {
			__dsPlayAnimForDuration(game.gf, 'hairBlow', 0.6);
			game.gf.skipDance = true;

			__dsWait(0.6, () -> {
				__dsPlayAnimForDuration(game.gf, 'hairFall', 0.7);
				game.gf.skipDance = false;
				game.gf.animation.finishCallback = function(hairfall:String) {
					canDrive = true;
					game.gf.animation.finishCallback = function(hairfall:String) {}
				}
			});

			cars.alpha = 1;
			cars.animation.play('idle');
			car_beat_to_drive_on = local_curBeat + 4 + FlxG.random.int(25, 45);
		});
	}
}

function onPause() {
	if (car_sound != null)
		car_sound.pause();
}

function onResume() {
	if (car_sound != null)
		car_sound.resume();
}

function onBeatHit() {
	if (ClientPrefs.data.lowQuality)
		return;

	car_drive(curBeat);

	if (PlayState.SONG.song.toLowerCase() != 'pico') {
		if (nene.animation.curAnim.name == 'danceLeft')
			nene.animation.play('danceRight', true);
		else
			nene.animation.play('danceLeft', true);

		if (curBeat % 2 == 0) {
			for (char in [alucard, cyclops, darnell])
				char.animation.play('idle');
		}

		if (blammed_lights && overlay3 != null) {
			blammed_light();
		}
	}
}

function opponentNoteHit(note) {
	switch (note.noteType) {
		case 'GunshotNote':
			__dsPlayAnim(game.dad, 'shoot', true);
			game.dad.specialAnim = true;
		case 'ReloadNote':
			__dsPlayAnim(game.dad, 'singRELOAD', true);
			game.dad.specialAnim = true;

			__dsWatchAnim(game.dad, true, () -> {
				__dsPlayAnim(game.dad, 'singRELOAD', true);
				game.dad.specialAnim = true;
			});
	}
}

function onEvent(eventName, value1, value2) {
	switch (eventName) {
		case 'Song Events':
			if (ClientPrefs.data.lowQuality)
				return;

			switch (value1) {
				case 'Blammed Lights':
					if (!ClientPrefs.data.flashing)
						return;

					blammed_light();
					blammed_lights = !blammed_lights;
			}
		case 'Play Animation':
			if (value1 == 'burp') {
				__dsWatchAnim(game.dad, true, () -> {
					__dsPlayAnim(game.dad, 'shit', true);
					game.dad.specialAnim = true;
					game.dad.skipDance = true;
				});
			}
	}
}

var cT:FlxTween = null;
function blammed_light() {
	if (overlay3 == null)
		return;
	FlxTween.cancelTweensOf(overlay3);
	overlay3.alpha = 0.9;
	FlxTween.tween(overlay3, {alpha: 0}, 0.625);

	high_effectiveness += 0.15;

	blur.blurX += 3;
	blur.blurY += 3;

	if(contrast != null){
		if(cT != null){
			cT.cancel();
			cT = null;
		}

		cT = FlxTween.num(1.56, 1, 0.3, {onUpdate: (t)->{
			contrast.setFloat('contrast', t.value);
		}});
	}
}

var gameovervoiceline:FlxSound;

function deathAnimStart() {
	FlxTween.tween(FlxG.sound.music, {volume: 0.5}, 0.2);
	__dsWait(0.2, () -> {
		gameovervoiceline = FlxG.sound.play(Paths.sound('gameoverlines/pico/pico_line_' + FlxG.random.int(1, 10)));
		__dsVideoPlay(gameovervoiceline);
		gameovervoiceline.onComplete = end_voiceline;
	});
}

function onGameOverCancel() {
	if (gameovervoiceline != null)
		gameovervoiceline.stop();

	FlxTween.cancelTweensOf(FlxG.sound.music);
	FlxG.sound.music.volume = 1;

	return Function_Continue;
}

function end_voiceline() {
	FlxTween.tween(FlxG.sound.music, {volume: 1}, 0.2);
}

