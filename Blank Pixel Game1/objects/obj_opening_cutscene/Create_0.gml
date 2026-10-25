// 1. Set your exact desired widescreen game window dimensions (e.g., 1280x720)
var _target_w = 1280;
var _target_h = 720;

// 2. Force the actual Windows OS window container to resize
window_set_size(_target_w, _target_h);

// 3. Force the internal game drawing canvas to match that size perfectly
surface_resize(application_surface, _target_w, _target_h);

// 4. Open and play your video file
video_open("6a0a9702-9ca5-4d4c-a310-99f04159e569.mp4");
video_enable_loop(false);
video_started = false;