
// ==================================================
// CREATE - OBJ_BOSS_1
// ==================================================


// ==================================================
// VIDA
// ==================================================

boss_edge_margin = 600;
max_hp = 100;
hp = max_hp;

is_dead = false;
last_player_attack = -1;

// IDENTIFICADOR ÚNICO DE CADA ATAQUE
boss_attack_serial = 0;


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

sprite_idle = spr_boss1_idle;

sprite_attacks = [
    spr_boss1_ataquehorizontal,
    spr_boss1_ataquerandom,
    spr_boss1_ataqueb,
    spr_boss1_ataqueb2
];

sprite_hurt = spr_boss1_dano;
sprite_death = spr_boss1_muerte;


// ==================================================
// ANIMACIÓN
// ==================================================

sprite_index = sprite_idle;
image_index = 0;
image_speed = 1;


// ==================================================
// MOVIMIENTO HORIZONTAL
// ==================================================

boss_move_speed = 2;

// 1 = derecha
// -1 = izquierda
boss_direction = 1;


// ==================================================
// TIEMPOS
// ==================================================

initial_idle = true;
initial_idle_timer = 6;

attack_counter = 0;
attack_counter_max = 2;

attack_ready = false;


// ==================================================
// VENTANA DE TIEMPO PARA DAÑO
// ==================================================

attack_elapsed = 0;
hurt_window = 0.4;
pending_hurt = false;


// ==================================================
// ATAQUES
// ==================================================

current_attack = -1;
last_attack = -1;

pending_death = false;


// ==================================================
// RECOMPENSA AL MORIR
// ==================================================

reward_dropped = false;
reward_type = 1; // 1 = Dash


// ==================================================
// HITBOX ATAQUE HORIZONTAL
// ==================================================

horizontal_hitbox_width = 500;
horizontal_hitbox_height = 270;

attack_hitbox_active = false;
attack_hitbox_list = [];


// ==================================================
// HITBOX ATAQUE ALEATORIO
// ==================================================

random_hitbox_size = 80;

random_hitbox_active = false;
random_hitbox_list = [];

random_hitbox_stage = -1;


// ==================================================
// FUNCIÓN PARA RECIBIR DAÑO
// ==================================================

recibir_dano = function(_cantidad)
{
    if (is_dead || hp <= 0) {
        return;
    }
	// El jefe no puede recibir daño durante su presentación.
	if (dialogue_active) {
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
// DIÁLOGO INICIAL DEL JEFE
// ==================================================

var intro_player = instance_find(obj_player, 0);

// Comprobar si el jugador ya vio la presentación.
dialogue_active = true;

if (intro_player != noone) {
    dialogue_active = !intro_player.boss1_intro_seen;
}

dialogue_started = false;

// Textos provisionales.
// Agrega o elimina páginas dentro de este arreglo.
dialogue_pages = [
    "¿Quién se atreve a entrar en este lugar?",
    "Has llegado demasiado lejos para alguien como tú.",
    "¡Veamos si eres capaz de superar mi fuerza!"
];

// Pausa posterior a la presentación.
post_dialogue_pause = 0;

// El diálogo sustituye la espera inicial.
initial_idle = false;
initial_idle_timer = 0;

attack_counter = 0;
attack_ready = false;