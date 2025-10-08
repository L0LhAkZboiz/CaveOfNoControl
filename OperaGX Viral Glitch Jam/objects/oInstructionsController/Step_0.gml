if keyboard_check(vk_space)
{
	audio_stop_sound(snMainMenu)
	audio_play_sound(sfxNextLine, 1, false)
	room_goto(Game)
}