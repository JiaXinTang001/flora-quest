// 1. Draw base plant sprite normally with seasonal foliage tint
draw_self();

// 2. Floral/Fungal Feature Anchor
var _cx = x;
var _cy = y - (sprite_height * 0.45);

// 3. Render distinctive seasonal species features on the in-world ground node
switch (plant_id) {
    // -------------------------------------------------------------
    // AUTUMN FLORA
    // -------------------------------------------------------------
    case "autumn_01": // Fly Agaric (Iconic red-capped toadstool with white dots)
        var _cap_r = 11;
        // White stalk
        draw_set_color(make_color_rgb(240, 240, 230));
        draw_rectangle(_cx - 3, _cy, _cx + 3, _cy + 8, false);
        // Crimson dome cap
        draw_set_color(make_color_rgb(225, 35, 35));
        draw_circle(_cx, _cy, _cap_r, false);
        draw_rectangle(_cx - _cap_r, _cy, _cx + _cap_r, _cy + 2, false);
        // White spore speckles
        draw_set_color(c_white);
        draw_circle(_cx, _cy - 5, 2, false);
        draw_circle(_cx - 5, _cy - 1, 1.5, false);
        draw_circle(_cx + 5, _cy - 1, 1.5, false);
        draw_circle(_cx - 2, _cy + 1, 1.5, false);
        draw_circle(_cx + 3, _cy + 1, 1.5, false);
        break;
        
    case "autumn_02": // Ghost Orchid (Ethereal white blooming epiphyte)
        var _glow = abs(sin(current_time * 0.005)) * 0.4 + 0.6;
        draw_set_alpha(_glow);
        draw_set_color(make_color_rgb(230, 255, 240));
        draw_circle(_cx, _cy - 2, 4.5, false);
        draw_line_width(_cx, _cy - 2, _cx - 7, _cy + 9, 2);
        draw_line_width(_cx, _cy - 2, _cx + 7, _cy + 9, 2);
        draw_line_width(_cx, _cy - 2, _cx, _cy - 9, 2);
        draw_set_alpha(1.0);
        break;
        
    case "autumn_03": // Witch Hazel (Fiery golden spider ribbon petals)
        draw_set_color(make_color_rgb(255, 175, 25));
        for (var a = 0; a < 6; a++) {
            var _ang = a * 60 + sin(current_time * 0.003 + a) * 10;
            draw_line_width(_cx, _cy, _cx + lengthdir_x(10, _ang), _cy + lengthdir_y(10, _ang), 2);
        }
        draw_set_color(make_color_rgb(180, 50, 30));
        draw_circle(_cx, _cy, 3, false);
        break;
        
    case "autumn_04": // Goldenrod (Arching golden plume florets)
        draw_set_color(make_color_rgb(255, 215, 20));
        draw_circle(_cx, _cy - 10, 4, false);
        draw_circle(_cx - 4, _cy - 6, 3.5, false);
        draw_circle(_cx + 4, _cy - 6, 3.5, false);
        draw_circle(_cx - 6, _cy - 2, 3, false);
        draw_circle(_cx + 6, _cy - 2, 3, false);
        draw_circle(_cx, _cy - 2, 3, false);
        break;

    // -------------------------------------------------------------
    // WINTER FLORA
    // -------------------------------------------------------------
    case "winter_01": // Holly Bush (Cluster of bright scarlet winter berries)
        draw_set_color(make_color_rgb(220, 20, 30));
        draw_circle(_cx - 4, _cy - 2, 3.5, false);
        draw_circle(_cx + 4, _cy - 2, 3.5, false);
        draw_circle(_cx, _cy + 3, 3.5, false);
        // Frosty glints
        draw_set_color(c_white);
        draw_circle(_cx - 5, _cy - 3, 1, false);
        draw_circle(_cx + 3, _cy - 3, 1, false);
        draw_circle(_cx - 1, _cy + 2, 1, false);
        break;
        
    case "winter_02": // St. John's Wort (Golden star petals)
        draw_set_color(make_color_rgb(255, 215, 40));
        for (var s = 0; s < 5; s++) {
            var _sang = s * 72;
            draw_line_width(_cx, _cy, _cx + lengthdir_x(8, _sang), _cy + lengthdir_y(8, _sang), 3);
        }
        draw_set_color(make_color_rgb(255, 240, 100));
        draw_circle(_cx, _cy, 3, false);
        break;
        
    case "winter_03": // Chaga Fungus (Charcoal bracket conk with amber mycelium)
        draw_set_color(make_color_rgb(55, 45, 40));
        draw_ellipse(_cx - 9, _cy - 5, _cx + 9, _cy + 5, false);
        draw_set_color(make_color_rgb(215, 140, 35));
        draw_line_width(_cx - 6, _cy, _cx + 5, _cy, 2);
        break;
        
    case "winter_04": // Snowdrops (Drooping white frost bell with emerald tip)
        draw_set_color(make_color_rgb(90, 190, 100));
        draw_line_width(_cx, _cy - 8, _cx, _cy, 2);
        draw_set_color(c_white);
        draw_circle(_cx - 3, _cy + 4, 3.5, false);
        draw_circle(_cx + 3, _cy + 4, 3.5, false);
        draw_circle(_cx, _cy + 6, 4, false);
        draw_set_color(make_color_rgb(90, 190, 100));
        draw_circle(_cx, _cy + 7, 1.5, false);
        break;

    // -------------------------------------------------------------
    // SUMMER FLORA
    // -------------------------------------------------------------
    case "summer_01": // Ghost Plant (Indian Pipe nodding translucent bell)
        draw_set_alpha(0.85);
        draw_set_color(make_color_rgb(240, 248, 255));
        draw_circle(_cx, _cy + 2, 5.5, false);
        draw_set_alpha(1.0);
        break;
        
    case "summer_02": // Lavender (Purple aromatic spikes)
        draw_set_color(make_color_rgb(160, 105, 225));
        draw_circle(_cx - 4, _cy - 8, 3, false);
        draw_circle(_cx, _cy - 12, 3, false);
        draw_circle(_cx + 4, _cy - 8, 3, false);
        draw_circle(_cx - 2, _cy - 4, 3, false);
        draw_circle(_cx + 2, _cy - 4, 3, false);
        break;
        
    case "summer_03": // Marigold (Fiery orange-gold pom-pom)
        draw_set_color(make_color_rgb(255, 120, 15));
        draw_circle(_cx, _cy, 7, false);
        draw_set_color(make_color_rgb(255, 205, 20));
        draw_circle(_cx, _cy, 4, false);
        break;
        
    case "summer_04": // Sunflower (Radiant golden ray disc)
        draw_set_color(make_color_rgb(255, 210, 20));
        for (var f = 0; f < 8; f++) {
            var _fang = f * 45;
            draw_line_width(_cx, _cy, _cx + lengthdir_x(9, _fang), _cy + lengthdir_y(9, _fang), 3);
        }
        draw_set_color(make_color_rgb(90, 50, 20));
        draw_circle(_cx, _cy, 4.5, false);
        break;
        
    // -------------------------------------------------------------
    // SPRING FLORA (Enhanced)
    // -------------------------------------------------------------
    case "spring_01": // Common Daisy
        draw_set_color(c_white);
        draw_circle(_cx - 4, _cy, 3, false);
        draw_circle(_cx + 4, _cy, 3, false);
        draw_circle(_cx, _cy - 4, 3, false);
        draw_circle(_cx, _cy + 4, 3, false);
        draw_set_color(make_color_rgb(255, 215, 0));
        draw_circle(_cx, _cy, 3, false);
        break;
        
    case "spring_02": // Primrose
        draw_set_color(make_color_rgb(255, 250, 160));
        draw_circle(_cx, _cy, 6, false);
        draw_set_color(make_color_rgb(255, 180, 20));
        draw_circle(_cx, _cy, 2.5, false);
        break;
        
    case "spring_03": // Wood Anemone
        draw_set_color(make_color_rgb(250, 240, 248));
        draw_circle(_cx, _cy, 6, false);
        draw_set_color(make_color_rgb(180, 220, 140));
        draw_circle(_cx, _cy, 2.5, false);
        break;
        
    case "spring_04": // Ginkgo Biloba
        draw_set_color(make_color_rgb(120, 200, 70));
        draw_circle(_cx - 4, _cy - 2, 4, false);
        draw_circle(_cx + 4, _cy - 2, 4, false);
        break;
}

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
    var _text = is_discovered ? (_is_samp ? ("✓ Logged " + plant_name) : ("[E] Sample " + plant_name)) : ("[E] Inspect " + plant_name);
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