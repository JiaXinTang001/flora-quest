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
        
        // Spawn/evolve the overworld flora to the newly arrived season
        scr_spawn_season_flora();
    } else {
        show_debug_message("ALL SEASONS COMPLETED!");
        global.exp_needed = 999999;
        global.last_discovered_plant = "MASTER BOTANIST: All 4 Seasons Explored!";
        global.toast_timer = 360;
    }
}

function scr_spawn_season_flora() {
    var _season = global.current_season;
    var _season_names = ["Spring", "Summer", "Autumn", "Winter"];
    if (_season > 4) return;
    
    var _s_name = _season_names[_season - 1];
    global.last_discovered_plant = "Season Shift: " + _s_name + " has arrived!";
    global.toast_timer = 280;
    
    // In start_LV1 overworld, adapt plant nodes to the newly arrived seasonal species
    var _flora_list = [];
    
    switch (_season) {
        case 2: // Summer Flora
            _flora_list = [
                { id: "summer_01", name: "Ghost Plant", fact: "Non-photosynthetic flowering plant drawing nutrients from fungal networks.", exp: 35 },
                { id: "summer_02", name: "Lavender", fact: "Fragrant Mediterranean aromatic shrub rich in essential oils.", exp: 45 },
                { id: "summer_03", name: "Marigold", fact: "Vibrant summer blooms producing natural pyrethrum insect deterrent.", exp: 50 },
                { id: "summer_04", name: "Sunflower", fact: "Displays heliotropism in youth, tracking the arc of the summer sun.", exp: 70 }
            ];
            break;
            
        case 3: // Autumn Flora
            _flora_list = [
                { id: "autumn_01", name: "Fly Agaric", fact: "Iconic red-capped fungus forming mycorrhizal networks with birch roots.", exp: 60 },
                { id: "autumn_02", name: "Ghost Orchid", fact: "Rare leafless epiphyte photosynthesizing solely through green roots.", exp: 75 },
                { id: "autumn_03", name: "Witch Hazel", fact: "Blooms late autumn with golden spider-like petals as leaves fall.", exp: 80 },
                { id: "autumn_04", name: "Goldenrod", fact: "Vital late autumn nectar lifeline for migrating Monarch butterflies.", exp: 85 }
            ];
            break;
            
        case 4: // Winter Flora
            _flora_list = [
                { id: "winter_01", name: "Holly Bush", fact: "Evergreen shrub bearing scarlet berries providing crucial winter forage.", exp: 80 },
                { id: "winter_02", name: "St. John's Wort", fact: "Frost-hardy herb whose translucent leaf dots contain hypericin oil.", exp: 90 },
                { id: "winter_03", name: "Chaga Fungus", fact: "Parasitic charcoal conk growing on frozen winter birch trees.", exp: 110 },
                { id: "winter_04", name: "Snowdrops", fact: "Contains natural antifreeze proteins allowing blooms to pierce snow.", exp: 120 }
            ];
            break;
    }
    
    if (array_length(_flora_list) > 0) {
        var _idx = 0;
        with (obj_plant_parent) {
            var _data = _flora_list[_idx % array_length(_flora_list)];
            plant_id       = _data.id;
            plant_name     = _data.name;
            plant_season   = _s_name;
            botanical_fact = _data.fact;
            exp_reward     = _data.exp;
            
            // Check if player has already logged this new plant
            is_discovered  = (ds_list_find_index(global.herbarium_discovered, plant_id) != -1);
            is_collected   = is_discovered;
            _idx += 1;
        }
    }
}