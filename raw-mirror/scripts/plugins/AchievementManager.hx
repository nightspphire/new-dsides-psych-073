import funkin.utils.CameraUtil;

using StringTools;

final dataList = [
	/**
		STORY MODE
	**/
	// tutorial
	{
		name: "You got what it takes!",
		file: "tutorial",
		desc: "Beat the Tutorial.",
		rating: 0,
		secret: false
	},
	{
		name: 'You\'ve HAD what it takes!',
		file: "tutorialFC",
		desc: "FC the Tutorial.",
		rating: 1,
		secret: false
	},
	{
		name: '...you\'re kidding',
		file: "youreKidding",
		desc: "Die in the Tutorial.",
		rating: 4,
		secret: false
	},
	// w1
	{
		name: "Measuring Contest",
		file: "w1",
		desc: "Beat Week 1.",
		rating: 1,
		secret: false
	},
	{
		name: "Who's your Daddy Now?",
		file: "w1FC",
		desc: "FC Week 1.",
		rating: 2,
		secret: false
	},
	// w2
	{
		name: "Spooky Month!",
		file: "w2",
		desc: "Beat Week 2.",
		rating: 2,
		secret: false
	},
	{
		name: "Empty Stomach",
		file: "empty",
		desc: "Leave monster before Chester appears.",
		rating: 0,
		secret: true
	},
	{
		name: "I'm an FNF fan and I don't know how to read!",
		file: "genius",
		desc: "Miss the first note in Chester's solo during Monster.",
		rating: 2,
		secret: true
	},
	{
		name: "dude. you ruined it.",
		file: "dude",
		desc: "Die during Chester's solo in Monster.",
		rating: 3,
		secret: true
	},
	{
		name: "Cannibalistic Cuisine..",
		file: "w2FC",
		desc: "FC Week 2.",
		rating: 3,
		secret: false
	},
	// w3
	{
		name: "Shootin' the Ropes",
		file: "w3",
		desc: "Beat Week 3.",
		rating: 2,
		secret: false
	},
	{
		name: "Balls of Steel",
		file: "balls",
		desc: "Be hit by 10 or more Bullet notes in Week 3.",
		rating: 3,
		secret: true}
	{
		name: "Bi-Furious",
		file: "w3FC",
		desc: "FC Week 3.",
		rating: 3,
		secret: false
	},
	// weekend1
	{
		name: "Distraction Mechanic",
		file: "dis",
		desc: "Miss every note in the first section of Darnell. (Is she really THAT bad?)",
		rating: 5,
		secret: true
	}
	// w4
	{
		name: "In the Heights",
		file: "w4",
		desc: "Beat Week 4.",
		rating: 2,
		secret: false
	},
	{
		name: "Mommy? Sorry. Mommy? Sorry.",
		file: "w4FC",
		desc: "FC Week 4.",
		rating: 4,
		secret: false
	},
	{
		name: "Mama Mia!",
		file: "spag",
		desc: "Beat Spaghetti.",
		rating: 2,
		secret: false
	},
	{
		name: "Leslie Serrafimi",
		file: "spagFC",
		desc: "FC Spaghetti.",
		rating: 4,
		secret: false
	}
	// w5
	// {name: "Egg Pun", file: "w5", desc: "Beat Week 5.", rating: 2},
	// {name: "Egg-scelent job..", file: "w5FC", desc: "FC Beat Week 5.", rating: 3},
	/**
		FREEPLAY
	**/
	{
		name: "Somewhere in Florida...",
		file: "mad",
		desc: "Beat all Madness Combat songs.",
		rating: 2,
		secret: false
	},
	{
		name: "Swiss Cheese",
		file: "swiss",
		desc: "Beat Accelerant without hitting a single Bullet note.",
		rating: 4,
		secret: true
	},
	{
		name: "Combat Training",
		file: "madFC",
		desc: "FC all Madness Combat songs.",
		rating: 4,
		secret: false
	},
	{
		name: "Lit Fuse",
		file: "whit",
		desc: "Beat all Whitty songs.",
		rating: 1,
		secret: false
	},
	{
		name: "Climaxing",
		file: "whitFC",
		desc: "FC all Whitty songs.",
		rating: 2,
		secret: false
	},
	{
		name: "Dusk Til Dawn",
		file: "dusk",
		desc: "Beat all Dusk songs.",
		rating: 1,
		secret: false
	},
	{
		name: "Ragebait Successful",
		file: "duskFC",
		desc: "FC all Dusk songs.",
		rating: 2,
		secret: false
	},
	{
		name: "Accidentally Reported You",
		file: "troubleshootin",
		desc: "Beat all Troubleshootin' songs.",
		rating: 1,
		secret: false
	},
	{
		name: "OPSEC Level: Full Clear",
		file: "troubleshootinFC",
		desc: "FC all Troubleshootin' songs.",
		rating: 2,
		secret: false
	},
	{
		name: "That's not how you spell it.",
		file: "ourple",
		desc: "Beat all Ourple songs.",
		rating: 2,
		secret: false
	},
	{
		name: "dude.",
		file: "ourpleFC",
		desc: "FC all Ourple songs.",
		rating: 4,
		secret: false
	},
	{
		name: "My Childhood Nightmare",
		file: "exe",
		desc: "Beat all EXE songs.",
		rating: 3,
		secret: false
	},
	{
		name: "I'm ready for V8!",
		file: "exeFC",
		desc: "FC all EXE songs.",
		rating: 4,
		secret: false
	},
	{
		name: "Frostbite",
		file: "frost",
		desc: "Hit 5 or more ice notes in Try Harder.",
		rating: 3,
		secret: true
	},
	// {
	// 	name: "Try.. Harder?",
	// 	file: "tryHarder",
	// 	desc: "Beat Try Harder with 50 or more misses.",
	// 	rating: 3,
	// 	secret: false
	// },
	// {
	// 	name: "Breaking the Ice",
	// 	file: "breakice",
	// 	desc: "Be frozen when Zepheniah grabs you in Try Harder.",
	// 	rating: 3,
	// 	secret: true
	// },
	{
		name: "Stimulate your Senses",
		file: "gum",
		desc: "Hit 5 or more Gum notes in Milk.",
		rating: 3,
		secret: true
	},
	{
		name: "Eat a dick.",
		file: "dick",
		desc: "Hit the iconic penis pattern of gum notes in Milk.",
		rating: 3,
		secret: true
	},
	{
		name: "Miscellanious Mania",
		file: "misc",
		desc: "Beat all miscellanious Freeplay songs. (Foolhardy, AND, etc.)",
		rating: 2,
		secret: false
	},
	{
		name: "Miscellanious Masturbation",
		file: "miscFC",
		desc: "FC all miscellanious Freeplay songs.",
		rating: 4,
		secret: false
	},
	{
		name: "Dude.. hes so..",
		file: "retros",
		desc: "Beat soretro.",
		rating: 2,
		secret: false
	},
	{
		name: "Total Annihilation",
		file: "retrosFC",
		desc: "FC soretro.",
		rating: 3,
		secret: false
	},
	{
		name: "Halting The Heist",
		file: "henry",
		desc: "Get all Unique Fails in Titular.",
		rating: 4,
		secret: false
	},
	{
		name: "(with prep time)",
		file: "prep time",
		desc: "Spend 1 minute idling in the pause menu.",
		rating: 3,
		secret: false
	},
	// too lazy to implement highkey
	// {
	// 	name: "A shot in the Dark",
	// 	file: "aShotInTheDark",
	// 	desc: "Experience 4 different game-over types.",
	// 	rating: 2,
	// 	secret: false
	// },
	{
		name: "Mic Check!",
		file: "mic check",
		desc: "Press every note before a song starts.",
		rating: 0,
		secret: false
	},
	{
		name: "We were RIGHT THERE MAN!",
		file: "OhcomeonwewereRIGHTTHEREMAN",
		desc: "Exit a song within 5 seconds of it ending.",
		rating: 3,
		secret: false
	},
	{
		name: "Modchart Master",
		file: "modchart",
		desc: "FC every song with a Modchart. (Monster, Spaghetti, Endless)",
		rating: 3,
		secret: false
	}
];

// since the built in Highscore class doesnt have miss tracking, im using this
// kinda annoying but hey what are ya gonna do
var missTracker = new StringMap();

function getSpecData(name)
{
	for (i in dataList)
	{
		if (i.name == name) return i;
		continue;
	}
	
	return {
		name: "Null achievement.",
		file: "SECRET",
		desc: "This achievement does not exist. Check spelling!",
		rating: 5
	};
}

function getList()
{
	return dataList;
}

function onLoad()
{
	if (FlxG.save.data.achievements == null) FlxG.save.data.achievements = new StringMap();
	
	if (FlxG.save.data.missTracker == null) FlxG.save.data.missTracker = new StringMap();
}

function save(name:String)
{
	FlxG.save.data.achievements.set(name, true);
	
	FlxG.save.flush();
}

function get(name)
{
	final ac = FlxG.save.data.achievements.get(name);
	
	if (ac == null) return false;
	return ac;
}

function clearAll()
{
	for (i in FlxG.save.data.achievements.keys())
		FlxG.save.data.achievements.set(i, false);

	for (i in FlxG.save.data.missTracker.keys())
		FlxG.save.data.missTracker.set(i, 999);

	FlxG.save.data.completedSongs = [];
		
	FlxG.save.flush();
}

function giveAll()
{
	for (i in dataList)
		FlxG.save.data.achievements.set(i.name, true);
		
	FlxG.save.flush();
}

function makeCard(name:String, special:Bool = false, doTweenOut:Bool = true)
{
	FlxG.sound.play(Paths.sound("achievement"), 0.6);
	
	var grp = new FlxSpriteGroup();
	grp.camera = CameraUtil.lastCamera;
	
	var box = new FlxSprite().loadGraphic(Paths.image('UI/Dachievment${special ? 2 : 1}'));
	box.setScale(0.625, 0.625);
	grp.add(box);
	
	final data = getSpecData(name);
	
	var icon = new FlxSprite(7, special ? 5 : 0).loadGraphic(Paths.image('menus/trophies/boxes/${data.file}'));
	icon.setScale(0.55, 0.55);
	grp.add(icon);
	
	var rating = new FlxSprite().loadGraphic(Paths.image('menus/trophies/pico/pico${data.rating}'));
	rating.setScale(0.225, 0.225);
	rating.setPosition(box.width - rating.width * 2, box.height - rating.height - 5);
	grp.add(rating);
	
	var txtName = new FlxText();
	txtName.setFormat(Paths.font("tomo.otf"), (name.contains("how to read") ? 22 : 30), FlxColor.WHITE, FlxTextAlign.LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
	txtName.camera = CameraUtil.lastCamera;
	txtName.text = '"$name"';
	txtName.setPosition(icon.x + icon.width + 5, box.y + 45);
	txtName.fieldWidth = box.width - icon.width - 60;
	txtName.updateHitbox();
	grp.add(txtName);
	
	var txtDesc = new FlxText();
	txtDesc.setFormat(Paths.font("tomo.otf"), 18, FlxColor.WHITE, FlxTextAlign.LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
	txtDesc.camera = CameraUtil.lastCamera;
	txtDesc.text = data.desc;
	txtDesc.setPosition(txtName.x + 5, txtName.y + txtDesc.height + 5);
	txtDesc.fieldWidth = txtName.fieldWidth;
	grp.add(txtDesc);
	
	grp.y = FlxG.height;
	FlxTween.tween(grp, {y: FlxG.height - box.height + 5}, 0.9, {ease: FlxEase.quartOut});
	
	if (doTweenOut) FlxTween.tween(grp, {y: FlxG.height}, 1.1, {ease: FlxEase.quartIn, startDelay: 1.5});
	
	save(name);
	return grp;
}
