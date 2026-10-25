function add_player_exp(_amount) {
    if (!variable_global_exists("player_exp")) global.player_exp = 0;
    if (!variable_global_exists("exp_needed")) global.exp_needed = 100;
    if (!variable_global_exists("current_season")) global.current_season = 1;
    if (!variable_global_exists("season_exp_caps")) global.season_exp_caps = [100, 200, 300, 400];

    global.player_exp += _amount;
    show_debug_message("EXP +" + string(_amount) + " | Total: " + string(global.player_exp) + "/" + string(global.exp_needed));
    
    // Check if player reached the EXP needed for the next season
    while (global.player_exp >= global.exp_needed && global.exp_needed < 999999) {
        global.player_exp -= global.exp_needed;
        trigger_season_advance();
        
        // Stop checking if maximum season reached
        if (global.current_season > array_length(global.season_exp_caps)) {
            break;
        }
    }
}

function trigger_season_advance() {
    if (!variable_global_exists("current_season")) global.current_season = 1;
    if (!variable_global_exists("player_level")) global.player_level = 1;
    if (!variable_global_exists("season_exp_caps")) global.season_exp_caps = [100, 200, 300, 400];

    global.player_level += 1;
    global.current_season += 1;
    
    var _season_names = ["Spring", "Summer", "Autumn", "Winter"];
    if (global.current_season <= array_length(global.season_exp_caps)) {
        global.exp_needed = global.season_exp_caps[global.current_season - 1];
        var _season_name = _season_names[global.current_season - 1];
        show_debug_message("SEASON ADVANCED: " + _season_name + " | Next Cap: " + string(global.exp_needed));
    } else {
        show_debug_message("ALL SEASONS COMPLETED!");
        global.exp_needed = 999999;
    }
}