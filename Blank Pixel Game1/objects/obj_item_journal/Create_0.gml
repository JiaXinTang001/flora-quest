// FIX: if the player already picked up the journal, do not spawn it again
if ((instance_exists(Obj_player) && Obj_player.has_journal) || (variable_global_exists("save_has_journal") && global.save_has_journal)) {
    instance_destroy();
    exit;
}

show_prompt = false;
depth = -bbox_bottom;