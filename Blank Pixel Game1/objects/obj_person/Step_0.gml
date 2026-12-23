if (variable_global_exists("game_paused") && global.game_paused) exit; // NEW: frozen while paused
// Step Event for Professor Gale Luminous
bob_timer += 0.05;
depth = -bbox_bottom;

var _is_exam = variable_global_exists("exam_active") && global.exam_active;
is_talking = _is_exam;

if (instance_exists(Obj_player)) {
    var _dist = point_distance(x, y, Obj_player.x, Obj_player.y);
    is_near_player = (_dist <= 90); // CHANGE: was 56, bigger NPC = bigger talk range
    
    // Smooth prompt & speech bubble alpha transition
    prompt_alpha = lerp(prompt_alpha, is_near_player ? 1.0 : 0.0, 0.2);
    speech_bubble_alpha = lerp(speech_bubble_alpha, (_dist <= 130 && !_is_exam) ? 1.0 : 0.0, 0.15);
    
    if (_dist <= 140 || _is_exam) {
        // Stop walking and face the player
        is_walking = false;
        walk_cycle = 0;
        
        var _dir_to_player = point_direction(x, y, Obj_player.x, Obj_player.y);
        if (_dir_to_player >= 45 && _dir_to_player < 135) face_dir = 1; // UP
        else if (_dir_to_player >= 135 && _dir_to_player < 225) face_dir = 2; // LEFT
        else if (_dir_to_player >= 225 && _dir_to_player < 315) face_dir = 0; // DOWN
        else face_dir = 3; // RIGHT
    } else {
        // Peaceful garden clearing patrol when player is away
        if (patrol_wait > 0) {
            patrol_wait -= 1;
            is_walking = false;
            walk_cycle = 0;
        } else {
            is_walking = true;
            walk_cycle += 0.12;
            x += 0.5 * patrol_dir;
            face_dir = (patrol_dir > 0) ? 3 : 2;
            
            if (abs(x - patrol_base_x) >= 60) {
                patrol_dir = -patrol_dir;
                patrol_wait = 90; // Pause 1.5s at each patrol end
            }
        }
    }
    
    // Player presses interact [E] or [Space] (ignored while the journal is open: only [J] works there)
    var _is_journal = (variable_global_exists("journal_open") && global.journal_open) || (variable_global_exists("journal_auto_active") && global.journal_auto_active);
    if (is_near_player && !_is_journal && (keyboard_check_pressed(ord("E")) || keyboard_check_pressed(vk_space))) {
        // Player turns toward Professor Gale Luminous during conversation
        var _p_dir = point_direction(Obj_player.x, Obj_player.y, x, y);
        if (_p_dir >= 45 && _p_dir < 135) Obj_player.face = Obj_player.UP;
        else if (_p_dir >= 135 && _p_dir < 225) Obj_player.face = Obj_player.LEFT;
        else if (_p_dir >= 225 && _p_dir < 315) Obj_player.face = Obj_player.DOWN;
        else Obj_player.face = Obj_player.RIGHT;
        Obj_player.sprite_index = Obj_player.sprite_stop[Obj_player.face];
        
        if (!_is_exam) {
            if (variable_global_exists("season_exam_ready") && global.season_exam_ready) {
                is_talking = true;
                scr_sfx("snd_ui_select", 0.8);
                scr_start_season_exam(global.current_season);
            } else if (variable_global_exists("game_complete") && global.game_complete) {
                // NEW: after the final exam the professor congratulates the player
                global.last_discovered_plant = "Prof. Gale Luminous: 'Well done, Master Botanist! The valley is yours to explore. Review your Journal [J] anytime.'";
                global.toast_timer = 240;
                scr_sfx("snd_ui_select", 0.6);
            } else {
                var _s_idx = variable_global_exists("current_season") ? clamp(global.current_season - 1, 0, 3) : 0;
                var _s_names = ["Spring", "Summer", "Autumn", "Winter"];
                global.last_discovered_plant = "Prof. Gale Luminous: 'Survey the " + _s_names[_s_idx] + " flora & review your Journal [J]!'";
                global.toast_timer = 180;
            }
        }
    }
}
