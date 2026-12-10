/// DRAW GUI - OBJ_BOSS_HEALTHBAR

if (bar_finished || !instance_exists(boss)) {
    exit;
}

// ==================================================
// OPACIDAD DEL PARPADEO
// ==================================================

var current_alpha = 1;

if (death_blinking) {
    if (blink_count mod 2 != 0) {
        current_alpha = blink_alpha;
    }
}

// ==================================================
// POSICIÓN
// ==================================================

var gui_width = display_get_gui_width();

bar_x = (gui_width - bar_width) / 2;
bar_y = 30;

// ==================================================
// PORCENTAJE DE VIDA
// ==================================================

var health_percent = clamp(
    boss.hp / boss.max_hp,
    0,
    1
);

// ==================================================
// APLICAR TRANSPARENCIA
// ==================================================

draw_set_alpha(fade_alpha * current_alpha);

// FONDO
draw_set_color(background_color);

draw_rectangle(
    bar_x,
    bar_y,
    bar_x + bar_width,
    bar_y + bar_height,
    false
);

// VIDA
draw_set_color(health_color);

draw_rectangle(
    bar_x,
    bar_y,
    bar_x + (bar_width * health_percent),
    bar_y + bar_height,
    false
);

// BORDE
draw_set_color(border_color);

draw_rectangle(
    bar_x,
    bar_y,
    bar_x + bar_width,
    bar_y + bar_height,
    true
);

// RESTAURAR CONFIGURACIÓN
draw_set_alpha(1);
draw_set_color(c_white);