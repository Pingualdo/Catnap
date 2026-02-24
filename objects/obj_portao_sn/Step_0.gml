if (global.chuva)
{
    if (y > y_aberto)
    {
        y -= 1;

        if (y < y_aberto)
            y = y_aberto;
    }
}
else
{
    if (y < y_fechado)
    {
        y += 1;

        if (y > y_fechado)
            y = y_fechado;
    }
}

if (global.sonho == 1)
{
	image_index = 1
}
else
{
	image_index = 0
}
