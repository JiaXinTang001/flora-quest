if place_meeting(x,y,Obj_player)
{
	// NEW: the player cannot leave the cabin until the Botanical Journal has been picked up
	if (room == starting_point && !Obj_player.has_journal) {
		with (Obj_player) {
			var _guard = 0;
			while (place_meeting(x, y, other) && _guard < 200) { y -= 2; _guard += 1; }
			y -= 6;
		}
		global.last_discovered_plant = "You need to pick up your Botanical Journal first! (It's on the desk)";
		if (global.toast_timer < 140) scr_sfx("snd_blocked", 0.7);
		global.toast_timer = 150;
		exit;
	}

	room_goto(target_rm);
	Obj_player.x = target_x;
	Obj_player.y = target_y;
}
