function setupNote(note) {
	if (ClientPrefs.mechanics) {
		note.hitCausesMiss = false;
		note.noAnimation = true;
	}
	note.reloadNote('axe/');
	note.setCustomColor([0xFFd23e42, FlxColor.WHITE, 0xFF535f71]);
}

function postSpawnNote(note) {
	note.rgbEnabled = false;
}