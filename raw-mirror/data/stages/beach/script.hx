import openfl.filters.ShaderFilter;
import funkin.backend.FunkinCamera;

final curSong = Paths.sanitize(PlayState.SONG.song);

var skew = newShader('3D Floor');
var sand:FlxSprite;
var bgCameos:FlxSpriteGroup;
var camBeach:FunkinCamera;
var camSkew:FunkinCamera;

var boom_bash_cameos:Array<Array<String>> = [
	['MattandShaggy', 'Jim', 'licorice', 'niblet', 'nikku'], // background
	['DadnMe', 'SMCharacters', 'SkarletandMora', 'alienhominid', 'enaandfroggy'] // foreground
];

var overhead_cameos:Array<Array<String>> = [
	['Blockhead', 'CarolandSunday', 'FancyPantsandMeatBoy', 'MMandDD', 'MaroonAndBlue'], //background
	['BoyAndGirl', 'DroopyandGoosebumps', 'GarcelloAndAnnie', 'NeneAndDarnell', 'QT'] //foreground
];

var ys = [485, 425, 540, 590, 480];

function onLoad() {
	camGame.bgColor = 0x0;
	camBeach = new FunkinCamera(0, 0, 1280, 720);
	camBeach.bgColor = 0x0;
	camSkew = new FunkinCamera(0, 0, 1280, 720);
	camSkew.bgColor = 0x0;
	FlxG.cameras.insert(camBeach, 0, false);
	FlxG.cameras.insert(camSkew, 1, false);

	var sky = makeSpr(0, 0, 'whittysky');
	sky.scrollFactor.set(0.26, 0.2);
	sky.screenCenter();
	sky.y += 50;
	sky.camera = camBeach;
	add(sky);

	var sun = makeSpr(350,-300,'sun');
	sun.scrollFactor.set(0.24, 0.2);
	sun.y += PlayState.SONG.song.toLowerCase() == 'overhead' ? 120 : -100;
	sun.camera = camBeach;
	// sun.alpha = 0.8;
	add(sun);

	sand = makeSpr(0, 0, 'whittysand');
	sand.scrollFactor.set(0.3, sky.scrollFactor.y);
	sand.screenCenter();
	sand.camera = camSkew;
	sand.y += 20;
	sand.shader = skew;
	add(sand);

	if(!ClientPrefs.lowQuality){
		bgCameos = new FlxSpriteGroup(0,80);

		var bg_chars:Array<String>;
		switch(songName){
			case "Boom Bash": bg_chars = boom_bash_cameos[0];
			case "Overhead": bg_chars = overhead_cameos[0];
		}
		var id = -1;
		for (i in bg_chars) {
			id += 1;
			var spr = makeBackSprite(id, 'cameos' + (songName == 'Overhead' ? '2' : ''));
			spr.animation.addByPrefix('idle', i, 24, true);
			spr.animation.play('idle');
			bgCameos.add(spr);
		}
		add(bgCameos);
	}

	var umb = makeSpr(0, 0, 'whittyumbrella');
	umb.scrollFactor.set(0.66, 0.66);
	umb.screenCenter();
	umb.y += 50;
	add(umb);

	var floor = makeSpr(0, 0, 'whittyfloor');
	floor.screenCenter();
	add(floor);

	if(!ClientPrefs.lowQuality){
		frontCameos = new FlxTypedGroup();
		frontCameos.zIndex = 999;
		add(frontCameos);

		var fg_chars:Array<String>;
		switch(songName){
			case "Boom Bash": fg_chars = boom_bash_cameos[1];
			case "Overhead": fg_chars = overhead_cameos[1];
		}
		var id = -1;
		for (i in fg_chars) {
			id += 1;
			var spr = makeFrontSprite(id, 'cameos' + (songName == 'Overhead' ? '2' : ''));
			spr.animation.addByPrefix('idle', i, 24, true);
			spr.animation.play('idle');
			frontCameos.add(spr);
		}
	}

	for (item in [sky, sand, umb, floor]) {
		item.antialiasing = true;
	}

	if (PlayState.SONG.song.toLowerCase() == 'overhead')
	{
		skipCountdown = true;
		ys = [365, 375, 430, 555, 350];

		var cc = newShader('colorcorrection');
		cc.setFloat('brightness', -0.09);
		cc.setFloat('contrast', 1.1);
		cc.setFloat('saturation', 0.575);
		cc.setFloat('customred', 0.025);
		cc.setFloat('customgreen', 0.05);
		cc.setFloat('customblue', 0.05);
		camGame.addShader(cc);
		camBeach.addShader(cc);
		camSkew.addShader(cc);
		// camGame.crossCameraBlending = camBeach.crossCameraBlending = camSkew.crossCameraBlending = false;

		var fuck = new FlxSprite().makeGraphic(1280 * 3, 720 * 3, 0xFF6b00be);
		fuck.blend = BlendMode.SOFTLIGHT;
		fuck.alpha = 0.85;
		fuck.scrollFactor.set();
		fuck.screenCenter();
		fuck.zIndex = 999;
		fuck.camera = camOther;
		add(fuck);

		var fuck = new FlxSprite().makeGraphic(1280 * 3, 720 * 3, FlxColor.BLACK);
		fuck.camera = camOther;
		fuck.blend = BlendMode.SOFTLIGHT;
		fuck.alpha = 0.34;
		fuck.scrollFactor.set();
		fuck.screenCenter();
		fuck.zIndex = 999;
		add(fuck);

		camOther.crossCameraBlending = true;
		// camOther.crossCameraBlending = true;
	}
	camSkew.addShader(skew);
}

function makeSpr(x, y, name) {
	var sprite = new FlxSprite(x, y);
	sprite.setFrames(Paths.getSparrowAtlas('backgrounds/beach/beach'));
	sprite.animation.addByPrefix(name, name, 24, false);
	sprite.animation.play(name);

	return sprite;
}

function makeFrontSprite(id, path) {
	var spr = new FlxSprite();
	spr.frames = Paths.getSparrowAtlas('backgrounds/beach/' + path);
	spr.flipX = true;
	spr.ID = id;
	spr.scrollFactor.set(1.5, 1.1);
	spr.antialiasing = true;
	if (spr.ID == 1)
		spr.flipX = !spr.flipX;
	spr.visible = false;

	return spr;
}

function makeBackSprite(id, path) {
	var spr = new FlxSprite();
	spr.frames = Paths.getSparrowAtlas('backgrounds/beach/' + path);
	spr.scrollFactor.set(0.3, 0.2);
	spr.visible = false;

	return spr;
}

function onCreatePost() {
	initScript('data/scripts/achievements/Whitty');

	dad.forceDance = true;
	followingCams.push(camBeach);
	followingCams.push(camSkew);
	
	switch(curSong)
	{
		case 'overhead':
			snapCamToPos(600, -950, true);
			camGame.zoom = 2;
			camHUD.alpha = 0;
			FlxTween.tween(camGame, {zoom: 1.2}, 5.8);
			camGame.flash(0xFF000000, 4);
	}

	return ScriptConstants.CONTINUE_FUNC;
}

function onStepHit(){
	if (curSong == 'overhead') {
		switch(curStep){
			case 64: 
				FlxTween.tween(camGame, {zoom: 0.8}, 6.2, {ease: FlxEase.quadOut});
				defaultCamZoom = 0.8;
		}
	}
}

var canMoveBack:Bool = true;
var prevBacks = [1];

function moveBackChar(id) {
	canMoveBack = false;
	prevBacks.push(id);

	var spr = bgCameos.members[id];
	var dir = FlxG.random.bool(50) ? spr.flipX ? 1 : -1 : spr.flipX ? -1 : 1;
	spr.visible = true;

	if (dir == 1) {
		spr.flipX = false;
		spr.setPosition(1600 + spr.width, FlxG.random.float(200, 250));
		FlxTween.tween(spr, {x: -700 - spr.width}, 22);
	} else {
		spr.flipX = true;
		spr.setPosition(-700 - spr.width, FlxG.random.float(200, 250));
		FlxTween.tween(spr, {x: 1600 + spr.width}, 22);
	}
	FlxTimer.wait(22, () -> {
		canMoveBack = true;
		spr.visible = false;
		if (prevBacks.length > 2)
			prevBacks.remove(prevBacks[0]);
	});
}

var canMoveFront = true;
var prevFronts = [0, 1];

function moveFrontChar(id) {
	canMoveFront = false;
	prevFronts.push(id);

	var spr = frontCameos.members[id];
	var dir = FlxG.random.bool(50) ? -1 : 1;
	spr.visible = true;
	spr.velocity.x = 330;
	if (dir == -1) {
		spr.flipX = true;
		spr.setPosition(-2200, ys[spr.ID] + 50);
	} else {
		spr.flipX = false;
		spr.setPosition(2200, ys[spr.ID] + 50);
		spr.velocity.x *= -1;
	}
	FlxTimer.wait(15, () -> {
		canMoveFront = true;
		spr.visible = false;
		if (prevFronts.length > 2)
			prevFronts.remove(prevFronts[0]);
	});
}

var camFollowPos:Float;

function onUpdatePost(elapsed) {
	for (i in [dad, gf, boyfriend])
		i.color = 0xFFfac7a5;

	var skew_pos:Float = 0.05 * ((camFollowPos - 625) * 0.014);
	camFollowPos = FlxMath.lerp(camFollowPos, camFollow.x, FlxMath.bound(elapsed * 3, 0, 1));

	skew.setFloat('curveX', skew_pos * 0.5);

	sand.x = -880 + (skew_pos * 1200);
	
	if(!ClientPrefs.lowQuality)
		bgCameos.y = 200 * (skew_pos);
}

function onBeatHit() {
	if(ClientPrefs.lowQuality)
		return;
	
	if (canMoveFront)
		moveFrontChar(FlxG.random.int(0, 4, prevFronts));

	if (canMoveBack)
		moveBackChar(FlxG.random.int(0, 4, prevBacks));
}