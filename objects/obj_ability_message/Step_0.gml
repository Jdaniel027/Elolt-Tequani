
/// STEP - OBJ_ABILITY_MESSAGE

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

    // ACTUALIZAR ESCRITURA PROGRESIVA

    dialogue_typing_timer += delta_time / 1000000;

    dialogue_visible_characters = min(
        string_length(message_text),
        floor(
            dialogue_typing_timer
            / dialogue_typing_interval
        )
    );
// ==========================================
// ESCRITURA PROGRESIVA
// ==========================================

var previous_characters = dialogue_visible_characters;

dialogue_typing_timer += delta_time / 1000000;

dialogue_visible_characters = min(
    string_length(message_text),
    floor(
        dialogue_typing_timer
        / dialogue_typing_interval
    )
);

// ==========================================
// SONIDO DE ESCRITURA
// ==========================================

if (dialogue_visible_characters > previous_characters) {

    dialogue_sound_timer -= delta_time / 1000000;

    if (dialogue_sound_timer <= 0) {

        audio_play_sound(snd_dialog, 1, false);

        dialogue_sound_timer = dialogue_sound_interval;
    }
}

    // DETECTAR CONTINUAR

    var continue_pressed = (
        keyboard_check_pressed(vk_enter)
        || keyboard_check_pressed(vk_space)
    );

    if (continue_pressed) {

        var total_characters = string_length(message_text);

        // SI TODAVÍA SE ESCRIBE, MOSTRAR TODO

        if (dialogue_visible_characters < total_characters) {

            dialogue_visible_characters = total_characters;

            dialogue_typing_timer =
                total_characters * dialogue_typing_interval;
        }

        // TEXTO COMPLETO: SIGUIENTE PÁGINA

        else {

            dialogue_page_index++;

            if (dialogue_page_index < array_length(dialogue_pages)) {

                message_text =
                    dialogue_pages[dialogue_page_index];

                dialogue_visible_characters = 0;
                dialogue_typing_timer = 0;
				dialogue_sound_timer = 0;
				dialogue_last_sound_character = 0;
            }

            // TERMINAR DIÁLOGO

            else {

                // MARCAR LA PRESENTACIÓN CORRESPONDIENTE

                if (
                    player_owner != noone
                    && instance_exists(player_owner)
                ) {

                    if (
                        boss_owner != noone
                        && instance_exists(boss_owner)
                    ) {

                        if (boss_owner.object_index == obj_boss_1) {
                            player_owner.boss1_intro_seen = true;
                        }
                        else if (boss_owner.object_index == obj_boss_2) {
                            player_owner.boss2_intro_seen = true;
                        }
                    }

                    player_owner.ability_message_open = false;
                    player_owner.player_locked = false;

                    show_debug_message(
                        "DIÁLOGO: Jugador desbloqueado"
                    );
                }


                // PERMITIR QUE EL JEFE COMIENCE

                if (
                    boss_owner != noone
                    && instance_exists(boss_owner)
                ) {

                    boss_owner.dialogue_active = false;
                    boss_owner.post_dialogue_pause = 0.5;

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
