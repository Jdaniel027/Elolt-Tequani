
/// STEP - OBJ_BOSS_2_BEBE

// ==================================================
// VALIDACIONES
// ==================================================

if (!instance_exists(boss_id)) {
    exit;
}

var elapsed_seconds = delta_time / 1000000;

if (!variable_instance_exists(id, "last_boss_x")) {
    last_boss_x = boss_id.x;
}

if (!variable_instance_exists(id, "dialogue_sleeping")) {
    dialogue_sleeping = false;
}

var boss_delta_x = boss_id.x - last_boss_x;
last_boss_x = boss_id.x;


// ==================================================
// TEMPORIZADORES
// ==================================================

if (contact_cooldown > 0) {

    contact_cooldown -= elapsed_seconds;

    if (contact_cooldown < 0) {
        contact_cooldown = 0;
    }
}


// ==================================================
// MUERTE DEL DIOS
// ==================================================

if (boss_id.is_dead || boss_id.boss_state == boss_id.BOSS_DEATH) {

    if (!variable_instance_exists(id, "death_returning")) {
        death_returning = false;
    }

    if (!variable_instance_exists(id, "death_return_complete")) {
        death_return_complete = false;
    }


    // ----------------------------------------------
    // REGRESO A LA POSICIÓN FINAL
    // ----------------------------------------------

    if (death_returning && !death_return_complete) {

        var target_x = boss_id.x + boss_id.baby_spawn_offset_x;

        var target_y = boss_id.y
            + base_y_offset
            + boss_id.baby_death_offset_y;

        var distance_to_target = point_distance(
            x,
            y,
            target_x,
            target_y
        );


        // LLEGADA AL DESTINO

        if (distance_to_target <= 8) {

            x = target_x;
            y = target_y;

            death_returning = false;
            death_return_complete = true;

            movement_enabled = false;
            attack_enabled = false;
            contact_enabled = false;

            velocity_x = 0;
            velocity_y = 0;

            patrol_velocity_x = 0;
            patrol_velocity_y = 0;

            baby_state = BABY_SLEEP;

            sprite_index = sprite_base;
            image_index = 0;
            image_speed = 0;
        }

        // MOVIMIENTO HACIA EL DESTINO

        else {

            var direction_to_target = point_direction(
                x,
                y,
                target_x,
                target_y
            );

            var movement = min(
                boss_id.baby_death_return_speed,
                distance_to_target
            );

            x += lengthdir_x(movement, direction_to_target);
            y += lengthdir_y(movement, direction_to_target);
        }

        exit;
    }


    // ----------------------------------------------
    // MANTENER AL BEBÉ DORMIDO
    // ----------------------------------------------

    if (death_return_complete) {

        movement_enabled = false;
        attack_enabled = false;
        contact_enabled = false;

        velocity_x = 0;
        velocity_y = 0;

        patrol_velocity_x = 0;
        patrol_velocity_y = 0;

        baby_state = BABY_SLEEP;

        sprite_index = sprite_base;
        image_index = 0;
        image_speed = 0;

        exit;
    }

    // Esperar a que el jefe active el regreso.
    exit;
}


// ==================================================
// DIÁLOGO DEL DIOS
// ==================================================

var boss_dialogue_active = false;
var boss_pause_active = false;

if (variable_instance_exists(boss_id, "dialogue_active")) {
    boss_dialogue_active = boss_id.dialogue_active;
}

if (variable_instance_exists(boss_id, "post_dialogue_pause")) {
    boss_pause_active = boss_id.post_dialogue_pause > 0;
}


if (boss_dialogue_active || boss_pause_active) {

    dialogue_sleeping = true;

    movement_enabled = false;
    attack_enabled = false;
    contact_enabled = false;

    velocity_x = 0;
    velocity_y = 0;

    patrol_velocity_x = 0;
    patrol_velocity_y = 0;

    baby_state = BABY_SLEEP;

    sprite_index = sprite_sleep;
    image_index = 0;
    image_speed = 0;

    depth = -1000000;

    exit;
}



// ==================================================
// DESPERTAR DESPUÉS DEL DIÁLOGO
// ==================================================

if (dialogue_sleeping) {

    dialogue_sleeping = false;

    movement_enabled = true;
    attack_enabled = true;
    contact_enabled = true;

    velocity_x = 0;
    velocity_y = 0;

    patrol_velocity_x = 0;
    patrol_velocity_y = 0;

    // Guardar la posición relativa actual.
    var wake_relative_x = x - boss_id.x;
    var wake_relative_y = y - (
        boss_id.y + base_y_offset
    );

    // Sincronizar la patrulla sin mover al bebé.
    patrol_horizontal_progress = clamp(
        (wake_relative_x + patrol_distance)
        / (patrol_distance * 2),
        0,
        1
    );

    patrol_horizontal_initialized = true;

    if (wake_relative_x <= -patrol_distance) {
        patrol_direction = 1;
    }
    else if (wake_relative_x >= patrol_distance) {
        patrol_direction = -1;
    }

    if (wake_relative_y <= -patrol_height_range) {
        patrol_vertical_direction = 1;
    }
    else if (wake_relative_y >= patrol_height_range) {
        patrol_vertical_direction = -1;
    }

    baby_state = BABY_WAKE;

    sprite_index = sprite_wake;
    image_index = 0;
    image_speed = 1;

    depth = -1000000;

    exit;
}



// ==================================================
// CONTROL GENERAL
// ==================================================

if (!movement_enabled) {
    exit;
}





// ==================================================
// ESTADO WAKE
// ==================================================

if (baby_state == BABY_WAKE) {

    // Mantener al bebé quieto durante el despertar.
    velocity_x = 0;
    velocity_y = 0;

    patrol_velocity_x = 0;
    patrol_velocity_y = 0;

    if (image_index >= image_number - 1) {

        baby_state = BABY_ROAM;

        sprite_index = sprite_crying;

        image_index = 0;
        image_speed = 1;

        // ------------------------------------------
        // SINCRONIZAR PATRULLA HORIZONTAL
        // ------------------------------------------

        var current_relative_x = x - boss_id.x;

        var normalized_x = clamp(
            (current_relative_x + patrol_distance)
            / (patrol_distance * 2),
            0,
            1
        );

        // Invertir la función de suavizado mediante
        // búsqueda binaria para conservar la posición.
        var low_progress = 0;
        var high_progress = 1;

        for (var i = 0; i < 20; i++) {

            var middle_progress = (
                low_progress + high_progress
            ) * 0.5;

            var smooth_progress = middle_progress
                * middle_progress
                * (3 - 2 * middle_progress);

            if (smooth_progress < normalized_x) {
                low_progress = middle_progress;
            }
            else {
                high_progress = middle_progress;
            }
        }

        patrol_horizontal_progress = (
            low_progress + high_progress
        ) * 0.5;

        patrol_horizontal_initialized = true;

        // ------------------------------------------
        // DIRECCIÓN HORIZONTAL
        // ------------------------------------------

        if (current_relative_x <= -patrol_distance) {
            patrol_direction = 1;
        }
        else if (current_relative_x >= patrol_distance) {
            patrol_direction = -1;
        }

        // ------------------------------------------
        // SINCRONIZAR ALTURA
        // ------------------------------------------

        var current_relative_y = y - (
            boss_id.y + base_y_offset
        );

        if (current_relative_y <= -patrol_height_range) {
            patrol_vertical_direction = 1;
        }
        else if (current_relative_y >= patrol_height_range) {
            patrol_vertical_direction = -1;
        }
    }
}




// ==================================================
// MOVIMIENTO NORMAL Y PREPARACIÓN
// ==================================================

if (
    baby_state == BABY_ROAM
    || baby_state == BABY_PREPARE
) {

    // ----------------------------------------------
    // MOVIMIENTO HORIZONTAL
    // ----------------------------------------------

    if (!patrol_horizontal_initialized) {

        var initial_relative_x = x - boss_id.x;

        patrol_horizontal_progress = clamp(
            (initial_relative_x + patrol_distance)
            / (patrol_distance * 2),
            0,
            1
        );

        patrol_horizontal_initialized = true;
    }

    patrol_horizontal_progress += (
        patrol_direction
        * elapsed_seconds
        / max(patrol_travel_time, 0.01)
    );

    if (patrol_horizontal_progress <= 0) {

        patrol_horizontal_progress = 0;
        patrol_direction = 1;
    }
    else if (patrol_horizontal_progress >= 1) {

        patrol_horizontal_progress = 1;
        patrol_direction = -1;
    }

    var horizontal_smooth = patrol_horizontal_progress
        * patrol_horizontal_progress
        * (3 - 2 * patrol_horizontal_progress);

    var relative_x = lerp(
        -patrol_distance,
        patrol_distance,
        horizontal_smooth
    );

    x = boss_id.x + relative_x;


    // ----------------------------------------------
    // MOVIMIENTO VERTICAL
    // ----------------------------------------------

    var relative_y = y - (boss_id.y + base_y_offset);

    var patrol_speed_y = (
        patrol_height_range * 2
    ) / max(patrol_vertical_travel_time, 0.01);

    var distance_y;

    if (patrol_vertical_direction > 0) {
        distance_y = patrol_height_range - relative_y;
    }
    else {
        distance_y = relative_y + patrol_height_range;
    }

    distance_y = max(distance_y, 0);

    var braking_speed_y = sqrt(
        2 * patrol_acceleration_y * distance_y
    );

    var target_speed_y = min(
        patrol_speed_y,
        braking_speed_y
    );

    var target_velocity_y = (
        patrol_vertical_direction * target_speed_y
    );

    var velocity_difference_y = (
        target_velocity_y - patrol_velocity_y
    );

    var velocity_change_y = (
        patrol_acceleration_y * elapsed_seconds
    );

    if (abs(velocity_difference_y) <= velocity_change_y) {

        patrol_velocity_y = target_velocity_y;
    }
    else {

        patrol_velocity_y += (
            sign(velocity_difference_y) * velocity_change_y
        );
    }

    relative_y += patrol_velocity_y * elapsed_seconds;

    if (relative_y <= -patrol_height_range) {

        relative_y = -patrol_height_range;
        patrol_vertical_direction = 1;
        patrol_velocity_y = 0;
    }
    else if (relative_y >= patrol_height_range) {

        relative_y = patrol_height_range;
        patrol_vertical_direction = -1;
        patrol_velocity_y = 0;
    }

    y = boss_id.y + base_y_offset + relative_y;


    // ----------------------------------------------
    // ANIMACIÓN DE PREPARACIÓN
    // ----------------------------------------------

    if (baby_state == BABY_PREPARE) {

        if (image_index >= image_number - 1) {

            image_index = image_number - 1;
            image_speed = 0;
        }
    }
}


// ==================================================
// ESTADO DASH
// ==================================================

else if (baby_state == BABY_DASH) {

    if (attack_enabled) {
		 // SONIDO DEL ATAQUE
        if (!dash_sound_played) {
            audio_play_sound(snd_explosion, 1, false);
            dash_sound_played = true;
        }
        dash_timer += elapsed_seconds;

        var dash_direction = point_direction(
            dash_start_x,
            dash_start_y,
            dash_target_x,
            dash_target_y
        );

        x += lengthdir_x(dash_speed, dash_direction);
        y += lengthdir_y(dash_speed, dash_direction);


        // TERMINAR DASH

        if (dash_timer >= dash_duration) {

            baby_state = BABY_BRAKE;
			dash_sound_played = false;
            brake_timer = 0;

            velocity_x = lengthdir_x(
                dash_speed,
                dash_direction
            );

            velocity_y = lengthdir_y(
                dash_speed,
                dash_direction
            );
        }
    }
}


// ==================================================
// ESTADO FOLLOW
// ==================================================

else if (baby_state == BABY_FOLLOW) {

    if (attack_enabled) {
		// SONIDO DE PERSECUCIÓN (UNA SOLA VEZ)
        if (!follow_sound_played) {
            audio_play_sound(snd_damage, 1, false);
            follow_sound_played = true;
        }
        follow_timer += elapsed_seconds;

        var target_player = instance_find(obj_player, 0);

        if (target_player != noone) {

            var target_direction = point_direction(
                x,
                y,
                target_player.x,
                target_player.y
            );

            var current_direction = point_direction(
                0,
                0,
                velocity_x,
                velocity_y
            );

            var current_speed = point_distance(
                0,
                0,
                velocity_x,
                velocity_y
            );

            current_speed += (
                follow_acceleration * 60 * elapsed_seconds
            );

            current_speed = clamp(
                current_speed,
                follow_initial_speed,
                follow_max_speed
            );

            if (current_speed <= follow_initial_speed + 0.5) {

                current_direction = target_direction;
            }
            else {

                current_direction += (
                    angle_difference(
                        target_direction,
                        current_direction
                    ) * follow_turn_strength
                );
            }

            velocity_x = lengthdir_x(
                current_speed,
                current_direction
            );

            velocity_y = lengthdir_y(
                current_speed,
                current_direction
            );

            x += velocity_x;
            y += velocity_y;
        }


        // TERMINAR PERSECUCIÓN

        if (follow_timer >= follow_duration) {

            baby_state = BABY_BRAKE;
			 follow_sound_played = false;
            brake_timer = 0;
        }
    }
}


// ==================================================
// ESTADO BRAKE
// ==================================================

else if (baby_state == BABY_BRAKE) {

    brake_timer += elapsed_seconds;

    var brake_factor = clamp(
        1 - (brake_timer / brake_duration),
        0,
        1
    );

    x += velocity_x * brake_factor;
    y += velocity_y * brake_factor;


    if (brake_timer >= brake_duration) {

        velocity_x = 0;
        velocity_y = 0;

        baby_state = BABY_RETURN;

        return_timer = 0;
    }
}


// ==================================================
// ESTADO RETURN
// ==================================================

else if (baby_state == BABY_RETURN) {

    return_timer += elapsed_seconds;


    // POSICIÓN HABITUAL DEL BEBÉ

    var return_target_x = (
        boss_id.x + boss_id.baby_spawn_offset_x
    );

    var return_target_y = (
        boss_id.y + base_y_offset
    );


    var distance_to_boss = point_distance(
        x,
        y,
        return_target_x,
        return_target_y
    );


    // ----------------------------------------------
    // LLEGADA
    // ----------------------------------------------

    if (distance_to_boss <= 8) {

        x = return_target_x;
        y = return_target_y;

        velocity_x = 0;
        velocity_y = 0;

        patrol_velocity_x = 0;
        patrol_velocity_y = 0;

        baby_state = BABY_ROAM;

        patrol_direction = -1;
        patrol_vertical_direction = 1;

        patrol_horizontal_initialized = false;

        if (sprite_index != sprite_crying) {

            sprite_index = sprite_crying;

            image_index = 0;
            image_speed = 1;
        }
    }


    // ----------------------------------------------
    // MOVIMIENTO HACIA EL DIOS
    // ----------------------------------------------

    else {

        var return_direction = point_direction(
            x,
            y,
            return_target_x,
            return_target_y
        );

        var current_return_speed = point_distance(
            0,
            0,
            velocity_x,
            velocity_y
        );

        current_return_speed = min(
            return_speed,
            current_return_speed
                + return_acceleration * 60 * elapsed_seconds
        );

        var current_return_direction = point_direction(
            0,
            0,
            velocity_x,
            velocity_y
        );

        current_return_direction += (
            angle_difference(
                return_direction,
                current_return_direction
            )
            * min(
                1,
                return_acceleration * 60 * elapsed_seconds
            )
        );

        velocity_x = lengthdir_x(
            current_return_speed,
            current_return_direction
        );

        velocity_y = lengthdir_y(
            current_return_speed,
            current_return_direction
        );

        var movement_distance = min(
            current_return_speed,
            distance_to_boss
        );

        x += lengthdir_x(
            movement_distance,
            current_return_direction
        );

        y += lengthdir_y(
            movement_distance,
            current_return_direction
        );
    }
}


// ==================================================
// MANTENER ANIMACIÓN DE LLANTO
// ==================================================

if (
    baby_state == BABY_ROAM
    && sprite_index == sprite_crying
    && image_index >= image_number - 1
) {

    image_index = 0;
}


// ==================================================
// PROFUNDIDAD
// ==================================================

depth = -1000000;

// ==================================================
// ORIENTACIÓN HACIA EL JUGADOR
// ==================================================

var _player_look = instance_find(obj_player, 0);

if (_player_look != noone) {

    if (_player_look.x < x) {
        image_xscale = 1;
    }
    else if (_player_look.x > x) {
        image_xscale = -1;
    }
}