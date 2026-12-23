var _status = video_get_status();
var _up     = keyboard_check_pressed(vk_up)   || keyboard_check_pressed(ord("W"));
var _down   = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
var _left   = keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A"));
var _right  = keyboard_check_pressed(vk_right)|| keyboard_check_pressed(ord("D"));
var _ok     = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("E"));
// FIX: the mouse only changes the highlighted button when it actually moves,
// so a resting cursor no longer overrides keyboard choices
var _mouse_moved = (mouse_x != last_mx) || (mouse_y != last_my) || mouse_check_button_pressed(mb_left);
last_mx = mouse_x;
last_my = mouse_y;
var _skip   = keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_enter);

// NEW: menu music; videos play their own soundtrack
// The ending video contains the first 42.5 s of "Starlit Ending"; the certificate carries on from there
if (state == "menu" || state == "confirm") scr_music("mus_menu");
else if (state == "certificate") scr_music("mus_ending", 42.5);
else if (state == "piano") scr_music("mus_ending");
else scr_music("");
scr_music_update();

switch (state) {

    // ---------------------------------------------------------------
    // 1. Original Flora Quest title video -> main menu
    // ---------------------------------------------------------------
    case "title":
        if (_status == video_status_playing) video_started = true;
        if ((video_started && _status == video_status_closed) || _skip) {
            video_close();
            state = "menu";
            menu_t = 0;
        }
        break;

    // ---------------------------------------------------------------
    // 2. Main menu
    // ---------------------------------------------------------------
    case "menu":
        menu_t += 1;
        if (menu_t < 15) break;   // short delay so the key that skipped the video is ignored

        var _mcount = array_length(menu_items);
        if (_up)   { menu_idx = (menu_idx - 1 + _mcount) % _mcount; if (menu_idx == 1 && !has_save) menu_idx = 0; scr_sfx("snd_ui_move", 0.6); }
        if (_down) { menu_idx = (menu_idx + 1) % _mcount;           if (menu_idx == 1 && !has_save) menu_idx = 2; scr_sfx("snd_ui_move", 0.6); }

        // Mouse support: hover + click
        for (var i = 0; i < _mcount; i++) {
            var _by = menu_y + i * menu_gap;
            if (_mouse_moved && mouse_x > 490 && mouse_x < 790 && mouse_y > _by - 24 && mouse_y < _by + 24) {
                if (i != 1 || has_save) {
                    menu_idx = i;
                    if (mouse_check_button_pressed(mb_left)) _ok = true;
                }
            }
        }

        if (_ok) {
            scr_sfx("snd_ui_select", 0.8);
            switch (menu_items[menu_idx]) {
                case "New Game":
                    if (has_save) { state = "confirm"; confirm_idx = 1; menu_t = 0; }
                    else {
                        scr_new_game();
                        video_open("flora_quest_story.mp4");
                        video_enable_loop(false);
                        video_started = false;
                        state = "story";
                    }
                    break;
                case "Continue":
                    if (has_save && scr_load_game()) {
                        display_set_gui_size(1280, 720);
                        scr_continue_at_saved_place();   // CHANGE: was always the cabin
                    }
                    break;
                case "Piano & Violin":   // NEW
                    state = "piano";
                    menu_t = 0;
                    piano_idx = 0;
                    piano_msg = "";
                    break;
                case "Quit":
                    game_end();
                    break;
            }
        }
        break;

    // ---------------------------------------------------------------
    // 2B. NEW: Piano & Violin - listen, save the music or the sheet music
    // ---------------------------------------------------------------
    case "piano":
        menu_t += 1;
        if (menu_t < 15) break;
        var _pcount = array_length(piano_items);
        if (_up)   { piano_idx = (piano_idx - 1 + _pcount) % _pcount; scr_sfx("snd_ui_move", 0.6); }
        if (_down) { piano_idx = (piano_idx + 1) % _pcount;           scr_sfx("snd_ui_move", 0.6); }
        for (var pi_i = 0; pi_i < _pcount; pi_i++) {
            var _py = 430 + pi_i * 50;
            if (_mouse_moved && mouse_x > 430 && mouse_x < 850 && mouse_y > _py - 21 && mouse_y < _py + 21) {
                piano_idx = pi_i;
                if (mouse_check_button_pressed(mb_left)) _ok = true;
            }
        }
        if (keyboard_check_pressed(vk_escape)) { piano_idx = _pcount - 1; _ok = true; }
        if (_ok) {
            scr_sfx("snd_ui_select", 0.8);
            switch (piano_idx) {
                case 0: // Play from the start
                    if (global.music_inst != -1 && audio_is_playing(global.music_inst)) audio_sound_set_track_position(global.music_inst, 0);
                    break;
                case 1:
                    piano_msg = scr_export_file("starlit_ending.mp3", "MP3 music|*.mp3", "Starlit Ending.mp3", ".mp3");
                    menu_t = 0;
                    break;
                case 2:
                    piano_msg = scr_export_file("starlit_duet_score.pdf", "PDF sheet music|*.pdf", "Starlit Ending - sheet music.pdf", ".pdf");
                    menu_t = 0;
                    break;
                case 3: // Back
                    state = "menu";
                    menu_t = 0;
                    break;
            }
        }
        break;

    // ---------------------------------------------------------------
    // 3. Confirm overwriting the save
    // ---------------------------------------------------------------
    case "confirm":
        menu_t += 1;
        if (menu_t < 8) break;
        if (_left || _right || _up || _down) { confirm_idx = 1 - confirm_idx; scr_sfx("snd_ui_move", 0.6); }
        for (var j = 0; j < 2; j++) {
            var _cx = 560 + j * 160;
            if (_mouse_moved && mouse_x > _cx - 65 && mouse_x < _cx + 65 && mouse_y > 560 && mouse_y < 604) {
                confirm_idx = j;
                if (mouse_check_button_pressed(mb_left)) _ok = true;
            }
        }
        if (keyboard_check_pressed(vk_escape)) { state = "menu"; menu_t = 15; break; }
        if (_ok) {
            scr_sfx("snd_ui_select", 0.8);
            if (confirm_idx == 0) {
                scr_delete_save();
                has_save = false;
                scr_new_game();
                video_open("flora_quest_story.mp4");
                video_enable_loop(false);
                video_started = false;
                state = "story";
            } else {
                state = "menu";
                menu_t = 15;
            }
        }
        break;

    // ---------------------------------------------------------------
    // 4. Story intro video (New Game only) -> the cabin
    // ---------------------------------------------------------------
    case "story":
        if (_status == video_status_playing) video_started = true;
        if ((video_started && _status == video_status_closed) || _skip) {
            video_close();
            surface_resize(application_surface, 1280, 720);
            display_set_gui_size(1280, 720);
            room_goto(starting_point);
        }
        break;

    // ---------------------------------------------------------------
    // 5. NEW: Ending video (after passing the Winter exam)
    // ---------------------------------------------------------------
    case "ending":
        if (_status == video_status_playing) video_started = true;
        if ((video_started && _status == video_status_closed) || _skip) {
            video_close();
            state = "certificate";
            menu_t = 0;
            cert_idx = 0;
        }
        break;

    // ---------------------------------------------------------------
    // 6. NEW: Master Botanist certificate -> Keep Exploring / Main Menu
    // ---------------------------------------------------------------
    case "certificate":
        menu_t += 1;
        if (menu_t < 20) break;
        if (_left || _right || _up || _down) { cert_idx = 1 - cert_idx; scr_sfx("snd_ui_move", 0.6); }
        for (var k = 0; k < 2; k++) {
            var _bx = 500 + k * 280;
            if (_mouse_moved && mouse_x > _bx - 120 && mouse_x < _bx + 120 && mouse_y > 640 && mouse_y < 690) {
                cert_idx = k;
                if (mouse_check_button_pressed(mb_left)) _ok = true;
            }
        }
        if (_ok) {
            scr_sfx("snd_ui_select", 0.8);
            if (cert_idx == 0) {
                // Keep Exploring: back to where the player finished the exam
                surface_resize(application_surface, 1280, 720);
                display_set_gui_size(1280, 720);
                var _rm = variable_global_exists("ending_return_room") ? global.ending_return_room : start_LV1;
                room_goto(_rm);
                if (instance_exists(Obj_player)) {
                    Obj_player.visible = true;
                    Obj_player.x = global.ending_return_x;
                    Obj_player.y = global.ending_return_y;
                }
            } else {
                // Main Menu: remove the old game objects so New Game / Continue start cleanly
                with (Obj_player) instance_destroy();
                with (obj_hud) instance_destroy();
                has_save = scr_has_save();
                menu_build();   // the piano and violin duet has just been unlocked
                menu_idx = has_save ? 1 : 0;
                state = "menu";
                menu_t = 0;
            }
        }
        break;
}
