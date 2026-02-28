x = mouse_x;
y = mouse_y;

if mouse_check_button(mb_left)
{
    image_index = 1;
	}
else
{
    image_index = 0;
}
if mouse_check_button_pressed(mb_left)
    audio_play_sound(snd_click,1,0,0);
