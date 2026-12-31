import haxe.Json;
import flixel.text.FlxText;

// Shows the song's composer / description metadata card at the start of a song.
// Ported from the NMV scripts/ComposerIntro.hx (simplified: no RPC, no custom camera).

var cardBg:FlxSprite;
var cdSpr:FlxSprite;
var songTxt:FlxText;
var compTxt:FlxText;
var cardOffset:Float = 420;
var cardShown:Bool = false;
var cardJson:Dynamic = null;
var startStep:Int = 0;

function startStepFor(song:String):Int
{
	switch (song)
	{
		case 'dad-battle': return 128;
		case 'spookeez': return 64;
		case 'ghastly': return 32;
		case 'monster': return 1087;
		case 'try-harder': return 64;
		case 'endless': return 16;
		case 'milk': return 64;
		case 'execution': return 1696;
		case 'too-slow': return 592;
		case 'manifest': return 384;
		case 'no-take-backs': return 257;
		case 'lockjaw': return 144;
		case 'titular': return 144;
		case 'legacy': return 288;
	}
	return 0;
}

function onCreatePost()
{
	try
	{
		if (ClientPrefs.data.hideHud) return;
		var s = Paths.formatToSongPath(PlayState.SONG.song);
		var path = Paths.modFolders("data/" + s + "/metadata.json");
		if (!FileSystem.exists(path)) return;
		cardJson = Json.parse(File.getContent(path));
		if (cardJson == null) return;
		startStep = startStepFor(s);

		songTxt = new FlxText(50, 220, 0, PlayState.SONG.song.toUpperCase(), 32);
		songTxt.setFormat(Paths.font("vcr.ttf"), 32, FlxColor.WHITE);
		songTxt.cameras = [game.camHUD];
		songTxt.visible = false;
		game.add(songTxt);

		var composer = "" + cardJson.composer;
		compTxt = new FlxText(50, 260, 300, "BY: " + composer, 20);
		compTxt.setFormat(Paths.font("vcr.ttf"), 20, FlxColor.WHITE);
		compTxt.cameras = [game.camHUD];
		compTxt.visible = false;
		game.add(compTxt);

		cardBg = new FlxSprite(-420, 200).makeGraphic(365, 130, FlxColor.BLACK);
		cardBg.alpha = 0.7;
		cardBg.cameras = [game.camHUD];
		game.add(cardBg);

		try
		{
			if (FileSystem.exists(Paths.modFolders("images/UI/game/CD.png")))
			{
				cdSpr = new FlxSprite(-350, 185).loadGraphic(Paths.image("UI/game/CD"));
				cdSpr.cameras = [game.camHUD];
				cdSpr.scale.set(0.3, 0.3);
				cdSpr.visible = false;
				game.add(cdSpr);
			}
		}
		catch (e:Dynamic) {}
	}
	catch (e:Dynamic) {}
}

function showCard()
{
	if (cardShown || cardBg == null) return;
	cardShown = true;
	cardBg.visible = true;
	songTxt.visible = true;
	compTxt.visible = true;
	fixCardPos();
	FlxTween.tween(cardBg, {x: 20}, 1.2, {ease: FlxEase.quartOut});
	FlxTween.tween(songTxt, {x: 50}, 1.2, {ease: FlxEase.quartOut});
	FlxTween.tween(compTxt, {x: 50}, 1.2, {ease: FlxEase.quartOut});
	if (cdSpr != null)
	{
		cdSpr.visible = true;
		FlxTween.tween(cdSpr, {x: 340}, 1.2, {ease: FlxEase.quartOut});
	}
	new FlxTimer().start(4.5, function(t) {
		FlxTween.tween(cardBg, {x: -420}, 1.0, {ease: FlxEase.quartIn, onComplete: function(tw) {
			cardBg.visible = false;
			songTxt.visible = false;
			compTxt.visible = false;
			if (cdSpr != null) cdSpr.visible = false;
		}});
		FlxTween.tween(songTxt, {x: -420}, 1.0, {ease: FlxEase.quartIn});
		FlxTween.tween(compTxt, {x: -420}, 1.0, {ease: FlxEase.quartIn});
		if (cdSpr != null) FlxTween.tween(cdSpr, {x: -420}, 1.0, {ease: FlxEase.quartIn});
	}, 1);
}

function fixCardPos()
{
	if (cardBg == null) return;
	cardBg.x = -420;
	songTxt.x = -350;
	compTxt.x = -350;
	if (cdSpr != null) cdSpr.x = -250;
	songTxt.y = 215;
	compTxt.y = 265;
}

function onUpdate(elapsed)
{
	try
	{
		if (cardJson != null && !cardShown && Conductor.getStep(Conductor.songPosition) >= startStep)
			showCard();
		if (cardShown && cdSpr != null && cdSpr.visible)
			cdSpr.angle += 5 * (60 * elapsed) * (Conductor.bpm / 150);
	}
	catch (e:Dynamic) {}
}

function onGameOver()
{
	try
	{
		if (cardBg != null) cardBg.visible = false;
		if (songTxt != null) songTxt.visible = false;
		if (compTxt != null) compTxt.visible = false;
		if (cdSpr != null) cdSpr.visible = false;
	}
	catch (e:Dynamic) {}
}
