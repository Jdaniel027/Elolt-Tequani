
 // ==================================================
 // DRAW - OBJ_BOSS_ATTACK_HITBOX
 // ==================================================

if (show_debug) {

    draw_set_alpha(0.4);
    draw_set_color(c_red);

    draw_rectangle(
        x - hitbox_width / 2,
        y - hitbox_height / 2,
        x + hitbox_width / 2,
        y + hitbox_height / 2,
        false
    );

    draw_set_alpha(1);
    draw_set_color(c_white);
}
