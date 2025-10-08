if global.kills < 20
{
	collision()
	audio_play_sound(sfxNoEntry, 1, false)
	show_text1 = true
	alarm[2] = 50
}
else
{
	instance_destroy(oBossRoomBlocker)
	audio_stop_all()
	audio_play_sound(snBossBattle, 1, true)
}