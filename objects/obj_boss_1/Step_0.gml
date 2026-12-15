
// ==================================================
// STEP - OBJ_BOSS_1
// ==================================================

if (is_dead && boss_state != BOSS_DEATH) exit;



// ==========================================
// DIÁLOGO INICIAL
// ==========================================

if (dialogue_active) {

    // Iniciar el diálogo cuando el jugador exista.
    if (!dialogue_started) {

        var dialogue_player = instance_find(obj_player, 0);

        if (dialogue_player != noone) {

            // Bloquear al jugador.
            dialogue_player.ability_message_open = true;
            dialogue_player.player_locked = true;

            dialogue_player.move = 0;
            dialogue_player.vertical_speed = 0;

            dialogue_player.dash_active = false;
            dialogue_player.dash_timer = 0;

            dialogue_player.attacking = false;
            dialogue_player.casting_fireball = false;
            dialogue_player.throwing_grenade = false;

            dialogue_player.attack_hitbox_active = false;

            // Eliminar cualquier hitbox anterior.
            for (var i = 0; i < array_length(attack_hitbox_list); i++) {
                if (instance_exists(attack_hitbox_list[i])) {
                    instance_destroy(attack_hitbox_list[i]);
                }
            }

            attack_hitbox_list = [];
            attack_hitbox_active = false;

            for (var i = 0; i < array_length(random_hitbox_list); i++) {
                if (instance_exists(random_hitbox_list[i])) {
                    instance_destroy(random_hitbox_list[i]);
                }
            }

            random_hitbox_list = [];
            random_hitbox_active = false;
            random_hitbox_stage = -1;

            // Crear el cuadro de diálogo.
            var dialogue_message = instance_create_depth(
                0,
                0,
                -100000,
                obj_ability_message
            );

            if (dialogue_message != noone) {

                dialogue_message.player_owner = dialogue_player;

                dialogue_message.configure_boss_dialogue(
                    dialogue_pages,
                    id
                );

                dialogue_started = true;

                show_debug_message("JEFE 1: Diálogo iniciado");
            }
            else {

                dialogue_player.ability_message_open = false;
                dialogue_player.player_locked = false;

                dialogue_active = false;

                show_debug_message("ERROR: No se pudo crear el diálogo del jefe");
            }
        }
    }

    // Mantener al jefe en IDLE durante el diálogo.
    boss_state = BOSS_IDLE;

    sprite_index = sprite_idle;
    image_speed = 1;

    // No ejecutar movimiento, ataques ni hitboxes.
    exit;
}



// ==========================================
// CONVERSIÓN DE TIEMPO REAL
// ==========================================

var elapsed_seconds = delta_time / 1000000;
// ==========================================
// PAUSA DESPUÉS DEL DIÁLOGO
// ==========================================

if (post_dialogue_pause > 0) {

    post_dialogue_pause -= elapsed_seconds;

    boss_state = BOSS_IDLE;

    sprite_index = sprite_idle;
    image_speed = 1;

    attack_counter = 0;
    attack_ready = false;

    // No mover al jefe ni ejecutar ataques todavía.
    exit;
}

// ==========================================
// ESPERA INICIAL Y CONTADOR DE ATAQUES
// ==========================================

if (initial_idle) {

    initial_idle_timer -= elapsed_seconds;

    if (initial_idle_timer <= 0) {

        initial_idle_timer = 0;
        initial_idle = false;

        attack_counter = 0;
        attack_ready = false;
    }
}
else if (boss_state != BOSS_ATTACK && boss_state != BOSS_DEATH) {

    attack_counter += elapsed_seconds;

    if (attack_counter >= attack_counter_max) {

        attack_counter = attack_counter_max;
        attack_ready = true;
    }
}


// ==========================================
// MOVIMIENTO HORIZONTAL
// ==========================================

if (boss_state == BOSS_IDLE || boss_state == BOSS_ATTACK) {

    x += boss_move_speed * boss_direction;

    // LIMITE DERECHO
    if (bbox_right >= room_width - boss_edge_margin) {

        x -= bbox_right - (room_width - boss_edge_margin);
        boss_direction = -1;
    }

    // LIMITE IZQUIERDO
    if (bbox_left <= boss_edge_margin) {

        x += boss_edge_margin - bbox_left;
        boss_direction = 1;
    }
}


// ==========================================
// ESTADO IDLE
// ==========================================

if (boss_state == BOSS_IDLE) {

    if (attack_ready && !initial_idle) {

        var new_attack = irandom(3);

        // EVITAR REPETIR EL ATAQUE ANTERIOR
        if (new_attack == last_attack) {

            new_attack = (new_attack + 1) mod 4;
        }

        current_attack = new_attack;
        last_attack = current_attack;

        // NUEVO IDENTIFICADOR DE ATAQUE
        boss_attack_serial += 1;

        attack_elapsed = 0;
        pending_hurt = false;

        boss_state = BOSS_ATTACK;

        sprite_index = sprite_attacks[current_attack];
        image_index = 0;
        image_speed = 1;
		switch (current_attack) 
		{
			case 0:
		        audio_play_sound(snd_aplastar, 1, false);
		    break;

		    case 1:
		        audio_play_sound(snd_aplastar, 1, false);
		    break;
			case 3: 
				audio_play_sound(snd_fuego, 1, false);
				
		}
		
    }
}


// ==========================================
// ESTADO ATTACK
// ==========================================

else if (boss_state == BOSS_ATTACK) {

    if (pending_hurt) {

        attack_elapsed += elapsed_seconds;

        if (attack_elapsed > hurt_window) {

            pending_hurt = false;
        }
    }

    if (image_index >= image_number - 1) {

        // LA MUERTE TIENE PRIORIDAD
        if (pending_death || hp <= 0) {

            boss_state = BOSS_DEATH;
		audio_play_sound(snd_muerte_boss, 1, false);
            sprite_index = sprite_death;
            image_index = 0;
            image_speed = 1;
        }

        else {

            attack_counter = 0;
            attack_ready = false;

            if (pending_hurt) {

                boss_state = BOSS_HURT;

                sprite_index = sprite_hurt;
                image_index = 0;
                image_speed = 1;

                pending_hurt = false;
            }

            else {

                boss_state = BOSS_IDLE;

                sprite_index = sprite_idle;
                image_index = 0;
                image_speed = 1;
            }
        }
    }
}


// ==========================================
// ESTADO HURT
// ==========================================

else if (boss_state == BOSS_HURT) {

    if (hp <= 0 || pending_death) {

        boss_state = BOSS_DEATH;
		
        sprite_index = sprite_death;
        image_index = 0;
        image_speed = 1;
		
    }

    else if (image_index >= image_number - 1) {

        boss_state = BOSS_IDLE;

        sprite_index = sprite_idle;
        image_index = 0;
        image_speed = 1;
    }
}


// ==========================================
// ESTADO DEATH
// ==========================================

else if (boss_state == BOSS_DEATH) {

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

            reward.reward_type = reward_type;
			audio_play_sound(snd_item, 1, false);
            reward_dropped = true;
        }
    }
}


// ==========================================
// HITBOX ATAQUE HORIZONTAL
// current_attack == 0
// Frames 9 a 12
// ==========================================

if (
    boss_state == BOSS_ATTACK
    && current_attack == 0
    && image_index >= 8
    && image_index <= 11
) {

    if (!attack_hitbox_active) {

        attack_hitbox_active = true;

        var hitbox = instance_create_depth(
            x,
            y,
            depth - 1,
            obj_boss_attack_hitbox
        );

        hitbox.hitbox_width = horizontal_hitbox_width;
        hitbox.hitbox_height = horizontal_hitbox_height;

        hitbox.owner_id = id;
        hitbox.attack_id = 0;
        hitbox.attack_serial = boss_attack_serial;

        array_push(attack_hitbox_list, hitbox);
    }
}
else {

    if (attack_hitbox_active) {

        for (
            var i = 0;
            i < array_length(attack_hitbox_list);
            i++
        ) {

            if (instance_exists(attack_hitbox_list[i])) {

                instance_destroy(attack_hitbox_list[i]);
            }
        }

        attack_hitbox_list = [];
        attack_hitbox_active = false;
    }
}


// ==========================================
// HITBOX ATAQUE ALEATORIO
// current_attack == 1
// Frames 5 a 9
// ==========================================

if (
    boss_state == BOSS_ATTACK
    && current_attack == 1
    && image_index >= 4
    && image_index <= 8
) {

    var stage = clamp(floor(image_index - 4), 0, 3);

    if (stage > random_hitbox_stage) {

        random_hitbox_stage = stage;
        random_hitbox_active = true;

        // POSICIONES DE LOS 16 CUADRADOS

        var positions = [

            // ETAPA 1
            [-150, -150],
            [ 150, -150],
            [-150,  150],
            [ 150,  150],

            // ETAPA 2
            [-110, -110],
            [ 110, -110],
            [-110,  110],
            [ 110,  110],

            // ETAPA 3
            [-70, -70],
            [ 70, -70],
            [-70,  70],
            [ 70,  70],

            // ETAPA 4
            [-32, -32],
            [ 32, -32],
            [-32,  32],
            [ 32,  32]
        ];

        var first_index = stage * 4;

        for (var j = 0; j < 4; j++) {

            var pos_index = first_index + j;

            var offset_x = positions[pos_index][0];
            var offset_y = positions[pos_index][1];

            var random_hitbox = instance_create_depth(
                x + offset_x,
                y + offset_y,
                depth - 1,
                obj_boss_attack_hitbox
            );

            random_hitbox.hitbox_width = random_hitbox_size;
            random_hitbox.hitbox_height = random_hitbox_size;

            random_hitbox.owner_id = id;
            random_hitbox.attack_id = 1;
            random_hitbox.attack_serial = boss_attack_serial;

            random_hitbox.offset_x = offset_x;
            random_hitbox.offset_y = offset_y;

            array_push(random_hitbox_list, random_hitbox);
        }
    }

    // ACTUALIZAR POSICIONES PARA SEGUIR AL JEFE

    for (var k = 0; k < array_length(random_hitbox_list); k++) {

        if (instance_exists(random_hitbox_list[k])) {

            random_hitbox_list[k].x =
                x + random_hitbox_list[k].offset_x;

            random_hitbox_list[k].y =
                y + random_hitbox_list[k].offset_y;
        }
    }
}
else {

    // DESTRUIR HITBOXES AL TERMINAR EL ATAQUE

    if (random_hitbox_active) {

        for (var k = 0; k < array_length(random_hitbox_list); k++) {

            if (instance_exists(random_hitbox_list[k])) {

                instance_destroy(random_hitbox_list[k]);
            }
        }

        random_hitbox_list = [];

        random_hitbox_active = false;
        random_hitbox_stage = -1;
    }
}
