/// STEP - OBJ_BOSS3_TONGUE


// ==================================================
// VALIDAR JEFE
// ==================================================

if (!instance_exists(owner_id)) {
    instance_destroy();
    exit;
}

var boss = owner_id;


// ==================================================
// CANCELAR SI EL JEFE MUERE
// ==================================================

if (
    boss.is_dead
    || boss.dialogue_active
) {
    instance_destroy();
    exit;
}


// ==================================================
// POSICIÓN EXACTA DEL JEFE
// ==================================================

x = boss.x;
y = boss.y;


// ==================================================
// ESCALA
// ==================================================

image_xscale = tongue_scale_x;
image_yscale = tongue_scale_y;


// ==================================================
// PROFUNDIDAD
// ==================================================

depth = boss.depth - 1;


// ==================================================
// DURACIÓN DEL ATAQUE
// ==================================================

life_timer -= delta_time / 1000000;

if (life_timer <= 0) {

    damage_enabled = false;

    instance_destroy();
}