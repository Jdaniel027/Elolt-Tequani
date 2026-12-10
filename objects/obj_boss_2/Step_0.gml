
/// STEP - OBJ_BOSS_2

// ==================================================
// VALIDACIONES
// ==================================================

if (is_dead) {
    exit;
}

var elapsed_seconds = delta_time / 1000000;


// ==================================================
// REFERENCIA AL BEBÉ
// ==================================================

if (!instance_exists(baby_id)) {
    baby_id = noone;
}


// ==================================================
// CONTROL DE MUERTE
// ==================================================

if (
    boss_state != BOSS_DEATH
    && (pending_death || hp <= 0)
    && boss_state != BOSS_ATTACK
) {
    pending_death = true;

    boss_state = BOSS_DEATH;

    sprite_index = sprite_death;
    image_index = 0;
    image_speed = 1;

    attack_in_progress = false;
    attack_preparation_timer = 0;

    attack_ready = false;
}


// ==================================================
// MOVIMIENTO HORIZONTAL
// ==================================================

if (
    boss_movement_enabled
    && (
        boss_state == BOSS_IDLE
        || boss_state == BOSS_ATTACK
    )
) {

    var left_offset = bbox_left - x;
    var right_offset = bbox_right - x;

    var effective_margin = min(
        boss_edge_margin,
        max(0, (room_width - (right_offset - left_offset)) / 2)
    );

    var left_limit = effective_margin - left_offset;
    var right_limit = room_width - effective_margin - right_offset;

    x += boss_move_speed * boss_direction;

    if (x >= right_limit) {

        x = right_limit;
        boss_direction = -1;

    }
    else if (x <= left_limit) {

        x = left_limit;
        boss_direction = 1;
    }
}


// ==================================================
// CONTROL DE FASE 2
// ==================================================

if (hp <= phase2_threshold && !phase2_active) {

    phase2_active = true;
    phase_change_pending = true;
}


// ==================================================
// CONTADOR DE ATAQUES
// ==================================================

// El contador también avanza mientras recibe daño.
// No avanza durante la ejecución de un ataque.

if (
    (
        boss_state == BOSS_IDLE
        || boss_state == BOSS_HURT
    )
    && !attack_in_progress
) {

    attack_counter += elapsed_seconds;

    if (attack_counter >= attack_counter_max) {

        attack_counter = attack_counter_max;

        attack_ready = true;
    }
}


// ==================================================
// ESTADO IDLE
// ==================================================

if (boss_state == BOSS_IDLE) {

    // CAMBIAR A LA ANIMACIÓN DE FASE 2
    // SOLO CUANDO TERMINE LA ANIMACIÓN ACTUAL.

    if (
        phase_change_pending
        && image_index >= image_number - 1
    ) {

        sprite_index = sprite_idle_phase2;

        image_index = 0;
        image_speed = 1;

        phase_change_pending = false;
    }


    // INICIAR ATAQUE

    if (attack_ready && !attack_in_progress) {

        var new_attack = irandom(1);

        // EVITAR REPETIR EL ATAQUE ANTERIOR

        if (new_attack == last_attack) {

            new_attack = 1 - new_attack;
        }

        current_attack = new_attack;
        last_attack = current_attack;

        boss_attack_serial += 1;

        attack_elapsed = 0;

        pending_hurt = false;
        pending_death = false;

        attack_counter = 0;
        attack_ready = false;

        attack_in_progress = true;

        attack_preparation_timer = attack_preparation_duration;

        // INICIAR ANIMACIÓN DEL DIOS

        boss_state = BOSS_ATTACK;

        sprite_index = sprite_attacks[current_attack];

        image_index = 0;
        image_speed = 1;


        // PREPARAR AL BEBÉ

        if (instance_exists(baby_id)) {

            baby_id.requested_attack = current_attack;

            baby_id.preparation_timer = 0;

            baby_id.baby_state = baby_id.BABY_PREPARE;

            baby_id.sprite_index = baby_id.sprite_prepare;

            baby_id.image_index = 0;
            baby_id.image_speed = 1;

            baby_id.velocity_x = 0;
            baby_id.velocity_y = 0;
        }
    }
}


// ==================================================
// ESTADO ATTACK
// ==================================================

else if (boss_state == BOSS_ATTACK) {

    attack_elapsed += elapsed_seconds;


    // ----------------------------------------------
    // SINCRONIZACIÓN DE PREPARACIÓN DEL BEBÉ
    // ----------------------------------------------

    if (attack_preparation_timer > 0) {

        attack_preparation_timer -= elapsed_seconds;

        if (attack_preparation_timer <= 0) {

            attack_preparation_timer = 0;

            if (instance_exists(baby_id)) {

                var target_player = instance_find(obj_player, 0);

                // ATAQUE 0 = DASH

                if (current_attack == 0) {

                    if (target_player != noone) {

                        baby_id.dash_target_x = target_player.x;
                        baby_id.dash_target_y = target_player.y;
                    }
                    else {

                        baby_id.dash_target_x = baby_id.x;
                        baby_id.dash_target_y = baby_id.y;
                    }

                    baby_id.dash_timer = 0;
                    baby_id.dash_start_x = baby_id.x;
                    baby_id.dash_start_y = baby_id.y;

                    baby_id.baby_state = baby_id.BABY_DASH;

                    baby_id.sprite_index = baby_id.sprite_dash;

                    baby_id.image_index = 0;
                    baby_id.image_speed = 1;
                }

                // ATAQUE 1 = PERSECUCIÓN

                else {

                    baby_id.follow_timer = 0;

                    baby_id.velocity_x = 0;
                    baby_id.velocity_y = 0;

                    baby_id.baby_state = baby_id.BABY_FOLLOW;

                    baby_id.sprite_index = baby_id.sprite_follow;

                    baby_id.image_index = 0;
                    baby_id.image_speed = 1;
                }
            }
        }
    }


    // ----------------------------------------------
    // VENTANA DE REACCIÓN AL DAÑO
    // ----------------------------------------------

    if (pending_hurt && attack_elapsed > hurt_window) {

        pending_hurt = false;
    }


    // ----------------------------------------------
    // TERMINAR ANIMACIÓN DEL ATAQUE
    // ----------------------------------------------

    if (image_index >= image_number - 1) {

        // LA MUERTE TIENE PRIORIDAD

        if (pending_death || hp <= 0) {

            boss_state = BOSS_DEATH;

            sprite_index = sprite_death;

            image_index = 0;
            image_speed = 1;

            attack_in_progress = false;
        }

        else {

            attack_in_progress = false;

            attack_counter = 0;
            attack_ready = false;

            // SI RECIBIÓ DAÑO DURANTE LA VENTANA,
            // REPRODUCIR ANIMACIÓN DE HERIDA.

            if (pending_hurt) {

                boss_state = BOSS_HURT;

                sprite_index = sprite_hurt;

                image_index = 0;
                image_speed = 1;

                pending_hurt = false;
            }

            else {

                boss_state = BOSS_IDLE;

                if (phase2_active) {
                    sprite_index = sprite_idle_phase2;
                }
                else {
                    sprite_index = sprite_idle_phase1;
                }

                image_index = 0;
                image_speed = 1;
            }
        }
    }
}


// ==================================================
// ESTADO HURT
// ==================================================

else if (boss_state == BOSS_HURT) {

    if (hp <= 0 || pending_death) {

        boss_state = BOSS_DEATH;

        sprite_index = sprite_death;

        image_index = 0;
        image_speed = 1;
    }

    else if (image_index >= image_number - 1) {

        boss_state = BOSS_IDLE;

        if (phase2_active) {
            sprite_index = sprite_idle_phase2;
        }
        else {
            sprite_index = sprite_idle_phase1;
        }

        image_index = 0;
        image_speed = 1;

        // IMPORTANTE:
        // No reiniciar attack_counter ni attack_ready.
        // Si el contador llegó al límite durante HURT,
        // el jefe comenzará su ataque al regresar a IDLE.
    }
}


// ==================================================
// ESTADO DEATH
// ==================================================

else if (boss_state == BOSS_DEATH) {

    // EL BEBÉ DEJA DE ATACAR Y SE DUERME.

    if (instance_exists(baby_id)) {

        baby_id.movement_enabled = false;
        baby_id.attack_enabled = false;

        baby_id.contact_enabled = false;

        baby_id.velocity_x = 0;
        baby_id.velocity_y = 0;

        baby_id.baby_state = baby_id.BABY_SLEEP;

        baby_id.sprite_index = baby_id.sprite_base;

        baby_id.image_index = 0;
        baby_id.image_speed = 0;
    }


    // ESPERAR A QUE TERMINE LA ANIMACIÓN

    if (image_index >= image_number - 1) {

        image_index = image_number - 1;

        image_speed = 0;

        is_dead = true;


        // SOLTAR RECOMPENSA UNA SOLA VEZ

        if (!reward_dropped) {

            var reward = instance_create_depth(
                x,
                y,
                depth - 1,
                obj_boss_reward
            );

            if (reward != noone) {

                reward.reward_type = reward_type;
            }

            reward_dropped = true;
        }
    }
}
