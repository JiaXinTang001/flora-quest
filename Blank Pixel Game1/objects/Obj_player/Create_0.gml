RIGHT = 0;
UP    = 1;
LEFT  = 2;
DOWN  = 3;

xspd = 0;
yspd = 0;
move_spd = 4;

sprite[RIGHT] = spr_p0_run;
sprite[UP]    = spr_p90_run;
sprite[LEFT]  = spr_p135_run;
sprite[DOWN]  = spr_p270_run;

face = DOWN;

if (place_meeting(x, y, Obj_wall))
{
    show_debug_message("Touching wall!");
}
if (!variable_global_exists("herbarium_discovered")) {
    global.herbarium_discovered = ds_list_create();
    global.plants_collected_count = 0;
    global.player_level = 1;
    global.player_exp = 0;
    global.season_exp_caps = [100, 200, 300, 3400];
    global.exp_needed = 100;
}
has_journal = false;