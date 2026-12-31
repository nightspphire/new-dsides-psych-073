import funkin.backend.Conductor;
import funkin.backend.plugins.ModPlugin;

var sSize = Conductor.stepCrotchet / 1000;
final accCheck = !ModPlugin.instance.callOnPlugin('AchievementManager', 'get', ["Balls of Steel"]);

function setupNote(note) {
	if (ClientPrefs.mechanics) {
		note.hitCausesMiss = false;
		note.noAnimation = true;
	}
	note.rgbEnabled = false;
	note.setCustomColor([0xFFFFFFFF, 0xFF000000, 0xFFFFFFFF]);
	note.reloadNote('bullet/');
}

function postSpawnNote(note) {
	note.rgbEnabled = false;
}

var game = PlayState.instance;
var missCounter:Int = 0;

function noteMiss(note) {
	if (note.noteType == 'GunshotNote' && ClientPrefs.mechanics)
	{
		if(accCheck)
		{
			missCounter += 1;

			if(missCounter == 10)
			{
				var card = ModPlugin.instance.callOnPlugin('AchievementManager', 'makeCard', ["Balls of Steel", false, true]);
				card.y = FlxG.height;
				add(card);
			}
		}

		game.health -= 0.25;

	}
}

var dodge_notes:Array<String> = ['sing_dodgeLEFT', 'sing_dodgeDOWN', 'sing_dodgeUP', 'sing_dodgeRIGHT'];

function goodNoteHit(note) {
	if (note.noteType == 'GunshotNote') {
		boyfriend.playAnim(dodge_notes[note.noteData], true);
		boyfriend.holdTimer = 0;
	}
}

function opponentNoteHit(note) {
	if (note.noteType == 'GunshotNote') {
		shoot();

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
