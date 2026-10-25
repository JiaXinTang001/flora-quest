// 1. Floral/Fungal Feature Anchor Coordinates
var _cx = x;
var _cy = y - (sprite_height * 0.45);

// 2. Draw ground plant model according to the current level/season flora
var _season_idx = variable_global_exists("current_season") ? clamp(global.current_season - 1, 0, 3) : 0;

if (_season_idx == 0) {
    // Spring (Level 1): Draw original lush spring plant sprites
    draw_self();
} else {
    // Ground base shadow / foliage mound for summer, autumn, and winter
    draw_set_color(c_black);
    draw_set_alpha(0.25);
    draw_ellipse(_cx - 10, y - 2, _cx + 10, y + 4, false);
    draw_set_alpha(1.0);
}

// 3. Render distinctive seasonal species features on the in-world ground node
switch (plant_id) {
    // -------------------------------------------------------------
    // AUTUMN FLORA (Level 3)
    // -------------------------------------------------------------
    case "autumn_01": // Fly Agaric (Iconic red toadstool on woodland moss)
        // Forest moss & fallen needle bed
        draw_set_color(make_color_rgb(115, 80, 40));
        draw_ellipse(_cx - 8, y - 2, _cx + 8, y + 3, false);
        draw_set_color(make_color_rgb(90, 120, 50));
        draw_circle(_cx - 5, y - 1, 3, false);
        draw_circle(_cx + 4, y, 2.5, false);
        
        var _cap_r = 13;
        // White fungal stalk
        draw_set_color(make_color_rgb(245, 245, 235));
        draw_rectangle(_cx - 4, _cy - 2, _cx + 4, y - 1, false);
        // Stalk ring / veil
        draw_set_color(make_color_rgb(220, 220, 210));
        draw_line_width(_cx - 5, _cy + 4, _cx + 5, _cy + 4, 2);
        
        // Brilliant crimson dome cap
        draw_set_color(make_color_rgb(225, 30, 30));
        draw_circle(_cx, _cy - 2, _cap_r, false);
        draw_rectangle(_cx - _cap_r, _cy - 2, _cx + _cap_r, _cy + 3, false);
        
        // Iconic white spore patches
        draw_set_color(c_white);
        draw_circle(_cx, _cy - 8, 2.5, false);
        draw_circle(_cx - 6, _cy - 4, 2, false);
        draw_circle(_cx + 6, _cy - 4, 2, false);
        draw_circle(_cx - 3, _cy, 1.8, false);
        draw_circle(_cx + 4, _cy, 1.8, false);
        break;
        
    case "autumn_02": // Ghost Orchid (Ethereal white blooming epiphyte on bark)
        // Bark branch mount
        draw_set_color(make_color_rgb(85, 60, 45));
        draw_line_width(_cx - 12, y + 1, _cx + 12, y - 3, 5);
        // Aerial photosynthesizing green-silver roots
        draw_set_color(make_color_rgb(130, 160, 130));
        draw_line_width(_cx - 8, y, _cx - 10, y - 14, 2);
        draw_line_width(_cx + 5, y, _cx + 9, y - 12, 2);
        draw_line_width(_cx, y, _cx, _cy + 4, 2);
        
        // Ethereal white frog-legged blossom
        var _glow = abs(sin(current_time * 0.005)) * 0.4 + 0.6;
        draw_set_alpha(_glow);
        draw_set_color(make_color_rgb(235, 255, 245));
        draw_circle(_cx, _cy, 5, false);
        // Trailing ribbon spurs
        draw_line_width(_cx, _cy, _cx - 9, _cy + 13, 2.5);
        draw_line_width(_cx, _cy, _cx + 9, _cy + 13, 2.5);
        draw_line_width(_cx, _cy, _cx, _cy - 10, 2);
        draw_set_alpha(1.0);
        break;
        
    case "autumn_03": // Witch Hazel (Fiery golden spider ribbon shrub)
        // Spreading rustic woody twigs
        draw_set_color(make_color_rgb(100, 70, 45));
        draw_line_width(_cx, y, _cx, _cy + 5, 3);
        draw_line_width(_cx, _cy + 5, _cx - 8, _cy, 2);
        draw_line_width(_cx, _cy + 5, _cx + 8, _cy, 2);
        
        // Radiating fiery golden ribbon petals
        draw_set_color(make_color_rgb(255, 175, 20));
        for (var a = 0; a < 8; a++) {
            var _ang = a * 45 + sin(current_time * 0.003 + a) * 10;
            draw_line_width(_cx, _cy, _cx + lengthdir_x(12, _ang), _cy + lengthdir_y(12, _ang), 2.5);
        }
        draw_set_color(make_color_rgb(180, 40, 25));
        draw_circle(_cx, _cy, 3.5, false);
        break;
        
    case "autumn_04": // Goldenrod (Arching golden feather plumes)
        // Stems & autumn leaves
        draw_set_color(make_color_rgb(140, 130, 60));
        draw_line_width(_cx, y, _cx - 4, _cy, 2.5);
        draw_line_width(_cx, y, _cx + 4, _cy - 2, 2.5);
        
        // Dense golden florets
        draw_set_color(make_color_rgb(255, 215, 20));
        draw_circle(_cx - 4, _cy - 12, 4.5, false);
        draw_circle(_cx + 4, _cy - 14, 4.5, false);
        draw_circle(_cx - 8, _cy - 7, 4, false);
        draw_circle(_cx + 8, _cy - 8, 4, false);
        draw_circle(_cx, _cy - 4, 4, false);
        draw_circle(_cx, _cy, 3.5, false);
        break;

    // -------------------------------------------------------------
    // WINTER FLORA (Level 4)
    // -------------------------------------------------------------
    case "winter_01": // Holly Bush (Dense evergreen studded with scarlet berries)
        // Dark spiny holly leaves
        draw_set_color(make_color_rgb(30, 75, 45));
        draw_circle(_cx - 8, _cy + 2, 7, false);
        draw_circle(_cx + 8, _cy + 2, 7, false);
        draw_circle(_cx, _cy - 7, 7, false);
        draw_circle(_cx, _cy + 4, 8, false);
        
        // Cluster of glossy scarlet winter berries
        draw_set_color(make_color_rgb(225, 25, 30));
        draw_circle(_cx - 4, _cy - 2, 4, false);
        draw_circle(_cx + 4, _cy - 2, 4, false);
        draw_circle(_cx, _cy + 4, 4, false);
        draw_circle(_cx - 2, _cy + 2, 3.5, false);
        draw_circle(_cx + 2, _cy - 5, 3.5, false);
        
        // Shimmering white glints
        draw_set_color(c_white);
        draw_circle(_cx - 5, _cy - 3, 1.2, false);
        draw_circle(_cx + 3, _cy - 3, 1.2, false);
        draw_circle(_cx - 1, _cy + 3, 1.2, false);
        break;
        
    case "winter_02": // St. John's Wort (Golden star petals)
        draw_set_color(make_color_rgb(70, 110, 60));
        draw_line_width(_cx, y, _cx, _cy, 2.5);
        draw_set_color(make_color_rgb(255, 215, 35));
        for (var s = 0; s < 5; s++) {
            var _sang = s * 72;
            draw_line_width(_cx, _cy, _cx + lengthdir_x(10, _sang), _cy + lengthdir_y(10, _sang), 3.5);
        }
        draw_set_color(make_color_rgb(255, 245, 120));
        draw_circle(_cx, _cy, 4, false);
        break;
        
    case "winter_03": // Chaga Fungus (Charcoal cracked conk on birch wood)
        // Weathered birch trunk section
        draw_set_color(make_color_rgb(220, 220, 215));
        draw_rectangle(_cx - 14, _cy - 12, _cx - 4, y, false);
        draw_set_color(make_color_rgb(60, 55, 50));
        draw_line_width(_cx - 14, _cy - 4, _cx - 6, _cy - 4, 2);
        draw_line_width(_cx - 14, _cy + 5, _cx - 5, _cy + 5, 2);
        
        // Rugged charcoal black conk
        draw_set_color(make_color_rgb(45, 40, 35));
        draw_ellipse(_cx - 5, _cy - 10, _cx + 12, _cy + 8, false);
        draw_set_color(make_color_rgb(215, 135, 30)); // Golden-amber inner mycelium
        draw_line_width(_cx, _cy - 4, _cx + 8, _cy - 2, 2.5);
        draw_line_width(_cx - 1, _cy + 2, _cx + 7, _cy + 4, 2);
        break;
        
    case "winter_04": // Snowdrops (White frost bell nodding through snow mound)
        // Snow mound base
        draw_set_color(make_color_rgb(240, 248, 255));
        draw_ellipse(_cx - 9, y - 3, _cx + 9, y + 3, false);
        // Slender green stalks
        draw_set_color(make_color_rgb(85, 180, 95));
        draw_line_width(_cx, y, _cx - 3, _cy - 6, 2);
        draw_line_width(_cx - 3, _cy - 6, _cx, _cy, 2);
        
        // Drooping white frost bell
        draw_set_color(c_white);
        draw_circle(_cx - 4, _cy + 4, 4, false);
        draw_circle(_cx + 4, _cy + 4, 4, false);
        draw_circle(_cx, _cy + 7, 4.5, false);
        draw_set_color(make_color_rgb(85, 190, 100)); // Emerald tip
        draw_circle(_cx, _cy + 9, 2, false);
        break;

    // -------------------------------------------------------------
    // SUMMER FLORA (Level 2)
    // -------------------------------------------------------------
    case "summer_01": // Ghost Plant (Indian Pipe translucent drooping bells)
        draw_set_color(make_color_rgb(110, 95, 80));
        draw_ellipse(_cx - 7, y - 2, _cx + 7, y + 2, false);
        
        draw_set_alpha(0.88);
        draw_set_color(make_color_rgb(238, 246, 255));
        draw_line_width(_cx - 3, y, _cx - 3, _cy - 2, 2.5);
        draw_line_width(_cx + 3, y, _cx + 3, _cy, 2.5);
        draw_circle(_cx - 4, _cy + 4, 6, false);
        draw_circle(_cx + 4, _cy + 5, 5.5, false);
        draw_set_alpha(1.0);
        break;
        
    case "summer_02": // Lavender (Purple aromatic flower spires)
        draw_set_color(make_color_rgb(75, 115, 85));
        draw_ellipse(_cx - 9, _cy + 3, _cx + 9, y, false);
        
        draw_set_color(make_color_rgb(160, 100, 225));
        draw_line_width(_cx - 5, _cy + 4, _cx - 5, _cy - 12, 3);
        draw_line_width(_cx, _cy + 4, _cx, _cy - 16, 3.5);
        draw_line_width(_cx + 5, _cy + 4, _cx + 5, _cy - 11, 3);
        draw_circle(_cx - 5, _cy - 14, 3, false);
        draw_circle(_cx, _cy - 18, 3.5, false);
        draw_circle(_cx + 5, _cy - 13, 3, false);
        break;
        
    case "summer_03": // Marigold (Fiery orange-gold pom-pom flower head)
        draw_set_color(make_color_rgb(65, 120, 60));
        draw_line_width(_cx, y, _cx, _cy + 3, 3);
        draw_set_color(make_color_rgb(255, 110, 10)); // Cadmium orange
        draw_circle(_cx, _cy, 9, false);
        draw_set_color(make_color_rgb(255, 195, 20)); // Golden center
        draw_circle(_cx, _cy, 5, false);
        break;
        
    case "summer_04": // Sunflower (Radiant golden sun flower on tall stalk)
        draw_set_color(make_color_rgb(70, 130, 50));
        draw_line_width(_cx, y, _cx, _cy + 4, 4);
        draw_set_color(make_color_rgb(255, 205, 20)); // Ray florets
        for (var f = 0; f < 10; f++) {
            var _fang = f * 36;
            draw_line_width(_cx, _cy, _cx + lengthdir_x(12, _fang), _cy + lengthdir_y(12, _fang), 3.5);
        }
        draw_set_color(make_color_rgb(85, 45, 20)); // Dark seed disc
        draw_circle(_cx, _cy, 5.5, false);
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