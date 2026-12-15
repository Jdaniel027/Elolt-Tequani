
/// STEP - obj_final_cinematic

// ==================================================
// ACTUALIZAR TEMPORIZADOR
// ==================================================

cin_timer += 1;


// ==================================================
// APARICIÓN DEL JEFE FINAL
// ==================================================

if (instance_exists(boss)) {

    // Obtener cámara activa
    var cam = view_camera[0];

    var cam_y;
    var cam_height;

    if (cam != -1) {

        cam_y = camera_get_view_y(cam);
        cam_height = camera_get_view_height(cam);

    }
    else {

        cam_y = 0;
        cam_height = room_height;

    }


    // ==================================================
    // CALCULAR CENTRO VISUAL DEL SPRITE
    // ==================================================

    var sprite_bound_top =
        sprite_get_bbox_top(boss.sprite_index);

    var sprite_bound_bottom =
        sprite_get_bbox_bottom(boss.sprite_index);

    var center_offset_y =
        ((sprite_bound_top + sprite_bound_bottom) * 0.5
        - sprite_get_yoffset(boss.sprite_index))
        * boss.boss_scale;


    // ==================================================
    // POSICIONES DE APARICIÓN
    // ==================================================

    var boss_start_y =
        cam_y + cam_height * 0.42 - center_offset_y;

    var boss_final_y =
        cam_y + cam_height * 0.45 - center_offset_y;


    // ==================================================
    // ANTES DE LA APARICIÓN
    // ==================================================

    if (cin_timer < 300) {

        boss.boss_visible = false;
        boss.boss_alpha = 0;

    }


    // ==================================================
    // APARICIÓN PROGRESIVA
    // ==================================================

    if (cin_timer >= 300 && cin_timer < 540) {

        boss.boss_visible = true;

        var progress = (cin_timer - 300) / 240;

        boss.boss_alpha = clamp(progress, 0, 1);

        boss.base_y = lerp(
            boss_start_y,
            boss_final_y,
            progress
        );

    }


    // ==================================================
    // APARICIÓN COMPLETADA
    // ==================================================

    if (cin_timer >= 540) {

        boss.boss_visible = true;
        boss.boss_alpha = 1;

        boss.base_y = boss_final_y;

    }

}


// ==================================================
// INICIAR DIÁLOGO FINAL
// ==================================================

if (cin_timer >= 1320 && !final_dialogue_started) {

    var dialogue_player = instance_find(obj_player, 0);

    var dialogue_message = instance_create_depth(
        0,
        0,
        -100000,
        obj_ability_message
    );

    if (dialogue_message != noone) {

        if (dialogue_player != noone) {

            dialogue_message.player_owner = dialogue_player;

            dialogue_player.ability_message_open = true;
            dialogue_player.player_locked = true;
            dialogue_player.visible = true;

        }

        dialogue_message.configure_boss_dialogue(
            final_dialogue_pages,
            noone
        );

        final_dialogue_instance = dialogue_message;
        final_dialogue_started = true;

    }

}


// ==================================================
// DETECTAR FINAL DEL DIÁLOGO
// ==================================================

if (final_dialogue_started && !final_dialogue_finished) {

    if (!instance_exists(final_dialogue_instance)) {

        final_dialogue_finished = true;

        show_debug_message("Dialogo final terminado.");

    }

}


// ==================================================
// REGRESAR AL MENÚ PRINCIPAL
// ==================================================

if (final_dialogue_finished && !cin_finished) {

    cin_finished = true;

    room_goto(rm_menu);

}
