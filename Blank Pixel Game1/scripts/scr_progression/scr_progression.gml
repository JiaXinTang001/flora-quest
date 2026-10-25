function add_player_exp(_amount) {
    global.player_exp += _amount;
    show_debug_message("EXP +" + string(_amount) + " | Total: " + string(global.player_exp) + "/" + string(global.exp_needed));
    
    // Check if player reached the EXP needed for the next season
    while (global.player_exp >= global.exp_needed) {
        global.player_exp -= global.exp_needed;
        trigger_season_advance();
        
        // Stop checking if maximum season reached
        if (global.current_season > array_length(global.season_exp_caps)) {
            break;
        }
    }
}

function trigger_season_advance() {
    global.player_level += 1;
    global.current_season += 1;
    
    if (global.current_season <= array_length(global.season_exp_caps)) {
        global.exp_needed = global.season_exp_caps[global.current_season - 1];
        var _season_names = ["Spring", "Summer", "Autumn", "Winter"];
        var _season_name = _season_names[global.current_season - 1];
        show_debug_message("SEASON ADVANCED: " + _season_name + " | Next Cap: " + string(global.exp_needed));
    } else {
        show_debug_message("ALL SEASONS COMPLETED!");
        global.exp_needed = 999999;
    }
}