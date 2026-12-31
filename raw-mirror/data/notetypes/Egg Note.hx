import funkin.backend.Conductor;
import openfl.filters.ShaderFilter;
import flixel.math.FlxRect;

var level:Float = 100;
var levelLerp:Float = level;
var mechanicActive:Bool = false;
var blend:FlxSprite;
//var totalElapsed:Float = 0;

function setupNote(note) {
	note.reloadNote('egg/', 'UI/game/notes/NOTE_assets');
	note.noAnimation = false;
	note.canMiss = true;
	note.hitCausesMiss = false;
	note.rgbEnabled = false;
	note.setCustomColor([0xff210A00, 0xff914D16, 0xffE69825]);
	note.scaleMod = 1.8;
	note.updateHitbox();
	note.earlyHitMult = 0.5;
}

function postSpawnNote(note) {
	note.rgbEnabled = false;
}

function onLoad(){
	if(ClientPrefs.mechanics)
	{
		eggCam = new FlxCamera(0, 0, 1280, 720, 1);
		FlxG.cameras.insert(eggCam, FlxG.cameras.list.indexOf(camOther), false);
		eggCam.bgColor = 0x0;

		eggCam.crossCameraBlending = true;

		gradientDiddy = new FlxSprite(0,0).loadGraphic(Paths.image('vignette'));
		gradientDiddy.cameras = [eggCam];
		gradientDiddy.color = 0xff572D0D;
		gradientDiddy.blend = BlendMode.COLOR;
		add(gradientDiddy);

		//UP LAYER

		layer3up = new FlxSprite(-10, -25);
		layer3up.frames = Paths.getSparrowAtlas("UI/game/exe/Too_Slow_UI");
		layer3up.animation.addByPrefix('idle', 'Layer3Up', 24, true);
		layer3up.animation.play('idle');
		layer3up.cameras = [eggCam];
		layer3up.zIndex = -50;
		//layer3up.setGraphicSize(Std.int(layer3up.width * 0.8));
		add(layer3up);

		layer2up = new FlxSprite(-30, -40);
		layer2up.frames = Paths.getSparrowAtlas("UI/game/exe/Too_Slow_UI");
		layer2up.animation.addByPrefix('idle', 'Layer2Up', 24, true);
		layer2up.animation.play('idle');
		layer2up.cameras = [eggCam];
		layer2up.zIndex = -50;
		//layer2up.setGraphicSize(Std.int(layer2up.width * 0.8));
		add(layer2up);

		layer1up = new FlxSprite(-50, -60);
		layer1up.frames = Paths.getSparrowAtlas("UI/game/exe/Too_Slow_UI");
		layer1up.animation.addByPrefix('idle', 'Layer1Up', 24, true);
		layer1up.animation.play('idle');
		layer1up.cameras = [eggCam];
		layer1up.zIndex = -50;
		//layer1up.setGraphicSize(Std.int(layer1up.width * 0.8));
		add(layer1up);

		//BOTTOM LATER

		layer3down = new FlxSprite(50, 390);
		layer3down.frames = Paths.getSparrowAtlas("UI/game/exe/Too_Slow_UI");
		layer3down.animation.addByPrefix('idle', 'Layer3Bottom', 24, true);
		layer3down.animation.play('idle');
		layer3down.cameras = [eggCam];
		layer3down.zIndex = -50;
		//layer3down.setGraphicSize(Std.int(layer3down.width * 0.8));
		layer3down.visible = true;
		add(layer3down);

		layer2down = new FlxSprite(-85, 370);
		layer2down.frames = Paths.getSparrowAtlas("UI/game/exe/Too_Slow_UI");
		layer2down.animation.addByPrefix('idle', 'Layer2Bottom', 24, true);
		layer2down.animation.play('idle');
		layer2down.cameras = [eggCam];
		layer2down.zIndex = -50;
		//layer2down.setGraphicSize(Std.int(layer2down.width * 0.8));
		layer2down.visible = true;
		add(layer2down);

		layer1down = new FlxSprite(-55, 525);
		layer1down.frames = Paths.getSparrowAtlas("UI/game/exe/Too_Slow_UI");
		layer1down.animation.addByPrefix('idle', 'Layer1Bottom', 24, true);
		layer1down.animation.play('idle');
		layer1down.cameras = [eggCam];
		layer1down.zIndex = -50;
		//layer1down.setGraphicSize(Std.int(layer1down.width * 0.8));
		layer1down.visible = true;
		add(layer1down);

		//OTHER
		barEmpty = new FlxSprite(1115, 89);
		barEmpty.frames = Paths.getSparrowAtlas("UI/game/exe/Too_Slow_UI");
		barEmpty.animation.addByPrefix('idle', 'Barinside', 0, true);
		barEmpty.animation.play('idle');
		barEmpty.animation.curAnim.curFrame = 0;
		barEmpty.cameras = [eggCam];
		barEmpty.zIndex = 2;
		barEmpty.setGraphicSize(Std.int(barEmpty.width * 0.26));
		add(barEmpty);
		
		barFull = new FlxSprite(1115, 89);
		barFull.frames = Paths.getSparrowAtlas("UI/game/exe/Too_Slow_UI");
		barFull.animation.addByPrefix('idle', 'Barinside', 0, true);
		barFull.animation.play('idle');
		barFull.animation.curAnim.curFrame = 1;
		barFull.cameras = [eggCam];
		barFull.zIndex = 2;
		barFull.blend = BlendMode.ADD;
		barFull.setGraphicSize(Std.int(barFull.width * 0.26));
		barFull.clipRect = new FlxRect(0, 0, barFull.width, barFull.height);
		add(barFull);

		bar1 = new FlxSprite(1120, 70);
		bar1.frames = Paths.getSparrowAtlas("UI/game/exe/Too_Slow_UI");
		bar1.animation.addByPrefix('idle', 'Barfinal', 24, true);
		bar1.animation.play('idle');
		bar1.cameras = [eggCam];
		bar1.zIndex = 2;
		bar1.setGraphicSize(Std.int(bar1.width * 0.7));
		add(bar1);

		bar1.x += 200;

		for (i in [layer2up,layer2down])
			i.color = 0xffB3B3B3;

		for (i in [layer3up,layer3down])
			i.color = 0xff757575;
	}
}

function onUpdate(elapsed){
	if(ClientPrefs.mechanics)
	{
		levelLerp = FlxMath.lerp(levelLerp, level, FlxMath.bound(elapsed * 5, 0, 1));
		//trace(level);

		layer3down.y = 390 + (levelLerp*3.5);
		layer2down.y = 370 + (levelLerp*4);
		layer1down.y = 525 + (levelLerp*4.5);

		layer3up.y = -25 - (levelLerp*3.5);
		layer2up.y = -40 - (levelLerp*4);
		layer1up.y = -60 - (levelLerp*4.5);

		barEmpty.x = bar1.x +45;
		barFull.x = barEmpty.x;

		barFull.clipRect.y = barFull.height * (levelLerp*0.01);
		gradientDiddy.alpha = (100-levelLerp) *0.01;

		if(level <= 0)
			level = 0;
	}
}

function goodNoteHit(note) {
	if(mechanicActive)
	{
		if(note.noteType == 'Egg Note' && level > 0)
			level -= 12;		
		else 
			level += 0.125;
	}
}

function onStepHit() {
	if (game.health > 0.05)
		game.health -= (100-levelLerp) *0.0003;
}

function onEvent(eventName, value1, value2)
{
	if (ClientPrefs.mechanics)
	{
		switch (eventName)
		{
			case 'Song Events':
				switch (value1)
				{
					case 'TooSlow':
						switch (value2)
						{
							case 'cameraFree':
								mechanicActive = true;
								FlxTween.tween(bar1, {x: 1120}, (60 / Conductor.bpm)*4, {ease: FlxEase.expoOut});
							case 'bye':
								FlxTween.tween(bar1, {x: 1320}, (60 / Conductor.bpm)*4, {ease: FlxEase.expoInOut});
						}
				}
		}
	}
}
