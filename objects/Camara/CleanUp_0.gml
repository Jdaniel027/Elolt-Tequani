
 // ==================================================
 // LIBERAR CAMARA
 // ==================================================

if (view_camera[0] == mi_camara) {
    view_camera[0] = -1;
}

// Destruir la cámara creada por esta instancia.
camera_destroy(mi_camara);
