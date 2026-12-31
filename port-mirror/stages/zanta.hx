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

var gunshot = null;
var rocks = null;
var black = null;




final doIntro = true;
var matt:Character;
var tom:Character;
var santa:Character;
var boppers = [];
var suffixes = new StringMap();
suffixes.set('tom', '-eyes');
suffixes.set('matt', '');
suffixes.set('edd', '');
var intro:Bopper;
var cage:Bopper;

var screens = [];
function makeScreen(anim:String)
{
	var screen = new FlxSprite();
	__dsLoadAtlas(screen, 'backgrounds/zanta/screens');
	screen.animation.addByPrefix('idle', anim, 30, true);
	__dsPlayAnim(screen, 'idle', true);
	screen.setScale(1.125,1.125);
	screens.push(screen);

	return screen;
}

function onCreate() {try {
	game.camGame.bgColor = 0xFF5F5F5F;

	var bg = new FlxSprite(-620, 60);
	__dsLoadAtlas(bg, 'backgrounds/zanta/bg');
	bg.animation.addByPrefix('idle', 'zantabg', 30, true);
	__dsPlayAnim(bg, 'idle');
	add(bg);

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
			add(screen);
		}

		final cinema = screens[4];
		cinema.animation.addByPrefix("idle", "cinema-loop", 30, true);
		cinema.animation.addByPrefix('event', 'cinema-event', 30, true);
		__dsPlayAnim(cinema, 'idle');

	}

	santa = new Character(640, 270, 'santa');
	add(santa);

	cage = new FlxSprite(690, 170);
	__dsLoadAtlas(cage, 'backgrounds/zanta/cageFront');
	cage.animation.addByPrefix('idle', 'cageFront-Static', 30, true);
	cage.animation.addByPrefix('fall', 'cageFront-Fall', 30, false);
	__dsPlayAnim(cage, 'idle');
	add(cage);

	tom = new Character(-40, 310, "tom", true);
	__dsSetZ(tom, 998);
	add(tom);

	matt = new Character(-180, 270, "matt", true);
	__dsSetZ(matt, 999);
	add(matt);

	gunshot = new FlxSprite().loadGraphic(Paths.image('backgrounds/zanta/laser'));
	__dsSetZ(gunshot, 1000);
	gunshot.visible = false;
	add(gunshot);

	rocks = new FlxSprite(-650).loadGraphic(Paths.image('backgrounds/zanta/rocks'));
	__dsSetZ(rocks, 9999);
	rocks.scrollFactor.set(1.3, 1);
	add(rocks);

	black = new FlxSprite().makeGraphic(1280, 720, FlxColor.BLACK);
	black.screenCenter();
	black.alpha = 0;
	black.camera = game.camOther;
	add(black);

	intro = new FlxSprite();
	__dsLoadAtlas(intro, 'backgrounds/zanta/intro_holdIt');
	intro.animation.addByPrefix('anim', 'anim', 30, false);
	__dsPlayAnim(intro, 'anim', true);
	intro.camera = game.camOther;
	intro.setScale(1.5, 1.5);
	intro.screenCenter();
	intro.visible = false;
	add(intro);
} catch(__dsErr:Dynamic) { trace("__ds onCreate error: " + __dsErr); }}

function onCreatePost() {
	if (doIntro) {
		game.camGame.visible = false;
		game.camHUD.alpha = 0;

		__dsNoop((anim, frame) -> {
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
							FlxTween.tween(game.camGame, {zoom: 1.4}, 2, {ease: FlxEase.quadInOut});
							FlxTween.tween(game.camFollow, {x: __dsCharCamPos(game.dad).x - 100, y: __dsCharCamPos(game.dad).y}, 2, {
								ease: FlxEase.quadInOut,
								onComplete: () -> {
									game.isCameraOnForcedPos = false;
								}
							});
						case 85:
							FlxTween.tween(game.camHUD, {alpha: 1}, 1);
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

	__dsNoop((anim, frame) -> {
		switch (anim) {
			case 'getShot':
				switch (frame) {
					case 6:
						tom.stunned = true;
						onEvent("Song Events", "switch", "");

						game.isCameraOnForcedPos = true;
						game.camFollow.setPosition(__dsCharCamPos(game.boyfriend).x - 300, __dsCharCamPos(game.boyfriend).y);

						tom.healthIcon = 'tomeyeless';
						FlxTween.tween(tom, {x: tom.x - 120, y: tom.y + 400, angle: -16}, 0.8, {ease: FlxEase.sineOut});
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
		FlxTween.tween(game.camHUD, {alpha: 0}, 1, {startDelay: 0.25});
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
}

function bopChar(data, amnt) {
	final char = data[0];
	final y = data[1];

	if (!char.stunned)
		char.y = y + amnt;
}

function onBeatHit() {
	if (curBeat > 32) {
		for (data in boppers) {
			if (data[0].getAnimName().contains('idle'))
				if (!data[1].stunned)
					bopChar(data, 7.5);
		}
	}
}

function goodNoteHit(note) {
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
}

function opponentNoteHit(note) {
	for (data in boppers) {
		final char = data[0];
		final y = data[1];

		if (__dsField(1).owner == char) {
			bopChar(data, 20);
			                    
		}
	}
}

function onUpdate(e) {
	for (data in boppers) {
		final char = data[0];
		final y = data[1];

		if (!char.stunned)
			char.y = FlxMath.lerp(char.y, y, e * 5);
	}
}

function setIS(char, suffix, forceDance) {
	char.idleSuffix = suffix;
	char.recalculateDanceIdle();
	if (forceDance)
		__dsDance(char);
}

function onSongStart() {
	if (doIntro) {
		game.camGame.flash(FlxColor.BLACK, 3);
		game.camGame.zoom = 3;
		game.camGame.visible = true;

		setIS(game.dad, '-intro', true);
		__dsSnapCam(__dsCharCamPos(game.dad).x + 220, __dsCharCamPos(game.dad).y - 150, true);

		FlxTween.tween(game.camGame, {zoom: 1.75}, 3, {ease: FlxEase.circOut});
		FlxTween.tween(game.camFollow, {y: game.camFollow.y + 190}, 3, {ease: FlxEase.quadOut});
	}
}

function onEvent(name, v1, v2) {
	switch (name) {
		case 'Play Animation':
			switch (v1) {
				case 'swaphats':
					game.isCameraOnForcedPos = true;

					game.camFollow.y = __dsCharCamPos(game.dad).y;
					FlxTween.tween(game.camFollow, {x: __dsCharCamPos(game.dad).x + 125}, 2.6, {ease: FlxEase.linear});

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

					FlxTween.tween(tom, {y: tom.y - 400}, 0.9, {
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
					FlxTween.tween(gunshot, {x: gunshot.x + 890}, 0.15, {onComplete: ()->{gunshot.visible = false;}});

					__dsPlayAnim(matt, 'react1', true);
					matt.specialAnim = true;

					__dsPlayAnim(santa, 'shot', true);
					santa.specialAnim = true;
					setIS(santa, '-shot', false);
				case 'gun':
					gunshot.visible = true;
					gunshot.flipX = true;
					FlxTween.tween(gunshot, {x: gunshot.x - 890}, 0.15, {onComplete: ()->{gunshot.visible = false;}});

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
}

