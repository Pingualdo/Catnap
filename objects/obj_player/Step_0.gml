#region movimentaçao e gravidade



if (global.sonho = false)
{
move = -keyboard_check(vk_left)+keyboard_check(vk_right)
hsp = move*spd
}


if (move != 0) 
{
	sprite_index = spr_player_move
    image_xscale = move;
}
else
{
	sprite_index = spr_player
}

var move_amount = hsp;

while (move_amount != 0)
{
    var step = sign(move_amount);

    if (!place_meeting(x + step, y, obj_solido))
    {
        x += step;
    }
    else
    {
        break;
    }

    move_amount -= step;
}

if place_meeting(x, y + vsp, obj_solido)
{
	while !place_meeting(x, y + sign(vsp), obj_solido)
	{
		y += sign(vsp);
	}
	vsp = 0;
}
y += vsp;
y = round(y);


if (!global.sonho && place_meeting(x, y + 1, obj_solido))
   {
    if (keyboard_check_pressed(vk_space))
	{
		audio_play_sound(snd_pulo,1,0,1)
        vsp = -8;  // Define a força do pulo
    } else 
	{
        vsp = 0;  // Mantém a velocidade em 0 quando no chão e não está pulando
    }
} 
else 
{
    vsp += 0.5;  // Gravidade reduzida para queda mais lenta
}


if (!place_meeting(x, y+1, obj_solido)) // está no ar
{
    sprite_index = spr_player_pulo;
    
    if (vsp < 0) {
        image_index = 0; // subindo
    } else {
        image_index = 1; // caindo
    }
}


#endregion

// Alterna sonho
if (keyboard_check_pressed(ord("Z")) && place_meeting(x, y+1, obj_solido))
{
	hsp = 0
    global.sonho = !global.sonho;
	instance_create_depth(x,y+12,1.5,obj_player_sonho)
	if (global.sonho == true)
	audio_play_sound(snd_purr,1,1,1)

{
	instance_create_layer(0,0,"player",obj_sonho)
}
}

// Se estiver sonhando
if (global.sonho)
{
    sprite_index = spr_player_sono;
    image_speed = 1;
		
}
else
{
audio_stop_sound(snd_purr)
}

if (keyboard_check_pressed(ord("R")))
{
	room_restart()
	global.sonho = false
	global.chuva = false
	global.botao_sonho = 0
}

// É melhor colocar o 'choose' dentro do IF 
// Assim o PC só escolhe o som no momento exato do clique.
if (keyboard_check_pressed(ord("X")) && global.sonho == false)
{
    var som = choose(snd_meow1, snd_meow2);
    audio_play_sound(som, 1, false);
}





