
 // ==================================================
 // CREATE - OBJ_BOSS_1
 // ==================================================

 // VIDA
 boss_edge_margin = 600;
 max_hp = 100;
 hp = max_hp;

 is_dead = false;
 last_player_attack = -1;


 // ==================================================
 // ESTADOS
 // ==================================================

 BOSS_IDLE = 0;
 BOSS_ATTACK = 1;
 BOSS_HURT = 2;
 BOSS_DEATH = 3;

 boss_state = BOSS_IDLE;


 // ==================================================
 // SPRITES
 // ==================================================

 sprite_idle = spr_boss1_idle;

 sprite_attacks = [
     spr_boss1_ataqueb,
     spr_boss1_ataqueb2,
     spr_boss1_ataquehorizontal,
     spr_boss1_ataquerandom
 ];

 sprite_hurt = spr_boss1_dano;
 sprite_death = spr_boss1_muerte;


 // ==================================================
 // ANIMACIÓN
 // ==================================================

 sprite_index = sprite_idle;
 image_index = 0;
 image_speed = 1;


 // ==================================================
 // MOVIMIENTO HORIZONTAL
 // ==================================================

 boss_move_speed = 2;

 // 1 = derecha
 // -1 = izquierda
 boss_direction = 1;


 // ==================================================
 // TIEMPOS
 // ==================================================

 // Espera inicial de aparición
 initial_idle = true;
 initial_idle_timer = 6;

 // Contador para iniciar ataques
 attack_counter = 0;
 attack_counter_max = 4;

 // Indica que el jefe ya debe atacar
 attack_ready = false;


 // ==================================================
 // VENTANA DE TIEMPO PARA DAÑO
 // ==================================================

 // Tiempo transcurrido desde el último golpe
 attack_elapsed = 0;

 // Tiempo máximo para programar Hurt
 hurt_window = 0.4;

 // Indica si debe reproducir Hurt al terminar el ataque
 pending_hurt = false;


 // ==================================================
 // ATAQUES
 // ==================================================

 current_attack = -1;
 last_attack = -1;

 pending_death = false;


 // ==================================================
 // FUNCIÓN PARA RECIBIR DAÑO
 // ==================================================

 recibir_dano = function(_cantidad)
 {
     if (is_dead || hp <= 0) {
         return;
     }

     // Siempre recibe el daño en su vida
     hp -= _cantidad;
     hp = max(0, hp);

     // La muerte tiene prioridad
     if (hp <= 0) {

         pending_death = true;

         // Si no está atacando, iniciar Death inmediatamente
         if (boss_state != BOSS_ATTACK) {

             boss_state = BOSS_DEATH;

             sprite_index = sprite_death;
             image_index = 0;
             image_speed = 1;
         }

         return;
     }

     // Durante Attack reiniciar el contador
     // con cada nuevo golpe.
     if (boss_state == BOSS_ATTACK) {

         attack_elapsed = 0;

         // Cada golpe reemplaza la decisión anterior.
         pending_hurt = true;

         return;
     }

     // No reiniciar una animación Hurt en curso
     if (boss_state == BOSS_HURT) {
         return;
     }

     // Recibir daño durante Idle
     if (boss_state == BOSS_IDLE) {

         boss_state = BOSS_HURT;

         sprite_index = sprite_hurt;
         image_index = 0;
         image_speed = 1;
     }
 };
