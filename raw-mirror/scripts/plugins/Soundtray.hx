import funkin.objects.nodes.UniformNode;
import funkin.backend.plugins.ModPlugin;
import funkin.objects.FunkinSoundTray;
import funkin.utils.CameraUtil;
import funkin.utils.MathUtil;
import funkin.FunkinAssets;
import flixel.math.FlxRect;

// caches graphics/sounds so u can still see/hear it in the old songs directory
var graphics = [];
var volNode:UniformNode;
var sndGrp:FlxSpriteGroup;
var volSpr:FlxSprite;
var white:FlxSprite;
var box:FlxSprite;
var lastVol:Float = 0;
var delay = 0;
var intendedY:Float = -300;
var alphaTarget:Float = 0;

function onLoad() {
	FunkinSoundTray.canShow = false;

	FunkinAssets.cache.currentTrackedGraphics.addPermanentKey(Paths.mods('new-dsides/images/UI/volume/volumebox.png'));
	for (i in 1...11) {
		FunkinAssets.cache.currentTrackedGraphics.addPermanentKey(Paths.mods('new-dsides/images/UI/volume/bar$i.png'));
		graphics.push(Paths.image('UI/volume/bar$i'));
	}
	FunkinAssets.cache.currentTrackedSounds.addPermanentKey(Paths.mods('new-dsides/sounds/sound/Volup.ogg'));
	FunkinAssets.cache.currentTrackedSounds.addPermanentKey(Paths.mods('new-dsides/sounds/sound/Voldown.ogg'));
	FunkinAssets.cache.currentTrackedSounds.addPermanentKey(Paths.mods('new-dsides/sounds/sound/VolMAX.ogg'));

	sndGrp = new FlxSpriteGroup();
	sndGrp.alpha = 0;

	white = new FlxSprite(25, 27).makeGraphic(263, 80, 0xFFefadff);
	white.alpha = 0.3;
	sndGrp.add(white);

	box = new FlxSprite().loadGraphic(Paths.image('UI/volume/volumebox'));
	sndGrp.add(box);

	volSpr = new FlxSprite().loadGraphic(Paths.image('UI/volume/bar1'));
	sndGrp.add(volSpr);

	add(sndGrp);
	for (i in 0...sndGrp.members.length) {
		var un = new UniformNode(i);
		add(un);

		if (i == sndGrp.members.length - 1)
			volNode = un;
	}

	FlxG.sound.onVolumeChange.add(onChange);
	lastVol = FlxG.sound.volume;
}

var whiteAlpha:Float = 0;
var whiteScale:Float = 1;

function onChange(vol) {
	final up = vol > lastVol;
	final volSnd = vol >= 1 ? 'VolMAX' : (up ? 'Volup' : 'Voldown');

	FlxG.sound.play(Paths.sound('sound/$volSnd'), 0.4);

	final sanitizedVol = Std.int(vol * 10);
	final can = sanitizedVol > 0;

	whiteAlpha = (0.7 * sanitizedVol) / 7;
	whiteScale = sanitizedVol / 10;

	// box.loadGraphic(Paths.image('UI/volume/volumebox'));
	box.screenCenter(FlxAxes.X);
	volSpr.screenCenter(FlxAxes.X);
	white.x = box.x + 23;

	volNode.visible = volSpr.visible = can;
	if (can)
		volSpr.loadGraphic(graphics[sanitizedVol - 1]);

	delay = 1;
	lastVol = FlxG.sound.volume;
}

function onUpdate(e) {
	if (delay > 0) {
		delay -= e;
		sndGrp.camera = FlxG.cameras.list[FlxG.cameras.list.length - 1];
		intendedY = 0;
		alphaTarget = 1;

		if (delay <= 0) {
			intendedY = -volSpr.height - 10;
			alphaTarget = 0.001;
			FunkinSoundTray.flushVolumeSettings();
		}
	}

	if (white != null) {
		white.alpha = FlxMath.lerp(white.alpha, whiteAlpha * alphaTarget, e * 12);
		white.scale.y = FlxMath.lerp(white.scale.y, whiteScale, e * 12);
	}

	if (sndGrp != null) {
		sndGrp.y = MathUtil.fpsLerp(sndGrp.y, intendedY, 0.1);
		sndGrp.alpha = MathUtil.fpsLerp(sndGrp.alpha, alphaTarget, 0.25);
	}
}

function onDestroy() {
	FunkinSoundTray.canShow = true;
	FlxG.sound.onVolumeChange.remove(onChange);
}
