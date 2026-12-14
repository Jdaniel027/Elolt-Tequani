
 // ==================================================
 // CALCULAR SIGUIENTE POSICIÓN
 // ==================================================

var next_x = x + move_speed * move_direction;


// ==================================================
// COLISIÓN CON PAREDES Y TILEMAP
// ==================================================

if (projectile_meets_wall(next_x, y, hit_radius)) {

    instance_create_depth(
        x,
        y,
        depth - 1,
        obj_melee_impact
    );

    instance_destroy();
    exit;
}


// ==================================================
// MOVIMIENTO
// ==================================================

x = next_x;


// ==================================================
// COLISIÓN CON ENEMIGOS
// ==================================================

var enemy = collision_circle(
    x,
    y,
    hit_radius,
    par_enemy,
    false,
    true
);

if (enemy != noone) {

    if (enemy.object_index == obj_boss_1) {

        if (enemy.hp > 0) {
            enemy.recibir_dano(damage);
        }

    }
    else {

        enemy.hp -= damage;
        enemy.hit_flash_timer = 6;
        enemy.knockback_speed = move_direction * 2;
    }

    instance_create_depth(
        x,
        y,
        depth - 1,
        obj_melee_impact
    );

    instance_destroy();
    exit;
}


// ==================================================
// COLISIÓN DIRECTA CON BOSS 1
// ==================================================

var boss = collision_circle(
    x,
    y,
    hit_radius,
    obj_boss_1,
    false,
    true
);

if (boss != noone) {

    if (boss.hp > 0) {
        boss.recibir_dano(damage);
    }

    instance_create_depth(
        x,
        y,
        depth - 1,
        obj_melee_impact
    );

    instance_destroy();
    exit;
}


// ==================================================
// COLISIÓN DIRECTA CON BOSS 3
// ==================================================

var boss3 = collision_circle(
    x,
    y,
    hit_radius,
    obj_boss_3,
    false,
    true
);

if (boss3 != noone) {

    if (
        !boss3.is_dead
        && boss3.hp > 0
    ) {
        boss3.recibir_dano(damage);
    }

    instance_create_depth(
        x,
        y,
        depth - 1,
        obj_melee_impact
    );

    instance_destroy();
    exit;
}


// ==================================================
// TIEMPO DE VIDA
// ==================================================

life -= 1;

if (life <= 0) {
    instance_destroy();
}
