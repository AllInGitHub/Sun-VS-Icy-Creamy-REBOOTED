package;

import flixel.FlxGame;
import openfl.display.Sprite;

class Main extends Sprite
{
	// Constants
	public static final SCRATCH_SCALEFACTOR:Float = /*0.5*/ 2.0;

	// Main Entry Point
	public function new()
	{
		super();
		FlxAssets.FONT_DEFAULT = "assets/fonts/ScratchPixel.ttf";
		FlxAssets.FONT_DEBUGGER = "assets/fonts/x04B_03_.TTF";
		addChild(new FlxGame(0, 0, states.PlayState));
	}
}
