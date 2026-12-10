
/// DRAW - OBJ_BOSS_2

// Dibujar escenario detrás del dios,
// con escala independiente de la escala del jefe.
if (scenario_sprite != -1) {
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

// Dibujar al dios mientras siga visible.
if (!is_dead || boss_state != BOSS_DEATH) {
    draw_self();
}
