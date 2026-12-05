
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

// Boton seleccionado.
pause_selection = 0;

// Controlar desactivacion de instancias.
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
// SISTEMA DE PRECARGA DE TEXTURAS
// ==================================================

prefetch_frente = false;
prefetch_jefe_1 = false;
prefetch_jefe_2 = false;
prefetch_jefe_3 = false;
prefetch_jefe_4 = false;


// Obtener indices de los recursos.

sprite_frente = asset_get_index("Frente");
sprite_frente_jefe_1 = asset_get_index("Frente_jefe_1");
sprite_frente_jefe_2 = asset_get_index("Frente_jefe_2");
sprite_frente_jefe_3 = asset_get_index("Frente_jefe_3");
sprite_frente_jefe_4 = asset_get_index("Frente_jefe_4");


// Esperar antes de comenzar la precarga.

prefetch_delay = 30;
