x = view_xport[0]
y = view_yport[0]
draw_set_font(f3)
draw_set_colour(c_white)
draw_sprite(sKey, image_index, x + 50, y + 150)
draw_text(x + 104, y + 150, ": " + string(global.key_count))
draw_sprite(sKills, image_index, x + 250, y + 20)
draw_text(x + 320, y + 50, ": " + string(global.kills))