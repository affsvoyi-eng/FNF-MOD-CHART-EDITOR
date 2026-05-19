// ==========================================
// FIXED SongLoader.hx
// ==========================================

package backend;

import openfl.net.FileReference;
import openfl.events.Event;
import openfl.events.IOErrorEvent;
import openfl.media.Sound;

import flixel.sound.FlxSound;
import flixel.FlxG;

class SongLoader
{
    public static var inst:FlxSound;
    public static var voices:FlxSound;

    static var instFile:FileReference;
    static var voicesFile:FileReference;

    // =====================================
    // LOAD INST
    // =====================================

    public static function loadInst()
    {
        instFile = new FileReference();

        instFile.addEventListener(
            Event.SELECT,
            onInstSelected
        );

        instFile.addEventListener(
            IOErrorEvent.IO_ERROR,
            onError
        );

        instFile.browse();
    }

    static function onInstSelected(e:Event)
    {
        instFile.load();

        instFile.addEventListener(
            Event.COMPLETE,
            function(_)
            {
                var sound = Sound.fromFile(
                    instFile.name
                );

                inst = new FlxSound();

                inst.loadEmbedded(sound);

                FlxG.sound.list.add(inst);

                trace("Inst loaded!");
            }
        );
    }

    // =====================================
    // LOAD VOICES
    // =====================================

    public static function loadVoices()
    {
        voicesFile = new FileReference();

        voicesFile.addEventListener(
            Event.SELECT,
            onVoicesSelected
        );

        voicesFile.addEventListener(
            IOErrorEvent.IO_ERROR,
            onError
        );

        voicesFile.browse();
    }

    static function onVoicesSelected(e:Event)
    {
        voicesFile.load();

        voicesFile.addEventListener(
            Event.COMPLETE,
            function(_)
            {
                var sound = Sound.fromFile(
                    voicesFile.name
                );

                voices = new FlxSound();

                voices.loadEmbedded(sound);

                FlxG.sound.list.add(voices);

                trace("Voices loaded!");
            }
        );
    }

    // =====================================
    // PLAY
    // =====================================

    public static function play()
    {
        if(inst != null)
            inst.play();

        if(voices != null)
            voices.play();
    }

    // =====================================
    // PAUSE
    // =====================================

    public static function pause()
    {
        if(inst != null)
            inst.pause();

        if(voices != null)
            voices.pause();
    }

    // =====================================
    // ERROR
    // =====================================

    static function onError(e:IOErrorEvent)
    {
        trace("Audio loading error!");
    }
}
