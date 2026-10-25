// Draw the book on the ground/table
draw_self();

// Draw interaction prompt floating above it
if (show_prompt) {
    var _prompt_y = y - sprite_height - 10 + sin(current_time * 0.005) * 2;
    
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    // Background tag
    draw_set_color(c_black);
    draw_roundrect(x - 30, _prompt_y - 8, x + 30, _prompt_y + 8, false);
    
    // Prompt text
    draw_set_color(c_yellow);
    draw_text(x, _prompt_y, "[E] Take Journal");
    
    // Reset draw defaults
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}