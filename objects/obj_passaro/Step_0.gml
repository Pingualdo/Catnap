tempo_z++;

if (tempo_z >= intervalo)
{
    tempo_z = 0;
    
    var z = instance_create_layer(x, y - 16, "Instances", obj_z);
    z.x += random_range(-6,6); // leve variação lateral
}