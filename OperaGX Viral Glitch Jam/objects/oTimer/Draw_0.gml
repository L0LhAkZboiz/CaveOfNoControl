draw_set_font(f1)
draw_set_colour(c_white)


if global.seconds < 10 and global.mins < 10
{
	draw_text(global.char_x - 65, global.char_y - 79, string(global.hours) + ":0" + string(global.mins) + ":0" + string(global.seconds))
}
else if global.seconds >= 10 and global.mins >= 10
{
	draw_text(global.char_x - 65, global.char_y - 79, string(global.hours) + ":" + string(global.mins) + ":" + string(global.seconds))
}
else if global.seconds < 10 and global.mins >= 10
{
	draw_text(global.char_x - 65, global.char_y - 79, string(global.hours) + ":" + string(global.mins) + ":0" + string(global.seconds))
}
else if global.seconds >= 10 and global.mins < 10
{
	draw_text(global.char_x - 65, global.char_y - 79, string(global.hours) + ":0" + string(global.mins) + ":" + string(global.seconds))	
}