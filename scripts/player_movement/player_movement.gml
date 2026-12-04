
function player_update_movement() {

    // ==================================================
    // BLOQUEO TOTAL
    // ==================================================

    // Solamente el mensaje de habilidad y la muerte
    // detienen completamente el movimiento vertical.
    if (ability_message_open || dead) {

        move = 0;
        vertical_speed = 0;

        return;
    }


    // ==================================================
    // BLOQUEOS DE MOVIMIENTO HORIZONTAL
    // ==================================================

    if (
        taking_damage
        || shield_locked
        || shield_active
    ) {
        move = 0;
    }

    if (
        attacking
        || casting_fireball
        || throwing_grenade
    ) {
        move = 0;
    }

    // Agacharse.
    if (keyboard_check(vk_down) && on_ground) {
        move = 0;
    }


    // ==================================================
    // VELOCIDAD HORIZONTAL
    // ==================================================

    var horizontal_speed = 0;

    // No permitir desplazamiento horizontal durante daño,
    // escudo o sus animaciones.
    if (
        !taking_damage
        && !shield_locked
        && !shield_active
    ) {

        if (dash_active) {
            horizontal_speed = dash_direction * dash_speed;
        }
        else {
            horizontal_speed = move * move_speed;
        }
    }


    // ==================================================
    // COLISIONES HORIZONTALES
    // ==================================================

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


    // ==================================================
    // ACTUALIZAR DASH Y ESTELA
    // ==================================================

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


    // ==================================================
    // SALTO
    // ==================================================

    if (
        !taking_damage
        && !shield_locked
        && !shield_active
        && !attacking
        && !casting_fireball
        && !throwing_grenade
        && !dash_active
        && on_ground
        && keyboard_check_pressed(vk_space)
    ) {
        vertical_speed = jump_speed;
    }


    // ==================================================
    // GRAVEDAD
    // ==================================================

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


    // ==================================================
    // COLISIONES VERTICALES
    // ==================================================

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


    // ==================================================
    // ACTUALIZAR SUELO
    // ==================================================

    on_ground = player_meets_wall(x, y + 1);

    if (on_ground) {
        air_dash_available = true;
    }
}
