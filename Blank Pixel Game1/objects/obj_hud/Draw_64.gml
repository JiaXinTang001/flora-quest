// Ensure global progression variables are ready before drawing
if (!variable_global_exists("player_exp") || !variable_global_exists("exp_needed")) exit;

// 1. Smoothly interpolate the visual bar fill toward actual EXP
display_exp = lerp(display_exp, global.player_exp, 0.15);

// Calculate fill percentage (clamped between 0 and 1)
var _fill_ratio = clamp(display_exp / max(global.exp_needed, 1), 0, 1);
var _fill_width = bar_w * _fill_ratio;

// 2. Draw Bar Outer Border / Shadow
draw_set_color(c_black);
draw_rectangle(bar_x - 2, bar_y - 2, bar_x + bar_w + 2, bar_y + bar_h + 2, false);

// 3. Draw Bar Empty Background
draw_set_color(make_color_rgb(45, 45, 45)); // Dark charcoal gray
draw_rectangle(bar_x, bar_y, bar_x + bar_w, bar_y + bar_h, false);

// 4. Draw Filled Progress Bar
if (_fill_width > 0) {
    draw_set_color(make_color_rgb(86, 178, 88)); // Botanical leafy green
    draw_rectangle(bar_x, bar_y, bar_x + _fill_width, bar_y + bar_h, false);
}

// 5. Draw Level Badge and Values
draw_set_halign(fa_left);
draw_set_valign(fa_bottom);
draw_set_color(c_white);

// Level text above the bar
draw_text(bar_x, bar_y - 4, "LV " + string(global.player_level));

// EXP numbers centered inside the bar
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white);

var _exp_text = string(floor(display_exp)) + " / " + string(global.exp_needed);
draw_text(bar_x + (bar_w / 2), bar_y + (bar_h / 2), _exp_text);

// Reset draw defaults
draw_set_halign(fa_left);
draw_set_valign(fa_top);