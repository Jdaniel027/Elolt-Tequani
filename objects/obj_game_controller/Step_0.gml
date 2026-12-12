
// ==================================================
// STEP EVENT - obj_game_controller
// ==================================================


// ==================================================
// PANTALLA DE CARGA
// ==================================================

if (room == rm_loading) {

    loading_elapsed_frames++;

    var _texture_count = array_length(loading_textures);

    if (loading_texture_index < _texture_count) {

        // Precargar una página por Step para repartir el trabajo.
        var _texture_page = loading_textures[loading_texture_index];

        texture_prefetch(_texture_page);

        loading_texture_index++;

        show_debug_message(
            "PRECARGA: "
            + string(loading_texture_index)
            + " / "
            + string(_texture_count)
        );
    }
    else {

        loading_complete = true;
    }


    // Esperar al menos un segundo antes de mostrar el menú.
    if (
        loading_complete
        && loading_elapsed_frames >= loading_min_frames
        && !loading_finished_once
    ) {

        loading_finished_once = true;

        show_debug_message("PRECARGA COMPLETADA.");

        room_goto(rm_menu);
    }

    exit;
}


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

            instance_deactivate_all(true);

            pause_instances_deactivated = true;

            exit;
        }
    }


    // --------------------------------------------------
    // MENU DE PAUSA
    // --------------------------------------------------

    if (pause_state == 1) {

        if (_escape || _back) {

            if (pause_instances_deactivated) {
                instance_activate_all();
            }

            pause_instances_deactivated = false;
            pause_state = 0;

            exit;
        }


        // NAVEGACION CON TECLADO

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


        // DETECTAR MOUSE SOBRE LOS BOTONES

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


        // CONFIRMAR SELECCION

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

                    if (instance_exists(obj_player)) {
                        with (obj_player) {
                            instance_destroy();
                        }
                    }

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

        if (_escape || _back || _confirm) {

            pause_state = 1;
            pause_selection = 2;

            exit;
        }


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

    // NAVEGACION CON TECLADO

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


    // CAMBIO DE DIFICULTAD

    if (menu_selection == 1) {

        if (_left) {
            global.game_difficulty = 0;
        }

        if (_right) {
            global.game_difficulty = 1;
        }
    }


    // DETECTAR MOUSE SOBRE BOTONES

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


    // CONFIRMAR CON MOUSE O TECLADO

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

    // VOLVER CON ESC O RETROCESO

    if (
        keyboard_check_pressed(vk_escape)
        || keyboard_check_pressed(vk_backspace)
    ) {

        menu_screen = 0;
        menu_selection = 2;
    }


    // BOTON PARA VOLVER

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


    // VOLVER CON ENTER O ESPACIO

    if (_confirm) {

        menu_screen = 0;
        menu_selection = 2;
    }
}
