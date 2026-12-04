
// ==================================================
// CREATE - OBJ_BOSS_REWARD
// ==================================================

// Tipo de recompensa:
// 1 = Dash
// 2 = Bola de fuego
// 3 = Granada
reward_type = 1;


// ==================================================
// LANZAMIENTO ALEATORIO
// ==================================================

launch_direction = choose(-1, 1);

horizontal_speed = random_range(2, 4) * launch_direction;
vertical_speed = -random_range(4, 6);

// Gravedad
gravity_force = 0.25;


// ==================================================
// REBOTE
// ==================================================

bounce_count = 0;
max_bounces = 1;

landed = false;


// ==================================================
// ANIMACIÓN
// ==================================================

float_timer = 0;
float_start_timer = 0;

rotation_angle = 0;


// ==================================================
// BRILLO
// ==================================================

glow_alpha = 1;


// ==================================================
// APARIENCIA DEL ORBE
// ==================================================

orb_hue = 0;

// ESCALA VISUAL
orb_scale = 3;

// RADIO DE COLISIÓN SEGÚN LA ESCALA
orb_collision_radius = 17 * orb_scale;

// RADIO PARA RECOGERLO
pickup_radius = 55;
