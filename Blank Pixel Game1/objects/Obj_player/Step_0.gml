// NEW: the player is hidden and frozen while the ending video / certificate plays
if (room == rm_intro_cutscene) { visible = false; exit; }
visible = true;

// 1. Check freezing modal states
var _is_exam = variable_global_exists("exam_active") && global.exam_active;
var _is_journal = (variable_global_exists("journal_open") && global.journal_open) || (variable_global_exists("journal_auto_active") && global.journal_auto_active);

// NEW: pause menu - freeze while paused, [Esc] opens it (when no journal / exam is open)
var _paused = variable_global_exists("game_paused") && global.game_paused;
var _is_prof_menu = variable_global_exists("prof_menu") && global.prof_menu != 0;   // NEW: professor's travel menu
if (!_paused && !_is_exam && !_is_journal && !_is_prof_menu && keyboard_check_pressed(vk_escape)) {
    if (instance_exists(obj_hud) && obj_hud.map_open) {
        obj_hud.map_open = false;          // Esc closes the big map first
    } else {
        global.game_paused = true;
        if (instance_exists(obj_hud)) { obj_hud.pause_t = 0; obj_hud.pause_idx = 0; }
        scr_sfx("snd_ui_select", 0.6);
        _paused = true;
    }
}
if (_paused || _is_prof_menu) {
    xspd = 0;
    yspd = 0;
    sprite_index = sprite_stop[face];
    image_speed = 0;
    depth = -bbox_bottom;
    exit;
}

// Active Journal Card Modal (Handles closing & freezes player)
if (_is_journal) {
    if (!variable_global_exists("journal_auto_timer")) global.journal_auto_timer = 20;
    global.journal_auto_timer += 1;
    
    // Debounce first 6 frames so the keypress that opened the UI does not immediately close it
    if (global.journal_auto_timer > 6) {
        if (keyboard_check_pressed(ord("J"))) {   // CHANGE: only [J] closes the journal
            // NEW: while the book-opening / writing animation plays, the first key press skips it
            if (variable_global_exists("journal_anim_busy") && global.journal_anim_busy) {
                global.journal_anim_skip = true;
            } else {
                global.journal_open = false;
                global.journal_auto_active = false;
                scr_sfx("snd_journal_close", 0.7);
                scr_voice_stop();
                // FIX: back to the exam - the key that closed the journal must not
                // also submit an answer or leave the exam
                if (_is_exam) global.exam_input_delay = 10;
            }
        }
    }
    xspd = 0;
    yspd = 0;
    sprite_index = sprite_stop[face];
    image_speed = 0;
    depth = -bbox_bottom;
    exit;
}

// Manual Journal Open via [J] from gameplay
// FIX: also works during an exam (the same question is still there when it closes)
if (has_journal) {
    if (keyboard_check_pressed(ord("J"))) {
        global.journal_open = true;
        scr_sfx("snd_journal_open", 0.7);
        global.journal_auto_active = false;
        global.journal_auto_timer = 0;
        if (instance_exists(obj_hud)) {
            obj_hud.journal_page = clamp(global.current_season - 1, 0, 3);
            if (!variable_instance_exists(obj_hud, "journal_selected_idx")) {
                obj_hud.journal_selected_idx = 0;
            }
        }
        xspd = 0;
        yspd = 0;
        sprite_index = sprite_stop[face];
        image_speed = 0;
        depth = -bbox_bottom;
        exit;
    }
}

// Botanical Examination Modal
if (_is_exam) {
    if (keyboard_check_pressed(vk_escape)) {
        scr_exam_leave();   // CHANGE: also stops the professor's voice
    }
    xspd = 0;
    yspd = 0;
    sprite_index = sprite_stop[face];
    image_speed = 0;
    depth = -bbox_bottom;
    exit;
}

// Controls
right_key = keyboard_check(vk_right) || keyboard_check(ord("D"));
left_key  = keyboard_check(vk_left)  || keyboard_check(ord("A"));
up_key    = keyboard_check(vk_up)    || keyboard_check(ord("W"));
down_key  = keyboard_check(vk_down)  || keyboard_check(ord("S"));
sprint_key = keyboard_check(vk_shift);

var _current_spd = sprint_key ? sprint_spd : move_spd;

// Calculate movement direction & normalize diagonals
var _dir_x = (right_key - left_key);
var _dir_y = (down_key - up_key);

if (_dir_x != 0 && _dir_y != 0) {
    _dir_x *= 0.7071;
    _dir_y *= 0.7071;
}

xspd = _dir_x * _current_spd;
yspd = _dir_y * _current_spd;

// Facing direction
if (right_key) face = RIGHT;
else if (left_key) face = LEFT;
else if (down_key) face = DOWN;
else if (up_key)   face = UP;

// Horizontal Collision
if (place_meeting(x + xspd, y, Obj_wall))
{
    while (!place_meeting(x + sign(xspd), y, Obj_wall))
    {
        x += sign(xspd);
    }
    xspd = 0;
}
x += xspd;

// Vertical Collision
if (place_meeting(x, y + yspd, Obj_wall))
{
    while (!place_meeting(x, y + sign(yspd), Obj_wall))
    {
        y += sign(yspd);
    }
    yspd = 0;
}
y += yspd;

// Animation & Sprite state
if (xspd == 0 && yspd == 0) {
    sprite_index = sprite_stop[face];
    image_index = 0; 
    image_speed = 0; 
} else {
    sprite_index = sprite_run[face];
    image_speed = sprint_key ? 1.3 : 1.0; 
}

// Plant Interaction
var _interact_key = keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("E"));

if (_interact_key && !_is_journal && !_is_exam) {
    // Proximity circle check allows interacting without standing directly on top of the mask
    var _near_plant = collision_circle(x, y, 48, obj_plant_parent, false, true); // CHANGE: was 36, easier to reach plants
    
    if (_near_plant != noone) {
        if (!has_journal) {
            // NEW: plants can only be recorded once the Botanical Journal has been picked up
            global.last_discovered_plant = "You need your Botanical Journal to record plants!";
            global.toast_timer = 150;
            scr_sfx("snd_blocked", 0.7);
        } else {
            var _pid = _near_plant.plant_id;
            var _is_first = (ds_list_find_index(global.herbarium_discovered, _pid) == -1);

            if (_is_first) {
                // Log into herbarium list (= filling in the journal)
                ds_list_add(global.herbarium_discovered, _pid);
                global.plants_collected_count += 1;

                // CHANGE: mark EVERY plant of this species as recorded, so the map / prompts update
                with (obj_plant_parent) {
                    if (plant_id == _pid) {
                        is_discovered = true;
                        is_collected = true;
                        is_sampled = true;
                    }
                }

                // EXP is only awarded here: the first time a species is written into the journal
                scr_sfx("snd_record", 0.8);
                add_player_exp(_near_plant.exp_reward);
                scr_save_game(); // NEW: autosave after every new journal entry
                show_debug_message("Recorded in Journal: " + _near_plant.plant_name + " (+" + string(_near_plant.exp_reward) + " EXP)");
            } else {
                // CHANGE: same species again = no EXP (the old +15 "field sample" bonus was removed)
                global.last_discovered_plant = _near_plant.plant_name + " is already in your journal - find a new species for EXP.";
                global.toast_timer = 180;
                scr_sfx("snd_already", 0.6);
            }

            // Open the journal on this plant's page (new entries play the writing animation)
            scr_open_journal_auto(_pid, _is_first);
        }
    }
}

depth = -bbox_bottom;