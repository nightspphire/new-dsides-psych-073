import flixel.text.FlxBitmapText;
import flixel.graphics.frames.FlxBitmapFont;
import funkin.states.MainMenuState;
import funkin.backend.plugins.ModPlugin;
import funkin.Mods;

import funkin.input.TurboControl;
import funkin.input.TurboControl.TurboControlGroup;

var dataList = ModPlugin.instance.callOnPlugin('AchievementManager', 'getList', []);
var trophyGrp:FlxSpriteGroup;
var highlightGrp:FlxSpriteGroup;
var rows:FlxSpriteGroup;
var header2:FlxSprite;
var overlaps = [];
var inputs:Bool = true;
var curSelected = 0;

var turboGroup:TurboControlGroup;
var turboDown:TurboControl;
var turboUp:TurboControl;

using StringTools;

function onLoad() {
	add(new FlxSprite().loadGraphic(Paths.image('menus/trophies/wallpaper')));

	header = new FlxSprite(FlxG.width - 578, -2).loadGraphic(Paths.image('menus/trophies/achievementsuser'));
	add(header);

	rows = new FlxSpriteGroup();
	add(rows);

	highlightGrp = new FlxSpriteGroup(0, -22.5);
	add(highlightGrp);
	trophyGrp = new FlxSpriteGroup(0, -22.5);
	add(trophyGrp);

	final rowSpr = new FlxSprite().loadGraphic(Paths.image('menus/trophies/bar'));

	var rowCount = 3;
	var column = 0;
	for (i in 0...dataList.length) {
		final data = dataList[i];
		final row = Math.floor(i / 5);

		column++;
		if (i % 5 == 0) {
			rowCount++;
			column = 0;
		}

		final unlocked = checkAchievement(data.name);

		final file = unlocked ? 'menus/trophies/boxes/${data.file}' : 'menus/trophies/boxes/SECRET';

		var trophy = new FlxSprite().loadGraphic(Paths.image(file));
		trophy.setScale(0.4, 0.4);
		trophy.setPosition(57.5 + ((trophy.width * 1.125) * column), 21.5 + header.y + header.height + (rowSpr.height * row));
		trophy.ID = i;
		trophy.color = data.secret && !unlocked ? 0xFFffedab : FlxColor.WHITE;
		trophyGrp.add(trophy);

		var highlight = new FlxSprite(trophy.x, trophy.y).loadGraphic(Paths.image(file));
		if (data.secret)
			highlight.setColorTransform(1, 1, 1, 1, 150, 200, 50, 0);
		else
			highlight.setColorTransform(1, 1, 1, 1, 150, 150, 150, 0);
		highlight.setScale(0.4, 0.4);
		highlight.setPosition(trophy.x, trophy.y);
		highlight.scale.set(0.45, 0.45);
		highlight.alpha = 0.0001;
		highlightGrp.add(highlight);

		if (unlocked)
			overlaps.push(trophy);
	}

	for (i in 0...rowCount) {
		var row = new FlxSprite().loadGraphic(Paths.image('menus/trophies/bar'));
		row.setPosition(30, 20 + header.y + header.height + (row.height * i));
		rows.add(row);
	}

	header2 = (new FlxSprite(15, 45).loadGraphic(Paths.image('menus/trophies/achievementscollection')));
	add(header2);

	infoBack = new FlxSprite(700, 110).loadGraphic(Paths.image('menus/trophies/infobox'));
	add(infoBack);

	icon = new FlxSprite(infoBack.x, infoBack.y - 15).loadGraphic(Paths.image('menus/trophies/boxes/SECRET'));
	icon.setScale(0.625, 0.625);
	add(icon);

	title = new FlxText();
	title.setFormat(Paths.font("Pixim.otf"), 34, FlxColor.WHITE, FlxTextAlign.LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
	title.centerOnObject(icon);
	title.x = icon.x + icon.width;
	title.fieldWidth = infoBack.width - icon.width;
	title.text = 'No Achievement Selected.';
	title.updateHitbox();
	title.y = icon.y + 15;
	add(title);

	desc = new FlxText();
	desc.setFormat(Paths.font("newgrounds.otf"), 24, FlxColor.WHITE, FlxTextAlign.LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
	desc.setPosition(infoBack.x + 15, icon.y + icon.height - 5);
	desc.text = 'Hint: Try playing the game.. you might get an achievement or two..';
	desc.fieldWidth = infoBack.width - 10;
	add(desc);

	rating = new FlxSprite().loadGraphic(Paths.image('menus/trophies/pico/pico0'));
	rating.setScale(0.25, 0.25);
	rating.setPosition(infoBack.x + infoBack.width - rating.width - 10, desc.y - rating.height - 10);
	add(rating);

	final font = FlxBitmapFont.fromMonospace(Paths.image("menus/trophies/symbolgrid"), "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ%.-*", new FlxPoint(69, 80));

	final v1percent = FlxMath.roundDecimal(ModPlugin.instance.callOnPlugin('Utils', 'getV1Percent', []), 3);
	final p1percent = FlxMath.roundDecimal(ModPlugin.instance.callOnPlugin('Utils', 'getP1Percent', []), 3);

	v1 = new FlxBitmapText(0, 0, '', font);
	v1.color = v1percent >= 100 ? 0xffdf75e9 : 0xFFEBA0F1;
	v1.text = '1.0 COMPLETION - ${Std.string(v1percent)}%';
	v1.setScale(0.3, 0.3);
	v1.setPosition(infoBack.x + infoBack.width - v1.width, infoBack.y + infoBack.height);
	add(v1);

	p1 = new FlxBitmapText(0, 0, '', font);
	p1.color = p1percent >= 100 ? 0xffdf75e9 : 0xFFEBA0F1;
	p1.text = 'PITSTOP 1 COMPLETION - ${Std.string(p1percent)}%';
	p1.setScale(0.3, 0.3);
	p1.setPosition(infoBack.x + infoBack.width - p1.width, v1.y + v1.height);
	add(p1);

	friend = new FlxSprite(infoBack.x + 50, infoBack.y + 175).setFrames(Paths.getSparrowAtlas('menus/trophies/friends'));
	friend.animation.addByPrefix('idle', 'friend', 2, true);
	friend.animation.play('idle');
	friend.setScale(0.375, 0.375);
	friend.centerOnObject(infoBack);
	friend.y = FlxG.height - friend.height + 25;
	add(friend);

	add(new FlxSprite(690, 70).loadGraphic(Paths.image('menus/trophies/achievementsinfo')));

	turboGroup = new TurboControlGroup();
	add(turboGroup);
	
	turboDown = TurboControl.fromAction('ui_down');
	turboDown.rate = 1/256;
	turboDown.initialDelay = 0.65;
	turboGroup.add(turboDown);
	
	turboUp = TurboControl.fromAction('ui_up');
	turboUp.rate = 1/256;
	turboUp.initialDelay = 0.65;
	turboGroup.add(turboUp);

	change(0);

	return ScriptConstants.CONTINUE_FUNC;
}

function checkAchievement(name:String) {
	return ModPlugin.instance.callOnPlugin('AchievementManager', 'get', [name]);
}

var ity = 0;

function onUpdate(elapsed) {
	if(inputs)
	{
		if (controls.BACK) {
			inputs = false;
			FlxG.switchState(() -> new ScriptedState('MainMenuState'));
		}

		if (FlxG.keys.justPressed.R) {
			ModPlugin.instance.callOnPlugin('AchievementManager', 'clearAll', []);
			FlxG.resetState();
		}
		if (FlxG.keys.justPressed.E) {
			ModPlugin.instance.callOnPlugin('AchievementManager', 'giveAll', []);
			FlxG.resetState();
		}

		for (i in overlaps) {
			if (i != null) {
				if (FlxG.mouse.overlaps(i) && i.visible == true) {
					if(FlxG.mouse.justPressed) change(i.ID - curSelected);

					ModPlugin.instance.callOnPlugin('Utils', 'setMouseGraphic', [true]);
					break;
				} else
					ModPlugin.instance.callOnPlugin('Utils', 'setMouseGraphic', [false]);
			}
		}

		ity += (FlxG.mouse.wheel * 25);

		if (turboUp.PRESSED)
			ity += 10 * (60 * elapsed);

		if (turboDown.PRESSED)
			ity -= 10 * (60 * elapsed);

		if(controls.UI_LEFT_P)
			hChange(-1);
		if(controls.UI_RIGHT_P)
			hChange(1); 
		if(controls.UI_UP_P && !turboUp.PRESSED)
			vChange(-1);
		if(controls.UI_DOWN_P && !turboDown.PRESSED)
			vChange(1);
	}


	ity = FlxMath.bound(ity, (45 * -(Math.floor(dataList.length / 5))), -22.5);

	trophyGrp.y = FlxMath.lerp(trophyGrp.y, ity, elapsed * 30);
	// trophyGrp.y = FlxMath.lerp(trophyGrp.y, FlxMath.bound(trophyGrp.y + (90 * FlxG.mouse.wheel), , -22.5), elapsed * 60);
	highlightGrp.y = trophyGrp.y + 22.5;
	rows.y = trophyGrp.y;
	header2.y = trophyGrp.y + 45;

	return ScriptConstants.CONTINUE_FUNC;
}

// change on horizontal axis
function hChange(amnt:Int = 0)
{
	final sanitized_cur = Math.floor(curSelected / 5);
	final sanitized_next = Math.floor((curSelected+amnt) / 5);

	if(sanitized_cur == sanitized_next)
		change(amnt);
	else if (sanitized_cur > sanitized_next)
		change(4);
	else if (sanitized_cur < sanitized_next)
		change(-4);
}

// change on vertical axis
function vChange(amnt:Int = 0)
{
	change(5*amnt);
}

function change(changeAmnt:Int = 0)
{
	curSelected += changeAmnt;
	if(curSelected > dataList.length) curSelected = 0;
	if(curSelected < 0) curSelected = dataList.length - 1;

	// trace('curSelected: $curSelected');

	for(trophy in trophyGrp.members)
	{
		if(trophy.ID == curSelected)
		{
			final data = dataList[trophy.ID];
			final unlocked = checkAchievement(data.name);

			var tT = data.name;

			if (unlocked) {
				icon.loadGraphic(Paths.image('menus/trophies/boxes/${data.file}'));

				while (tT.contains("'"))
					tT = tT.replace("'", "");
			} else {
				icon.loadGraphic(Paths.image('menus/trophies/boxes/SECRET'));

				var s = [];
				for (i in 0...data.name.length) {
					final char = data.name.charAt(i);

					if (char != ' ') s.push('?');
					else s.push(' ');
				}
				tT = s.join();
			}

			rating.loadGraphic(Paths.image('menus/trophies/pico/pico${data.rating}'));
			desc.text = (data.secret && !unlocked) ? 'It\'s a secret. Find it out yourself buddy! Shouldn\'t be too hard ;)${FlxG.random.bool(10) ? ' also fuck you' : ''}' : data.desc;

			title.text = tT;
			title.updateHitbox();
			title.y = icon.y + 15;

			highlightGrp.members[trophy.ID].alpha = 0.4;
		} else {
			highlightGrp.members[trophy.ID].alpha = 0.001;
		}
	}
}