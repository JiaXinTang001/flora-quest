// ---------------------------------------------------------------
// Videos (title + story)
// ---------------------------------------------------------------
if (state == "title" || state == "story" || state == "ending") {
    var _video_data = video_draw();
    var _status = _video_data[0];
    if (_status == 0) {
        var _video_surface = _video_data[1];
        if (surface_exists(_video_surface)) {
            draw_surface_stretched(_video_surface, 0, 0, room_width, room_height);
        }
    }

    // Subtle skip hint at bottom-right
    draw_set_halign(fa_right);
    draw_set_valign(fa_bottom);
    draw_set_alpha(0.6);
    draw_set_color(c_white);
    draw_text(room_width - 24, room_height - 16, "[Space] / [Esc] Skip");
    draw_set_alpha(1.0);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    exit;
}

// ---------------------------------------------------------------
// NEW: Master Botanist certificate (after the ending video)
// ---------------------------------------------------------------
if (state == "certificate") {
    var _a = clamp(menu_t / 25, 0, 1);
    draw_sprite_stretched(spr_menu_bg, 0, 0, 0, room_width, room_height);
    draw_set_alpha(0.55 * _a);
    draw_set_color(c_black);
    draw_rectangle(0, 0, room_width, room_height, false);
    draw_set_alpha(_a);

    // parchment + double gold border
    var _x1 = 190, _y1 = 50, _x2 = 1090, _y2 = 610;
    draw_set_color(c_black);
    draw_roundrect(_x1 + 6, _y1 + 8, _x2 + 6, _y2 + 8, false);
    draw_set_color(make_color_rgb(246, 236, 210));
    draw_roundrect(_x1, _y1, _x2, _y2, false);
    draw_set_color(make_color_rgb(180, 135, 45));
    draw_roundrect(_x1, _y1, _x2, _y2, true);
    draw_roundrect(_x1 + 4, _y1 + 4, _x2 - 4, _y2 - 4, true);
    draw_roundrect(_x1 + 14, _y1 + 14, _x2 - 14, _y2 - 14, true);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(make_color_rgb(38, 70, 48));
    draw_text_transformed(640, 115, "Certificate of Botanical Mastery", 2.2, 2.2, 0);
    draw_set_color(make_color_rgb(150, 110, 40));
    draw_line_width(400, 150, 880, 150, 2);

    var _found = (variable_global_exists("herbarium_discovered") && ds_exists(global.herbarium_discovered, ds_type_list)) ? ds_list_size(global.herbarium_discovered) : 0;
    var _lv = variable_global_exists("player_level") ? global.player_level : 5;
    draw_set_color(make_color_rgb(60, 38, 20));
    draw_text_transformed(640, 200, "This certifies that the Botanist of the Valley of Verdana", 1.3, 1.3, 0);
    draw_text_transformed(640, 235, "has surveyed Spring, Summer, Autumn and Winter, and recorded", 1.3, 1.3, 0);
    draw_set_color(make_color_rgb(38, 70, 48));
    draw_text_transformed(640, 285, string(_found) + " of 16 real-world plant species", 2.0, 2.0, 0);
    draw_set_color(make_color_rgb(60, 38, 20));
    draw_text_transformed(640, 330, "in the Botanical Field Journal.   Final level: " + string(_lv), 1.3, 1.3, 0);

    // signature + wax seal
    draw_text_transformed(470, 410, "Professor Gale Luminous", 1.4, 1.4, 0);
    draw_set_color(make_color_rgb(150, 110, 40));
    draw_line(360, 432, 580, 432);
    draw_set_color(make_color_rgb(60, 38, 20));
    draw_text(470, 448, "Examiner, Botanical Academy");
    draw_set_color(make_color_rgb(160, 35, 35));
    draw_circle(810, 425, 46, false);
    draw_set_color(make_color_rgb(205, 60, 55));
    draw_circle(810, 425, 38, false);
    draw_set_color(make_color_rgb(255, 225, 160));
    draw_text_transformed(810, 418, "MASTER", 1.0, 1.0, 0);
    draw_text_transformed(810, 436, "BOTANIST", 0.9, 0.9, 0);

    // credits
    draw_set_color(make_color_rgb(110, 90, 70));
    draw_text(640, 503, "Flora Quest  -  a Final Year Project");
    draw_text(640, 525, "Plant information based on real-world botany   |   Narration: Kokoro TTS (Apache 2.0)");
    draw_text(640, 547, "Music and sound effects created for this game");
    draw_set_color(make_color_rgb(35, 110, 50));
    draw_text(640, 577, "NEW: the piano and violin duet 'Starlit Ending' is now in the Main Menu!");

    // buttons
    var _labels = ["Keep Exploring", "Main Menu"];
    for (var k = 0; k < 2; k++) {
        var _bx = 500 + k * 280, _by = 665;
        var _sel = (cert_idx == k);
        draw_set_color(_sel ? make_color_rgb(255, 244, 205) : make_color_rgb(225, 210, 180));
        draw_roundrect(_bx - 120, _by - 25, _bx + 120, _by + 25, false);
        draw_set_color(_sel ? make_color_rgb(215, 160, 40) : make_color_rgb(140, 100, 50));
        draw_roundrect(_bx - 120, _by - 25, _bx + 120, _by + 25, true);
        if (_sel) draw_roundrect(_bx - 118, _by - 23, _bx + 118, _by + 23, true);
        draw_set_color(make_color_rgb(60, 38, 20));
        draw_text_transformed(_bx, _by, _labels[k], _sel ? 1.6 : 1.4, _sel ? 1.6 : 1.4, 0);
    }
    draw_set_alpha(1.0);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
    exit;
}

// ---------------------------------------------------------------
// NEW: Piano & Violin screen
// ---------------------------------------------------------------
if (state == "piano") {
    draw_sprite_stretched(spr_menu_bg, 0, 0, 0, room_width, room_height);
    draw_set_alpha(0.6);
    draw_set_color(c_black);
    draw_rectangle(0, 0, room_width, room_height, false);
    draw_set_alpha(1.0);
    draw_set_color(make_color_rgb(246, 236, 210));
    draw_roundrect(330, 70, 950, 660, false);
    draw_set_color(make_color_rgb(180, 135, 45));
    draw_roundrect(330, 70, 950, 660, true);
    draw_roundrect(334, 74, 946, 656, true);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(make_color_rgb(38, 70, 48));
    draw_text_transformed(640, 118, "Starlit Ending", 2.4, 2.4, 0);
    draw_set_color(make_color_rgb(110, 90, 70));
    draw_text_transformed(640, 155, "Piano and violin duet", 1.2, 1.2, 0);

    // piano keys (decoration: they light up with the beat)
    var _pos = (global.music_inst != -1 && audio_is_playing(global.music_inst)) ? audio_sound_get_track_position(global.music_inst) : 0;
    var _len = variable_struct_exists(global.snd, "mus_ending") ? audio_sound_length(global.snd[$ "mus_ending"]) : 1;
    var _beat = floor(_pos * 124 / 60);
    for (var w = 0; w < 14; w++) {
        var _lit = (w == (_beat * 3) mod 14) || (w == (_beat * 3 + 4) mod 14);
        draw_set_color(_lit ? make_color_rgb(255, 225, 130) : make_color_rgb(255, 253, 246));
        draw_rectangle(388 + w * 36, 185, 388 + w * 36 + 35, 335, false);
        draw_set_color(make_color_rgb(90, 75, 60));
        draw_rectangle(388 + w * 36, 185, 388 + w * 36 + 35, 335, true);
    }
    for (var w = 0; w < 13; w++) {
        if ((w mod 7) == 2 || (w mod 7) == 6) continue;   // no black key after E and B
        draw_set_color(make_color_rgb(35, 28, 24));
        draw_rectangle(388 + w * 36 + 25, 185, 388 + w * 36 + 46, 277, false);
    }

    // progress bar + time
    draw_set_color(make_color_rgb(215, 200, 170));
    draw_roundrect(450, 362, 830, 370, false);
    draw_set_color(make_color_rgb(215, 160, 40));
    draw_roundrect(450, 362, 450 + 380 * clamp(_pos / max(_len, 1), 0, 1), 370, false);
    var _time = function(_s) { _s = floor(_s); return string(_s div 60) + ":" + ((_s mod 60 < 10) ? "0" : "") + string(_s mod 60); };
    draw_set_color(make_color_rgb(110, 90, 70));
    draw_text(420, 366, _time(_pos));
    draw_text(860, 366, _time(_len));

    for (var i = 0; i < array_length(piano_items); i++) {
        var _by = 430 + i * 50;
        var _sel = (piano_idx == i);
        draw_set_color(_sel ? make_color_rgb(255, 244, 205) : make_color_rgb(232, 218, 188));
        draw_roundrect(430, _by - 21, 850, _by + 21, false);
        draw_set_color(_sel ? make_color_rgb(215, 160, 40) : make_color_rgb(140, 100, 50));
        draw_roundrect(430, _by - 21, 850, _by + 21, true);
        if (_sel) draw_roundrect(432, _by - 19, 848, _by + 19, true);
        draw_set_color(make_color_rgb(60, 38, 20));
        draw_text_transformed(640, _by, piano_items[i], _sel ? 1.5 : 1.35, _sel ? 1.5 : 1.35, 0);
    }
    draw_set_color((string_pos("Saved", piano_msg) == 1) ? make_color_rgb(35, 110, 50) : make_color_rgb(150, 60, 35));
    var _mw = string_width(piano_msg);
    var _ms = (_mw > 590) ? 590 / _mw : 1;
    draw_text_transformed(640, 628, piano_msg, _ms, _ms, 0);

    draw_set_alpha(0.75);
    draw_set_color(c_white);
    draw_text(640, room_height - 14, "[W/S] or [Up/Down] Choose     [Enter / Space / E] Select     [Esc] Back");
    draw_set_alpha(1.0);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    exit;
}

// ---------------------------------------------------------------
// NEW: Main menu (shown after the title video)
// ---------------------------------------------------------------
var _fade = clamp(menu_t / 20, 0, 1);
draw_sprite_stretched(spr_menu_bg, 0, 0, 0, room_width, room_height);

// darken the lower part a little so the buttons stand out
draw_set_alpha(0.35 * _fade);
draw_set_color(c_black);
draw_rectangle(0, 470, room_width, room_height, false);
draw_set_alpha(1.0);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

for (var i = 0; i < array_length(menu_items); i++) {
    var _bx = room_width / 2;
    var _by = menu_y + i * menu_gap;
    var _sel = (menu_idx == i) && (state == "menu");
    var _enabled = (i != 1) || has_save;
    var _w = 150, _h = 24;
    var _bob = _sel ? sin(current_time * 0.006) * 2 : 0;

    // button shadow + parchment body + gold border
    draw_set_alpha(_fade * 0.5);
    draw_set_color(c_black);
    draw_roundrect(_bx - _w + 4, _by - _h + 5 + _bob, _bx + _w + 4, _by + _h + 5 + _bob, false);
    draw_set_alpha(_fade);
    draw_set_color(_sel ? make_color_rgb(255, 244, 205) : make_color_rgb(236, 222, 190));
    if (!_enabled) draw_set_color(make_color_rgb(150, 140, 125));
    draw_roundrect(_bx - _w, _by - _h + _bob, _bx + _w, _by + _h + _bob, false);
    draw_set_color(_sel ? make_color_rgb(215, 160, 40) : make_color_rgb(140, 100, 50));
    draw_roundrect(_bx - _w, _by - _h + _bob, _bx + _w, _by + _h + _bob, true);
    if (_sel) draw_roundrect(_bx - _w + 2, _by - _h + 2 + _bob, _bx + _w - 2, _by + _h - 2 + _bob, true);

    // label
    var _label = menu_items[i];
    if (i == 1 && !has_save) _label = "Continue (no save yet)";
    draw_set_color(_enabled ? make_color_rgb(60, 38, 20) : make_color_rgb(95, 88, 80));
    draw_text_transformed(_bx, _by + _bob, _label, _sel ? 1.7 : 1.5, _sel ? 1.7 : 1.5, 0);

    // little leaf markers on the selected button
    if (_sel) {
        draw_set_color(make_color_rgb(90, 160, 70));
        draw_triangle(_bx - _w - 22, _by + _bob, _bx - _w - 8, _by - 7 + _bob, _bx - _w - 8, _by + 7 + _bob, false);
        draw_triangle(_bx + _w + 22, _by + _bob, _bx + _w + 8, _by - 7 + _bob, _bx + _w + 8, _by + 7 + _bob, false);
    }
}

// controls hint
draw_set_alpha(0.75 * _fade);
draw_set_color(c_white);
draw_text(room_width / 2, room_height - 14, "[W/S] or [Up/Down] Choose     [Enter / Space / E] Select     Mouse works too");
draw_set_alpha(1.0);

// ---------------------------------------------------------------
// Confirm box: New Game when a save exists
// ---------------------------------------------------------------
if (state == "confirm") {
    draw_set_alpha(0.6);
    draw_set_color(c_black);
    draw_rectangle(0, 0, room_width, room_height, false);
    draw_set_alpha(1.0);
    draw_set_color(make_color_rgb(246, 236, 210));
    draw_roundrect(340, 450, 940, 630, false);
    draw_set_color(make_color_rgb(170, 125, 55));
    draw_roundrect(340, 450, 940, 630, true);
    draw_roundrect(343, 453, 937, 627, true);
    draw_set_color(make_color_rgb(60, 38, 20));
    draw_text_transformed(640, 490, "Start a new game?", 1.6, 1.6, 0);
    draw_text(640, 525, "Your saved journal and progress will be erased.");
    for (var j = 0; j < 2; j++) {
        var _cx = 560 + j * 160;
        var _s = (confirm_idx == j);
        draw_set_color(_s ? make_color_rgb(255, 244, 205) : make_color_rgb(225, 210, 180));
        draw_roundrect(_cx - 65, 560, _cx + 65, 604, false);
        draw_set_color(_s ? make_color_rgb(215, 160, 40) : make_color_rgb(140, 100, 50));
        draw_roundrect(_cx - 65, 560, _cx + 65, 604, true);
        draw_set_color(make_color_rgb(60, 38, 20));
        draw_text_transformed(_cx, 582, (j == 0) ? "Yes" : "No", 1.5, 1.5, 0);
    }
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
