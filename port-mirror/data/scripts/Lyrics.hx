import haxe.Json;
import flixel.text.FlxText;

// Displays song lyrics from data/<song>/lyrics.json at the timestamps (in steps).
// Ported from the NMV Lyrics script.

var entries:Array<Dynamic> = [];
var idx:Int = 0;
var txt:FlxText;
var txtBg:FlxSprite;
var centerY:Float = 600;

function onCreate()
{
	centerY = ClientPrefs.data.downScroll ? 80 : 600;
	try
	{
		var s = Paths.formatToSongPath(PlayState.SONG.song);
		var path = Paths.modFolders("data/" + s + "/lyrics.json");
		if (FileSystem.exists(path))
		{
			var data = Json.parse(File.getContent(path));
			if (data != null && data.stuff != null)
				entries = data.stuff;
		}
	}
	catch (e:Dynamic) {}
	if (entries.length == 0) return;

	try
	{
		txtBg = new FlxSprite(0, centerY).makeGraphic(10, 10, FlxColor.BLACK);
		txtBg.cameras = [game.camOther];
		txtBg.alpha = 0;
		game.add(txtBg);

		txt = new FlxText(0, centerY, 0, "", 32);
		txt.setFormat(Paths.font("Pixim.otf"), 32, FlxColor.WHITE);
		txt.borderSize = 2;
		txt.cameras = [game.camOther];
		txt.alpha = 0;
		game.add(txt);
	}
	catch (e:Dynamic) {}
}

function setLyric(entry)
{
	if (txt == null) return;
	var lyric = "" + entry.lyric;
	var colorStr = "" + entry.color;
	try
	{
		txt.text = lyric.replace("'", "");
		txt.color = FlxColor.fromString(colorStr);
	}
	catch (e:Dynamic) { txt.text = lyric; }
	txt.screenCenter();
	txt.y = centerY;
	if (txtBg != null)
	{
		txtBg.scale.set(txt.width + 20, txt.height + 6);
		txtBg.updateHitbox();
		txtBg.x = (FlxG.width / 2) - (txtBg.width / 2);
		txtBg.y = centerY + (txt.height / 2) - (txtBg.height / 2);
	}
}

function onUpdate(elapsed)
{
	if (txt == null || idx >= entries.length) return;
	try
	{
		var step = Conductor.getStep(Conductor.songPosition);
		while (idx < entries.length && step >= entries[idx].timestamp)
		{
			var e = entries[idx];
			idx += 1;
			if (e.skip == true)
			{
				// intermediate word: update silently when already visible
				if (txt.alpha > 0) setLyric(e);
			}
			else
			{
				setLyric(e);
				var textNow = ("" + e.lyric).length > 0;
				FlxTween.cancelTweensOf(txt);
				if (txtBg != null) FlxTween.cancelTweensOf(txtBg);
				if (textNow)
				{
					txt.alpha = 1;
					FlxTween.tween(txt, {alpha: 1}, 0.15, {ease: FlxEase.cubeOut});
					if (txtBg != null)
					{
						txtBg.alpha = 0.5;
						FlxTween.tween(txtBg, {alpha: 0.5}, 0.15, {ease: FlxEase.cubeOut});
					}
				}
				else
				{
					FlxTween.tween(txt, {alpha: 0}, 0.2, {ease: FlxEase.cubeIn});
					if (txtBg != null) FlxTween.tween(txtBg, {alpha: 0}, 0.2, {ease: FlxEase.cubeIn});
				}
			}
		}
	}
	catch (e:Dynamic) {}
}

function onGameOver()
{
	try
	{
		if (txt != null) txt.visible = false;
		if (txtBg != null) txtBg.visible = false;
	}
	catch (e:Dynamic) {}
}
