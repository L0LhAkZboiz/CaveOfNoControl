function reset()
{
	left = 0
	right = 0
	up = 0
	down = 0
}
function get_input()
{
	if keyboard_check(global.move_left)
	{
		left = 1
	}
	
	if keyboard_check(global.move_down)
	{
		down = 1
	}
	
	if keyboard_check(global.move_right)
	{
		right = 1
	}
	
	if keyboard_check(global.move_up)
	{
		up = 1
	}
}

function movement()
{
	var _hmove = right - left
	var _vmove = down - up
	
	if _hmove != 0 or _vmove != 0
	{
		image_speed = 1
		var _dir = point_direction(0,0, _hmove, _vmove)
		
		if global.movement_speed < 5
		{
			global.movement_speed += 0.25
		}
		if _hmove == -1
		{
			sprite_index = sPlayerInverse
		}
		if _hmove == 1
		{
			sprite_index = sPlayer
		}
		
		_hmove = lengthdir_x(global.movement_speed, _dir)
		_vmove = lengthdir_y(global.movement_speed, _dir)
		x+=_hmove
		y+=_vmove
	}
	if _hmove == 0 and _vmove == 0
	{
		global.movement_speed = 3
		image_speed = 0
		image_index = 0
	}
	aim_dir = point_direction(x,y, mouse_x, mouse_y)
	global.gun.image_angle = aim_dir
}
function collision()
{
	var _tx = x
	var _ty = y
	
	x = xprevious
	y = yprevious
	
	var _disx = abs(_tx - x)
	var _disy = abs(_ty - y)
	
	repeat(_disx)
	{
		if !place_meeting(x + sign(_tx - x), y, oWall)
		{
			x += sign(_tx-x)
		}	
	}
	repeat(_disy)
	{
		if !place_meeting(x, y + sign(_ty - y), oWall)
		{
			y += sign(_ty-y)
		}
	}	
}

function control_swap()
{
	var _random_num = irandom(3)
	
	if _random_num == 0
	{	
		global.move_right = ord("D")
		global.move_left = ord("A")
		global.move_up = ord("W")
		global.move_down = ord("S")
		oMoveUp.image_index = 0
		oMoveDown.image_index = 0
		oMoveLeft.image_index = 0
		oMoveRight.image_index = 0		
	}
	else if _random_num == 1
	{
		global.move_right = ord("L")
		global.move_left = ord("J")
		global.move_up = ord("I")
		global.move_down = ord("K")
		oMoveUp.image_index = 1
		oMoveDown.image_index = 1
		oMoveLeft.image_index = 1
		oMoveRight.image_index = 1
	}
	else if _random_num == 2
	{
		global.move_right = ord("2")
		global.move_left = ord("1")
		global.move_up = ord("3")
		global.move_down = ord("4")
		oMoveUp.image_index = 2
		oMoveDown.image_index = 2
		oMoveLeft.image_index = 2
		oMoveRight.image_index = 2
	}
	else if _random_num == 3
	{
		global.move_right = vk_right
		global.move_left = vk_left
		global.move_up = vk_up
		global.move_down = vk_down
		oMoveUp.image_index = 3
		oMoveDown.image_index = 3
		oMoveLeft.image_index = 3
		oMoveRight.image_index = 3
	}
	audio_play_sound(sfxControlSwitch, 1, false)
}
function take_dmg()
{
	if !is_hurt
	{
		is_hurt = true
		var _prevsprite = oCharacter.sprite_index
		if opEnemy.x > x
		{
			if _prevsprite == sPlayer
			{
				oCharacter.sprite_index = sTakeDmg
			}
			if _prevsprite == sPlayerInverse
			{
				oCharacter.sprite_index = sTakeDmgInverse
			}
			x -= 35
		}
		else if opEnemy.x < x
		{
			if _prevsprite == sPlayer
			{
				oCharacter.sprite_index = sTakeDmg
			}
			if _prevsprite == sPlayerInverse
			{
				oCharacter.sprite_index = sTakeDmgInverse
			}
			x += 35
		}
		oCharacter.sprite_index = _prevsprite
		global.hp -= 1
		
	}
	if is_hurt
	{
		audio_play_sound(sfxCharacterHurt, 1, false)
		alarm[1] = 15
	}
	
}

function check_fire()
{
	if mouse_check_button(mb_left)
	{
		if global.can_fire
		{
			global.can_fire = false
			alarm[0] = global.fire_rate
			var _dir = point_direction(x, y, mouse_x, mouse_y)
			
			var _inst = instance_create_layer(global.gun.x, global.gun.y,"gun", oBullet)
			with _inst
			{
				speed = global.bullet_speed
				direction = _dir
				image_angle = _dir
				global.owner_id = other			
			}
		}
	}
}
function update_fire_rate()
{
	if global.kills >= 3 and global.kills < 10
	{
		global.fire_rate = 20
	}
	else if global.kills >= 10 and global.kills < 20
	{
		global.fire_rate = 10
	}
	else if global.fire_rate >= 20
	{
		global.fire_rate = 5
	}
}