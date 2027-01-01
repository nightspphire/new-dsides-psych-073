import flixel.text.FlxText;

// Psych 0.7.3 port of the D-Sides in-game UI script (formerly NMV scripts/UI.hx)

var hudImageOk:Bool = false;
var appliedStrumSkins:Bool = false;
var lastInControl:Bool = true;
var dsProbe:FlxCamera = null;
var dsCharCache:Array<Dynamic> = [];

function resizeBar(bar)
{
	try
	{
		if (bar == null || bar.bg == null)
			return;
		var w = Std.int(bar.bg.width - 6);
		var h = Std.int(bar.bg.height - 6);
		if (w > 0 && h > 0 && (w != bar.barWidth || h != bar.barHeight))
		{
			bar.barWidth = w;
			bar.barHeight = h;
			bar.regenerateClips();
		}
	}
	catch (e:Dynamic) {}
}

function dsEnsureProbe()
{
	if (dsProbe == null)
	{
		try
		{
			dsProbe = new FlxCamera(0, 0, FlxG.width, FlxG.height, 1);
			dsProbe.scroll.set(-20000, -20000);
		}
		catch (e:Dynamic)
		{
			dsProbe = null;
		}
	}
	return dsProbe;
}

// Measure the visual bounds of a FlxAnimate character without touching the real camera.
function dsMeasureAnimate(c)
{
	try
	{
		if (c == null || c.isAnimateAtlas != true || c.atlas == null)
			return null;
		if (c.alpha == 0 || c.visible == false)
			return null;
		var probe = dsEnsureProbe();
		if (probe == null)
			return null;
		var oldCams = null;
		try { oldCams = c.atlas.cameras; } catch (e0:Dynamic) {}
		try
		{
			c.copyAtlasValues();
			c.atlas.cameras = [probe];
			c.atlas.draw();
		}
		catch (e1:Dynamic) {}
		try { c.atlas.cameras = oldCams; } catch (e2:Dynamic) {}
		var fr = null;
		try { fr = Reflect.field(c.atlas, "_flashRect"); } catch (e3:Dynamic) {}
		if (fr == null || fr.width == null || fr.height == null || fr.width <= 1 || fr.height <= 1)
			return null;
		var sfx = 1.0;
		var sfy = 1.0;
		try { sfx = c.scrollFactor.x; sfy = c.scrollFactor.y; } catch (e4:Dynamic) {}
		var cx = fr.x + probe.scroll.x * sfx + fr.width * 0.5;
		var cy = fr.y + probe.scroll.y * sfy + fr.height * 0.5;
		var nw = 2 * (cx - c.x);
		var nh = 2 * (cy - c.y);
		if (nw > 1 && nh > 1 && nw < 6000 && nh < 6000)
			return { w: nw, h: nh };
	}
	catch (e:Dynamic) {}
	return null;
}

function syncAnimateChar(c)
{
	if (c == null)
		return;
	try
	{
		if (c.isAnimateAtlas != true || c.atlas == null)
			return;
	}
	catch (e0:Dynamic)
	{
		return;
	}
	var key = "";
	try { key = c.getAnimationName(); } catch (e1:Dynamic) {}
	if (key == null)
		key = "";
	var entry = null;
	for (it in dsCharCache)
	{
		if (it.c == c && it.anim == key)
		{
			entry = it;
			break;
		}
	}
	if (entry == null)
	{
		var m = dsMeasureAnimate(c);
		if (m == null)
			return;
		entry = { c: c, anim: key, w: m.w, h: m.h };
		dsCharCache.push(entry);
		try
		{
			if (dsCharCache.length > 120)
				dsCharCache.shift();
		}
		catch (eC:Dynamic) {}
	}
	try
	{
		c.width = entry.w;
		c.height = entry.h;
	}
	catch (e2:Dynamic) {}
}

function syncGroupSizes()
{
	try { syncAnimateChar(game.gf); } catch (e1:Dynamic) {}
	try { syncAnimateChar(game.dad); } catch (e2:Dynamic) {}
	try { syncAnimateChar(game.boyfriend); } catch (e3:Dynamic) {}
	try
	{
		if (game.gfGroup != null && game.gfGroup.members != null)
		{
			for (m in game.gfGroup.members) syncAnimateChar(m);
		}
	}
	catch (e4:Dynamic) {}
	try
	{
		if (game.dadGroup != null && game.dadGroup.members != null)
		{
			for (m in game.dadGroup.members) syncAnimateChar(m);
		}
	}
	catch (e5:Dynamic) {}
	try
	{
		if (game.boyfriendGroup != null && game.boyfriendGroup.members != null)
		{
			for (m in game.boyfriendGroup.members) syncAnimateChar(m);
		}
	}
	catch (e6:Dynamic) {}
}

function applyOpponentStrums()
{
	try
	{
		if (PlayState.SONG == null)
			return;
		var oppSkin = Reflect.field(PlayState.SONG, "dsOpponentSkin");
		if (oppSkin == null || oppSkin == "")
			return;
		if (PlayState.SONG.arrowSkin == oppSkin)
			return;
		if (game.opponentStrums == null || game.opponentStrums.members == null)
			return;
		for (s in game.opponentStrums.members)
		{
			if (s == null)
				continue;
			if (Reflect.field(s, "dsStrumSkin") == oppSkin)
				continue;
			Reflect.setField(s, "dsStrumSkin", oppSkin);
			Reflect.setField(s, "texture", oppSkin);
			try { s.reloadNote(); } catch (e1:Dynamic) { try { s.texture = oppSkin; } catch (e2:Dynamic) {} }
			try { s.playAnim("static", true); } catch (e3:Dynamic) {}
		}
	}
	catch (e:Dynamic) {}
}

function dispatchField(id, kind, note)
{
	try
	{
		var f = getVar("__ds_field_" + id);
		if (f == null)
			return;
		if (kind == "hit")
			f.onNoteHit.dispatch(note, f);
		else
			f.onNoteMiss.dispatch(note, f);
	}
	catch (e:Dynamic) {}
}

function onCreatePost()
{
	FlxG.mouse.visible = false;
	try { game.showCombo = true; } catch (eCombo:Dynamic) {}
	syncGroupSizes();
	try { game.moveCameraSection(); } catch (eMoveCam:Dynamic) {}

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

	resizeBar(game.healthBar);
	resizeBar(game.timeBar);

	try { game.scoreTxt.y -= 10; } catch (e:Dynamic) {}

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

function onSpawnNote(note)
{
	try
	{
		if (note == null || PlayState.SONG == null)
			return;
		var baseSkin = PlayState.SONG.arrowSkin;
		if (baseSkin == null || baseSkin == "")
			return;
		var want = baseSkin;
		if (!note.mustPress)
		{
			var opp = Reflect.field(PlayState.SONG, "dsOpponentSkin");
			if (opp != null && opp != "")
				want = opp;
		}
		if (want == baseSkin)
		{
			Reflect.setField(note, "dsNoteSkin", baseSkin);
			return;
		}
		if (Reflect.field(note, "dsNoteSkin") == want)
			return;
		Reflect.setField(note, "dsNoteSkin", want);
		note.reloadNote(want);
	}
	catch (e:Dynamic) {}
}

function goodNoteHit(note)
{
	dispatchField(0, "hit", note);
}

function opponentNoteHit(note)
{
	dispatchField(1, "hit", note);
}

function noteMiss(note)
{
	var id = 0;
	try
	{
		if (note != null && !note.mustPress)
			id = 1;
	}
	catch (e:Dynamic) {}
	dispatchField(id, "miss", note);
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

	resizeBar(game.healthBar);
	resizeBar(game.timeBar);
	syncGroupSizes();
	if (!appliedStrumSkins)
	{
		applyOpponentStrums();
		try
		{
			if (game.playerStrums != null && game.playerStrums.members != null && game.playerStrums.members.length > 0)
				appliedStrumSkins = true;
		}
		catch (eS:Dynamic) {}
	}

	// player playfield control lock (used by Ice Note freeze mechanic and stages)
	try
	{
		var f0 = getVar("__ds_field_0");
		if (f0 != null)
		{
			var ic = f0.inControl != false;
			if (ic != lastInControl)
			{
				lastInControl = ic;
				game.strumsBlocked = [!ic, !ic, !ic, !ic];
			}
		}
	}
	catch (eC:Dynamic) {}
}

function onDestroy()
{
	FlxG.mouse.visible = true;
}
