var _status = video_get_status();

if (_status == video_status_playing) {
    video_started = true;
}

// If the video finishes naturally after playing
if (video_started && _status == video_status_closed) {
    video_close(); 
    
    // Keep the canvas locked to our nice widescreen aspect ratio
    surface_resize(application_surface, 1280, 720);
    display_set_gui_size(1280, 720);
    
    room_goto_next(); 
}

// Manual skip backup (Spacebar / Escape)
if (keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_escape)) {
    video_close();
    
    surface_resize(application_surface, 1280, 720);
    display_set_gui_size(1280, 720);
    
    room_goto_next();
}