if (balancar)
{
    tempo += 0.1;
}
else
{
    tempo = lerp(tempo, 0, 0.1);
}

image_angle = sin(tempo) * 5;