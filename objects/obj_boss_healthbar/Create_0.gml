// OBJETO DEL JEFE
boss = noone;

// DIMENSIONES
bar_width = 400;
bar_height = 20;

// POSICIÓN
bar_x = 0;
bar_y = 0;

// COLORES
background_color = make_color_rgb(50, 50, 50);
health_color = make_color_rgb(200, 35, 35);
border_color = c_white;

// PARPADEO AL MORIR
death_blinking = false;
blink_timer = 0;
blink_duration = 12;
blink_count = 0;
max_blinks = 6;

// CONTROL DE DESAPARICIÓN
bar_finished = false;

// DESVANECIMIENTO
fading_out = false;
fade_alpha = 1;
fade_speed = 0.04;

blink_alpha = 0.25;