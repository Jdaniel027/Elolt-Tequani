
/// CREATE - OBJ_BOSS_2_BEBE

// ==================================================
// REFERENCIA AL JEFE
// ==================================================

boss_id = noone;
last_boss_x = x;

// ==================================================
// ESTADOS
// ==================================================

BABY_WAKE = 0;
BABY_ROAM = 1;
BABY_PREPARE = 2;
BABY_DASH = 3;
BABY_FOLLOW = 4;
BABY_BRAKE = 5;
BABY_RETURN = 6;
BABY_SLEEP = 7;

baby_state = BABY_WAKE;


// ==================================================
// SPRITES
// ==================================================

sprite_base = spr_boss2_base_bebe;
sprite_wake = spr_boss2_modo_de_ataque_despertar_bebe;
sprite_crying = spr_boss2_modo_de_ataque_llorando_bebe;
sprite_sleep = spr_boss2_idle_bebe;

sprite_prepare = spr_boss2_ataque_preparacion_bebe;
sprite_dash = spr_boss2_ataque_dash_bebe;
sprite_follow = spr_boss2_ataque_seguir_bebe;

sprite_index = sprite_wake;
image_index = 0;
image_speed = 1;


// ==================================================
// MOVIMIENTO NORMAL EN RECTÁNGULO
// ==================================================


//SUAVIDAD DEL MOVIMIENTO NORMAL

// MOVIMIENTO NORMAL
patrol_distance = 300;
patrol_travel_time = 4;

patrol_height_range = 60;
patrol_vertical_travel_time = 0.5;

patrol_direction = -1;
patrol_vertical_direction = 1;

// ACELERACIÓN
patrol_acceleration_x = 350;
patrol_acceleration_y = 220;

// VELOCIDADES ACTUALES
patrol_velocity_x = 0;
patrol_velocity_y = 0;

base_y_offset = 80;

// CONTROL DEL RECORRIDO HORIZONTAL
patrol_horizontal_progress = 0;
patrol_horizontal_initialized = false;

// ==================================================
// PREPARACIÓN DE ATAQUES
// ==================================================

preparation_duration = 0.9;
preparation_timer = 0;

requested_attack = -1;


// ==================================================
// DASH
// ==================================================

dash_duration = 0.65;
dash_timer = 0;
dash_speed = 11;

dash_target_x = 0;
dash_target_y = 0;

dash_start_x = 0;
dash_start_y = 0;

dash_sound_played = false;

// ==================================================
// ATAQUE DE PERSECUCIÓN
// ==================================================

follow_duration = 2.5;
follow_timer = 0;

follow_initial_speed = 1.5;
follow_max_speed = 7;
follow_acceleration = 0.08;

follow_sound_played = false;
// Menor valor = giro más lento.
follow_turn_strength = 0.10;


// ==================================================
// FRENADO Y REGRESO
// ==================================================

brake_duration = 0.35;
brake_timer = 0;

return_duration = 0.8;
return_timer = 0;

return_speed = 8;
return_acceleration = 0.25;


// ==================================================
// CONTACTO CON EL JUGADOR
// ==================================================

contact_damage = 1;
knockback_speed = 2;

contact_enabled = true;
contact_cooldown = 0;


// ==================================================
// CONTROL GENERAL
// ==================================================

movement_enabled = true;
attack_enabled = true;

image_xscale = 1;
image_yscale = 1;


// ==================================================
// DEPURACIÓN
// ==================================================

show_debug_message("BOSS 2 BEBE: Create inicializado.");
// PROFUNDIDAD: EL BEBÉ SIEMPRE DELANTE
depth = 1;

// ==================================================
// REGRESO FINAL POR MUERTE DEL DIOS
// ==================================================

death_returning = false;
death_return_complete = false;