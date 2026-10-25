// Draw the plant sprite normally
draw_self();

// Optional: Draw a small indicator icon above the plant if it hasn't been logged yet
if (!is_discovered && show_outline) {
    draw_set_color(c_yellow);
    draw_set_halign(fa_center);
    draw_text(x, y - sprite_height - 6, "[E] Inspect");
    draw_set_color(c_white);
}