// 1. Draw base water sprite (with dynamic seasonal water blend)
draw_self();

// 2. Winter Frozen Lake Ice Fractures & Crystalline Sheen
if (variable_global_exists("current_season") && global.current_season == 4) {
    var _pulse = 0.35 + sin(current_time * 0.002 + x * 0.1) * 0.12;
    draw_set_alpha(_pulse);
    draw_set_color(make_color_rgb(235, 250, 255)); // Frost crystal diamond white
    
    // Primary ice fracture lines across each water block
    draw_line_width(x + 120, y + 80, x + 240, y + 180, 2);
    draw_line_width(x + 240, y + 180, x + 350, y + 130, 2);
    draw_line_width(x + 350, y + 130, x + 420, y + 210, 1.5);
    
    draw_line_width(x + 550, y + 140, x + 680, y + 260, 2);
    draw_line_width(x + 680, y + 260, x + 810, y + 190, 2);
    
    // Shimmering ice sparkle glints
    draw_circle(x + 240, y + 180, 4, false);
    draw_circle(x + 680, y + 260, 4, false);
    draw_circle(x + 450, y + 90, 3, false);
    
    // Reset draw defaults
    draw_set_alpha(1.0);
    draw_set_color(c_white);
}
