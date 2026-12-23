package states.substates;

import backend.Music;
import flixel.FlxCamera;
import flixel.FlxG;
import flixel.FlxSubState;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxTimer;

class MainMenuSubState extends FlxSubState
{
	var menuCamera:FlxCamera;

	override function create()
	{
		menuCamera = new FlxCamera();
		FlxG.cameras.add(menuCamera, false);
		menuCamera.bgColor = 0x00000000;
		// FlxG.sound.playMusic(FlxAssets.getSound(AssetPaths.mus_menu__ogg), 0.0);
		Music.play('mus_menu');
		new FlxTimer().start(2.0, timer ->
		{
			FlxG.sound.music.fadeIn(100 / 30);
		});
		FlxTween.num(0, 64, 100 / 30, {ease: FlxEase.linear, startDelay: 1.0}, f ->
		{
			menuCamera.bgColor.alpha = Std.int(f);
		});
		closeCallback = () -> Music.play("mus_game_01");
		super.create();
	}

	public function new()
	{
		super();
	}

	override function update(elapsed:Float)
	{
		super.update(elapsed);
	}
}
