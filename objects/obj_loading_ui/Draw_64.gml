
// ==================================================
// DRAW GUI - obj_loading_ui
// ==================================================

var _controller = instance_find(obj_game_controller, 0);

if (_controller == noone) {
    exit;
}

var _screen_width = 1280;
var _screen_height = 720;


// ==================================================
// PROGRESO
// ==================================================

var _total = array_length(_controller.loading_textures);

var _progress = 1;

if (_total > 0) {

    _progress = clamp(
        _controller.loading_texture_index / _total,
        0,
        1
    );
}


// ==================================================
// TEXTO DISCRETO
// ==================================================

draw_set_alpha(0.75);
draw_set_color(c_white);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_text(
    _screen_width * 0.5,
    _screen_height - 85,
    "Cargando..."
);


// ==================================================
// BARRA DE PROGRESO
// ==================================================

var _bar_width = 220;
var _bar_height = 3;

var _bar_x = (_screen_width - _bar_width) * 0.5;
var _bar_y = _screen_height - 65;


// FONDO DE LA BARRA

draw_set_alpha(0.35);
draw_set_color(c_white);

draw_rectangle(
    _bar_x,
    _bar_y,
    _bar_x + _bar_width,
    _bar_y + _bar_height,
    false
);


// PROGRESO

draw_set_alpha(0.85);
draw_set_color(c_white);

draw_rectangle(
    _bar_x,
    _bar_y,
    _bar_x + (_bar_width * _progress),
    _bar_y + _bar_height,
    false
);


// ==================================================
// RESTAURAR DIBUJO
// ==================================================

draw_set_alpha(1);
draw_set_color(c_white);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
