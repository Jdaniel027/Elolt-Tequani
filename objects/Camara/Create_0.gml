
// ==================================================
// CONFIGURACION DE RESOLUCION LOGICA
// ==================================================

cam_ancho = 1280;
cam_alto = 720;


// ==================================================
// CREAR CAMARA
// ==================================================

mi_camara = camera_create_view(
    0,
    0,
    cam_ancho,
    cam_alto,
    0,
    noone,
    -1,
    -1,
    0,
    0
);


// ==================================================
// ACTIVAR VISTA 0
// ==================================================

view_enabled = true;

for (var i = 0; i < 8; i++) {
    view_visible[i] = false;
}

view_visible[0] = true;
view_camera[0] = mi_camara;


// ==================================================
// CONFIGURAR PANTALLA COMPLETA
// ==================================================

window_set_fullscreen(true);


// ==================================================
// CONFIGURACION INICIAL DEL PUERTO
// ==================================================

view_xport[0] = 0;
view_yport[0] = 0;
view_wport[0] = 1280;
view_hport[0] = 720;
