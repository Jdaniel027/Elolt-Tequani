// Buscar al jefe
if (!instance_exists(boss)) {
    if (!death_blinking && !bar_finished) {
        boss = instance_find(obj_boss_1, 0);
    }
}

// Detectar muerte
if (
    instance_exists(boss)
    && boss.hp <= 0
    && !death_blinking
    && !bar_finished
) {
    death_blinking = true;
    blink_timer = 0;
    blink_count = 0;
}

// Parpadeo
if (death_blinking) {

    blink_timer++;

    if (blink_timer >= blink_duration) {
        blink_timer = 0;
        blink_count++;

        if (blink_count >= max_blinks) {
            death_blinking = false;
            fading_out = true;
        }
    }
}

// Desvanecimiento suave
if (fading_out) {

    fade_alpha -= fade_speed;

    if (fade_alpha <= 0) {
        fade_alpha = 0;
        fading_out = false;
        bar_finished = true;
    }
}