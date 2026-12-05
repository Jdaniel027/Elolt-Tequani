
if (room != rm_menu) {
    exit;
}

// ==================================================
// CONFIGURACION GENERAL
// ==================================================

draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_alpha(1);
draw_set_color(c_white);


// ==================================================
// FONDO PANORAMICO
// ==================================================

draw_clear(c_black);

var _background_width = sprite_get_width(Fondo);
var _background_height = sprite_get_height(Fondo);

// Escalar usando la altura para llenar los 720 px.
// La imagen se recortara por los lados.

var _scale = menu_height / _background_height;

var _scaled_width = _background_width * _scale;

var _background_x =
    (menu_width - _scaled_width) * 0.5;

var _background_y = 0;

draw_sprite_ext(
    Fondo,
    0,
    _background_x,
    _background_y,
    _scale,
    _scale,
    0,
    c_white,
    1
);


// ==================================================
// OSCURECER FONDO
// ==================================================

draw_set_alpha(0.35);
draw_set_color(c_black);

draw_rectangle(
    0,
    0,
    menu_width,
    menu_height,
    false
);

draw_set_alpha(1);
draw_set_color(c_white);


// ==================================================
// PANTALLA DE OPCIONES
// ==================================================

if (menu_screen == 1) {

    // Titulo.
    draw_set_color(c_yellow);

    draw_text(
        640,
        135,
        "CONTROLES"
    );

    draw_set_color(c_white);

    draw_text(
        640,
        205,
        ""
    );


    // --------------------------------------------------
    // TABLA DE CONTROLES
    // --------------------------------------------------

    var _table_left = 390;
    var _table_right = 890;
    var _table_top = 245;
    var _row_height = 58;
    var _table_bottom = _table_top + (_row_height * 5);

    // Fondo de la tabla.
    draw_set_color(make_color_rgb(25, 25, 25));
    draw_set_alpha(0.90);

    draw_rectangle(
        _table_left,
        _table_top,
        _table_right,
        _table_bottom,
        false
    );

    draw_set_alpha(1);


    // Borde exterior.
    draw_set_color(c_yellow);

    draw_rectangle(
        _table_left,
        _table_top,
        _table_right,
        _table_bottom,
        true
    );


    // --------------------------------------------------
    // FILAS Y CONTROLES
    // --------------------------------------------------

    var _control_names = [
        "MOVIMIENTO",
        "SALTAR",
        "ATAQUE",
        "ATAQUE HACIA ARRIBA",
        "ESCUDO"
    ];

    var _control_keys = [
        "A / D",
        "ESPACIO",
        "J",
        "W + J",
        "E"
    ];

    for (var i = 0; i < 5; i++) {

        var _row_top = _table_top + (i * _row_height);
        var _row_center = _row_top + (_row_height * 0.5);

        // Separadores horizontales.
        if (i > 0) {

            draw_set_color(make_color_rgb(100, 100, 100));

            draw_line(
                _table_left,
                _row_top,
                _table_right,
                _row_top
            );
        }

        // Nombre de la accion.
        draw_set_color(c_white);

        draw_set_halign(fa_left);

        draw_text(
            _table_left + 25,
            _row_center,
            _control_names[i]
        );

        // Tecla correspondiente.
        draw_set_halign(fa_right);
        draw_set_color(c_yellow);

        draw_text(
            _table_right - 25,
            _row_center,
            _control_keys[i]
        );
    }


    // --------------------------------------------------
    // INDICACION PARA VOLVER
    // --------------------------------------------------

    draw_set_halign(fa_center);
    draw_set_color(c_yellow);

    draw_text(
        640,
        640,
        "ENTER O ESC - VOLVER"
    );

    // Restaurar configuracion de dibujo.
    draw_set_color(c_white);
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);

    exit;
}


// ==================================================
// TITULO DEL MENU PRINCIPAL
// ==================================================

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_color(c_yellow);

draw_text(
    640,
    150,
    "ELOLT-TEQUANI"
);


// ==================================================
// BOTONES
// ==================================================

for (var i = 0; i < 4; i++) {

    var _top = menu_button_y[i];
    var _bottom = _top + menu_button_height;

    var _selected = (menu_selection == i);

    // Fondo del boton.
    if (_selected) {
        draw_set_color(make_color_rgb(130, 85, 20));
    }
    else {
        draw_set_color(make_color_rgb(25, 25, 25));
    }

    draw_set_alpha(0.85);

    draw_rectangle(
        menu_button_left,
        _top,
        menu_button_right,
        _bottom,
        false
    );

    draw_set_alpha(1);

    // Borde.
    if (_selected) {
        draw_set_color(c_yellow);
    }
    else {
        draw_set_color(c_white);
    }

    draw_rectangle(
        menu_button_left,
        _top,
        menu_button_right,
        _bottom,
        true
    );

    // Texto.
    draw_set_color(c_white);

    switch (i) {

        case 0:

            draw_text(
                640,
                _top + 27,
                "JUGAR"
            );

        break;

        case 1:

            if (global.game_difficulty == 0) {
                draw_set_color(c_yellow);
            }
            else {
                draw_set_color(c_white);
            }

            draw_text(545, _top + 27, "NORMAL");

            if (global.game_difficulty == 1) {
                draw_set_color(c_yellow);
            }
            else {
                draw_set_color(c_white);
            }

            draw_text(735, _top + 27, "HARDCORE");

            draw_set_color(c_white);

            draw_line(
                640,
                _top + 5,
                640,
                _bottom - 5
            );

        break;

        case 2:

            draw_text(
                640,
                _top + 27,
                "CONTROLES"
            );

        break;

        case 3:

            draw_text(
                640,
                _top + 27,
                "SALIR"
            );

        break;
    }
}


// ==================================================
// INDICACION DEL MENU PRINCIPAL
// ==================================================

draw_set_color(c_white);

draw_text(
    640,
    650,
    "W / S O FLECHAS PARA NAVEGAR - ENTER PARA SELECCIONAR"
);


// ==================================================
// RESTAURAR DIBUJO
// ==================================================

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
