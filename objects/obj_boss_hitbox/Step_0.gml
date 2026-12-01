
/// STEP - OBJ_BOSS_HITBOX

// ===================================
// COMPROBAR QUE EXISTE EL JEFE
// ===================================

if (!instance_exists(boss_id)) {
    instance_destroy();
    exit;
}

// ===================================
// SEGUIR AL JEFE
// ===================================

x = boss_id.x;
y = boss_id.y;

// ===================================
// ACTIVAR HITBOXES DURANTE EL ATAQUE
// ===================================

var attack_active = (
    boss_id.boss_state == 1 &&
    boss_id.attack_timer >= boss_id.attack_active_start &&
    boss_id.attack_timer <= boss_id.attack_active_end
);

// Activar o desactivar cada hitbox
for (var i = 0; i < array_length(hitboxes); i++) {
    hitboxes[i].active = attack_active;
}

// ===================================
// CONTROL DE NUEVOS ATAQUES
// ===================================

if (attack_active && !attack_was_active) {
    boss_id.hit_applied = false;
}

attack_was_active = attack_active;

// ===================================
// DETECTAR COLISIONES CON EL JUGADOR
// ===================================

if (attack_active && !boss_id.hit_applied) {

    var player = instance_find(obj_player, 0);

    if (player != noone && !player.dead) {

        for (var i = 0; i < array_length(hitboxes); i++) {

            var hb = hitboxes[i];

            if (!hb.active) {
                continue;
            }

            // Coordenadas de la hitbox
            var hit_left = x + hb.x;
            var hit_top = y + hb.y;

            var hit_right = hit_left + hb.w;
            var hit_bottom = hit_top + hb.h;

            // Comprobar intersección rectangular
            var collision = (
                hit_right > player.bbox_left &&
                hit_left < player.bbox_right &&
                hit_bottom > player.bbox_top &&
                hit_top < player.bbox_bottom
            );

            if (collision) {

                // ===================================
                // DAÑO AL ESCUDO
                // ===================================

                if (
                    player.shield_active &&
                    !player.shield_broken &&
                    player.shield_durability > 0
                ) {

                    player.shield_durability -= hb.damage;

                    player.shield_hit_timer = 10;

                    if (player.shield_durability <= 0) {

                        player.shield_durability = 0;

                        player.shield_broken = true;
                        player.shield_active = false;

                        player.shield_break_timer =
                            player.shield_break_duration;

                        player.shield_anim_state = 3;
                    }

                }

                // ===================================
                // DAÑO A LA VIDA
                // ===================================

                else if (player.invincibility_timer <= 0) {

                    player.hp -= hb.damage;

                    player.taking_damage = true;

                    player.invincibility_timer =
                        player.invincibility_duration;

                    player.damage_freeze_timer =
                        player.damage_freeze_duration;

                    if (player.hp <= 0) {

                        player.hp = 0;
                        player.dead = true;
                    }
                }

                // Evitar impactos repetidos
                boss_id.hit_applied = true;

                break;
            }
        }
    }
}

// ===================================
// DESACTIVAR AL TERMINAR EL ATAQUE
// ===================================

if (!attack_active) {

    for (var i = 0; i < array_length(hitboxes); i++) {
        hitboxes[i].active = false;
    }
}
