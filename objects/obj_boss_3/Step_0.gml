
// ==================================================
// STEP - OBJ_BOSS_3
// ==================================================


// ==================================================
// VALIDACIONES Y TIEMPO
// ==================================================

var elapsed_seconds = delta_time / 1000000;

if (elapsed_seconds <= 0) {
    elapsed_seconds = 1 / room_speed;
}

var frame_factor = elapsed_seconds * room_speed;


// ==================================================
// TEMPORIZADORES INTERNOS
// ==================================================

if (!variable_instance_exists(id, "tongue_timer")) {
    tongue_timer = tongue_interval;
}

if (!variable_instance_exists(id, "tongue_cooldown_timer")) {
    tongue_cooldown_timer = 0;
}


// ==================================================
// CONTROL DE MUERTE
// ==================================================

if (is_dead || boss_state == BOSS3_DEATH) {

    roots_enabled = false;
	

    // Eliminar lengua activa.
    if (instance_exists(tongue_instance_id)) {
        instance_destroy(tongue_instance_id);
        tongue_instance_id = noone;
    }

    // Destruir las manos.
    if (instance_exists(left_hand_id)) {
        instance_destroy(left_hand_id);
        left_hand_id = noone;
    }

    if (instance_exists(right_hand_id)) {
        instance_destroy(right_hand_id);
        right_hand_id = noone;
    }

    // Esperar a que termine la animación de muerte.
    if (!death_animation_finished) {
		
        if (image_index >= image_number - 1) {
			audio_play_sound(snd_muerte_boss, 1, false);
            image_index = image_number - 1;
            image_speed = 0;
			

            death_animation_finished = true;
			
            // REGRESAR AL MENÚ PRINCIPAL UNA SOLA VEZ.
            if (!return_to_menu_started) {

                return_to_menu_started = true;

                room_goto(rm_final_cinematic);
            }
        }
    }

    exit;
}


// ==================================================
// INICIAR DIÁLOGO
// ==================================================

if (dialogue_active && !dialogue_started) {

    var intro_player = instance_find(obj_player, 0);

    if (intro_player != noone) {

        // Bloquear al jugador durante el diálogo.
        intro_player.player_locked = true;
        intro_player.ability_message_open = true;

        // Crear el mensaje compartido.
        var message = instance_create_depth(
            0,
            0,
            -100000,
            obj_ability_message
        );

        message.player_owner = intro_player;

        // Configurar las cuatro páginas de Boss3.
        message.configure_boss_dialogue(
            dialogue_pages,
            id
        );

        dialogue_started = true;
    }
    else {

        // Si no existe jugador, no dejar al jefe bloqueado.
        dialogue_active = false;
        dialogue_started = true;
    }

    exit;
}


// ==================================================
// ESPERAR A QUE TERMINE EL DIÁLOGO
// ==================================================

if (dialogue_active) {
    exit;
}


// ==================================================
// REGISTRAR QUE EL JUGADOR YA VIO EL DIÁLOGO
// ==================================================

if (
    dialogue_started
    && !dialogue_active
    && !dialogue_seen_registered
) {

    var intro_player = instance_find(obj_player, 0);

    if (intro_player != noone) {
        intro_player.boss3_intro_seen = true;
    }

    dialogue_seen_registered = true;

    post_dialogue_pause = 0.5;
}


// ==================================================
// PAUSA DESPUÉS DEL DIÁLOGO
// ==================================================

if (post_dialogue_pause > 0) {

    post_dialogue_pause -= elapsed_seconds;

    if (post_dialogue_pause < 0) {
        post_dialogue_pause = 0;
    }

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
// MOVIMIENTO HORIZONTAL DEL JEFE
// ==================================================

var movement_amount = move_speed * frame_factor;

x += movement_amount * move_direction;


// ----------------------------------------------
// LÍMITE DERECHO
// ----------------------------------------------

if (bbox_right >= move_right_limit) {

    x -= bbox_right - move_right_limit;

    move_direction = -1;
}


// ----------------------------------------------
// LÍMITE IZQUIERDO
// ----------------------------------------------

if (bbox_left <= move_left_limit) {

    x += move_left_limit - bbox_left;

    move_direction = 1;
}


// ==================================================
// ACTUALIZAR MANOS
// ==================================================

if (
    hands_created
    && instance_exists(left_hand_id)
    && instance_exists(right_hand_id)
) {

    boss3_update_hand_pair(frame_factor);
}


// ==================================================
// CAMBIO A FASE 2
// ==================================================

if (
    phase == 1
    && phase2_pending
    && boss_state != BOSS3_PHASE2_TRANSITION
) {

    phase2_pending = false;

    // Eliminar lengua anterior.
    if (instance_exists(tongue_instance_id)) {

        instance_destroy(tongue_instance_id);
        tongue_instance_id = noone;
    }

    boss3_start_phase2();

    exit;
}


// ==================================================
// ESTADO: INICIO
// ==================================================

if (boss_state == BOSS3_STARTUP) {

    startup_timer -= elapsed_seconds;

    if (startup_timer <= 0) {

        startup_timer = 0;

        boss3_set_animation(
            phase == 2 ? phase2_idle_sprite : phase1_idle_sprite,
            idle_animation_speed
        );

        boss_state = BOSS3_MODE_TRANSITION;
    }

    exit;
}


// ==================================================
// ESTADO: TRANSICIÓN DE MODO FASE 1
// ==================================================

if (boss_state == BOSS3_MODE_TRANSITION) {

    if (image_index >= image_number - 1) {

        boss3_set_animation(
            phase1_idle_sprite,
            idle_animation_speed
        );

        boss_state = BOSS3_ATTACK_IDLE;

        tongue_timer = tongue_interval;
        tongue_cooldown_timer = 0;
    }

    exit;
}


// ==================================================
// ESTADO: TRANSICIÓN A FASE 2
// ==================================================

if (boss_state == BOSS3_PHASE2_TRANSITION) {

    if (image_index >= image_number - 1) {

        phase = 2;

        roots_enabled = false;

        boss3_set_animation(
            phase2_idle_sprite,
            idle_animation_speed
        );


        // --------------------------------------------------
        // [B3-PHASE2-POS-01] TOMAR LA POSICIÓN ACTUAL DEL JEFE
        // --------------------------------------------------

        root_group_center_x = clamp(
            x,
            root_sweep_min_x,
            root_sweep_max_x
        );

        root_horizontal_direction = 1;
        root_horizontal_reforming = false;


        // --------------------------------------------------
        // CREAR MANOS Y RAÍCES UNA SOLA VEZ
        // --------------------------------------------------

        boss3_create_hands_and_roots();

        boss_state = BOSS3_ROOTS_APPEARING;
    }

    exit;
}


// ==================================================
// ESTADO: APARICIÓN DE RAÍCES
// ==================================================

if (boss_state == BOSS3_ROOTS_APPEARING) {

    var left_finished = false;
    var right_finished = false;

    if (
        instance_exists(left_root_id)
        && left_root_id.appearance_finished
    ) {
        left_finished = true;
    }

    if (
        instance_exists(right_root_id)
        && right_root_id.appearance_finished
    ) {
        right_finished = true;
    }


    // Ambas raíces deben terminar de aparecer.
    if (left_finished && right_finished) {

        roots_enabled = true;

        root_mode = 0;
        root_horizontal_reforming = false;

        boss_state = BOSS3_ATTACK_IDLE;

        boss3_set_animation(
            phase2_idle_sprite,
            idle_animation_speed
        );
		audio_play_sound(snd_raices, 1, false);
        tongue_timer = tongue_interval;
        tongue_cooldown_timer = 0;
    }

    exit;
}


// ==================================================
// ATAQUE ÚNICO DE RAÍCES
// ==================================================

if (phase == 2 && roots_enabled) {

    root_mode = 0;

    root_horizontal_reforming = false;
}


// ==================================================
// TEMPORIZADOR DE LENGUA
// ==================================================

if (tongue_cooldown_timer > 0) {

    tongue_cooldown_timer -= elapsed_seconds;

    if (tongue_cooldown_timer < 0) {
        tongue_cooldown_timer = 0;
    }
}


// ==================================================
// ESTADO: ATAQUE DE LENGUA
// ==================================================

if (boss_state == BOSS3_TONGUE_ATTACK) {

    if (image_index >= image_number - 1) {

        boss3_set_animation(
            phase == 2 ? phase2_idle_sprite : phase1_idle_sprite,
            idle_animation_speed
        );

        boss_state = BOSS3_ATTACK_IDLE;

        tongue_cooldown_timer = tongue_cooldown;
        tongue_timer = tongue_interval;
    }

    exit;
}


// ==================================================
// ESTADO: IDLE DE COMBATE
// ==================================================

if (boss_state == BOSS3_ATTACK_IDLE) {

    if (tongue_cooldown_timer > 0) {
        exit;
    }

    tongue_timer -= elapsed_seconds;

    if (tongue_timer <= 0) {

        tongue_timer = 0;

        boss3_start_tongue_attack();
		audio_play_sound(snd_lengua, 1, false);
    }

    exit;
}
