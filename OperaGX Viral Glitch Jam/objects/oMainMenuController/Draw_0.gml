draw_set_font(f2)
draw_set_colour(c_white)

if text_show 
{
	draw_set_font(f3)
	draw_text(450, (room_height/2) + 200, "Press SPACE to begin")
	alarm[0] = 50
}
