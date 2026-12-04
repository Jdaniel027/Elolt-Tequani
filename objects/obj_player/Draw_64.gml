
// ==================================================
// VIDA
// ==================================================

draw_set_alpha(1);
draw_set_color(c_white);

draw_text(
    16,
    16,
    "VIDA: "
    + string(hp)
    + " / "
    + string(max_hp)
);


// ==================================================
// ESCUDO
// ==================================================

draw_text(
    16,
    36,
    "ESCUDO: "
    + string(floor(shield_durability))
    + " / "
    + string(shield_max)
);

// Fondo de la barra.
draw_set_color(c_dkgray);

draw_rectangle(
    16,
    56,
    116,
    64,
    false
);

// Relleno entre 0 y 100 píxeles.
var shield_width = clamp(
    100 * (shield_durability / shield_max),
    0,
    100
);

if (shield_broken) {
    draw_set_color(c_red);
}
else {
    draw_set_color(c_aqua);
}

draw_rectangle(
    16,
    56,
    16 + shield_width,
    64,
    false
);


// ==================================================
// MONEDAS
// ==================================================

draw_set_alpha(1);
draw_set_color(c_yellow);

draw_text(
    20,
    65,
    "Monedas: " + string(coins)
);


// ==================================================
// MENSAJE DE HABILIDAD DESBLOQUEADA
// ==================================================

if (ability_message_open) {

    var message = instance_find(
        obj_ability_message,
        0
    );

    if (message != noone) {

        // Dimensiones de la GUI.
        var gui_w = display_get_gui_width();
        var gui_h = display_get_gui_height();

        var center_x = gui_w * 0.5;
        var center_y = gui_h * 0.5;

        // Dimensiones del panel.
        var panel_w = min(560, gui_w - 40);
        var panel_h = 270;

        var panel_left = center_x - panel_w * 0.5;
        var panel_top = center_y - panel_h * 0.5;

        var panel_right = center_x + panel_w * 0.5;
        var panel_bottom = center_y + panel_h * 0.5;


        // ==========================================
        // FONDO OSCURO
        // ==========================================

        draw_set_alpha(0.80);
        draw_set_color(c_black);

        draw_rectangle(
            0,
            0,
            gui_w,
            gui_h,
            false
        );


        // ==========================================
        // SOMBRA
        // ==========================================

        draw_set_alpha(0.5);
        draw_set_color(c_black);

        draw_rectangle(
            panel_left + 8,
            panel_top + 8,
            panel_right + 8,
            panel_bottom + 8,
            false
        );


        // ==========================================
        // PANEL PRINCIPAL
        // ==========================================

        draw_set_alpha(1);
        draw_set_color(
            make_color_rgb(25, 30, 42)
        );

        draw_rectangle(
            panel_left,
            panel_top,
            panel_right,
            panel_bottom,
            false
        );


        // ==========================================
        // BORDE
        // ==========================================

        draw_set_color(
            make_color_rgb(255, 190, 40)
        );

        draw_rectangle(
            panel_left,
            panel_top,
            panel_right,
            panel_bottom,
            true
        );


        // ==========================================
        // TITULO
        // ==========================================

        draw_set_color(
            make_color_rgb(255, 210, 60)
        );

        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        draw_text(
            center_x,
            panel_top + 45,
            message.message_title
        );


        // ==========================================
        // SEPARADOR
        // ==========================================

        draw_set_color(c_white);

        draw_line(
            panel_left + 35,
            panel_top + 78,
            panel_right - 35,
            panel_top + 78
        );


        // ==========================================
        // DESCRIPCION
        // ==========================================

        draw_set_color(c_white);

        draw_text_ext(
            center_x,
            panel_top + 125,
            message.message_text,
            26,
            panel_w - 70
        );


        // ==========================================
        // TECLA DE HABILIDAD
        // ==========================================

        draw_set_color(
            make_color_rgb(255, 190, 40)
        );

        draw_text(
            center_x,
            panel_bottom - 65,
            "TECLA: " + message.message_key
        );


        // ==========================================
        // INDICACION PARA CONTINUAR
        // ==========================================

        draw_set_color(c_white);

        draw_text(
            center_x,
            panel_bottom - 30,
            "PRESIONA ENTER PARA CONTINUAR"
        );
    }
}


// ==================================================
// RESTAURAR CONFIGURACION DE DIBUJO
// ==================================================

draw_set_alpha(1);
draw_set_color(c_white);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
