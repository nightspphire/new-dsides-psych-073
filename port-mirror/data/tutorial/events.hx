// Converted from NightmareVision HScript for Psych Engine 0.7.3
import flixel.math.FlxAngle;
import flixel.text.FlxText;
import flixel.text.FlxTextAlign;
import flixel.text.FlxTextBorderStyle;
import flixel.util.FlxAxes;
import flixel.group.FlxSpriteGroup;
import flixel.system.FlxSound;
import flixel.FlxObject;
import flixel.math.FlxPoint;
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

var glow = null;
var speakers = null;
var speaker1 = null;
var speaker2 = null;
var fakeIcon = null;
var crowdChart = null;









var gfNote:RGBSprite;
var hue = null;
var high = null;
var rainbow = false;
var high_effectiveness:Float = 0;

                
                
              
                
 

function opponentNoteHit(note) {
	if (__dsField(1).owner != game.gf || ClientPrefs.data.lowQuality)
		return;

	doNoteShit(note.noteData);
}

function doNoteShit(data) {
	var colors = [
		[0xFFC24B99, 0xFFFFFFFF, 0xFF3A1078],
		[0xFF00FFFF, 0xFFFFFFFF, 0xFF1542B7],
		[0xFF12FA05, 0xFFFFFFFF, 0xFF0A4447],
		[0xFFF9393F, 0xFFFFFFFF, 0xFF651038]
	];
	var angles = [-90, 180, 0, 90];

	FlxTween.cancelTweensOf(gfNote);

	FlxTween.tween(gfNote, {alpha: 0.8, angle: angles[data]}, 0.3, {ease: FlxEase.quintOut});
	FlxTween.tween(gfNote, {alpha: 0}, 0.5, {ease: FlxEase.circOut, startDelay: 0.9});

	FlxTween.cancelTweensOf(gfNote.rgbGraphics);

	FlxTween.color(gfNote.rgbGraphics, 0.3, gfNote.rgbGraphics.r, colors[data][0], {
		ease: FlxEase.quintOut,
		onUpdate: (t) -> {
			gfNote.rgbGraphics.r = t.color;
		}
	});
	FlxTween.color(gfNote.rgbGraphics, 0.3, gfNote.rgbGraphics.g, colors[data][1], {
		ease: FlxEase.quintOut,
		onUpdate: (t) -> {
			gfNote.rgbGraphics.g = t.color;
		}
	});
	FlxTween.color(gfNote.rgbGraphics, 0.3, gfNote.rgbGraphics.b, colors[data][2], {
		ease: FlxEase.quintOut,
		onUpdate: (t) -> {
			gfNote.rgbGraphics.b = t.color;
		}
	});
}

var anims:Array<Anim> = [];

function onCreatePost() {
	__dsField(1).owner = game.gf;
	__dsField(1).singers = [game.gf];
	__dsModSetValue("alpha", 1, 1);

	if (!ClientPrefs.data.lowQuality) {
		gfNote = new RGBSprite(380, 250).loadGraphic(Paths.image('UI/dsidesuparrow'));
		gfNote.shader = gfNote.rgbGraphics.shader;
		gfNote.alpha = 0;
		game.add(gfNote);

		doNoteShit(0);

		FlxTween.cancelTweensOf(gfNote);
		gfNote.alpha = 0;
	}

	if (!ClientPrefs.data.lowQuality) {
		if (ClientPrefs.data.shaders) {
			if (ClientPrefs.data.flashing) {
				hue = __dsNewShader('blue');
				hue.setFloat('hueBlend', 0);
				hue.setFloat('pix', 0.1);
				game.camGame.addShader(hue);
			}

			high = __dsNewShader('high');
			game.camGame.addShader(high);
		}

		glow = new Character(400, 425, 'arrows');
		add(glow);
		glow.visible = false;
		__dsWatchAnim(glow, false, () -> {
			glow.visible = false;
		});
		__dsNoop(() -> {
			glow.visible = true;
		});

		speakers = __dsNewGroup();
		speakers.y -= 500;
		game.add(speakers);

		speaker1 = new FlxSprite();
		speaker1.frames = Paths.getSparrowAtlas('backgrounds/speakers');
		speaker1.animation.addByPrefix('idle', 'BGSpeaker0', 24, false);
		__dsPlayAnim(speaker1, 'idle');
		speaker1.setPosition(100, -400);
		speakers.add(speaker1);

		speaker2 = new FlxSprite();
		speaker2.frames = Paths.getSparrowAtlas('backgrounds/speakers');
		speaker2.animation.addByPrefix('idle', 'BGSpeaker2', 24, false);
		__dsPlayAnim(speaker2, 'idle');
		speaker2.setPosition(1050, -400);
		speakers.add(speaker2);

		__dsSetZ(speakers, 0);
		__dsSetZ(game.boyfriendGroup, 1);
		__dsSetZ(game.dadGroup, 1);
		__dsSetZ(game.gfGroup, 1);
		__dsRefreshZ(game);

		fakeIcon = new HealthIcon(game.dad.healthIcon, false);
		fakeIcon.updateHitbox();
		fakeIcon.y = game.iconP2.y + 50;
		fakeIcon.alpha = 0;
		__dsHudAdd(fakeIcon);

		__dsModFuncOnce(384, () -> {
			rainbow = true;

			if (ClientPrefs.data.shaders && ClientPrefs.data.flashing) {
				FlxTween.num(0, 0.475, 2, {
					onUpdate: (t) -> {
						hue.setFloat('hueBlend', t.value);
					}
				});
			}
		});

		__dsModFuncOnce(624, () -> {
			if (ClientPrefs.data.shaders && ClientPrefs.data.flashing) {
				FlxTween.num(0.475, 0, 2, {
					onUpdate: (t) -> {
						hue.setFloat('hueBlend', t.value);
					},
					onComplete: () -> {
						rainbow = false;
					}
				});
			} else
				rainbow = false;
		});

		crowdChart = Chart.fromPath(Paths.json('tutorial/data/gf'));
		if (crowdChart != null) {
			for (section in crowdChart.notes) {
				for (note in section.sectionNotes) {
					anims.push({
						time: note[0],
						data: Math.floor(note[1] % 4),
						length: note[2]
					});
				}
			}
		}
	}

	__dsModSet('transformY', 150, 1);

	__dsModEase(358, 361, "transformY", 0, 'bounceOut', 1);
	                                                           

	__dsModFuncOnce(345, () -> {
		game.defaultCamZoom += 0.2;
		__dsPlayAnim(game.gf, 'phone', true);
		game.gf.specialAnim = true;
	});

	__dsModFuncOnce(358, () -> {
		game.defaultCamZoom -= 0.2;

		if (!ClientPrefs.data.lowQuality) {
			FlxTween.tween(fakeIcon, {y: game.iconP2.y, alpha: 1}, 0.4, {ease: FlxEase.bounceOut});
			FlxTween.tween(game.iconP2, {y: game.iconP2.y - 50, alpha: 0}, 0.4, {
				ease: FlxEase.circOut,
				onComplete: () -> {
					__dsHudRemove(fakeIcon);
					fakeIcon.destroy();
					fakeIcon = null;

					game.iconP2.changeIcon(game.dad.healthIcon);
					game.iconP2.y = game.healthBar.y - 75;
					game.iconP2.alpha = 1;
				}
			});

			FlxTween.tween(speakers, {y: 0}, 2.3, {startDelay: 2, ease: FlxEase.circInOut});

			__dsField(1).owner = glow;
			__dsField(1).singers = [glow];
		} else {
			__dsField(1).owner = game.dad;
			__dsField(1).singers = [game.dad];
		}

		game.dad.idleSuffix = '-alt';

		game.dad.recalculateDanceIdle();
		__dsPlayAnim(game.dad, 'pop');
		game.dad.specialAnim = true;
	});

	game.healthBar.setColors(__dsHealthColour(game.gf), __dsHealthColour(game.boyfriend));
	game.iconP2.changeIcon(game.gf.healthIcon);
}

var fuck = 0;
var e = 0;

function onUpdate(elapsed) {
	game.gf.alpha = 1;
	game.gf.visible = true;

	if (!ClientPrefs.data.lowQuality) {
		for (anim in anims) {
			if (anim.time <= Conductor.songPosition) {
				var animToPlay:String = ['singLEFT-alt', 'singDOWN-alt', 'singUP-alt', 'singRIGHT-alt'][anim.data];
				game.gf.holdTimer = 0;
				__dsPlayAnim(game.gf, animToPlay, true);
				var holdingTime = Conductor.songPosition - anim.time;
				if (anim.length == 0 || anim.length < holdingTime)
					anims.remove(anim);
			}
		}

		if (ClientPrefs.data.shaders) {
			if (rainbow && ClientPrefs.data.flashing) {
				fuck += 0.005 * (elapsed * 60);
				if (fuck >= 2)
					fuck = 0;
				hue.setFloat('hue', fuck);
			}

			high.setFloat('iTime', Conductor.songPosition / 1000);
			high.setFloat('effectiveness', high_effectiveness);
			high_effectiveness = FlxMath.lerp(high_effectiveness, rainbow ? 0.125 : 0, FlxMath.bound(elapsed * 3, 0, 1));
		}

		if (fakeIcon != null) {
			fakeIcon.x = game.iconP2.x;
			fakeIcon.scale.set(game.iconP2.scale.x, game.iconP2.scale.y);
		}
	}
}

function onBeatHit() {
	if (!ClientPrefs.data.lowQuality) {
		if (rainbow) {
			high_effectiveness += 0.1;
		}

		for (i in speakers.members)
			i.onBeatHit();
	}
}

function onMoveCamera(focus) {
	if (__dsField(1).owner == game.gf) {
		game.defaultCamZoom = focus == 'dad' ? 0.8 : 0.65;
	}
}

