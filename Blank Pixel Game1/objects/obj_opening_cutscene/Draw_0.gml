var _video_data = video_draw();
var _status = _video_data[0];

if (_status == 0) {
    var _video_surface = _video_data[1];
    
    if (surface_exists(_video_surface)) {
        draw_surface_stretched(_video_surface, 0, 0, room_width, room_height);
    }
}

// Draw subtle skip hint at bottom-right
draw_set_halign(fa_right);
draw_set_valign(fa_bottom);
draw_set_alpha(0.6);
draw_set_color(c_white);
draw_text(room_width - 24, room_height - 16, "[Space] / [Esc] Skip");
draw_set_alpha(1.0);
draw_set_halign(fa_left);
draw_set_valign(fa_top);