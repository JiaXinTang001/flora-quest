// 1. NEW: Prof. Gale Luminous - a floating wind spirit (spr_npc_spirit, 4-frame hair sway)
var _float = -10 + sin(bob_timer * 1.2) * 5;                 // hovers above the ground
var _frame = floor(bob_timer * 2) mod 4;
var _xs = (face_dir == 3) ? -npc_scale : npc_scale;          // faces the player
var _pulse = 0.5 + 0.5 * sin(bob_timer * 2.5);

// soft shadow on the ground
draw_set_alpha(0.22 - 0.06 * _pulse);
draw_set_color(c_black);
draw_ellipse(x - 32, y - 7, x + 32, y + 7, false);

// soft blue aura (normal blend so she stays visible on snow) - stronger while talking
draw_set_alpha((is_talking ? 0.26 : 0.14) + 0.06 * _pulse);
draw_set_color(make_color_rgb(70, 140, 220));
draw_ellipse(x - 62, y - 185 + _float, x + 62, y - 8 + _float, false);
draw_set_alpha(1.0);

draw_sprite_ext(spr_npc_spirit, _frame, x, y + _float, _xs, npc_scale, 0, c_white, 1.0);
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_npc_spirit, _frame, x, y + _float, _xs, npc_scale, 0, c_white, 0.12 + 0.10 * _pulse);
gpu_set_blendmode(bm_normal);

// 2. Animated Scholarly Speech Bubble when near
if (speech_bubble_alpha > 0.05 && (!variable_global_exists("exam_active") || !global.exam_active)) {
    var _sy = y - 230 + sin(bob_timer * 0.9) * 2; // CHANGE: raised for bigger NPC
    var _bubble_msg = (variable_global_exists("season_exam_ready") && global.season_exam_ready) ? "Greetings Botanist! Ready for evaluation?" : ((variable_global_exists("game_complete") && global.game_complete) ? "Where shall we go, Master Botanist?" : "Survey the wild flora & record in your Journal [J]!");
    var _bw = string_width(_bubble_msg) + 16;
    var _bh = 22;
    
    // Bubble shadow
    draw_set_alpha(speech_bubble_alpha * 0.3);
    draw_set_color(c_black);
    draw_roundrect(x - (_bw / 2) + 2, _sy - (_bh / 2) + 2, x + (_bw / 2) + 2, _sy + (_bh / 2) + 2, false);
    
    // Parchment bubble body
    draw_set_alpha(speech_bubble_alpha * 0.94);
    draw_set_color(make_color_rgb(255, 252, 242));
    draw_roundrect(x - (_bw / 2), _sy - (_bh / 2), x + (_bw / 2), _sy + (_bh / 2), false);
    
    // Gold scholarly border
    draw_set_alpha(speech_bubble_alpha);
    draw_set_color(make_color_rgb(195, 155, 55));
    draw_roundrect(x - (_bw / 2), _sy - (_bh / 2), x + (_bw / 2), _sy + (_bh / 2), true);
    
    // Speech bubble triangle tail pointing down to Professor
    draw_set_color(make_color_rgb(255, 252, 242));
    draw_triangle(x - 4, _sy + (_bh / 2), x + 4, _sy + (_bh / 2), x, _sy + (_bh / 2) + 5, false);
    draw_set_color(make_color_rgb(195, 155, 55));
    draw_line(x - 4, _sy + (_bh / 2), x, _sy + (_bh / 2) + 5);
    draw_line(x + 4, _sy + (_bh / 2), x, _sy + (_bh / 2) + 5);
    
    // Speech text
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(make_color_rgb(25, 20, 15));
    draw_text(x, _sy, _bubble_msg);
    draw_set_alpha(1.0);
}

// 5. Quest Exclamation Marker [!] (Active when player is eligible for the Exam)
if (variable_global_exists("season_exam_ready") && global.season_exam_ready) {
    var _my = y - 212 + sin(bob_timer) * 4; // CHANGE: raised for bigger NPC
    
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
    var _py = y - 196 + sin(bob_timer * 0.8) * 2; // CHANGE: raised for bigger NPC
    var _prompt_text = (variable_global_exists("season_exam_ready") && global.season_exam_ready) ? "[E] Take Botanical Exam" : ((variable_global_exists("game_complete") && global.game_complete) ? "[E] Travel / Answer Questions" : "[E] Talk to Prof. Gale Luminous");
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