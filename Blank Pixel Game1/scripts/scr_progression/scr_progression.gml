// Initialize Botanical Exam & Evaluation globals
if (!variable_global_exists("season_exam_ready")) global.season_exam_ready = false;
if (!variable_global_exists("exam_active"))       global.exam_active = false;
if (!variable_global_exists("exam_plant_name"))   global.exam_plant_name = "";
if (!variable_global_exists("exam_category"))     global.exam_category = "";
if (!variable_global_exists("exam_question_text"))global.exam_question_text = "";
if (!variable_global_exists("exam_options"))      global.exam_options = ["Option A", "Option B", "Option C"];
if (!variable_global_exists("exam_correct_idx"))  global.exam_correct_idx = 0;
if (!variable_global_exists("exam_selected_idx")) global.exam_selected_idx = 0;
if (!variable_global_exists("exam_feedback_text"))global.exam_feedback_text = "";
if (!variable_global_exists("exam_feedback_timer"))global.exam_feedback_timer = 0;
if (!variable_global_exists("exam_feedback_success"))global.exam_feedback_success = false;

function add_player_exp(_amount) {
    if (!variable_global_exists("player_exp")) global.player_exp = 0;
    if (!variable_global_exists("exp_needed")) global.exp_needed = 200;
    if (!variable_global_exists("current_season")) global.current_season = 1;
    if (!variable_global_exists("season_exp_caps")) global.season_exp_caps = [200, 250, 300, 350];
    if (!variable_global_exists("season_exam_ready")) global.season_exam_ready = false;

    global.player_exp += _amount;
    show_debug_message("EXP +" + string(_amount) + " | Total: " + string(global.player_exp) + "/" + string(global.exp_needed));
    
    // Check if player reached the seasonal survey target
    if (global.player_exp >= global.exp_needed && !global.season_exam_ready && global.current_season <= 4) {
        global.season_exam_ready = true;
        
        // Ensure Professor Linnaeus is stationed near the cabin hub
        if (!instance_exists(obj_person) && room == start_LV1) {
            instance_create_layer(2464, 2460, "Instances_1", obj_person);
        }
        
        var _s_names = ["Spring", "Summer", "Autumn", "Winter"];
        var _cur_s = _s_names[clamp(global.current_season - 1, 0, 3)];
        
        global.last_discovered_plant = "📜 " + _cur_s + " Survey Complete! Speak with Professor Linnaeus [E] at the Cabin!";
        global.toast_timer = 300;
        
        if (instance_exists(obj_hud)) {
            obj_hud.season_banner_timer = 280;
            obj_hud.season_banner_text = "✦ Season Evaluation Ready: Speak with Professor Linnaeus ✦";
        }
    }
}

function trigger_season_advance() {
    if (!variable_global_exists("current_season")) global.current_season = 1;
    if (!variable_global_exists("player_level")) global.player_level = 1;
    if (!variable_global_exists("season_exp_caps")) global.season_exp_caps = [200, 250, 300, 350];

    global.player_level += 1;
    global.current_season += 1;
    global.season_exam_ready = false;
    global.exam_active = false;
    global.player_exp = 0; // Fresh field survey for the new season
    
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

function scr_start_season_exam(_season) {
    global.exam_active = true;
    global.exam_selected_idx = 0;
    global.exam_feedback_text = "";
    global.exam_feedback_timer = 0;
    global.exam_feedback_success = false;
    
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
                    correct: 0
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
                    correct: 0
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
                    correct: 0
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
                    correct: 0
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
                    correct: 0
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
                    correct: 0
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
                    correct: 0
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
                    correct: 0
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
                    correct: 0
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
                    correct: 0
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
                    correct: 0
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
                    correct: 0
                }
            ];
            break;
    }
    
    // Pick a question based on current season rotation
    var _q_idx = irandom(array_length(_q_bank) - 1);
    var _chosen = _q_bank[_q_idx];
    
    global.exam_plant_name    = _chosen.plant;
    global.exam_category      = _chosen.cat;
    global.exam_question_text = _chosen.q;
    global.exam_options       = _chosen.opts;
    global.exam_correct_idx   = _chosen.correct;
}

function scr_submit_exam_answer(_chosen_idx) {
    if (_chosen_idx == global.exam_correct_idx) {
        global.exam_feedback_success = true;
        global.exam_feedback_text = "✦ Correct! Professor Linnaeus awards your Scholar Certification! Advancing Season... ✦";
        global.exam_feedback_timer = 90;
        
        // Advance season and evolve the world!
        trigger_season_advance();
    } else {
        global.exam_feedback_success = false;
        global.exam_feedback_text = "Not quite! Press [J] to review your Botanical Journal field notes, then try again.";
        global.exam_feedback_timer = 120;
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