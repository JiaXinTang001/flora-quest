RIGHT = 0;
UP    = 1;
LEFT  = 2;
DOWN  = 3;

xspd = 0;
yspd = 0;
move_spd = 3.5;
sprint_spd = 5.5;

// Running animations
sprite_run[RIGHT] = spr_p0_run;
sprite_run[UP]    = spr_p90_run;
sprite_run[LEFT]  = spr_p135_run;
sprite_run[DOWN]  = spr_p270_run;

// Idle / Stop animations
sprite_stop[RIGHT] = spr_p0_stop;
sprite_stop[UP]    = spr_p90_stop;
sprite_stop[LEFT]  = spr_p135_stop;
sprite_stop[DOWN]  = spr_p270_stop;

face = DOWN;
sprite_index = sprite_stop[DOWN];

if (!variable_global_exists("herbarium_discovered")) {
    global.herbarium_discovered = ds_list_create();
    global.plants_collected_count = 0;
    global.player_level = 1;
    global.player_exp = 0;
    global.current_season = 1;
    global.season_names = ["Spring", "Summer", "Autumn", "Winter"];
    global.season_exp_caps = [200, 250, 300, 350];
    global.exp_needed = 200;
}

global.journal_open = false;
global.last_discovered_plant = "";
global.toast_timer = 0;
has_journal = false;