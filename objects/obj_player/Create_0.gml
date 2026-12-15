

// ==================================================
// VARIABLES DE MOVIMIENTO
// ==================================================

ability_message_open = false;

move = 0;
on_ground = false;

move_speed = 5;
vertical_speed = 0;
jump_speed = -11;
gravity_force = 0.45;
max_fall_speed = 10;

// 1 = derecha, -1 = izquierda
facing = 1;
state = PlayerState.IDLE;


// ==================================================
// VIDA, DAÑO Y MUERTE
// ==================================================

max_hp = 5;
hp = max_hp;

invincibility_timer = 0;
invincibility_duration = 60;

taking_damage = false;
dead = false;

damage_freeze_timer = 0;
damage_freeze_duration = 4;


// ==================================================
// BLOQUEO DE CONTROLES Y HABILIDADES
// ==================================================

has_dash = false;
has_fireball = false;
has_grenade = false;

shield_locked = false;
player_locked = false;


// ==================================================
// ATAQUE CUERPO A CUERPO
// ==================================================

attacking = false;

// -1 = izquierda, 0 = arriba, 1 = derecha
attack_direction = 0;

attack_damage = 40;
attack_sequence = 0;

attack_hitbox_active = false;

attack_hitbox_left = 0;
attack_hitbox_top = 0;
attack_hitbox_right = 0;
attack_hitbox_bottom = 0;

// Cambiar a true solamente para depuración
show_attack_hitbox = false;


// ==================================================
// BOLA DE FUEGO
// ==================================================

casting_fireball = false;
fireball_spawned = false;

fireball_cooldown = 0;
fireball_cooldown_max = 30;


// ==================================================
// GRANADA DE MAÍZ
// ==================================================

throwing_grenade = false;
grenade_spawned = false;

grenade_cooldown = 0;
grenade_cooldown_max = 60;


// ==================================================
// ESCUDO DE HOJAS
// ==================================================

shield_max = 100;
shield_durability = shield_max;

shield_active = false;
shield_broken = false;
shield_was_broken = false;
shield_regen_timer = 0;
shield_regen_delay = 120;

shield_break_timer = 0;
shield_break_duration = 180;

shield_hit_timer = 0;

// 0 normal, 1 activando, 2 sostenido,
// 3 roto, 4 desactivando
shield_anim_state = 0;


// ==================================================
// DASH
// ==================================================

dash_active = false;
dash_direction = 1;

dash_speed = 10;
dash_timer = 0;
dash_duration = 20;

dash_cooldown = 0;
dash_cooldown_max = 30;

air_dash_available = true;

dash_trail_timer = 0;
dash_trail_interval = 2;


// ==================================================
// MONEDAS
// ==================================================

coins = 0;


// ==================================================
// DEPURACIÓN
// ==================================================

debug_counter = 0;


// ==================================================
// PERSISTENCIA
// ==================================================

// Presentaciones de jefes ya vistas.
boss1_intro_seen = false;
boss2_intro_seen = false;
boss3_intro_seen = false;

persistent = true;



// ==================================================
// FUNCIÓN: COMPROBAR COLISIONES
// ==================================================

function player_meets_wall(_x, _y) {

    // Colisiones originales.
    if (place_meeting(_x, _y, obj_solid)) {
        return true;
    }

    // Tilemap de colisiones.
    if (layer_exists("Hitbox")) {

        var _tilemap = layer_tilemap_get_id("Hitbox");

        if (_tilemap != -1) {

            if (place_meeting(_x, _y, _tilemap)) {
                return true;
            }
        }
    }

    // Límites especiales de la arena del primer jefe.
    if (room == rm_jefe_1) {

        var _left = _x + (bbox_left - x);
        var _right = _x + (bbox_right - x);

        // Pared izquierda.
        if (_left < 0) {
            return true;
        }

        // Comprobar si el jefe sigue vivo.
        var _boss = instance_find(obj_boss_1, 0);

        var _boss_alive = (
            _boss == noone
            || (!_boss.is_dead && _boss.hp > 0)
        );

        // Pared derecha mientras el jefe viva.
        if (_boss_alive && _right >= room_width - 10) {
            return true;
        }
    }

    return false;
}


// ==================================================
// FUNCIÓN: COMPROBAR SUELO
// ==================================================

function player_check_ground() {

    if (player_meets_wall(x, y)) {

        var _max_up = 256;
        var _found_space = false;

        for (var _offset = 1; _offset <= _max_up; _offset++) {

            if (!player_meets_wall(x, y - _offset)) {

                y -= _offset;

                vertical_speed = 0;

                dash_active = false;
                dash_timer = 0;

                _found_space = true;
                break;
            }
        }

        if (!_found_space) {

            show_debug_message(
                "Jugador atrapado: no hay espacio libre "
                + "en los 256 pixeles superiores."
            );
        }
    }

    on_ground = player_meets_wall(x, y + 1);

    if (on_ground) {
        air_dash_available = true;
    }
}


// ==================================================
// FUNCIÓN: MOVIMIENTO, SALTO, DASH Y COLISIONES
// ==================================================

function player_update_movement() {

    // Bloqueos que detienen todo.
    if (
        ability_message_open
        || dead
        || shield_locked
    ) {

        move = 0;
        vertical_speed = 0;

        return;
    }

    // Durante el daño no hay movimiento horizontal.
    if (taking_damage) {
        move = 0;
    }

    if (
        attacking
        || casting_fireball
        || throwing_grenade
        || shield_active
    ) {
        move = 0;
    }

    if (keyboard_check(vk_down) && on_ground) {
        move = 0;
    }

    // Velocidad horizontal.
    var horizontal_speed = 0;

    if (!taking_damage) {

        if (dash_active) {
            horizontal_speed = dash_direction * dash_speed;
        }
        else {
            horizontal_speed = move * move_speed;
        }
    }

    // Colisión horizontal.
    if (
        horizontal_speed != 0
        && player_meets_wall(x + horizontal_speed, y)
    ) {

        while (
            !player_meets_wall(
                x + sign(horizontal_speed),
                y
            )
        ) {
            x += sign(horizontal_speed);
        }

        horizontal_speed = 0;

        if (dash_active) {
            dash_active = false;
            dash_timer = 0;
        }
    }

    x += horizontal_speed;

    // Actualizar dash y estela.
    if (dash_active && !taking_damage) {

        dash_timer -= 1;
        vertical_speed = 0;
        dash_trail_timer -= 1;

        if (dash_trail_timer <= 0) {

            var trail = instance_create_depth(
                x,
                y,
                depth + 1,
                obj_dash_trail
            );

            trail.trail_sprite = sprite_index;
            trail.trail_image = image_index;
            trail.trail_xscale = image_xscale;
            trail.trail_yscale = image_yscale;
            trail.trail_angle = image_angle;

            dash_trail_timer = dash_trail_interval;
        }

        if (dash_timer <= 0) {
            dash_active = false;
        }
    }

    // Salto.
    if (
        !taking_damage
        && !attacking
        && !casting_fireball
        && !throwing_grenade
        && !shield_active
        && !dash_active
        && on_ground
        && keyboard_check_pressed(vk_space)
    ) {

        vertical_speed = jump_speed;
    }

    // Gravedad.
    if (!dash_active) {

        if (!on_ground) {

            vertical_speed += gravity_force;

            vertical_speed = min(
                vertical_speed,
                max_fall_speed
            );
        }
        else if (vertical_speed > 0) {

            vertical_speed = 0;
        }
    }
    else {
        vertical_speed = 0;
    }

    // Colisión vertical.
    if (
        vertical_speed != 0
        && player_meets_wall(x, y + vertical_speed)
    ) {

        while (
            !player_meets_wall(
                x,
                y + sign(vertical_speed)
            )
        ) {
            y += sign(vertical_speed);
        }

        vertical_speed = 0;
    }

    y += vertical_speed;

    // Actualizar suelo.
    on_ground = player_meets_wall(x, y + 1);
}
