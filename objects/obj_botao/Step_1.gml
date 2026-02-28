
if (image_index == 0)
{
global.botao_on = false
}
image_index = 0

if (place_meeting(x,y, obj_caixa) or place_meeting(x,y, obj_player) or place_meeting(x,y, obj_tabua)) 
{
		if (sound_place) 
		{ audio_play_sound(sn_button,10,false,1);
		    sound_place = false;
			}
}
else
{
sound_place = true
}
	
