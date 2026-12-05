
// ==================================================
// RESOLUCION LOGICA
// ==================================================

var _logical_width = 1280;
var _logical_height = 720;


// ==================================================
// OBTENER DIMENSIONES DE LA VENTANA
// ==================================================

var _window_width = window_get_width();
var _window_height = window_get_height();


// ==================================================
// CALCULAR ESCALA PROPORCIONAL
// ==================================================

if (_window_width > 0 && _window_height > 0) {

    var _scale_x = _window_width / _logical_width;
    var _scale_y = _window_height / _logical_height;

    var _scale = min(_scale_x, _scale_y);


    // ==================================================
    // CALCULAR DIMENSIONES DEL AREA DE PRESENTACION
    // ==================================================

    var _port_width = floor(
        _logical_width * _scale
    );

    var _port_height = floor(
        _logical_height * _scale
    );


    // ==================================================
    // CENTRAR IMAGEN EN LA PANTALLA
    // ==================================================

    view_xport[0] = floor(
        (_window_width - _port_width) / 2
    );

    view_yport[0] = floor(
        (_window_height - _port_height) / 2
    );

    view_wport[0] = _port_width;
    view_hport[0] = _port_height;
}


// ==================================================
// MANTENER SUPERFICIE A 1280 X 720
// ==================================================

if (surface_exists(application_surface)) {

    if (
        surface_get_width(application_surface) != _logical_width
        || surface_get_height(application_surface) != _logical_height
    ) {

        surface_resize(
            application_surface,
            _logical_width,
            _logical_height
        );
    }
}
