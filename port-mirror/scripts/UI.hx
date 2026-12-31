import flixel.text.FlxText;

// Psych 0.7.3 port of the D-Sides in-game UI script (formerly NMV scripts/UI.hx)

var hudImageOk:Bool = false;
var dsDiagDone:Bool = false;
var dsDiagFrames:Int = 0;

function onCreatePost()
{
	FlxG.mouse.visible = false;

	// HUD fonts
	try
	{
		var txts = [game.timeTxt, game.scoreTxt];
		for (m in txts)
		{
			if (m != null)
			{
				m.setFormat(Paths.font("tomo.otf"), 24, FlxColor.WHITE);
				m.borderSize = 3;
			}
		}
	}
	catch (e:Dynamic) {}

	// Health bar & time bar background graphics shipped in the mod
	try
	{
		if (FileSystem.exists(Paths.modFolders("images/UI/game/HUD/healthBar.png"))
			&& PlayState.SONG.song.toLowerCase() != "execution")
		{
			game.healthBar.bg.loadGraphic(Paths.image("UI/game/HUD/healthBar"));
		}
	}
	catch (e:Dynamic) {}

	try
	{
		if (ClientPrefs.data.timeBarType != "Disabled"
			&& FileSystem.exists(Paths.modFolders("images/UI/game/HUD/timeBar.png")))
		{
			game.timeBar.bg.loadGraphic(Paths.image("UI/game/HUD/timeBar"));
			if (game.dad != null)
			{
				var arr = game.dad.healthColorArray;
				if (arr != null && arr.length > 2)
					game.timeBar.setColors(FlxColor.fromRGB(arr[0], arr[1], arr[2]), FlxColor.BLACK);
			}
		}
	}
	catch (e:Dynamic) {}

	// Custom cursor
	try
	{
		if (FileSystem.exists(Paths.modFolders("images/UI/window/cursor1.png")))
		{
			var g = Paths.image("UI/window/cursor1");
			if (g != null) FlxG.mouse.load(g.bitmap, 0.325);
		}
	}
	catch (e:Dynamic) {}

	// Song lyrics script, when the song has lyrics.json
	try
	{
		var s = Paths.formatToSongPath(PlayState.SONG.song);
		if (FileSystem.exists(Paths.modFolders("data/" + s + "/lyrics.json"))
			&& FileSystem.exists(Paths.modFolders("data/scripts/Lyrics.hx")))
		{
			game.initHScript(Paths.modFolders("data/scripts/Lyrics.hx"));
		}
	}
	catch (e:Dynamic) {}
}

function onEvent(eventName, value1, value2)
{
	if (eventName == "Hey!")
	{
		if (game.gf != null)
		{
			game.gf.playAnim("hey", true);
			game.gf.specialAnim = true;
		}
	}
}

function onUpdatePost(elapsed)
{
	try
	{
		game.scoreTxt.scale.set(1, 1);
	}
	catch (e:Dynamic) {}

	if (!dsDiagDone && game != null)
	{
		dsDiagFrames++;
	}
	if (!dsDiagDone && game != null && dsDiagFrames > 120)
	{
		dsDiagDone = true;
		try
		{
			trace("DSREF ok=" + Reflect.fields({ a: 1 }).length);
			trace("DSCLS color=" + (Type.resolveClass("shaders.ColorSwap") != null)
				+ " wiggle=" + (Type.resolveClass("shaders.WiggleEffect") != null)
				+ " rgb=" + (Type.resolveClass("shaders.RGBPalette") != null)
				+ " shadow=" + (Type.resolveClass("shaders.DropShadowShader") != null)
				+ " bg=" + (Type.resolveClass("objects.BGSprite") != null)
				+ " health=" + (Type.resolveClass("objects.HealthIcon") != null));
		}
		catch (e:Dynamic) { trace("DSREF err " + e); }
		try
		{
			var c = game.dad;
			trace("DSCHAR dad=" + c.curCharacter + " animate=" + c.isAnimateAtlas + " atlas=" + (c.atlas != null) + " anim=" + c.getAnimationName() + " alpha=" + c.alpha + " visible=" + c.visible + " x=" + c.x + " y=" + c.y + " w=" + c.width + " h=" + c.height + " frames=" + (c.frames != null));
			if (c.atlas != null)
				trace("DSATLAS w=" + c.atlas.width + " h=" + c.atlas.height + " alpha=" + c.atlas.alpha + " visible=" + c.atlas.visible + " x=" + c.atlas.x + " y=" + c.atlas.y);
		}
		catch (e:Dynamic) { trace("DSCHAR err " + e); }
		try
		{
			var p = game.boyfriend;
			trace("DSCHAR bf=" + p.curCharacter + " animate=" + p.isAnimateAtlas + " atlas=" + (p.atlas != null) + " anim=" + p.getAnimationName() + " alpha=" + p.alpha + " visible=" + p.visible + " x=" + p.x + " y=" + p.y);
		}
		catch (e:Dynamic) { trace("DSCHAR bf err " + e); }
		try
		{
			var g = game.gf;
			if (g != null) trace("DSCHAR gf=" + g.curCharacter + " animate=" + g.isAnimateAtlas + " atlas=" + (g.atlas != null) + " anim=" + g.getAnimationName() + " alpha=" + g.alpha + " visible=" + g.visible + " x=" + g.x + " y=" + g.y);
		}
		catch (e:Dynamic) { trace("DSCHAR gf err " + e); }
	}
}

function onDestroy()
{
	FlxG.mouse.visible = true;
}
