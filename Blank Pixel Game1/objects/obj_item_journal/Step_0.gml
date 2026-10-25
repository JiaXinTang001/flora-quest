// Check if player is standing near the journal
if (instance_exists(Obj_player)) {
    var _dist = point_distance(x, y, Obj_player.x, Obj_player.y);
    show_prompt = (_dist < 100);
}
else {
    show_prompt = false;
}

// Pickup interaction
if (show_prompt) {
    var _pickup_key = keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("E"));
    
    if (_pickup_key) {
        Obj_player.has_journal = true;
        global.last_discovered_plant = "Botanical Journal Acquired!";
        global.toast_timer = 240;
        show_debug_message("Journal collected! Press 'J' to view logged plants.");
        
        // Remove the physical journal item from the world
        instance_destroy();
    }
}