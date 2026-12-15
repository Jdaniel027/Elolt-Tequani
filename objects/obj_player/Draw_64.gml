
/// DRAW GUI EVENT - obj_player


// ==================================================
// CONFIGURACION GENERAL
// ==================================================

var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();
// ==================================================
// CONTROL DE INTERFAZ DURANTE CINEMÁTICA
// ==================================================

var cinematic_active = instance_exists(obj_final_cinematic);

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

if (!cinematic_active) {
	// ==================================================
	// VIDA - CORAZONES PERSONALIZADOS
	// ==================================================

	var heart_x = 25;
	var heart_y = 18;
	var heart_size = 22;
	var heart_spacing = 34;

	for (var i = 0; i < max_hp; i++) {

	    var hx = heart_x + (i * heart_spacing);
	    var hy = heart_y;

	    if (i < hp) {
	        draw_set_color(make_color_rgb(235, 45, 65));
	    }
	    else {
	        draw_set_color(make_color_rgb(65, 65, 75));
	    }

	    // Punta inferior del corazon.
	    draw_triangle(
	        hx,
	        hy + 9,
	        hx + heart_size,
	        hy + 9,
	        hx + heart_size * 0.5,
	        hy + heart_size,
	        false
	    );

	    // Dos partes redondeadas superiores.
	    draw_circle(
	        hx + 6,
	        hy + 8,
	        7,
	        false
	    );

	    draw_circle(
	        hx + 16,
	        hy + 8,
	        7,
	        false
	    );
	}


	// ==================================================
	// ESCUDO - SILUETA CURVA
	// ==================================================

	var shield_x = 27;
	var shield_y = 58;

	var shield_w = 42;
	var shield_h = 48;

	var shield_cx = shield_x + shield_w * 0.5;

	var shield_ratio = 0;

	if (shield_max > 0) {
	    shield_ratio = clamp(
	        shield_durability / shield_max,
	        0,
	        1
	    );
	}


	// ==================================================
	// CONSTRUIR CONTORNO DEL ESCUDO
	// ==================================================

	// El contorno se construye con curvas Bezier.
	// La forma tiene una parte superior redondeada
	// y termina en una punta inferior.

	var shield_outline_x = [];
	var shield_outline_y = [];

	var shield_steps = 12;


	// --------------------------------------------------
	// CURVA SUPERIOR IZQUIERDA
	// --------------------------------------------------

	for (var i = 0; i <= shield_steps; i++) {

	    var t = i / shield_steps;
	    var u = 1 - t;

	    var bx =
	        u * u * u * shield_cx
	        + 3 * u * u * t * (shield_x + 1)
	        + 3 * u * t * t * (shield_x + 2)
	        + t * t * t * (shield_x + 4);

	    var by =
	        u * u * u * (shield_y + 3)
	        + 3 * u * u * t * (shield_y - 1)
	        + 3 * u * t * t * (shield_y + 5)
	        + t * t * t * (shield_y + 12);

	    array_push(shield_outline_x, bx);
	    array_push(shield_outline_y, by);
	}


	// --------------------------------------------------
	// CURVA INFERIOR IZQUIERDA
	// --------------------------------------------------

	for (var i = 1; i <= shield_steps; i++) {

	    var t = i / shield_steps;
	    var u = 1 - t;

	    var bx =
	        u * u * u * (shield_x + 4)
	        + 3 * u * u * t * (shield_x + 2)
	        + 3 * u * t * t * (shield_cx - 8)
	        + t * t * t * shield_cx;

	    var by =
	        u * u * u * (shield_y + 12)
	        + 3 * u * u * t * (shield_y + 25)
	        + 3 * u * t * t * (shield_y + 36)
	        + t * t * t * (shield_y + shield_h);

	    array_push(shield_outline_x, bx);
	    array_push(shield_outline_y, by);
	}


	// --------------------------------------------------
	// CURVA INFERIOR DERECHA
	// --------------------------------------------------

	for (var i = shield_steps - 1; i >= 0; i--) {

	    var t = i / shield_steps;
	    var u = 1 - t;

	    var bx =
	        u * u * u * (shield_x + shield_w - 4)
	        + 3 * u * u * t * (shield_x + shield_w - 2)
	        + 3 * u * t * t * (shield_cx + 8)
	        + t * t * t * shield_cx;

	    var by =
	        u * u * u * (shield_y + 12)
	        + 3 * u * u * t * (shield_y + 25)
	        + 3 * u * t * t * (shield_y + 36)
	        + t * t * t * (shield_y + shield_h);

	    array_push(shield_outline_x, bx);
	    array_push(shield_outline_y, by);
	}


	// --------------------------------------------------
	// CURVA SUPERIOR DERECHA
	// --------------------------------------------------

	for (var i = shield_steps - 1; i >= 0; i--) {

	    var t = i / shield_steps;
	    var u = 1 - t;

	    var bx =
	        u * u * u * (shield_x + shield_w - 4)
	        + 3 * u * u * t * (shield_x + shield_w - 2)
	        + 3 * u * t * t * (shield_x + shield_w - 1)
	        + t * t * t * shield_cx;

	    var by =
	        u * u * u * (shield_y + 12)
	        + 3 * u * u * t * (shield_y + 5)
	        + 3 * u * t * t * (shield_y - 1)
	        + t * t * t * (shield_y + 3);

	    array_push(shield_outline_x, bx);
	    array_push(shield_outline_y, by);
	}


	// ==================================================
	// DIBUJAR SILUETA OSCURA
	// ==================================================

	draw_set_color(make_color_rgb(35, 48, 65));

	draw_primitive_begin(pr_trianglefan);

	draw_vertex(
	    shield_cx,
	    shield_y + shield_h * 0.48
	);

	for (var i = 0; i < array_length(shield_outline_x); i++) {

	    draw_vertex(
	        shield_outline_x[i],
	        shield_outline_y[i]
	    );
	}

	draw_primitive_end();


	// ==================================================
	// RELLENO AZUL DEL ESCUDO
	// ==================================================

	if (shield_ratio > 0) {

	    draw_set_color(
	        make_color_rgb(20, 145, 255)
	    );

	    // Escudo completamente cargado.
	    if (shield_ratio >= 0.999) {

	        draw_primitive_begin(pr_trianglefan);

	        draw_vertex(
	            shield_cx,
	            shield_y + shield_h * 0.48
	        );

	        for (var i = 0; i < array_length(shield_outline_x); i++) {

	            draw_vertex(
	                shield_outline_x[i],
	                shield_outline_y[i]
	            );
	        }

	        draw_primitive_end();
	    }

	    // Escudo parcialmente cargado.
	    else {

	        // Altura donde comienza el relleno.
	        var fill_top =
	            shield_y + shield_h * (1 - shield_ratio);

	        fill_top = clamp(
	            fill_top,
	            shield_y + 12,
	            shield_y + shield_h
	        );


	        // Buscar el punto de interseccion en la curva izquierda.
	        var low = 0;
	        var high = 1;

	        for (var i = 0; i < 18; i++) {

	            var t = (low + high) * 0.5;
	            var u = 1 - t;

	            var by =
	                u * u * u * (shield_y + 12)
	                + 3 * u * u * t * (shield_y + 25)
	                + 3 * u * t * t * (shield_y + 36)
	                + t * t * t * (shield_y + shield_h);

	            if (by < fill_top) {
	                low = t;
	            }
	            else {
	                high = t;
	            }
	        }

	        var start_t = (low + high) * 0.5;


	        // Dibujar el relleno inferior.
	        draw_primitive_begin(pr_trianglefan);

	        draw_vertex(
	            shield_cx,
	            (fill_top + shield_y + shield_h) * 0.5
	        );


	        // Borde izquierdo hacia la punta.
	        for (var i = 0; i <= shield_steps; i++) {

	            var t = start_t + (1 - start_t) * (i / shield_steps);
	            var u = 1 - t;

	            var bx =
	                u * u * u * (shield_x + 4)
	                + 3 * u * u * t * (shield_x + 2)
	                + 3 * u * t * t * (shield_cx - 8)
	                + t * t * t * shield_cx;

	            var by =
	                u * u * u * (shield_y + 12)
	                + 3 * u * u * t * (shield_y + 25)
	                + 3 * u * t * t * (shield_y + 36)
	                + t * t * t * (shield_y + shield_h);

	            draw_vertex(bx, by);
	        }


	        // Borde derecho desde la punta hacia arriba.
	        for (var i = shield_steps; i >= 0; i--) {

	            var t = start_t + (1 - start_t) * (i / shield_steps);
	            var u = 1 - t;

	            var bx =
	                u * u * u * (shield_x + shield_w - 4)
	                + 3 * u * u * t * (shield_x + shield_w - 2)
	                + 3 * u * t * t * (shield_cx + 8)
	                + t * t * t * shield_cx;

	            var by =
	                u * u * u * (shield_y + 12)
	                + 3 * u * u * t * (shield_y + 25)
	                + 3 * u * t * t * (shield_y + 36)
	                + t * t * t * (shield_y + shield_h);

	            draw_vertex(bx, by);
	        }

	        draw_primitive_end();
	    }
	}


	// ==================================================
	// BORDE CLARO DEL ESCUDO
	// ==================================================

	draw_set_color(
	    make_color_rgb(165, 215, 255)
	);

	for (var i = 0; i < array_length(shield_outline_x); i++) {

	    var next = (i + 1) mod array_length(shield_outline_x);

	    draw_line(
	        shield_outline_x[i],
	        shield_outline_y[i],
	        shield_outline_x[next],
	        shield_outline_y[next]
	    );
	}


	// ==================================================
	// INDICADOR DE ESCUDO ROTO
	// ==================================================

	if (shield_broken) {

	    draw_set_color(c_red);

	    draw_text(
	        shield_x + shield_w + 12,
	        shield_y + 15,
	        "ROTO"
	    );
	}
} // FIN DE OCULTAR HUD DURANTE CINEMÁTICA

 // ==================================================
 // MENSAJES Y DIÁLOGOS
 // ==================================================

if (ability_message_open) {

    var message = instance_find(obj_ability_message, 0);

    if (message != noone) {

        var center_x = gui_w * 0.5;
        var center_y = gui_h * 0.5;

        // ==================================================
        // MODO 0: MENSAJE DE HABILIDAD
        // ==================================================

        if (message.message_mode == 0) {

            var panel_w = min(560, gui_w - 40);
            var panel_h = 270;

            var panel_left = center_x - panel_w * 0.5;
            var panel_top = center_y - panel_h * 0.5;

            var panel_right = center_x + panel_w * 0.5;
            var panel_bottom = center_y + panel_h * 0.5;

            // FONDO OSCURO
            draw_set_alpha(0.80);
            draw_set_color(c_black);
            draw_rectangle(0, 0, gui_w, gui_h, false);

            // SOMBRA
            draw_set_alpha(0.5);
            draw_set_color(c_black);
            draw_rectangle(
                panel_left + 8,
                panel_top + 8,
                panel_right + 8,
                panel_bottom + 8,
                false
            );

            // PANEL PRINCIPAL
            draw_set_alpha(1);
            draw_set_color(make_color_rgb(25, 30, 42));
            draw_rectangle(
                panel_left,
                panel_top,
                panel_right,
                panel_bottom,
                false
            );

            // BORDE
            draw_set_color(make_color_rgb(255, 190, 40));
            draw_rectangle(
                panel_left,
                panel_top,
                panel_right,
                panel_bottom,
                true
            );

            // TÍTULO
            draw_set_color(make_color_rgb(255, 210, 60));
            draw_set_halign(fa_center);
            draw_set_valign(fa_middle);
            draw_text(
                center_x,
                panel_top + 45,
                message.message_title
            );

            // SEPARADOR
            draw_set_color(c_white);
            draw_line(
                panel_left + 35,
                panel_top + 78,
                panel_right - 35,
                panel_top + 78
            );

            // DESCRIPCIÓN
            draw_set_color(c_white);
            draw_text_ext(
                center_x,
                panel_top + 125,
                message.message_text,
                26,
                panel_w - 70
            );

            // TECLA DE HABILIDAD
            draw_set_color(make_color_rgb(255, 190, 40));
            draw_text(
                center_x,
                panel_bottom - 65,
                "TECLA: " + message.message_key
            );

            // INDICACIÓN
            draw_set_color(c_white);
            draw_text(
                center_x,
                panel_bottom - 30,
                "PRESIONA ENTER PARA CONTINUAR"
            );
        }


        // ==================================================
        // MODO 1: DIÁLOGO DE JEFE
        // ==================================================

        else if (message.message_mode == 1) {

            var panel_w = min(900, gui_w - 50);
            var panel_h = 180;

            var panel_left = center_x - panel_w * 0.5;
            var panel_top = gui_h - panel_h - 35;

            var panel_right = center_x + panel_w * 0.5;
            var panel_bottom = panel_top + panel_h;

            // PANEL OSCURO SEMITRANSPARENTE
            draw_set_alpha(0.92);
            draw_set_color(make_color_rgb(20, 23, 32));

            draw_roundrect(
                panel_left,
                panel_top,
                panel_right,
                panel_bottom,
                false
            );

            // BORDE CLARO
            draw_set_alpha(1);
            draw_set_color(make_color_rgb(210, 190, 145));

            draw_roundrect(
                panel_left,
                panel_top,
                panel_right,
                panel_bottom,
                true
            );

            // TEXTO DEL DIÁLOGO
            draw_set_color(c_white);
            draw_set_halign(fa_left);
            draw_set_valign(fa_top);

            var visible_text = string_copy(
                message.message_text,
                1,
                message.dialogue_visible_characters
            );

            draw_text_ext(
                panel_left + 35,
                panel_top + 35,
                visible_text,
                28,
                panel_w - 70
            );

            // INDICACIÓN PARA CONTINUAR
            if (
                message.dialogue_visible_characters
                >= string_length(message.message_text)
            ) {

                draw_set_color(make_color_rgb(220, 205, 165));
                draw_set_halign(fa_right);
                draw_text(
                    panel_right - 30,
                    panel_bottom - 35,
                    "ENTER / ESPACIO  ▼"
                );
            }
        }
    }
}

// ==================================================
// RESTAURAR CONFIGURACION DE DIBUJO
// ==================================================

draw_set_alpha(1);
draw_set_color(c_white);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
