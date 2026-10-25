// Ensure global progression variables are ready before drawing
if (!variable_global_exists("player_exp") || !variable_global_exists("exp_needed")) exit;

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

// -------------------------------------------------------------
// 1. TOP-LEFT PROGRESSION HUD
// -------------------------------------------------------------
display_exp = lerp(display_exp, global.player_exp, 0.15);

var _fill_ratio = clamp(display_exp / max(global.exp_needed, 1), 0, 1);
var _fill_width = bar_w * _fill_ratio;

// Level & Season Header
draw_set_halign(fa_left);
draw_set_valign(fa_bottom);
draw_set_color(c_white);

var _s_idx = variable_global_exists("current_season") ? clamp(global.current_season - 1, 0, 3) : 0;
var _s_names = variable_global_exists("season_names") ? global.season_names : ["Spring", "Summer", "Autumn", "Winter"];
var _s_name = _s_names[_s_idx];

draw_text(bar_x, bar_y - 4, "LV " + string(global.player_level) + "  •  " + _s_name + " Season");

// Outer Shadow
draw_set_color(c_black);
draw_rectangle(bar_x - 2, bar_y - 2, bar_x + bar_w + 2, bar_y + bar_h + 2, false);

// Empty Track
draw_set_color(make_color_rgb(35, 35, 35));
draw_rectangle(bar_x, bar_y, bar_x + bar_w, bar_y + bar_h, false);

// Green EXP Fill
if (_fill_width > 0) {
    draw_set_color(make_color_rgb(86, 178, 88));
    draw_rectangle(bar_x, bar_y, bar_x + _fill_width, bar_y + bar_h, false);
}

// EXP Text centered in bar
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white);
var _exp_text = string(floor(display_exp)) + " / " + string(global.exp_needed) + " EXP";
draw_text(bar_x + (bar_w / 2), bar_y + (bar_h / 2), _exp_text);

// Controls Reminder
if (instance_exists(Obj_player) && Obj_player.has_journal) {
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(make_color_rgb(200, 220, 200));
    draw_text(bar_x, bar_y + bar_h + 6, "[J] Journal  |  [Shift] Sprint");
}

// -------------------------------------------------------------
// 2. DISCOVERY NOTIFICATION POPUP
// -------------------------------------------------------------
if (variable_global_exists("toast_timer") && global.toast_timer > 0) {
    global.toast_timer -= 1;
    
    var _toast_alpha = min(global.toast_timer / 30, 1.0);
    var _tx = _gw / 2;
    var _ty = 40;
    var _msg = "🌿 NEW FLORA LOGGED: " + string_upper(global.last_discovered_plant);
    var _tw = string_width(_msg) + 32;
    var _th = 32;
    
    draw_set_alpha(_toast_alpha * 0.85);
    draw_set_color(make_color_rgb(20, 28, 20));
    draw_roundrect(_tx - (_tw / 2), _ty - (_th / 2), _tx + (_tw / 2), _ty + (_th / 2), false);
    
    draw_set_alpha(_toast_alpha);
    draw_set_color(make_color_rgb(255, 215, 0));
    draw_roundrect(_tx - (_tw / 2), _ty - (_th / 2), _tx + (_tw / 2), _ty + (_th / 2), true);
    
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    draw_text(_tx, _ty, _msg);
    draw_set_alpha(1.0);
}

// -------------------------------------------------------------
// 3. FULLSCREEN VINTAGE BOTANICAL JOURNAL OVERLAY
// -------------------------------------------------------------
if (variable_global_exists("journal_open") && global.journal_open) {
    // Page flipping input
    if (keyboard_check_pressed(ord("A")) || keyboard_check_pressed(vk_left)) {
        journal_page = max(0, journal_page - 1);
    }
    if (keyboard_check_pressed(ord("D")) || keyboard_check_pressed(vk_right)) {
        journal_page = min(3, journal_page + 1);
    }
    
    // Dim background
    draw_set_alpha(0.72);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _gw, _gh, false);
    draw_set_alpha(1.0);
    
    // Center book sprite
    var _cx = _gw / 2;
    var _cy = _gh / 2;
    var _spr = book_sprites[journal_page];
    
    draw_sprite_ext(_spr, 0, _cx, _cy, 1.8, 1.8, 0, c_white, 1.0);
    
    // Journal text formatting
    var _page_flora = catalogs[journal_page];
    var _current_season_title = _s_names[journal_page];
    
    // Header
    draw_set_halign(fa_center);
    draw_set_valign(fa_top);
    draw_set_color(make_color_rgb(50, 30, 20)); // Antique dark sepia ink
    
    // Left Page Title
    draw_text(_cx - 130, _cy - 140, "BOTANICAL HERBARIUM");
    draw_set_color(make_color_rgb(100, 70, 50));
    draw_text(_cx - 130, _cy - 120, "Volume " + string(journal_page + 1) + " • " + _current_season_title);
    
    // Right Page Title
    draw_set_color(make_color_rgb(50, 30, 20));
    draw_text(_cx + 130, _cy - 140, "FIELD SPECIMENS");
    draw_set_color(make_color_rgb(100, 70, 50));
    draw_text(_cx + 130, _cy - 120, "Observation Notes");
    
    // Draw 4 Flora entries (Entries 0 & 1 on Left Page, Entries 2 & 3 on Right Page)
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    
    for (var i = 0; i < array_length(_page_flora); i++) {
        var _p = _page_flora[i];
        var _is_found = (ds_list_find_index(global.herbarium_discovered, _p.id) != -1);
        
        var _ex = (i < 2) ? (_cx - 235) : (_cx + 35);
        var _ey = (i % 2 == 0) ? (_cy - 85) : (_cy + 25);
        var _wrap_w = 195;
        
        if (_is_found) {
            draw_set_color(make_color_rgb(45, 95, 45)); // Forest green
            draw_text(_ex, _ey, "✓ " + _p.name);
            
            draw_set_color(make_color_rgb(110, 80, 50)); // Italic-style brown
            draw_text(_ex, _ey + 16, "(" + _p.latin + ")");
            
            draw_set_color(make_color_rgb(50, 35, 25)); // Deep ink
            draw_text_ext(_ex, _ey + 34, _p.fact, 14, _wrap_w);
        } else {
            draw_set_color(make_color_rgb(130, 115, 100)); // Faded charcoal
            draw_text(_ex, _ey, "? ? ? Undiscovered Specimen");
            
            draw_set_color(make_color_rgb(150, 135, 120));
            draw_text_ext(_ex, _ey + 24, "Explore the wilds during " + _current_season_title + " to discover this flora.", 14, _wrap_w);
        }
    }
    
    // Bottom Controls Banner
    draw_set_halign(fa_center);
    draw_set_valign(fa_bottom);
    draw_set_color(c_white);
    draw_text(_cx, _gh - 20, "[A / ◄] Prev Season  |  [D / ►] Next Season  |  [J / Esc] Close Journal");
}

// Reset draw defaults
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1.0);