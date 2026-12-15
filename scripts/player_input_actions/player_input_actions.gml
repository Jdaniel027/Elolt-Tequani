
// ==================================================
// LEER INPUT DEL JUGADOR
// ==================================================

function player_read_input() {

    if (player_locked) {
        move = 0;
        return;
    }

    move = keyboard_check(ord("D"))
         - keyboard_check(ord("A"));

    if (
        !attacking
        && !casting_fireball
        && !throwing_grenade
        && !shield_active
        && !dash_active
    ) {
        if (move > 0) facing = 1;
        if (move < 0) facing = -1;
    }
}


// ==================================================
// INICIAR ACCIONES DEL JUGADOR
// ==================================================

function player_start_actions() {
	if (player_locked) {
    return;
	}
    // ==========================================
    // ATAQUE CUERPO A CUERPO: J
    // SIEMPRE DISPONIBLE
    // ==========================================

    if (
        !attacking
        && !shield_active
        && !dash_active
        && !casting_fireball
        && !throwing_grenade
        && !player_locked
        && keyboard_check_pressed(ord("J"))
    ) {
        attacking = true;
        attack_sequence += 1;
		audio_play_sound(snd_ataque, 1, false);
    

        if (keyboard_check(ord("W"))) {
            attack_direction = 0;
        }
        else {
            attack_direction = facing;
        }
    }


    // ==========================================
    // BOLA DE FUEGO: K
    // DESBLOQUEADA POR EL JEFE 2
    // ==========================================

    if (
        has_fireball
        && !attacking
        && !casting_fireball
        && !shield_active
        && !dash_active
        && !throwing_grenade
        && !player_locked
        && fireball_cooldown <= 0
        && keyboard_check_pressed(ord("K"))
    ) {
        casting_fireball = true;
        fireball_spawned = false;
        fireball_cooldown = fireball_cooldown_max;
    }


    // ==========================================
    // GRANADA: L
    // DESBLOQUEADA POR EL JEFE 3
    // ==========================================

    if (
        has_grenade
        && !attacking
        && !casting_fireball
        && !throwing_grenade
        && !shield_active
        && !dash_active
        && !player_locked
        && grenade_cooldown <= 0
        && keyboard_check_pressed(ord("L"))
    ) {
        throwing_grenade = true;
        grenade_spawned = false;
        grenade_cooldown = grenade_cooldown_max;
    }


    // ==========================================
    // DASH: SHIFT
    // DESBLOQUEADO POR EL JEFE 1
    // ==========================================

    if (
        has_dash
        && !dash_active
        && !attacking
        && !shield_active
        && !casting_fireball
        && !throwing_grenade
        && !player_locked
        && dash_cooldown <= 0
        && (on_ground || air_dash_available)
        && keyboard_check_pressed(vk_shift)
    ) {
        dash_active = true;
        dash_direction = facing;
        dash_timer = dash_duration;
        dash_trail_timer = 0;
        dash_cooldown = dash_cooldown_max;

        // Crear un único efecto de fuego
        var fire_trail = instance_create_depth(
            x - dash_direction * 70,
            y,
            depth + 2,
            obj_dash_fire_trail
        );

        fire_trail.player_owner = id;
        fire_trail.follow_direction = dash_direction;

        if (dash_direction == 1) {
            fire_trail.sprite_index =
                spr_player_dash_fire_right;
        }
        else {
            fire_trail.sprite_index =
                spr_player_dash_fire_left;
        }

        fire_trail.image_index = 0;
        fire_trail.image_speed = 0.6;

        vertical_speed = 0;
		audio_play_sound(snd_dash, 1, false);
        if (!on_ground) {
            air_dash_available = false;
        }
    }
}
