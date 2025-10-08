function check_player()
{
	var _dis = distance_to_object(oCharacter)
	if _dis <= alert_dis
	{
		image_speed = 1
		if x < oCharacter.x
		{
			sprite_index = enemynormal
		}
		if x > oCharacter.x
		{
			sprite_index = enemyinverse
		}
		var _player_located = mp_grid_path(global.mp_grid, path, x, y, oCharacter.x, oCharacter.y, 1)
		if _player_located
		{
			path_start(path, enemy_speed, path_action_stop, false)
		}
	}
	
}
function check_alive()
{
	if hp == 0
	{
		global.kills += 1
		instance_destroy()
	}
}