function add_player_exp(_amount) {
    if (!variable_global_exists("player_exp")) global.player_exp = 0;
    if (!variable_global_exists("exp_needed")) global.exp_needed = 200;
    if (!variable_global_exists("current_season")) global.current_season = 1;
    if (!variable_global_exists("season_exp_caps")) global.season_exp_caps = [200, 250, 300, 350];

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
    if (!variable_global_exists("season_exp_caps")) global.season_exp_caps = [200, 250, 300, 350];

    global.player_level += 1;
    global.current_season += 1;
    
    var _season_names = ["Spring", "Summer", "Autumn", "Winter"];
    if (global.current_season <= array_length(global.season_exp_caps)) {
        global.exp_needed = global.season_exp_caps[global.current_season - 1];
        var _season_name = _season_names[global.current_season - 1];
        show_debug_message("SEASON ADVANCED: " + _season_name + " | Next Cap: " + string(global.exp_needed));
        
        // Update all map elements, ground background, water, and flora
        scr_update_season_environment();
    } else {
        show_debug_message("ALL SEASONS COMPLETED!");
        global.exp_needed = 999999;
        global.last_discovered_plant = "MASTER BOTANIST: All 4 Seasons Explored!";
        global.toast_timer = 360;
        
        if (instance_exists(obj_hud)) {
            obj_hud.season_banner_timer = 360;
            obj_hud.season_banner_text = "✦ MASTER BOTANIST: ALL 4 SEASONS EXPLORED! ✦";
        }
    }
}

function scr_update_season_environment() {
    var _season = variable_global_exists("current_season") ? global.current_season : 1;
    var _season_names = ["Spring", "Summer", "Autumn", "Winter"];
    if (_season > 4) _season = 4;
    
    var _s_name = _season_names[_season - 1];
    
    // -------------------------------------------------------------
    // 1. DYNAMIC TERRAIN GROUND BLEND (Backgrounds_1 in start_LV1)
    // -------------------------------------------------------------
    if (layer_exists("Backgrounds_1")) {
        var _lay_id = layer_get_id("Backgrounds_1");
        var _back_id = layer_background_get_id(_lay_id);
        if (_back_id != -1) {
            var _ground_color = c_white;
            switch (_season) {
                case 1: // Spring: Fresh vivid green meadow
                    _ground_color = c_white;
                    break;
                case 2: // Summer: Sun-kissed golden-green meadow
                    _ground_color = make_color_rgb(250, 255, 195);
                    break;
                case 3: // Autumn: Rich amber & golden-brown fallen leaves earth
                    _ground_color = make_color_rgb(215, 140, 55);
                    break;
                case 4: // Winter: Crisp snowy white frost terrain
                    _ground_color = make_color_rgb(210, 230, 255);
                    break;
            }
            layer_background_blend(_back_id, _ground_color);
        }
    }
    
    // -------------------------------------------------------------
    // 2. DYNAMIC WATER & FROZEN LAKE (Obj_Water)
    // -------------------------------------------------------------
    var _water_blend = c_white;
    switch (_season) {
        case 1: // Spring: Clear natural lake
            _water_blend = c_white;
            break;
        case 2: // Summer: Sparkling aquamarine waters
            _water_blend = make_color_rgb(180, 240, 255);
            break;
        case 3: // Autumn: Cool reflective autumn river
            _water_blend = make_color_rgb(155, 190, 205);
            break;
        case 4: // Winter: FROZEN ICE LAKE with crystalline frost sheen
            _water_blend = make_color_rgb(230, 248, 255);
            break;
    }
    with (Obj_Water) {
        image_blend = _water_blend;
    }
    
    // -------------------------------------------------------------
    // 3. SEASON ARRIVAL NOTIFICATION & HUD BANNER
    // -------------------------------------------------------------
    global.last_discovered_plant = "Season Shift: " + _s_name + " has arrived!";
    global.toast_timer = 240;
    
    if (instance_exists(obj_hud)) {
        obj_hud.season_banner_timer = 240;
        obj_hud.season_banner_text = "✦ Welcome to Season " + string(_season) + ": " + _s_name + " ✦";
    }
    
    // -------------------------------------------------------------
    // 4. OVERWORLD FLORA SPECIES EVOLUTION
    // -------------------------------------------------------------
    scr_spawn_season_flora();
}

function scr_spawn_season_flora() {
    var _season = variable_global_exists("current_season") ? global.current_season : 1;
    var _season_names = ["Spring", "Summer", "Autumn", "Winter"];
    if (_season > 4) return;
    
    var _s_name = _season_names[_season - 1];
    var _flora_list = [];
    var _stem_blend = c_white;
    
    switch (_season) {
        case 1: // Spring Flora
            _stem_blend = c_white;
            _flora_list = [
                { id: "spring_01", name: "Common Daisy", fact: "Composite flower structure. Petals open at dawn and close at dusk.", exp: 50 },
                { id: "spring_02", name: "Primrose", fact: "Earliest spring flower. Displays heterostyly (pin & thrum forms) for pollination.", exp: 50 },
                { id: "spring_03", name: "Wood Anemone", fact: "'Windflowers'. Ancient ephemerals blooming before tree canopies close.", exp: 50 },
                { id: "spring_04", name: "Ginkgo Biloba", fact: "Living fossil gymnosperm unfurling fan leaves in early spring.", exp: 50 }
            ];
            break;

        case 2: // Summer Flora
            _stem_blend = make_color_rgb(255, 255, 215);
            _flora_list = [
                { id: "summer_01", name: "Ghost Plant", fact: "Non-photosynthetic flowering plant drawing nutrients from fungal networks.", exp: 60 },
                { id: "summer_02", name: "Lavender", fact: "Fragrant Mediterranean aromatic shrub rich in essential oils.", exp: 60 },
                { id: "summer_03", name: "Marigold", fact: "Vibrant summer blooms producing natural pyrethrum insect deterrent.", exp: 60 },
                { id: "summer_04", name: "Sunflower", fact: "Displays heliotropism in youth, tracking the arc of the summer sun.", exp: 70 }
            ];
            break;
            
        case 3: // Autumn Flora
            _stem_blend = make_color_rgb(225, 160, 85);
            _flora_list = [
                { id: "autumn_01", name: "Fly Agaric", fact: "Iconic red-capped fungus forming mycorrhizal networks with birch roots.", exp: 75 },
                { id: "autumn_02", name: "Ghost Orchid", fact: "Rare leafless epiphyte photosynthesizing solely through green roots.", exp: 75 },
                { id: "autumn_03", name: "Witch Hazel", fact: "Blooms late autumn with golden spider-like petals as leaves fall.", exp: 75 },
                { id: "autumn_04", name: "Goldenrod", fact: "Vital late autumn nectar lifeline for migrating Monarch butterflies.", exp: 75 }
            ];
            break;
            
        case 4: // Winter Flora
            _stem_blend = make_color_rgb(195, 225, 255);
            _flora_list = [
                { id: "winter_01", name: "Holly Bush", fact: "Evergreen shrub bearing scarlet berries providing crucial winter forage.", exp: 90 },
                { id: "winter_02", name: "St. John's Wort", fact: "Frost-hardy herb whose translucent leaf dots contain hypericin oil.", exp: 90 },
                { id: "winter_03", name: "Chaga Fungus", fact: "Parasitic charcoal conk growing on frozen winter birch trees.", exp: 90 },
                { id: "winter_04", name: "Snowdrops", fact: "Contains natural antifreeze proteins allowing blooms to pierce snow.", exp: 90 }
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
            image_blend    = _stem_blend;
            is_sampled     = false;
            
            // Check if player has already logged this plant in herbarium
            is_discovered  = (ds_list_find_index(global.herbarium_discovered, plant_id) != -1);
            is_collected   = is_discovered;
            _idx += 1;
        }
    }
}