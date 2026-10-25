// Progression & Season Tracking
global.player_level   = 1; // 1 = Spring, 2 = Summer, 3 = Autumn, 4 = Winter
global.player_exp     = 0;
global.current_season = 1;
global.season_names   = ["Spring", "Summer", "Autumn", "Winter"];

// EXP required to finish each season:
// Index 0 (Spring -> Summer): 200 EXP
// Index 1 (Summer -> Autumn): 250 EXP
// Index 2 (Autumn -> Winter): 300 EXP
// Index 3 (Winter -> End):    350 EXP
global.season_exp_caps = [200, 250, 300, 350];
global.exp_needed      = global.season_exp_caps[global.current_season - 1];

// Herbarium Tracking
global.herbarium_discovered   = ds_list_create();
global.plants_collected_count = 0;