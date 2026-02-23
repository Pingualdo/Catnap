if (global.botao_on == true)
{
 var xx = x + random_range(-22, 3);
        var yy = y + sprite_height/2;

        var inst = instance_create_layer(xx, yy, "Instances", obj_chuva);
        inst.image_index = irandom_range(0, 2);
}	
		