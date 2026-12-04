
// ==================================================
// POSICIONAR JUGADOR AL ENTRAR A UNA HABITACION
// ==================================================

if (object_exists(obj_player_spawn)) {

    var spawn = instance_find(obj_player_spawn, 0);

    if (spawn != noone) {

        // Posición de aparición.
        x = spawn.x;
        y = spawn.y;

        // Reiniciar movimiento.
        move = 0;
        vertical_speed = 0;
        on_ground = false;

        // Cancelar dash.
        dash_active = false;
        dash_timer = 0;

        // Cancelar acciones.
        attacking = false;
        casting_fireball = false;
        throwing_grenade = false;

        attack_hitbox_active = false;
    }
    else {
        show_debug_message(
            "ADVERTENCIA: No hay obj_player_spawn en esta habitación."
        );
    }
}
else {
    show_debug_message(
        "ERROR: No existe el objeto obj_player_spawn."
    );
}
