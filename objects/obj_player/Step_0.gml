
// ==================================================
// STEP - OBJ_PLAYER
// ==================================================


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

    if (taking_damage) {
        dash_active = false;
        dash_timer = 0;
    }

    if (taking_damage || shield_locked) {

        attacking = false;
        casting_fireball = false;
        throwing_grenade = false;

        attack_hitbox_active = false;
    }

    player_update_movement();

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


    // ==================================================
    // CAMBIAR DE ROOM AL LLEGAR AL EXTREMO DERECHO
    // ==================================================

    if (bbox_right >= room_width - 10) {

        // --------------------------------------------------
        // BLOQUEAR SALIDA DE RM_JEFE_2
        // --------------------------------------------------

        if (room == rm_jefe_2) {

            var boss2 = instance_find(obj_boss_2, 0);

            if (boss2 == noone || !boss2.is_dead) {

                x = room_width - 10 - (bbox_right - x);

                exit;
            }
        }


        // --------------------------------------------------
        // BLOQUEAR SALIDA DE RM_JEFE_3
        // ES LA ÚLTIMA HABITACIÓN
        // --------------------------------------------------

        if (room == rm_jefe_3) {

            x = room_width - 10 - (bbox_right - x);

            exit;
        }


        // --------------------------------------------------
        // TRANSICIONES DE LAS HABITACIONES ANTERIORES
        // --------------------------------------------------

        if (room == rm_maizal) {
            room_goto(rm_jefe_1);
        }
        else if (room == rm_jefe_1) {
            room_goto(rm_jefe_2);
        }
        else if (room == rm_jefe_2) {
            room_goto(rm_jefe_3);
        }

        exit;
    }
}


// ==================================================
// ACTUALIZAR ESTADO Y ANIMACIÓN
// ==================================================

player_update_state();
player_update_animation();
