package states;

import objects.Sun;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.FlxSubState;
import objects.IcyCreamy;

class PlayState extends FlxState
{
	private static var _subMenu:Int = -1;
	public static var instance(default, null):PlayState;

	var icycreamy:IcyCreamy;

	@:allow(objects.IcyCreamy)
	var sun:Sun;

	override public function create()
	{
		instance = this;
		bgColor = 0xFF00FFFF;
		icycreamy = new IcyCreamy();
		sun = new Sun();
		add(icycreamy);
		add(sun);
		// openSubState(new states.substates.MainMenuSubState());
		subMenu = 0;
		super.create();
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);
	}

	public var subMenu(get, set):Int;
	public var subMenuClass(get, never):Class<FlxSubState>;

	@:noCompletion
	private function get_subMenu():Int
	{
		return _subMenu;
	}

	@:noCompletion
	private function set_subMenu(value:Int):Int
	{
		_subMenu = value;
		var subClass = getSubMenuClass(value);
		if (subClass != null)
			openSubState(Type.createInstance(subClass, []));
		else
			closeSubState();
		return _subMenu;
	}

	@:noCompletion
	private function get_subMenuClass():Class<FlxSubState>
	{
		return getSubMenuClass(_subMenu);
	}

	final getSubMenuClass:(id:Int) -> Class<FlxSubState> = (id) ->
	{
		return switch (id)
		{
			case 0: states.substates.MainMenuSubState;
			default: null;
		}
	}
}
