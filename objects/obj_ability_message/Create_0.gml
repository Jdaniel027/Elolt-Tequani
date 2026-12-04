
// ==================================================
// CREATE - OBJ_ABILITY_MESSAGE
// ==================================================

player_owner = noone;
ability_type = 1;

// Datos del mensaje.
message_title = "";
message_text = "";
message_key = "";

// Control de tiempo.
message_open_timer = 0;
message_close_delay = 0.2;


// ==================================================
// CONFIGURAR MENSAJE
// ==================================================

configure_message = function(_type) {

    ability_type = _type;

    message_title = "¡HABILIDAD DESBLOQUEADA!";

    switch (ability_type) {

        // ==========================================
        // DASH
        // ==========================================

        case 1:

            message_text =
                "¡Ahora puedes realizar un DASH!\n"
                + "Impulsate rapidamente para esquivar "
                + "ataques y recorrer mayores distancias.";

            message_key = "SHIFT";

        break;


        // ==========================================
        // BOLA DE FUEGO
        // ==========================================

        case 2:

            message_text =
                "¡Ahora puedes lanzar bolas de fuego!\n"
                + "Ataca a tus enemigos a distancia "
                + "con proyectiles de fuego.";

            message_key = "K";

        break;


        // ==========================================
        // GRANADA
        // ==========================================

        case 3:

            message_text =
                "¡Ahora puedes lanzar granadas de maíz!\n"
                + "Utilízalas para causar daño "
                + "a tus enemigos.";

            message_key = "L";

        break;
    }
};

show_debug_message("MENSAJE: Create ejecutado");
