import backend.CoolUtil;

// NMV custom / built-in events that stock Psych Engine 0.7.3 doesn't know about.
var mid:Bool = false;
var tweenCamZoomTwn:FlxTween;
var stageZoom:Float = 0.6;

function onCreate()
{
	stageZoom = game.defaultCamZoom;
}

function easeFromName(name:String)
{
	if (name == null) return FlxEase.quadInOut;
	switch (name)
	{
		case 'linear': return FlxEase.linear;
		case 'quadIn': return FlxEase.quadIn;
		case 'quadOut': return FlxEase.quadOut;
		case 'quadInOut': return FlxEase.quadInOut;
		case 'cubeIn': return FlxEase.cubeIn;
		case 'cubeOut': return FlxEase.cubeOut;
		case 'cubeInOut': return FlxEase.cubeInOut;
		case 'quartIn': return FlxEase.quartIn;
		case 'quartOut': return FlxEase.quartOut;
		case 'quartInOut': return FlxEase.quartInOut;
		case 'quintIn': return FlxEase.quintIn;
		case 'quintOut': return FlxEase.quintOut;
		case 'quintInOut': return FlxEase.quintInOut;
		case 'circIn': return FlxEase.circIn;
		case 'circOut': return FlxEase.circOut;
		case 'circInOut': return FlxEase.circInOut;
		case 'expoIn': return FlxEase.expoIn;
		case 'expoOut': return FlxEase.expoOut;
		case 'expoInOut': return FlxEase.expoInOut;
		case 'sineIn': return FlxEase.sineIn;
		case 'sineOut': return FlxEase.sineOut;
		case 'sineInOut': return FlxEase.sineInOut;
		case 'backIn': return FlxEase.backIn;
		case 'backOut': return FlxEase.backOut;
		case 'backInOut': return FlxEase.backInOut;
		case 'bounceIn': return FlxEase.bounceIn;
		case 'bounceOut': return FlxEase.bounceOut;
		case 'elasticIn': return FlxEase.elasticIn;
		case 'elasticOut': return FlxEase.elasticOut;
		case 'smootherStepOut': return FlxEase.smootherStepOut;
		case 'smootherStepIn': return FlxEase.smootherStepIn;
	}
	return FlxEase.quadInOut;
}

function onEvent(eventName, value1, value2)
{
	switch (eventName)
	{
		case 'Set Cam Zoom':
			var z = Std.parseFloat(value1);
			if (Math.isNaN(z)) z = Std.parseFloat(value2);
			if (!Math.isNaN(z) && z > 0.05) game.defaultCamZoom = z;

		case 'Camera Zoom':
			var mult = Std.parseFloat(value1);
			if (Math.isNaN(mult)) mult = 1;
			var dur = Std.parseFloat(value2);
			if (Math.isNaN(dur) || dur <= 0) dur = 0.5;
			var target = game.defaultCamZoom * mult;
			FlxTween.tween(FlxG.camera, {zoom: target}, dur, {ease: FlxEase.quadInOut});

		case 'HUD Fade':
			var a = Std.parseFloat(value1);
			var t = Std.parseFloat(value2);
			if (Math.isNaN(t) || t <= 0) t = 1;
			if (!Math.isNaN(a)) FlxTween.tween(game.camHUD, {alpha: a}, t, {ease: FlxEase.quadInOut});

		case 'Middle Camera':
			if (value1 != null && value1.toLowerCase() == 'on') mid = true;
			else if (value1 != null && value1.toLowerCase() == 'off') mid = false;
			else mid = !mid;
			if (mid && game.dad != null && game.boyfriend != null)
			{
				var dp = game.dad.getMidpoint();
				var bp = game.boyfriend.getMidpoint();
				game.camFollow.setPosition((dp.x + bp.x) / 2, (dp.y + bp.y) / 2);
				game.defaultCamZoom = stageZoom * 0.95;
				game.isCameraOnForcedPos = true;
			}
			else
			{
				game.isCameraOnForcedPos = false;
				game.defaultCamZoom = stageZoom;
				try game.moveCameraSection() catch(e:Dynamic) {}
			}

		case 'tweenCamZoom':
			if (tweenCamZoomTwn != null) tweenCamZoomTwn.cancel();
			var pz = value1.split(',');
			if (pz.length > 1)
			{
				var tz = Std.parseFloat(pz[0]);
				var tt = Std.parseFloat(pz[1]);
				if (!Math.isNaN(tz) && !Math.isNaN(tt))
				tweenCamZoomTwn = FlxTween.tween(game, {defaultCamZoom: tz}, tt, {ease: easeFromName(value2)});
			}

		case 'CamPosTween':
			var v1 = value1.split(',');
			var v2 = value2.split(',');
			if (v1.length > 1 && v2.length > 0)
			{
				var cx = Std.parseFloat(v1[0]);
				var cy = Std.parseFloat(v1[1]);
				var cd = Std.parseFloat(v2[0]);
				var ease = v2.length > 1 ? easeFromName(v2[1]) : FlxEase.quadInOut;
				if (!Math.isNaN(cx) && !Math.isNaN(cy) && !Math.isNaN(cd))
				{
					game.isCameraOnForcedPos = true;
					FlxTween.tween(game.camFollow, {x: cx, y: cy}, cd, {ease: ease});
				}
			}

		case 'Lock On Camera':
			if (value1 != null && value1 != '')
			{
				var pa = value1.split(',');
				if (pa.length < 2) pa = value1.split(', ');
				if (pa.length > 1)
				{
					var lx = Std.parseFloat(pa[0]);
					var ly = Std.parseFloat(pa[1]);
					game.camFollow.setPosition(lx, ly);
					FlxG.camera.snapToTarget();
					if (value2 != null && value2 != '')
					{
						var lz = Std.parseFloat(value2);
						if (!Math.isNaN(lz))
						{
							game.defaultCamZoom = lz;
							FlxG.camera.zoom = lz;
						}
					}
					game.isCameraOnForcedPos = true;
				}
			}
			else
			{
				game.isCameraOnForcedPos = false;
				game.defaultCamZoom = stageZoom;
				try game.moveCameraSection() catch(e:Dynamic) {}
			}

		case 'Set Cam Pos':
			if (value1 != null && value1.indexOf(',') != -1)
			{
				var sp = value1.split(',');
				var sx = Std.parseFloat(sp[0]);
				var sy = Std.parseFloat(sp[1]);
				if (!Math.isNaN(sx) && !Math.isNaN(sy))
				{
					game.camFollow.setPosition(sx, sy);
					FlxG.camera.snapToTarget();
				}
			}
			else
			{
				var target = value1 != null ? value1.toLowerCase() : '';
				var ch = null;
				if (target == 'dad' || target == 'opponent') ch = game.dad;
				else if (target == 'gf' || target == 'girlfriend') ch = game.gf;
				else if (target == 'bf' || target == 'boyfriend') ch = game.boyfriend;
				if (ch != null)
				{
					var cp = ch.getMidpoint();
					game.camFollow.setPosition(cp.x, cp.y);
					FlxG.camera.snapToTarget();
				}
			}
			if (value2 != null && value2 != '')
			{
				var sz = Std.parseFloat(value2);
				if (!Math.isNaN(sz) && sz > 0.05) game.defaultCamZoom = sz;
			}

		case 'Screen Shake Chain':
			FlxG.camera.shake(0.03, 0.5);

		case 'Change Noteskin':
			// stock Psych uses its own note skins; nothing to do
	}
}
