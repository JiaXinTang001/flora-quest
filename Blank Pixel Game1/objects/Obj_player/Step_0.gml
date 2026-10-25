
// 1. Check freezing modal states
var _is_exam = variable_global_exists("exam_active") && global.exam_active;
var _is_auto_journal = variable_global_exists("journal_auto_active") && global.journal_auto_active;

// Manual Journal toggle from player
if (has_journal && !_is_exam && !_is_auto_journal) {
    if (keyboard_check_pressed(ord("J"))) {
        global.journal_open = !global.journal_open;
        if (global.journal_open && instance_exists(obj_hud)) {
            obj_hud.journal_page = clamp(global.current_season - 1, 0, 3);
        }
    }
}

// Auto Journal Discovery Modal (Freezes player while reading inscribed plant data)
if (_is_auto_journal) {
    global.journal_auto_timer += 1;
    // Debounce first 12 frames so pressing [E] to inspect does not immediately close the auto UI
    if (global.journal_auto_timer > 12) {
        if (keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("E")) || keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_escape)) {
            global.journal_auto_active = false;
        }
        if (keyboard_check_pressed(ord("J"))) {
            global.journal_auto_active = false;
            global.journal_open = true;
            if (instance_exists(obj_hud)) {
                var _entry = scr_get_plant_catalog_entry(global.journal_auto_id);
                if (_entry != noone) obj_hud.journal_page = clamp(_entry.season_num - 1, 0, 3);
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

// Fullscreen Manual Journal Compendium
if (global.journal_open) {
    if (keyboard_check_pressed(vk_escape) || keyboard_check_pressed(ord("J"))) {
        global.journal_open = false;
    }
    xspd = 0;
    yspd = 0;
    sprite_index = sprite_stop[face];
    image_speed = 0;
    depth = -bbox_bottom;
    exit;
}

// Botanical Examination Modal
if (_is_exam) {
    if (keyboard_check_pressed(vk_escape)) {
        global.exam_active = false;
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

if (_interact_key && !global.journal_open && !_is_exam && !_is_auto_journal) {
    // Proximity circle check allows interacting without standing directly on top of the mask
    var _near_plant = collision_circle(x, y, 36, obj_plant_parent, false, true);
    
    if (_near_plant != noone) {
        var _is_first = (ds_list_find_index(global.herbarium_discovered, _near_plant.plant_id) == -1);
        
        if (_is_first) {
            // Log into herbarium list
            ds_list_add(global.herbarium_discovered, _near_plant.plant_id);
            global.plants_collected_count += 1;
            
            // Mark the in-world node as inspected & discovered
            _near_plant.is_discovered = true;
            _near_plant.is_collected = true;
            _near_plant.is_sampled = true;
            
            // Award one-time discovery EXP
            add_player_exp(_near_plant.exp_reward);
            show_debug_message("Recorded in Journal: " + _near_plant.plant_name + " (+" + string(_near_plant.exp_reward) + " EXP)");
        } else {
            // Already logged in herbarium: check if this particular specimen node has been field-sampled
            if (!variable_instance_exists(_near_plant, "is_sampled") || !_near_plant.is_sampled) {
                _near_plant.is_sampled = true;
                var _sample_exp = 15;
                add_player_exp(_sample_exp);
                show_debug_message("Field Specimen Sampled: " + _near_plant.plant_name + " (+15 EXP)");
            }
        }
        
        // AUTO UI: Opens by itself automatically and displays the plant data written inside it!
        scr_open_journal_auto(_near_plant.plant_id, _is_first);
    }
}

depth = -bbox_bottom;