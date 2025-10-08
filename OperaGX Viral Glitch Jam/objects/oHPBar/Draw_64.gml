if global.hp == 3
{
	x = view_xport[0]
	y = view_yport[0]
	draw_sprite(sHPBar3, image_index, x, y)
}
else if global.hp == 2
{
	x = view_xport[0]
	y = view_yport[0]
	draw_sprite(sHPBar2, image_index, x, y)
}
else if global.hp == 1
{
	x = view_xport[0]
	y = view_yport[0]
	draw_sprite(sHPBar1, image_index, x, y)
}