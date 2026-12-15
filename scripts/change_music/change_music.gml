function change_music(_music) {

    // Si ya es la misma canción, no reiniciar
    if (obj_music_manager.music_asset == _music) {
        return;
    }

    // Detener la canción anterior
    if (obj_music_manager.current_music != -1) {
        audio_stop_sound(obj_music_manager.current_music);
    }

    // Guardar la nueva canción
    obj_music_manager.music_asset = _music;

    // Reproducir en bucle
    obj_music_manager.current_music =
        audio_play_sound(_music, 0, true);

    // Establecer volumen al 40%
    audio_sound_gain(
        obj_music_manager.current_music,
        0.4,
        0
    );
}