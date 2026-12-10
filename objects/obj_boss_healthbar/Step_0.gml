/// STEP - OBJ_BOSS_HEALTHBAR

// ==================================================
// BUSCAR AL JEFE DE LA HABITACIÓN
// ==================================================

if (!instance_exists(boss) && !death_blinking && !bar_finished) {

    boss = noone;

    if (instance_exists(obj_boss_1)) {
        boss = instance_find(obj_boss_1, 0);
    }
    else if (instance_exists(obj_boss_2)) {
        boss = instance_find(obj_boss_2, 0);
    }
    else if (instance_exists(obj_boss_3)) {
        boss = instance_find(obj_boss_3, 0);
    }
    else if (instance_exists(obj_boss_4)) {
        boss = instance_find(obj_boss_4, 0);
    }
}

// ==================================================
// DETECTAR MUERTE
// ==================================================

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

// ==================================================
// PARPADEO
// ==================================================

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

// ==================================================
// DESVANECIMIENTO
// ==================================================

if (fading_out) {

    fade_alpha -= fade_speed;

    if (fade_alpha <= 0) {
        fade_alpha = 0;
        fading_out = false;
        bar_finished = true;
    }
}