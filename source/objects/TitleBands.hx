package objects;

import flixel.addons.display.FlxBackdrop;
import flixel.group.FlxGroup;
import flixel.util.FlxAxes;

/**
 * Faixas onduladas da title screen do Memes Funkin.
 *  - coisoDeCima: colada no topo, anda para a DIREITA em loop infinito
 *  - coiso:       colada na base, anda para a ESQUERDA em loop infinito
 * As duas imagens (1280x133) tem as bordas casando, entao o loop e continuo.
 */
class TitleBands extends FlxGroup
{
	public static inline var SPEED:Float = 80; // pixels por segundo (mude aqui)

	public var top:FlxBackdrop;
	public var bottom:FlxBackdrop;

	public function new()
	{
		super();

		top = new FlxBackdrop(Paths.image('coisoDeCima'), FlxAxes.X);
		top.y = 0;
		top.velocity.x = SPEED; // direita
		top.antialiasing = ClientPrefs.data.antialiasing;
		add(top);

		bottom = new FlxBackdrop(Paths.image('coiso'), FlxAxes.X);
		bottom.y = FlxG.height - bottom.height;
		bottom.velocity.x = -SPEED; // esquerda
		bottom.antialiasing = ClientPrefs.data.antialiasing;
		add(bottom);
	}
}
