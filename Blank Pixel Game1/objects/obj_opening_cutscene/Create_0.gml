// 1. Set your exact desired widescreen game window dimensions (e.g., 1280x720)
var _target_w = 1280;
var _target_h = 720;

// 2. Force the actual Windows OS window container to resize
window_set_size(_target_w, _target_h);
window_set_caption("Flora Quest");   // NEW: game title in the window bar

// 3. Force the internal game drawing canvas to match that size perfectly
surface_resize(application_surface, _target_w, _target_h);

// 4. Play the Flora Quest title video first
// CHANGE: this object now runs the whole start-up flow:
//   "title"   -> the original Flora Quest title video
//   "menu"    -> main menu: New Game / Continue / Quit
//   "piano"   -> NEW: listen to / save the piano and violin duet (after finishing the game)
//   "confirm" -> asks before a New Game overwrites an existing save
//   "story"   -> the story intro video (only for New Game)
//   "ending"      -> NEW: ending video after the Winter exam
//   "certificate" -> NEW: Master Botanist certificate + credits
scr_audio_init();
state = "title";
if (variable_global_exists("play_ending") && global.play_ending) {
    global.play_ending = false;
    state = "ending";
    video_open("flora_quest_ending.mp4");
} else if (variable_global_exists("go_menu") && global.go_menu) {
    // NEW: "Save & Main Menu" from the pause menu goes straight to the menu (no title video)
    global.go_menu = false;
    state = "menu";
} else {
    video_open("6a0a9702-9ca5-4d4c-a310-99f04159e569.mp4");
}
video_enable_loop(false);
video_started = false;
cert_idx = 0;
last_mx = mouse_x;      // last mouse position (hover only reacts to real movement)
last_my = mouse_y;            // 0 = Keep Exploring, 1 = Main Menu

// Main menu
// CHANGE: "Piano & Violin" is only in the list after the game has been finished
menu_build = function() {
    menu_items = scr_piano_unlocked() ? ["New Game", "Continue", "Piano & Violin", "Quit"] : ["New Game", "Continue", "Quit"];
    menu_y   = (array_length(menu_items) == 4) ? 502 : 520;   // first button
    menu_gap = (array_length(menu_items) == 4) ? 54 : 62;     // space between buttons
};
menu_build();
menu_idx = 0;
menu_t = 0;              // frames since the menu appeared (fade-in + input delay)
confirm_idx = 1;         // 0 = Yes, 1 = No (default No, so a stray key never wipes the save)
has_save = scr_has_save();
if (has_save) menu_idx = 1;   // highlight Continue when there is something to continue

// Piano & Violin screen
piano_items = ["Play from the start", "Save music (MP3)", "Save sheet music (PDF)", "Back"];
piano_idx = 0;
piano_msg = "";          // result of the last save
