
// ==================================================
// DRAW - OBJ_BOSS_REWARD
// ==================================================

var draw_y = y;


// ==================================================
// FLOTACIÓN
// ==================================================

if (landed && float_start_timer >= 0.5) {

    draw_y += sin(float_timer) * 3;
}


// ==================================================
// TAMAÑO
// ==================================================

var orb_size = 22 * orb_scale;


// ==================================================
// AURA EXTERIOR
// ==================================================

for (var i = 0; i < 12; i++) {

    var hue = (orb_hue + i * 12) mod 256;
    var aura_color = make_color_hsv(hue, 255, 255);

    draw_set_alpha(0.045);
    draw_set_color(aura_color);

    draw_circle(
        x,
        draw_y,
        orb_size - i * 0.5 * orb_scale,
        false
    );
}


// ==================================================
// CUERPO PRINCIPAL
// ==================================================

for (var i = 0; i < 24; i++) {

    var hue = (orb_hue + i * 5) mod 256;
    var orb_color = make_color_hsv(hue, 255, 255);

    draw_set_alpha(0.12);
    draw_set_color(orb_color);

    draw_circle(
        x,
        draw_y,
        (17 - i * 0.35) * orb_scale,
        false
    );
}


// ==================================================
// NÚCLEO BRILLANTE
// ==================================================

draw_set_alpha(1);
draw_set_color(c_white);

draw_circle(
    x,
    draw_y,
    8 * orb_scale,
    false
);


draw_set_alpha(0.65);

draw_set_color(
    make_color_hsv(orb_hue, 100, 255)
);

draw_circle(
    x - 2 * orb_scale,
    draw_y - 3 * orb_scale,
    5 * orb_scale,
    false
);


// ==================================================
// RESTAURAR DIBUJO
// ==================================================

draw_set_alpha(1);
draw_set_color(c_white);
