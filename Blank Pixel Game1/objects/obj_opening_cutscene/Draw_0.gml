var _video_data = video_draw();
var _status = _video_data[0];

if (_status == 0) {
    var _video_surface = _video_data[1];
    
    if (surface_exists(_video_surface)) {
        draw_surface_stretched(_video_surface, 0, 0, room_width, room_height);
    }
}