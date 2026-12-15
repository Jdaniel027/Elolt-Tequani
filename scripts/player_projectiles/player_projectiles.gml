
function player_spawn_projectiles() {

    // Bola de fuego en el frame 4
    if (
        casting_fireball
        && !fireball_spawned
        && image_index >= 3
    ) {
        var fireball = instance_create_depth(
            x + facing * 40,
            y - 22,
            depth - 1,
            obj_player_fireball
        );

        fireball.move_direction = facing;
        fireball_spawned = true;
		// Sonido de lanzamiento
		audio_play_sound(snd_proyectil, 1, false);
    }

    // Granada en el frame 4
    if (
        throwing_grenade
        && !grenade_spawned
        && image_index >= 3
    ) {
        var grenade = instance_create_depth(
            x + facing * 42,
            y - 50,
            depth - 1,
            obj_corn_grenade
        );

        grenade.horizontal_speed = facing * 4;
        grenade.vertical_speed = -5;
        grenade_spawned = true;
    }
}


// ==================================================
// COLISIONES DE PROYECTILES CON EL MAPA
// ==================================================

function projectile_meets_wall(_x, _y, _radius) {

    // Objetos sólidos
    if (collision_circle(
        _x,
        _y,
        _radius,
        obj_solid,
        false,
        true
    ) != noone) {
        return true;
    }

    // Tilemap de colisiones
    if (layer_exists("Hitbox")) {

        var _tilemap = layer_tilemap_get_id("Hitbox");

        if (_tilemap != -1) {

            if (collision_circle(
                _x,
                _y,
                _radius,
                _tilemap,
                false,
                true
            ) != noone) {
                return true;
            }
        }
    }

    return false;
}
