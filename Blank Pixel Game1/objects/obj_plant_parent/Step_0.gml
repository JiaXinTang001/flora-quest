// Check proximity to player to show an inspection prompt or highlight
if (instance_exists(Obj_player)) {
    var _dist = point_distance(x, y, Obj_player.x, Obj_player.y);
    show_outline = (_dist < 48); // CHANGE: was 24, easier to reach
}