
/// STEP - obj_final_boss

if (boss_visible) {

    // Reproducir Idle
    image_speed = 0.15;

    // Movimiento respiratorio
    y = base_y + sin(current_time * idle_speed) * idle_amplitude;

}
else {

    image_speed = 0;

}
