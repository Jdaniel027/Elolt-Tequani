
// ==================================================
// EVITAR CONTROLADORES DUPLICADOS
// ==================================================

if (instance_number(obj_game_controller) > 1) {
    instance_destroy();
    exit;
}


// ==================================================
// PERSISTENCIA
// ==================================================

persistent = true;


// ==================================================
// PANTALLA COMPLETA
// ==================================================

window_set_fullscreen(true);


// ==================================================
// CONFIGURACION DE PARTIDA
// ==================================================

// 0 = Normal
// 1 = Hardcore

global.game_difficulty = 0;


// ==================================================
// ESTADO DEL MENU PRINCIPAL
// ==================================================

// 0 = Menu principal
// 1 = Opciones

menu_screen = 0;

// 0 = Jugar
// 1 = Dificultad
// 2 = Controles
// 3 = Salir

menu_selection = 0;


// ==================================================
// SISTEMA DE PAUSA
// ==================================================

// 0 = Sin pausa
// 1 = Menu de pausa
// 2 = Opciones desde pausa

pause_state = 0;

pause_selection = 0;

pause_instances_deactivated = false;


// ==================================================
// DIMENSIONES DEL MENU
// ==================================================

menu_width = 1280;
menu_height = 720;


// ==================================================
// POSICIONES DE LOS BOTONES
// ==================================================

menu_button_left = 450;
menu_button_right = 830;

menu_button_height = 54;

menu_button_y = [
    330,
    405,
    480,
    555
];


// ==================================================
// POSICIONES DE LOS BOTONES DE PAUSA
// ==================================================

pause_button_left = 390;
pause_button_right = 890;

pause_button_height = 54;

pause_button_y = [
    290,
    365,
    440,
    515
];


// ==================================================
// SISTEMA DE PRECARGA
// ==================================================

// Obtener todas las páginas de textura del grupo Default.

loading_textures = texturegroup_get_textures("Default");

loading_texture_index = 0;

loading_complete = false;

// Tiempo mínimo para que la pantalla sea visible.
loading_min_frames = 60;

loading_elapsed_frames = 0;

// Evitar iniciar otra precarga al regresar al menú.
loading_finished_once = false;


// ==================================================
// DIAGNOSTICO
// ==================================================

show_debug_message(
    "PRECARGA: "
    + string(array_length(loading_textures))
    + " paginas de textura encontradas en Default."
);
