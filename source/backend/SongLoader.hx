package backend;

import openfl.net.FileReference;
import openfl.events.Event;
import openfl.events.IOErrorEvent;

import flixel.sound.FlxSound;
import flixel.FlxG;

class SongLoader
{
    public static var inst:FlxSound;
    public static var voices:FlxSound;

    static var instFile:FileReference;
    static var voicesFile:FileReference;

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
                var bytes = instFile.data;

                inst = new FlxSound();

                inst.loadEmbedded(bytes);

                FlxG.sound.list.add(inst);

                trace("Inst loaded!");
            }
        );
    }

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
                var bytes = voicesFile.data;

                voices = new FlxSound();

                voices.loadEmbedded(bytes);

                FlxG.sound.list.add(voices);

                trace("Voices loaded!");
            }
        );
    }

    public static function play()
    {
        if(inst != null)
            inst.play();

        if(voices != null)
            voices.play();
    }

    public static function pause()
    {
        if(inst != null)
            inst.pause();

        if(voices != null)
            voices.pause();
    }

    static function onError(e:IOErrorEvent)
    {
        trace("Audio loading error!");
    }
}
