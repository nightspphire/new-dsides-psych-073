import flixel.text.FlxText;
import funkin.backend.plugins.ModPlugin;

function onCreatePost() {
	FlxG.persistentUpdate = true;
	bg.makeGraphic(1280, 720, FlxColor.BLACK);
	bg.alpha = 0.4;

	remove(titleText);

	xButton = new FlxSprite(1280,20).loadGraphic(Paths.image('UI/window/x'));
	xButton.scale.set(0.5,0.5);
	xButton.updateHitbox();
	xButton.x = 1280 - xButton.width - 10;
	add(xButton);
	ModPlugin.instance.callOnPlugin('Utils', 'setMouseGraphic', [false]);
}

function onUpdate(elapsed)
{
	if(FlxG.mouse.overlaps(xButton)){
		ModPlugin.instance.callOnPlugin('Utils', 'setMouseGraphic', [true]);
		xButton.loadGraphic(Paths.image("UI/window/x2"));

		if(FlxG.mouse.justPressed) close();
	} else {
		ModPlugin.instance.callOnPlugin('Utils', 'setMouseGraphic', [false]);
		xButton.loadGraphic(Paths.image("UI/window/x"));
	}
}