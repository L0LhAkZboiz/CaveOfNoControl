/*randomize()
width = 128
size = irandom_range(1200, 1500)
for (i=0; i<3000; i++)
{
	_dir = irandom(3)
	if _dir == 0
	{
		x+=width
	}
	if _dir == 1
	{
		x-=width
	}
	if _dir == 2
	{
		y+=width
	}
	if _dir == 3
	{
		y-=width
	}
	if !place_meeting(x,y, oTile)
	{
		instance_create_layer(x, y, 0, oTile)
	}
	if instance_number(oTile) >= size
	{
		with oTile
		{
			if place_free(x+width, y)
			{
				instance_create_layer(x + width, y, 0, oWall)
			}
			if place_free(x-width, y)
			{
				instance_create_layer(x - width, y, 0, oWall)
			}
			if place_free(x, y + width)
			{
				instance_create_layer(x, y + width, 0, oWall)
			}
			if place_free(x, y-width)
			{
				instance_create_layer(x, y - width, 0, oWall)
			}
		}
		break	
	}
}*/