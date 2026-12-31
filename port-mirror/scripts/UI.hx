import flixel.text.FlxText;

// Psych 0.7.3 port of the D-Sides in-game UI script (formerly NMV scripts/UI.hx)

var hudImageOk:Bool = false;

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
		game.scoreTxt.y -= 10;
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
}

function onDestroy()
{
	FlxG.mouse.visible = true;
}
