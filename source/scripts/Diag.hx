// Temporary diagnostics for group/class creation under Psych HScript.
try { trace("DIAG start"); } catch (e:Dynamic) {}
try { trace("DIAG typedGroupClass=" + (Type.resolveClass("flixel.group.FlxTypedSpriteGroup") != null)); } catch (e:Dynamic) { trace("DIAG typedGroupClass err " + e); }
try { trace("DIAG spriteGroupClass=" + (Type.resolveClass("flixel.group.FlxSpriteGroup") != null)); } catch (e:Dynamic) { trace("DIAG spriteGroupClass err " + e); }
try { trace("DIAG getClass=" + (Type.getClass(game.boyfriendGroup) != null)); } catch (e:Dynamic) { trace("DIAG getClass err " + e); }
try {
	var c = Type.getClass(game.boyfriendGroup);
	if (c != null) {
		var g = Type.createInstance(c, [10, 20]);
		trace("DIAG create2=" + (g != null));
	}
} catch (e:Dynamic) { trace("DIAG create2 err " + e); }
try {
	var c = Type.getClass(game.boyfriendGroup);
	if (c != null) {
		var g = Type.createInstance(c, []);
		trace("DIAG create0=" + (g != null));
	}
} catch (e:Dynamic) { trace("DIAG create0 err " + e); }
try {
	var g = game.boyfriendGroup.clone();
	trace("DIAG clone=" + (g != null));
	if (g != null) {
		g.clear();
		trace("DIAG clear ok members=" + g.members.length);
	}
} catch (e:Dynamic) { trace("DIAG clone err " + e); }
try { trace("DIAG animClass=" + (Type.resolveClass("flxanimate.FlxAnimate") != null)); } catch (e:Dynamic) { trace("DIAG animClass err " + e); }
try {
	var c = Type.resolveClass("flxanimate.FlxAnimate");
	if (c != null) {
		var a = Type.createInstance(c, [5, 6]);
		trace("DIAG animCreate=" + (a != null));
		if (a != null) trace("DIAG animObj x=" + a.x + " y=" + a.y + " hasAnim=" + (a.anim != null));
	}
} catch (e:Dynamic) { trace("DIAG animCreate err " + e); }
try { trace("DIAG shader=" + (new FlxRuntimeShader() != null)); } catch (e:Dynamic) { trace("DIAG shader err " + e); }
