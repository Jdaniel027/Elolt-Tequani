
// ==================================================
// MOVIMIENTO Y COLISIÓN
// ==================================================

if (!landed) {

    // GRAVEDAD
    vertical_speed += gravity_force;

    // ------------------------------------------
    // MOVIMIENTO HORIZONTAL
    // ------------------------------------------

    var next_x = x + horizontal_speed;

    if (!projectile_meets_wall(
        next_x,
        y,
        orb_collision_radius
    )) {

        x = next_x;

    } else {

        horizontal_speed *= -0.5;
    }

    // ------------------------------------------
    // MOVIMIENTO VERTICAL
    // ------------------------------------------

    var next_y = y + vertical_speed;

    if (!projectile_meets_wall(
        x,
        next_y,
        orb_collision_radius
    )) {

        y = next_y;

    }

    else if (vertical_speed > 0) {

        // COLOCAR EL ORBE SOBRE EL SUELO
        while (!projectile_meets_wall(
            x,
            y + 1,
            orb_collision_radius
        )) {

            y += 1;
        }

        bounce_count += 1;

        // PRIMER REBOTE
        if (bounce_count <= max_bounces) {

            vertical_speed = -2;
            horizontal_speed *= 0.4;
        }

        // TERMINAR REBOTES
        else {

            vertical_speed = 0;
            horizontal_speed = 0;

            landed = true;

            float_start_timer = 0;
        }
    }

    else {

        vertical_speed = 0;
    }
}


// ==================================================
// ANIMACIÓN CUANDO ESTÁ EN EL SUELO
// ==================================================

else {

    // ESPERAR ANTES DE COMENZAR A FLOTAR
    float_start_timer += delta_time / 1000000;

    if (float_start_timer >= 0.5) {

        float_timer += 0.08;
        rotation_angle += 2;
    }
}


// ==================================================
// ANIMACIÓN ARCOÍRIS
// ==================================================

orb_hue = (orb_hue + 2) mod 256;


// ==========================================
// RECOGIDA DEL ORBE
// ==========================================

var player = instance_nearest(x, y, obj_player);

if (player != noone) {

    // Obtener el punto más cercano de la hitbox
    // del jugador respecto al centro del orbe.
    var closest_x = clamp(
        x,
        player.bbox_left,
        player.bbox_right
    );

    var closest_y = clamp(
        y,
        player.bbox_top,
        player.bbox_bottom
    );

    var distance = point_distance(
        x,
        y,
        closest_x,
        closest_y
    );


    // Comprobar distancia de recogida.
    if (distance <= pickup_radius) {

        // ======================================
        // DESBLOQUEAR HABILIDAD
        // ======================================

        switch (reward_type) {

            case 1:
                player.has_dash = true;
            break;

            case 2:
                player.has_fireball = true;
            break;

            case 3:
                player.has_grenade = true;
            break;
        }


        // ======================================
        // BLOQUEAR AL JUGADOR
        // ======================================

        player.ability_message_open = true;
        player.player_locked = true;

        player.move = 0;
        player.vertical_speed = 0;

        player.dash_active = false;
        player.dash_timer = 0;

        player.attacking = false;
        player.casting_fireball = false;
        player.throwing_grenade = false;

        player.attack_hitbox_active = false;


        // ======================================
        // CREAR MENSAJE DE HABILIDAD
        // ======================================

        var message = instance_create_depth(
            0,
            0,
            -100000,
            obj_ability_message
        );

        if (message != noone) {

            message.player_owner = player;
            message.configure_message(reward_type);
			audio_play_sound(snd_ventana, 1, false);

            show_debug_message(
                "ORBE: mensaje configurado correctamente"
            );

        } else {

            // Si no se pudo crear el mensaje,
            // liberar al jugador.
            player.ability_message_open = false;

            show_debug_message(
                "ERROR: No se pudo crear obj_ability_message"
            );
        }


        // Destruir el orbe.
        instance_destroy();
        exit;
    }
}