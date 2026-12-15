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

    var total_hitboxes = instance_number(obj_boss_attack_hitbox);

    for (var i = 0; i < total_hitboxes; i++) {

        var hb = instance_find(obj_boss_attack_hitbox, i);

        if (hb == noone) {
            continue;
        }

        var hitbox_left = hb.x - hb.hitbox_width / 2;
        var hitbox_right = hb.x + hb.hitbox_width / 2;

        var hitbox_top = hb.y - hb.hitbox_height / 2;
        var hitbox_bottom = hb.y + hb.hitbox_height / 2;

        if (
            bbox_right > hitbox_left
            && bbox_left < hitbox_right
            && bbox_bottom > hitbox_top
            && bbox_top < hitbox_bottom
        ) {

            if (instance_exists(hb.owner_id)) {

                var owner = hb.owner_id;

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
    // DETECTAR RAÍCES DEL BOSS 3
    // ==========================================

    if (touching_source == noone) {

        var root = instance_place(
            x,
            y,
            obj_boss3_raiz
        );

        if (
            root != noone
            && root.damage_enabled
        ) {

            touching_source = root;
        }
    }


    // ==========================================
    // DETECTAR LENGUA DEL BOSS 3
    // ==========================================

    if (touching_source == noone) {

        var boss3_tongue = instance_place(
            x,
            y,
            obj_boss3_tongue
        );

        if (
            boss3_tongue != noone
            && boss3_tongue.damage_enabled
        ) {

            touching_source = boss3_tongue;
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


    // ==========================================
    // DETECTAR CONTACTO CON EL BEBÉ
    // ==========================================

    if (touching_source == noone) {

        var baby = instance_place(
            x,
            y,
            obj_boss_2_bebe
        );

        if (
            baby != noone
            && baby.contact_enabled
            && baby.contact_cooldown <= 0
        ) {

            touching_source = baby;
        }
    }


    // ==========================================
    // VALIDAR CONTACTO
    // ==========================================

    if (touching_source == noone) {
        return;
    }


    // ==========================================
    // IDENTIFICAR SI ES EL BEBÉ
    // ==========================================

    var is_baby_contact = (
        touching_source.object_index == obj_boss_2_bebe
    );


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

            // REGISTRAR GOLPE DEL JEFE
            if (boss_owner != noone) {
                boss_owner.last_player_attack = boss_serial;
            }

            // TIEMPO DE RECARGA DEL CONTACTO DEL BEBÉ
            if (is_baby_contact) {
                touching_source.contact_cooldown = 0.75;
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
    // TIEMPO DE RECARGA DEL CONTACTO DEL BEBÉ
    // ==========================================

    if (is_baby_contact) {
        touching_source.contact_cooldown = 0.75;
    }


    // ==========================================
    // RESTAR VIDA
    // ==========================================

    hp -= touching_source.contact_damage;

    invincibility_timer = invincibility_duration;
    damage_freeze_timer = damage_freeze_duration;
	
	// SONIDO DE DAÑO DEL JUGADOR
	audio_play_sound(snd_damage, 1, false);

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
    // RETROCESO HORIZONTAL CON COLISIONES
    // ==========================================

    var push_direction = sign(
        x - touching_source.x
    );

    if (push_direction == 0) {
        push_direction = -facing;
    }

    repeat (8) {

        if (!player_meets_wall(
            x + push_direction,
            y
        )) {

            x += push_direction;
        }
        else {

            break;
        }
    }
}