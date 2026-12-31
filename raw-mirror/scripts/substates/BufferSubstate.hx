import funkin.game.shaders.GreenScreenShader;
import funkin.backend.plugins.ModPlugin;
import funkin.utils.CameraUtil;

function onLoad()
{
    CameraUtil.lastCamera.zoom = 0.5;

    var songtxt = ModPlugin.instance.callOnPlugin('Utils', 'menuIntroCard', ["Game Over", 'theWAHbox, Sturm, Wrathstetic', [24, -5, 500]]);
    songtxt.camera = CameraUtil.lastCamera;
    add(songtxt);
    trace(songtxt);

    FunkinSound.playMusic(Paths.music("gameOver"));
    buffer.play();
}