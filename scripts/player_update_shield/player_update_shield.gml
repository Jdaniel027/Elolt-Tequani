function player_update_shield() {

    // ==========================================
    // ESTADO ANTERIOR DEL ESCUDO
    // ==========================================

    var shield_was_active = shield_active;



    // ==========================================
    // ESCUDO ROTO
    // ==========================================

    if (shield_broken) {
        shield_active = false;
		if (!shield_was_broken) // Variable que guarda estado
		{
			audio_play_sound(snd_escudo_rompiendose, 1, false);
		}
		shield_was_broken = shield_broken;
        shield_break_timer -= 1;

        if (shield_break_timer <= 0) {
			shield_was_broken = false; // Reiniciar detección
            shield_broken = false;

            shield_durability = 25;

            shield_regen_timer = shield_regen_delay;
        }
    }

    // ==========================================
    // ESCUDO NORMAL
    // ==========================================

    else {

        // No permitir activar el escudo mientras
        // el mensaje de habilidad está abierto.
        shield_active =
            keyboard_check(ord("E"))
            && !ability_message_open
            && !attacking
            && !casting_fireball
            && !throwing_grenade
            && !dash_active
            && !taking_damage
            && !dead
            && shield_durability > 0;


        // Detectar inicio de activación.
        if (shield_active && !shield_was_active) {

            shield_anim_state = 1;
			// Sonido de escudo
				audio_play_sound(snd_escudo, 1, false);
        }


        // Detectar cuando se deja de utilizar.
        if (!shield_active && shield_was_active) {

            if (
                shield_anim_state == 1
                || shield_anim_state == 2
            ) {

                shield_anim_state = 4;
            }
        }


        // ======================================
        // REGENERACIÓN DE DURABILIDAD
        // ======================================

        if (shield_active) {

            shield_regen_timer = shield_regen_delay;
        }

        else if (shield_regen_timer > 0) {

            shield_regen_timer -= 1;
        }

        else {

            shield_durability = min(
                shield_max,
                shield_durability + 0.25
            );
        }
    }


    // ==========================================
    // BLOQUEO POR ANIMACIÓN DEL ESCUDO
    // ==========================================

    shield_locked =
        shield_anim_state == 3
        || shield_anim_state == 4;


    // ==========================================
    // BLOQUEO GENERAL DEL JUGADOR
    // ==========================================

    player_locked =
        ability_message_open
        || shield_locked
        || taking_damage
        || dead;
}