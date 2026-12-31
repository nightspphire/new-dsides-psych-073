import funkin.backend.Conductor;
import funkin.backend.plugins.ModPlugin;

var sSize = Conductor.stepCrotchet / 1000;
final accCheck = !ModPlugin.instance.callOnPlugin('AchievementManager', 'get', ["Swiss Cheese"]);

function setupNote(note) {
	if (ClientPrefs.mechanics) {
		note.hitCausesMiss = false;
		note.noAnimation = true;
	}
	note.reloadNote('accel/');
	note.setCustomColor([0xFFfe600, FlxColor.WHITE, 0xff75705d]);
}

function postSpawnNote(note) {
	note.rgbEnabled = false;
}

var game = PlayState.instance;
var missCounter:Int = 0;
function noteMiss(note) {
	if (note.noteType == 'Accelerant Gun' && ClientPrefs.mechanics)
	{
		game.health -= 0.25;

		if(accCheck)
        {
			missCounter += 1;

			if (missCounter == 37)
			{
				var card = ModPlugin.instance.callOnPlugin('AchievementManager', 'makeCard', ["Swiss Cheese", false, true]);
				card.y = FlxG.height;
				add(card);
			}
		}
	}
}

var dodge_notes:Array<String> = ['sing_dodgeLEFT', 'sing_dodgeDOWN', 'sing_dodgeUP', 'sing_dodgeRIGHT'];

function goodNoteHit(note) {
	if (note.noteType == 'Accelerant Gun') {
		boyfriend.playAnim(dodge_notes[note.noteData], true);
		boyfriend.holdTimer = 0;
	}
}

function opponentNoteHit(note) {
	if (note.noteType == 'Accelerant Gun') {
		shoot();
		var poop = (StringTools.replace(dodge_notes[note.noteData], 'dodge', 'shoot'));
		dad.playAnim(poop, true);
		dad.holdTimer = 0;
		if (!ClientPrefs.mechanics) {
			boyfriend.playAnim(dodge_notes[note.noteData], true);
			boyfriend.holdTimer = 0;
		}
	}
}

var poop = 1;

function shoot() {
	FlxTween.cancelTweensOf(camGame, ['scrollAngle']);
	camGame.zoom += 0.0625 / 4;
	camGame.scrollAngle = 4 * poop;
	poop *= -1;
	FlxTween.tween(camGame, {scrollAngle: 0}, sSize * 2, {ease: FlxEase.quartOut});
}
