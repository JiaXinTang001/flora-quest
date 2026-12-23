// CHANGE: plants now draw their real artwork every season. scr_spawn_season_flora()
// swaps sprite_index to the matching image from the spring/summer/autumn/winter folders,
// so the old hand-drawn shapes are no longer needed.
var _cx = x;
var _cy = y - (sprite_height * 0.45);
draw_self();

// 4. Botanical Sparkle Aura for Unfound Species
if (!is_discovered) {
    var _sparkle_ang = current_time * 0.003 + x;
    var _sx = _cx + cos(_sparkle_ang) * 12;
    var _sy = _cy + sin(_sparkle_ang) * 8 - 4;
    draw_set_alpha(0.6 + sin(current_time * 0.008 + y) * 0.4);
    draw_set_color(make_color_rgb(255, 240, 180));
    draw_circle(_sx, _sy, 2.5, false);
    draw_set_alpha(1.0);
}

// 5. Interaction Prompt Floating Above Plant
if (show_outline) {
    var _float_y = y - sprite_height - 10 + sin(current_time * 0.006) * 3;
    
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    var _is_samp = variable_instance_exists(id, "is_sampled") && is_sampled;
    // CHANGE: the name stays hidden until discovered; recorded species give no more EXP
    _is_samp = true;
    var _text = is_discovered ? ("Recorded: " + plant_name + "  [E] View") : "[E] Inspect unknown plant";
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
        if (!_is_samp) {
            draw_set_color(make_color_rgb(120, 220, 255)); // Bright specimen cyan
            draw_roundrect(x - (_tw / 2), _float_y - (_th / 2), x + (_tw / 2), _float_y + (_th / 2), true);
            draw_text(x, _float_y, _text);
        } else {
            draw_set_color(make_color_rgb(140, 210, 140)); // Soft botanical green
            draw_roundrect(x - (_tw / 2), _float_y - (_th / 2), x + (_tw / 2), _float_y + (_th / 2), true);
            draw_text(x, _float_y, _text);
        }
    }
    
    // Reset draw defaults
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}