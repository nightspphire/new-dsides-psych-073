import funkin.backend.plugins.ModPlugin;

var song;
var needsCompletion:Bool = false;

function onLoad()
{
	ModPlugin.instance.callOnPlugin('Utils', 'saveFix', []);

    song = Paths.sanitize(PlayState.SONG.song);
    needsCompletion = (FlxG.save.data.completedSongs.indexOf(song) == -1);

    if (FlxG.save.data.missTracker.get(song) == null)
        FlxG.save.data.missTracker.set(song, 999);
}

function onEndSong()
{
    if(needsCompletion)
        FlxG.save.data.completedSongs.push(song);

    if (FlxG.save.data.missTracker.get(song) > songMisses)
        FlxG.save.data.missTracker.set(song, songMisses);

    FlxG.save.flush();

    return ScriptConstants.CONTINUE_FUNC;
}