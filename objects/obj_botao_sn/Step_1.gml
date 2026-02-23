// -------------------------
// FADE VISUAL (só no sonho)
// -------------------------

if (global.sonho)
{
    image_alpha = clamp(image_alpha + 0.05, 0, 1);
}
else
{
    image_alpha = clamp(image_alpha - 0.05, 0, 1);
}


// -------------------------
// DETECTAR SE ESTÁ PRESSIONADO
// -------------------------

var pressionado = place_meeting(x, y, obj_player_sonho)
               || place_meeting(x, y, obj_caixa);


// -------------------------
// ATUALIZAR ESTADO
// -------------------------

if (pressionado)
{
    image_index = 1;
    global.botao_on = true;
    global.chuva = true;
}
else
{
    image_index = 0;
    global.botao_on = false;
    global.chuva = false;
}