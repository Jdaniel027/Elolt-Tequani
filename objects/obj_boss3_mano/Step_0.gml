/// STEP - OBJ_BOSS3_MANO


// ==================================================
// VALIDAR JEFE
// ==================================================

if (!instance_exists(owner_id)) {

    instance_destroy();
    exit;
}

var boss = owner_id;


// ==================================================
// VALIDAR MUERTE
// ==================================================

if (boss.is_dead) {

    if (instance_exists(root_id)) {
        instance_destroy(root_id);
    }

    instance_destroy();
    exit;
}


// ==================================================
// ACOMPAÑAR AL JEFE VERTICALMENTE
// ==================================================

y = boss.y + boss.hand_y_offset;


// ==================================================
// ESCALA
// ==================================================

image_xscale = abs(boss.image_xscale);
image_yscale = abs(boss.image_yscale);


// ==================================================
// PROFUNDIDAD
// ==================================================

depth = boss.depth + boss.hand_depth_offset;


// ==================================================
// VISIBILIDAD
// ==================================================

visible = true;
image_alpha = 1;