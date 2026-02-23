// Criar
if (global.sonho && !sonho_criado)
{
    sonho_seq_id = layer_sequence_create("trans", x, y, sq_sonho);
    sonho_criado = true;
}

// Destruir
if (!global.sonho && sonho_criado)
{
    if (sonho_seq_id != noone)
    {
        layer_sequence_destroy(sonho_seq_id);
        sonho_seq_id = noone;
    }

    sonho_criado = false;
}