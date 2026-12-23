// Room creation code for start_LV1
scr_update_season_environment();

// Professor Gale Luminous only spawns when the seasonal survey is complete and the exam is ready!
// NEW: he also stays in the garden after the game is finished, to congratulate the player
if ((variable_global_exists("season_exam_ready") && global.season_exam_ready)
    || (variable_global_exists("game_complete") && global.game_complete)) {
    if (!instance_exists(obj_person)) {
        // Stationed at the open garden clearing south of the house, safely away from any doorway or warp block
        instance_create_layer(2280, 2780, "Instances_1", obj_person);
    }
}

