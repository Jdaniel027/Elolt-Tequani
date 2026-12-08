
// ==================================================
// STEP - OBJ_ABILITY_MESSAGE
// ==================================================


// ==================================================
// CONTROL DE APERTURA
// ==================================================

message_open_timer += delta_time / 1000000;

if (message_open_timer < message_close_delay) {
    exit;
}


// ==================================================
// MODO 0: MENSAJE DE HABILIDAD
// ==================================================

if (message_mode == 0) {

    if (keyboard_check_pressed(vk_enter)) {

        if (
            player_owner != noone
            && instance_exists(player_owner)
        ) {

            player_owner.ability_message_open = false;
            player_owner.player_locked = false;

            show_debug_message("JUGADOR DESBLOQUEADO");
        }

        instance_destroy();
        exit;
    }
}


// ==================================================
// MODO 1: DIÁLOGO DE JEFE
// ==================================================

else if (message_mode == 1) {

    // ----------------------------------------------
    // ACTUALIZAR ESCRITURA PROGRESIVA
    // ----------------------------------------------

    dialogue_typing_timer += delta_time / 1000000;

    dialogue_visible_characters = min(
        string_length(message_text),
        floor(
            dialogue_typing_timer
            / dialogue_typing_interval
        )
    );


    // ----------------------------------------------
    // DETECTAR CONTINUAR
    // ----------------------------------------------

    var continue_pressed = (
        keyboard_check_pressed(vk_enter)
        || keyboard_check_pressed(vk_space)
    );

    if (continue_pressed) {

        var total_characters = string_length(message_text);


        // ------------------------------------------
        // SI TODAVÍA SE ESCRIBE, MOSTRAR TODO
        // ------------------------------------------

        if (dialogue_visible_characters < total_characters) {

            dialogue_visible_characters = total_characters;

            dialogue_typing_timer =
                total_characters * dialogue_typing_interval;
        }


        // ------------------------------------------
        // TEXTO COMPLETO: SIGUIENTE PÁGINA
        // ------------------------------------------

        else {

            dialogue_page_index++;

            // Todavía quedan páginas.
            if (dialogue_page_index < array_length(dialogue_pages)) {

                message_text =
                    dialogue_pages[dialogue_page_index];

                dialogue_visible_characters = 0;
                dialogue_typing_timer = 0;
            }


            // --------------------------------------
            // TERMINAR DIÁLOGO
            // --------------------------------------

            else {

                // ----------------------------------
                // MARCAR PRESENTACIÓN COMO VISTA
                // ----------------------------------

                if (
                    player_owner != noone
                    && instance_exists(player_owner)
                ) {

                    player_owner.boss1_intro_seen = true;

                    player_owner.ability_message_open = false;
                    player_owner.player_locked = false;

                    show_debug_message(
                        "DIÁLOGO: Jugador desbloqueado"
                    );
                }


                // ----------------------------------
                // PERMITIR QUE EL JEFE COMIENCE
                // ----------------------------------

                if (
                    boss_owner != noone
                    && instance_exists(boss_owner)
                ) {

                    boss_owner.dialogue_active = false;

                    // Pausa antes de reanudar el combate.
                    boss_owner.post_dialogue_pause = 0.0;

                    boss_owner.attack_counter = 0;
                    boss_owner.attack_ready = false;

                    show_debug_message(
                        "DIÁLOGO: Presentación terminada"
                    );
                }


                instance_destroy();
                exit;
            }
        }
    }
}
