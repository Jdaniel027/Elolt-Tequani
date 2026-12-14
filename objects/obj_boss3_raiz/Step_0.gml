
/// STEP - OBJ_BOSS3_RAIZ

// ==================================================
// VALIDAR JEFE Y MANO
// ==================================================

if (!instance_exists(owner_id)) {
    instance_destroy();
    exit;
}

if (!instance_exists(hand_id)) {
    instance_destroy();
    exit;
}

var boss = owner_id;
var hand = hand_id;

// ==================================================
// JEFE MUERTO
// ==================================================

if (boss.is_dead) {

    damage_enabled = false;

    instance_destroy();
    exit;
}

// ==================================================
// MANTENER ESCALA
// ==================================================

image_xscale =
    abs(boss.image_xscale) * boss.root_scale_multiplier;

image_yscale =
    abs(boss.image_yscale) * boss.root_scale_multiplier;

// ==================================================
// ANIMACIÓN DE APARICIÓN
// ==================================================

if (!appearance_finished) {

    if (sprite_index != appearance_sprite) {

        sprite_index = appearance_sprite;
        mask_index = appearance_sprite;

        image_index = 0;
    }

    image_speed = boss.root_appearance_speed;

    damage_enabled = false;

    if (image_index >= image_number - 1) {

        appearance_finished = true;

        sprite_index = permanent_sprite;
        mask_index = permanent_sprite;

        image_index = 0;
        image_speed = 0;

        damage_enabled = boss.roots_enabled;
    }
}

// ==================================================
// RAÍZ PERMANENTE
// ==================================================

else {

    if (sprite_index != permanent_sprite) {

        sprite_index = permanent_sprite;
        mask_index = permanent_sprite;

        image_index = 0;
    }

    image_speed = 0;

    damage_enabled = boss.roots_enabled;
}

// ==================================================
// SEGUIR A LA MANO
// ==================================================

boss.boss3_attach_root(id, hand);
