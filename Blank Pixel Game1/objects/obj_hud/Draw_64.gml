// Ensure global progression variables are ready before drawing
if (!variable_global_exists("player_exp") || !variable_global_exists("exp_needed")) exit;
if (room == rm_intro_cutscene) exit; // NEW: hidden while the ending video / certificate is shown

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

// CHANGE: weather + season tint are drawn first so the HUD stays readable on top of them
var _s_idx = variable_global_exists("current_season") ? clamp(global.current_season - 1, 0, 3) : 0;

// -------------------------------------------------------------
// 0. ATMOSPHERIC SEASONAL WEATHER PARTICLES
// CHANGE: every season now has its own weather:
// Spring = drifting pink petals, Summer = floating golden pollen,
// Autumn = falling orange/red leaves, Winter = snowfall.
// -------------------------------------------------------------
if (room == start_LV1) {
    var _wcounts = [24, 30, 40, particle_count];
    var _wcount = _wcounts[_s_idx];
    var _leaf_cols = [make_color_rgb(215, 85, 30), make_color_rgb(240, 165, 40), make_color_rgb(165, 55, 25)];
    for (var p = 0; p < _wcount; p++) {
        var _pt = weather_particles[p];
        _pt.rot += _pt.rot_spd;

        switch (_s_idx) {
            case 0: // Spring petals: slow diagonal drift
                _pt.x += 0.6 + sin(current_time * _pt.sway_spd + _pt.sway_offset) * 0.8;
                _pt.y += _pt.spd * 0.55;
                break;
            case 1: // Summer pollen: gentle upward float
                _pt.x += sin(current_time * _pt.sway_spd * 0.5 + _pt.sway_offset) * 0.5;
                _pt.y -= _pt.spd * 0.35;
                break;
            case 2: // Autumn leaves: sway and tumble down
                _pt.x += sin(current_time * _pt.sway_spd + _pt.sway_offset) * 1.6 + 0.4;
                _pt.y += _pt.spd * 0.9;
                break;
            case 3: // Winter snow
                _pt.x += sin(current_time * _pt.sway_spd + _pt.sway_offset) * 1.1;
                _pt.y += _pt.spd * 1.3;
                break;
        }

        // Wrap screen boundaries seamlessly
        if (_pt.y > _gh + 10) { _pt.y = -10; _pt.x = random(_gw); }
        else if (_pt.y < -10) { _pt.y = _gh + 10; _pt.x = random(_gw); }
        if (_pt.x > _gw + 10) { _pt.x = -10; }
        else if (_pt.x < -10) { _pt.x = _gw + 10; }

        switch (_s_idx) {
            case 0:
                draw_set_alpha(_pt.alpha);
                draw_set_color(make_color_rgb(255, 190, 215));
                var _px1 = _pt.x + lengthdir_x(_pt.size + 1, _pt.rot), _py1 = _pt.y + lengthdir_y(_pt.size + 1, _pt.rot);
                var _px2 = _pt.x - lengthdir_x(_pt.size + 1, _pt.rot), _py2 = _pt.y - lengthdir_y(_pt.size + 1, _pt.rot);
                draw_line_width(_px1, _py1, _px2, _py2, _pt.size);
                break;
            case 1:
                draw_set_alpha(_pt.alpha * (0.5 + 0.5 * sin(current_time * 0.004 + _pt.sway_offset)));
                draw_set_color(make_color_rgb(255, 235, 120));
                draw_circle(_pt.x, _pt.y, _pt.size * 0.6, false);
                break;
            case 2:
                draw_set_alpha(0.9);
                draw_set_color(_leaf_cols[_pt.col_idx mod 3]);
                var _ls = _pt.size + 3;
                var _ax = _pt.x + lengthdir_x(_ls, _pt.rot),        _ay = _pt.y + lengthdir_y(_ls, _pt.rot);
                var _bx2 = _pt.x + lengthdir_x(_ls * 0.5, _pt.rot + 90), _by2 = _pt.y + lengthdir_y(_ls * 0.5, _pt.rot + 90);
                var _cx2 = _pt.x - lengthdir_x(_ls, _pt.rot),       _cy2 = _pt.y - lengthdir_y(_ls, _pt.rot);
                var _dx2 = _pt.x - lengthdir_x(_ls * 0.5, _pt.rot + 90), _dy2 = _pt.y - lengthdir_y(_ls * 0.5, _pt.rot + 90);
                draw_triangle(_ax, _ay, _bx2, _by2, _cx2, _cy2, false);
                draw_triangle(_ax, _ay, _dx2, _dy2, _cx2, _cy2, false);
                break;
            case 3:
                draw_set_alpha(_pt.alpha);
                draw_set_color(c_white);
                draw_circle(_pt.x, _pt.y, _pt.size, false);
                break;
        }
    }
    draw_set_alpha(1.0);
}

// -------------------------------------------------------------
// ATMOSPHERIC AMBIENT SEASON OVERLAY (Overworld Lighting)
// -------------------------------------------------------------
var _amb_color = c_white;
var _amb_alpha = 0;

switch (_s_idx) {
    case 0: // Spring (Level 1): Clear, pristine, bright daylight
        _amb_alpha = 0.0;
        break;
        
    case 1: // Summer: Warm sunny gold
        _amb_color = make_color_rgb(255, 240, 170);
        _amb_alpha = 0.05;
        break;
        
    case 2: // Autumn: Rich amber sunset glow
        _amb_color = make_color_rgb(235, 125, 40);
        _amb_alpha = 0.12;
        break;
        
    case 3: // Winter: Frosty silver-blue winter haze
        _amb_color = make_color_rgb(180, 220, 255);
        _amb_alpha = 0.16;
        break;
}

if (room == start_LV1) {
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
// 1. TOP-LEFT PROGRESSION HUD
// -------------------------------------------------------------
display_exp = lerp(display_exp, global.player_exp, 0.15);

var _fill_ratio = clamp(display_exp / max(global.exp_needed, 1), 0, 1);
var _fill_width = bar_w * _fill_ratio;

// NEW: dark backing panel so the HUD text stays readable on snow / bright ground
draw_set_alpha(0.55);
draw_set_color(c_black);
draw_roundrect(bar_x - 10, bar_y - 26, bar_x + 340, bar_y + bar_h + 28, false);
draw_set_alpha(1.0);

// Level & Season Header
draw_set_halign(fa_left);
draw_set_valign(fa_bottom);
draw_set_color(c_white);

var _s_names = variable_global_exists("season_names") ? global.season_names : ["Spring", "Summer", "Autumn", "Winter"];
var _s_name = _s_names[_s_idx];

var _master = variable_global_exists("game_complete") && global.game_complete;
draw_text(bar_x, bar_y - 4, "LV " + string(global.player_level) + "  -  " + (_master ? ("Master Botanist  -  " + _s_name) : (_s_name + " Season")));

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
if (_master) _exp_text = "All 4 seasons complete!";
draw_text(bar_x + (bar_w / 2), bar_y + (bar_h / 2), _exp_text);

// Controls Reminder
if (instance_exists(Obj_player)) {
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(make_color_rgb(200, 220, 200));
    draw_text(bar_x, bar_y + bar_h + 6, (room == start_LV1) ? "[J] Journal  |  [M] Map  |  [Shift] Sprint" : "[J] Journal  |  [Shift] Sprint");
}

// -------------------------------------------------------------
// 1A. Full map [M]  (CHANGE: the separate minimap box was removed; Home / Professor /
// You markers are now shown inside the original compass radar below)
// -------------------------------------------------------------
var _map_block = (variable_global_exists("game_paused") && global.game_paused)
    || (variable_global_exists("journal_open") && global.journal_open)
              || (variable_global_exists("journal_auto_active") && global.journal_auto_active)
              || (variable_global_exists("exam_active") && global.exam_active)
              || global.prof_menu != 0;
if (room == start_LV1 && instance_exists(Obj_player)) {
    if (!_map_block && keyboard_check_pressed(ord("M"))) map_open = !map_open;
    if (_map_block) map_open = false;
} else {
    map_open = false;
}

// -------------------------------------------------------------
// 1B. TOP-RIGHT BOTANICAL COMPASS & RADAR
// -------------------------------------------------------------
if (room == start_LV1 && instance_exists(Obj_player)) {
    // CHANGE: compass back in its original top-right spot, slightly larger so it can act as a radar
    var _comp_x = _gw - 72;
    var _comp_y = 72;
    var _comp_r = 44;
    
    var _is_pointing_npc = false;
    var _nearest_unfound = noone;
    var _min_dist = 999999;
    
    // Priority: If season survey exam is ready, compass points directly to Professor Gale Luminous!
    if (variable_global_exists("season_exam_ready") && global.season_exam_ready && instance_exists(obj_person)) {
        _nearest_unfound = instance_find(obj_person, 0);
        _min_dist = point_distance(Obj_player.x, Obj_player.y, _nearest_unfound.x, _nearest_unfound.y);
        _is_pointing_npc = true;
    } else {
        with (obj_plant_parent) {
            if (!is_discovered) {
                var _d = point_distance(x, y, Obj_player.x, Obj_player.y);
                if (_d < _min_dist) {
                    _min_dist = _d;
                    _nearest_unfound = id;
                }
            }
        }
    }
    
    // Outer Compass Rim & Dark Glass Dial
    draw_set_alpha(0.8);
    draw_set_color(make_color_rgb(25, 25, 25));
    draw_circle(_comp_x, _comp_y, _comp_r, false);
    
    draw_set_alpha(1.0);
    draw_set_color(_is_pointing_npc ? make_color_rgb(255, 215, 0) : make_color_rgb(215, 175, 75)); // Golden rim for exam
    draw_circle(_comp_x, _comp_y, _comp_r, true);
    draw_circle(_comp_x, _comp_y, _comp_r - 2, true);
    
    // North Cardinal Mark
    draw_set_halign(fa_center);
    draw_set_valign(fa_bottom);
    draw_set_color(make_color_rgb(255, 215, 0));
    draw_text(_comp_x, _comp_y - _comp_r + 14, "N");

    // NEW: radar dots inside the compass. Blue = Home, Gold = Professor (quest), Red centre = You
    var _rad_range = 2400;          // world pixels covered by the radar radius
    var _rad_r = _comp_r - 7;
    // NEW: nearby unfound plants glow as light dots on the compass radar
    var _glow = 0.45 + 0.35 * sin(current_time * 0.006);
    with (obj_plant_parent) {
        if (!is_discovered) {
            var _pd = point_distance(Obj_player.x, Obj_player.y, x, y);
            if (_pd <= _rad_range) {
                var _pa = point_direction(Obj_player.x, Obj_player.y, x, y);
                var _pr = (_pd / _rad_range) * _rad_r;
                draw_set_alpha(_glow);
                draw_set_color(make_color_rgb(255, 250, 170));
                draw_circle(_comp_x + lengthdir_x(_pr, _pa), _comp_y + lengthdir_y(_pr, _pa), 3, false);
                draw_set_alpha(1.0);
            }
        }
    }

    var _home_x = -1, _home_y = -1;
    with (Object_warp_block) { _home_x = x; _home_y = y; }
    if (_home_x != -1) {
        var _hd = point_distance(Obj_player.x, Obj_player.y, _home_x, _home_y);
        var _ha = point_direction(Obj_player.x, Obj_player.y, _home_x, _home_y);
        var _hr = min(_hd / _rad_range, 1) * _rad_r;
        var _hx = _comp_x + lengthdir_x(_hr, _ha), _hy = _comp_y + lengthdir_y(_hr, _ha);
        draw_set_color(c_black);
        draw_circle(_hx, _hy, 5, false);
        draw_set_color(make_color_rgb(80, 170, 255));
        draw_circle(_hx, _hy, 4, false);
    }
    if (instance_exists(obj_person) && variable_global_exists("season_exam_ready") && global.season_exam_ready) {
        var _npc_r = instance_find(obj_person, 0);
        var _qd = point_distance(Obj_player.x, Obj_player.y, _npc_r.x, _npc_r.y);
        var _qa = point_direction(Obj_player.x, Obj_player.y, _npc_r.x, _npc_r.y);
        var _qr = min(_qd / _rad_range, 1) * _rad_r;
        var _qx = _comp_x + lengthdir_x(_qr, _qa), _qy = _comp_y + lengthdir_y(_qr, _qa);
        draw_set_color(c_black);
        draw_circle(_qx, _qy, 6, false);
        draw_set_color(make_color_rgb(255, 215, 0));
        draw_circle(_qx, _qy, 5, false);
    }
    
    if (_nearest_unfound != noone) {
        var _target_dir = point_direction(Obj_player.x, Obj_player.y, _nearest_unfound.x, _nearest_unfound.y);
        var _angle_diff = angle_difference(_target_dir, compass_angle);
        compass_angle += _angle_diff * 0.15;
        
        // Rotating Needle
        var _nx = _comp_x + lengthdir_x(_comp_r - 6, compass_angle);
        var _ny = _comp_y + lengthdir_y(_comp_r - 6, compass_angle);
        var _bx = _comp_x - lengthdir_x(6, compass_angle);
        var _by = _comp_y - lengthdir_y(6, compass_angle);
        
        draw_set_color(_is_pointing_npc ? make_color_rgb(255, 215, 0) : make_color_rgb(86, 195, 88));
        draw_line_width(_bx, _by, _nx, _ny, 3);
        draw_circle(_nx, _ny, 3, false);
        
        // Center Pivot Pip = You (CHANGE: red to match the map legend)
        draw_set_color(make_color_rgb(230, 40, 40));
        draw_circle(_comp_x, _comp_y, 4, false);
        
        // Distance readout badge below
        draw_set_valign(fa_top);
        var _meters = floor(_min_dist / 16);
        var _dist_text = _is_pointing_npc ? ("Prof. " + string(_meters) + "m") : ("" + string(_meters) + "m");
        var _dtw = string_width(_dist_text) + 12;
        
        draw_set_alpha(0.75);
        draw_set_color(c_black);
        draw_roundrect(_comp_x - (_dtw / 2), _comp_y + _comp_r + 4, _comp_x + (_dtw / 2), _comp_y + _comp_r + 20, false);
        
        draw_set_alpha(1.0);
        draw_set_color(_is_pointing_npc ? make_color_rgb(255, 235, 120) : make_color_rgb(215, 240, 215));
        draw_text(_comp_x, _comp_y + _comp_r + 5, _dist_text);
    } else {
        // All nearby flora logged
        draw_set_valign(fa_top);
        draw_set_color(make_color_rgb(230, 40, 40));
        draw_circle(_comp_x, _comp_y, 4, false);
        draw_set_color(make_color_rgb(255, 215, 0));
        draw_text(_comp_x, _comp_y + _comp_r + 5, "All found");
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
// 2. DISCOVERY NOTIFICATION POPUP (Subtle Backup Toast)
// -------------------------------------------------------------
if (variable_global_exists("toast_timer") && global.toast_timer > 0 && !global.journal_auto_active && !global.journal_open) {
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

if (map_open && room == start_LV1) {
    draw_set_alpha(0.7);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _gw, _gh, false);
    draw_set_alpha(1.0);
    scr_draw_world_map((_gw / 2) - 280, (_gh / 2) - 290, 560, true);
}

// -------------------------------------------------------------
// 2B. UNIFIED BOTANICAL FIELD JOURNAL CARD UI (Screenshot 1 Layout)
// -------------------------------------------------------------
var _is_journal = (variable_global_exists("journal_open") && global.journal_open) || (variable_global_exists("journal_auto_active") && global.journal_auto_active);

if (_is_journal) {
    // NEW: journal animation state (book opening, page flip, writing)
    var _JR_OPEN_LEN = 63;   // book opening: 7 images x 9 frames (about 1 second)
    var _JR_FLIP_LEN = 24;   // page flip: 4 images x 6 frames
    if (!jr_was_open) {
        jr_was_open = true;
        jr_open_t = 0;
        jr_write_t = 0;
        jr_flip_t = -1;
        jr_last_page = journal_page;
        jr_last_entry = "";
        jr_study = false;   // NEW: false = field observations, true = Study Notes ([Q])
    }
    if (variable_global_exists("journal_anim_skip") && global.journal_anim_skip) {
        global.journal_anim_skip = false;   // a key press skips the animation
        jr_open_t = _JR_OPEN_LEN;
        jr_flip_t = -1;
        jr_write_t = 100000;
    }
    jr_open_t += 1;
    if (jr_flip_t >= 0) {
        jr_flip_t += 1;
        if (jr_flip_t > _JR_FLIP_LEN) jr_flip_t = -1;
    }
    var _jr_ready = (jr_open_t >= _JR_OPEN_LEN) && (jr_flip_t < 0);
    var _jr_writing = false;

    // Navigation Input across seasons and plants (only once the book is open)
    if (_jr_ready) {
    if (keyboard_check_pressed(ord("A")) || keyboard_check_pressed(vk_left)) {
        journal_page = (journal_page - 1 + 4) % 4;
        global.journal_auto_active = false;
        global.journal_open = true;
    }
    if (keyboard_check_pressed(ord("D")) || keyboard_check_pressed(vk_right)) {
        journal_page = (journal_page + 1) % 4;
        global.journal_auto_active = false;
        global.journal_open = true;
    }
    if (keyboard_check_pressed(ord("1"))) { journal_selected_idx = 0; global.journal_auto_active = false; global.journal_open = true; }
    if (keyboard_check_pressed(ord("2"))) { journal_selected_idx = 1; global.journal_auto_active = false; global.journal_open = true; }
    if (keyboard_check_pressed(ord("3"))) { journal_selected_idx = 2; global.journal_auto_active = false; global.journal_open = true; }
    if (keyboard_check_pressed(ord("4"))) { journal_selected_idx = 3; global.journal_auto_active = false; global.journal_open = true; }
    
    if (keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_up)) {
        journal_selected_idx = (journal_selected_idx - 1 + 4) % 4;
        scr_sfx("snd_ui_move", 0.4);
        global.journal_auto_active = false;
        global.journal_open = true;
    }
    if (keyboard_check_pressed(ord("S")) || keyboard_check_pressed(vk_down)) {
        journal_selected_idx = (journal_selected_idx + 1) % 4;
        scr_sfx("snd_ui_move", 0.4);
        global.journal_auto_active = false;
        global.journal_open = true;
    }
    } // end input gate

    // NEW: changing season (A / D) plays a page-flip animation
    if (journal_page != jr_last_page) {
        jr_last_page = journal_page;
        jr_flip_t = 0;
        scr_sfx("snd_page_flip", 0.7);
        _jr_ready = false;
    }

    // Dim background vignette
    draw_set_alpha(0.78);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _gw, _gh, false);
    draw_set_alpha(1.0);

    // NEW: book-opening / page-flip animation drawn with the journal artwork
    if (!_jr_ready) {
        var _seq, _fi, _H;
        if (jr_flip_t >= 0) {
            _seq = [spr_journal_flip_a, spr_journal_flip_b, spr_journal_flip_c, spr_journal_open_flat];
            _fi = clamp(floor(jr_flip_t / 6), 0, 3);
            _H = 598;
        } else {
            _seq = [spr_journal_closed, spr_journal_half_open, spr_journal_iso_open, spr_journal_flip_a, spr_journal_flip_b, spr_journal_flip_c, spr_journal_open_flat];
            _fi = clamp(floor(jr_open_t / 9), 0, 6);
            _H = lerp(380, 598, clamp(jr_open_t / _JR_OPEN_LEN, 0, 1));
        }
        var _bspr = _seq[_fi];
        var _bs = _H / sprite_get_height(_bspr);
        draw_sprite_ext(_bspr, 0, _gw / 2, _gh / 2, _bs, _bs, 0, c_white, 1);
    }

    if (_jr_ready) {
    // NEW: the open journal artwork sits behind the journal pages
    draw_sprite_ext(spr_journal_open_flat, 0, _gw / 2, _gh / 2, 598 / 360, 598 / 360, 0, c_white, 1);
    
    var _cx = _gw / 2;
    var _cy = _gh / 2;
    var _mw = 860;
    var _mh = 530;
    
    var _is_new = false;
    var _entry = noone;
    
    if (variable_global_exists("journal_auto_active") && global.journal_auto_active && variable_global_exists("journal_auto_id")) {
        _entry = scr_get_plant_catalog_entry(global.journal_auto_id);
        _is_new = variable_global_exists("journal_auto_is_new") && global.journal_auto_is_new;
    } else {
        var _cur_cat = catalogs[clamp(journal_page, 0, 3)];
        var _plant_item = _cur_cat[clamp(journal_selected_idx, 0, 3)];
        _entry = scr_get_plant_catalog_entry(_plant_item.id);
        _is_new = false;
    }
    
    if (_entry == noone) {
        _entry = {
            id: "spring_01",
            name: "Common Daisy",
            latin: "Bellis perennis",
            season_name: "Spring",
            season_num: 1,
            general_use: "Edible fresh in salads and brewed into delicate floral teas.",
            hidden_use: "Traditional European poultice ('Bruisewort') for bruises and wounds; its extracts calm inflammation in lab tests.",
            fact: "Composite flower structure. Ray florets open at dawn and close at dusk.",
            exp: 50
        };
    }

    // CHANGE: entries stay locked (silhouette + hidden text) until the plant is discovered
    var _is_found = (variable_global_exists("herbarium_discovered") && ds_list_find_index(global.herbarium_discovered, _entry.id) != -1);
    // NEW: [R] reads the selected (recorded) entry aloud
    if (_jr_ready && _is_found && keyboard_check_pressed(ord("R"))) scr_voice_plant(_entry.id);
    var _locked_msg = "Not yet recorded. Find this plant in the wild and inspect it with [E] to unlock this entry.";

    // NEW: "writing" animation - a brand-new entry is inked into the journal letter by letter
    if (_entry.id != jr_last_entry) {
        jr_last_entry = _entry.id;
        jr_write_t = 0;
    }
    var _wr_on = _is_new && _is_found;
    if (_wr_on) jr_write_t += 1;
    var _wc = _wr_on ? jr_write_t * 2 : 100000;          // characters written so far (2 per frame)
    var _o_lat  = string_length(_entry.name);
    var _o_gen  = _o_lat + string_length(_entry.latin) + 2;
    var _o_hid  = _o_gen + string_length(_entry.general_use);
    var _o_fact = _o_hid + string_length(_entry.hidden_use);
    var _o_end  = _o_fact + string_length(_entry.fact);
    _jr_writing = _wr_on && (_wc < _o_end);
    // NEW: [Q] turns between the field observations and the Study Notes
    if (!_jr_writing && keyboard_check_pressed(ord("Q"))) {
        jr_study = !jr_study;
        scr_sfx("snd_page_flip", 0.6);
    }
    var _reveal = function(_str, _off, _cnt) {
        return string_copy(_str, 1, clamp(_cnt - _off, 0, string_length(_str)));
    };
    var _draw_quill = function(_qx, _qy) {
        var _wig = sin(current_time * 0.03) * 3;
        draw_set_color(make_color_rgb(70, 45, 25));
        draw_line_width(_qx, _qy, _qx + 16 + _wig, _qy - 26, 2);
        draw_set_color(make_color_rgb(250, 248, 238));
        draw_triangle(_qx + 6 + _wig, _qy - 10, _qx + 22 + _wig, _qy - 34, _qx + 18 + _wig, _qy - 12, false);
        draw_triangle(_qx + 6 + _wig, _qy - 10, _qx + 22 + _wig, _qy - 34, _qx + 4 + _wig, _qy - 24, false);
        draw_set_color(make_color_rgb(150, 130, 110));
        draw_line(_qx + 6 + _wig, _qy - 10, _qx + 22 + _wig, _qy - 34);
        draw_set_color(c_black);
        draw_circle(_qx, _qy, 1.5, false);
    };
    
    // Outer leather journal book cover
    draw_set_color(make_color_rgb(58, 38, 24)); // Rich dark antique leather
    draw_roundrect(_cx - (_mw / 2) - 8, _cy - (_mh / 2) - 8, _cx + (_mw / 2) + 8, _cy + (_mh / 2) + 8, false);
    
    // Gilded leather tooling border
    draw_set_color(make_color_rgb(195, 150, 60));
    draw_roundrect(_cx - (_mw / 2) - 5, _cy - (_mh / 2) - 5, _cx + (_mw / 2) + 5, _cy + (_mh / 2) + 5, true);
    
    // Main Parchment Folio base
    draw_set_color(make_color_rgb(250, 244, 230)); // Warm vintage cream vellum
    draw_roundrect(_cx - (_mw / 2), _cy - (_mh / 2), _cx + (_mw / 2), _cy + (_mh / 2), false);
    
    // Inner parchment accent border
    draw_set_color(make_color_rgb(220, 205, 175));
    draw_roundrect(_cx - (_mw / 2) + 6, _cy - (_mh / 2) + 6, _cx + (_mw / 2) - 6, _cy + (_mh / 2) - 6, true);
    
    // Central Spine Division
    draw_set_color(make_color_rgb(210, 195, 170));
    draw_line_width(_cx - 130, _cy - (_mh / 2) + 60, _cx - 130, _cy + (_mh / 2) - 40, 2);
    
    // ---------------------------------------------------------
    // Top Scholarly Ribbon
    // ---------------------------------------------------------
    var _ribbon_col = _is_new ? make_color_rgb(30, 72, 45) : make_color_rgb(28, 52, 85);
    draw_set_color(_ribbon_col);
    draw_roundrect(_cx - (_mw / 2) + 12, _cy - (_mh / 2) + 12, _cx + (_mw / 2) - 12, _cy - (_mh / 2) + 56, false);
    
    draw_set_color(make_color_rgb(215, 175, 65));
    draw_roundrect(_cx - (_mw / 2) + 12, _cy - (_mh / 2) + 12, _cx + (_mw / 2) - 12, _cy - (_mh / 2) + 56, true);
    
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(make_color_rgb(255, 238, 175));
    var _title_text = _is_new ? "* NEW BOTANICAL DISCOVERY INSCRIBED IN JOURNAL *" : "BOTANICAL FIELD SPECIMEN REVIEWED";
    draw_text_transformed(_cx, _cy - (_mh / 2) + 26, _title_text, 1.15, 1.15, 0);
    
    draw_set_color(make_color_rgb(215, 235, 220));
    var _sub_text = _is_new ? ("Penning field observations into Herbarium - +" + string(_entry.exp) + " Research EXP Awarded") : ("Consulting Herbarium Field Records - " + _entry.season_name + " Season (Level " + string(_entry.season_num) + ") - Specimen " + string(journal_selected_idx + 1) + "/4");
    draw_text(_cx, _cy - (_mh / 2) + 44, _sub_text);
    
    // ---------------------------------------------------------
    // Left Page: Specimen Sketch & Taxonomy Mounting (Width: 260px)
    // ---------------------------------------------------------
    var _lx = _cx - (_mw / 2) + 24;
    var _ly = _cy - (_mh / 2) + 68;
    var _lw = 240;
    
    // Specimen canvas card
    draw_set_color(make_color_rgb(242, 235, 218));
    draw_roundrect(_lx, _ly, _lx + _lw, _ly + 160, false);
    draw_set_color(make_color_rgb(195, 175, 140));
    draw_roundrect(_lx, _ly, _lx + _lw, _ly + 160, true);
    
    // Specimen illustration with soft shadow
    draw_set_color(c_black);
    draw_set_alpha(0.2);
    draw_ellipse(_lx + (_lw / 2) - 22, _ly + 120, _lx + (_lw / 2) + 22, _ly + 130, false);
    draw_set_alpha(1.0);
    
    // CHANGE: draw the real plant artwork. Undiscovered plants show only a dark silhouette.
    var _spec_spr = scr_get_plant_sprite(_entry.id);
    if (_spec_spr != -1) {
        var _fit = min((_lw - 16) / sprite_get_width(_spec_spr), 150 / sprite_get_height(_spec_spr));
        var _sdx = _lx + (_lw / 2) + (sprite_get_xoffset(_spec_spr) - sprite_get_width(_spec_spr) / 2) * _fit;
        var _sdy = _ly + 80 + (sprite_get_yoffset(_spec_spr) - sprite_get_height(_spec_spr) / 2) * _fit;
        if (_is_found) {
            if (_wr_on && jr_write_t < 60) {
                // NEW: ink-in effect - silhouette fades into the full-colour drawing
                draw_sprite_ext(_spec_spr, 0, _sdx, _sdy, _fit, _fit, 0, c_black, 0.55);
                draw_sprite_ext(_spec_spr, 0, _sdx, _sdy, _fit, _fit, 0, c_white, clamp(jr_write_t / 60, 0, 1));
            } else {
                draw_sprite_ext(_spec_spr, 0, _sdx, _sdy, _fit, _fit, 0, c_white, 1);
            }
        } else {
            draw_sprite_ext(_spec_spr, 0, _sdx, _sdy, _fit, _fit, 0, c_black, 0.55);
            draw_set_halign(fa_center);
            draw_set_valign(fa_middle);
            draw_set_color(make_color_rgb(250, 244, 230));
            draw_text_transformed(_lx + (_lw / 2), _ly + 80, "?", 2.5, 2.5, 0);
        }
    }
    
    // Specimen sparkles (only for recorded specimens)
    if (_is_found) {
        var _spk_ang = current_time * 0.004;
        draw_set_color(make_color_rgb(255, 225, 110));
        draw_circle(_lx + (_lw / 2) + cos(_spk_ang) * 32, _ly + 75 + sin(_spk_ang) * 22, 2.5, false);
        draw_circle(_lx + (_lw / 2) - cos(_spk_ang * 1.3) * 28, _ly + 75 - sin(_spk_ang * 1.3) * 20, 2.0, false);
    }
    
    // Specimen Title & Latin Name
    draw_set_halign(fa_center);
    draw_set_valign(fa_top);
    draw_set_color(make_color_rgb(25, 20, 15)); // Deep dark ink
    draw_text_transformed(_lx + (_lw / 2), _ly + 172, _is_found ? _reveal(_entry.name, 0, _wc) : "Unknown Specimen", 1.3, 1.3, 0);
    
    draw_set_color(make_color_rgb(125, 75, 35)); // Warm gold-sepia Latin
    draw_text(_lx + (_lw / 2), _ly + 200, _is_found ? ((_wc > _o_lat) ? ("(" + _reveal(_entry.latin, _o_lat, _wc) + ")") : "") : "(not yet identified)");
    
    // Season Tag Pill
    var _pill_y = _ly + 228;
    draw_set_color(make_color_rgb(230, 222, 205));
    draw_roundrect(_lx + 15, _pill_y, _lx + _lw - 15, _pill_y + 24, false);
    draw_set_color(make_color_rgb(175, 155, 125));
    draw_roundrect(_lx + 15, _pill_y, _lx + _lw - 15, _pill_y + 24, true);
    
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(make_color_rgb(70, 50, 30));
    draw_text(_lx + (_lw / 2), _pill_y + 12, _entry.season_name + "  -  Level " + string(_entry.season_num));
    
    // Official Seal Badge
    var _seal_y = _ly + 268;
    var _seal_col = _is_found ? make_color_rgb(38, 95, 52) : make_color_rgb(140, 95, 35);
    draw_set_color(_seal_col);
    draw_roundrect(_lx + 15, _seal_y, _lx + _lw - 15, _seal_y + 36, false);
    draw_set_color(make_color_rgb(215, 185, 75));
    draw_roundrect(_lx + 15, _seal_y, _lx + _lw - 15, _seal_y + 36, true);
    
    draw_set_color(make_color_rgb(245, 245, 215));
    draw_text(_lx + (_lw / 2), _seal_y + 18, _is_found ? (_jr_writing ? "INSCRIBING..." : "INSCRIBED IN HERBARIUM") : "NOT YET RECORDED");
    
    // ---------------------------------------------------------
    // Right Page: Inscribed Botanical Data (Width: 515px)
    // ---------------------------------------------------------
    var _rx = _cx - 105;
    var _ry = _cy - (_mh / 2) + 66;
    var _rw = 515;
    
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    
    // NEW: STUDY NOTES page - classification, structure, exam science and safety
    if (jr_study) {
        draw_set_color(make_color_rgb(115, 65, 30));
        draw_text(_rx + 4, _ry + 2, "Study Notes for the Professor's Questions:");
        var _notes  = scr_get_plant_study_notes(_entry.id);
        var _heads  = ["CLASSIFICATION", "STRUCTURE", "EXAM SCIENCE", "SAFETY"];
        var _hcols  = [make_color_rgb(38, 55, 75), make_color_rgb(45, 75, 45), make_color_rgb(95, 60, 120), make_color_rgb(150, 45, 30)];
        var _nh     = [104, 104, 104, 56];
        var _ny     = _ry + 24;
        for (var sn = 0; sn < 4; sn++) {
            draw_set_color((sn == 2) ? make_color_rgb(255, 248, 230) : make_color_rgb(243, 237, 224));
            draw_roundrect(_rx, _ny, _rx + _rw, _ny + _nh[sn], false);
            draw_set_color((sn == 2) ? make_color_rgb(215, 165, 55) : make_color_rgb(205, 190, 165));
            draw_roundrect(_rx, _ny, _rx + _rw, _ny + _nh[sn], true);
            draw_set_color(_hcols[sn]);
            draw_roundrect(_rx + 8, _ny + 5, _rx + 24 + string_width(_heads[sn]), _ny + 25, false);
            draw_set_color(make_color_rgb(245, 240, 225));
            draw_text(_rx + 16, _ny + 7, _heads[sn]);
            draw_set_color(make_color_rgb(25, 20, 15));
            draw_text_ext(_rx + 14, _ny + 30, _is_found ? _notes[sn] : "Locked - discover this plant first.", 18, _rw - 28);
            _ny += _nh[sn] + 6;
        }
    } else {
    // Inscribing quill indicator header
    draw_set_color(make_color_rgb(115, 65, 30));
    draw_text(_rx + 4, _ry + 2, "Botanist's Field Observations:");
    
    // --- 1. General Usage Section ---
    var _box1_y = _ry + 24;
    var _box1_h = 86;
    draw_set_color(make_color_rgb(243, 237, 224));
    draw_roundrect(_rx, _box1_y, _rx + _rw, _box1_y + _box1_h, false);
    draw_set_color(make_color_rgb(205, 190, 165));
    draw_roundrect(_rx, _box1_y, _rx + _rw, _box1_y + _box1_h, true);
    
    // Header tag
    draw_set_color(make_color_rgb(38, 55, 75));
    draw_roundrect(_rx + 8, _box1_y + 6, _rx + 24 + string_width("GENERAL & PRACTICAL USE"), _box1_y + 24, false); // CHANGE: fits the text
    draw_set_color(make_color_rgb(240, 240, 245));
    draw_text(_rx + 16, _box1_y + 9, "GENERAL & PRACTICAL USE");
    
    // Body Text (High Contrast Dark Ink)
    draw_set_color(make_color_rgb(25, 20, 15));
    draw_text_ext(_rx + 14, _box1_y + 32, _is_found ? _reveal(_entry.general_use, _o_gen, _wc) : _locked_msg, 18, _rw - 28);
    
    // --- 2. Hidden Ethnobotanical & Medicinal Secrets ---
    var _box2_y = _box1_y + _box1_h + 12;
    var _box2_h = 100;
    // Highlighted antique parchment with warm gold tint
    draw_set_color(make_color_rgb(255, 248, 230));
    draw_roundrect(_rx, _box2_y, _rx + _rw, _box2_y + _box2_h, false);
    draw_set_color(make_color_rgb(215, 165, 55)); // Warm gold border
    draw_roundrect(_rx, _box2_y, _rx + _rw, _box2_y + _box2_h, true);
    draw_roundrect(_rx + 1, _box2_y + 1, _rx + _rw - 1, _box2_y + _box2_h - 1, true);
    
    // Header tag
    draw_set_color(make_color_rgb(125, 45, 25)); // Deep amber wine
    draw_roundrect(_rx + 8, _box2_y + 6, _rx + 24 + string_width("HIDDEN ETHNOBOTANICAL SECRET"), _box2_y + 24, false); // CHANGE: fits the text
    draw_set_color(make_color_rgb(255, 235, 190));
    draw_text(_rx + 16, _box2_y + 9, "HIDDEN ETHNOBOTANICAL SECRET");
    
    // Body Text (High Contrast Dark Ink)
    draw_set_color(make_color_rgb(20, 15, 10));
    draw_text_ext(_rx + 14, _box2_y + 32, _is_found ? _reveal(_entry.hidden_use, _o_hid, _wc) : "Locked - discover this plant first.", 18, _rw - 28);
    
    // --- 3. Botanical / Ecological Field Fact ---
    var _box3_y = _box2_y + _box2_h + 12;
    var _box3_h = 86;
    draw_set_color(make_color_rgb(243, 237, 224));
    draw_roundrect(_rx, _box3_y, _rx + _rw, _box3_y + _box3_h, false);
    draw_set_color(make_color_rgb(205, 190, 165));
    draw_roundrect(_rx, _box3_y, _rx + _rw, _box3_y + _box3_h, true);
    
    // Header tag
    draw_set_color(make_color_rgb(45, 75, 45));
    draw_roundrect(_rx + 8, _box3_y + 6, _rx + 24 + string_width("TAXONOMY & FIELD FACT"), _box3_y + 24, false); // CHANGE: fits the text
    draw_set_color(make_color_rgb(235, 245, 230));
    draw_text(_rx + 16, _box3_y + 9, "TAXONOMY & FIELD FACT");
    
    // Body Text
    draw_set_color(make_color_rgb(25, 20, 15));
    draw_text_ext(_rx + 14, _box3_y + 32, _is_found ? _reveal(_entry.fact, _o_fact, _wc) : "Locked - discover this plant first.", 18, _rw - 28);
    } // end of the field observations page

    // ---------------------------------------------------------
    // Bottom Action Prompt Bar
    // ---------------------------------------------------------
    var _prompt_y = _cy + (_mh / 2) - 22;
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    var _close_label = (variable_global_exists("exam_active") && global.exam_active) ? "Close & Return to Exam" : "Close & Continue Exploring";
    var _close_hint = "[J] " + _close_label + (jr_study ? "  |  [Q] Observations" : "  |  [Q] Study Notes") + "  |  [A/D] Season  |  [W/S] Plant";
    var _ch_w = string_width(_close_hint) + 28;
    
    draw_set_color(make_color_rgb(35, 30, 24));
    draw_roundrect(_cx - (_ch_w / 2), _prompt_y - 12, _cx + (_ch_w / 2), _prompt_y + 12, false);
    draw_set_color(make_color_rgb(215, 180, 65));
    draw_roundrect(_cx - (_ch_w / 2), _prompt_y - 12, _cx + (_ch_w / 2), _prompt_y + 12, true);
    
    draw_set_color(make_color_rgb(255, 240, 180));
    draw_text(_cx, _prompt_y, _close_hint);

    // NEW: animated quill that follows the text being written
    if (_jr_writing) {
        var _qx, _qy;
        if (_wc < _o_gen) {
            _qx = _lx + (_lw / 2) + 80;
            _qy = (_wc < _o_lat) ? _ly + 190 : _ly + 212;
        } else {
            var _bxy, _cur;
            if (_wc < _o_hid)       { _bxy = _box1_y; _cur = _reveal(_entry.general_use, _o_gen, _wc); }
            else if (_wc < _o_fact) { _bxy = _box2_y; _cur = _reveal(_entry.hidden_use, _o_hid, _wc); }
            else                    { _bxy = _box3_y; _cur = _reveal(_entry.fact, _o_fact, _wc); }
            var _lh = (_cur == "") ? 18 : string_height_ext(_cur, 18, _rw - 28);
            _qx = _rx + 14 + (string_width(_cur) mod (_rw - 40));
            _qy = _bxy + 32 + _lh - 4;
        }
        _draw_quill(_qx, _qy);
    }
    } // end _jr_ready

    global.journal_anim_busy = (!_jr_ready) || _jr_writing;
} else {
    jr_was_open = false;
    global.journal_anim_busy = false;
}

// -------------------------------------------------------------
// 3. LEGACY COMPENDIUM (Disabled in favor of unified Botanical Field Folio)
// -------------------------------------------------------------
if (false) {
    // Navigation Input
    if (keyboard_check_pressed(ord("A")) || keyboard_check_pressed(vk_left)) {
        journal_page = (journal_page - 1 + 4) % 4;
    }
    if (keyboard_check_pressed(ord("D")) || keyboard_check_pressed(vk_right)) {
        journal_page = (journal_page + 1) % 4;
    }
    if (keyboard_check_pressed(ord("1"))) journal_page = 0;
    if (keyboard_check_pressed(ord("2"))) journal_page = 1;
    if (keyboard_check_pressed(ord("3"))) journal_page = 2;
    if (keyboard_check_pressed(ord("4"))) journal_page = 3;
    
    if (keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_up)) {
        journal_selected_idx = (journal_selected_idx - 1 + 4) % 4;
    }
    if (keyboard_check_pressed(ord("S")) || keyboard_check_pressed(vk_down)) {
        journal_selected_idx = (journal_selected_idx + 1) % 4;
    }
    
    // Dim background
    draw_set_alpha(0.82);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _gw, _gh, false);
    draw_set_alpha(1.0);
    
    var _cx = _gw / 2;
    var _cy = _gh / 2;
    var _mw = 940;
    var _mh = 580;
    
    // Outer leather journal cover
    draw_set_color(make_color_rgb(52, 34, 20));
    draw_roundrect(_cx - (_mw / 2) - 8, _cy - (_mh / 2) - 8, _cx + (_mw / 2) + 8, _cy + (_mh / 2) + 8, false);
    draw_set_color(make_color_rgb(195, 150, 60));
    draw_roundrect(_cx - (_mw / 2) - 5, _cy - (_mh / 2) - 5, _cx + (_mw / 2) + 5, _cy + (_mh / 2) + 5, true);
    
    // Main Parchment Folio base
    draw_set_color(make_color_rgb(250, 244, 230));
    draw_roundrect(_cx - (_mw / 2), _cy - (_mh / 2), _cx + (_mw / 2), _cy + (_mh / 2), false);
    draw_set_color(make_color_rgb(220, 205, 175));
    draw_roundrect(_cx - (_mw / 2) + 6, _cy - (_mh / 2) + 6, _cx + (_mw / 2) - 6, _cy + (_mh / 2) - 6, true);
    
    // Center Book Spine
    draw_set_color(make_color_rgb(215, 198, 172));
    draw_line_width(_cx - 60, _cy - (_mh / 2) + 60, _cx - 60, _cy + (_mh / 2) - 40, 2);
    
    // ---------------------------------------------------------
    // Top Season Navigation Tabs (4 distinct tabs)
    // ---------------------------------------------------------
    var _tab_w = (_mw - 32) / 4;
    var _tab_y = _cy - (_mh / 2) + 12;
    var _tab_h = 36;
    var _season_titles = ["Spring Herbarium", "Summer Herbarium", "Autumn Herbarium", "Winter Herbarium"];
    var _season_sub = ["Level 1 Flora", "Level 2 Flora", "Level 3 Flora", "Level 4 Flora"];
    var _season_cols = [
        make_color_rgb(45, 95, 55),
        make_color_rgb(165, 110, 25),
        make_color_rgb(155, 60, 30),
        make_color_rgb(40, 75, 115)
    ];
    
    for (var t = 0; t < 4; t++) {
        var _tx = _cx - (_mw / 2) + 16 + (t * _tab_w);
        var _is_act = (t == journal_page);
        
        if (_is_act) {
            draw_set_color(_season_cols[t]);
            draw_roundrect(_tx + 2, _tab_y, _tx + _tab_w - 2, _tab_y + _tab_h, false);
            draw_set_color(make_color_rgb(255, 220, 95));
            draw_roundrect(_tx + 2, _tab_y, _tx + _tab_w - 2, _tab_y + _tab_h, true);
            draw_line_width(_tx + 4, _tab_y + _tab_h, _tx + _tab_w - 4, _tab_y + _tab_h, 3);
            
            draw_set_halign(fa_center);
            draw_set_valign(fa_middle);
            draw_set_color(make_color_rgb(255, 245, 210));
            draw_text(_tx + (_tab_w / 2), _tab_y + 14, "[" + string(t + 1) + "] " + _season_titles[t]);
            draw_set_color(make_color_rgb(220, 240, 225));
            draw_text(_tx + (_tab_w / 2), _tab_y + 27, _season_sub[t]);
        } else {
            draw_set_color(make_color_rgb(235, 226, 210));
            draw_roundrect(_tx + 2, _tab_y, _tx + _tab_w - 2, _tab_y + _tab_h, false);
            draw_set_color(make_color_rgb(195, 180, 155));
            draw_roundrect(_tx + 2, _tab_y, _tx + _tab_w - 2, _tab_y + _tab_h, true);
            
            draw_set_halign(fa_center);
            draw_set_valign(fa_middle);
            draw_set_color(make_color_rgb(95, 80, 65));
            draw_text(_tx + (_tab_w / 2), _tab_y + 18, "[" + string(t + 1) + "] " + _season_titles[t]);
        }
    }
    
    // ---------------------------------------------------------
    // Left Page: Seasonal Species Index (Width: 380px)
    // ---------------------------------------------------------
    var _lx = _cx - (_mw / 2) + 20;
    var _ly = _cy - (_mh / 2) + 60;
    var _lw = 380;
    
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(make_color_rgb(60, 40, 25));
    draw_text_transformed(_lx + 4, _ly, "SPECIES INDEX: " + string_upper(_season_titles[journal_page]), 1.1, 1.1, 0);
    draw_set_color(make_color_rgb(120, 95, 75));
    draw_text(_lx + 4, _ly + 20, "Use [W / S] to select a specimen for observation");
    
    var _cat = catalogs[journal_page];
    var _cards_start_y = _ly + 42;
    var _card_h = 80;
    var _card_gap = 12;
    
    for (var i = 0; i < 4; i++) {
        var _p = _cat[i];
        var _is_found = (ds_list_find_index(global.herbarium_discovered, _p.id) != -1);
        var _is_sel = (journal_selected_idx == i);
        var _cy_card = _cards_start_y + (i * (_card_h + _card_gap));
        
        // Card Background
        if (_is_sel) {
            draw_set_color(make_color_rgb(255, 250, 235));
            draw_roundrect(_lx, _cy_card, _lx + _lw, _cy_card + _card_h, false);
            draw_set_color(make_color_rgb(215, 165, 55));
            draw_roundrect(_lx, _cy_card, _lx + _lw, _cy_card + _card_h, true);
            draw_roundrect(_lx + 1, _cy_card + 1, _lx + _lw - 1, _cy_card + _card_h - 1, true);
            
            // Selected arrow pointer
            draw_set_color(make_color_rgb(215, 145, 30));
            draw_text(_lx - 14, _cy_card + 28, ">");
        } else {
            draw_set_color(make_color_rgb(243, 237, 224));
            draw_roundrect(_lx, _cy_card, _lx + _lw, _cy_card + _card_h, false);
            draw_set_color(make_color_rgb(210, 195, 172));
            draw_roundrect(_lx, _cy_card, _lx + _lw, _cy_card + _card_h, true);
        }
        
        // Card Icon Preview Box
        draw_set_color(make_color_rgb(235, 227, 212));
        draw_roundrect(_lx + 8, _cy_card + 8, _lx + 68, _cy_card + 72, false);
        draw_set_color(make_color_rgb(195, 180, 155));
        draw_roundrect(_lx + 8, _cy_card + 8, _lx + 68, _cy_card + 72, true);
        
        if (_is_found) {
            scr_draw_plant_icon(_p.id, _lx + 38, _cy_card + 40, 1.1);
            
            // Name
            draw_set_halign(fa_left);
            draw_set_valign(fa_top);
            draw_set_color(make_color_rgb(25, 20, 15));
            draw_text_transformed(_lx + 76, _cy_card + 12, _p.name, 1.15, 1.15, 0);
            
            // Latin
            draw_set_color(make_color_rgb(125, 80, 40));
            draw_text(_lx + 76, _cy_card + 34, "(" + _p.latin + ")");
            
            // Status Badge
            draw_set_color(make_color_rgb(38, 115, 55));
            draw_text(_lx + 76, _cy_card + 54, "Recorded in Herbarium");
        } else {
            // Mystery Icon
            draw_set_halign(fa_center);
            draw_set_valign(fa_middle);
            draw_set_color(make_color_rgb(160, 145, 130));
            draw_text(_lx + 38, _cy_card + 40, "?");
            
            draw_set_halign(fa_left);
            draw_set_valign(fa_top);
            draw_set_color(make_color_rgb(120, 110, 100));
            draw_text_transformed(_lx + 76, _cy_card + 14, "Specimen #" + string(i + 1), 1.15, 1.15, 0);
            draw_set_color(make_color_rgb(150, 138, 125));
            draw_text(_lx + 76, _cy_card + 38, "Undiscovered Wild Flora");
            draw_text(_lx + 76, _cy_card + 54, "Survey " + _season_titles[journal_page] + " meadows");
        }
    }
    
    // ---------------------------------------------------------
    // Right Page: Deep Specimen Field Dossier (Width: 475px)
    // ---------------------------------------------------------
    var _rx = _cx - 30;
    var _ry = _cy - (_mh / 2) + 60;
    var _rw = 475;
    
    var _sel_p = _cat[journal_selected_idx];
    var _sel_found = (ds_list_find_index(global.herbarium_discovered, _sel_p.id) != -1);
    
    if (_sel_found) {
        // Specimen Name & Latin Header
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        draw_set_color(make_color_rgb(25, 20, 15));
        draw_text_transformed(_rx + 4, _ry - 2, _sel_p.name, 1.35, 1.35, 0);
        
        draw_set_color(make_color_rgb(130, 80, 35));
        draw_text(_rx + 4, _ry + 24, "Binomial: " + _sel_p.latin + "  -  " + _season_titles[journal_page]);
        
        // --- 1. General Usage Card ---
        var _d_box1_y = _ry + 46;
        var _d_box1_h = 100;
        draw_set_color(make_color_rgb(243, 237, 224));
        draw_roundrect(_rx, _d_box1_y, _rx + _rw, _d_box1_y + _d_box1_h, false);
        draw_set_color(make_color_rgb(205, 190, 165));
        draw_roundrect(_rx, _d_box1_y, _rx + _rw, _d_box1_y + _d_box1_h, true);
        
        draw_set_color(make_color_rgb(38, 55, 75));
        draw_roundrect(_rx + 8, _d_box1_y + 6, _rx + 230, _d_box1_y + 24, false);
        draw_set_color(make_color_rgb(240, 240, 245));
        draw_text(_rx + 16, _d_box1_y + 9, "GENERAL & PRACTICAL USE");
        
        draw_set_color(make_color_rgb(25, 20, 15));
        draw_text_ext(_rx + 14, _d_box1_y + 32, _sel_p.general_use, 18, _rw - 28);
        
        // --- 2. Hidden Secrets Card ---
        var _d_box2_y = _d_box1_y + _d_box1_h + 12;
        var _d_box2_h = 114;
        draw_set_color(make_color_rgb(255, 248, 230));
        draw_roundrect(_rx, _d_box2_y, _rx + _rw, _d_box2_y + _d_box2_h, false);
        draw_set_color(make_color_rgb(215, 165, 55));
        draw_roundrect(_rx, _d_box2_y, _rx + _rw, _d_box2_y + _d_box2_h, true);
        draw_roundrect(_rx + 1, _d_box2_y + 1, _rx + _rw - 1, _d_box2_y + _d_box2_h - 1, true);
        
        draw_set_color(make_color_rgb(125, 45, 25));
        draw_roundrect(_rx + 8, _d_box2_y + 6, _rx + 295, _d_box2_y + 24, false);
        draw_set_color(make_color_rgb(255, 235, 190));
        draw_text(_rx + 16, _d_box2_y + 9, "HIDDEN ETHNOBOTANICAL SECRET");
        
        draw_set_color(make_color_rgb(20, 15, 10));
        draw_text_ext(_rx + 14, _d_box2_y + 32, _sel_p.hidden_use, 18, _rw - 28);
        
        // --- 3. Field Taxonomy Notes Card ---
        var _d_box3_y = _d_box2_y + _d_box2_h + 12;
        var _d_box3_h = 100;
        draw_set_color(make_color_rgb(243, 237, 224));
        draw_roundrect(_rx, _d_box3_y, _rx + _rw, _d_box3_y + _d_box3_h, false);
        draw_set_color(make_color_rgb(205, 190, 165));
        draw_roundrect(_rx, _d_box3_y, _rx + _rw, _d_box3_y + _d_box3_h, true);
        
        draw_set_color(make_color_rgb(45, 75, 45));
        draw_roundrect(_rx + 8, _d_box3_y + 6, _rx + 245, _d_box3_y + 24, false);
        draw_set_color(make_color_rgb(235, 245, 230));
        draw_text(_rx + 16, _d_box3_y + 9, "TAXONOMY & FIELD FACT");
        
        draw_set_color(make_color_rgb(25, 20, 15));
        draw_text_ext(_rx + 14, _d_box3_y + 32, _sel_p.fact, 18, _rw - 28);
    } else {
        // Undiscovered Specimen Placeholder
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        draw_set_color(make_color_rgb(105, 95, 85));
        draw_text_transformed(_rx + 4, _ry - 2, "UNDISCOVERED WILD SPECIMEN", 1.25, 1.25, 0);
        draw_set_color(make_color_rgb(140, 125, 110));
        draw_text(_rx + 4, _ry + 24, "Taxon incognitum  -  " + _season_titles[journal_page]);
        
        var _undis_h = 340;
        draw_set_color(make_color_rgb(243, 237, 224));
        draw_roundrect(_rx, _ry + 46, _rx + _rw, _ry + 46 + _undis_h, false);
        draw_set_color(make_color_rgb(205, 190, 165));
        draw_roundrect(_rx, _ry + 46, _rx + _rw, _ry + 46 + _undis_h, true);
        
        // Silhouette box
        draw_set_color(make_color_rgb(235, 227, 212));
        draw_roundrect(_rx + (_rw / 2) - 50, _ry + 80, _rx + (_rw / 2) + 50, _ry + 180, false);
        draw_set_color(make_color_rgb(195, 180, 155));
        draw_roundrect(_rx + (_rw / 2) - 50, _ry + 80, _rx + (_rw / 2) + 50, _ry + 180, true);
        
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_color(make_color_rgb(155, 140, 125));
        draw_text_transformed(_rx + (_rw / 2), _ry + 130, "? ? ?", 1.8, 1.8, 0);
        
        draw_set_color(make_color_rgb(95, 75, 55));
        draw_text_transformed(_rx + (_rw / 2), _ry + 220, "This flora has not yet been surveyed.", 1.15, 1.15, 0);
        
        draw_set_color(make_color_rgb(120, 105, 90));
        draw_text_ext(_rx + (_rw / 2), _ry + 260, "Explore the meadows, forests, and waterways during the " + _season_titles[journal_page] + " season.\n\nApproach the plant and press [E] to sample it and unlock its real-world botanical and hidden medicinal secrets here!", 18, _rw - 60);
    }
    
    // ---------------------------------------------------------
    // Bottom Controls Bar
    // ---------------------------------------------------------
    var _prompt_y = _cy + (_mh / 2) - 22;
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    var _comp_hint = "[A / D / 1-4] Season Tabs   |   [W / S] Select Specimen   |   [R] Read Aloud   |   [J] Close";
    var _ch_w = string_width(_comp_hint) + 28;
    
    draw_set_color(make_color_rgb(35, 30, 24));
    draw_roundrect(_cx - (_ch_w / 2), _prompt_y - 12, _cx + (_ch_w / 2), _prompt_y + 12, false);
    draw_set_color(make_color_rgb(215, 180, 65));
    draw_roundrect(_cx - (_ch_w / 2), _prompt_y - 12, _cx + (_ch_w / 2), _prompt_y + 12, true);
    
    draw_set_color(make_color_rgb(255, 240, 180));
    draw_text(_cx, _prompt_y, _comp_hint);
}

// -------------------------------------------------------------
// 4. INTERACTIVE BOTANICAL EXAMINATION MODAL (Professor Gale Luminous)
// -------------------------------------------------------------
if (variable_global_exists("exam_active") && global.exam_active && !global.journal_open) {
    // Dim background
    draw_set_alpha(0.78);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _gw, _gh, false);
    draw_set_alpha(1.0);
    
    var _mw = 760;
    var _mh = 470;
    var _mx = _gw / 2;
    var _my = _gh / 2;
    
    // Parchment modal body
    draw_set_color(make_color_rgb(245, 238, 222)); // Antique parchment cream
    draw_roundrect(_mx - (_mw / 2), _my - (_mh / 2), _mx + (_mw / 2), _my + (_mh / 2), false);
    
    // Double gold scholarly borders
    draw_set_color(make_color_rgb(180, 135, 45)); // Antiqued bronze gold
    draw_roundrect(_mx - (_mw / 2), _my - (_mh / 2), _mx + (_mw / 2), _my + (_mh / 2), true);
    draw_roundrect(_mx - (_mw / 2) + 3, _my - (_mh / 2) + 3, _mx + (_mw / 2) - 3, _my + (_mh / 2) - 3, true);
    
    // Header banner
    draw_set_color(make_color_rgb(38, 70, 48)); // Scholar dark forest
    draw_roundrect(_mx - (_mw / 2) + 12, _my - (_mh / 2) + 12, _mx + (_mw / 2) - 12, _my - (_mh / 2) + 68, false);
    
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(make_color_rgb(255, 235, 170));
    draw_text_transformed(_mx, _my - (_mh / 2) + 28, "* BOTANICAL ACADEMY SURVEY EVALUATION *", 1.15, 1.15, 0);
    
    draw_set_color(make_color_rgb(205, 235, 215));
    var _s_names = ["Spring", "Summer", "Autumn", "Winter"];
    var _s_idx = variable_global_exists("current_season") ? clamp(global.current_season - 1, 0, 3) : 0;
    if (global.exam_practice) draw_text(_mx, _my - (_mh / 2) + 50, "Non-stop Questions  -  Right answers: " + string(global.practice_right) + " of " + string(global.practice_total));
    else draw_text(_mx, _my - (_mh / 2) + 50, "Examiner: Professor Gale Luminous  -  Season " + string(global.current_season) + " (" + _s_names[_s_idx] + ") Certification");
    
    // 1. Animated Examiner Portrait (Professor Gale Luminous)
    var _portrait_x = _mx - (_mw / 2) + 72;
    var _portrait_y = _my - 105;
    var _is_speaking = (global.voice_inst != -1) && audio_is_playing(global.voice_inst);   // CHANGE: talks only while the voice plays
    scr_draw_npc_portrait(_portrait_x, _portrait_y, 82, 94, _is_speaking);
    
    // 2. Question Prompt Box
    var _text_x = _mx - (_mw / 2) + 128;
    var _text_w = _mw - 156;
    
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(make_color_rgb(110, 50, 25));
    var _spec_text = "Specimen: " + global.exam_plant_name + "  [" + global.exam_category + "]";
    var _spec_scale = min(1, _text_w / string_width(_spec_text));
    draw_text_transformed(_text_x, _my - 148, _spec_text, _spec_scale, _spec_scale, 0);
    
    draw_set_color(make_color_rgb(25, 20, 15)); // Deep dark ink
    draw_text_ext(_text_x, _my - 124, global.exam_question_text, 18, _text_w);
    
    // FIX: ignore input for the first few frames so the [E] press that opened
    // the exam is not also counted as an answer.
    if (!variable_global_exists("exam_input_delay")) global.exam_input_delay = 0;
    if (global.exam_input_delay > 0) {
        global.exam_input_delay -= 1;
    } else if (keyboard_check_pressed(ord("R"))) {
        scr_exam_speak();   // NEW: hear the professor again
    } else if (global.exam_state != "question") {
        // NEW: after the professor's praise / explanation
        if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("E"))) {
            scr_sfx("snd_ui_select", 0.6);
            scr_exam_continue();
        }
    } else {
        // Keyboard navigation input
        if (keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"))) {
            global.exam_selected_idx = (global.exam_selected_idx - 1 + 3) % 3;
            scr_sfx("snd_ui_move", 0.5);
        }
        if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) {
            global.exam_selected_idx = (global.exam_selected_idx + 1) % 3;
            scr_sfx("snd_ui_move", 0.5);
        }
        if (keyboard_check_pressed(ord("1"))) global.exam_selected_idx = 0;
        if (keyboard_check_pressed(ord("2"))) global.exam_selected_idx = 1;
        if (keyboard_check_pressed(ord("3"))) global.exam_selected_idx = 2;
    
        if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("E"))) {
            scr_submit_exam_answer(global.exam_selected_idx);
        }
    }
    
    // 3 Multiple-Choice Option Cards
    var _opt_y_start = _my - 40;
    var _opt_h = 58;
    var _opt_gap = 10;
    
    if (global.exam_state == "question") for (var o = 0; o < 3; o++) {
        var _oy = _opt_y_start + o * (_opt_h + _opt_gap);
        var _is_sel = (global.exam_selected_idx == o);
        var _ox1 = _mx - (_mw / 2) + 26;
        var _ox2 = _mx + (_mw / 2) - 26;
        
        // Card background
        if (_is_sel) {
            draw_set_color(make_color_rgb(255, 248, 225)); // Radiant warm parchment
            draw_roundrect(_ox1, _oy, _ox2, _oy + _opt_h, false);
            draw_set_color(make_color_rgb(215, 150, 30)); // Golden select border
            draw_roundrect(_ox1, _oy, _ox2, _oy + _opt_h, true);
            draw_roundrect(_ox1 + 1, _oy + 1, _ox2 - 1, _oy + _opt_h - 1, true);
        } else {
            draw_set_color(make_color_rgb(238, 230, 212)); // Muted parchment
            draw_roundrect(_ox1, _oy, _ox2, _oy + _opt_h, false);
            draw_set_color(make_color_rgb(180, 165, 145));
            draw_roundrect(_ox1, _oy, _ox2, _oy + _opt_h, true);
        }
        
        // Option index pill [1], [2], [3]
        draw_set_color(_is_sel ? make_color_rgb(45, 85, 55) : make_color_rgb(100, 90, 80));
        draw_circle(_ox1 + 22, _oy + (_opt_h / 2), 12, false);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_color(c_white);
        draw_text(_ox1 + 22, _oy + (_opt_h / 2), string(o + 1));
        
        // Option answer text
        draw_set_halign(fa_left);
        draw_set_valign(fa_middle);
        draw_set_color(_is_sel ? make_color_rgb(30, 20, 10) : make_color_rgb(70, 60, 50));
        draw_text_ext(_ox1 + 44, _oy + (_opt_h / 2), global.exam_options[o], 16, _mw - 105);
    }
    
    // NEW: the professor's reply (praise, or the right answer and why) replaces the cards
    if (global.exam_state != "question") {
        var _good = (global.exam_state == "praise");
        var _rx1 = _mx - (_mw / 2) + 26;
        var _rx2 = _mx + (_mw / 2) - 26;
        var _ry  = _opt_y_start;
        var _rcol = _good ? make_color_rgb(35, 110, 50) : make_color_rgb(165, 60, 35);
        draw_set_color(make_color_rgb(255, 248, 225));
        draw_roundrect(_rx1, _ry, _rx2, _ry + 232, false);
        draw_set_color(_rcol);
        draw_roundrect(_rx1, _ry, _rx2, _ry + 232, true);
        draw_roundrect(_rx1, _ry, _rx2, _ry + 32, false);

        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_color(c_white);
        draw_text_transformed(_mx, _ry + 16, _good ? "Correct!" : "Not quite", 1.2, 1.2, 0);

        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        draw_set_color(make_color_rgb(35, 110, 50));
        draw_text(_rx1 + 18, _ry + 44, "Right answer:");
        draw_set_color(make_color_rgb(30, 20, 10));
        draw_text_ext(_rx1 + 18, _ry + 64, global.exam_options[global.exam_correct_idx], 18, _rx2 - _rx1 - 36);
        draw_set_color(make_color_rgb(110, 50, 25));
        draw_text(_rx1 + 18, _ry + 112, "Professor Gale Luminous:");
        draw_set_color(make_color_rgb(30, 20, 10));
        draw_text_ext(_rx1 + 18, _ry + 132, global.exam_reply_text, 19, _rx2 - _rx1 - 36);
    }
    
    // Bottom Controls Footer
    draw_set_halign(fa_center);
    draw_set_valign(fa_bottom);
    draw_set_color(make_color_rgb(85, 75, 65));
    var _exam_hint = "[W/S] Select  |  [E] Submit  |  [R] Hear Again  |  [J] Journal  |  [Esc] Leave";
    if (global.exam_state == "praise" && !global.exam_practice) _exam_hint = "[E] Continue  |  [R] Hear Again";
    else if (global.exam_state != "question") _exam_hint = "[E] Next Question  |  [R] Hear Again  |  [J] Journal  |  [Esc] Leave";
    draw_text(_mx, _my + (_mh / 2) - 10, _exam_hint);
}

// -------------------------------------------------------------
// 4B. NEW: KEEP EXPLORING MENU - travel to a season or answer questions non-stop
// (input is handled here, after every Step event, so the key that closes the
// menu cannot also open the pause menu or talk to the professor again)
// -------------------------------------------------------------
if (global.prof_menu == 1) {
    global.prof_menu_t += 1;
    var _places = ["Travel to Spring", "Travel to Summer", "Travel to Autumn", "Travel to Winter", "Answer Questions (non-stop)", "Goodbye"];
    var _pcount = array_length(_places);
    var _here = global.current_season - 1;

    draw_set_alpha(0.62);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _gw, _gh, false);
    draw_set_alpha(1.0);
    var _tw2 = 600, _th2 = 410;
    var _tx1 = _gw / 2 - _tw2 / 2, _ty1 = _gh / 2 - _th2 / 2;
    draw_set_color(make_color_rgb(246, 236, 210));
    draw_roundrect(_tx1, _ty1, _tx1 + _tw2, _ty1 + _th2, false);
    draw_set_color(make_color_rgb(180, 135, 45));
    draw_roundrect(_tx1, _ty1, _tx1 + _tw2, _ty1 + _th2, true);
    draw_roundrect(_tx1 + 3, _ty1 + 3, _tx1 + _tw2 - 3, _ty1 + _th2 - 3, true);
    draw_set_color(make_color_rgb(38, 70, 48));
    draw_roundrect(_tx1 + 12, _ty1 + 12, _tx1 + _tw2 - 12, _ty1 + 76, false);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(make_color_rgb(255, 235, 170));
    draw_text_transformed(_gw / 2, _ty1 + 33, "Professor Gale Luminous", 1.3, 1.3, 0);
    draw_set_color(make_color_rgb(205, 235, 215));
    draw_text(_gw / 2, _ty1 + 60, "Which season shall we visit?");

    var _dots = [make_color_rgb(255, 150, 190), make_color_rgb(245, 195, 50), make_color_rgb(220, 105, 40), make_color_rgb(120, 185, 240)];
    for (var i = 0; i < _pcount; i++) {
        var _iy2 = _ty1 + 108 + i * 44;
        var _on = (global.prof_menu_idx == i);
        if (_on) {
            draw_set_color(make_color_rgb(255, 244, 205));
            draw_roundrect(_tx1 + 24, _iy2 - 18, _tx1 + _tw2 - 24, _iy2 + 18, false);
            draw_set_color(make_color_rgb(215, 160, 40));
            draw_roundrect(_tx1 + 24, _iy2 - 18, _tx1 + _tw2 - 24, _iy2 + 18, true);
        }
        if (i < 4) {
            draw_set_color(_dots[i]);
            draw_circle(_tx1 + 50, _iy2, 8, false);
        }
        draw_set_halign(fa_left);
        draw_set_color((i == _here) ? make_color_rgb(150, 135, 115) : (_on ? make_color_rgb(40, 25, 12) : make_color_rgb(95, 75, 55)));
        draw_text_transformed(_tx1 + 74, _iy2, _places[i] + ((i == _here) ? "  (you are here)" : ""), 1.25, 1.25, 0);
    }
    draw_set_halign(fa_center);
    draw_set_color(make_color_rgb(110, 90, 70));
    draw_text(_gw / 2, _ty1 + _th2 - 22, "[W/S] Choose   [E] Select   [Esc] Close");

    if (global.prof_menu_t > 10) {
        if (keyboard_check_pressed(vk_up)   || keyboard_check_pressed(ord("W"))) { global.prof_menu_idx = (global.prof_menu_idx - 1 + _pcount) mod _pcount; scr_sfx("snd_ui_move", 0.6); }
        if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) { global.prof_menu_idx = (global.prof_menu_idx + 1) mod _pcount; scr_sfx("snd_ui_move", 0.6); }
        if (keyboard_check_pressed(vk_escape)) {
            global.prof_menu = 0;
            scr_voice_stop();
            scr_sfx("snd_ui_select", 0.6);
        } else if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("E"))) {
            if (global.prof_menu_idx == _here) {
                scr_sfx("snd_blocked", 0.7);          // already in this season
            } else {
                scr_voice_stop();
                scr_sfx("snd_ui_select", 0.8);
                if (global.prof_menu_idx < 4) { global.prof_menu = 2; global.prof_menu_t = 0; }
                else { global.prof_menu = 0; if (global.prof_menu_idx == 4) scr_practice_start(); }
            }
        }
    }
} else if (global.prof_menu == 2) {
    // Travelling: fade out, change the season while the screen is covered, fade in
    global.prof_menu_t += 1;
    if (global.prof_menu_t == 30) scr_travel_to_season(global.prof_menu_idx + 1);
    draw_set_alpha(clamp((global.prof_menu_t <= 40) ? global.prof_menu_t / 28 : (70 - global.prof_menu_t) / 28, 0, 1));
    draw_set_color(make_color_rgb(235, 245, 255));
    draw_rectangle(0, 0, _gw, _gh, false);
    draw_set_alpha(1.0);
    if (global.prof_menu_t >= 70) global.prof_menu = 0;
}

// -------------------------------------------------------------
// 5. NEW: PAUSE MENU (Esc) - resume, volumes, fullscreen, save & quit
// -------------------------------------------------------------
if (variable_global_exists("game_paused") && global.game_paused) {
    var _items = ["Resume", "Music Volume", "Sound Effects", "Narration Voice", "Fullscreen", "Save & Main Menu", "Save & Quit Game"];
    var _pa = clamp(pause_t / 8, 0, 1);
    draw_set_alpha(0.62 * _pa);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _gw, _gh, false);
    draw_set_alpha(_pa);

    var _pw = 600, _ph = 440;
    var _px = _gw / 2 - _pw / 2, _py = _gh / 2 - _ph / 2;
    draw_set_color(make_color_rgb(246, 236, 210));
    draw_roundrect(_px, _py, _px + _pw, _py + _ph, false);
    draw_set_color(make_color_rgb(180, 135, 45));
    draw_roundrect(_px, _py, _px + _pw, _py + _ph, true);
    draw_roundrect(_px + 3, _py + 3, _px + _pw - 3, _py + _ph - 3, true);
    draw_set_color(make_color_rgb(38, 70, 48));
    draw_roundrect(_px + 12, _py + 12, _px + _pw - 12, _py + 62, false);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(make_color_rgb(255, 235, 170));
    draw_text_transformed(_gw / 2, _py + 37, "PAUSED", 1.8, 1.8, 0);

    for (var i = 0; i < array_length(_items); i++) {
        var _iy = _py + 95 + i * 44;
        var _sel = (pause_idx == i);
        if (_sel) {
            draw_set_color(make_color_rgb(255, 244, 205));
            draw_roundrect(_px + 24, _iy - 18, _px + _pw - 24, _iy + 18, false);
            draw_set_color(make_color_rgb(215, 160, 40));
            draw_roundrect(_px + 24, _iy - 18, _px + _pw - 24, _iy + 18, true);
        }
        draw_set_halign(fa_left);
        draw_set_color(_sel ? make_color_rgb(40, 25, 12) : make_color_rgb(95, 75, 55));
        draw_text_transformed(_px + 42, _iy, _items[i], 1.25, 1.25, 0);

        // value column
        var _vx = _px + 270;
        if (i >= 1 && i <= 3) {
            var _v = (i == 1) ? global.vol_music : ((i == 2) ? global.vol_sfx : global.vol_voice);
            for (var b = 0; b < 10; b++) {
                draw_set_color(b < _v ? make_color_rgb(86, 160, 88) : make_color_rgb(205, 195, 170));
                draw_rectangle(_vx + b * 19, _iy - 8, _vx + b * 19 + 14, _iy + 8, false);
            }
            if (_sel) {
                draw_set_color(make_color_rgb(150, 100, 40));
                draw_text(_vx - 18, _iy, "<");
                draw_text(_vx + 192, _iy, ">");
            }
        } else if (i == 4) {
            draw_set_color(global.opt_fullscreen ? make_color_rgb(40, 120, 50) : make_color_rgb(140, 70, 50));
            draw_text_transformed(_vx, _iy, global.opt_fullscreen ? "On" : "Off", 1.25, 1.25, 0);
        }
    }
    draw_set_halign(fa_center);
    draw_set_color(make_color_rgb(110, 90, 70));
    draw_text(_gw / 2, _py + _ph - 22, "[W/S] Choose   [A/D] Adjust   [Enter/E] Select   [Esc] Resume");
    draw_set_alpha(1.0);
}

// Reset draw defaults
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1.0);