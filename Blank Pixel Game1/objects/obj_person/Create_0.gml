// Botanical Scholar NPC State
// FIX: she also stays after the game is finished (to congratulate the player)
var _finished = variable_global_exists("game_complete") && global.game_complete;
if ((!variable_global_exists("season_exam_ready") || !global.season_exam_ready) && !_finished) {
    instance_destroy();
    exit;
}

npc_name = "Professor Gale Luminous";
npc_scale = 1.8; // CHANGE: wind-spirit sprite (spr_npc_spirit) drawn at 1.8x
npc_title = "Senior Royal Botanist";
bob_timer = 0;
prompt_alpha = 0;
is_near_player = false;

// Directional Walking & Talking Animation States
face_dir = 0; // 0=DOWN, 1=UP, 2=LEFT, 3=RIGHT
walk_cycle = 0;
is_walking = false;
is_talking = false;

// Gentle garden clearing patrol
patrol_base_x = x;
patrol_base_y = y;
patrol_dir = 1;
patrol_timer = 0;
patrol_wait = 0;

// Dynamic Speech Bubble
speech_bubble_text = "Greetings Botanist! Ready for your evaluation?";
speech_bubble_alpha = 0;

depth = -bbox_bottom;
