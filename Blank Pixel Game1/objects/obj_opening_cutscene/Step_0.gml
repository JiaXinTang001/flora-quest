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

        if (_up)   { menu_idx = (menu_idx - 1 + 3) % 3; if (menu_idx == 1 && !has_save) menu_idx = 0; scr_sfx("snd_ui_move", 0.6); }
        if (_down) { menu_idx = (menu_idx + 1) % 3;     if (menu_idx == 1 && !has_save) menu_idx = 2; scr_sfx("snd_ui_move", 0.6); }

        // Mouse support: hover + click
        for (var i = 0; i < 3; i++) {
            var _by = 520 + i * 62;
            if (_mouse_moved && mouse_x > 490 && mouse_x < 790 && mouse_y > _by - 24 && mouse_y < _by + 24) {
                if (i != 1 || has_save) {
                    menu_idx = i;
                    if (mouse_check_button_pressed(mb_left)) _ok = true;
                }
            }
        }

        if (_ok) {
            scr_sfx("snd_ui_select", 0.8);
            switch (menu_idx) {
                case 0: // New Game
                    if (has_save) { state = "confirm"; confirm_idx = 1; menu_t = 0; }
                    else {
                        scr_new_game();
                        video_open("flora_quest_story.mp4");
                        video_enable_loop(false);
                        video_started = false;
                        state = "story";
                    }
                    break;
                case 1: // Continue
                    if (has_save && scr_load_game()) {
                        display_set_gui_size(1280, 720);
                        room_goto(starting_point);
                    }
                    break;
                case 2: // Quit
                    game_end();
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
                menu_idx = has_save ? 1 : 0;
                state = "menu";
                menu_t = 0;
            }
        }
        break;
}
