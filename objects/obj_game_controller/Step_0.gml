
/// STEP EVENT - obj_game_controller


// ==================================================
// SISTEMA DE PAUSA EN ROOMS DE JUEGO
// ==================================================

if (room != rm_menu) {

    // --------------------------------------------------
    // ENTRADAS
    // --------------------------------------------------

    var _up = keyboard_check_pressed(vk_up)
        || keyboard_check_pressed(ord("W"));

    var _down = keyboard_check_pressed(vk_down)
        || keyboard_check_pressed(ord("S"));

    var _confirm = keyboard_check_pressed(vk_enter)
        || keyboard_check_pressed(vk_space);

    var _escape = keyboard_check_pressed(vk_escape);
    var _back = keyboard_check_pressed(vk_backspace);

    var _mouse_x = device_mouse_x_to_gui(0);
    var _mouse_y = device_mouse_y_to_gui(0);

    var _mouse_click = mouse_check_button_pressed(mb_left);


    // --------------------------------------------------
    // ABRIR PAUSA
    // --------------------------------------------------

    if (pause_state == 0 && _escape) {

        var _can_pause = instance_exists(obj_player);

        if (_can_pause) {

            var _player = instance_find(obj_player, 0);

            if (_player.dead) {
                _can_pause = false;
            }
        }

        if (_can_pause) {

            pause_state = 1;
            pause_selection = 0;

            // Detener todas las instancias excepto este controlador.
            instance_deactivate_all(true);

            pause_instances_deactivated = true;

            exit;
        }
    }


    // --------------------------------------------------
    // MENU DE PAUSA
    // --------------------------------------------------

    if (pause_state == 1) {

        // ESC vuelve al juego.
        if (_escape || _back) {

            if (pause_instances_deactivated) {
                instance_activate_all();
            }

            pause_instances_deactivated = false;
            pause_state = 0;

            exit;
        }


        // Navegacion con teclado.
        if (_up) {

            pause_selection--;

            if (pause_selection < 0) {
                pause_selection = 3;
            }
        }

        if (_down) {

            pause_selection++;

            if (pause_selection > 3) {
                pause_selection = 0;
            }
        }


        // Detectar mouse sobre los botones.
        for (var i = 0; i < 4; i++) {

            var _button_y = pause_button_y[i];

            if (
                _mouse_x >= pause_button_left
                && _mouse_x <= pause_button_right
                && _mouse_y >= _button_y
                && _mouse_y <= _button_y + pause_button_height
            ) {
                pause_selection = i;
            }
        }


        // Confirmar seleccion.
        var _activate = _confirm || _mouse_click;

        if (_activate) {

            switch (pause_selection) {

                // CONTINUAR
                case 0:

                    if (pause_instances_deactivated) {
                        instance_activate_all();
                    }

                    pause_instances_deactivated = false;
                    pause_state = 0;

                break;


                // REINICIAR PARTIDA
                case 1:

                    if (pause_instances_deactivated) {
                        instance_activate_all();
                    }

                    pause_instances_deactivated = false;
                    pause_state = 0;

                    // Eliminar al jugador persistente.
                    if (instance_exists(obj_player)) {
                        with (obj_player) {
                            instance_destroy();
                        }
                    }

                    // Iniciar una partida completamente nueva.
                    room_goto(rm_maizal);

                break;


                // CONTROLES
                case 2:

                    pause_state = 2;

                break;


                // SALIR AL MENU
                case 3:

                    if (pause_instances_deactivated) {
                        instance_activate_all();
                    }

                    pause_instances_deactivated = false;
                    pause_state = 0;

                    // Descartar al jugador y su progreso.
                    if (instance_exists(obj_player)) {
                        with (obj_player) {
                            instance_destroy();
                        }
                    }

                    room_goto(rm_menu);

                break;
            }
        }

        exit;
    }


    // --------------------------------------------------
    // CONTROLES DESDE EL MENU DE PAUSA
    // --------------------------------------------------

    else if (pause_state == 2) {

        // Regresar al menu de pausa.
        if (_escape || _back || _confirm) {

            pause_state = 1;
            pause_selection = 2;

            exit;
        }


        // Detectar el boton para regresar.
        var _back_y = 600;

        if (
            _mouse_x >= pause_button_left
            && _mouse_x <= pause_button_right
            && _mouse_y >= _back_y
            && _mouse_y <= _back_y + pause_button_height
        ) {

            if (_mouse_click) {

                pause_state = 1;
                pause_selection = 2;

                exit;
            }
        }

        exit;
    }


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
// VARIABLES DE ENTRADA DEL MENU PRINCIPAL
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

    // Navegacion con teclado.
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


    // Cambio de dificultad.
    if (menu_selection == 1) {

        if (_left) {
            global.game_difficulty = 0;
        }

        if (_right) {
            global.game_difficulty = 1;
        }
    }


    // Detectar mouse sobre botones.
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


    // Confirmar con mouse o teclado.
    var _activate = _confirm || _mouse_click;

    if (_activate) {

        switch (menu_selection) {

            // JUGAR
            case 0:

                room_goto(rm_maizal);

            break;


            // DIFICULTAD
            case 1:

                if (_confirm) {

                    global.game_difficulty =
                        (global.game_difficulty == 0) ? 1 : 0;
                }

                if (_mouse_click) {

                    var _middle =
                        (menu_button_left + menu_button_right) * 0.5;

                    if (_mouse_x < _middle) {
                        global.game_difficulty = 0;
                    }
                    else {
                        global.game_difficulty = 1;
                    }
                }

            break;


            // CONTROLES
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
// PANTALLA DE OPCIONES DEL MENU PRINCIPAL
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


    // Boton para volver.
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
