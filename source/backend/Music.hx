package backend;

import haxe.Json;
import sys.FileSystem;
import sys.io.File;
import flixel.FlxG;

class Music
{
	public static function play(musicFile:String)
	{
		if (!FileSystem.exists('assets/music/$musicFile.ogg'))
		{
			#if debug
			FlxG.log.error('File "assets/music/$musicFile.ogg" does not exist and "dir assets/music/$musicFile.*" doesn\'t return a .ogg file');
			#end
			trace('File "assets/music/$musicFile.ogg" does not exist and "dir assets/music/$musicFile.*" doesn\'t return a .ogg file');
			return;
		}
		var data:MusicJson = {
			volume: 1.0,
			loopPoint: 0.0
		};
		if (FileSystem.exists('assets/music/$musicFile.json'))
		{
			try
			{
				data = cast Json.parse(File.getContent('assets/music/$musicFile.json'));
			}
			catch (e)
			{
				#if debug
				FlxG.log.error('File "assets/music/$musicFile.json" exists but cannot be parsed correctly!');
				#end
				trace('File "assets/music/$musicFile.json" exists but cannot be parsed correctly!');
				data = {
					volume: 1.0,
					loopPoint: 0.0
				};
				return;
			}
		}
		// else
		// {
		// 	data = {
		// 		volume: 1.0,
		// 		loopPoint: 0.0
		// 	}
		// }

		FlxG.sound.playMusic(FlxAssets.getSound('assets/music/$musicFile.ogg'), data.volume);
		// if (data.loopPoint > 0.0)
		FlxG.sound.music.loopTime = data.loopPoint * 1000.0;
	}
}

typedef MusicJson =
{
	/**
	 * How loud to play the music
	 */
	var volume:Float;

	/**
	 * Where OpenFL should jump back to when the song would end
	 * and loop back to the beninging, in seconds
	 */
	var loopPoint:Float;
}
