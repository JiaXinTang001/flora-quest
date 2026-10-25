// Draw the plant sprite normally
draw_self();

// Draw interaction prompt floating above plant
if (show_outline) {
    var _float_y = y - sprite_height - 10 + sin(current_time * 0.006) * 3;
    
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    var _text = is_discovered ? ("✓ " + plant_name) : ("[E] Inspect " + plant_name);
    var _tw = string_width(_text) + 12;
    var _th = 16;
    
    // Badge background
    draw_set_color(c_black);
    draw_set_alpha(0.75);
    draw_roundrect(x - (_tw / 2), _float_y - (_th / 2), x + (_tw / 2), _float_y + (_th / 2), false);
    
    // Badge border & text
    draw_set_alpha(1.0);
    if (!is_discovered) {
        draw_set_color(make_color_rgb(255, 215, 0)); // Warm gold
        draw_roundrect(x - (_tw / 2), _float_y - (_th / 2), x + (_tw / 2), _float_y + (_th / 2), true);
        draw_text(x, _float_y, _text);
    } else {
        draw_set_color(make_color_rgb(140, 210, 140)); // Soft botanical green
        draw_roundrect(x - (_tw / 2), _float_y - (_th / 2), x + (_tw / 2), _float_y + (_th / 2), true);
        draw_text(x, _float_y, _text);
    }
    
    // Reset draw defaults
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}