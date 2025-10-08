audio_play_sound(sfxShooting, 1, false)
range = 250
owner_id = noone

function bullet_death()
{
	speed = 0
	instance_destroy()
}