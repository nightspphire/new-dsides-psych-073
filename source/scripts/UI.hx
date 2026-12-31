import flixel.text.FlxText;

// Psych 0.7.3 port of the D-Sides in-game UI script (formerly NMV scripts/UI.hx)

var hudImageOk:Bool = false;
var appliedStrumSkins:Bool = false;
var diagFrames:Int = 0;
var diagDone:Bool = false;
var lastInControl:Bool = true;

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

function syncAnimateChar(c)
{
	if (c == null)
		return;
	try
	{
		if (c.isAnimateAtlas != true || c.atlas == null)
			return;
		var fr = null;
		try { fr = Reflect.field(c.atlas, "_flashRect"); } catch (e0:Dynamic) {}
		if (fr != null)
		{
			var fw = fr.width;
			var fh = fr.height;
			if (fw != null && fh != null && fw > 1 && fh > 1)
			{
				var scx = 0.0;
				var scy = 0.0;
				try
				{
					scx = FlxG.camera.scroll.x * c.scrollFactor.x;
					scy = FlxG.camera.scroll.y * c.scrollFactor.y;
				}
				catch (e1:Dynamic) {}
				var cx = fr.x + scx + fw * 0.5;
				var cy = fr.y + scy + fh * 0.5;
				c.width = 2 * (cx - c.x);
				c.height = 2 * (cy - c.y);
				return;
			}
		}
		var aw = c.atlas.width;
		var ah = c.atlas.height;
		if (aw != null && ah != null && aw > 1 && ah > 1)
		{
			var ox = 0.0;
			var oy = 0.0;
			try { ox = c.offset.x; oy = c.offset.y; } catch (e2:Dynamic) {}
			var cx2 = c.x - ox + aw * 0.5;
			var cy2 = c.y - oy + ah * 0.5;
			c.width = 2 * (cx2 - c.x);
			c.height = 2 * (cy2 - c.y);
		}
	}
	catch (e:Dynamic) {}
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

	// temporary diagnostics for validation builds
	if (!diagDone)
	{
		diagFrames += 1;
		if (diagFrames == 25)
		{
			diagDone = true;
			try
			{
				var names = ["gf", "dad", "bf"];
				var chars = [game.gf, game.dad, game.boyfriend];
				for (i in 0...3)
				{
					var c = chars[i];
					if (c == null) continue;
					var fr = null;
					try { fr = Reflect.field(c.atlas, "_flashRect"); } catch (eD:Dynamic) {}
					var msg = "__dsDiag " + names[i] + " x=" + Std.int(c.x) + " y=" + Std.int(c.y)
						+ " w=" + Std.int(c.width) + " h=" + Std.int(c.height)
						+ " aw=" + Std.int(c.atlas.width) + " ah=" + Std.int(c.atlas.height)
						+ " off=" + Std.int(c.offset.x) + "," + Std.int(c.offset.y);
					if (fr != null)
						msg += " fr=" + Std.int(fr.x) + "," + Std.int(fr.y) + "," + Std.int(fr.width) + "," + Std.int(fr.height);
					game.addTextToDebug(msg, FlxColor.WHITE);
				}
			}
			catch (eDiag:Dynamic) {}
		}
	}
}

function onDestroy()
{
	FlxG.mouse.visible = true;
}
