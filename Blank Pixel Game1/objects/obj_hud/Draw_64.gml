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
// 0. ATMOSPHERIC SEASONAL WEATHER PARTICLES (Overworld)
// -------------------------------------------------------------
if (room == start_LV1) {
    for (var p = 0; p < particle_count; p++) {
        var _pt = weather_particles[p];
        var _p_col = c_white;
        
        // Seasonal motion & color palettes
        switch (_s_idx) {
            case 0: // Spring: Pastel cherry blossom petals & golden pollen
                _pt.x += cos(current_time * _pt.sway_spd + _pt.sway_offset) * 1.5 + 1.0;
                _pt.y += _pt.spd * 0.8;
                _p_col = (p % 2 == 0) ? make_color_rgb(255, 215, 225) : make_color_rgb(255, 245, 180);
                break;
                
            case 1: // Summer: Radiant sun motes & floating fireflies
                _pt.x += sin(current_time * _pt.sway_spd + _pt.sway_offset) * 0.9;
                _pt.y -= _pt.spd * 0.5; // Fireflies gently ascend
                _p_col = make_color_rgb(255, 230, 110);
                break;
                
            case 2: // Autumn: Swaying golden-red falling leaves
                _pt.x += sin(current_time * _pt.sway_spd + _pt.sway_offset) * 2.8 + 1.2;
                _pt.y += _pt.spd * 1.5;
                _p_col = (p % 3 == 0) ? make_color_rgb(215, 95, 35) : ((p % 3 == 1) ? make_color_rgb(180, 45, 30) : make_color_rgb(225, 165, 45));
                break;
                
            case 3: // Winter: Drifting crisp white snow crystals
                _pt.x += sin(current_time * _pt.sway_spd + _pt.sway_offset) * 1.1;
                _pt.y += _pt.spd * 1.3;
                _p_col = c_white;
                break;
        }
        
        // Wrap screen boundaries seamlessly
        if (_pt.y > _gh + 10) { _pt.y = -10; _pt.x = random(_gw); }
        else if (_pt.y < -10) { _pt.y = _gh + 10; _pt.x = random(_gw); }
        
        if (_pt.x > _gw + 10) { _pt.x = -10; }
        else if (_pt.x < -10) { _pt.x = _gw + 10; }
        
        // Pulsing alpha for fireflies in summer
        var _pulsing_alpha = _pt.alpha;
        if (_s_idx == 1) {
            _pulsing_alpha *= (0.4 + 0.6 * abs(sin(current_time * 0.004 + _pt.sway_offset)));
        }
        
        draw_set_alpha(_pulsing_alpha);
        draw_set_color(_p_col);
        draw_circle(_pt.x, _pt.y, _pt.size, false);
    }
    draw_set_alpha(1.0);

    // -------------------------------------------------------------
    // ATMOSPHERIC AMBIENT SEASON OVERLAY (Overworld Lighting)
    // -------------------------------------------------------------
    var _amb_color = c_white;
    var _amb_alpha = 0;
    
    switch (_s_idx) {
        case 0: // Spring: Fresh crisp morning light
            _amb_color = make_color_rgb(255, 255, 230);
            _amb_alpha = 0.04;
            break;
            
        case 1: // Summer: Warm sunny gold
            _amb_color = make_color_rgb(255, 240, 170);
            _amb_alpha = 0.07;
            break;
            
        case 2: // Autumn: Rich amber & golden-hour sunset glow
            _amb_color = make_color_rgb(235, 125, 40);
            _amb_alpha = 0.16;
            break;
            
        case 3: // Winter: Frosty silver-blue winter haze
            _amb_color = make_color_rgb(180, 220, 255);
            _amb_alpha = 0.18;
            break;
    }
    
    if (_amb_alpha > 0) {
        gpu_set_blendmode(bm_add);
        draw_set_alpha(_amb_alpha);
        draw_set_color(_amb_color);
        draw_rectangle(0, 0, _gw, _gh, false);
        gpu_set_blendmode(bm_normal);
        draw_set_alpha(1.0);
    }
    
    // In Winter: Frost vignette at screen corners
    if (_s_idx == 3) {
        draw_set_alpha(0.24);
        draw_set_color(make_color_rgb(215, 242, 255));
        draw_circle(0, 0, 130, false);
        draw_circle(_gw, 0, 130, false);
        draw_circle(0, _gh, 130, false);
        draw_circle(_gw, _gh, 130, false);
        draw_set_alpha(1.0);
    }
}

// -------------------------------------------------------------
// 1B. TOP-RIGHT BOTANICAL COMPASS & RADAR
// -------------------------------------------------------------
if (room == start_LV1 && instance_exists(Obj_player)) {
    var _comp_x = _gw - 60;
    var _comp_y = 60;
    var _comp_r = 28;
    
    var _nearest_unfound = noone;
    var _min_dist = 999999;
    
    with (obj_plant_parent) {
        if (!is_discovered) {
            var _d = point_distance(x, y, Obj_player.x, Obj_player.y);
            if (_d < _min_dist) {
                _min_dist = _d;
                _nearest_unfound = id;
            }
        }
    }
    
    // Outer Compass Rim & Dark Glass Dial
    draw_set_alpha(0.8);
    draw_set_color(make_color_rgb(25, 25, 25));
    draw_circle(_comp_x, _comp_y, _comp_r, false);
    
    draw_set_alpha(1.0);
    draw_set_color(make_color_rgb(215, 175, 75)); // Antiqued brass rim
    draw_circle(_comp_x, _comp_y, _comp_r, true);
    draw_circle(_comp_x, _comp_y, _comp_r - 2, true);
    
    // North Cardinal Mark
    draw_set_halign(fa_center);
    draw_set_valign(fa_bottom);
    draw_set_color(make_color_rgb(255, 215, 0));
    draw_text(_comp_x, _comp_y - _comp_r + 14, "N");
    
    if (_nearest_unfound != noone) {
        var _target_dir = point_direction(Obj_player.x, Obj_player.y, _nearest_unfound.x, _nearest_unfound.y);
        var _angle_diff = angle_difference(_target_dir, compass_angle);
        compass_angle += _angle_diff * 0.15;
        
        // Rotating Needle
        var _nx = _comp_x + lengthdir_x(_comp_r - 6, compass_angle);
        var _ny = _comp_y + lengthdir_y(_comp_r - 6, compass_angle);
        var _bx = _comp_x - lengthdir_x(6, compass_angle);
        var _by = _comp_y - lengthdir_y(6, compass_angle);
        
        draw_set_color(make_color_rgb(86, 195, 88)); // Emerald botanical needle
        draw_line_width(_bx, _by, _nx, _ny, 3);
        draw_circle(_nx, _ny, 3, false);
        
        // Center Pivot Pip
        draw_set_color(make_color_rgb(255, 215, 0));
        draw_circle(_comp_x, _comp_y, 4, false);
        
        // Distance readout badge below
        draw_set_valign(fa_top);
        var _meters = floor(_min_dist / 16);
        var _dist_text = "🌿 " + string(_meters) + "m";
        var _dtw = string_width(_dist_text) + 12;
        
        draw_set_alpha(0.75);
        draw_set_color(c_black);
        draw_roundrect(_comp_x - (_dtw / 2), _comp_y + _comp_r + 4, _comp_x + (_dtw / 2), _comp_y + _comp_r + 20, false);
        
        draw_set_alpha(1.0);
        draw_set_color(make_color_rgb(215, 240, 215));
        draw_text(_comp_x, _comp_y + _comp_r + 5, _dist_text);
    } else {
        // All nearby flora logged
        draw_set_valign(fa_top);
        draw_set_color(make_color_rgb(255, 215, 0));
        draw_circle(_comp_x, _comp_y, 4, false);
        draw_text(_comp_x, _comp_y + _comp_r + 5, "Flora ⭐");
    }
}

// -------------------------------------------------------------
// 1C. GRAND SEASON ARRIVAL BANNER
// -------------------------------------------------------------
if (variable_instance_exists(id, "season_banner_timer") && season_banner_timer > 0) {
    season_banner_timer -= 1;
    var _banner_alpha = clamp(season_banner_timer / 40, 0, 1.0);
    if (season_banner_timer > 190) {
        _banner_alpha = clamp((240 - season_banner_timer) / 30, 0, 1.0);
    }
    
    var _bx = _gw / 2;
    var _by = 100;
    var _bw = 520;
    var _bh = 48;
    
    // Shadow & dark parchment backdrop
    draw_set_alpha(_banner_alpha * 0.92);
    draw_set_color(make_color_rgb(18, 20, 26));
    draw_roundrect(_bx - (_bw / 2), _by - (_bh / 2), _bx + (_bw / 2), _by + (_bh / 2), false);
    
    // Golden ornate borders
    draw_set_alpha(_banner_alpha);
    draw_set_color(make_color_rgb(215, 175, 75)); // Antiqued gold
    draw_roundrect(_bx - (_bw / 2), _by - (_bh / 2), _bx + (_bw / 2), _by + (_bh / 2), true);
    draw_roundrect(_bx - (_bw / 2) + 2, _by - (_bh / 2) + 2, _bx + (_bw / 2) - 2, _by + (_bh / 2) - 2, true);
    
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(make_color_rgb(255, 235, 165));
    draw_text_transformed(_bx, _by, season_banner_text, 1.15, 1.15, 0);
    draw_set_alpha(1.0);
}

// -------------------------------------------------------------
// 2. DISCOVERY NOTIFICATION POPUP
// -------------------------------------------------------------
if (variable_global_exists("toast_timer") && global.toast_timer > 0) {
    global.toast_timer -= 1;
    
    var _toast_alpha = min(global.toast_timer / 30, 1.0);
    var _tx = _gw / 2;
    var _ty = 40;
    var _msg = global.last_discovered_plant;
    var _tw = string_width(_msg) + 32;
    var _th = 32;
    
    draw_set_alpha(_toast_alpha * 0.88);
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