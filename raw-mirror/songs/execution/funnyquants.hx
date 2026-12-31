import funkin.utils.NoteUtil;

var quants = NoteUtil.quantDefaultColors.copy();

// kade quants !
// lowkey an onSkinChanged callback or w/e would be nice cuz it'd be funny to globally enable this whenever the 'old' skin is used but w/e - marsh

var quantsEnabled = ClientPrefs.quants;
if(quantsEnabled){
    function preNoteGeneration()
    {
        NoteUtil.quantDefaultColors = [
            NoteUtil.defaultColors[3], // 4th (red)
            NoteUtil.defaultColors[1], // 8th  (blue)
            NoteUtil.defaultColors[0], // 12th (purple)
            NoteUtil.defaultColors[2], // 16th (green)
            NoteUtil.defaultColors[0], // 20th (purple)
            NoteUtil.defaultColors[0], // 24th (purple)
            NoteUtil.defaultColors[0], // 32nd (purple)
            NoteUtil.defaultColors[0], // 48th (purple)
            NoteUtil.defaultColors[0], // 64th (purple)
            NoteUtil.defaultColors[0], // 96th (purple)
            NoteUtil.defaultColors[0] // 192nd (purple)
        ];
        
    }

    function onEvent(name, v1, v2){
        if(name == 'Execution Events' && v1 == 'real intro fade'){
            NoteUtil.quantDefaultColors = quants;
        }
    }

    function onDestroy(){
        NoteUtil.quantDefaultColors = quants;
    }

    function onSpawnNoteSplash(splash, note){
        if(splash.skin.name == 'old'){
            splash.setColors(NoteUtil.colorToArray(splash.skin.colors[splash.data]));
        }
    }

    // this is stupid but it works lol
    function onUpdate(elapsed: Float){
        for(field in game.playFields.members){
            if(field._skin.name == 'old'){
                field.forEachAlive((strum) -> {
                    // lowkey stolen from strumnote
                    if(strum.anim != 'static'){
                        var color = strum.skin.colors != null ? NoteUtil.colorToArray(strum.skin.colors[strum.noteData]) : NoteUtil.getCurColors(strum.noteData, 0, player).getColors();
                
                        if(strum.rgbGraphics != null)
                            strum.rgbGraphics.setColors(color);
                        
                    }
                });
            }
        }
    }
}