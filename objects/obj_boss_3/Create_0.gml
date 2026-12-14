
// ==================================================
// CREATE - OBJ_BOSS_3
// ==================================================


// ==================================================
// VIDA Y COMBATE
// ==================================================

max_hp = 100;
hp = max_hp;

is_dead = false;
death_animation_finished = false;
return_to_menu_started = false;

last_player_attack = -1;
boss_attack_serial = 0;

damage_flash_timer = 0;


// ==================================================
// FASES
// ==================================================

phase = 1;
phase2_threshold = 0.75;
phase2_pending = false;

roots_enabled = false;


// ==================================================
// ESTADOS
// ==================================================

BOSS3_STARTUP = 0;
BOSS3_MODE_TRANSITION = 1;
BOSS3_ATTACK_IDLE = 2;
BOSS3_TONGUE_ATTACK = 3;
BOSS3_PHASE2_TRANSITION = 4;
BOSS3_ROOTS_APPEARING = 5;
BOSS3_DEATH = 6;

boss_state = BOSS3_STARTUP;


// ==================================================
// MOVIMIENTO DEL CUERPO
// ==================================================

move_speed = 2;
move_direction = 1;

edge_margin = 600;

move_left_limit = edge_margin;
move_right_limit = room_width - edge_margin;

if (move_left_limit > move_right_limit) {
    move_left_limit = 0;
    move_right_limit = room_width;
}


// ==================================================
// SPRITES DEL CUERPO
// ==================================================

normal_sprite = spr_boss3_idle;

phase1_mode_sprite = spr_boss3_modo_de_ataque;
phase1_idle_sprite = spr_boss3_ataque_idle;

phase2_mode_sprite = spr_boss3_modo_de_ataque_raices;
phase2_idle_sprite = spr_boss3_base;

death_sprite = spr_boss3_muerte;


// ==================================================
// SPRITES DE LENGUA
// ==================================================

tongue_attack_right_phase1 = spr_boss3_ataque_lengua_der;
tongue_attack_left_phase1 = spr_boss3_ataque_lengua_izq;

tongue_attack_right_phase2 = spr_boss3_ataque_lengua_der_sm;
tongue_attack_left_phase2 = spr_boss3_ataque_lengua_izq_sm;


// ==================================================
// VELOCIDADES DE ANIMACIÓN
// ==================================================

mode_animation_speed = 1.0;
idle_animation_speed = 1.0;
tongue_animation_speed = 1.0;

sprite_index = normal_sprite;
image_index = 0;
image_speed = idle_animation_speed;

image_blend = c_white;


// ==================================================
// ATAQUES DE LENGUA
// ==================================================

tongue_active_duration = 0.65;

tongue_interval = 1.0;
tongue_cooldown = 1.0;

tongue_timer = tongue_interval;
tongue_cooldown_timer = 0;

tongue_direction = 1;

tongue_instance_id = noone;


// ==================================================
// REFERENCIAS A MANOS Y RAÍCES
// ==================================================

hands_created = false;

left_hand_id = noone;
right_hand_id = noone;

left_root_id = noone;
right_root_id = noone;


// ==================================================
// CONFIGURACIÓN DE MANOS
// ==================================================

root_hand_gap_px = 5;

root_horizontal_gap_px = 240;

root_horizontal_center_spacing = 140;

hand_y_offset = 0;

root_hand_speed = 4;


// ==================================================
// CONFIGURACIÓN DE RAÍCES
// ==================================================

root_scale_multiplier = 1.5;

root_attachment_gap = 0;

root_horizontal_offset = 210;

root_appearance_speed = 1.0;
root_damage = 1;

root_depth_offset = -2;
hand_depth_offset = -1;


// ==================================================
// ÚNICO MOVIMIENTO DE RAÍCES
// ==================================================

root_mode = 0;

root_group_center_x = x;

root_horizontal_direction = 1;
root_horizontal_reforming = false;

root_sweep_min_x = 0;
root_sweep_max_x = room_width;


// ==================================================
// DIÁLOGO INICIAL
// ==================================================

dialogue_active = false;
dialogue_started = false;
dialogue_was_shown = false;
dialogue_seen_registered = false;

post_dialogue_pause = 0;

// Compatibilidad con el sistema compartido de diálogos.
attack_counter = 0;
attack_ready = false;


dialogue_pages = [
    "Como es posible...?",
    "Dos dioses... derrotados por alguien como tu?",
    "No permitire que semejante humillacion continue!",
    "Aqui termina tu camino. No volveras a levantarte!"
];

var intro_player = instance_find(obj_player, 0);

if (intro_player != noone) {

    if (!variable_instance_exists(
        intro_player,
        "boss3_intro_seen"
    )) {
        intro_player.boss3_intro_seen = false;
    }

    dialogue_active = !intro_player.boss3_intro_seen;
}

dialogue_was_shown = dialogue_active;


// ==================================================
// TEMPORIZADORES
// ==================================================

startup_timer = 0.8;


// ==================================================
// CAMBIAR ANIMACIÓN
// ==================================================

boss3_set_animation = function(_sprite, _speed) {

    sprite_index = _sprite;
    image_index = 0;
    image_speed = _speed;
};


// ==================================================
// [B3-POS-ROOT-01] POSICIONAR RAÍCES DEBAJO DE SUS MANOS
// ==================================================

boss3_attach_root = function(_root, _hand) {

    if (
        !instance_exists(_root)
        || !instance_exists(_hand)
    ) {
        return;
    }

    var hand_sprite = _hand.sprite_index;
    var root_sprite = _root.sprite_index;

    if (
        hand_sprite < 0
        || root_sprite < 0
    ) {
        return;
    }

    _root.x =
        _hand.x
        + (_root.side * root_horizontal_offset);

    var hand_bottom_offset =
        (
            sprite_get_bbox_bottom(hand_sprite)
            - sprite_get_yoffset(hand_sprite)
        ) * abs(_hand.image_yscale);

    var root_top_offset =
        (
            sprite_get_bbox_top(root_sprite)
            - sprite_get_yoffset(root_sprite)
        ) * abs(_root.image_yscale);

    _root.y =
        _hand.y
        + hand_bottom_offset
        - root_top_offset
        + root_attachment_gap;

    _root.depth = _hand.depth - 1;

    _root.visible = true;
    _root.image_alpha = 1;
};


// ==================================================
// [B3-CREATE-ROOT-02] CREAR LAS DOS MANOS Y SUS RAÍCES
// ==================================================

boss3_create_hands_and_roots = function() {

    if (hands_created) {
        return;
    }

    var scale_x = max(0.01, abs(image_xscale));
    var scale_y = max(0.01, abs(image_yscale));

    var left_sprite = spr_boss3_mano_izq;
    var right_sprite = spr_boss3_mano_der;

    root_horizontal_center_spacing = 140;

    var horizontal_half_gap =
        root_horizontal_center_spacing * 0.5;

    var left_bbox_local = (
        sprite_get_bbox_left(left_sprite)
        - sprite_get_xoffset(left_sprite)
    ) * scale_x;

    var right_bbox_local = (
        sprite_get_bbox_right(right_sprite)
        - sprite_get_xoffset(right_sprite)
    ) * scale_x;

    root_sweep_min_x =
        horizontal_half_gap - left_bbox_local;

    root_sweep_max_x =
        room_width
        - horizontal_half_gap
        - right_bbox_local;

    if (root_sweep_min_x > root_sweep_max_x) {

        root_sweep_min_x = room_width * 0.5;
        root_sweep_max_x = room_width * 0.5;
    }

    root_group_center_x = clamp(
        x,
        root_sweep_min_x,
        root_sweep_max_x
    );

    root_horizontal_direction = 1;
    root_horizontal_reforming = false;

    root_mode = 0;


    // ==================================================
    // MANO IZQUIERDA
    // ==================================================

    left_hand_id = instance_create_depth(
        root_group_center_x - horizontal_half_gap,
        y + hand_y_offset,
        depth + hand_depth_offset,
        obj_boss3_mano
    );

    left_hand_id.owner_id = id;
    left_hand_id.side = -1;

    left_hand_id.sprite_index = left_sprite;
    left_hand_id.mask_index = left_sprite;

    left_hand_id.image_xscale = scale_x;
    left_hand_id.image_yscale = scale_y;

    left_hand_id.image_speed = 0;


    // ==================================================
    // MANO DERECHA
    // ==================================================

    right_hand_id = instance_create_depth(
        root_group_center_x + horizontal_half_gap,
        y + hand_y_offset,
        depth + hand_depth_offset,
        obj_boss3_mano
    );

    right_hand_id.owner_id = id;
    right_hand_id.side = 1;

    right_hand_id.sprite_index = right_sprite;
    right_hand_id.mask_index = right_sprite;

    right_hand_id.image_xscale = scale_x;
    right_hand_id.image_yscale = scale_y;

    right_hand_id.image_speed = 0;


    var root_scale_x = scale_x * root_scale_multiplier;
    var root_scale_y = scale_y * root_scale_multiplier;


    // ==================================================
    // RAÍZ IZQUIERDA
    // ==================================================

    left_root_id = instance_create_depth(
        left_hand_id.x,
        left_hand_id.y,
        depth + root_depth_offset,
        obj_boss3_raiz
    );

    left_root_id.owner_id = id;
    left_root_id.hand_id = left_hand_id;

    left_root_id.side = -1;

    left_root_id.appearance_sprite = spr_boss3_raices_bajando;
    left_root_id.permanent_sprite = spr_boss3_raices;

    left_root_id.sprite_index = spr_boss3_raices_bajando;
    left_root_id.mask_index = spr_boss3_raices_bajando;

    left_root_id.image_xscale = root_scale_x;
    left_root_id.image_yscale = root_scale_y;

    left_root_id.image_index = 0;
    left_root_id.image_speed = root_appearance_speed;

    left_root_id.appearance_finished = false;
    left_root_id.damage_enabled = false;

    left_hand_id.root_id = left_root_id;


    // ==================================================
    // RAÍZ DERECHA
    // ==================================================

    right_root_id = instance_create_depth(
        right_hand_id.x,
        right_hand_id.y,
        depth + root_depth_offset,
        obj_boss3_raiz
    );

    right_root_id.owner_id = id;
    right_root_id.hand_id = right_hand_id;

    right_root_id.side = 1;

    right_root_id.appearance_sprite = spr_boss3_raices_bajando;
    right_root_id.permanent_sprite = spr_boss3_raices;

    right_root_id.sprite_index = spr_boss3_raices_bajando;
    right_root_id.mask_index = spr_boss3_raices_bajando;

    right_root_id.image_xscale = root_scale_x;
    right_root_id.image_yscale = root_scale_y;

    right_root_id.image_index = 0;
    right_root_id.image_speed = root_appearance_speed;

    right_root_id.appearance_finished = false;
    right_root_id.damage_enabled = false;

    right_hand_id.root_id = right_root_id;


    // --------------------------------------------------
    // POSICIONAMIENTO INICIAL
    // --------------------------------------------------

    boss3_attach_root(left_root_id, left_hand_id);
    boss3_attach_root(right_root_id, right_hand_id);


    // --------------------------------------------------
    // DIAGNÓSTICO
    // --------------------------------------------------

    show_debug_message(
        "BOSS3 IZQUIERDA | Mano X: "
        + string(left_hand_id.x)
        + " | Raíz X: "
        + string(left_root_id.x)
        + " | Mano Y: "
        + string(left_hand_id.y)
        + " | Raíz Y: "
        + string(left_root_id.y)
        + " | Side: "
        + string(left_root_id.side)
    );

    show_debug_message(
        "BOSS3 DERECHA | Mano X: "
        + string(right_hand_id.x)
        + " | Raíz X: "
        + string(right_root_id.x)
        + " | Mano Y: "
        + string(right_hand_id.y)
        + " | Raíz Y: "
        + string(right_root_id.y)
        + " | Side: "
        + string(right_root_id.side)
    );

    hands_created = true;
};


// ==================================================
// [B3-MOVE-HANDS-03] ACTUALIZAR MOVIMIENTO DE AMBAS MANOS
// ==================================================

boss3_update_hand_pair = function(_frame_factor) {

    if (
        !hands_created
        || !instance_exists(left_hand_id)
        || !instance_exists(right_hand_id)
    ) {
        return;
    }

    var left = left_hand_id;
    var right = right_hand_id;

    left.image_xscale = abs(image_xscale);
    left.image_yscale = abs(image_yscale);

    right.image_xscale = abs(image_xscale);
    right.image_yscale = abs(image_yscale);

    left.y = y + hand_y_offset;
    right.y = y + hand_y_offset;

    var half_horizontal =
        root_horizontal_center_spacing * 0.5;

    if (!roots_enabled) {

        root_group_center_x = clamp(
            x,
            root_sweep_min_x,
            root_sweep_max_x
        );

        root_horizontal_reforming = false;
    }
    else {

        var movement_amount =
            root_hand_speed * _frame_factor;

        root_group_center_x +=
            root_horizontal_direction * movement_amount;

        if (root_group_center_x <= root_sweep_min_x) {

            root_group_center_x = root_sweep_min_x;
            root_horizontal_direction = 1;
        }
        else if (root_group_center_x >= root_sweep_max_x) {

            root_group_center_x = root_sweep_max_x;
            root_horizontal_direction = -1;
        }
    }

    left.x =
        root_group_center_x - half_horizontal;

    right.x =
        root_group_center_x + half_horizontal;

    if (instance_exists(left.root_id)) {

        boss3_attach_root(
            left.root_id,
            left_hand_id
        );
    }

    if (instance_exists(right.root_id)) {

        boss3_attach_root(
            right.root_id,
            right_hand_id
        );
    }
};


// ==================================================
// INICIAR ATAQUE DE LENGUA
// ==================================================

boss3_start_tongue_attack = function() {

    var target = instance_find(obj_player, 0);

    if (target != noone) {

        var boss_center_x = (
            bbox_left + bbox_right
        ) * 0.5;

        var player_center_x = (
            target.bbox_left + target.bbox_right
        ) * 0.5;

        if (player_center_x < boss_center_x) {
            tongue_direction = -1;
        }
        else if (player_center_x > boss_center_x) {
            tongue_direction = 1;
        }
        else {
            tongue_direction = move_direction;
        }
    }
    else {
        tongue_direction = move_direction;
    }

    var tongue_sprite;

    if (phase == 1) {

        if (tongue_direction > 0) {
            tongue_sprite = tongue_attack_right_phase1;
        }
        else {
            tongue_sprite = tongue_attack_left_phase1;
        }
    }
    else {

        if (tongue_direction > 0) {
            tongue_sprite = tongue_attack_right_phase2;
        }
        else {
            tongue_sprite = tongue_attack_left_phase2;
        }
    }

    boss3_set_animation(
        tongue_sprite,
        tongue_animation_speed
    );

    boss_state = BOSS3_TONGUE_ATTACK;

    boss_attack_serial++;

    if (instance_exists(tongue_instance_id)) {
        instance_destroy(tongue_instance_id);
    }

    var tongue = instance_create_depth(
        x,
        y,
        depth - 1,
        obj_boss3_tongue
    );

    tongue_instance_id = tongue;

    tongue.owner_id = id;
    tongue.attack_serial = boss_attack_serial;
    tongue.attack_direction = tongue_direction;

    tongue.life_timer = tongue_active_duration;
    tongue.damage_enabled = true;

    if (tongue_direction > 0) {
        tongue.sprite_index = spr_boss3_lengua_der;
    }
    else {
        tongue.sprite_index = spr_boss3_lengua_izq;
    }

    tongue.mask_index = tongue.sprite_index;

    tongue.image_index = 0;
    tongue.image_speed = tongue_animation_speed;

    tongue.image_xscale = abs(image_xscale);
    tongue.image_yscale = abs(image_yscale);
};


// ==================================================
// INICIAR TRANSICIÓN A FASE 2
// ==================================================

boss3_start_phase2 = function() {

    if (
        phase != 1
        || is_dead
    ) {
        return;
    }

    boss_state = BOSS3_PHASE2_TRANSITION;

    boss3_set_animation(
        phase2_mode_sprite,
        mode_animation_speed
    );
};


// ==================================================
// RECIBIR DAÑO
// ==================================================

recibir_dano = function(_cantidad) {

    if (
        is_dead
        || dialogue_active
        || _cantidad <= 0
    ) {
        return false;
    }

    hp -= _cantidad;
    hp = max(0, hp);

    damage_flash_timer = 0.10;
    image_blend = c_red;


    // MUERTE

    if (hp <= 0) {

        hp = 0;

        is_dead = true;
        roots_enabled = false;

        boss_state = BOSS3_DEATH;

        boss3_set_animation(
            death_sprite,
            mode_animation_speed
        );

        return true;
    }


    // CAMBIO DE FASE

    if (
        phase == 1
        && hp <= max_hp * phase2_threshold
    ) {

        phase2_pending = true;
    }

    return true;
};
