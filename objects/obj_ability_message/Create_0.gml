
// ==================================================
// CREATE - OBJ_ABILITY_MESSAGE
// ==================================================

// ==================================================
// REFERENCIAS
// ==================================================

player_owner = noone;
boss_owner = noone;


// ==================================================
// TIPO DE MENSAJE
// ==================================================

// 0 = Mensaje de habilidad
// 1 = Diálogo de jefe

message_mode = 0;


// ==================================================
// DATOS DEL MENSAJE
// ==================================================

ability_type = 1;

message_title = "";
message_text = "";
message_key = "";


// ==================================================
// CONTROL DEL MENSAJE
// ==================================================

message_open_timer = 0;
message_close_delay = 0.2;

// ==================================================
// SONIDOS DE DIÁLOGO
// ==================================================

dialogue_sound_timer = 0;

// Intervalo entre sonidos de escritura.
dialogue_sound_interval = 0.045;

// Control del último carácter con sonido.
dialogue_last_sound_character = 0;


// ==================================================
// CONTROL DEL DIÁLOGO
// ==================================================

dialogue_pages = [];
dialogue_page_index = 0;

dialogue_visible_characters = 0;
dialogue_typing_timer = 0;

// Segundos entre cada carácter.
dialogue_typing_interval = 0.025;


// ==================================================
// CONFIGURAR MENSAJE DE HABILIDAD
// ==================================================

configure_message = function(_type) {

    message_mode = 0;

    ability_type = _type;

    message_title = "¡HABILIDAD DESBLOQUEADA!";

    switch (ability_type) {

        case 1:
            message_text =
                "¡Ahora puedes realizar un DASH!\n"
                + "Impulsate rapidamente para esquivar "
                + "ataques y recorrer mayores distancias.";

            message_key = "SHIFT";
        break;

        case 2:
            message_text =
                "¡Ahora puedes lanzar bolas de fuego!\n"
                + "Ataca a tus enemigos a distancia "
                + "con proyectiles de fuego.";

            message_key = "K";
        break;

        case 3:
            message_text =
                "¡Ahora puedes lanzar granadas de maíz!\n"
                + "Utilízalas para causar daño "
                + "a tus enemigos.";

            message_key = "L";
        break;
    }
};


// ==================================================
// CONFIGURAR DIÁLOGO DE JEFE
// ==================================================

configure_boss_dialogue = function(_pages, _boss) {

    message_mode = 1;

    boss_owner = _boss;

    dialogue_pages = _pages;
    dialogue_page_index = 0;

    message_title = "";
    message_key = "";

    dialogue_visible_characters = 0;
    dialogue_typing_timer = 0;

    if (array_length(dialogue_pages) > 0) {
        message_text = dialogue_pages[0];
    }
    else {
        message_text = "";
    }

    message_open_timer = 0;
};


// ==================================================
// DEPURACIÓN
// ==================================================

show_debug_message("MENSAJE: Create ejecutado");
