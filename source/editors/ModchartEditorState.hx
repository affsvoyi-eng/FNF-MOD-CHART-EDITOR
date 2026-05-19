package editors;

import flixel.FlxState;
import flixel.FlxG;

import flixel.group.FlxGroup;

import flixel.FlxSprite;

import flixel.text.FlxText;

import flixel.ui.FlxButton;

import flixel.graphics.frames.FlxAtlasFrames;

import backend.SongLoader;

class ModchartEditorState extends FlxState
{
    // =====================================
    // BPM
    // =====================================

    public var bpm:Float = 120;

    public var crochet:Float = 0;

    public var stepCrochet:Float = 0;

    public var currentStep:Int = 0;

    // =====================================
    // GROUPS
    // =====================================

    public var grid:FlxGroup;

    public var notes:FlxGroup;

    // =====================================
    // TIMELINE
    // =====================================

    public var slider:FlxSprite;

    public var playing:Bool = false;

    // =====================================
    // XML FRAMES
    // =====================================

    public var strumFrames:FlxAtlasFrames;

    // =====================================
    // UI
    // =====================================

    public var stepText:FlxText;

    override public function create()
    {
        super.create();

        calculateSteps();

        grid = new FlxGroup();

        notes = new FlxGroup();

        add(grid);

        add(notes);

        // =================================
        // LOAD XML ATLAS
        // =================================

        strumFrames = FlxAtlasFrames.fromSparrow(
            "assets/images/NOTE_assets.png",
            "assets/images/NOTE_assets.xml"
        );

        createGrid();

        createSlider();

        createButtons();

        stepText = new FlxText(
            10,
            10,
            0,
            "STEP: 0"
        );

        stepText.size = 24;

        add(stepText);
    }

    // =====================================
    // STEP CALCULATION
    // =====================================

    function calculateSteps()
    {
        crochet = (60 / bpm) * 1000;

        stepCrochet = crochet / 4;
    }

    // =====================================
    // GRID
    // =====================================

    function createGrid()
    {
        var startX:Int = 200;

        // gray arrows

        var arrowNames:Array<String> = [
            "arrowLEFT0000",
            "arrowDOWN0000",
            "arrowUP0000",
            "arrowRIGHT0000"
        ];

        // =================================
        // STRUM LINE
        // =================================

        for(lane in 0...4)
        {
            var strum = new FlxSprite(
                startX + (lane * 100),
                420
            );

            strum.frames = strumFrames;

            strum.animation.addByPrefix(
                "static",
                arrowNames[lane],
                24,
                false
            );

            strum.animation.play("static");

            strum.scale.set(0.7, 0.7);

            strum.updateHitbox();

            add(strum);
        }

        // =================================
        // GRID SQUARES
        // =================================

        for(i in 0...8)
        {
            for(lane in 0...4)
            {
                var square = new FlxSprite(
                    startX + (lane * 100),
                    100 + (i * 80)
                );

                square.makeGraphic(
                    80,
                    80,
                    0x22000000
                );

                grid.add(square);

                // timeline line

                var line = new FlxSprite(
                    startX + (lane * 100),
                    100 + (i * 80)
                );

                line.makeGraphic(
                    80,
                    2,
                    0x66FFFFFF
                );

                grid.add(line);

                // step number

                var stepLabel = new FlxText(
                    startX + (lane * 100) + 4,
                    100 + (i * 80) + 4,
                    0,
                    "" + i
                );

                stepLabel.size = 12;

                add(stepLabel);
            }
        }

        // center timing line

        var centerLine = new FlxSprite(
            180,
            420
        );

        centerLine.makeGraphic(
            450,
            4,
            0xFFFF0000
        );

        add(centerLine);
    }

    // =====================================
    // SLIDER
    // =====================================

    function createSlider()
    {
        slider = new FlxSprite(
            180,
            100
        );

        slider.makeGraphic(
            450,
            6,
            0xFFFFFF00
        );

        add(slider);
    }

    // =====================================
    // BUTTONS
    // =====================================

    function createButtons()
    {
        var playButton = new FlxButton(
            20,
            650,
            "PLAY",
            function()
            {
                playing = true;

                SongLoader.play();
            }
        );

        add(playButton);

        var pauseButton = new FlxButton(
            120,
            650,
            "PAUSE",
            function()
            {
                playing = false;

                SongLoader.pause();
            }
        );

        add(pauseButton);

        var instButton = new FlxButton(
            240,
            650,
            "LOAD INST",
            function()
            {
                SongLoader.loadInst();
            }
        );

        add(instButton);

        var voicesButton = new FlxButton(
            400,
            650,
            "LOAD VOICES",
            function()
            {
                SongLoader.loadVoices();
            }
        );

        add(voicesButton);
    }

    // =====================================
    // UPDATE
    // =====================================

    override public function update(elapsed:Float)
    {
        super.update(elapsed);

        if(playing)
        {
            slider.y += 200 * elapsed;

            currentStep = Std.int(
                (slider.y - 100) / 80
            );

            stepText.text =
                "STEP: " + currentStep;

            if(slider.y > 740)
            {
                slider.y = 100;
            }
        }
    }
}
