function scr_add_exp(amount) {
    // Add the incoming EXP reward to the player's total
    global.player_exp += amount;
    
    // Check if the player has enough EXP to level up
    while (global.player_exp >= global.exp_needed) {
        // Subtract the cost of the level up so extra EXP carries over
        global.player_exp -= global.exp_needed;
        
        // Increase level
        global.player_level += 1;
        
        // Scale up the EXP needed for subsequent levels if desired
        // For example, making each level require 50 more EXP:
        global.exp_needed += 100;
        
        // Trigger the season shift logic
        scr_trigger_season_change(global.player_level);
    }
}

function scr_trigger_season_change(current_level) {
    // This function handles what happens visually when the level updates
    switch(current_level) {
        case 2:
            // Example: Go to the Summer room variant
            // room_goto(rm_forest_summer);
            show_debug_message("Welcome to Season 2: Summer!");
            break;
            
        case 3:
            // Example: Go to the Autumn room variant
            // room_goto(rm_forest_autumn);
            show_debug_message("Welcome to Season 3: Autumn!");
            break;
            
        case 4:
            // Example: Go to the Winter room variant
            // room_goto(rm_forest_winter);
            show_debug_message("Welcome to Season 4: Winter!");
            break;
            
        default:
            show_debug_message("Level updated, but no season assigned.");
            break;
    }
}