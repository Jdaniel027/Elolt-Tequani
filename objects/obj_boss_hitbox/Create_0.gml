
/// CREATE - OBJ_BOSS_HITBOX

// ===================================
// REFERENCIA AL JEFE
// ===================================

boss_id = noone;

// ===================================
// CONFIGURACIÓN DE HITBOXES
// ===================================

hitboxes = [

    // HITBOX 1
    {
        x: -45,
        y: -20,
        w: 30,
        h: 30,
        damage: 1,
        active: false
    },

    // HITBOX 2
    {
        x: -15,
        y: -20,
        w: 30,
        h: 30,
        damage: 1,
        active: false
    },

    // HITBOX 3
    {
        x: 15,
        y: -20,
        w: 30,
        h: 30,
        damage: 1,
        active: false
    },

    // HITBOX 4
    {
        x: 45,
        y: -20,
        w: 30,
        h: 30,
        damage: 1,
        active: false
    }

];

// ===================================
// DEPURACIÓN
// ===================================

debug_hitboxes = false;

// ===================================
// CONTROL DE IMPACTOS
// ===================================

attack_was_active = false;
