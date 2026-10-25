// Step Event for Professor Linnaeus
bob_timer += 0.05;
depth = -bbox_bottom;

if (instance_exists(Obj_player)) {
    var _dist = point_distance(x, y, Obj_player.x, Obj_player.y);
    is_near_player = (_dist <= 48);
    
    // Smooth prompt alpha transition
    prompt_alpha = lerp(prompt_alpha, is_near_player ? 1.0 : 0.0, 0.2);
    
    // Player presses interact [E] or [Space]
    if (is_near_player && (keyboard_check_pressed(ord("E")) || keyboard_check_pressed(vk_space))) {
        if (!variable_global_exists("exam_active") || !global.exam_active) {
            if (variable_global_exists("season_exam_ready") && global.season_exam_ready) {
                scr_start_season_exam(global.current_season);
            } else {
                var _s_idx = variable_global_exists("current_season") ? clamp(global.current_season - 1, 0, 3) : 0;
                var _s_names = ["Spring", "Summer", "Autumn", "Winter"];
                global.last_discovered_plant = "Prof. Linnaeus: 'Survey the " + _s_names[_s_idx] + " flora & review your Journal [J]!'";
                global.toast_timer = 180;
            }
        }
    }
}
