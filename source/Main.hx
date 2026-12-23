package;

import flixel.FlxGame;
import openfl.display.Sprite;

class Main extends Sprite
{
	public function new()
	{
		super();
		FlxAssets.FONT_DEFAULT = "assets/fonts/ScratchPixel.ttf";
		FlxAssets.FONT_DEBUGGER = "assets/fonts/x04B_03_.TTF";
		addChild(new FlxGame(0, 0, states.PlayState));
	}
}
