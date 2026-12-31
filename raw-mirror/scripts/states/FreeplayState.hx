import flixel.text.FlxText;
import flixel.effects.FlxFlicker;
import flixel.util.FlxStringUtil;
import funkin.scripts.ScriptedFlxRandom;
import funkin.Mods;
import funkin.FunkinAssets;
import funkin.data.Chart;
import funkin.data.Highscore;
import funkin.backend.Difficulty;
import funkin.backend.MusicBeatState;
import funkin.states.PlayState;
import funkin.states.MainMenuState;
import funkin.states.editors.OLDChartEditorState;
import funkin.states.transitions.ScriptedTransition;
import funkin.scripting.ScriptedSubstate;
import funkin.utils.MathUtil;
import funkin.utils.CoolUtil;
import funkin.data.FunkinTransitionState;
import funkin.game.shaders.ColorSwap;
import funkin.objects.Bopper;
import funkin.input.TurboControl;
import funkin.input.TurboControl.TurboControlGroup;
import funkin.input.InputFormatter;
import funkin.states.editors.ui.DebugBounds;
import haxe.Json;
import openfl.utils.Assets;
import funkin.backend.plugins.ModPlugin;
import funkin.api.DiscordClient;

using StringTools;

var controls = Controls.instance;
var facesXvalue:Int = 0;

// custom typedef that improves readability of all song entries in freeplay.
typedef SongStuff = {
	name:String,
	icon:String,
	section:String,
	bpm:Float,
	label:String
}

var directory = 'menus/freeplay/';
var chicken:Bool = true; // 5% change to see bobos chicken
// array of all songs available in freeplay
var songs:Array<SongStuff> = [];

var flashingSongs = [
	'Dad Battle',
	'Monster',
	'M.I.L.F.',
	'Endless',
	'Improbable Outset',
	'Accelerant',
	'Lockjaw'
];

var indSongs:Array<Array> = [[], [], []];
var indSongData:Array<Dynamic> = [[], [], []];
var titles = ['STORY MODE', 'BONUS'];

var scrTxt = [
	'STAY FUNKY! STAY FUNKY! STAY FUNKY! STAY FUNKY! STAY FUNKY! ',
	'ON A FRIDAY NIGHT ON A FRIDAY NIGHT ON A FRIDAY NIGHT ON A FRIDAY NIGHT ',
	'FREEPLAY FREEPLAY FREEPLAY FREEPLAY FREEPLAY FREEPLAY FREEPLAY FREEPLAY ',
	'HIGH EFFORT HIGH EFFORT HIGH EFFORT HIGH EFFORT HIGH EFFORT HIGH EFFORT ',
	'FULL COMBO FULL COMBO FULL COMBO FULL COMBO FULL COMBO FULL COMBO FULL COMBO ',
	'PSYCH PORT PSYCH PORT PSYCH PORT PSYCH PORT PSYCH PORT PSYCH PORT PSYCH PORT '
];

// does the user have the pre-redux songs downloaded
final hasOld = FunkinAssets.exists('content/old-dsides/meta.json');

// final hasOld = false;
final fullAccess = ModPlugin.instance.callOnPlugin('Utils', 'fullMenus');
var curSelected = FlxG.save.data.freeplayCur == null ? 0 : FlxG.save.data.freeplayCur;
var curSection = -1;
var curDifficulty = 1;
var canSelect = true;
var setPos = true;
var difficultySelectors:FlxSpriteGroup;
var sprDifficulty:FlxSprite;
var leftArrow:FlxSprite;
var rightArrow:FlxSprite;
var faces:Bopper;
var title:FlxText;
var cassettesStory:FlxSpriteGroup;
var cassettesBonus:FlxSpriteGroup;
var cassettesOld:FlxSpriteGroup;
var scoreText:FlxText;
var lastDifficultyName:String = '';
var lerpScore:Int = 0;
var lerpRating:Float = 0;
var intendedScore:Int = 0;
var intendedRating:Float = 0;
var textGrpLeft:FlxTypedGroup;
var textGrpRight:FlxTypedGroup;
var colorShader = new ColorSwap();
var camNew:FlxCamera;
var transgender = FlxG.save.data.fromMain;
var songAhead:Bool = false;

function onLoad() {
	persistentDraw = true;
	persistentUpdate = true;
	Paths.currentModDirectory = 'new-dsides';
	Difficulty.difficulties = ['Easy', 'Normal', 'Hard'];

	// chicken = FlxG.save.data.completedSongs.contains('bobos-chicken') || FlxG.random.bool(5);
	chicken = true;

	FlxG.camera.bgColor = FlxColor.WHITE;

	camNew = new FlxCamera();
	camNew.bgColor = 0x0;
	FlxG.cameras.add(camNew, false);

	var colorbg = new FlxSprite().makeGraphic(1280, 720, 0xFFF58FFF);

	var bg = new FlxSprite().loadGraphic(Paths.image(directory + 'bg'));
	bg.shader = colorShader.shader;

	faces = new Bopper().setFrames(Paths.getSparrowAtlas('menus/freeplay/faces'));
	faces.addAnimByPrefix('test', 'test', 24, false);
	faces.addAnimByPrefix('gf', 'gf', 24, false);
	faces.addAnimByPrefix('dd', 'dd', 24, false);
	faces.addAnimByPrefix('spookies', 'spookies', 24, false);
	faces.addAnimByPrefix('chester', 'chester', 24, false);
	faces.addAnimByPrefix('pico', 'pico', 24, false);
	faces.addAnimByPrefix('darnell', 'darnell', 24, false);
	faces.addAnimByPrefix('mm', 'mm', 24, false);
	faces.addAnimByPrefix('Easter', 'easter', 24, false);
	faces.addAnimByPrefix('sensei', 'sensei', 24, false);
	faces.addAnimByPrefix('dwayne', 'dwayne', 24, false);
	faces.addAnimByPrefix('john', 'john', 24, false);
	faces.addAnimByPrefix('tricky', 'tricky', 24, false);
	faces.addAnimByPrefix('hank', 'hank', 24, false);
	faces.addAnimByPrefix('zardy', 'zardy', 24, false);
	faces.addAnimByPrefix('whitty', 'whitty', 24, false);
	faces.addAnimByPrefix('dusk', 'dusk', 24, false);
	faces.addAnimByPrefix('manifest', 'dusk', 24, false);
	faces.addAnimByPrefix('feast', 'feast', 24, false);
	faces.addAnimByPrefix('mighty', 'mighty', 24, false);
	faces.addAnimByPrefix('tenma', 'tenma', 24, false);
	faces.addAnimByPrefix('zeus', 'zeus', 24, false);
	faces.addAnimByPrefix('sunky', 'sunky', 24, false);
	faces.addAnimByPrefix('spoinky', 'spoinky', 24, false);
	faces.addAnimByPrefix('ved', 'ved', 24, false);
	faces.addAnimByPrefix('mack', 'mack', 24, false);
	faces.addAnimByPrefix('chica', 'chica', 24, false);
	faces.addAnimByPrefix('lordx', 'lordx', 24, false);
	faces.addAnimByPrefix('retro', 'retro', 24, false);
	faces.addAnimByPrefix('spag', 'spag', 24, false);
	faces.addAnimByPrefix('grill', 'grill', 24, false);
	faces.addAnimByPrefix('mani', 'mani', 24, false);
	faces.addAnimByPrefix('zanta', 'zanta', 24, false);
	faces.addAnimByPrefix('ifu', 'ifu', 24, false);
	faces.addAnimByPrefix('henry', 'henry', 24, false);
	faces.addAnimByPrefix('torrent', 'torrent', 24, false);
	faces.addAnimByPrefix('xeno', 'xeno', 24, false);
	faces.addAnimByPrefix('ntb', 'ntb', 24, false);
	faces.addAnimByPrefix('jammer', 'jammer', 24, false);
	faces.addAnimByPrefix('question', 'questionmark', 24, false);
	faces.scale.set(0.75, 0.75);
	faces.updateHitbox();
	faces.blend = BlendMode.MULTIPLY;
	faces.alpha = 0.001;
	faces.playAnim('gf');

	textGrpLeft = new FlxTypedGroup();
	textGrpRight = new FlxTypedGroup();

	var shucks = FlxG.random.bool(0.0001);
	var rand1 = FlxG.random.int(0, scrTxt.length - 1);
	var rand2 = FlxG.random.int(0, scrTxt.length - 1, [rand1]);

	if (!ClientPrefs.lowQuality) {
		for (j in 0...4) {
			for (i in 0...2) {
				var leftTxt = new FlxText(10, 50 + (175 * j));
				leftTxt.text = shucks ? 'SHUCKY BANGER SHUCKY BANGER SHUCKY BANGER SHUCKY BANGER ' : scrTxt[rand1];
				leftTxt.setFormat(Paths.font('rge.ttf'), 64, FlxColor.PURPLE);
				leftTxt.x += (leftTxt.width * i);
				leftTxt.shader = colorShader.shader;
				leftTxt.blend = BlendMode.MULTIPLY;
				textGrpLeft.add(leftTxt);

				var rightTxt = new FlxText(10, 135 + (175 * j));
				rightTxt.text = shucks ? 'SHUCKY BANGER SHUCKY BANGER SHUCKY BANGER SHUCKY BANGER ' : scrTxt[rand2];
				rightTxt.setFormat(Paths.font('rge.ttf'), 64, FlxColor.PURPLE);
				rightTxt.x -= (rightTxt.width * i);
				rightTxt.shader = colorShader.shader;
				rightTxt.blend = BlendMode.MULTIPLY;
				textGrpRight.add(rightTxt);
			}
		}
	}

	var bgcut = new FlxSprite(10).loadGraphic(Paths.image(directory + 'bgcut'));

	vend = new Bopper(680, -150);
	vend.loadAtlas((directory + 'vend'));
	vend.addAnimByPrefix('idle', 'bf idle', 24, false);
	vend.addAnimByPrefix('hey', 'bf yeaj', 24, false);
	vend.scale.set(0.85, 0.85);

	cassettesStory = new FlxSpriteGroup();
	cassettesBonus = new FlxSpriteGroup();
	cassettesOld = new FlxSpriteGroup();

	loadSongData();

	var nums = [-1, -1, -1];
	var id = -1;
	for (s in songs) {
		var c = makeCasette(s);

		var sec = 0;
		switch (s.section) {
			case 'STORY MODE':
				cassettesStory.add(c);
				nums[0] += 1;
				sec = 0;
			case 'BONUS':
				cassettesBonus.add(c);
				nums[1] += 1;
				sec = 1;
			case 'ORIGINAL':
				cassettesOld.add(c);
				nums[2] += 1;
				sec = 2;
		}
		c.ID = nums[sec];
		indSongs[sec].push([s.name, s.bpm]);
		indSongData[sec].push(s);

		c.x -= 500;
	}

	var border = new FlxSprite().loadGraphic(Paths.image(directory + 'border'));

	ctrl = new FlxText(10, 695);
	ctrl.setFormat(Paths.font('rge.ttf'), 24, FlxColor.WHITE);
	ctrl.text = '[${formatInput('ftab')}]:  SWITCH TABS --';

	final inst = formatInput('finst');
	final enter = formatInput('accept');

	instruct = new FlxText(ctrl.x + ctrl.width + 10, 695, '');
	instruct.setFormat(Paths.font('rge.ttf'), 24, FlxColor.WHITE);
	instruct.text = '[$inst]:  PREVIEW INSTRUMENTAL -- [$enter]:  PLAY';

	title = new FlxText(715, 5);
	title.setFormat(Paths.font('rge.ttf'), 36, FlxColor.WHITE);

	difficultySelectors = new FlxSpriteGroup();

	if (lastDifficultyName == '')
		lastDifficultyName = Difficulty.defaultDifficulty;
	curDifficulty = Math.round(Math.max(0, Difficulty.defaultDifficulties.indexOf(lastDifficultyName)));

	leftArrow = new FlxSprite(800, 100).loadGraphic(Paths.image(directory + 'arrow'));
	difficultySelectors.add(leftArrow);

	Difficulty.reset();
	if (lastDifficultyName == '') {
		lastDifficultyName = Difficulty.defaultDifficulty;
	}
	curDifficulty = Math.round(Math.max(0, Difficulty.defaultDifficulties.indexOf(lastDifficultyName)));

	sprDifficulty = new FlxSprite(0, leftArrow.y - 25);
	sprDifficulty.antialiasing = ClientPrefs.globalAntialiasing;
	sprDifficulty.blend = BlendMode.MULTIPLY;
	difficultySelectors.add(sprDifficulty);

	rightArrow = new FlxSprite(leftArrow.x + 376, leftArrow.y).loadGraphic(Paths.image(directory + 'arrow'));
	rightArrow.flipX = true;
	difficultySelectors.add(rightArrow);

	var scrsq = new FlxSprite(leftArrow.x, leftArrow.y + 125).loadGraphic(Paths.image(directory + 'score_square'));

	scoreText = new FlxText(-200, scrsq.y, FlxG.width - 6, "", 32);
	scoreText.setFormat(Paths.font("Digital.otf"), 48, FlxColor.PURPLE, FlxTextAlign.RIGHT);

	// instruct.alpha = 0;
	// FlxTween.tween(instruct, {alpha: 1}, 1.45, {type: 4});

	add(colorbg);
	add(bg);
	add(faces);
	if (!ClientPrefs.lowQuality) {
		add(textGrpLeft);
		add(textGrpRight);
	}
	add(bgcut);
	add(vend);
	add(scrsq);
	add(scoreText);
	add(cassettesStory);
	add(cassettesBonus);
	add(cassettesOld);
	add(border);
	add(ctrl);
	add(instruct);
	add(title);
	add(difficultySelectors);

	if (transgender) {
		instruct.y += 100;

		if (!ClientPrefs.lowQuality) {
			for (i in textGrpLeft) {
				i.x += 110;
				i.alpha = 0;
				FlxTween.tween(i, {alpha: 1}, 0.5, {startDelay: 0.25});
			}
			for (i in textGrpRight) {
				i.x -= 110;
				i.alpha = 0;
				FlxTween.tween(i, {alpha: 1}, 0.5, {startDelay: 0.25});
			}
		}

		FlxG.sound.play(Paths.sound('menus/slide_up_vending'));
		vend.y += 720;
		FlxTween.tween(vend, {y: -150}, 0.7, {ease: FlxEase.quintOut});
		border.scale.set(1.25, 1.25);
		FlxTween.tween(border.scale, {x: 1, y: 1}, 0.7, {ease: FlxEase.quintOut});

		title.y -= 100;
		FlxTween.tween(title, {y: title.y + 100}, 0.7, {ease: FlxEase.quintOut});

		scrsq.x += 400;
		FlxTween.tween(scrsq, {x: scrsq.x - 400}, 0.7, {ease: FlxEase.quintOut});

		for (c in getCurrentSectionGrp().members) {
			c.visible = true;
			var tg = c.ID - curSelected;

			c.x = 175 + (45 * tg) + (tg == 0 ? 125 : 0) - 1280;
			c.y = 255 + (200 * tg);

			FlxTween.tween(c, {x: c.x + 1280}, 0.7, {ease: FlxEase.quintOut, startDelay: 0.1 * c.ID});
		}
		for (i in [leftArrow, rightArrow, sprDifficulty]) {
			i.y -= 300;
			FlxTween.tween(i, {y: i.y + 300}, 0.7, {ease: FlxEase.quintOut});
		}

		FlxTween.tween(instruct, {y: 697}, 0.7, {ease: FlxEase.quintOut});

		FlxTimer.wait(0.75, () -> {
			transgender = false;
			FlxG.save.data.fromMain = false;
			for (c in getCurrentSectionGrp().members)
				FlxTween.cancelTweensOf(c);
		});
	}

	newSongs = new FlxSprite(620, 510).setFrames(Paths.getSparrowAtlas('menus/freeplay/NEW_SONGS'));
	newSongs.animation.addByPrefix('idle', 'NEWSONGS', 24, true);
	newSongs.animation.play('idle');
	newSongs.setScale(0.6, 0.6);
	newSongs.alpha = 0;
	add(newSongs);

	changeDiff(1);
	changeSection(false);
	if (FlxG.save.data.freeplayCur == null)
		FlxG.save.data.freeplayCur = 0;

	if (FlxG.save.data.freeplaySec != null) {
		if (FlxG.save.data.freeplaySec != 2) {
			for (i in 0...FlxG.save.data.freeplaySec)
				changeSection(false);
			changeSelection(FlxG.save.data.freeplayCur, false);
		} else {
			// annoying
			changeSelection(1, false);
			changeSelection(-1, false);
		}
	}

	ModPlugin.instance.callOnPlugin('Utils', 'setMouseGraphic', [false]);
	FlxG.mouse.visible = true;

	xButton = new FlxSprite(1280, 20).loadGraphic(Paths.image('UI/window/x'));
	xButton.scale.set(0.5, 0.5);
	xButton.updateHitbox();
	xButton.x = 1280 - xButton.width - 10;
	add(xButton);

	ModPlugin.instance.callOnPlugin('Utils', 'saveFix', []);

	var save = FlxG.save.data.completedMenuShit.get('freeplay');
	if (save == false || save == null) {
		FlxG.save.data.completedMenuShit.set('freeplay', true);
		FlxG.save.flush();
	}

	turboGroup = new TurboControlGroup();
	add(turboGroup);
	
	turboDown = TurboControl.fromAction('ui_down');
	turboDown.rate = 1/10;
	turboDown.initialDelay = 0.35;
	turboGroup.add(turboDown);
	
	turboUp = TurboControl.fromAction('ui_up');
	turboUp.rate = 1/10;
	turboUp.initialDelay = 0.35;
	turboGroup.add(turboUp);
}

function loadSongData() {
	if (hasOld)
		titles.push("ORIGINAL");

	var retroID = 0;
	var jammerID = 0;

	final json = Json.parse(FunkinAssets.getContent(Paths.modFolders('data/freeplay.json')));
	for (i in 0...json.data.length) {
		final data = json.data[i];
		songs.insert(i, data);

		if (data.name == 'Try Harder') {
			if (!hasOld)
				retroID = i;
			jammerID = i;
		}
	}

	if (hasOld) {
		var id = 0;
		for (i in songs.length...json.og.length + songs.length) {
			final data = json.og[id];
			songs.insert(i, data);

			id++;
		}

		retroID = songs.length;
	}

	songs.insert(retroID, {
		name: "soretro",
		icon: "retro",
		section: hasOld ? "ORIGINAL" : "BONUS",
		bpm: 82.5,
		label: "Legacy"
	});

	if (ModPlugin.instance.callOnPlugin('Utils', 'getP1Percent') + ModPlugin.instance.callOnPlugin('Utils', 'getV1Percent') > 115) {
		songs.insert(jammerID, {
			name: "115 Jammer",
			icon: "jammer",
			section: "BONUS",
			bpm: 80,
			label: "Madness"
		});
	}

	if (chicken)
		songs.insert(4, {
			name: "Bobos Chicken",
			icon: "dd",
			section: "STORY MODE",
			bpm: 100.5,
			label: "Bobos"
		});
}

function onBeatHit() {
	vend.dance(true);
}

function freeplayInst() {
	if (titles[curSection] == 'ORIGINAL')
		return;

	var song = indSongs[curSection][curSelected];

	var path = Paths.findFileWithExts('songs/' + Paths.sanitize(song[0]) + "/audio/Inst", ['ogg'], null, true);
	var streamedSong = FunkinAssets.getVorbisSound(path);

	canSelect = false;
	var time = 0.5;

	FlxTween.cancelTweensOf(FlxG.sound.music);
	FlxTween.cancelTweensOf(FlxG.camera);

	FlxTween.tween(colorShader, {saturation: -0.8}, time);
	FlxTween.tween(FlxG.camera, {zoom: 1.1}, time, {ease: FlxEase.quartOut});
	FlxTween.tween(FlxG.sound.music, {pitch: 0, volume: 0}, time, {
		onComplete: () -> {
			FunkinSound.playMusic(streamedSong);
			Conductor.bpmChangeMap.resize(0);
			Conductor.bpm = song[1];
			vend.dance(true);
			FlxTween.tween(FlxG.camera, {alpha: 1, zoom: 1}, 0.5, {startDelay: 0.05, ease: FlxEase.bounceOut});
			canSelect = true;
		}
	});
}

var e:Float = 0;

function onUpdate(elapsed) {
	if (FlxG.sound.music != null)
		Conductor.songPosition = FlxG.sound.music.time;

	if (!ClientPrefs.lowQuality) {
		for (i in textGrpLeft) {
			i.x -= 1 * FlxG.sound.music.pitch * (elapsed * 240);
			if (i.x <= -i.width)
				i.x = i.width;
		}
		for (i in textGrpRight) {
			i.x += 1 * FlxG.sound.music.pitch * (elapsed * 240);
			if (i.x >= i.width)
				i.x = -i.width;
		}
	}

	if (!transgender) {
		if (setPos) {
			randomizeTexts();
			setCasettePos(elapsed);

			e += 22.5 * elapsed;
			newSongs.angle = Math.sin((e * 0.15)) * 4;
			newSongs.alpha = FlxMath.lerp(newSongs.alpha, songAhead ? 1 : 0, FlxMath.bound(elapsed * 4.5, 0, 1));
			newSongs.y = FlxMath.lerp(newSongs.y, songAhead ? 510 : 720, FlxMath.bound(elapsed * 6, 0, 1));
		}

		if (ClientPrefs.inDevMode) {
			if (FlxG.keys.justPressed.R) {
				final song = Paths.sanitize(indSongs[curSection][curSelected][0]);
				final index = FlxG.save.data.completedSongs.indexOf(song);
				FlxG.save.data.completedSongs[index] = 'die foid';
				FlxG.resetState();
			}

			if (FlxG.keys.justPressed.ONE) {
				final song = Paths.sanitize(indSongs[curSection][curSelected][0]);
				final index = FlxG.save.data.completedSongs.indexOf(song);
				trace(index);
				if (index == -1) {
					FlxG.save.data.freeplayCur = curSelected;
					FlxG.save.data.freeplaySec = curSection;

					FlxG.save.data.completedSongs.push(song);
					FlxG.resetState();
				}
			}
		}

		if (canSelect) {
			var shiftMult:Int = 1;
			if (FlxG.keys.pressed.SHIFT)
				shiftMult = 3;

			if(turboUp.PRESSED)
				changeSelection(-shiftMult, true);
			if(turboDown.PRESSED)
				changeSelection(shiftMult, true);
			if (FlxG.mouse.wheel != 0)
				changeSelection(-FlxG.mouse.wheel, true);

			if (controls.checkCustom('ftab-press'))
				changeSection(1);

			if (controls.UI_LEFT_P)
				changeDiff(-1);
			if (controls.UI_RIGHT_P)
				changeDiff(1);

			if (controls.ACCEPT)
				loadSong();
			if (controls.checkCustom('finst-press')) {
				if (isSongUnlocked(indSongData[curSection][curSelected]))
					freeplayInst();
				else {
					FlxG.sound.play(Paths.sound('menus/FLASHING_DISCLAIMER'), 0.4);
					FlxTween.cancelTweensOf(FlxG.camera);
					FlxG.camera.zoom = 1.1;
					FlxG.camera.scrollAngle += 2;

					FlxTween.tween(FlxG.camera, {zoom: 1, scrollAngle: 0}, 0.4, {ease: FlxEase.bounceOut});
				}
			}

			if (controls.BACK) {
				canSelect = false;
				FlxG.sound.play(Paths.sound("cancelMenu"));
				FlxG.switchState(() -> new MainMenuState());
			}

			var overlaps = [leftArrow, rightArrow, ctrl, getCurrentSongBox(), xButton];
			if (curSelected != 0)
				overlaps.push(getSpecificSongBox(curSelected - 1));
			if (curSelected != (indSongs[curSection].length - 1))
				overlaps.push(getSpecificSongBox(curSelected + 1));

			for (i in overlaps) {
				if (i != null) {
					if (FlxG.mouse.overlaps(i)) {
						ModPlugin.instance.callOnPlugin('Utils', 'setMouseGraphic', [true]);
						break;
					} else
						ModPlugin.instance.callOnPlugin('Utils', 'setMouseGraphic', [false]);
				}
			}

			if (FlxG.mouse.overlaps(xButton))
				xButton.loadGraphic(Paths.image("UI/window/x2"));
			else
				xButton.loadGraphic(Paths.image("UI/window/x"));

			if (FlxG.mouse.justPressed) {
				if (FlxG.mouse.overlaps(xButton)) {
					FlxG.sound.play(Paths.sound("cancelMenu"));
					// ScriptedTransition.setTransition('SimpleSticker');
					FlxG.switchState(() -> new MainMenuState());
				}

				if (FlxG.mouse.overlaps(leftArrow))
					changeDiff(-1);
				if (FlxG.mouse.overlaps(rightArrow))
					changeDiff(1);
				if (FlxG.mouse.overlaps(ctrl))
					changeSection(true);

				if (FlxG.mouse.overlaps(getCurrentSongBox()))
					loadSong();
				if (curSelected != (indSongs[curSection].length - 1) && FlxG.mouse.overlaps(getSpecificSongBox(curSelected + 1)))
					changeSelection(getSpecificSongBox(curSelected + 1).ID - curSelected, true);
				if (curSelected != 0 && FlxG.mouse.overlaps(getSpecificSongBox(curSelected - 1)))
					changeSelection(getSpecificSongBox(curSelected - 1).ID - curSelected, true);
			}
		}

		lerpScore = Math.floor(FlxMath.lerp(lerpScore, intendedScore, FlxMath.bound(elapsed * 24, 0, 1)));
		lerpRating = FlxMath.lerp(lerpRating, intendedRating, FlxMath.bound(elapsed * 12, 0, 1));

		if (Math.abs(lerpScore - intendedScore) <= 10)
			lerpScore = intendedScore;
		if (Math.abs(lerpRating - intendedRating) <= 0.01)
			lerpRating = intendedRating;

		var ratingSplit:Array<String> = Std.string(MathUtil.floorDecimal(lerpRating * 100, 2)).split('.');
		if (ratingSplit.length < 2) { // No decimals, add an empty space
			ratingSplit.push('');
		}

		while (ratingSplit[1].length < 2) { // Less than 2 decimals in it, add decimals then
			ratingSplit[1] += '0';
		}

		scoreText.text = FlxStringUtil.formatMoney(lerpScore, false);

		if (colorShader != null) {
			colorShader.hue = FlxMath.lerp(colorShader.hue, titles[curSection] == 'BONUS' ? 0.25 : 0, FlxMath.bound(elapsed * 12, 0, 1));
			colorShader.saturation = FlxMath.lerp(colorShader.saturation, titles[curSection] == 'ORIGINAL' ? -1 : 0, FlxMath.bound(elapsed * 12, 0, 1));
		}
	}
}

function setCasettePos(elapsed) {
	for (c in getCurrentSectionGrp().members) {
		var tg = c.ID - curSelected;
		var tagged = c.members.length > 3;

		c.x = FlxMath.lerp(c.x, 175 + (45 * tg) + (tg == 0 ? 125 : 0), FlxMath.bound(elapsed * 18, 0, 1));
		c.y = FlxMath.lerp(c.y, 255 + ((tagged ? 220 : 205) * tg), FlxMath.bound(elapsed * 18, 0, 1));
	}
}

function checkSongAhead() {
	songAhead = false;

	if (titles[curSection] != 'ORIGINAL' && curSelected != getCurrentSectionGrp().members.length - 1) {
		for (i in (curSelected)...indSongData[curSection].length) {
			var d = indSongData[curSection][i];

			var ind = (FlxG.save.data.completedSongs.indexOf(Paths.sanitize(d.name)));

			if (ind < 0 && d.name != indSongData[curSection][curSelected].name) {
				songAhead = true;
				break;
			}
		}
	}
}

function changeSelection(change, sound) {
	if (getCurrentSectionGrp().length > 1) {
		if (sound)
			FlxG.sound.play(Paths.sound('scrollMenu'));
		curSelected += change;

		if (curSelected > getCurrentSectionGrp().length - 1) {
			curSelected = 0;
			songAhead = false;
		}

		if (curSelected < 0)
			curSelected = getCurrentSectionGrp().length - 1;

		if (isSongUnlocked(indSongData[curSection][curSelected]) && faces.hasAnim(indSongData[curSection][curSelected].icon))
			changeFace(indSongData[curSection][curSelected].icon);
		else
			changeFace('question');

		checkSongAhead();
		getScoreShit();
	}
}

function changeSection(sound) {
	if (sound)
		FlxG.sound.play(Paths.sound('cancelMenu'));
	for (m in getEveryGroupButCurrent())
		m.alpha = 0;

	FlxTween.tween(getCurrentSectionGrp(), {alpha: 0, x: getCurrentSectionGrp().x - 200}, 0.15);
	getCurrentSectionGrp().visible = true;

	curSelected = 0;
	curSection += 1;

	if (curSection > titles.length - 1)
		curSection = 0;
	if (curSection < 0)
		curSeciton = titles.length - 1;

	if (curSection == 1 && !fullAccess) {
		if (hasOld)
			curSection = titles.length - 1;
		else
			curSection = 0;
	}

	FlxTween.cancelTweensOf(getCurrentSectionGrp());

	title.text = '[${titles[curSection]}] - FREEPLAY';
	title.x = FlxG.width - title.width - 65;
	FlxTween.tween(getCurrentSectionGrp(), {alpha: 1}, 0.125);
	changeSelection(0, false);

	DiscordClient.changePresence('Browsing Freeplay', '[ ' + titles[curSection] + ' ]');
}

function changeFace(name) {
	if (faces.getAnimName() != name) {
		faces.playAnim(name, true);

		faces.updateHitbox();
		facesXvalue = (250 - (faces.width / 2));
		faces.y = 370 - (faces.height / 2);

		FlxTween.cancelTweensOf(faces);
		faces.x = 300;
		faces.alpha = 0;
		FlxTween.tween(faces, {alpha: 0.6}, 0.3);
		FlxTween.tween(faces, {x: facesXvalue}, 0.55, {ease: FlxEase.cubeOut});
	}

	switch (curSection) {
		case 0:
			faces.color = 0xFF945c96;
		case 1:
			faces.color = 0xFF8f5400;
		case 2:
			faces.color = 0xFF8a8a8a;
	}
}

var tweenDifficulty:FlxTween;
var diffs = ['easy', 'normal', 'hard'];

function changeDiff(change:Int = 0) {
	curDifficulty += change;

	if (curDifficulty < 0)
		curDifficulty = Difficulty.difficulties.length - 1;
	if (curDifficulty >= Difficulty.difficulties.length)
		curDifficulty = 0;

	var diff:String = Difficulty.difficulties[curDifficulty];
	var newImage:FlxGraphic = Paths.image('menus/freeplay/freeplay_${diff.toLowerCase()}');
	if (sprDifficulty.graphic != newImage) {
		sprDifficulty.loadGraphic(newImage);
		sprDifficulty.x = leftArrow.x + 60;
		sprDifficulty.x += (308 - sprDifficulty.width) / 3;
		sprDifficulty.y -= 35;
		sprDifficulty.alpha = 0;

		if (tweenDifficulty != null)
			tweenDifficulty.cancel();
		tweenDifficulty = FlxTween.tween(sprDifficulty, {y: leftArrow.y - 25, alpha: 1}, 0.1, {
			onComplete: function(twn:FlxTween) {
				tweenDifficulty = null;
			}
		});
	}
	lastDifficultyName = diff;
	getScoreShit();
}

var flashing = false;

function loadSong() {
	var song = indSongs[curSection][curSelected][0];

	for (i in flashingSongs) {
		if (i == song)
			flashing = true;
	}

	if (flashing && titles[curSection] != 'ORIGINAL' && canSelect)
		openFlashingMenu();
	else
		realSongLoad();
}

function openFlashingMenu() {
	canSelect = false;
	openSubState(new ScriptedSubstate('Flashing'));
}

function onCloseSubState() {
	if (flashing)
		realSongLoad();
}

function realSongLoad() {
	vend.canDance = false;
	vend.playAnim('hey', true);

	var song = indSongs[curSection][curSelected][0];

	canSelect = false;
	setPos = false;
	FlxG.mouse.visible = false;
	FlxG.sound.play(Paths.sound('confirmMenu'));
	FlxG.camera.flash(FlxColor.PURPLE, 0.325);

	FlxTween.tween(FlxG.sound.music, {pitch: 0, volume: 0}, 1.25, {
		onComplete: () -> {
			FlxG.sound.music.stop();
		}
	});

	FlxTween.tween(FlxG.camera, {zoom: 1.125}, 0.625, {ease: FlxEase.quartOut});
	for (m in getCurrentSectionGrp().members) {
		var tg = m.ID - curSelected;
		if (tg == 0) {
			m.members[2].animation.play('select');
			FlxTween.tween(m, {x: ((FlxG.width - m.width) / 2) + 100}, 0.325, {ease: FlxEase.quintOut});
		} else
			FlxTween.tween(m, {x: m.x - 200, alpha: 0}, 0.325, {ease: FlxEase.quadIn});

		new FlxTimer().start(0.5, (t) -> {
			FlxG.camera.fade(FlxColor.BLACK, 1);
		});
	}

	var dir = titles[curSection] == 'ORIGINAL' && song != 'soretro' ? 'old-dsides' : 'new-dsides';
	if (Mods.currentModDirectory == 'new-dsides') {
		if (dir == 'old-dsides')
			ModPlugin.instance.callOnPlugin('Utils', 'setDirectory', ['old-dsides']);
	}
	// var songLowercase:String = Paths.formatToSongPath(song);

	PlayState.prepareForSong(song, curDifficulty, false);

	PlayState.isStoryMode = false;

	if (song == 'Bobos Chicken')
		FlxG.sound.play(Paths.sound("the legendary screaming chicken on a tree memes funny shorts humor"));

	new FlxTimer().start(1.1, (t) -> {
		if (FlxG.keys.pressed.SHIFT) {
			FlxG.switchState(() -> {
				new OLDChartEditorState();
			}, true);
		} else {
			final trans = dir == 'old-dsides' ? FunkinTransitionState.FADE : FunkinTransitionState.SCRIPTED("Sticker");

			CoolUtil.switchState(() -> {
				new PlayState();
			}, trans);
		}
	});

	FlxG.save.data.freeplayCur = curSelected;
	FlxG.save.data.freeplaySec = curSection;
}

function getCurrentSectionGrp() {
	return titles[curSection] == 'STORY MODE' ? cassettesStory : (titles[curSection] == 'BONUS' ? cassettesBonus : cassettesOld);
}

function getCurrentSongBox() {
	for (i in getCurrentSectionGrp()) {
		if (i.ID == curSelected)
			return i;
	}
}

function getSpecificSongBox(id) {
	for (i in getCurrentSectionGrp()) {
		if (i.ID == id)
			return i;
	}
}

function getEveryGroupButCurrent() {
	var list = [cassettesStory, cassettesBonus, cassettesOld];
	list.remove(getCurrentSectionGrp());
	return list;
}

function getScoreShit() {
	if (indSongs.length > 0 && indSongs != null) {
		if (indSongs[curSection] != null) {
			intendedScore = Highscore.getScore(indSongs[curSection][curSelected][0], curDifficulty);
			intendedRating = Highscore.getRating(indSongs[curSection][curSelected][0], curDifficulty);
		}
	}
}

var fuck = new StringMap();
fuck.set("");
var randomTexts = [];

function isSongUnlocked(song) {
	var _song = Paths.sanitize(song.name.toLowerCase());

	return (FlxG.save.data.completedSongs.indexOf(_song) != -1 || song.section == 'ORIGINAL');
}

var p1songs = ModPlugin.instance.callOnPlugin('Utils', 'getP1Songs');

function makeCasette(song) {
	var c = new FlxSpriteGroup();
	var unlocked:Bool = isSongUnlocked(song);
	final newCheck = p1songs.contains(Paths.sanitize(song.name)) && !unlocked;
	final fcCheck = unlocked && FlxG.save.data.missTracker.get(Paths.sanitize(song.name)) == 0;

	var tape = new FlxSprite().setFrames(Paths.getSparrowAtlas(directory + 'tape'));
	tape.animation.addByPrefix('idle', (unlocked ? song.label : 'Blank'), 24, true);
	tape.animation.play('idle');
	// tape.updateHitbox();
	c.add(tape);

	var name = new FlxText(tape.x + 25, tape.y + 23);
	name.text = song.name;
	name.setFormat(Paths.font('rge.ttf'), 24, 0xFFff2dfe);
	c.add(name);
	if (!unlocked) {
		randomTexts.push(name);
		shuffle();
	}

	var icon = new FlxSprite();
	icon.frames = Paths.getSparrowAtlas(directory + 'icons/' + (unlocked ? song.icon : 'question'));
	icon.animation.addByIndices('idle', 'Select', [0], "", 24, true);
	icon.animation.addByPrefix('select', 'Select', 24, false);
	icon.animation.play('idle');
	icon.scale.set(2.5, 2.5);
	icon.updateHitbox();
	icon.setPosition(tape.x - icon.width, tape.y + (tape.height - icon.height) / 2);
	icon.antialiasing = false;
	c.add(icon);

	if (newCheck) {
		var label = new FlxSprite().loadGraphic(Paths.image(directory + 'new label'));
		label.setScale(0.5, 0.5);
		label.setPosition(tape.x + tape.width - (tape.width - label.width) / 2, tape.y - 10);
		label.alpha = 1;
		label.angle = -3;
		c.add(label);

		FlxTween.tween(label, {angle: 3}, 0.7, {type: 4});
	}

	if (fcCheck) {
		if (song.section == 'ORIGINAL' && song.name != 'soretro')
			return c;

		var fcStamp = new FlxSprite().loadGraphic(Paths.image(directory + 'fc label'));
		fcStamp.setScale(0.125, 0.125);
		fcStamp.setPosition((tape.x + tape.width) - fcStamp.width - 4, (tape.y + tape.height) - fcStamp.height - 10);
		fcStamp.angle = 3;
		c.add(fcStamp);
	}

	return c;
}

var timer = 0;

function randomizeTexts() {
	timer += 50 * FlxG.elapsed;

	if (timer >= 7) {
		timer = 0;
		shuffle();
	}
}

function shuffle() {
	if (randomTexts.length > 0) {
		for (i in randomTexts) {
			var t = (i.text.split(''));
			for (j in 0...t.length - 1) {
				t[j] = t[j].toLowerCase();

				if (FlxG.random.bool(50))
					t[j] = t[j].toUpperCase();
			}
			ScriptedFlxRandom.shuffle(t);

			i.text = t.join();
		}
	}
}

function formatInput(input) {
	final binds = ClientPrefs.keyBinds.get(input);
	var str = '';
	for (i in 0...binds.length) {
		final bind = binds[i];
		final format = InputFormatter.getKeyName(bind);
		if (format != '---') {
			str += format;
		}
		if (i != binds.length - 1)
			str += ' / ';
	}
	if (str.endsWith('/ '))
		str = str.replace(' / ', '');

	return str.toUpperCase();
}
