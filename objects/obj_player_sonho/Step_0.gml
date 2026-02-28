#region movimentação e gravidade

// Só funciona quando estiver NO SONHO
if (global.sonho)
{
    move = -keyboard_check(vk_left) + keyboard_check(vk_right);
    hsp = move * spd;
}
else
{
    hsp = 0;
}

// ===== ANIMAÇÃO MOVIMENTO =====
if (move != 0) 
{
    sprite_index = spr_player_move_sn;
    image_xscale = move;
}
else
{
    sprite_index = spr_player_sn;
}

// ===== MOVIMENTO HORIZONTAL =====
var move_amount = hsp;

while (move_amount != 0)
{
    var step = sign(move_amount);

    if (!place_meeting(x + step, y, obj_solido) &&
        !place_meeting(x + step, y, obj_bloco_sn) &&
        !place_meeting(x + step, y, obj_player))
    {
        x += step;
    }
    else
    {
        break;
    }

    move_amount -= step;
}

// ===== COLISÃO VERTICAL =====
if (place_meeting(x, y + vsp, obj_solido) ||
    place_meeting(x, y + vsp, obj_bloco_sn) ||
    place_meeting(x, y + vsp, obj_player))
{
    while (!place_meeting(x, y + sign(vsp), obj_solido) &&
           !place_meeting(x, y + sign(vsp), obj_bloco_sn) &&
           !place_meeting(x, y + sign(vsp), obj_player))
    {
        y += sign(vsp);
    }
    
    vsp = 0;
}

y += vsp;
y = round(y);

// ===== PULO =====
if (global.sonho &&
   (place_meeting(x, y + 1, obj_solido) ||
    place_meeting(x, y + 1, obj_bloco_sn) ||
    place_meeting(x, y + 1, obj_player)))
{
    if (keyboard_check_pressed(vk_space))
    {
        audio_play_sound(snd_pulo, 1, false);
        vsp = -8;
    }
}
else
{
    vsp += 0.5;
}

// ===== SPRITE DE PULO =====
if (!(place_meeting(x, y+1, obj_solido) ||
      place_meeting(x, y+1, obj_bloco_sn) ||
      place_meeting(x, y+1, obj_player)))
{
    sprite_index = spr_player_pulo_sn;

    if (vsp < 0)
        image_index = 0;
    else
        image_index = 1;
}

#endregion

// Se sair do sonho, destrói esse objeto
if (!global.sonho)
{
    instance_create_depth(x, y-19, 1, obj_fumaca);
    instance_destroy();
}

image_alpha = clamp(image_alpha + 0.01, 0, 1);