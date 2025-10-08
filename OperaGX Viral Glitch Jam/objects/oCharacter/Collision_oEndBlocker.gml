if global.key_count < 4
{
	collision()
	audio_play_sound(sfxNoEntry, 1, false)
	show_text2 = true
	alarm[3] = 50
}
else
{
	instance_destroy(oEndBlocker)
	audio_stop_sound(snBossBattle)
	audio_play_sound(snGame, 1, true)
	global.timer_run = false
	global.game = false
	global.win = true
	if global.mins <= 2 and global.seconds <= 59
	{
		show_debug_message("speed")
		room_goto(FinalSpeed)
	}
	else if global.collectables == 3
	{
		show_debug_message("coll")
		room_goto(FinalCollectables)
	}
	else
	{
		show_debug_message("normal")
		room_goto(FinalCutscene)	
	}
}