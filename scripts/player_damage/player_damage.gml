
function player_receive_damage() {

    if (
        invincibility_timer > 0
        || dash_active
    ) {
        return;
    }

    // ==========================================
    // DETECTAR HITBOX DEL JEFE
    // ==========================================

    
var touching_source = noone;
var boss_owner = noone;
var boss_serial = -1;

// ==========================================
// DETECTAR HITBOX DEL JEFE
// ==========================================

// Comprobar manualmente la intersección
// entre el rectángulo del jugador y cada hitbox.

var total_hitboxes = instance_number(obj_boss_attack_hitbox);

for (var i = 0; i < total_hitboxes; i++) {

    var hb = instance_find(obj_boss_attack_hitbox, i);

    if (hb == noone) continue;

    var hitbox_left = hb.x - hb.hitbox_width / 2;
    var hitbox_right = hb.x + hb.hitbox_width / 2;

    var hitbox_top = hb.y - hb.hitbox_height / 2;
    var hitbox_bottom = hb.y + hb.hitbox_height / 2;

    // Comprobar intersección de rectángulos.

    if (
        bbox_right > hitbox_left
        && bbox_left < hitbox_right
        && bbox_bottom > hitbox_top
        && bbox_top < hitbox_bottom
    ) {

        if (instance_exists(hb.owner_id)) {

            var owner = hb.owner_id;

            // Evitar recibir daño dos veces
            // durante el mismo ataque.

            if (owner.last_player_attack != hb.attack_serial) {

                touching_source = hb;
                boss_owner = owner;
                boss_serial = hb.attack_serial;

                break;
            }
        }
    }
}


    // ==========================================
    // DETECTAR ENEMIGO NORMAL
    // ==========================================

    if (touching_source == noone) {

        touching_source = instance_place(
            x,
            y,
            par_enemy
        );
    }

    if (touching_source == noone) {
        return;
    }

    // ==========================================
    // EL ESCUDO BLOQUEA EL DAÑO
    // ==========================================

    if (shield_active) {

        if (shield_hit_timer <= 0) {

            shield_durability -=
                touching_source.contact_damage * 25;

            shield_hit_timer = 15;
            shield_regen_timer = shield_regen_delay;

            var enemy_push = sign(
                touching_source.x - x
            );

            if (enemy_push == 0) {
                enemy_push = facing;
            }

            touching_source.knockback_speed =
                enemy_push * 2;

            // Registrar que este ataque ya golpeó el escudo.
            if (boss_owner != noone) {
                boss_owner.last_player_attack = boss_serial;
            }

            if (shield_durability <= 0) {

                shield_durability = 0;
                shield_active = false;
                shield_broken = true;
                shield_break_timer = shield_break_duration;
                shield_anim_state = 3;
            }
        }

        return;
    }

    // ==========================================
    // REGISTRAR GOLPE DEL JEFE
    // ==========================================

    if (boss_owner != noone) {
        boss_owner.last_player_attack = boss_serial;
    }

    // ==========================================
    // RESTAR VIDA
    // ==========================================

    hp -= touching_source.contact_damage;

    invincibility_timer = invincibility_duration;
    damage_freeze_timer = damage_freeze_duration;

    // ==========================================
    // CANCELAR ACCIONES
    // ==========================================

    attacking = false;
    casting_fireball = false;
    throwing_grenade = false;
    dash_active = false;

    fireball_spawned = false;
    grenade_spawned = false;

    shield_active = false;
    shield_anim_state = 0;

    if (hp <= 0) {

        hp = 0;
        dead = true;
        taking_damage = false;

    }
    else {

        taking_damage = true;
    }

    // ==========================================
    // GRANOS EXPULSADOS
    // ==========================================

    var kernel_amount;

    if (dead) {
        kernel_amount = 10;
    }
    else {
        kernel_amount = 4;
    }

    repeat (kernel_amount) {

        instance_create_depth(
            x + random_range(-8, 8),
            y - random_range(25, 42),
            depth - 1,
            obj_corn_kernel_particle
        );
    }

    // ==========================================
    // RETROCESO HORIZONTAL
    // ==========================================

    var push_direction = sign(
        x - touching_source.x
    );

    if (push_direction == 0) {
        push_direction = -facing;
    }

    repeat (8) {

        if (!place_meeting(
            x + push_direction,
            y,
            obj_solid
        )) {

            x += push_direction;
        }
    }
}
