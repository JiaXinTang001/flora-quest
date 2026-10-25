// 1. Ground Shadow
draw_set_color(c_black);
draw_set_alpha(0.3);
draw_ellipse(x - 9, y - 2, x + 9, y + 3, false);
draw_set_alpha(1.0);

// 2. Scholar Robe & Body (tinted emerald botanical coat)
draw_sprite_ext(sprite_index, image_index, x, y, 1.0, 1.0, 0, make_color_rgb(45, 95, 65), 1.0);

// 3. Distinguished Botanist Velvet Hat & Golden Band
draw_set_color(make_color_rgb(25, 45, 30));
draw_ellipse(x - 7, y - 26, x + 7, y - 22, false);
draw_rectangle(x - 5, y - 32, x + 5, y - 25, false);
draw_set_color(make_color_rgb(225, 185, 45)); // Gold trim band
draw_line_width(x - 5, y - 25, x + 5, y - 25, 2);

// 4. Wooden Field Staff & Leather Specimen Satchel
draw_set_color(make_color_rgb(115, 75, 45));
draw_line_width(x + 9, y - 24, x + 10, y + 2, 2);
draw_set_color(make_color_rgb(225, 185, 45)); // Brass staff pommel
draw_circle(x + 9, y - 24, 2.5, false);

draw_set_color(make_color_rgb(130, 80, 40)); // Satchel
draw_roundrect(x - 8, y - 12, x - 2, y - 5, false);

// 5. Quest Exclamation Marker [!] (Active when player is eligible for the Exam)
if (variable_global_exists("season_exam_ready") && global.season_exam_ready) {
    var _my = y - 48 + sin(bob_timer) * 4;
    
    // Pulsing golden aura
    var _glow = 0.35 + sin(bob_timer * 1.5) * 0.15;
    draw_set_alpha(_glow);
    draw_set_color(make_color_rgb(255, 220, 80));
    draw_circle(x, _my, 13, false);
    
    // Circular dark gold parchment badge
    draw_set_alpha(0.92);
    draw_set_color(make_color_rgb(25, 24, 18));
    draw_circle(x, _my, 9, false);
    
    draw_set_alpha(1.0);
    draw_set_color(make_color_rgb(255, 215, 0));
    draw_circle(x, _my, 9, true);
    
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(make_color_rgb(255, 235, 100));
    draw_text_transformed(x, _my, "!", 1.2, 1.2, 0);
}

// 6. Proximity Interaction Prompt [E]
if (prompt_alpha > 0.05) {
    var _py = y - 40 + sin(bob_timer * 0.8) * 2;
    var _prompt_text = (variable_global_exists("season_exam_ready") && global.season_exam_ready) ? "[E] Take Botanical Exam" : "[E] Talk to Prof. Linnaeus";
    var _tw = string_width(_prompt_text) + 14;
    var _th = 18;
    
    draw_set_alpha(prompt_alpha * 0.88);
    draw_set_color(make_color_rgb(15, 20, 24));
    draw_roundrect(x - (_tw / 2), _py - (_th / 2), x + (_tw / 2), _py + (_th / 2), false);
    
    draw_set_alpha(prompt_alpha);
    if (variable_global_exists("season_exam_ready") && global.season_exam_ready) {
        draw_set_color(make_color_rgb(255, 215, 0)); // Gold for exam
    } else {
        draw_set_color(make_color_rgb(140, 210, 160)); // Botanical green
    }
    draw_roundrect(x - (_tw / 2), _py - (_th / 2), x + (_tw / 2), _py + (_th / 2), true);
    
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    draw_text(x, _py, _prompt_text);
}

// Reset draw defaults
draw_set_alpha(1.0);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);