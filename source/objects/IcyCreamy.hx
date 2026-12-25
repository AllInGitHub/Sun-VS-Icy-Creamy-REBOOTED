package objects;

import flixel.FlxG;
import flixel.FlxSprite;
import states.PlayState;

class IcyCreamy extends FlxSprite
{
	// var oldHP:Float = 1.0;
	public function new()
	{
		super();
		loadGraphic("assets/images/icycreamy-3.png");
		// scale *= Main.SCRATCH_SCALEFACTOR;
		updateHitbox();
		screenCenter();
	}

	override function update(elapsed:Float)
	{
		FlxG.overlap(this, PlayState.instance.sun, (d1, d2) ->
		{
			health -= 1 / 3;
			loadGraphic('assets/images/icycreamy-${Std.int(health * 3)}.png');
		});
		super.update(elapsed);
	}
}
