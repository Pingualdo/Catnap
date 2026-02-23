if (global.botao_on)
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
        y += 2;

        if (y > y_fechado)
            y = y_fechado;
    }
}


