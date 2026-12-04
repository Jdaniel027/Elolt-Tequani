// ==========================================
// MUERTE
// ==========================================

if (
    dead
    && (
        sprite_index == spr_player_death_right
        || sprite_index == spr_player_death_left
    )
) {

    image_index = image_number - 1;
    image_speed = 0;

    dead = false;
    hp = max_hp;
    taking_damage = false;

    invincibility_timer = invincibility_duration;
    damage_freeze_timer = 0;

    vertical_speed = 0;

    attacking = false;
    casting_fireball = false;
    throwing_grenade = false;
    dash_active = false;

    state = PlayerState.IDLE;

    room_restart();
    exit;
}


// ==========================================
// RECIBIR DAÑO
// ==========================================

else if (
    taking_damage
    && (
        sprite_index == spr_player_hurt_right
        || sprite_index == spr_player_hurt_left
    )
) {

    taking_damage = false;
    image_speed = 1;
}


// ==========================================
// ACTIVACIÓN DEL ESCUDO
// ==========================================

else if (
    shield_anim_state == 1
    && sprite_index == spr_player_shield_activate
) {

    if (shield_active) {
        shield_anim_state = 2;
    } else {
        shield_anim_state = 4;
    }

    image_speed = 1;
}


// ==========================================
// LIBERAR ESCUDO
// ==========================================

else if (
    shield_anim_state == 4
    && sprite_index == spr_player_shield_activate
) {

    shield_anim_state = 0;

    image_index = 0;
    image_speed = 1;
}


// ==========================================
// ESCUDO ROTO
// ==========================================

else if (
    shield_anim_state == 3
    && sprite_index == spr_player_shield_break
) {

    shield_anim_state = 0;
    image_speed = 1;
}


// ==========================================
// ATAQUE CUERPO A CUERPO
// ==========================================

else if (
    attacking
    && (
        sprite_index == spr_player_attack_melee_left
        || sprite_index == spr_player_attack_melee_right
        || sprite_index == spr_player_attack_melee_up
    )
) {

    attacking = false;
    attack_direction = 0;
    attack_hitbox_active = false;

    image_speed = 1;
}


// ==========================================
// BOLA DE FUEGO
// ==========================================

else if (
    casting_fireball
    && (
        sprite_index == spr_player_cast_fireball_left
        || sprite_index == spr_player_cast_fireball_right
    )
) {

    casting_fireball = false;
    fireball_spawned = false;

    image_speed = 1;
}


// ==========================================
// GRANADA
// ==========================================

else if (
    throwing_grenade
    && (
        sprite_index == spr_player_throw_grenade_left
        || sprite_index == spr_player_throw_grenade_right
    )
) {

    throwing_grenade = false;
    grenade_spawned = false;

    image_speed = 1;
}