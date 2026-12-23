// NEW: obj_hud Step - background music, the ending trigger and two test shortcuts
if (room == rm_intro_cutscene) exit;

// NEW: pause menu input (opened with [Esc] by the player)
if (!variable_global_exists("game_paused")) global.game_paused = false;
if (!variable_instance_exists(id, "pause_idx")) { pause_idx = 0; pause_t = 0; }
if (global.game_paused) {
    scr_music_update();
    pause_t += 1;
    if (pause_t <= 2) exit;   // ignore the key press that opened the menu
    var _up    = keyboard_check_pressed(vk_up)    || keyboard_check_pressed(ord("W"));
    var _down  = keyboard_check_pressed(vk_down)  || keyboard_check_pressed(ord("S"));
    var _left  = keyboard_check_pressed(vk_left)  || keyboard_check_pressed(ord("A"));
    var _right = keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"));
    var _ok    = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("E"));
    if (keyboard_check_pressed(vk_escape)) {
        global.game_paused = false;
        scr_sfx("snd_ui_select", 0.6);
        exit;
    }
    if (_up)   { pause_idx = (pause_idx - 1 + 7) mod 7; scr_sfx("snd_ui_move", 0.6); }
    if (_down) { pause_idx = (pause_idx + 1) mod 7;     scr_sfx("snd_ui_move", 0.6); }
    var _d = _right - _left;
    switch (pause_idx) {
        case 0: // Resume
            if (_ok) { global.game_paused = false; scr_sfx("snd_ui_select", 0.6); }
            break;
        case 1: // Music volume
            if (_d != 0) { global.vol_music = clamp(global.vol_music + _d, 0, 10); scr_settings_apply(); scr_settings_save(); }
            break;
        case 2: // Sound effects volume (plays a sample so you can hear it)
            if (_d != 0) { global.vol_sfx = clamp(global.vol_sfx + _d, 0, 10); scr_settings_save(); scr_sfx("snd_record", 0.8); }
            break;
        case 3: // Narration volume
            if (_d != 0) { global.vol_voice = clamp(global.vol_voice + _d, 0, 10); scr_settings_apply(); scr_settings_save(); }
            break;
        case 4: // Fullscreen
            if (_ok || _d != 0) { global.opt_fullscreen = !global.opt_fullscreen; scr_settings_apply(); scr_settings_save(); scr_sfx("snd_ui_select", 0.6); }
            break;
        case 5: // Save & Main Menu
            if (_ok) {
                scr_save_game();
                scr_sfx("snd_ui_select", 0.8);
                scr_voice_stop();
                scr_music("");
                global.game_paused = false;
                global.go_menu = true;
                with (obj_person) instance_destroy();
                with (Obj_player) instance_destroy();
                room_goto(rm_intro_cutscene);
                instance_destroy();
                exit;
            }
            break;
        case 6: // Save & Quit
            if (_ok) { scr_save_game(); game_end(); }
            break;
    }
    exit;   // nothing else runs while paused
}

// Season music (cross-fades when the season changes) + ducking under narration
var _tracks = ["mus_spring", "mus_summer", "mus_autumn", "mus_winter"];
var _s = variable_global_exists("current_season") ? clamp(global.current_season, 1, 4) : 1;
var _done = variable_global_exists("game_complete") && global.game_complete;
var _ending_soon = variable_global_exists("ending_timer") && global.ending_timer > 0;
// Keep Exploring (game finished): "Starlit Ending" loops instead of the Winter music.
// Winter stays on during the exam fanfare, until the ending video starts.
if (_done && (!_ending_soon || global.music_name == "mus_ending")) scr_music("mus_ending");
else scr_music(_tracks[_s - 1]);
scr_music_update();

// NEW: autosave the location every 5 seconds while walking around, so closing the
// window also keeps the place (only once the journal, and so a save, exists)
if (!variable_instance_exists(id, "place_t")) place_t = 0;
place_t += 1;
// skip the frame of a door: the player has moved, but the old room is still active
if (instance_exists(Obj_player)) {
    if (!variable_instance_exists(id, "place_x") || point_distance(Obj_player.x, Obj_player.y, place_x, place_y) > 40) place_t = 0;
    place_x = Obj_player.x;
    place_y = Obj_player.y;
}
if (place_t >= 300) {
    place_t = 0;
    if (instance_exists(Obj_player) && Obj_player.has_journal && scr_has_save()) {
        if (!variable_global_exists("save_room") || global.save_room != room_get_name(room)
            || point_distance(Obj_player.x, Obj_player.y, global.save_x, global.save_y) > 8) scr_save_game();
    }
}

// Ending: after the Winter exam fanfare, play the ending video + certificate
if (variable_global_exists("ending_timer") && global.ending_timer > 0) {
    global.ending_timer -= 1;
    if (global.ending_timer <= 0) {
        global.ending_return_room = room;
        global.ending_return_x = instance_exists(Obj_player) ? Obj_player.x : 0;
        global.ending_return_y = instance_exists(Obj_player) ? Obj_player.y : 0;
        global.journal_open = false;
        global.journal_auto_active = false;
        global.exam_active = false;
        global.prof_menu = 0;
        map_open = false;
        scr_voice_stop();
        scr_music("");
        if (instance_exists(Obj_player)) Obj_player.visible = false;
        global.play_ending = true;
        room_goto(rm_intro_cutscene);
        exit;
    }
}

// Test shortcuts for demos / marking (hold Ctrl + Shift):
//   F11 = instantly complete the current season's survey (exam becomes ready)
//   F12 = replay the ending (only after the game is finished)
if (keyboard_check(vk_control) && keyboard_check(vk_shift)) {
    if (keyboard_check_pressed(vk_f11) && !_done && !(variable_global_exists("season_exam_ready") && global.season_exam_ready)) {
        add_player_exp(max(0, global.exp_needed - global.player_exp));
    }
    if (keyboard_check_pressed(vk_f12) && _done) global.ending_timer = 1;
}
