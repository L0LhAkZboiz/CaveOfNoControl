reset()
get_input()
movement()
if global.timer_run
{
	global.seconds += 1/60

	if global.seconds > 29.9 and global.seconds < 30
	{
		control_swap()
	}

	if global.seconds > 59.9 and global.seconds < 60
	{
		control_swap()
		global.mins += 1
		global.seconds = 0
	}
	if global.mins > 59
	{
		global.hours += 1
		global.mins = 0
	}
}
