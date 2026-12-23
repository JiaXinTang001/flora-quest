// Initialize Botanical Exam & Evaluation globals
if (!variable_global_exists("season_exam_ready")) global.season_exam_ready = false;
if (!variable_global_exists("exam_active"))       global.exam_active = false;
if (!variable_global_exists("exam_plant_name"))   global.exam_plant_name = "";
if (!variable_global_exists("exam_category"))     global.exam_category = "";
if (!variable_global_exists("exam_question_text"))global.exam_question_text = "";
if (!variable_global_exists("exam_options"))      global.exam_options = ["Option A", "Option B", "Option C"];
if (!variable_global_exists("exam_correct_idx"))  global.exam_correct_idx = 0;
if (!variable_global_exists("exam_selected_idx")) global.exam_selected_idx = 0;
if (!variable_global_exists("exam_state"))        global.exam_state = "question";
if (!variable_global_exists("exam_reply_text"))   global.exam_reply_text = "";

// Auto Journal Modal Globals (Opens automatically when surveying plants)
if (!variable_global_exists("journal_auto_active")) global.journal_auto_active = false;
if (!variable_global_exists("journal_auto_id"))     global.journal_auto_id = "";
if (!variable_global_exists("journal_auto_is_new")) global.journal_auto_is_new = true;
if (!variable_global_exists("journal_auto_timer"))  global.journal_auto_timer = 0;

function scr_get_plant_catalog_entry(_plant_id) {
    switch (_plant_id) {
        // SPRING FLORA (Level 1)
        case "spring_01":
            return {
                id: "spring_01",
                name: "Common Daisy",
                latin: "Bellis perennis",
                season_name: "Spring",
                season_num: 1,
                general_use: "Edible fresh in salads and brewed into delicate floral teas.",
                hidden_use: "Ancient Roman field poultice ('Bruisewort') rich in anti-inflammatory saponins for healing cuts.",
                fact: "Composite flower structure. Ray florets open at dawn and close at dusk.",
                exp: 50
            };
        case "spring_02":
            return {
                id: "spring_02",
                name: "Primrose",
                latin: "Primula vulgaris",
                season_name: "Spring",
                season_num: 1,
                general_use: "Blossoms garnish spring dishes and are fermented into herbal wine.",
                hidden_use: "Rhizomes contain cyclamen-type saponins historically used as an expectorant for lung ailments.",
                fact: "Earliest spring flower. Displays heterostyly (pin & thrum forms) to ensure cross-pollination.",
                exp: 50
            };
        case "spring_03":
            return {
                id: "spring_03",
                name: "Wood Anemone",
                latin: "Anemone nemorosa",
                season_name: "Spring",
                season_num: 1,
                general_use: "Iconic bio-indicator of ancient undisturbed forests; early nectar source for wild bees.",
                hidden_use: "Contains protoanemonin; dried preparations were applied externally as counter-irritant for gout.",
                fact: "'Windflower' ephemeral that blooms before the forest tree canopy closes.",
                exp: 50
            };
        case "spring_04":
            return {
                id: "spring_04",
                name: "Ginkgo Biloba",
                latin: "Ginkgo biloba",
                season_name: "Spring",
                season_num: 1,
                general_use: "Cultivated ornamental shade tree renowned for deep urban pollution tolerance.",
                hidden_use: "Extracts contain ginkgolides and bilobalide that enhance cerebral microcirculation and memory.",
                fact: "Living fossil gymnosperm unfurling fan leaves unchanged for 200 million years.",
                exp: 50
            };
            
        // SUMMER FLORA (Level 2)
        case "summer_01":
            return {
                id: "summer_01",
                name: "Ghost Plant",
                latin: "Monotropa uniflora",
                season_name: "Summer",
                season_num: 2,
                general_use: "Striking rare woodland myco-heterotroph that thrives in deep shade without chlorophyll.",
                hidden_use: "Historically brewed as 'Fit Root' nervine tincture to calm severe acute spasms and nerve pain.",
                fact: "Parasitic flowering plant drawing all energy directly from fungal networks connected to tree roots.",
                exp: 60
            };
        case "summer_02":
            return {
                id: "summer_02",
                name: "Lavender",
                latin: "Lavandula angustifolia",
                season_name: "Summer",
                season_num: 2,
                general_use: "Aromatic flavoring for teas, honeys, and soothing sleep aromatherapy.",
                hidden_use: "Contains linalool and linalyl acetate which directly modulate GABA-A receptors; natural antiseptic.",
                fact: "Fragrant Mediterranean evergreen shrub rich in essential oils and pollinator attraction.",
                exp: 60
            };
        case "summer_03":
            return {
                id: "summer_03",
                name: "Marigold",
                latin: "Tagetes patula",
                season_name: "Summer",
                season_num: 2,
                general_use: "Companion plant in organic agriculture; petals fed to poultry to enhance natural yolk color.",
                hidden_use: "Roots exude alpha-terthienyl, an organic nematicide that kills subterranean root-knot nematodes.",
                fact: "Vibrant composite blooms producing natural pyrethrum insect deterrents.",
                exp: 60
            };
        case "summer_04":
            return {
                id: "summer_04",
                name: "Sunflower",
                latin: "Helianthus annuus",
                season_name: "Summer",
                season_num: 2,
                general_use: "Edible nutrient-dense seeds and culinary vegetable oil production.",
                hidden_use: "Champion phytoremediator used after environmental disasters to extract lead, arsenic, and uranium.",
                fact: "Displays heliotropism in youth, actively tracking the arc of the summer sun across the sky.",
                exp: 70
            };

        // AUTUMN FLORA (Level 3)
        case "autumn_01":
            return {
                id: "autumn_01",
                name: "Fly Agaric",
                latin: "Amanita muscaria",
                season_name: "Autumn",
                season_num: 3,
                general_use: "Iconic forest toadstool forming beneficial mycorrhizal networks with birch and pine.",
                hidden_use: "Contains muscimol; historically steeped in saucers of milk as an organic household fly insecticide.",
                fact: "Iconic crimson-capped fungus with white veil remnants, steeped in Siberian shamanic folklore.",
                exp: 75
            };
        case "autumn_02":
            return {
                id: "autumn_02",
                name: "Ghost Orchid",
                latin: "Dendrophylax lindenii",
                season_name: "Autumn",
                season_num: 3,
                general_use: "Rare protected swamp epiphyte pollinated exclusively by the giant sphinx moth.",
                hidden_use: "Completely leafless; photosynthetic velamen roots absorb humidity and canopy atmospheric nutrients.",
                fact: "Ghostly white blossom suspended in mid-air, resembling a floating white frog.",
                exp: 75
            };
        case "autumn_03":
            return {
                id: "autumn_03",
                name: "Witch Hazel",
                latin: "Hamamelis virginiana",
                season_name: "Autumn",
                season_num: 3,
                general_use: "Fragrant winter-blooming garden shrub bearing spider-like golden ribbons.",
                hidden_use: "Bark distilled into a medicinal astringent rich in hamamelitannins that rapidly constrict blood vessels.",
                fact: "Blooms in late autumn as leaves drop, ejecting ripe seed capsules up to 30 feet away.",
                exp: 75
            };
        case "autumn_04":
            return {
                id: "autumn_04",
                name: "Goldenrod",
                latin: "Solidago",
                season_name: "Autumn",
                season_num: 3,
                general_use: "Vital high-protein nectar and pollen lifeline for migrating Monarch butterflies.",
                hidden_use: "Historically brewed as a diuretic tea to dissolve kidney stones and relieve urinary tract inflammation.",
                fact: "Often mistakenly blamed for seasonal allergies; its heavy pollen is carried solely by insects.",
                exp: 75
            };

        // WINTER FLORA (Level 4)
        case "winter_01":
            return {
                id: "winter_01",
                name: "Holly Bush",
                latin: "Ilex aquifolium",
                season_name: "Winter",
                season_num: 4,
                general_use: "Traditional winter evergreen greenery; scarlet berries provide essential winter bird forage.",
                hidden_use: "Inner bark boiled into sticky 'birdlime' adhesive; leaves contain caffeine-like xanthine fever tonics.",
                fact: "Dioecious evergreen with prickly lower leaves that smooth out higher up the canopy.",
                exp: 90
            };
        case "winter_02":
            return {
                id: "winter_02",
                name: "St. John's Wort",
                latin: "Hypericum perforatum",
                season_name: "Winter",
                season_num: 4,
                general_use: "Herbal tea plant; flowers infused in olive oil to create a vibrant ruby-red topical wound salve.",
                hidden_use: "Leaf dots contain hypericin and hyperforin, potent natural reuptake inhibitors for depression.",
                fact: "Translucent dots on petals are glandular storage vesicles containing concentrated essential resin.",
                exp: 90
            };
        case "winter_03":
            return {
                id: "winter_03",
                name: "Chaga Fungus",
                latin: "Inonotus obliquus",
                season_name: "Winter",
                season_num: 4,
                general_use: "Charcoal-like birch parasitic conk brewed into an earthy vanilla-scented herbal tonic.",
                hidden_use: "Contains massive concentrations of betulinic acid and antioxidant SOD from birch tree sap.",
                fact: "Sterile mycelial conk surviving arctic temperatures by drawing and concentrating birch host sap.",
                exp: 90
            };
        case "winter_04":
            return {
                id: "winter_04",
                name: "Snowdrops",
                latin: "Galanthus nivalis",
                season_name: "Winter",
                season_num: 4,
                general_use: "First late-winter bloom, piercing through frozen ground to signal the coming thaw.",
                hidden_use: "Source of the pharmaceutical alkaloid galantamine, prescribed globally to treat Alzheimer's disease.",
                fact: "Produces specialized antifreeze proteins in sap, preventing ice crystals from rupturing cell walls.",
                exp: 90
            };
    }
    return noone;
}

function scr_open_journal_auto(_plant_id, _is_new) {
    global.journal_auto_active = true;
    global.journal_auto_id = _plant_id;
    global.journal_auto_is_new = _is_new;
    global.journal_auto_timer = 0;
    // NEW: sounds - quill scratching + the narrator reads the new entry aloud
    if (_is_new) {
        scr_sfx("snd_quill", 0.35);
        scr_voice_plant(_plant_id);
    } else {
        scr_sfx("snd_journal_open", 0.7);
    }
    
    // Sync the master journal tab and selection to this plant
    var _entry = scr_get_plant_catalog_entry(_plant_id);
    if (_entry != noone && instance_exists(obj_hud)) {
        obj_hud.journal_page = clamp(_entry.season_num - 1, 0, 3);
        var _idx = 0;
        switch (_plant_id) {
            case "spring_01": case "summer_01": case "autumn_01": case "winter_01": _idx = 0; break;
            case "spring_02": case "summer_02": case "autumn_02": case "winter_02": _idx = 1; break;
            case "spring_03": case "summer_03": case "autumn_03": case "winter_03": _idx = 2; break;
            case "spring_04": case "summer_04": case "autumn_04": case "winter_04": _idx = 3; break;
        }
        obj_hud.journal_selected_idx = _idx;
    }
}

function scr_draw_plant_icon(_plant_id, _cx, _cy, _scale) {
    switch (_plant_id) {
        case "spring_01": // Common Daisy
            draw_set_color(c_white);
            draw_circle(_cx - 6 * _scale, _cy, 4.5 * _scale, false);
            draw_circle(_cx + 6 * _scale, _cy, 4.5 * _scale, false);
            draw_circle(_cx, _cy - 6 * _scale, 4.5 * _scale, false);
            draw_circle(_cx, _cy + 6 * _scale, 4.5 * _scale, false);
            draw_circle(_cx - 4 * _scale, _cy - 4 * _scale, 4 * _scale, false);
            draw_circle(_cx + 4 * _scale, _cy - 4 * _scale, 4 * _scale, false);
            draw_circle(_cx - 4 * _scale, _cy + 4 * _scale, 4 * _scale, false);
            draw_circle(_cx + 4 * _scale, _cy + 4 * _scale, 4 * _scale, false);
            draw_set_color(make_color_rgb(255, 215, 0));
            draw_circle(_cx, _cy, 5 * _scale, false);
            break;
            
        case "spring_02": // Primrose
            draw_set_color(make_color_rgb(255, 248, 150));
            draw_circle(_cx, _cy, 10 * _scale, false);
            draw_set_color(make_color_rgb(255, 180, 20));
            draw_circle(_cx, _cy, 4.5 * _scale, false);
            break;
            
        case "spring_03": // Wood Anemone
            draw_set_color(make_color_rgb(250, 240, 248));
            draw_circle(_cx, _cy, 9.5 * _scale, false);
            draw_set_color(make_color_rgb(175, 215, 135));
            draw_circle(_cx, _cy, 4 * _scale, false);
            break;
            
        case "spring_04": // Ginkgo Biloba
            draw_set_color(make_color_rgb(120, 200, 70));
            draw_circle(_cx - 6 * _scale, _cy - 3 * _scale, 6.5 * _scale, false);
            draw_circle(_cx + 6 * _scale, _cy - 3 * _scale, 6.5 * _scale, false);
            draw_set_color(make_color_rgb(90, 165, 50));
            draw_line_width(_cx, _cy + 10 * _scale, _cx, _cy - 2 * _scale, 2.5 * _scale);
            break;

        case "summer_01": // Ghost Plant
            draw_set_color(make_color_rgb(238, 246, 255));
            draw_line_width(_cx - 4 * _scale, _cy + 10 * _scale, _cx - 4 * _scale, _cy - 5 * _scale, 3 * _scale);
            draw_line_width(_cx + 4 * _scale, _cy + 10 * _scale, _cx + 4 * _scale, _cy - 2 * _scale, 3 * _scale);
            draw_circle(_cx - 5 * _scale, _cy + 2 * _scale, 7 * _scale, false);
            draw_circle(_cx + 5 * _scale, _cy + 4 * _scale, 6.5 * _scale, false);
            break;
            
        case "summer_02": // Lavender
            draw_set_color(make_color_rgb(75, 120, 85));
            draw_line_width(_cx, _cy + 12 * _scale, _cx, _cy - 12 * _scale, 3 * _scale);
            draw_set_color(make_color_rgb(160, 100, 225));
            draw_circle(_cx - 5 * _scale, _cy - 10 * _scale, 3.5 * _scale, false);
            draw_circle(_cx, _cy - 15 * _scale, 4 * _scale, false);
            draw_circle(_cx + 5 * _scale, _cy - 9 * _scale, 3.5 * _scale, false);
            draw_circle(_cx, _cy - 5 * _scale, 3.5 * _scale, false);
            break;
            
        case "summer_03": // Marigold
            draw_set_color(make_color_rgb(255, 110, 10));
            draw_circle(_cx, _cy, 11 * _scale, false);
            draw_set_color(make_color_rgb(255, 195, 20));
            draw_circle(_cx, _cy, 6 * _scale, false);
            break;
            
        case "summer_04": // Sunflower
            draw_set_color(make_color_rgb(255, 205, 20));
            for (var f = 0; f < 10; f++) {
                var _fang = f * 36;
                draw_line_width(_cx, _cy, _cx + lengthdir_x(13 * _scale, _fang), _cy + lengthdir_y(13 * _scale, _fang), 3.5 * _scale);
            }
            draw_set_color(make_color_rgb(85, 45, 20));
            draw_circle(_cx, _cy, 6.5 * _scale, false);
            break;

        case "autumn_01": // Fly Agaric
            var _cap_r = 13 * _scale;
            draw_set_color(make_color_rgb(245, 245, 235));
            draw_rectangle(_cx - 4 * _scale, _cy, _cx + 4 * _scale, _cy + 12 * _scale, false);
            draw_set_color(make_color_rgb(225, 30, 30));
            draw_circle(_cx, _cy - 2 * _scale, _cap_r, false);
            draw_rectangle(_cx - _cap_r, _cy - 2 * _scale, _cx + _cap_r, _cy + 3 * _scale, false);
            draw_set_color(c_white);
            draw_circle(_cx, _cy - 8 * _scale, 2.5 * _scale, false);
            draw_circle(_cx - 6 * _scale, _cy - 4 * _scale, 2 * _scale, false);
            draw_circle(_cx + 6 * _scale, _cy - 4 * _scale, 2 * _scale, false);
            break;
            
        case "autumn_02": // Ghost Orchid
            draw_set_color(make_color_rgb(130, 160, 130));
            draw_line_width(_cx - 8 * _scale, _cy + 10 * _scale, _cx - 10 * _scale, _cy - 6 * _scale, 2 * _scale);
            draw_line_width(_cx + 5 * _scale, _cy + 10 * _scale, _cx + 9 * _scale, _cy - 4 * _scale, 2 * _scale);
            draw_set_color(make_color_rgb(235, 255, 245));
            draw_circle(_cx, _cy, 6 * _scale, false);
            draw_line_width(_cx, _cy, _cx - 9 * _scale, _cy + 13 * _scale, 2.5 * _scale);
            draw_line_width(_cx, _cy, _cx + 9 * _scale, _cy + 13 * _scale, 2.5 * _scale);
            break;
            
        case "autumn_03": // Witch Hazel
            draw_set_color(make_color_rgb(255, 175, 20));
            for (var a = 0; a < 8; a++) {
                var _ang = a * 45;
                draw_line_width(_cx, _cy, _cx + lengthdir_x(13 * _scale, _ang), _cy + lengthdir_y(13 * _scale, _ang), 2.5 * _scale);
            }
            draw_set_color(make_color_rgb(180, 40, 25));
            draw_circle(_cx, _cy, 4 * _scale, false);
            break;
            
        case "autumn_04": // Goldenrod
            draw_set_color(make_color_rgb(140, 130, 60));
            draw_line_width(_cx, _cy + 12 * _scale, _cx, _cy - 8 * _scale, 2.5 * _scale);
            draw_set_color(make_color_rgb(255, 215, 20));
            draw_circle(_cx - 4 * _scale, _cy - 12 * _scale, 4.5 * _scale, false);
            draw_circle(_cx + 4 * _scale, _cy - 14 * _scale, 4.5 * _scale, false);
            draw_circle(_cx - 6 * _scale, _cy - 6 * _scale, 4 * _scale, false);
            draw_circle(_cx + 6 * _scale, _cy - 7 * _scale, 4 * _scale, false);
            break;

        case "winter_01": // Holly Bush
            draw_set_color(make_color_rgb(30, 75, 45));
            draw_circle(_cx - 8 * _scale, _cy + 2 * _scale, 7 * _scale, false);
            draw_circle(_cx + 8 * _scale, _cy + 2 * _scale, 7 * _scale, false);
            draw_circle(_cx, _cy - 7 * _scale, 7 * _scale, false);
            draw_set_color(make_color_rgb(225, 25, 30));
            draw_circle(_cx - 4 * _scale, _cy - 2 * _scale, 4 * _scale, false);
            draw_circle(_cx + 4 * _scale, _cy - 2 * _scale, 4 * _scale, false);
            draw_circle(_cx, _cy + 4 * _scale, 4 * _scale, false);
            break;
            
        case "winter_02": // St. John's Wort
            draw_set_color(make_color_rgb(255, 215, 35));
            for (var s = 0; s < 5; s++) {
                var _sang = s * 72;
                draw_line_width(_cx, _cy, _cx + lengthdir_x(11 * _scale, _sang), _cy + lengthdir_y(11 * _scale, _sang), 3.5 * _scale);
            }
            draw_set_color(make_color_rgb(255, 245, 120));
            draw_circle(_cx, _cy, 4.5 * _scale, false);
            break;
            
        case "winter_03": // Chaga Fungus
            draw_set_color(make_color_rgb(220, 220, 215));
            draw_rectangle(_cx - 14 * _scale, _cy - 12 * _scale, _cx - 4 * _scale, _cy + 12 * _scale, false);
            draw_set_color(make_color_rgb(45, 40, 35));
            draw_ellipse(_cx - 5 * _scale, _cy - 9 * _scale, _cx + 12 * _scale, _cy + 8 * _scale, false);
            draw_set_color(make_color_rgb(215, 135, 30));
            draw_line_width(_cx, _cy - 4 * _scale, _cx + 8 * _scale, _cy - 2 * _scale, 2.5 * _scale);
            break;
            
        case "winter_04": // Snowdrops
            draw_set_color(make_color_rgb(85, 180, 95));
            draw_line_width(_cx, _cy + 10 * _scale, _cx - 3 * _scale, _cy - 5 * _scale, 2.5 * _scale);
            draw_line_width(_cx - 3 * _scale, _cy - 5 * _scale, _cx, _cy, 2.5 * _scale);
            draw_set_color(c_white);
            draw_circle(_cx - 4 * _scale, _cy + 4 * _scale, 4.5 * _scale, false);
            draw_circle(_cx + 4 * _scale, _cy + 4 * _scale, 4.5 * _scale, false);
            draw_circle(_cx, _cy + 7 * _scale, 5 * _scale, false);
            draw_set_color(make_color_rgb(85, 190, 100));
            draw_circle(_cx, _cy + 9 * _scale, 2.5 * _scale, false);
            break;
    }
}


function add_player_exp(_amount) {
    if (!variable_global_exists("player_exp")) global.player_exp = 0;
    if (!variable_global_exists("exp_needed")) global.exp_needed = 200;
    if (!variable_global_exists("current_season")) global.current_season = 1;
    if (!variable_global_exists("season_exp_caps")) global.season_exp_caps = [200, 250, 300, 350];
    if (!variable_global_exists("season_exam_ready")) global.season_exam_ready = false;

    global.player_exp += _amount;
    show_debug_message("EXP +" + string(_amount) + " | Total: " + string(global.player_exp) + "/" + string(global.exp_needed));
    
    // Check if player reached the seasonal survey target
    if (global.player_exp >= global.exp_needed && !global.season_exam_ready && global.current_season <= 4
        && !(variable_global_exists("game_complete") && global.game_complete)) {
        global.season_exam_ready = true;
        scr_sfx("snd_survey_ready", 0.8);
        
        // Ensure Professor Gale Luminous is stationed safely in the open garden clearing south of the house
        if (!instance_exists(obj_person) && room == start_LV1) {
            instance_create_layer(2280, 2780, "Instances_1", obj_person);
        }
        
        var _s_names = ["Spring", "Summer", "Autumn", "Winter"];
        var _cur_s = _s_names[clamp(global.current_season - 1, 0, 3)];
        
        global.last_discovered_plant = "" + _cur_s + " Survey Complete! Speak with Professor Gale Luminous [E] in the Garden!";
        global.toast_timer = 300;
        
        if (instance_exists(obj_hud)) {
            obj_hud.season_banner_timer = 280;
            obj_hud.season_banner_text = "* Season Evaluation Ready: Speak with Professor Gale Luminous *";
        }
    }
}

function trigger_season_advance() {
    if (!variable_global_exists("current_season")) global.current_season = 1;
    if (!variable_global_exists("player_level")) global.player_level = 1;
    if (!variable_global_exists("season_exp_caps")) global.season_exp_caps = [200, 250, 300, 350];

    global.season_exam_ready = false;
    global.exam_active = false;
    global.player_level += 1;

    // NEW: passing the WINTER exam finishes the game. The season stays at Winter
    // (it used to become "season 5", which left the field empty of plants).
    if (global.current_season >= 4) {
        global.current_season = 4;
        global.game_complete = true;
        global.exp_needed = 999999;
        global.last_discovered_plant = "MASTER BOTANIST! You have explored all four seasons!";
        global.toast_timer = 240;
        if (instance_exists(obj_hud)) {
            obj_hud.season_banner_timer = 240;
            obj_hud.season_banner_text = "* MASTER BOTANIST: ALL 4 SEASONS EXPLORED! *";
        }
        scr_sfx("snd_master", 0.9);
        global.ending_timer = 170;   // obj_hud Step plays the ending video after the fanfare
        scr_save_game();
        return;
    }

    global.current_season += 1;
    global.player_exp = 0; // Fresh field survey for the new season
    global.exp_needed = global.season_exp_caps[global.current_season - 1];
    var _season_names = ["Spring", "Summer", "Autumn", "Winter"];
    show_debug_message("SEASON ADVANCED: " + _season_names[global.current_season - 1] + " | Next Cap: " + string(global.exp_needed));

    // Update all map elements, ground background, water, and flora
    scr_update_season_environment(true);
    scr_sfx("snd_season_up", 0.9);
    scr_save_game(); // autosave after passing an exam
}

function scr_start_season_exam(_season) {
    global.exam_active = true;
    global.exam_input_delay = 10; // FIX: short delay before answers are accepted
    global.exam_selected_idx = 0;
    global.exam_state = "question";   // "question" -> "praise" (right) or "explain" (wrong)
    global.exam_reply_text = "";
    
    var _q_bank = [];
    
    switch (_season) {
        case 1: // Spring Examination Questions
            _q_bank = [
                {
                    plant: "Common Daisy (Bellis perennis)",
                    cat: "Hidden Medicinal Usage",
                    q: "According to ancient Roman field accounts, what was the hidden healing usage of the Common Daisy?",
                    opts: [
                        "Healing wound poultice ('Bruisewort') due to anti-inflammatory saponins.",
                        "Burned to produce a dense insecticidal smudge against midges.",
                        "Crushed into an astringent leather-tanning resin."
                    ],
                    correct: 0,
                    why: "The right answer is a healing poultice for wounds. Daisies contain saponins, which calm inflammation. Crushed leaves were laid on cuts and bruises, and that is how the daisy earned the name Bruisewort."
                },
                {
                    plant: "Ginkgo Biloba",
                    cat: "Hidden Biochemical Property",
                    q: "What prized neuro-protective property makes Ginkgo Biloba leaves famous in modern herbal medicine?",
                    opts: [
                        "Contains ginkgolides that enhance cerebral microcirculation and memory.",
                        "Rapidly triggers deep slumber through sedative endorphin release.",
                        "Paralyzes peripheral nerves to numb dental toothaches."
                    ],
                    correct: 0,
                    why: "The right answer is ginkgolides, which support circulation and memory. They help blood flow through the tiniest vessels of the brain. That is why herbalists connect ginkgo leaves with a clear memory."
                },
                {
                    plant: "Primrose (Primula vulgaris)",
                    cat: "General Culinary Usage",
                    q: "What is the primary traditional general usage of Primrose blossoms in countryside cooking?",
                    opts: [
                        "Blossoms garnish spring dishes and are fermented into herbal wine.",
                        "Ground into a bitter pepper substitute for smoked meats.",
                        "Distilled into a vinegar preservative for leather boots."
                    ],
                    correct: 0,
                    why: "The right answer is garnish and herbal wine. Primrose blossoms are edible and gently sweet. Country cooks scattered them over spring dishes and fermented them into wine."
                }
            ];
            break;
            
        case 2: // Summer Examination Questions
            _q_bank = [
                {
                    plant: "Sunflower (Helianthus annuus)",
                    cat: "Hidden Ecological Superpower",
                    q: "What remarkable environmental cleanup ability makes Sunflowers invaluable after disasters?",
                    opts: [
                        "Phytoremediation: hyper-accumulating and extracting toxic heavy metals like lead and arsenic.",
                        "Exuding subterranean bio-herbicides that sterilize all invasive weeds.",
                        "Filtering carbon monoxide directly through fibrous stem stomata."
                    ],
                    correct: 0,
                    why: "The right answer is phytoremediation. Sunflower roots draw metals such as lead and arsenic out of the soil and store them inside the plant. When the plants are taken away, the poison leaves with them."
                },
                {
                    plant: "Lavender (Lavandula angustifolia)",
                    cat: "Hidden Biochemical Action",
                    q: "What hidden active chemical constituents explain Lavender's clinically proven calming effect?",
                    opts: [
                        "Linalool and linalyl acetate, which directly modulate inhibitory GABA-A neurotransmitters.",
                        "Caffeine-analog xanthines that temporarily elevate blood oxygenation.",
                        "Menthol crystals that trigger peripheral cold-receptor shivering."
                    ],
                    correct: 0,
                    why: "The right answer is linalool and linalyl acetate. These fragrant compounds act on GABA receptors, part of the brain's own calming system. That is why the scent of lavender helps people relax."
                },
                {
                    plant: "Marigold (Tagetes patula)",
                    cat: "Hidden Agricultural Usage",
                    q: "How do Marigold roots organically protect vegetable gardens from underground destruction?",
                    opts: [
                        "Roots exude alpha-terthienyl, an organic nematicide killing destructive root-knot nematodes.",
                        "Emits high-frequency ultrasonic vibrations to deter tunneling moles.",
                        "Absorbs 90% of soil moisture to dehydrate parasitic fungal spores."
                    ],
                    correct: 0,
                    why: "The right answer is alpha-terthienyl, released by the roots. It kills root-knot nematodes, tiny worms that attack vegetable roots. That is why gardeners plant marigolds beside their crops."
                }
            ];
            break;
            
        case 3: // Autumn Examination Questions
            _q_bank = [
                {
                    plant: "Witch Hazel (Hamamelis virginiana)",
                    cat: "Hidden Medicinal Usage",
                    q: "What medicinal active constituent makes Witch Hazel bark extract an indispensable natural remedy?",
                    opts: [
                        "Rich in hamamelitannins that rapidly constrict blood vessels to heal cuts and inflammation.",
                        "Brewed into a cardiotonic infusion that accelerates winter heart rates.",
                        "Applied to tooth cavities to regenerate calcium enamel."
                    ],
                    correct: 0,
                    why: "The right answer is hamamelitannins. These tannins tighten the skin and narrow the blood vessels, which slows bleeding and calms swelling. That is why the bark extract is used on small cuts and sore skin."
                },
                {
                    plant: "Fly Agaric (Amanita muscaria)",
                    cat: "Hidden Household Usage",
                    q: "How was the iconic crimson Fly Agaric mushroom historically employed in medieval European homes?",
                    opts: [
                        "Steeped in saucers of milk as an effective organic household fly insecticide.",
                        "Dried and burned as festive Christmas incense to purify smoky rooms.",
                        "Boiled into an indelible red textile dye for military woolen coats."
                    ],
                    correct: 0,
                    why: "The right answer is a fly killer, steeped in milk. Flies came to drink and were stunned by the toxins in the mushroom. That is how Fly Agaric got its name. It is poisonous, so never taste it."
                },
                {
                    plant: "Goldenrod (Solidago)",
                    cat: "General Ecological Role",
                    q: "What crucial ecological lifeline does late-blooming Goldenrod provide in autumn?",
                    opts: [
                        "Provides high-protein nectar and pollen vital for migrating Monarch butterflies.",
                        "Releases airborne pheromones causing deciduous trees to shed old foliage.",
                        "Fixes atmospheric nitrogen into deep subsoil ahead of ground freezes."
                    ],
                    correct: 0,
                    why: "The right answer is nectar and pollen for Monarch butterflies. Goldenrod blooms late, when most other flowers have faded. It gives the Monarchs fuel for their long journey south."
                }
            ];
            break;
            
        case 4: // Winter Examination Questions
            _q_bank = [
                {
                    plant: "Snowdrops (Galanthus nivalis)",
                    cat: "Hidden Pharmaceutical Breakthrough",
                    q: "What life-changing pharmaceutical alkaloid derived from Snowdrops is prescribed for Alzheimer's care?",
                    opts: [
                        "Galantamine, an acetylcholinesterase inhibitor that protects neural acetylcholine.",
                        "Quinine, an alkaloid that prevents winter malaria fevers.",
                        "Salicin, an organic pain-relieving precursor to commercial aspirin."
                    ],
                    correct: 0,
                    why: "The right answer is galantamine. It blocks the enzyme that breaks down acetylcholine, a messenger the brain needs for memory. With more of it left, the symptoms of Alzheimer's can ease for a time."
                },
                {
                    plant: "Chaga Fungus (Inonotus obliquus)",
                    cat: "Hidden Medicinal Power",
                    q: "Why is Chaga Fungus revered as one of the most potent natural antioxidant sources in existence?",
                    opts: [
                        "Concentrates massive amounts of betulinic acid and antioxidant SOD directly from birch sap.",
                        "Produces natural bioluminescent luciferin that preserves game meat without salt.",
                        "Yields high-starch white flour that sustained arctic indigenous expeditions."
                    ],
                    correct: 0,
                    why: "The right answer is betulinic acid and antioxidants, gathered from birch. Chaga grows slowly on living birch trees for many years. It concentrates these compounds from its host, and that is why healers prized it."
                },
                {
                    plant: "St. John's Wort (Hypericum perforatum)",
                    cat: "Hidden Neuro-Therapeutic Action",
                    q: "What biochemical mechanism allows St. John's Wort to effectively alleviate mild depression?",
                    opts: [
                        "Hyperforin and hypericin naturally inhibit the reuptake of serotonin and dopamine.",
                        "Directly blocks adenosine receptors to mimic the wakefulness of high-dose caffeine.",
                        "Stimulates rapid pancreatic insulin release to elevate morning blood sugar levels."
                    ],
                    correct: 0,
                    why: "The right answer is hyperforin and hypericin. They slow the reuptake of serotonin and dopamine, so these mood messengers stay active for longer. It can clash with other medicines, so always ask a doctor first."
                }
            ];
            break;
    }
    
    // Pick a question based on current season rotation
    // CHANGE: pick a question that differs from the last one asked (when possible)
    var _q_idx = irandom(array_length(_q_bank) - 1);
    if (variable_global_exists("exam_last_q") && array_length(_q_bank) > 1) {
        var _tries = 0;
        while (_q_idx == global.exam_last_q && _tries < 10) {
            _q_idx = irandom(array_length(_q_bank) - 1);
            _tries += 1;
        }
    }
    global.exam_last_q = _q_idx;
    var _chosen = _q_bank[_q_idx];

    // CHANGE: shuffle the three answers so the correct one is not always option 1
    var _order = [0, 1, 2];
    for (var _i = 2; _i > 0; _i--) {
        var _j = irandom(_i);
        var _tmp = _order[_i];
        _order[_i] = _order[_j];
        _order[_j] = _tmp;
    }
    var _opts = [];
    var _new_correct = 0;
    for (var _k = 0; _k < 3; _k++) {
        _opts[_k] = _chosen.opts[_order[_k]];
        if (_order[_k] == _chosen.correct) _new_correct = _k;
    }

    global.exam_plant_name    = _chosen.plant;
    global.exam_category      = _chosen.cat;
    global.exam_question_text = _chosen.q;
    global.exam_options       = _opts;
    global.exam_correct_idx   = _new_correct;
    global.exam_why           = _chosen.why;

    // NEW: the professor reads the question aloud
    var _s_keys = ["spring", "summer", "autumn", "winter"];
    global.exam_voice_season = "prof_" + _s_keys[clamp(_season - 1, 0, 3)];
    global.exam_voice_num    = string(_q_idx + 1);
    scr_exam_speak();
}

// NEW: the professor says the line for the current exam state
// (question, praise or explanation). Also used by [R] Hear Again.
function scr_exam_speak() {
    switch (global.exam_state) {
        case "praise":  scr_voice_play(global.exam_voice_season + "_ok"); break;
        case "explain": scr_voice_play(global.exam_voice_season + "_a" + global.exam_voice_num); break;
        default:        scr_voice_play(global.exam_voice_season + "_q" + global.exam_voice_num); break;
    }
}

// CHANGE: the professor answers first (praise or explanation); the exam then
// moves on when the player presses [E] (see scr_exam_continue)
function scr_submit_exam_answer(_chosen_idx) {
    if (_chosen_idx == global.exam_correct_idx) {
        // The words match the recordings prof_<season>_ok.ogg
        var _praise = [
            "Wonderful! That is exactly right! You have listened closely to the flowers of spring. Come along, summer is waiting for you!",
            "Excellent work! That is correct! You know the plants of summer well. Now, let us follow the leaves into autumn!",
            "Splendid! That is the right answer! You notice what others walk past. Wrap up warm, winter is coming!",
            "Magnificent! Correct once again. You have learned from all four seasons, and I am so proud of you, Master Botanist!"
        ];
        global.exam_state = "praise";
        global.exam_reply_text = _praise[clamp(global.current_season - 1, 0, 3)];
        scr_sfx("snd_exam_correct", 0.8);
    } else {
        global.exam_state = "explain";
        global.exam_reply_text = global.exam_why;
        scr_sfx("snd_exam_wrong", 0.8);
    }
    global.exam_input_delay = 10;
    scr_exam_speak();
}

// After the professor's reply: right -> next season, wrong -> a NEW question
// (with shuffled answers), so the player cannot simply try 1, 2, 3
function scr_exam_continue() {
    scr_voice_stop();
    if (global.exam_state == "praise") trigger_season_advance();
    else scr_start_season_exam(global.current_season);
}

// [Esc]: step away. After a right answer the pass still counts.
function scr_exam_leave() {
    if (global.exam_state == "praise") {
        scr_exam_continue();
    } else {
        scr_voice_stop();
        global.exam_active = false;
    }
}

// FIX: _announce = true only when the season really changes, so the banner
// no longer pops up every time you enter start_LV1.
function scr_update_season_environment(_announce = false) {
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
                    _ground_color = make_color_rgb(255, 245, 160);
                    break;
                case 3: // Autumn: Rich amber & golden-brown fallen leaves earth
                    _ground_color = make_color_rgb(235, 175, 80);
                    break;
                case 4: // Winter: Crisp snowy white frost terrain
                    _ground_color = make_color_rgb(210, 230, 255);
                    break;
            }
            layer_background_blend(_back_id, _ground_color);
        }
        // NEW: seasonal ground wash (golden summer, orange autumn, snow in winter)
        layer_script_end(_lay_id, scr_season_ground_overlay);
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
    if (_announce) {
        global.last_discovered_plant = "Season Shift: " + _s_name + " has arrived!";
        global.toast_timer = 240;

        if (instance_exists(obj_hud)) {
            obj_hud.season_banner_timer = 240;
            obj_hud.season_banner_text = "* Welcome to Season " + string(_season) + ": " + _s_name + " *";
        }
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
        // CHANGE: every plant spot keeps a fixed role per season, so a tree spot
        // stays a tree (ginkgo -> sunflower -> ghost orchid -> chaga birch) and the
        // real artwork from the spring/summer/autumn/winter folders is shown.
        // Index into _flora_list for [spring, summer, autumn, winter]:
        var _role_daisy    = [0, 1, 3, 3]; // daisy -> lavender -> goldenrod -> snowdrops
        var _role_primrose = [1, 2, 0, 0]; // primrose -> marigold -> fly agaric -> holly
        var _role_anemone  = [2, 0, 2, 1]; // wood anemone -> ghost plant -> witch hazel -> St John's wort
        var _role_ginkgo   = [3, 3, 1, 2]; // ginkgo -> sunflower -> ghost orchid -> chaga
        var _sidx = _season - 1;
        var _idx = 0;
        with (obj_plant_parent) {
            var _pick = _idx % array_length(_flora_list);
            switch (object_index) {
                case obj_plant_daisy:         _pick = _role_daisy[_sidx]; break;
                case obj_plant_primrose:      _pick = _role_primrose[_sidx]; break;
                case obj_plant_wood_anemones: _pick = _role_anemone[_sidx]; break;
                case obj_plant_ginkgo:        _pick = _role_ginkgo[_sidx]; break;
            }
            var _data = _flora_list[_pick];
            plant_id       = _data.id;
            plant_name     = _data.name;
            plant_season   = _s_name;
            botanical_fact = _data.fact;
            exp_reward     = _data.exp;
            is_sampled     = false;

            // Swap to the real seasonal artwork
            var _spr = scr_get_plant_sprite(plant_id);
            if (_spr != -1) sprite_index = _spr;

            // NEW: per-species size. Remember the size set in the room editor first,
            // then override it for species that need a fixed size (sunflower, trees).
            if (!variable_instance_exists(id, "base_xscale")) {
                base_xscale = image_xscale;
                base_yscale = image_yscale;
            }
            var _sz = scr_get_plant_size(plant_id);
            if (_sz > 0) {
                image_xscale = _sz;
                image_yscale = _sz;
            } else {
                image_xscale = base_xscale;
                image_yscale = base_yscale;
            }
            image_blend = c_white;
            depth = -bbox_bottom;

            // Check if player has already logged this plant in herbarium
            is_discovered  = (ds_list_find_index(global.herbarium_discovered, plant_id) != -1);
            is_collected   = is_discovered;
            _idx += 1;
        }
    }
}

// NEW: fixed draw scale for species that must have a specific size.
// The player is about 144 px tall in-game. Returns -1 to keep the room-editor size.
function scr_get_plant_size(_plant_id) {
    switch (_plant_id) {
        case "summer_04": return 0.34;  // Sunflower: about 130 px tall, a little shorter than the player
        case "spring_04":               // Ginkgo tree
        case "autumn_02":               // Ghost orchid tree
        case "winter_03": return 1.25;  // Chaga birch tree: about 500 px, much taller than the player
    }
    return -1;
}

// NEW: returns the real artwork sprite for a plant id (used in the world and the journal)
function scr_get_plant_sprite(_plant_id) {
    switch (_plant_id) {
        case "spring_01": return Sprite24;                 // Common Daisy
        case "spring_02": return Sprite25;                 // Primrose
        case "spring_03": return Sprite26;                 // Wood Anemone
        case "spring_04": return Sprite27;                 // Ginkgo Biloba
        case "summer_01": return spr_summer_ghost_plant;
        case "summer_02": return spr_summer_lavender;
        case "summer_03": return spr_summer_marigold;
        case "summer_04": return spr_summer_sunflower;
        case "autumn_01": return spr_autumn_fly_agaric;
        case "autumn_02": return spr_autumn_ghost_orchid;
        case "autumn_03": return spr_autumn_witch_hazel;
        case "autumn_04": return spr_autumn_goldenrod;
        case "winter_01": return spr_winter_holly;
        case "winter_02": return spr_winter_st_johns_wort;
        case "winter_03": return spr_winter_chaga;
        case "winter_04": return spr_winter_snowdrops;
    }
    return -1;
}

// NEW: draws a seasonal colour wash over the ground only (runs right after the
// Backgrounds_1 layer, so houses, plants and the player are not tinted).
function scr_season_ground_overlay() {
    if (event_type != ev_draw || event_number != 0) return;
    var _season = variable_global_exists("current_season") ? clamp(global.current_season, 1, 4) : 1;
    if (_season == 1) return;

    var _cam = view_camera[0];
    var _vx = camera_get_view_x(_cam);
    var _vy = camera_get_view_y(_cam);
    var _vw = camera_get_view_width(_cam);
    var _vh = camera_get_view_height(_cam);

    switch (_season) {
        case 2: // Summer: sun-baked golden meadow
            draw_set_color(make_color_rgb(255, 214, 90));
            draw_set_alpha(0.22);
            break;
        case 3: // Autumn: orange / amber fallen-leaf ground
            draw_set_color(make_color_rgb(214, 120, 35));
            draw_set_alpha(0.42);
            break;
        case 4: // Winter: snow-covered ground
            draw_set_color(make_color_rgb(242, 248, 255));
            draw_set_alpha(0.72);
            break;
    }
    draw_rectangle(_vx - 4, _vy - 4, _vx + _vw + 4, _vy + _vh + 4, false);

    // Ground detail: scattered fallen leaves (autumn) or snow drifts (winter), fixed to the world
    if (_season == 3 || _season == 4) {
        var _step = 96;
        var _cols = [make_color_rgb(200, 70, 25), make_color_rgb(235, 160, 40), make_color_rgb(150, 60, 25)];
        var _gx0 = floor(_vx / _step) * _step;
        var _gy0 = floor(_vy / _step) * _step;
        for (var _gx = _gx0; _gx < _vx + _vw + _step; _gx += _step) {
            for (var _gy = _gy0; _gy < _vy + _vh + _step; _gy += _step) {
                var _h = frac(abs(sin(_gx * 12.9898 + _gy * 78.233) * 43758.5453)); // stable pseudo-random
                var _ox = _gx + _h * 80;
                var _oy = _gy + frac(_h * 7.13) * 80;
                if (_season == 3) {
                    draw_set_color(_cols[floor(_h * 3) mod 3]);
                    draw_set_alpha(0.85);
                    draw_ellipse(_ox - 4, _oy - 2, _ox + 4, _oy + 2, false);
                    draw_ellipse(_ox + 10, _oy + 6, _ox + 16, _oy + 9, false);
                } else {
                    draw_set_color(c_white);
                    draw_set_alpha(0.9);
                    draw_ellipse(_ox - 18, _oy - 5, _ox + 18, _oy + 5, false);
                    draw_set_color(make_color_rgb(205, 225, 245));
                    draw_set_alpha(0.7);
                    draw_ellipse(_ox - 14, _oy + 2, _ox + 14, _oy + 6, false);
                }
            }
        }
    }
    draw_set_alpha(1.0);
    draw_set_color(c_white);
}

function scr_draw_npc_portrait(_cx, _cy, _w, _h, _is_talking) {
    // CHANGE: portrait of Prof. Gale Luminous, the wind spirit (spr_npc_portrait)
    // Outer ornate gold frame
    draw_set_color(make_color_rgb(175, 135, 45));
    draw_roundrect(_cx - (_w / 2), _cy - (_h / 2), _cx + (_w / 2), _cy + (_h / 2), false);
    draw_set_color(make_color_rgb(235, 195, 75));
    draw_roundrect(_cx - (_w / 2) + 2, _cy - (_h / 2) + 2, _cx + (_w / 2) - 2, _cy + (_h / 2) - 2, true);

    // Picture
    var _ix = _cx - (_w / 2) + 4, _iy = _cy - (_h / 2) + 4;
    var _iw = _w - 8, _ih = _h - 8;
    draw_sprite_stretched(spr_npc_portrait, 0, _ix, _iy, _iw, _ih);

    // She glows brighter while speaking
    var _glow = _is_talking ? (0.10 + 0.08 * sin(current_time * 0.012)) : 0.04;
    gpu_set_blendmode(bm_add);
    draw_set_alpha(_glow);
    draw_set_color(make_color_rgb(120, 200, 255));
    draw_rectangle(_ix, _iy, _ix + _iw, _iy + _ih, false);
    gpu_set_blendmode(bm_normal);
    draw_set_alpha(1.0);

    // Name ribbon (wider than the frame so the full name fits)
    var _name = "Prof. Gale Luminous";
    var _ns = 0.75;
    var _rw = string_width(_name) * _ns / 2 + 8;
    var _ry = _cy + (_h / 2) + 10;
    draw_set_color(make_color_rgb(25, 20, 15));
    draw_roundrect(_cx - _rw, _ry - 8, _cx + _rw, _ry + 8, false);
    draw_set_color(make_color_rgb(215, 175, 65));
    draw_roundrect(_cx - _rw, _ry - 8, _cx + _rw, _ry + 8, true);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(make_color_rgb(255, 235, 175));
    draw_text_transformed(_cx, _ry, _name, _ns, _ns, 0);
}

// NEW: draws the overworld map. Used for the small minimap (top-right) and the full map [M].
// Markers: Home (house door), Professor Gale Luminous (quest, when the exam is ready), You (player).
function scr_draw_world_map(_mx, _my, _size, _big) {
    var _season = variable_global_exists("current_season") ? clamp(global.current_season, 1, 4) : 1;
    var _sc = _size / max(room_width, room_height);
    var _pad = _big ? 26 : 0;

    // Frame
    if (_big) {
        draw_set_color(make_color_rgb(58, 38, 24));
        draw_roundrect(_mx - 8, _my - 8 - _pad, _mx + _size + 8, _my + _size + 8 + 40, false);
        draw_set_color(make_color_rgb(195, 150, 60));
        draw_roundrect(_mx - 5, _my - 5 - _pad, _mx + _size + 5, _my + _size + 5 + 40, true);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_color(make_color_rgb(255, 238, 175));
        draw_text_transformed(_mx + _size / 2, _my - 14, "FIELD MAP", 1.3, 1.3, 0);
    } else {
        draw_set_alpha(0.85);
        draw_set_color(c_black);
        draw_rectangle(_mx - 3, _my - 3, _mx + _size + 3, _my + _size + 3, false);
        draw_set_alpha(1.0);
    }

    // Ground colour follows the season
    var _grounds = [make_color_rgb(88, 160, 72), make_color_rgb(170, 170, 70), make_color_rgb(190, 120, 50), make_color_rgb(225, 235, 245)];
    var _ground = _grounds[_season - 1];
    draw_set_color(_ground);
    draw_rectangle(_mx, _my, _mx + _size, _my + _size, false);

    // Water
    draw_set_color(_season == 4 ? make_color_rgb(185, 220, 240) : make_color_rgb(60, 130, 200));
    with (Obj_Water) {
        draw_rectangle(_mx + bbox_left * _sc, _my + bbox_top * _sc, _mx + bbox_right * _sc, _my + bbox_bottom * _sc, false);
    }

    // House footprint
    draw_set_color(make_color_rgb(110, 70, 40));
    with (Obj_house) {
        draw_rectangle(_mx + bbox_left * _sc, _my + bbox_top * _sc, _mx + bbox_right * _sc, _my + bbox_bottom * _sc, false);
    }

    var _pulse = 0.5 + 0.5 * sin(current_time * 0.006);
    var _r = _big ? 7 : 4;

    // NEW: plant locations. Unfound species glow in a light colour so they are easy to find;
    // species already in the journal are shown as small dark dots.
    with (obj_plant_parent) {
        var _ppx = _mx + x * _sc, _ppy = _my + y * _sc;
        if (!is_discovered) {
            draw_set_alpha(0.25 + 0.35 * _pulse);
            draw_set_color(make_color_rgb(255, 250, 170));
            draw_circle(_ppx, _ppy, (_big ? 9 : 5), false);
            draw_set_alpha(1.0);
            draw_set_color(make_color_rgb(255, 255, 225));
            draw_circle(_ppx, _ppy, (_big ? 4 : 2), false);
        } else {
            draw_set_alpha(0.6);
            draw_set_color(make_color_rgb(40, 70, 40));
            draw_circle(_ppx, _ppy, (_big ? 3 : 1.5), false);
            draw_set_alpha(1.0);
        }
    }

    // HOME marker (the house door / warp back inside)
    var _home_x = -1, _home_y = -1;
    with (Object_warp_block) { _home_x = x; _home_y = y; }
    if (_home_x == -1) with (Obj_house) { _home_x = x + sprite_width / 2; _home_y = y + sprite_height; }
    if (_home_x != -1) {
        var _hx = _mx + _home_x * _sc, _hy = _my + _home_y * _sc;
        draw_set_color(c_black);
        draw_circle(_hx, _hy, _r + 2, false);
        draw_set_color(make_color_rgb(80, 170, 255));
        draw_circle(_hx, _hy, _r, false);
        draw_set_color(c_white);
        draw_triangle(_hx - _r * 0.7, _hy, _hx + _r * 0.7, _hy, _hx, _hy - _r * 0.8, false);
        if (_big) {
            draw_set_halign(fa_center); draw_set_valign(fa_bottom);
            draw_text(_hx, _hy - _r - 4, "Home");
        }
    }

    // QUEST marker: Professor Gale Luminous (only when the season exam is ready)
    // CHANGE: after an exam is passed he no longer shows as an "Exam" quest
    var _exam_ready = variable_global_exists("season_exam_ready") && global.season_exam_ready;
    if (instance_exists(obj_person) && _exam_ready) {
        var _npc = instance_find(obj_person, 0);
        var _qx = _mx + _npc.x * _sc, _qy = _my + _npc.y * _sc;
        draw_set_alpha(0.35 + 0.4 * _pulse);
        draw_set_color(make_color_rgb(255, 220, 80));
        draw_circle(_qx, _qy, _r + 4, false);
        draw_set_alpha(1.0);
        draw_set_color(c_black);
        draw_circle(_qx, _qy, _r + 1, false);
        draw_set_color(make_color_rgb(255, 215, 0));
        draw_circle(_qx, _qy, _r, false);
        draw_set_halign(fa_center); draw_set_valign(fa_middle);
        draw_set_color(c_black);
        draw_text(_qx, _qy, "!");
        if (_big) {
            draw_set_valign(fa_bottom);
            draw_set_color(make_color_rgb(255, 235, 120));
            draw_text(_qx, _qy - _r - 6, "Prof. Gale Luminous (Exam)");
        }
    }

    // PLAYER marker (red dot with facing arrow)
    if (instance_exists(Obj_player)) {
        var _px = _mx + clamp(Obj_player.x, 0, room_width) * _sc;
        var _py = _my + clamp(Obj_player.y, 0, room_height) * _sc;
        var _dirs = [0, 90, 180, 270];
        var _dir = _dirs[clamp(Obj_player.face, 0, 3)];
        draw_set_color(c_white);
        draw_circle(_px, _py, _r + 2, false);
        draw_set_color(make_color_rgb(230, 40, 40));
        draw_circle(_px, _py, _r, false);
        draw_set_color(c_white);
        draw_triangle(_px + lengthdir_x(_r + 6, _dir), _py + lengthdir_y(_r + 6, _dir),
                      _px + lengthdir_x(_r, _dir + 120), _py + lengthdir_y(_r, _dir + 120),
                      _px + lengthdir_x(_r, _dir - 120), _py + lengthdir_y(_r, _dir - 120), false);
        if (_big) {
            draw_set_halign(fa_center); draw_set_valign(fa_top);
            draw_text(_px, _py + _r + 4, "You");
        }
    }

    // Border + caption / legend
    draw_set_color(make_color_rgb(215, 175, 75));
    draw_rectangle(_mx, _my, _mx + _size, _my + _size, true);
    draw_set_halign(fa_center);
    if (_big) {
        draw_set_valign(fa_middle);
        draw_set_color(make_color_rgb(255, 240, 180));
        draw_text(_mx + _size / 2, _my + _size + 14, "Red = You   |   Blue = Home   |   Gold ! = Professor (quest)");
        draw_set_color(make_color_rgb(255, 250, 170));
        draw_text(_mx + _size / 2, _my + _size + 32, "Light dots = plants not in journal yet   |   [M] Close");
    } else {
        draw_set_valign(fa_top);
        draw_set_alpha(0.8);
        draw_set_color(c_black);
        draw_rectangle(_mx, _my + _size + 4, _mx + _size, _my + _size + 20, false);
        draw_set_alpha(1.0);
        draw_set_color(make_color_rgb(235, 235, 210));
        draw_text(_mx + _size / 2, _my + _size + 5, "[M] Map");
    }

    draw_set_alpha(1.0);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}


// =====================================================================
// NEW: SAVE / LOAD SYSTEM (used by the main menu "Continue" button)
// The game saves automatically when the journal is picked up, when a new
// plant is recorded and after every exam that is passed.
// The file is stored in the game's local app-data folder.
// =====================================================================
#macro SAVE_FILE "flora_quest_save.json"

function scr_has_save() {
    return file_exists(SAVE_FILE);
}

function scr_save_game() {
    var _herb = [];
    if (variable_global_exists("herbarium_discovered") && ds_exists(global.herbarium_discovered, ds_type_list)) {
        for (var i = 0; i < ds_list_size(global.herbarium_discovered); i++) {
            array_push(_herb, global.herbarium_discovered[| i]);
        }
    }
    var _has_journal = instance_exists(Obj_player) ? Obj_player.has_journal
                     : (variable_global_exists("save_has_journal") && global.save_has_journal);
    var _data = {
        version: 1,
        player_level: global.player_level,
        player_exp: global.player_exp,
        exp_needed: global.exp_needed,
        current_season: global.current_season,
        plants_collected_count: global.plants_collected_count,
        season_exam_ready: variable_global_exists("season_exam_ready") ? global.season_exam_ready : false,
        has_journal: _has_journal,
        game_complete: variable_global_exists("game_complete") ? global.game_complete : false,
        herbarium: _herb
    };
    var _f = file_text_open_write(SAVE_FILE);
    file_text_write_string(_f, json_stringify(_data));
    file_text_close(_f);
    show_debug_message("Game saved.");
}

function scr_load_game() {
    if (!file_exists(SAVE_FILE)) return false;
    var _txt = "";
    var _f = file_text_open_read(SAVE_FILE);
    while (!file_text_eof(_f)) {
        _txt += file_text_read_string(_f);
        file_text_readln(_f);
    }
    file_text_close(_f);

    var _d;
    try {
        _d = json_parse(_txt);
    } catch (_err) {
        show_debug_message("Save file could not be read: " + string(_err));
        return false;
    }

    global.season_names    = ["Spring", "Summer", "Autumn", "Winter"];
    global.season_exp_caps = [200, 250, 300, 350];
    global.player_level           = _d.player_level;
    global.player_exp             = _d.player_exp;
    global.exp_needed             = _d.exp_needed;
    global.current_season         = _d.current_season;
    global.plants_collected_count = _d.plants_collected_count;
    global.season_exam_ready      = _d.season_exam_ready;
    global.save_has_journal       = _d.has_journal;
    global.game_complete          = variable_struct_exists(_d, "game_complete") ? _d.game_complete : false;
    if (global.current_season > 4) { global.current_season = 4; global.game_complete = true; }
    if (global.game_complete) global.exp_needed = 999999;
    global.ending_timer = 0;

    if (variable_global_exists("herbarium_discovered") && ds_exists(global.herbarium_discovered, ds_type_list)) {
        ds_list_clear(global.herbarium_discovered);
    } else {
        global.herbarium_discovered = ds_list_create();
    }
    for (var i = 0; i < array_length(_d.herbarium); i++) {
        ds_list_add(global.herbarium_discovered, _d.herbarium[i]);
    }
    global.loaded_from_save = true;
    show_debug_message("Game loaded.");
    return true;
}

function scr_delete_save() {
    if (file_exists(SAVE_FILE)) file_delete(SAVE_FILE);
    global.save_has_journal = false;
}

// Fresh progress for "New Game"
function scr_new_game() {
    if (variable_global_exists("herbarium_discovered") && ds_exists(global.herbarium_discovered, ds_type_list)) {
        ds_list_destroy(global.herbarium_discovered);
    }
    global.herbarium_discovered   = ds_list_create();
    global.plants_collected_count = 0;
    global.player_level           = 1;
    global.player_exp             = 0;
    global.current_season         = 1;
    global.season_names           = ["Spring", "Summer", "Autumn", "Winter"];
    global.season_exp_caps        = [200, 250, 300, 350];
    global.exp_needed             = 200;
    global.season_exam_ready      = false;
    global.save_has_journal       = false;
    global.loaded_from_save       = false;
    global.game_complete          = false;
    global.ending_timer           = 0;
}


// =============================================================
// NEW: AUDIO - season music, sound effects and plant narration.
// All sounds are .ogg files in Included Files (datafiles) and are
// streamed with audio_create_stream, so no Sound assets are needed.
// =============================================================
function scr_audio_init() {
    if (variable_global_exists("snd") && is_struct(global.snd)) return;
    global.snd = {};
    var _names = ["mus_menu", "mus_spring", "mus_summer", "mus_autumn", "mus_winter", "mus_ending",
                  "snd_ui_move", "snd_ui_select", "snd_pickup", "snd_record", "snd_already",
                  "snd_journal_open", "snd_journal_close", "snd_page_flip", "snd_quill",
                  "snd_exam_correct", "snd_exam_wrong", "snd_survey_ready", "snd_season_up",
                  "snd_blocked", "snd_master"];
    var _seasons = ["spring", "summer", "autumn", "winter"];
    for (var s = 0; s < 4; s++) {
        for (var p = 1; p <= 4; p++) array_push(_names, "vo_" + _seasons[s] + "_0" + string(p));
        // NEW: professor's exam voice (q = question, a = explanation, ok = praise)
        for (var q = 1; q <= 3; q++) array_push(_names, "prof_" + _seasons[s] + "_q" + string(q), "prof_" + _seasons[s] + "_a" + string(q));
        array_push(_names, "prof_" + _seasons[s] + "_ok");
    }
    for (var i = 0; i < array_length(_names); i++) {
        var _f = _names[i] + ".ogg";
        if (file_exists(_f)) global.snd[$ _names[i]] = audio_create_stream(_f);
        else show_debug_message("Audio file missing: " + _f);
    }
    global.music_name   = "";
    global.music_inst   = -1;
    global.music_old    = -1;
    global.music_ducked = false;
    global.voice_inst   = -1;
    scr_settings_load();   // NEW: player volume / fullscreen settings
}

// Play a one-shot sound effect by name
function scr_sfx(_name, _gain = 1.0) {
    scr_audio_init();
    if (!variable_struct_exists(global.snd, _name)) return -1;
    var _inst = audio_play_sound(global.snd[$ _name], 5, false);
    audio_sound_gain(_inst, _gain * global.vol_sfx / 8, 0);   // CHANGE: scaled by the Sound Effects setting
    return _inst;
}

// Switch the background music (cross-fades). "" = silence.
// _start_sec = where in the track to begin (it still loops the whole track).
function scr_music(_name, _start_sec = 0) {
    scr_audio_init();
    if (global.music_name == _name) return;
    if (global.music_old != -1) audio_stop_sound(global.music_old);
    global.music_old = -1;
    if (global.music_inst != -1 && audio_is_playing(global.music_inst)) {
        audio_sound_gain(global.music_inst, 0, 1200);
        global.music_old = global.music_inst;
    }
    global.music_name = _name;
    global.music_inst = -1;
    global.music_ducked = false;
    if (_name == "" || !variable_struct_exists(global.snd, _name)) return;
    global.music_inst = audio_play_sound(global.snd[$ _name], 1, true);
    if (_start_sec > 0) audio_sound_set_track_position(global.music_inst, _start_sec);
    audio_sound_gain(global.music_inst, 0, 0);
    audio_sound_gain(global.music_inst, global.music_volume, 2000);
}

// Call every step: finishes cross-fades and lowers the music while the narrator speaks
function scr_music_update() {
    scr_audio_init();
    if (global.music_old != -1 && (!audio_is_playing(global.music_old) || audio_sound_get_gain(global.music_old) <= 0.01)) {
        audio_stop_sound(global.music_old);
        global.music_old = -1;
    }
    var _talking = (global.voice_inst != -1) && audio_is_playing(global.voice_inst);
    if (_talking != global.music_ducked && global.music_inst != -1) {
        global.music_ducked = _talking;
        audio_sound_gain(global.music_inst, _talking ? global.music_volume * 0.3 : global.music_volume, 400);
    }
}

// Narrator reads a plant's journal entry ("spring_01" ... "winter_04")
function scr_voice_plant(_plant_id) {
    scr_voice_play("vo_" + _plant_id);
}

// Play one spoken line by file name (stops the line before it)
function scr_voice_play(_n) {
    scr_voice_stop();
    if (!variable_struct_exists(global.snd, _n)) return;
    global.voice_inst = audio_play_sound(global.snd[$ _n], 8, false);
    audio_sound_gain(global.voice_inst, global.vol_voice / 10, 0);   // Narration Voice setting
}

function scr_voice_stop() {
    scr_audio_init();
    if (global.voice_inst != -1) audio_stop_sound(global.voice_inst);
    global.voice_inst = -1;
}

// =============================================================
// NEW: SETTINGS - music / sound / narration volume + fullscreen,
// saved to flora_quest_settings.ini (separate from the save game)
// =============================================================
#macro SETTINGS_FILE "flora_quest_settings.ini"

function scr_settings_load() {
    ini_open(SETTINGS_FILE);
    global.vol_music      = clamp(ini_read_real("audio", "music", 8), 0, 10);
    global.vol_sfx        = clamp(ini_read_real("audio", "sfx", 8), 0, 10);
    global.vol_voice      = clamp(ini_read_real("audio", "voice", 10), 0, 10);
    global.opt_fullscreen = (ini_read_real("video", "fullscreen", 0) == 1);
    ini_close();
    global.music_volume = 0.56 * global.vol_music / 10;   // 8 = the original level
    window_set_fullscreen(global.opt_fullscreen);
}

function scr_settings_save() {
    ini_open(SETTINGS_FILE);
    ini_write_real("audio", "music", global.vol_music);
    ini_write_real("audio", "sfx", global.vol_sfx);
    ini_write_real("audio", "voice", global.vol_voice);
    ini_write_real("video", "fullscreen", global.opt_fullscreen ? 1 : 0);
    ini_close();
}

// Re-apply volumes straight away (music already playing + narration)
function scr_settings_apply() {
    global.music_volume = 0.56 * global.vol_music / 10;
    if (global.music_inst != -1 && audio_is_playing(global.music_inst)) {
        audio_sound_gain(global.music_inst, global.music_ducked ? global.music_volume * 0.3 : global.music_volume, 100);
    }
    if (global.voice_inst != -1 && audio_is_playing(global.voice_inst)) {
        audio_sound_gain(global.voice_inst, global.vol_voice / 10, 100);
    }
    window_set_fullscreen(global.opt_fullscreen);
}
