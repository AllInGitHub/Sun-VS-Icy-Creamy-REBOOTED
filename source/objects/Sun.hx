package objects;

import flixel.FlxSprite;

class Sun extends FlxSprite
{
	public function new()
	{
		super(0, 0, "assets/images/sun.png");
		// scale *= Main.SCRATCH_SCALEFACTOR;
		updateHitbox();
	}
}
