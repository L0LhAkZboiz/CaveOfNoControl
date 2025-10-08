audio_play_sound(snGame, 1, true);
application_surface_draw_enable(false)
var _cam = view_get_camera(0)
var _camw = camera_get_view_width(_cam)
var _camh = camera_get_view_height(_cam)
light_surface =  surface_create(_camw, _camh)
randomize()


global.game = true
global.mp_grid = 0
cursor_sprite = sCrosshair
window_set_cursor(cr_none)
