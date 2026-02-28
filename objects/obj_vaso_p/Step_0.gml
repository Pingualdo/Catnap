switch (estado)
{
    case "parado":
        
        if (place_meeting(x, y, obj_player))
        {
            estado = "caindo";
            vsp = -3; // pequeno empurrão inicial
        }
        
    break;
    
    
    case "caindo":
        
        vsp += grav;
        y += vsp;
        image_angle += 6;
        
        if (place_meeting(x, y, obj_bloco))
        {
            estado = "quebrando";
        }
        
    break;
    
    
    case "quebrando":
        
      repeat(6)
{
    // cria caco
    var c = instance_create_layer(x, y, "Instances", obj_caco);
    c.direction = random(160);
    c.speed = random_range(1,1);
    
    // cria mato
    var m = instance_create_layer(x, y, "Instances", obj_mato);
    m.direction = random(160);
    m.speed = random_range(0.5,1.5);
}

audio_play_sound(snd_crack,1,0,1)
instance_destroy();
        
    break;
}