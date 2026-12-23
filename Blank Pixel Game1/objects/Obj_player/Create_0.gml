// FIX: this object is persistent. If a copy already exists (e.g. returning to
// starting_point), destroy this new duplicate so only one ever exists.
if (instance_number(object_index) > 1) {
    instance_destroy();
    exit;
}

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
has_journal = false; // FIX: was true, so the journal pickup did nothing. Now set to true by obj_item_journal.

// NEW: "Continue" from the main menu restores the journal and greets the player
if (variable_global_exists("save_has_journal") && global.save_has_journal) has_journal = true;
if (variable_global_exists("loaded_from_save") && global.loaded_from_save) {
    global.loaded_from_save = false;
    global.last_discovered_plant = "Welcome back, Botanist! Your journal and progress were loaded.";
    global.toast_timer = 200;
}