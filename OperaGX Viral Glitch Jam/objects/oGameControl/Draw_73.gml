var _cam = view_get_camera(0)
if !surface_exists(self.light_surface)
{
	var _camw = camera_get_view_width(_cam)
	var _camh = camera_get_view_height(_cam)
	self.light_surface =  surface_create(_camw, _camh + 150)
}
surface_set_target(self.light_surface)
draw_clear_alpha(c_black, .9)
camera_apply(_cam)
gpu_set_blendmode(bm_subtract)

with oTorch
{
	draw_sprite(sLight, 0, self.x-130, self.y-50)
}
with oKey
{
	draw_sprite(sLight, 0, self.x-130, self.y-50)
}
with oCharacter
{
	draw_sprite(sLight, 0, self.x - 130, self.y-50)
}
with oEnemy2
{
	draw_sprite(sLight, 0, self.x-130, self.y-50)
}
gpu_set_blendmode(bm_normal)
surface_reset_target()
