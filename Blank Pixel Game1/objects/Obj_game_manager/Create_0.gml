// Progression & Season Tracking
global.player_level   = 1; // 1 = Spring, 2 = Summer, 3 = Autumn, 4 = Winter
global.player_exp     = 0;
global.current_season = 1;
global.season_names   = ["Spring", "Summer", "Autumn", "Winter"];

// EXP required to finish each season:
// Index 0 (Spring -> Summer): 100 EXP
// Index 1 (Summer -> Autumn): 150 EXP
// Index 2 (Autumn -> Winter): 220 EXP
// Index 3 (Winter -> End):    300 EXP
global.season_exp_caps = [100, 200, 300, 400];
global.exp_needed      = global.season_exp_caps[global.current_season - 1];

// Herbarium Tracking
global.herbarium_discovered   = ds_list_create();
global.plants_collected_count = 0;