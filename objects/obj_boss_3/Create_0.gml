/// CREATE - OBJ_BOSS_3

// ==================================================
// VIDA Y COMBATE
// ==================================================

max_hp = 100;
hp = max_hp;

is_dead = false;
death_animation_finished = false;

last_player_attack = -1;
boss_attack_serial = 0;

damage_flash_timer = 0;


// ==================================================
// FASES
// ==================================================

phase = 1;

phase2_threshold = 0.75;
phase2_pending = false;

// Las raíces se activarán al terminar la transición.
roots_enabled = false;


// ==================================================
// ESTADOS
// ==================================================

BOSS3_STARTUP = 0;
BOSS3_MODE_TRANSITION = 1;
BOSS3_ATTACK_IDLE = 2;
BOSS3_TONGUE_ATTACK = 3;
BOSS3_PHASE2_TRANSITION = 4;
BOSS3_DEATH = 5;

boss_state = BOSS3_STARTUP;


// ==================================================
// MOVIMIENTO HORIZONTAL
// ==================================================

// Se conserva el patrón de movimiento de Boss1.
move_speed = 2;
move_direction = 1;

edge_margin = 600;

move_left_limit = edge_margin;
move_right_limit = room_width - edge_margin;

// Evitar límites imposibles en habitaciones pequeñas.
var half_width = sprite_get_width(spr_boss3_idle)
    * abs(image_xscale) * 0.5;

if (move_left_limit >= move_right_limit) {
    move_left_limit = half_width;
    move_right_limit = room_width - half_width;
}

// Ajustar la posición inicial.
x = clamp(x, move_left_limit, move_right_limit);


// ==================================================
// ANIMACIONES
// ==================================================

normal_sprite = spr_boss3_idle;

phase1_mode_sprite = spr_boss3_modo_de_ataque;
phase1_idle_sprite = spr_boss3_ataque_idle;

phase2_mode_sprite = spr_boss3_modo_de_ataque_raices;
phase2_idle_sprite = spr_boss3_base;

death_sprite = spr_boss3_muerte;

// Velocidades normales de reproducción.
mode_animation_speed = 1.0;
idle_animation_speed = 1.0;
tongue_animation_speed = 1.0;

sprite_index = normal_sprite;
image_index = 0;
image_speed = idle_animation_speed;


// ==================================================
// ATAQUES DE LENGUA
// ==================================================

// Tiempo entre ataques.
tongue_interval = 4.0;
tongue_cooldown = 1.0;

// Dirección del ataque:
//  1 = derecha
// -1 = izquierda
tongue_direction = 1;

// Animaciones de fase 1.
tongue_attack_right_phase1 = spr_boss3_ataque_lengua_der;
tongue_attack_left_phase1 = spr_boss3_ataque_lengua_izq;

// Animaciones de fase 2.
tongue_attack_right_phase2 = spr_boss3_ataque_lengua_der_sm;
tongue_attack_left_phase2 = spr_boss3_ataque_lengua_izq_sm;

// ==================================================
// CONFIGURACIÓN DE LENGUA
// ==================================================

tongue_active_duration = 0.65;

tongue_offset_x = 400;
tongue_offset_y = -30;

tongue_scale_x = 2.7;
tongue_scale_y = 2.7;

tongue_animation_speed = 1.0;

tongue_instance_id = noone;

// ==================================================
// ATAQUES DE RAÍCES
// ==================================================

// 0 = delimitación horizontal.
// 1 = persecución del jugador.

root_mode = 0;

// Tiempo que permanece cada modo.
root_mode_interval = 7.0;
root_mode_timer = root_mode_interval;

// Aumenta cada vez que cambia el modo.
// Las manos utilizarán este número para detectar cambios.
root_mode_serial = 0;


// ==================================================
// DIÁLOGO
// ==================================================

dialogue_active = false;

// Se utilizará cuando definamos el diálogo de este jefe.
dialogue_pages = [];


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
// INICIAR ATAQUE DE LENGUA
// ==================================================

boss3_start_tongue_attack = function() {

    // ----------------------------------------------
    // DETERMINAR DIRECCIÓN
    // ----------------------------------------------

    var target = instance_find(obj_player, 0);

    if (target != noone) {

        tongue_direction = sign(target.x - x);

        if (tongue_direction == 0) {
            tongue_direction = move_direction;
        }
    }
    else {

        tongue_direction = move_direction;
    }


    // ----------------------------------------------
    // ANIMACIÓN DEL CUERPO
    // ----------------------------------------------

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


    // ----------------------------------------------
    // IDENTIFICAR ATAQUE
    // ----------------------------------------------

    boss_attack_serial++;


    // ----------------------------------------------
    // ELIMINAR LENGUA ANTERIOR
    // ----------------------------------------------

    if (instance_exists(tongue_instance_id)) {
        instance_destroy(tongue_instance_id);
    }


    // ----------------------------------------------
    // CREAR LENGUA EN LA POSICIÓN DEL JEFE
    // ----------------------------------------------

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

    tongue.tongue_scale_x = 2.7;
    tongue.tongue_scale_y = 2.7;

    tongue.life_timer = tongue_active_duration;
    tongue.damage_enabled = true;


    // ----------------------------------------------
    // ASIGNAR SPRITE
    // ----------------------------------------------

    if (tongue_direction > 0) {
        tongue.sprite_index = spr_boss3_lengua_der;
    }
    else {
        tongue.sprite_index = spr_boss3_lengua_izq;
    }

    tongue.image_index = 0;
    tongue.image_speed = tongue_animation_speed;

    tongue.image_xscale = 2.7;
    tongue.image_yscale = 2.7;
};
// ==================================================
// INICIAR TRANSICIÓN A FASE 2
// ==================================================

boss3_start_phase2 = function() {

    if (phase != 1 || is_dead) {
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

    // Restar vida.
    hp -= _cantidad;
    hp = max(0, hp);

    // Efecto visual temporal.
    damage_flash_timer = 0.10;
    image_blend = c_red;


    // ----------------------------------------------
    // COMPROBAR MUERTE
    // ----------------------------------------------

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


    // ----------------------------------------------
    // COMPROBAR CAMBIO DE FASE
    // ----------------------------------------------

    if (
        phase == 1
        && hp <= max_hp * phase2_threshold
    ) {

        phase2_pending = true;
    }

    return true;
};