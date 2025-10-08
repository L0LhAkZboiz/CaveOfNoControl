if global.hp == 0
{
	room_goto(GameOver)
}
if !global.game
{
	instance_destroy()
}
