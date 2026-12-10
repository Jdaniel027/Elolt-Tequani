
/// CREATE - OBJ_BOSS_2

// ==================================================
// VIDA Y ESTADO
// ==================================================

max_hp = 100;
hp = max_hp;
is_dead = false;

BOSS_IDLE = 0;
BOSS_ATTACK = 1;
BOSS_HURT = 2;
BOSS_DEATH = 3;

boss_state = BOSS_IDLE;

// ==================================================
// CONTROL DE DAÑO DEL JUGADOR
// ==================================================

last_player_attack = -1;

recibir_dano = function(_cantidad)
{
    if (is_dead || hp <= 0) {
        return;
    }

    hp -= _cantidad;
    hp = max(0, hp);

    // LA MUERTE TIENE PRIORIDAD
    if (hp <= 0) {

        pending_death = true;

        if (boss_state != BOSS_ATTACK) {

            boss_state = BOSS_DEATH;

            sprite_index = sprite_death;
            image_index = 0;
            image_speed = 1;
        }

        return;
    }

    // RECIBIR DAÑO DURANTE ATTACK
    if (boss_state == BOSS_ATTACK) {

        attack_elapsed = 0;
        pending_hurt = true;

        return;
    }

    // NO REINICIAR HURT
    if (boss_state == BOSS_HURT) {
        return;
    }

    // RECIBIR DAÑO DURANTE IDLE
    if (boss_state == BOSS_IDLE) {

        boss_state = BOSS_HURT;

        sprite_index = sprite_hurt;
        image_index = 0;
        image_speed = 1;
    }
};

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
// FASES DEL JEFE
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
attack_counter_max = 7;
attack_ready = false;

current_attack = -1;
last_attack = -1;

boss_attack_serial = 0;


// ==================================================
// PREPARACIÓN Y SINCRONIZACIÓN
// ==================================================

attack_in_progress = false;
attack_preparation_duration = 0.9;
attack_preparation_timer = 0;

// Tiempo adicional entre la preparación
// y el inicio del movimiento ofensivo.
attack_execution_delay = 0;


// ==================================================
// DAÑO Y ANIMACIÓN DE HERIDA
// ==================================================
last_player_attack = -1;
pending_hurt = false;
pending_death = false;

hurt_window = 0.4;
attack_elapsed = 0;


// ==================================================
// MUERTE Y RECOMPENSA
// ==================================================

reward_type = 2; // 1 Dash, 2 Fireball, 3 Grenade
reward_dropped = false;


// ==================================================
// ESCENARIO Y PROFUNDIDAD
// ==================================================

scenario_sprite = spr_boss2_escenario;

scenario_offset_x = 0;
scenario_offset_y = 200;

scenario_scale_x = 2.7;
scenario_scale_y = 2.7;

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
// DEPURACIÓN
// ==================================================

show_debug_message("BOSS 2: Create inicializado.");

