/// STEP - OBJ_BOSS_3


// ==================================================
// TIEMPO TRANSCURRIDO
// ==================================================

var elapsed_seconds = delta_time / 1000000;

if (elapsed_seconds <= 0) {
    elapsed_seconds = 1 / room_speed;
}

var frame_factor = elapsed_seconds * room_speed;


// ==================================================
// VALIDACIONES
// ==================================================

if (is_dead) {

    if (
        !death_animation_finished
        && image_index >= image_number - 1
    ) {

        image_index = image_number - 1;
        image_speed = 0;

        death_animation_finished = true;
    }

    exit;
}


if (dialogue_active) {
    exit;
}


// ==================================================
// EFECTO VISUAL DE DAÑO
// ==================================================

if (damage_flash_timer > 0) {

    damage_flash_timer -= elapsed_seconds;

    image_blend = c_red;
}
else {

    damage_flash_timer = 0;
    image_blend = c_white;
}


// ==================================================
// MOVIMIENTO HORIZONTAL
// ==================================================

x += move_direction * move_speed * frame_factor;


if (x <= move_left_limit) {

    x = move_left_limit;
    move_direction = 1;
}

else if (x >= move_right_limit) {

    x = move_right_limit;
    move_direction = -1;
}


// ==================================================
// CICLO DE MODOS DE LAS RAÍCES
// ==================================================

// Este temporizador solo funciona después de desbloquear
// la fase 2. No depende del ataque de lengua.

if (roots_enabled) {

    root_mode_timer -= elapsed_seconds;

    if (root_mode_timer <= 0) {

        if (root_mode == 0) {
            root_mode = 1;
        }
        else {
            root_mode = 0;
        }

        root_mode_serial++;

        root_mode_timer = root_mode_interval;
    }
}


// ==================================================
// ESTADOS DEL JEFE
// ==================================================

switch (boss_state) {


    // ==============================================
    // INICIO
    // ==============================================

    case BOSS3_STARTUP:

        startup_timer -= elapsed_seconds;

        if (startup_timer <= 0) {

            boss_state = BOSS3_MODE_TRANSITION;

            boss3_set_animation(
                phase1_mode_sprite,
                mode_animation_speed
            );
        }

    break;


    // ==============================================
    // TRANSICIÓN AL MODO DE ATAQUE DE LENGUA
    // ==============================================

    case BOSS3_MODE_TRANSITION:

        if (image_index >= image_number - 1) {

            boss3_set_animation(
                phase1_idle_sprite,
                idle_animation_speed
            );

            boss_state = BOSS3_ATTACK_IDLE;

            tongue_cooldown = tongue_interval;
        }

    break;


    // ==============================================
    // ESPERA ENTRE ATAQUES DE LENGUA
    // ==============================================

    case BOSS3_ATTACK_IDLE:


        // Si alcanzó el 75 %, iniciar fase 2.
        if (phase2_pending && phase == 1) {

            boss3_start_phase2();
        }

        else {

            tongue_cooldown -= elapsed_seconds;

            if (tongue_cooldown <= 0) {

                tongue_cooldown = 0;

                boss3_start_tongue_attack();
            }
        }

    break;


    // ==============================================
    // ATAQUE DE LENGUA
    // ==============================================

    case BOSS3_TONGUE_ATTACK:

        if (image_index >= image_number - 1) {

            // No interrumpir el ataque actual:
            // terminarlo antes de cambiar de fase.

            if (phase2_pending && phase == 1) {

                boss3_start_phase2();
            }

            else {

                if (phase == 1) {

                    boss3_set_animation(
                        phase1_idle_sprite,
                        idle_animation_speed
                    );
                }
                else {

                    boss3_set_animation(
                        phase2_idle_sprite,
                        idle_animation_speed
                    );
                }

                boss_state = BOSS3_ATTACK_IDLE;

                tongue_cooldown = tongue_interval;
            }
        }

    break;


    // ==============================================
    // TRANSICIÓN A FASE 2
    // ==============================================

    case BOSS3_PHASE2_TRANSITION:

        if (image_index >= image_number - 1) {

            // Conservar vida y velocidad.
            // Solo cambiar la fase y habilitar las raíces.

            phase = 2;
            phase2_pending = false;

            roots_enabled = true;

            // El primer modo será delimitación horizontal.
            root_mode = 0;

            root_mode_timer = root_mode_interval;
            root_mode_serial++;

            boss3_set_animation(
                phase2_idle_sprite,
                idle_animation_speed
            );

            boss_state = BOSS3_ATTACK_IDLE;

            // El jefe continúa atacando con la lengua.
            tongue_cooldown = max(tongue_cooldown, 1.0);
        }

    break;


    // ==============================================
    // MUERTE
    // ==============================================

    case BOSS3_DEATH:

        // La muerte se controla en la validación inicial.

    break;
}