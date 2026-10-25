
// Journal toggle & Freeze handling
if (has_journal) {
    if (keyboard_check_pressed(ord("J"))) {
        global.journal_open = !global.journal_open;
    }
}

var _is_exam = variable_global_exists("exam_active") && global.exam_active;

if (global.journal_open || _is_exam) {
    if (keyboard_check_pressed(vk_escape)) {
        if (global.journal_open) {
            global.journal_open = false;
        } else if (_is_exam) {
            global.exam_active = false;
        }
    }
    // Freeze player while reviewing the botanical journal or taking an exam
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

if (_interact_key) {
    // Proximity circle check allows interacting without standing directly on top of the mask
    var _near_plant = collision_circle(x, y, 36, obj_plant_parent, false, true);
    
    if (_near_plant != noone) {
        // Check if this plant is NOT in the herbarium yet
        if (ds_list_find_index(global.herbarium_discovered, _near_plant.plant_id) == -1) {
            // Log into herbarium list
            ds_list_add(global.herbarium_discovered, _near_plant.plant_id);
            global.plants_collected_count += 1;
            
            // Mark the in-world node as inspected & discovered
            _near_plant.is_discovered = true;
            _near_plant.is_collected = true;
            _near_plant.is_sampled = true;
            
            // Notification toast
            global.last_discovered_plant = "★ Discovered: " + _near_plant.plant_name + " (+" + string(_near_plant.exp_reward) + " EXP)";
            global.toast_timer = 200;
            
            // Award one-time discovery EXP
            add_player_exp(_near_plant.exp_reward);
            
            show_debug_message("Recorded in Journal: " + _near_plant.plant_name + " (+" + string(_near_plant.exp_reward) + " EXP)");
        } else {
            // Already logged in herbarium: check if this particular specimen node has been field-sampled
            if (!variable_instance_exists(_near_plant, "is_sampled") || !_near_plant.is_sampled) {
                _near_plant.is_sampled = true;
                var _sample_exp = 15;
                add_player_exp(_sample_exp);
                global.last_discovered_plant = "🌿 Field Specimen: " + _near_plant.plant_name + " (+15 Research EXP)";
                global.toast_timer = 160;
                show_debug_message("Field Specimen Sampled: " + _near_plant.plant_name + " (+15 EXP)");
            } else {
                // Already sampled: review botanical fact
                global.last_discovered_plant = _near_plant.plant_name + ": " + _near_plant.botanical_fact;
                global.toast_timer = 140;
                show_debug_message("Journal Entry: " + _near_plant.plant_name + " - " + _near_plant.botanical_fact);
            }
        }
    }
}

depth = -bbox_bottom;