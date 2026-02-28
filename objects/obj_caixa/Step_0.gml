
// Gravidade primeiro
vsp += 0.1;

// Colisão vertical
if (place_meeting(x, y + vsp, obj_bloco) 
||  place_meeting(x, y + vsp, obj_tabua)
||  place_meeting(x, y + vsp, obj_player)
||  place_meeting(x, y + vsp, obj_caixa))
{
    while (!place_meeting(x, y + sign(vsp), obj_bloco) 
    &&     !place_meeting(x, y + sign(vsp), obj_tabua)
    &&     !place_meeting(x, y + sign(vsp), obj_player)
    &&     !place_meeting(x, y + sign(vsp), obj_caixa))
    {
        y += sign(vsp);
    }
    vsp = 0;
}
y += vsp;

// --- EMPURRAR CORRETO ---

// Player empurrando da esquerda
var player = instance_place(x - 1, y, obj_player);

if (player != noone && player.hsp > 0)
{
    if (!place_meeting(x + 1, y, obj_bloco) &&
        !place_meeting(x + 1, y, obj_caixa))
    {
        x += 1;
    }
}

// Player empurrando da direita
player = instance_place(x + 1, y, obj_player);

if (player != noone && player.hsp < 0)
{
    if (!place_meeting(x - 1, y, obj_bloco) &&
        !place_meeting(x - 1, y, obj_caixa))
    {
        x -= 1;
    }
}
// --- EMPURRAR CORRETO ---

// Player SONHO empurrando da esquerda
var player = instance_place(x - 1, y, obj_player_sonho);

if (player != noone && player.hsp > 0)
{
    if (!place_meeting(x + 1, y, obj_bloco) &&
    (!place_meeting(x + 1, y, obj_player) &&
        !place_meeting(x + 1, y, obj_caixa)))
    {
        x += 1;
    }
}

// Player SONHO empurrando da direita
player = instance_place(x + 1, y, obj_player_sonho);

if (player != noone && player.hsp < 0)
{
    if (!place_meeting(x - 1, y, obj_bloco) &&
     (!place_meeting(x - 1, y, obj_player) &&
        !place_meeting(x - 1, y, obj_caixa)))
    {
        x -= 1;
    }
}