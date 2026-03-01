if (distance_to_object(obj_player) < 80)
{
    tempo_latido--;

    if (tempo_latido <= 0)
    {
		    var som = choose(snd_latido, snd_latido2);
        audio_play_sound(som, 1, false);
        tempo_latido = room_speed * 1;
		sprite_index = spr_keko_latindo
    }
}
else
{
sprite_index = spr_keko
}