/// DRAW - OBJ_BOSS_2

// ==================================================
// DIBUJAR ESCENARIO
// ==================================================

if (sprite_exists(scenario_sprite)) {

    draw_sprite_ext(
        scenario_sprite,
        0,
        x + scenario_offset_x,
        y + scenario_offset_y,
        scenario_scale_x,
        scenario_scale_y,
        0,
        c_white,
        1
    );
}


// ==================================================
// DIBUJAR DIOS
// ==================================================

draw_self();