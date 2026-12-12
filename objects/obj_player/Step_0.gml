
// ==================================================
// ACTUALIZAR TEMPORIZADORES
// ==================================================
player_update_timers();


// ==================================================
// ACTUALIZAR SUELO Y ESCUDO
// ==================================================
player_check_ground();
player_update_shield();


// ==================================================
// BLOQUEO TOTAL
// Mensaje de habilidad o muerte
// ==================================================

if (ability_message_open || dead) {

    move = 0;
    vertical_speed = 0;

    dash_active = false;
    dash_timer = 0;

    attacking = false;
    casting_fireball = false;
    throwing_grenade = false;

    attack_hitbox_active = false;
}


// ==================================================
// BLOQUEO PARCIAL
// Daño o animaciones del escudo
// ==================================================

else if (taking_damage || shield_locked || shield_active) {

    move = 0;

    // Si recibe daño, cancelar el dash.
    if (taking_damage) {
        dash_active = false;
        dash_timer = 0;
    }

    // Cancelar acciones durante daño o animaciones
    // de activación, ruptura y desactivación.
    if (taking_damage || shield_locked) {

        attacking = false;
        casting_fireball = false;
        throwing_grenade = false;

        attack_hitbox_active = false;
    }

    // Mantener movimiento y gravedad.
    player_update_movement();

    // IMPORTANTE:
    // Comprobar los ataques enemigos mientras
    // el escudo está activo para reducir su durabilidad.
    if (shield_active) {
        player_receive_damage();
    }
}


// ==================================================
// MOVIMIENTO NORMAL
// ==================================================

else if (!player_locked) {

    // Leer controles.
    player_read_input();

    // Iniciar ataques y habilidades.
    player_start_actions();

    // Movimiento, salto, gravedad y colisiones.
    player_update_movement();

    // Crear proyectiles.
    player_spawn_projectiles();

    // Actualizar ataque cuerpo a cuerpo.
    player_update_melee();

    // Comprobar daño recibido.
    player_receive_damage();


    // ==================================================
    // LIMITES DE LA ROOM
    // ==================================================

    // Evitar salir por la izquierda.
    if (bbox_left < 0) {
        x -= bbox_left;
    }

    // Cambiar de room al llegar al extremo derecho.
    // ==================================================
// CAMBIAR DE ROOM AL LLEGAR AL EXTREMO DERECHO
// ==================================================

if (bbox_right >= room_width - 10) {

    // BLOQUEAR SALIDA DE RM_JEFE_2
    // El jugador debe derrotar al jefe antes de continuar.
    if (room == rm_jefe_2) {

        var boss2 = instance_find(obj_boss_2, 0);

        // Si el jefe no existe o todavía no ha terminado su muerte,
        // no permitir avanzar.
        if (boss2 == noone || !boss2.is_dead) {
            x = room_width - 10 - (bbox_right - x);
            exit;
        }
    }

    if (room == rm_maizal) {
        room_goto(rm_jefe_1);
    }
    else if (room == rm_jefe_1) {
        room_goto(rm_jefe_2);
    }
    else if (room == rm_jefe_2) {
        room_goto(rm_jefe_3);
    }
    else if (room == rm_jefe_3) {
        room_goto(rm_jefe_4);
    }

    exit;
}
}


// ==================================================
// ACTUALIZAR ESTADO Y ANIMACIÓN
// ==================================================

player_update_state();
player_update_animation();
