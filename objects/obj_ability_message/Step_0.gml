
// ==================================================
// STEP - OBJ_ABILITY_MESSAGE
// ==================================================

// Evitar que se cierre inmediatamente.
message_open_timer += delta_time / 1000000;

if (message_open_timer < message_close_delay) {
    exit;
}

// Cerrar con ENTER.
if (keyboard_check_pressed(vk_enter)) {

    if (
        player_owner != noone
        && instance_exists(player_owner)
    ) {

        player_owner.ability_message_open = false;

        show_debug_message("JUGADOR DESBLOQUEADO");
    }

    instance_destroy();
}
