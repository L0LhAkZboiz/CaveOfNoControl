draw_set_font(f1)
draw_set_colour(c_white)

if global.seconds < 10 and global.mins < 10
{
	draw_text(view_xport[0] +320, 20, string(global.hours) + ":0" + string(global.mins) + ":0" + string(global.seconds))
}
else if global.seconds >= 10 and global.mins >= 10
{
	draw_text(view_xport[0] +320, 20, string(global.hours) + ":" + string(global.mins) + ":" + string(global.seconds))
}
else if global.seconds < 10 and global.mins >= 10
{
	draw_text(view_xport[0] +320, 20, string(global.hours) + ":" + string(global.mins) + ":0" + string(global.seconds))
}
else if global.seconds >= 10 and global.mins < 10
{
	draw_text(view_xport[0] +320, 20, string(global.hours) + ":0" + string(global.mins) + ":" + string(global.seconds))	
}

if global.win
{
	draw_text(view_xport[0] + 850, 20, "YOU WIN")
}
else
{
	draw_text(view_xport[0] + 850, 20, "YOU LOSE")
}

draw_text(500, 500, "Play Again? PRESS SPACE")
draw_text(500, 700, "Exit? Press ESC")
