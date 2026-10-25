
right_key = keyboard_check(vk_right) || keyboard_check(ord("D"));
left_key  = keyboard_check(vk_left)  || keyboard_check(ord("A"));
up_key    = keyboard_check(vk_up)    || keyboard_check(ord("W"));
down_key  = keyboard_check(vk_down)  || keyboard_check(ord("S"));


xspd = (right_key - left_key) * move_spd;
yspd = (down_key - up_key) * move_spd;


if (right_key) face = RIGHT;
else if (left_key) face = LEFT;
else if (down_key) face = DOWN;
else if (up_key)   face = UP;

if (!place_meeting(x + xspd, y, Obj_wall))
{
    x += xspd;
}
else
{
    while (abs(xspd) > 0)
    {
        xspd -= sign(xspd);

        if (!place_meeting(x + xspd, y, Obj_wall))
        {
            x += xspd;
            break;
        }
    }
}


if (!place_meeting(x, y + yspd, Obj_wall))
{
    y += yspd;
}
else
{
    while (abs(yspd) > 0)
    {
        yspd -= sign(yspd);

        if (!place_meeting(x, y + yspd, Obj_wall))
        {
            y += yspd;
            break;
        }
    }
}

sprite_index = sprite[face];


if (xspd == 0 && yspd == 0) {
    image_index = 0; 
    image_speed = 0; 
} else {
    image_speed = 1; 
}

var _interact_key = keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("E"));

if (_interact_key) {
    var _near_plant = instance_place(x, y, obj_plant_parent);
    
    if (_near_plant != noone) {
        // Check if this plant is NOT in the herbarium yet
        if (ds_list_find_index(global.herbarium_discovered, _near_plant.plant_id) == -1) {
            // Log into herbarium list
            ds_list_add(global.herbarium_discovered, _near_plant.plant_id);
            global.plants_collected_count += 1;
            
            // Mark the in-world node as inspected
            _near_plant.is_collected = true;
            
            // Award one-time discovery EXP
            add_player_exp(_near_plant.exp_reward);
            
            show_debug_message("Recorded in Journal: " + _near_plant.plant_name + " (+" + string(_near_plant.exp_reward) + " EXP)");
        } else {
            // Already logged: Player can re-read the fact without gaining EXP or destroying the plant
            show_debug_message("Journal Entry: " + _near_plant.plant_name + " - " + _near_plant.botanical_fact);
        }
        }
    }
	depth = -bbox_bottom;