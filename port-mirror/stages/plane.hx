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
import flixel.group.FlxTypedGroup;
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







var bgDoods = [];
var colorcorrection = __dsNewShader('colorcorrection');
var distort = __dsNewShader('distortion');
var totalElapsed:Float = 0;
var rim = new DropShadowShader();

var henchmenIntro:Bopper;
var henchmen:Bopper;
var bgHenchmen:FlxTypedGroup;
var henchmenMoving:Bool = curSong != 'satin-panties';
var moveEase:Float = 1;

var frontDoods = new FlxSprite();
var frontPlane:FlxSprite;
var clouds = [];
var fireworks = [];
var canFirework = true;
var rims = [];
var bgbros = [];

final curSong = Paths.formatToSongPath(PlayState.SONG.song);

final dark = curSong == 'm.i.l.f';
                     
final darkPrefix = dark ? 'dark/' : 'light/';
final offsetDancers = curSong == 'awooga' || curSong == 'satin-panties';
final OVERLAYCOLORS = [FlxColor.fromRGB(248, 69, 88, 0.3), FlxColor.fromRGB(94, 71, 197, 0.3)];

function fromHenchmen():Bopper
{
	var henchmen = new FlxSprite();
	__dsLoadAtlas(henchmen, 'backgrounds/week4/henchmen');

	return henchmen;
}

function onCreate()
{try {
	if(ClientPrefs.data.shaders){
		game.camGame.addShader(colorcorrection);
		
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
	add(sky);
	
	cloudSky = new FlxSprite().loadGraphic(Paths.image(("backgrounds/week4/" + (darkPrefix) + "cloud_sky")));
	cloudSky.scrollFactor.set(0.225, 0.225);
	cloudSky.screenCenter();
	cloudSky.y -= (cloudSky.height) / 2;
	__dsSetZ(cloudSky, -7);
	add(cloudSky);
	
	cloudBack = new FlxSprite().loadGraphic(Paths.image(("backgrounds/week4/" + (darkPrefix) + "cloud_back")));
	cloudBack.scrollFactor.set(0.15, 0.15);
	cloudBack.screenCenter();
	cloudBack.y -= (cloudBack.height) / 4;
	__dsSetZ(cloudBack, -5);
	add(cloudBack);
	
	cloud4 = __dsNewBackdrop(Paths.image('backgrounds/week4/cloud'), 1, 0);
	cloud4.scrollFactor.set(0.1, 0.4);
	cloud4.y = -80;
	cloud4.scale.set(3, 2);
	cloud4.blend = 0;
	cloud4.alpha = 0.2;
	cloud4.color = 0xffFFABB8;
	cloud4.velocity.x = 3000;
	cloud4.y += 200;
	add(cloud4);
	
	if (!dark)
	{
		sun = new FlxSprite().loadGraphic(Paths.image('backgrounds/week4/sun'));
		sun.scrollFactor.set(0.125, 0.125);
		sun.screenCenter();
		sun.y += 50;
		__dsSetZ(sun, -4);
		add(sun);
	}
	
	cloudFront = new FlxSprite().loadGraphic(Paths.image(("backgrounds/week4/" + (darkPrefix) + "cloud_front")));
	cloudFront.scrollFactor.set(0.35, 0.35);
	cloudFront.screenCenter();
	__dsSetZ(cloudFront, -4);
	add(cloudFront);

	if (!ClientPrefs.data.lowQuality) {
			bgHenchmen = __dsNewGroup(825, -40);
		bgHenchmen.scrollFactor.set(0.2, 0.175);
		add(bgHenchmen);

		seat = fromHenchmen();
		seat.setPosition(seat.x + 75, seat.y - 70);
		seat.animation.addByPrefix('idle', 'SpeakerSeatBACK', 24, false);
		__dsPlayAnim(seat, 'idle');
		seat.setScale(0.5,0.5);
		bgHenchmen.add(seat);

		speakers = fromHenchmen();
		speakers.animation.addByPrefix("idle", "HenchmenBoomBoxBACK", 24, false);
		__dsPlayAnim(speakers, 'idle');
		speakers.setScale(0.5, 0.5);
		bgHenchmen.add(speakers);
		bgDoods.push(speakers);

		henchmen = fromHenchmen();
		henchmen.setPosition(henchmen.x + 50, henchmen.y - 130);
		__dsAddAnimByIndices(henchmen, offsetDancers ? 'danceLeft' : 'danceRight', 'DJHENCHMENIDLE', [0, 1, 2, 3, 4], 24, false);
		__dsAddAnimByIndices(henchmen, offsetDancers ? 'danceRight' : 'danceLeft', 'DJHENCHMENIDLE', [5, 6, 7, 8, 9], 24, false);
		henchmen.animation.addByPrefix('ending', 'DJHENCHMENENDING', 24, false);
		henchmen.setScale(0.75, 0.75);
		bgHenchmen.add(henchmen);
		bgDoods.push(henchmen);

		screen = fromHenchmen();
		screen.setPosition(screen.x + 137.5, screen.x + 65);
		screen.animation.addByPrefix("idle", 'JUMBOTRON', 24, true);
		__dsPlayAnim(screen, 'idle');
		screen.setScale(0.5,0.5);
		bgHenchmen.add(screen);
		
		for(i in bgHenchmen.members)
			if(i != screen) i.color = dark ? 0xFF885dc9 : FlxColor.WHITE;

		bgHenchmen.setPosition(825,-40);

		bgPlane = __dsSetFrames(new FlxSprite(200, 250), Paths.getSparrowAtlas('backgrounds/week4/bgPlane'));
		bgPlane.animation.addByPrefix('fuck', 'BG limo PINK', 20, true);
		bgPlane.animation.play('fuck');
		bgPlane.scrollFactor.set(0.3, 0.25);
		                       
		bgPlane.color = dark ? 0xFF5E47C5 : FlxColor.WHITE;
		add(bgPlane);

		final doodCount = 4;
		
		for (i in 0...doodCount)
		{
			final id = ((i + 1) % 2 == 0 ? '2' : '1');
			
			var dood = new FlxSprite();
			dood.frames = (Paths.getSparrowAtlas("backgrounds/week4/back henchmen"));
			__dsAddAnimByIndices(dood, offsetDancers ? 'danceLeft' : 'danceRight', 'HenchmanIdle' + id, [0, 1, 2, 3, 4], 24, false);
			__dsAddAnimByIndices(dood, offsetDancers ? 'danceRight' : 'danceLeft', 'HenchmanIdle' + id, [5, 6, 7, 8, 9], 24, false);
			dood.animation.addByPrefix("oh", "HenchmanOh" + id, 24, false);
			__dsAddAnimByIndices(dood, "oh-loop", "HenchmanOh" + id, [2,3,4,5], 24, true);
			__dsAddOffset(dood, "oh", -10, -45);
			__dsAddOffset(dood, "oh-loop", -10, -45);
			__dsPlayAnim(dood, 'danceLeft');
			dood.danceEveryNumBeats = 2;
			dood.scrollFactor.set(bgPlane.scrollFactor.x, bgPlane.scrollFactor.y);
			dood.setPosition(bgPlane.x + 400 + (350 * i), bgPlane.y - (id == '1' ? 310 : 360));
			dood.color = dark ? 0xffd396ff : 0xffFF96AD;
			dood.useRenderTexture = true;
			add(dood);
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
			add(cloud3);
		}

		if (songName.toLowerCase() == 'satin panties')
		{
			bgHenchmen.x -= 45;
			bgHenchmen.y -= 800;
			henchmenMoving = false;
			
			henchmenIntro = new FlxSprite(450, -700);
			__dsLoadAtlas(henchmenIntro, 'backgrounds/week4/henchmen');
			henchmenIntro.animation.addByPrefix('intro', 'INTRO', 24, false);
			__dsPlayAnim(henchmenIntro, 'intro');
			henchmenIntro.pauseAnim();
			add(henchmenIntro);

			henchmenIntro.y += 500;

			__dsNoop((anim, frame)->{
				switch(frame){
					case 185:
						FlxTween.tween(henchmenIntro, {y: henchmenIntro.y - 900}, 2, {ease: FlxEase.backIn, onComplete: ()->{
							FlxTween.tween(bgHenchmen, {x: 825, y: -40}, 2.4, {ease: FlxEase.quadIn, onComplete: ()->{
								henchmenMoving = true;
								FlxTween.num(0.7, 1.0, 1.5, {onUpdate: (t)->{moveEase = t.value;}});
							}});
						}});
						for(i in [game.dad, game.gf, game.boyfriend, frontPlane, frontDoods])
							FlxTween.tween(i, {y: i.y - 450}, 1.5, {ease: FlxEase.circOut});

						FlxTween.tween(game.camGame, {zoom: 0.6}, 1.5, {ease: FlxEase.backInOut});
						FlxTween.tween(game.camFollow, {y: game.camFollow.y + 450}, 1.7, {ease: FlxEase.circOut, onComplete: ()->{game.isCameraOnForcedPos = false;}});
				}
			});

			__dsWatchAnim(henchmenIntro, false, (anim)->{
				henchmenIntro.visible = false;
			});

			henchmenIntro.color = 0xFFebbccf;
			henchmenIntro.useRenderTexture = true;
			
			if(ClientPrefs.data.shaders){
				var rim = new DropShadowShader();
				rim.color = 0xffFF5500;
				rim.distance = 10;
				rim.attachedSprite = game.members[0];
				rim.angle = 90;
				rim.uFrameBounds.value = [-0.2, -0.9, 2, 2];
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
				firework.setScale(1.5,1.5);
				firework.x += -200 + (500 * i);
				firework.y += 30;
				firework.scrollFactor.set(0.3, 0.3);
				firework.visible = false;
				add(firework);
				fireworks.push(firework);

				__dsWatchAnim(firework, false, (anim)->{
					if(anim != 'start')
						firework.visible = false;
				});
				__dsNoop((anim, frame)->{
					switch(anim)
					{
						case 'start':
							switch(frame)
							{
								case 0:
									firework.y = 800;
								case 5:
									FlxTween.tween(firework, {y: -75}, 0.5);
							}
					}
				});
			}
		}
	}

	frontPlane = __dsLoadAtlas(new FlxSprite(-640, 650), 'backgrounds/week4/frontPlane');
	frontPlane.animation.addByPrefix('idle', 'Henchmen/limoDrive', 20, true);
	__dsPlayAnim(frontPlane, 'idle');
	add(frontPlane);

	frontDoods = new Character(520, -70, 'henchmen');
	add(frontDoods);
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
	add(cloud1);
	
	cloud2 = __dsNewBackdrop(Paths.image('backgrounds/week4/cloud'), 1, 0);
	cloud2.scrollFactor.set(0.45, 1);
	__dsSetZ(cloud2, 999);
	cloud2.y = 700;
	cloud2.scale.set(3.7, 2.7);
	cloud2.blend = 0;
	cloud2.color = 0xff73271E;
	cloud2.velocity.x = 20005;
	cloud2.alpha = 0.3;
	add(cloud2);
	
	clouds = [cloud1, cloud2];
	
	overlayLight = new FlxSprite().makeGraphic(1280 / 0.5, 720 / 0.5, FlxColor.WHITE);
	overlayLight.scrollFactor.set();
	overlayLight.screenCenter();
	__dsSetZ(overlayLight, 999);
	overlayLight.blend = 10;
	overlayLight.color = OVERLAYCOLORS[0];
	overlayLight.alpha = dark ? 0 : 0.3;
	add(overlayLight);
		
	overlayDark = new FlxSprite().makeGraphic(1280 / 0.5, 720 / 0.5, FlxColor.WHITE);
	overlayDark.scrollFactor.set();
	overlayDark.screenCenter();
	__dsSetZ(overlayDark, 999);
	overlayDark.blend = 10;
	overlayDark.color = OVERLAYCOLORS[1];
	overlayDark.alpha = dark ? 0.3 : 0.0;
	add(overlayDark);


	for (i in bgDoods)
		__dsDance(i);

	if (songName.toLowerCase() == 'satin panties' || songName.toLowerCase() == 'awooga')
	{
		game.skipCountdown = true;
		countdownDelay = 0.9;
	}
	
	if (songName.toLowerCase() == 'awooga') makeAwoogaFade();
	
	if (dark)
	{
		cloud4.velocity.x = 2200;
		
		cloudBack.y -= 100;
	}
	
	holdSubdivisions = ClientPrefs.data.lowQuality ? 1 : 2;
} catch(__dsErr:Dynamic) { trace("__ds onCreate error: " + __dsErr); }}

function onBeatHit()
{
	for (i in bgDoods)
		__dsDance(i, true);
}

function onCountdownTick()
{
	for (i in bgDoods)
		__dsDance(i, true);
}

function onUpdate(elapsed)
{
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
}

function onSongStart()
{
	switch (curSong)
	{
		case 'satin-panties':
			if(ClientPrefs.data.lowQuality) return;
			__dsPlayAnim(henchmenIntro, 'intro');

			                                      

			FlxTween.tween(game.camFollow, {y: __dsCharCamPos(game.boyfriend).y - 1200}, 3.6, {ease: FlxEase.quadOut});
			FlxTween.tween(game.camGame, {zoom: 0.785}, 4, {ease: FlxEase.quadOut});
			FlxTween.tween(henchmenIntro, {y: henchmenIntro.y - 500}, 2, {ease: FlxEase.quintOut, startDelay: 1});

			                        
			game.camGame.flash(0xFF000000, 5);
			game.camGame.visible = true;
			
			__dsWait(7.5, () -> {
				FlxTween.tween(game.camHUD, {alpha: 1}, 1.5);
			});
		
		case 'awooga':
			henchmenMoving = false;
			
			game.camGame.flash(0xFF000000, 5);
			game.camGame.visible = true;
			FlxTween.tween(game.camGame, {zoom: 0.775}, 2.8, {ease: FlxEase.quadOut});
	}
}

function onStepHit()
{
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
}


function onCreatePost()
{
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
					FlxTween.tween(bgHenchmen, {x: 730, y: 70}, 2, {ease: FlxEase.quartInOut});
				 }});
			});

			__dsModFuncOnce(760, ()->{
				FlxTween.tween(game.camHUD, {alpha: 0.1}, 1);

				game.isCameraOnForcedPos = true;
				FlxTween.tween(game, {defaultCamZoom: 1.2}, 2);
				FlxTween.tween(game.camFollow, {x: 2100, y: -1000}, 2);

				                                                         
				                                                                    

				for(i in bgDoods)
					if (i != henchmen && i != bgHenchmen.members[1] && i != frontDoods) FlxTween.tween(i, {alpha: 0.3}, 1.3);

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
					if (i != henchmen && i != bgHenchmen.members[1] && i != frontDoods) FlxTween.tween(i, {alpha: 1}, 1.3);

				__dsPlayAnim(game.boyfriend, "laugh", true);
				game.boyfriend.specialAnim = true;
				game.dad.idleSuffix = '-mad';

				FlxTween.tween(game.camFollow, {x: __dsCharCamPos(game.boyfriend).x - 150, y: __dsCharCamPos(game.boyfriend).y - 70}, 3, {ease: FlxEase.backInOut});
				FlxTween.tween(game, {defaultCamZoom: 0.75}, 3, {ease: FlxEase.backOut});
			});

			__dsModFuncOnce(860, ()->{
				FlxTween.tween(game.camHUD, {alpha: 1}, 1);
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
			add(flowers_group);

			var black_overlay = new FlxSprite(-FlxG.width, -FlxG.height).makeGraphic(FlxG.width * 3, FlxG.height * 3, FlxColor.BLACK);
			black_overlay.alpha = 0;
			black_overlay.scrollFactor.set(0, 0);
			add(black_overlay);

			var spotlightmm = new FlxSprite(230, -300).loadGraphic(Paths.image('backgrounds/week4/awooga_flair/spotlightmm'));
			spotlightmm.blend = 0;
			spotlightmm.scale.set(2.2, 2.2);
			spotlightmm.alpha = 0;
			add(spotlightmm);

			var spotlightbf = new FlxSprite(1470, -300).loadGraphic(Paths.image('backgrounds/week4/awooga_flair/spotlightbf'));
			spotlightbf.blend = 0;
			spotlightbf.scale.set(2.2, 2.2);
			spotlightbf.alpha = 0;
			add(spotlightbf);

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
					FlxTween.tween(i, {x: i.x - 1400}, 5, {ease: FlxEase.quadOut});

				FlxTween.tween(bgHenchmen, {x: 825, y: -40}, 4, {ease: FlxEase.quadIn, onComplete: ()->{
					                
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
					for(flower in flowers_group.members) FlxTween.tween(flower, {alpha: 1}, 5);
					for(i in [spotlightbf, spotlightmm]) FlxTween.tween(i, {alpha: 0.95}, 4.5);
					FlxTween.tween(black_overlay, {alpha: 0.3}, 3.5);
	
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
					for(flower in flowers_group.members) FlxTween.tween(flower, {alpha: 0}, 1.8);
					for(i in [spotlightbf, spotlightmm]) FlxTween.tween(i, {alpha: 0}, 3);
					FlxTween.tween(black_overlay, {alpha: 0}, 4);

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
		i.animateAtlas.useRenderTexture = true;
		
	for (i in [game.gf, game.boyfriend, game.dad, frontDoods])
	{
		i.color = dark ? 0xffa06fa3 : 0xffD199B0;
		
		if(ClientPrefs.data.shaders){
			var rim = new DropShadowShader();
			rim.color = dark ? 0xFFFFFFFF : 0xffFF5500;
			rim.distance = 10;
			rim.attachedSprite = i;
			rim.angle = 90;
			                                               
			rims.push(rim);
			
			i.shader = rim;
			__dsNoop((anim)->{
				rim.updateFrameInfo(i.frame);
			});
		}
	}
}

final FADE_TIME = 100;

function awoogaSunset()
{
	for (i in [cloudSkyDupe, cloudBackDupe, cloudFrontDupe])
		FlxTween.tween(i, {alpha: 1}, FADE_TIME);
		
	FlxTween.tween(skyDupe, {alpha: 1, y: sky.y}, FADE_TIME * 1.5);
	FlxTween.tween(sky, {alpha: 0}, FADE_TIME);
	
	for (i in [cloudSky, cloudBack, cloudFront])
		FlxTween.tween(i, {alpha: 0}, FADE_TIME / 2, {startDelay: FADE_TIME / 3});

	FlxTween.tween(overlayLight, {alpha: 0}, FADE_TIME / 2);
	FlxTween.tween(overlayDark, {alpha: 0.3}, FADE_TIME / 2, {startDelay: FADE_TIME / 4});
	
	FlxTween.tween(sun, {alpha: 0, y: sun.y + sun.height}, FADE_TIME / 1.5);
	FlxTween.tween(cloud3, {alpha: 0}, FADE_TIME / 4);
	
	for (i in bgDoods)
		if(i != henchmen && i != speakers) FlxTween.color(i, FADE_TIME, 0xffFF96AD, 0xffd396ff);
	
	for(i in bgHenchmen.members)
		FlxTween.color(i, FADE_TIME, FlxColor.WHITE, 0xFF885dc9);

	for (i in [game.gf, game.boyfriend, game.dad, frontDoods])
		FlxTween.color(i, FADE_TIME, 0xffD199B0, 0xffa06fa3);
		
	final fuck = new FlxSprite().makeGraphic(1, 1, FlxColor.WHITE);
	fuck.color = 0xffFF5500;
	
	FlxTween.color(fuck, FADE_TIME, 0xffFF5500, 0xFFFFFFFF,
		{
			onUpdate: (t) -> {
				for (i in rims)
					i.color = fuck.color;
			}
		});
		
	FlxTween.color(bgPlane, FADE_TIME, FlxColor.WHITE, 0xFF5E47C5);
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
	spr.setScale(spr.scale.x, spr.scale.y);
	spr.scrollFactor.set(copy.scrollFactor.x, copy.scrollFactor.y);
	spr.setPosition(copy.x, copy.y);
	__dsSetZ(spr, __dsZ(copy) + 1);
	spr.alpha = 0.001;
	game.add(spr);
	
	return spr;
}

var gameovervoiceline:FlxSound;

var voiceline_stuff:Array<Array<Dynamic>> = [
	["kick'n'scratch", 'ks_line_', 7],
	["kick'n'scratch", 'ks_line_', 7]
];
function deathAnimStart() {	
	var voice_to_play:Int = FlxG.random.int(0, 1);
	FlxTween.tween(FlxG.sound.music, {volume: 0.5}, 0.2);
	__dsWait(0.2, () -> {
		gameovervoiceline = FlxG.sound.play(Paths.sound('gameoverlines/' + voiceline_stuff[voice_to_play][0] + '/' + voiceline_stuff[voice_to_play][1] + FlxG.random.int(1, Std.int(voiceline_stuff[voice_to_play][2]))));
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

