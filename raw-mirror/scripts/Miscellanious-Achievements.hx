import funkin.backend.plugins.ModPlugin;

var micCheck:Bool = false;

function onLoad()
{
    micCheck = ModPlugin.instance.callOnPlugin('AchievementManager', 'get', ["Mic Check!"]);
}

var count = 0;
function onInputPress(input)
{
    final key = input.inputID;

    if (!micCheck && curStep < 0)
    {
        if(key == 0 || key == 1 || key == 2 || key == 3)
            count ++;

        if (count >= 4)
        {
            micCheck = true;
            
            var card = ModPlugin.instance.callOnPlugin('AchievementManager', 'makeCard', ["Mic Check!", false, true]);
            card.y = FlxG.height;
            add(card);
        }
    }
}

function onGameOverStart()
{
    if(!ModPlugin.instance.callOnPlugin('AchievementManager', 'get', ["dude. you ruined it."])
		&& PlayState.SONG.song.toLowerCase() == 'monster'
		&& PlayState.instance.getFieldFromID(1).playerControls)
	{
		var card = ModPlugin.instance.callOnPlugin('AchievementManager', 'makeCard', ["dude. you ruined it.", false, true]);
		card.y = FlxG.height;
		GameOverSubstate.instance.add(card);
	}
}

var missCounter:Int = 0;
function noteMiss(note)
{
    switch(note.noteType)
    {
        default:
            if (PlayState.SONG.song.toLowerCase() != 'darnell') return ScriptConstants.CONTINUE_FUNC;

            if(!ModPlugin.instance.callOnPlugin('AchievementManager', 'get', ["Distraction Mechanic"]) && curBeat <= 16)
            {
                missCounter += 1;

                if (missCounter == 14)
                {
                    var card = ModPlugin.instance.callOnPlugin('AchievementManager', 'makeCard', ["Distraction Mechanic", false, true]);
                    card.y = FlxG.height;
                    add(card);
                }
            }
    }

    return ScriptConstants.CONTINUE_FUNC;
}