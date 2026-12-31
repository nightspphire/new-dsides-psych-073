// Converted from NightmareVision HScript for Psych Engine 0.7.3
import haxe.Json;
import sys.io.File;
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

var bg = null;
var transition = null;
var snowOverlay = null;
var addepic = null;







var iconY:Float = 0;
var textevil = __dsNewText();
var screen:Array<FlxSprite> = [];
var displacementx:Float;
var displacementy:Float;
var displacementcam:Float;
var snowStorm:Float = 0;
var totalElapsed:Float = 0;
var colorcorrection = __dsNewShader('colorcorrection');

var hasFrostbite:Bool = false;

function onCreate() {try {
    hasFrostbite = __dsPluginCall('AchievementManager', 'get', ['Frostbite']);

	colorcorrection.setFloat('brightness', -0.1);
	colorcorrection.setFloat('contrast', 1.0);
	colorcorrection.setFloat('saturation', 1.0);
	colorcorrection.setFloat('customred', 0.1);
	colorcorrection.setFloat('customgreen', 0.1);
	colorcorrection.setFloat('customblue', 0.1);

	bg = new FlxSprite(0, 0);
	bg.loadGraphic(Paths.image("backgrounds/exe/zeph/try-harder/Transition"));
	                         
	bg.scrollFactor.set(0, 0);
	bg.setGraphicSize(Std.int(bg.width * 2.0));
	                            
	                  
	screen.push(bg);

	transition = new FlxSprite(-200, -10);
	transition.loadGraphic(Paths.image("backgrounds/exe/zeph/try-harder/snow transition"));
	                         
	transition.scrollFactor.set(0, 0);
	transition.setGraphicSize(Std.int(transition.width * 2.0));
	__dsSetZ(transition, -20);
	                                    
	transition.alpha = 0;
	add(transition);

	snowOverlay = new FlxSprite(0, 0);
	snowOverlay.loadGraphic(Paths.image("backgrounds/exe/zeph/try-harder/snow overlay"));
	                         
	snowOverlay.scrollFactor.set(0, 0);
	snowOverlay.setGraphicSize(Std.int(snowOverlay.width * 1.10));
	__dsSetZ(snowOverlay, -30);
	snowOverlay.camera = game.camHUD;
	                                    
	snowOverlay.alpha = 0;
	snowOverlay.shader = colorcorrection;
	colorcorrection.setFloat('saturation', 0.3);
	add(snowOverlay);

	addepic = new FlxSprite(0, 0).makeGraphic(1280, 720, 0xFF0A274F);
	__dsSetZ(addepic, -105);
	                          
	addepic.scrollFactor.set(0, 0);
	addepic.setGraphicSize(Std.int(bg.width * 2.0));
	addepic.blend = 0;
	addepic.alpha = 0;
	add(addepic);

	                                
	textevil.setFormat(Paths.font('Sonic Advanced 2.ttf'), 40, 0xFF000000, FlxTextAlign.CENTER, FlxTextBorderStyle.OUTLINE, 0xFFFFE100);
	textevil.borderSize = 2.5;
	textevil.antialiasing = false;
	textevil.scrollFactor.set(0, 0);
	textevil.scale.set(2, 2.2);
	                               
	textevil.text = "Breaking a sweat already..?";
	                                  
	textevil.y = (720 / 2) - (textevil.height / 2);
	screen.push(textevil);

	for (item in screen) {
		item.antialiasing = true;
		item.visible = false;
		add(item);
	}

	                   
} catch(__dsErr:Dynamic) { trace("__ds onCreate error: " + __dsErr); }}

function onEvent(eventName, value1, value2) {
	switch (eventName) {
		case 'Try Harder':
			switch (value1.toLowerCase()) {
				case 'text 1':
					for (item in screen) {
						item.visible = true;
					}
;
;
;
					textevil.text = "Breaking a sweat already..? \nhere, no need to thank me...";
					game.visible = false;

					__dsModSetValue("alpha", 1, 1);

				case 'text 2':
					var username:String = 'BOYFRIEND';
					if (DiscordClient.username != 'Unknown' && !__dsGetOption("Streamer Mode"))
						username = DiscordClient.username;
					textevil.text = "Breaking a sweat already..? \nhere, no need to thank me... \n" + username + ".";
				case 'text 4':
					game.visible = true;
					for (item in screen) {
						item.visible = false;
					}
;
;
;

					for (i in [game.healthBar, game.iconP1, game.iconP2, game.scoreTxt])
						i.y += ClientPrefs.data.downScroll ? -300 : 300;
					for (i in [game.timeBar, game.timeTxt, botplayTxt])
						i.y += ClientPrefs.data.downScroll ? 300 : -300;

				case 'transition':
					transition.alpha = 1;
					transition.x = -4200;
					FlxTween.tween(transition, {x: 3200}, 1, {ease: FlxEase.linear});
				case 'transition tuah':
					game.defaultCamZoom = 0.55;
					FlxTween.tween(addepic, {alpha: 1}, 0.25, {ease: FlxEase.cubeOut});
					FlxTween.tween(snowOverlay, {alpha: 1}, 0.25, {ease: FlxEase.cubeOut});
					snowStorm = 1;

					var tween_time:Float = 0.6;
					for (i in [game.healthBar, game.iconP1, game.iconP2, game.scoreTxt])
						FlxTween.tween(i, {y: i.y + (ClientPrefs.data.downScroll ? 300 : -300)}, tween_time, {ease: FlxEase.cubeOut});
					for (i in [game.timeBar, game.timeTxt, botplayTxt])
						FlxTween.tween(i, {y: i.y + (ClientPrefs.data.downScroll ? -300 : 300)}, tween_time, {ease: FlxEase.cubeOut});

				case 'screen melt':
					snowStorm = 0;
				case 'ending intro':
					addepic.alpha = 0;
					snowOverlay.alpha = 0;
				case 'ending get real':
					colorcorrection.setFloat('customred', 0.01);
					colorcorrection.setFloat('customgreen', 0.007);
					colorcorrection.setFloat('customblue', 0.009);
					FlxTween.tween(addepic, {alpha: 0.3}, 4.25, {ease: FlxEase.cubeOut});
					snowOverlay.color = 0xffF8E8FC;
					FlxTween.tween(snowOverlay, {alpha: 0.95}, 4.25, {ease: FlxEase.cubeOut});
			}
	}
}

function onUpdate(elapsed) {
	textevil.x = ((1280 / 2) - (textevil.width / 2)) + iconY;
	                       

	totalElapsed += elapsed * -1;

	var displacementx = (0.6 * Math.sin(totalElapsed * 55)) * (elapsed * 60);
	var displacementy = (0.6 * Math.sin(totalElapsed * 55)) * (elapsed * 60);
	var displacementcam = (0.1 * Math.sin(totalElapsed * 20)) * (elapsed * 60);

	switch (snowStorm) {
		case 0:

		case 1:
			            
			game.camGame.scroll.x = game.camGame.scroll.x + displacementx;
			game.camGame.scroll.y = game.camGame.scroll.y - displacementy;
			game.camGame.angle = displacementcam;
	}
}

function onStepHit() {
	iconY = FlxG.random.float(-2, 2);
}

var count = 0;
function goodNoteHit(note)
{
	if(note.noteType != 'Ice Note')
		return Function_Continue;

    if(!hasFrostbite)
    {
        count ++;

        if(count >= 4)
        {
            hasFrostbite = true;

            var card = __dsPluginCall('AchievementManager', 'makeCard', ['Frostbite', false, true]);
            card.y = FlxG.height;
            add(card);
        }
    }
}
