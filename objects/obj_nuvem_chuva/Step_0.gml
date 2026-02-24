var pressionado = place_meeting(x, y, obj_player_sonho)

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




if (global.chuva == true)
{
 var xx = x + random_range(-22, 3);
        var yy = y + sprite_height/2;

        var inst = instance_create_layer(xx, yy, "Instances", obj_chuva);
        inst.image_index = irandom_range(0, 2);
}	
		