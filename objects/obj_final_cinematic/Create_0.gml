
/// CREATE - obj_final_cinematic

// ==================================================
// CONTROL DE LA CINEMÁTICA
// ==================================================

cin_timer = 0;
cin_duration = 2400;

cin_finished = false;


// ==================================================
// CREAR AL JEFE FINAL
// ==================================================

// Escala del jefe
var boss_scale_value = 3.5;

// Obtener cámara activa
var cam = view_camera[0];

var cam_x;
var cam_y;
var cam_width;
var cam_height;

if (cam != -1) {

    cam_x = camera_get_view_x(cam);
    cam_y = camera_get_view_y(cam);

    cam_width = camera_get_view_width(cam);
    cam_height = camera_get_view_height(cam);

}
else {

    cam_x = 0;
    cam_y = 0;

    cam_width = room_width;
    cam_height = room_height;

}


// ==================================================
// CALCULAR CENTRO VISUAL DEL SPRITE
// ==================================================

var sprite_bound_left = sprite_get_bbox_left(spr_boss4_idle);
var sprite_bound_right = sprite_get_bbox_right(spr_boss4_idle);

var sprite_bound_top = sprite_get_bbox_top(spr_boss4_idle);
var sprite_bound_bottom = sprite_get_bbox_bottom(spr_boss4_idle);


// Desplazamiento horizontal del centro visual
var center_offset_x =
    ((sprite_bound_left + sprite_bound_right) * 0.5
    - sprite_get_xoffset(spr_boss4_idle))
    * boss_scale_value;


// Desplazamiento vertical del centro visual
var center_offset_y =
    ((sprite_bound_top + sprite_bound_bottom) * 0.5
    - sprite_get_yoffset(spr_boss4_idle))
    * boss_scale_value;


// ==================================================
// POSICIÓN DEL JEFE
// ==================================================

// Centro horizontal de pantalla
var boss_x =
    cam_x + cam_width * 0.5 - center_offset_x;

// Posición vertical inicial
var boss_y =
    cam_y + cam_height * 0.42 - center_offset_y;


// ==================================================
// CREAR INSTANCIA
// ==================================================

boss = instance_create_layer(
    boss_x,
    boss_y,
    "Instances",
    obj_final_boss
);

if (instance_exists(boss)) {

    boss.boss_visible = false;
    boss.boss_alpha = 0;

    // Escala
    boss.boss_scale = boss_scale_value;

    // Posición
    boss.x = boss_x;
    boss.y = boss_y;
    boss.base_y = boss_y;

    show_debug_message("JEFE FINAL CREADO CORRECTAMENTE");

}
else {

    show_debug_message("ERROR: NO SE CREO EL JEFE FINAL");

}


// ==================================================
// REFERENCIAS DE SONIDO
// ==================================================

wind_id = -1;
breath_id = -1;
heartbeat_id = -1;
creaking_id = -1;
reveal_id = -1;
ambience_id = -1;
impact_id = -1;


// ==================================================
// EFECTOS VISUALES
// ==================================================

fade_alpha = 1;
camera_zoom = 1;


// ==================================================
// OCULTAR AL JUGADOR
// ==================================================

var player = instance_find(obj_player, 0);

if (player != noone) {

    //player.visible = true;
    player.player_locked = true;

}


// ==================================================
// DIÁLOGO FINAL
// ==================================================

final_dialogue_pages = [
    "Asi que finalmente has llegado...",
    "Has superado todos los obstaculos de este lugar.",
    "Pero aun no comprendes lo que tienes delante.",
    "Este es el verdadero poder.",
    "¡Prepararte para tu ultimo desafio!",
    "(CONTINUARA...)"
];

final_dialogue_started = false;
final_dialogue_finished = false;
final_dialogue_instance = noone;


// ==================================================
// AUDIO
// ==================================================

audio_stop_all();
