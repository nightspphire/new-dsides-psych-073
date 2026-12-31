// Converted from NightmareVision HScript for Psych Engine 0.7.3
import flixel.animation.FlxAnimation;
import flixel.animation.FlxAnimationController;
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

var window = null;
var eyeball = null;
var songStartCallback = null;
var beatsPerZoom = null;





var bf_dark:Character;
var gf_dark:Character;
var kids_dark:Character;
var bgdark:FlxSprite;
var bgFaces:FlxSprite;
var dark = (PlayState.SONG.song.toLowerCase() == 'south') || (PlayState.SONG.song.toLowerCase() == 'ghastly');
var fuck:RGBPalette;
var blue;

var shaders = (!ClientPrefs.data.lowQuality) && ClientPrefs.data.shaders;

function makeStageSprite(x, y, name) {
	var sprite = new FlxSprite(x, y);
	__dsSetFrames(sprite, Paths.getSparrowAtlas('backgrounds/week2/week2'));
	sprite.animation.addByPrefix(name, name, 24, false);
	sprite.animation.play(name);

	return sprite;
}

function onCreate() {try {
	var bg:FlxSprite = makeStageSprite(-500, -270, 'week_22');
	bg.scale.set(1.2, 1.2);
	add(bg);

	if (dark && !ClientPrefs.data.lowQuality) {
		fuck = new RGBShader();
		fuck.r = 0xFF9F0000;
		fuck.g = 0xFF9F0000;
		fuck.b = 0xFF9F0000;
		fuck.enabled = false;
		fuck.mult = 0.625;

		bgdark = makeStageSprite(-500, -270, 'week_2dark');
		bgdark.scale.set(1.2, 1.2);
		bgdark.alpha = 0;
		bgdark.shader = fuck.shader;
		add(bgdark);

		window = makeStageSprite(1350, 870, 'week2_window');
		window.setGraphicSize(Std.int(window.width * 1.2));
		window.alpha = 0;
		add(window);

		bgFaces = makeStageSprite(300, -200, 'faces');
		bgFaces.animation.addByPrefix('idle', 'faces', 24, true);
		bgFaces.animation.play('idle');
		bgFaces.alpha = 0;
		bgFaces.shader = fuck.shader;
		add(bgFaces);

		eyeball = new FlxSprite(-180, 400).loadGraphic(Paths.image('backgrounds/week2/eyeball'));
		eyeball.alpha = 0;
		eyeball.shader = fuck.shader;
		add(eyeball);
	}

	if(songName.toLowerCase() == 'spookeez')
		songStartCallback = delay_start_4_spookeez;		
} catch(__dsErr:Dynamic) { trace("__ds onCreate error: " + __dsErr); }}

var nextStrike:Int;
var automatedStrikes = true;

function delay_start_4_spookeez(){		
	__dsWait(0.9, () -> {
		game.skipCountdown = true;
		game.startCountdown();
	});
}

function onCreatePost() {
	__dsInitScript('data/scripts/achievements/Week_2');

	if(PlayState.SONG.song.toLowerCase() == 'spookeez'){
		__dsSnapCam(__dsCharCamPos(game.boyfriend).x + 90, __dsCharCamPos(game.boyfriend).y, true);
		FlxG.camera.zoom = 1.7;
		game.camGame.visible = false;
		game.camHUD.alpha = 0;
	}

	if (dark && !ClientPrefs.data.lowQuality) {
		gf_dark = new Character(0, 0, 'gf-costume-dark');
		gf_dark.animateAtlas.useRenderTexture = true;
		startCharacterPos(gf_dark, true);
		gf_dark.alpha = bgdark.alpha;
		gf_dark.shader = fuck.shader;
		game.gfGroup.add(gf_dark);

		bf_dark = new Character(0, 0, 'bf-costume-dark');
		bf_dark.flipX = false;
		bf_dark.isPlayer = true;
		startCharacterPos(bf_dark, true);
		bf_dark.alpha = bgdark.alpha;
		game.boyfriendGroup.add(bf_dark);
		bf_dark.shader = fuck.shader;
		__dsPlayAnim(bf_dark, 'idle', true);

		kids_dark = new Character(0, 0, 'spooky-dark');
		startCharacterPos(kids_dark, true);
		kids_dark.alpha = bgdark.alpha;
		kids_dark.shader = fuck.shader;
		game.dadGroup.add(kids_dark);

		if (bgdark.alpha == 1) {
			game.dad.alpha = 0;
			game.gf.alpha = 0;
			game.boyfriend.alpha = 0;
		}
	}

	if(shaders){
		blue = __dsNewShader('blue');
		blue.setFloat('pix', 0.000001);
		blue.setFloat('hue', 1.2);
		blue.setFloat('hueBlend', 0);

		game.camHUD.addShader(blue);
	}

		if (PlayState.SONG.song.toLowerCase() == 'ghastly') {
			game.camGame.visible = false;
			if(blue != null)
				blue.setFloat('hueBlend', 1);

		}
}

function onSongStart()
{
	var song = PlayState.SONG.song.toLowerCase();
	switch(song){
		case 'spookeez':
			FlxTween.tween(game.camFollow, {y: __dsCharCamPos(game.boyfriend).y + 100}, 1.3, {ease: FlxEase.quartOut});
			FlxTween.tween(game.camGame, {zoom: 1.2}, 1.8, {ease: FlxEase.quartOut});

			game.camGame.flash(FlxColor.BLACK, 1);
			game.camGame.visible = true;

			__dsWait(1.4, ()->{
				FlxTween.tween(game.camFollow, {x: __dsCharCamPos(game.dad).x, y: __dsCharCamPos(game.dad).y}, 0.32, {ease: FlxEase.circOut});
				FlxTween.tween(game.camGame, {zoom: 0.8}, 1.8, {ease: FlxEase.quartOut});
			});

			__dsWait(5, ()->{
				game.isCameraOnForcedPos = false;
				FlxTween.tween(game.camHUD, {alpha: 1}, 1);
			});

		case 'ghastly':
			game.camGame.flash(FlxColor.BLACK, 0.4);
			game.camGame.visible = true;
			automatedStrikes = false;

			if(!ClientPrefs.data.lowQuality)
			{
				for (i in [bf_dark, gf_dark, kids_dark, bgdark])
					i.alpha = 1;	
			
				bgFaces.alpha = 1;
				window.alpha = 0;
			
			}
			

			if(shaders && blue != null)
				blue.setFloat('hueBlend', 1);
			
			for (i in [game.dad, game.gf, game.boyfriend])
				i.alpha = (ClientPrefs.data.lowQuality) ? 1 : 0;
	}
	

}

var lightning_array:Array<Character> = [bf_dark, gf_dark, kids_dark];

function onUpdate(elapsed) {
	if(ClientPrefs.data.lowQuality) return;

	if (dark)
		__dsPlayAnim(gf_dark, __dsAnimName(game.gf), true, false, __dsCurFrame(game.gf));
}

function onUpdatePost(elapsed) {
	if(ClientPrefs.data.lowQuality) return;

	if (dark) {
		__dsPlayAnim(bf_dark, __dsAnimName(game.boyfriend), true, false, __dsCurFrame(game.boyfriend));
		__dsPlayAnim(gf_dark, __dsAnimName(game.gf), true, false, __dsCurFrame(game.gf));
		__dsPlayAnim(kids_dark, __dsAnimName(game.dad), true, false, __dsCurFrame(game.dad));
	}
}

function startCharacterPos(char) {
	char.x += char.positionArray[0];
	char.y += char.positionArray[1];
}

function opponentNoteHit(note) {
	if(ClientPrefs.data.lowQuality) return;

	if (dark) {
		if (note.noteType == 'Hey!') {
			__dsPlayAnim(game.dad, 'hey', 0.6);
			game.dad.specialAnim = true;
		}
	}
}

function onBeatHit() {
	if(ClientPrefs.data.lowQuality) return;

	if (curBeat == nextStrike && automatedStrikes) {
		strike_lightning();
	}
}

var lightning_timer:Float = 0.9;

function strike_lightning() {
	if(ClientPrefs.data.lowQuality) return;

	FlxG.sound.play(Paths.sound('thunder_' + FlxG.random.int(1, 2)), 0.4);

	for (i in [game.boyfriend, game.gf]) {
		__dsPlayAnimForDuration(i, 'scared', 1.6);
		i.skipDance = true;
	}
	__dsPlayAnimForDuration(game.boyfriend, 'scared', 1.6);
	__dsPlayAnimForDuration(game.gf, 'scared', 1.6);

	for (i in [game.dad, game.gf, game.boyfriend])
		i.alpha = 1;
	for (i in [bf_dark, gf_dark, kids_dark, bgdark]) {
		i.alpha = 0;
		FlxTween.tween(i, {alpha: 1}, lightning_timer);
	}

	if(shaders && blue != null){
		blue.setFloat('hueBlend', 0);

		FlxTween.num(0, 1, lightning_timer * 1.4, {onUpdate: (t)->{
			blue.setFloat('hueBlend', t.value);
		}});
	}

	bgFaces.alpha = 0;
	FlxTween.tween(bgFaces, {alpha: 1}, lightning_timer * 1.4, {startDelay: lightning_timer * 1.4});

	window.alpha = 1;
	FlxTween.tween(window, {alpha: 0}, lightning_timer);

	__dsWait(lightning_timer, () -> {
		for (i in [game.dad, game.gf, game.boyfriend])
			i.alpha = 0;

		__dsWait(lightning_timer / 3, () -> {
			game.gf.skipDance = false;
			__dsDance(game.gf);

			game.boyfriend.skipDance = false;
			if (__dsAnimName(game.boyfriend) == 'scared')
				__dsDance(game.boyfriend);
		});
	});

	nextStrike = curBeat + FlxG.random.int(14, 20);
}

function onEvent(eventName, value1, value2) {
	if (eventName == 'BlackOut') {
		if (ClientPrefs.data.flashing && PlayState.SONG.song.toLowerCase() != 'ghastly')
			FlxG.camera.flash();
		strike_lightning();
	}
	if (eventName == 'Song Events') {
		switch (value1) {
			case 'white':
				if(ClientPrefs.data.lowQuality) return;

				game.camZoomingMult = 1.4;

				for (i in [game.dad, game.gf, game.boyfriend])
					i.alpha = 1;
				for (i in [bf_dark, gf_dark, kids_dark, bgdark])
					FlxTween.tween(i, {alpha: 0}, 2);

				bgFaces.alpha = 1;
				FlxTween.tween(bgFaces, {alpha: 0}, 2);

				window.alpha = 0;
				FlxTween.tween(window, {alpha: 1}, 2);
				if(shaders && blue != null){
					blue.setFloat('hueBlend', 1);

					FlxTween.num(1, 0, 2, {onUpdate: (t)->{
						blue.setFloat('hueBlend', t.value);
					}});
				}

			case 'beats':
				beatsPerZoom = Std.parseInt(value2);
			case 'Red':
				if(ClientPrefs.data.lowQuality) return;
				
				game.camGame.zoom += 0.1;
				fuck.enabled = true;

				eyeball.alpha = 0.2625;
				FlxTween.tween(eyeball, {alpha: 0}, 0.8);

				lightning_timer = 0.4;
				game.camGame.flash(FlxColor.WHITE, 0.5);
				strike_lightning();

				__dsWait(0.2, ()->{				
					game.camHUD.fade(FlxColor.BLACK, 4);
				});
		}
	}
}

var gameovervoiceline:FlxSound;

function deathAnimStart() {
	FlxTween.tween(FlxG.sound.music, {volume: 0.5}, 0.2);
	__dsWait(0.2, () -> {
		gameovervoiceline = FlxG.sound.play(Paths.sound('gameoverlines/spookykids/sm_gameover_' + FlxG.random.int(1, 4)));
		__dsVideoPlay(gameovervoiceline);
		gameovervoiceline.onComplete = end_voiceline;
	});
}

function onGameOverCancel()
{
	if(gameovervoiceline != null)
		gameovervoiceline.stop();
	
	FlxTween.cancelTweensOf(FlxG.sound.music);
	FlxG.sound.music.volume = 1;

	return Function_Continue;
}
	

function end_voiceline() {
	FlxTween.tween(FlxG.sound.music, {volume: 1}, 0.2);
}

