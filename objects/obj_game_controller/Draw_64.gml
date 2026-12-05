
/// DRAW GUI EVENT - obj_game_controller


// ==================================================
// CONFIGURACION GENERAL
// ==================================================

draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_alpha(1);
draw_set_color(c_white);


// ==================================================
// PAUSA DENTRO DE LAS ROOMS DE JUEGO
// ==================================================

if (room != rm_menu) {

    // Si no hay pausa, no dibujar nada.
    if (pause_state == 0) {
        exit;
    }


    // --------------------------------------------------
    // OSCURECER EL JUEGO CONGELADO
    // --------------------------------------------------

    draw_set_alpha(0.70);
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


    // --------------------------------------------------
    // PANTALLA DE CONTROLES DESDE LA PAUSA
    // --------------------------------------------------

    if (pause_state == 2) {

        draw_set_color(c_yellow);

        draw_text(
            640,
            135,
            "CONTROLES"
        );


        // Tabla de controles.
        var _table_left = 390;
        var _table_right = 890;
        var _table_top = 245;
        var _row_height = 58;
        var _table_bottom = _table_top + (_row_height * 5);


        // Fondo.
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


        // Borde.
        draw_set_color(c_yellow);

        draw_rectangle(
            _table_left,
            _table_top,
            _table_right,
            _table_bottom,
            true
        );


        // Controles disponibles.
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


            // Separadores.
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
            draw_set_halign(fa_left);
            draw_set_color(c_white);

            draw_text(
                _table_left + 25,
                _row_center,
                _control_names[i]
            );


            // Tecla.
            draw_set_halign(fa_right);
            draw_set_color(c_yellow);

            draw_text(
                _table_right - 25,
                _row_center,
                _control_keys[i]
            );
        }


        // Indicacion para regresar.
        draw_set_halign(fa_center);
        draw_set_color(c_yellow);

        draw_text(
            640,
            640,
            "ENTER O ESC - VOLVER A PAUSA"
        );


        draw_set_color(c_white);
        draw_set_alpha(1);
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);

        exit;
    }


    // --------------------------------------------------
    // TITULO DEL MENU DE PAUSA
    // --------------------------------------------------

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_yellow);

    draw_text(
        640,
        175,
        "JUEGO EN PAUSA"
    );


    // --------------------------------------------------
    // BOTONES DE PAUSA
    // --------------------------------------------------

    var _pause_labels = [
        "CONTINUAR",
        "REINICIAR PARTIDA",
        "CONTROLES",
        "SALIR AL MENU"
    ];


    for (var i = 0; i < 4; i++) {

        var _top = pause_button_y[i];
        var _bottom = _top + pause_button_height;

        var _selected = (pause_selection == i);


        // Fondo del boton.
        if (_selected) {
            draw_set_color(make_color_rgb(130, 85, 20));
        }
        else {
            draw_set_color(make_color_rgb(25, 25, 25));
        }

        draw_set_alpha(0.90);

        draw_rectangle(
            pause_button_left,
            _top,
            pause_button_right,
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
            pause_button_left,
            _top,
            pause_button_right,
            _bottom,
            true
        );


        // Texto.
        draw_set_color(c_white);

        draw_text(
            640,
            _top + 27,
            _pause_labels[i]
        );
    }


    // --------------------------------------------------
    // INDICACION
    // --------------------------------------------------

    draw_set_color(c_white);

    draw_text(
        640,
        640,
        "W/S O FLECHAS PARA NAVEGAR - ENTER PARA SELECCIONAR"
    );


    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);

    exit;
}


// ==================================================
// FONDO PANORAMICO DEL MENU PRINCIPAL
// ==================================================

draw_clear(c_black);

var _background_width = sprite_get_width(Fondo);
var _background_height = sprite_get_height(Fondo);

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
// PANTALLA DE OPCIONES DEL MENU PRINCIPAL
// ==================================================

if (menu_screen == 1) {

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


    // Tabla.
    var _table_left = 390;
    var _table_right = 890;
    var _table_top = 245;
    var _row_height = 58;
    var _table_bottom = _table_top + (_row_height * 5);


    // Fondo.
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


    // Borde.
    draw_set_color(c_yellow);

    draw_rectangle(
        _table_left,
        _table_top,
        _table_right,
        _table_bottom,
        true
    );


    // Controles.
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


        if (i > 0) {

            draw_set_color(make_color_rgb(100, 100, 100));

            draw_line(
                _table_left,
                _row_top,
                _table_right,
                _row_top
            );
        }


        draw_set_color(c_white);
        draw_set_halign(fa_left);

        draw_text(
            _table_left + 25,
            _row_center,
            _control_names[i]
        );


        draw_set_halign(fa_right);
        draw_set_color(c_yellow);

        draw_text(
            _table_right - 25,
            _row_center,
            _control_keys[i]
        );
    }


    // Indicacion.
    draw_set_halign(fa_center);
    draw_set_color(c_yellow);

    draw_text(
        640,
        640,
        "ENTER O ESC - VOLVER"
    );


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
// BOTONES DEL MENU PRINCIPAL
// ==================================================

for (var i = 0; i < 4; i++) {

    var _top = menu_button_y[i];
    var _bottom = _top + menu_button_height;

    var _selected = (menu_selection == i);


    // Fondo.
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

            draw_text(
                545,
                _top + 27,
                "NORMAL"
            );


            if (global.game_difficulty == 1) {
                draw_set_color(c_yellow);
            }
            else {
                draw_set_color(c_white);
            }

            draw_text(
                735,
                _top + 27,
                "HARDCORE"
            );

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
    "W/S O FLECHAS PARA NAVEGAR - ESPACIO PARA SELECCIONAR"
);


// ==================================================
// RESTAURAR DIBUJO
// ==================================================

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
