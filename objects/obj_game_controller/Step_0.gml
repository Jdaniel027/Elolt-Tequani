
/// STEP EVENT - obj_game_controller

// ==================================================
// EVITAR EJECUTAR EL MENU FUERA DE rm_menu
// ==================================================

if (room != rm_menu) {

    // ==================================================
    // PRECARGA PROGRESIVA DE TEXTURAS
    // ==================================================

    if (prefetch_delay > 0) {
        prefetch_delay--;
        exit;
    }

    // Precargar el fondo de rm_maizal desde el menú.
    if (!prefetch_frente && sprite_frente != -1) {
        var _result_frente = sprite_prefetch(sprite_frente);

        show_debug_message(
            "PRECARGA Frente: " + string(_result_frente)
        );

        prefetch_frente = true;
    }

    // Precargar el fondo del primer jefe durante rm_maizal.
    if (room == rm_maizal && !prefetch_jefe_1) {
        if (sprite_frente_jefe_1 != -1) {
            var _result_jefe_1 = sprite_prefetch(sprite_frente_jefe_1);

            show_debug_message(
                "PRECARGA Frente_jefe_1: " + string(_result_jefe_1)
            );

            prefetch_jefe_1 = true;
        }
    }

    // Precargar el fondo del segundo jefe durante rm_jefe_1.
    if (room == rm_jefe_1 && !prefetch_jefe_2) {
        if (sprite_frente_jefe_2 != -1) {
            var _result_jefe_2 = sprite_prefetch(sprite_frente_jefe_2);

            show_debug_message(
                "PRECARGA Frente_jefe_2: " + string(_result_jefe_2)
            );

            prefetch_jefe_2 = true;
        }
    }

    // Precargar el fondo del tercer jefe durante rm_jefe_2.
    if (room == rm_jefe_2 && !prefetch_jefe_3) {
        if (sprite_frente_jefe_3 != -1) {
            var _result_jefe_3 = sprite_prefetch(sprite_frente_jefe_3);

            show_debug_message(
                "PRECARGA Frente_jefe_3: " + string(_result_jefe_3)
            );

            prefetch_jefe_3 = true;
        }
    }

    // Precargar el fondo del cuarto jefe durante rm_jefe_3.
    if (room == rm_jefe_3 && !prefetch_jefe_4) {
        if (sprite_frente_jefe_4 != -1) {
            var _result_jefe_4 = sprite_prefetch(sprite_frente_jefe_4);

            show_debug_message(
                "PRECARGA Frente_jefe_4: " + string(_result_jefe_4)
            );

            prefetch_jefe_4 = true;
        }
    }

    exit;
}


// ==================================================
// VARIABLES DE ENTRADA
// ==================================================

var _up = keyboard_check_pressed(vk_up)
    || keyboard_check_pressed(ord("W"));

var _down = keyboard_check_pressed(vk_down)
    || keyboard_check_pressed(ord("S"));

var _left = keyboard_check_pressed(vk_left)
    || keyboard_check_pressed(ord("A"));

var _right = keyboard_check_pressed(vk_right)
    || keyboard_check_pressed(ord("D"));

var _confirm = keyboard_check_pressed(vk_enter)
    || keyboard_check_pressed(vk_space);

var _mouse_x = device_mouse_x_to_gui(0);
var _mouse_y = device_mouse_y_to_gui(0);

var _mouse_click = mouse_check_button_pressed(mb_left);


// ==================================================
// NAVEGACION DEL MENU PRINCIPAL
// ==================================================

if (menu_screen == 0) {

    // ------------------------------
    // NAVEGACION CON TECLADO
    // ------------------------------

    if (_up) {
        menu_selection--;

        if (menu_selection < 0) {
            menu_selection = 3;
        }
    }

    if (_down) {
        menu_selection++;

        if (menu_selection > 3) {
            menu_selection = 0;
        }
    }

    // ------------------------------
    // CAMBIO DE DIFICULTAD
    // ------------------------------

    if (menu_selection == 1) {

        if (_left) {
            global.game_difficulty = 0;
        }

        if (_right) {
            global.game_difficulty = 1;
        }
    }

    // ------------------------------
    // DETECTAR MOUSE SOBRE BOTONES
    // ------------------------------

    for (var i = 0; i < 4; i++) {

        var _button_y = menu_button_y[i];

        if (
            _mouse_x >= menu_button_left
            && _mouse_x <= menu_button_right
            && _mouse_y >= _button_y
            && _mouse_y <= _button_y + menu_button_height
        ) {
            menu_selection = i;
        }
    }

    // ------------------------------
    // CONFIRMAR CON MOUSE O TECLADO
    // ------------------------------

    var _activate = _confirm || _mouse_click;

    if (_activate) {

        switch (menu_selection) {

            // JUGAR
            case 0:

                // Iniciar una partida nueva.
                room_goto(rm_maizal);

            break;


            // DIFICULTAD
            case 1:

                // Con teclado, alternar dificultad.
                if (_confirm) {
                    global.game_difficulty =
                        (global.game_difficulty == 0) ? 1 : 0;
                }

                // Con mouse, seleccionar la mitad correspondiente.
                if (_mouse_click) {

                    var _middle = (menu_button_left + menu_button_right) * 0.5;

                    if (_mouse_x < _middle) {
                        global.game_difficulty = 0;
                    }
                    else {
                        global.game_difficulty = 1;
                    }
                }

            break;


            // OPCIONES
            case 2:

                menu_screen = 1;
                menu_selection = 0;

            break;


            // SALIR
            case 3:

                game_end();

            break;
        }
    }
}


// ==================================================
// PANTALLA DE OPCIONES
// ==================================================

else if (menu_screen == 1) {

    // Volver con ESC o retroceso.
    if (
        keyboard_check_pressed(vk_escape)
        || keyboard_check_pressed(vk_backspace)
    ) {
        menu_screen = 0;
        menu_selection = 2;
    }

    // Botón para volver.
    var _back_y = 600;

    if (
        _mouse_x >= menu_button_left
        && _mouse_x <= menu_button_right
        && _mouse_y >= _back_y
        && _mouse_y <= _back_y + menu_button_height
    ) {
        menu_selection = 0;

        if (_mouse_click) {
            menu_screen = 0;
            menu_selection = 2;
        }
    }

    // Volver con Enter o Espacio.
    if (_confirm) {
        menu_screen = 0;
        menu_selection = 2;
    }
}
