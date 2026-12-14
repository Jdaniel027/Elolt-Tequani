
// ==================================================
// CREATE - OBJ_BOSS_2
// ==================================================


// ==================================================
// VIDA
// ==================================================

max_hp = 100;
hp = max_hp;

is_dead = false;


// ==================================================
// ESTADOS
// ==================================================

BOSS_IDLE = 0;
BOSS_ATTACK = 1;
BOSS_HURT = 2;
BOSS_DEATH = 3;

boss_state = BOSS_IDLE;


// ==================================================
// SPRITES
// ==================================================

sprite_idle_phase1 = spr_boss2_idle2;
sprite_idle_phase2 = spr_boss2_idle3;

sprite_attacks = [
    spr_boss2_modo_de_ataque1,
    spr_boss2_modo_de_ataque2
];

sprite_hurt = spr_boss2_dano;
sprite_death = spr_boss2_muerte;

sprite_index = sprite_idle_phase1;
image_index = 0;
image_speed = 1;


// ==================================================
// FASE 2
// ==================================================

phase2_threshold = max_hp * 0.5;

phase2_active = false;
phase_change_pending = false;


// ==================================================
// MOVIMIENTO HORIZONTAL
// ==================================================

boss_move_speed = 0.6;
boss_direction = 1;

boss_edge_margin = 600;

boss_movement_enabled = true;


// ==================================================
// CONTROL DE ATAQUES
// ==================================================

attack_counter = 0;
attack_counter_max = 4;

attack_ready = false;

current_attack = -1;
last_attack = -1;

boss_attack_serial = 0;

attack_in_progress = false;
last_player_attack = -1;

attack_preparation_duration = 0.9;
attack_preparation_timer = 0;

attack_execution_delay = 0;


// ==================================================
// CONTROL DE DAÑO
// ==================================================

pending_hurt = false;
pending_death = false;

hurt_window = 0.4;
attack_elapsed = 0;


// ==================================================
// RECOMPENSA
// ==================================================

reward_type = 2;
reward_dropped = false;


// ==================================================
// ESCENARIO
// ==================================================

scenario_sprite = spr_boss2_escenario;

scenario_offset_x = 0;
scenario_offset_y = 210;
scenario_scale_x = 2.5;
scenario_scale_y = 2.5;

depth = 600;


// ==================================================
// BEBÉ
// ==================================================

baby_id = noone;

baby_spawn_offset_x = -80;
baby_spawn_offset_y = 80;

baby_id = instance_create_depth(
    x + baby_spawn_offset_x,
    y + baby_spawn_offset_y,
    depth - 1,
    obj_boss_2_bebe
);

if (baby_id != noone) {
    baby_id.boss_id = id;
}


// ==================================================
// CONTROL DE ANIMACIÓN DE MUERTE
// ==================================================

death_animation_started = false;


// ==================================================
// POSICIÓN FINAL DEL BEBÉ
// ==================================================

baby_death_offset_y = 100;
baby_death_return_speed = 4;


// ==================================================
// DIÁLOGO INICIAL
// ==================================================

dialogue_active = false;
dialogue_started = false;

post_dialogue_pause = 0.5;

dialogue_pages = [
    "Detente! Has llegado demasiado lejos!",
    "Puedes luchar cuanto quieras... pero jamas lograras acabar con mi pequeno.",
    "Su existencia trasciende la muerte misma...",
    "No tendras ni la oportunidad de acercarte a mi!"
];

var intro_player = instance_find(obj_player, 0);

if (intro_player != noone) {

    if (!variable_instance_exists(
        intro_player,
        "boss2_intro_seen"
    )) {
        intro_player.boss2_intro_seen = false;
    }

    if (!intro_player.boss2_intro_seen) {
        dialogue_active = true;
    }
}
else {
    dialogue_active = true;
}


// ==================================================
// RECIBIR DAÑO
// ==================================================

recibir_dano = function(_cantidad) {

    if (is_dead || hp <= 0 || dialogue_active) {
        return;
    }

    hp -= _cantidad;
    hp = max(0, hp);


    // ----------------------------------------------
    // MUERTE
    // ----------------------------------------------

    if (hp <= 0) {

        pending_death = true;

        if (boss_state != BOSS_ATTACK) {

            boss_state = BOSS_DEATH;

            sprite_index = sprite_death;

            image_index = 0;
            image_speed = 1;

            attack_in_progress = false;
            last_player_attack = -1;
            attack_preparation_timer = 0;
            attack_ready = false;
        }

        return;
    }


    // ----------------------------------------------
    // DAÑO DURANTE ATAQUE
    // ----------------------------------------------

    if (boss_state == BOSS_ATTACK) {

        attack_elapsed = 0;

        pending_hurt = true;

        return;
    }


    // ----------------------------------------------
    // EVITAR INTERRUMPIR ANIMACIÓN DE DAÑO
    // ----------------------------------------------

    if (boss_state == BOSS_HURT) {
        return;
    }


    // ----------------------------------------------
    // ANIMACIÓN DE DAÑO NORMAL
    // ----------------------------------------------

    if (boss_state == BOSS_IDLE) {

        boss_state = BOSS_HURT;

        sprite_index = sprite_hurt;

        image_index = 0;
        image_speed = 1;
    }
};
