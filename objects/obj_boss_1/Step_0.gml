
 // ==================================================
 // STEP - OBJ_BOSS_1
 // ==================================================

 if (is_dead && boss_state != BOSS_DEATH) exit;


 // ==========================================
 // CONVERSIÓN DE TIEMPO REAL
 // ==========================================

 // delta_time está expresado en microsegundos.
 var elapsed_seconds = delta_time / 1000000;


 // ==========================================
 // ESPERA INICIAL Y CONTADOR DE ATAQUES
 // ==========================================

 if (initial_idle) {

     initial_idle_timer -= elapsed_seconds;

     if (initial_idle_timer <= 0) {

         initial_idle_timer = 0;
         initial_idle = false;

         attack_counter = 0;
         attack_ready = false;
     }
 }
 else if (boss_state != BOSS_ATTACK && boss_state != BOSS_DEATH) {

     // El contador continúa incluso durante Hurt.
     attack_counter += elapsed_seconds;

     if (attack_counter >= attack_counter_max) {

         attack_counter = attack_counter_max;
         attack_ready = true;
     }
 }


 // ==========================================
 // MOVIMIENTO HORIZONTAL
 // ==========================================

 if (boss_state == BOSS_IDLE || boss_state == BOSS_ATTACK) {

     x += boss_move_speed * boss_direction;

     // LIMITE DERECHO
     if (bbox_right >= room_width - boss_edge_margin) {

         x -= bbox_right - (room_width - boss_edge_margin);
         boss_direction = -1;
     }

     // LIMITE IZQUIERDO
     if (bbox_left <= boss_edge_margin) {

         x += boss_edge_margin - bbox_left;
         boss_direction = 1;
     }
 }


 // ==========================================
 // ESTADO IDLE
 // ==========================================

 if (boss_state == BOSS_IDLE) {

     // Si el contador llegó a 4 segundos,
     // iniciar obligatoriamente un ataque.
     if (attack_ready && !initial_idle) {

         // Elegir ataque aleatorio
         var new_attack = irandom(3);

         // Evitar repetir el ataque anterior
         if (new_attack == last_attack) {

             new_attack = (new_attack + irandom_range(1, 3)) mod 4;
         }

         current_attack = new_attack;
         last_attack = current_attack;

         // Reiniciar ventana de daño
         attack_elapsed = 0;
         pending_hurt = false;

         // Iniciar ataque
         boss_state = BOSS_ATTACK;

         sprite_index = sprite_attacks[current_attack];
         image_index = 0;
         image_speed = 1;
     }
 }


 // ==========================================
 // ESTADO ATTACK
 // ==========================================

 else if (boss_state == BOSS_ATTACK) {

     // Contar solamente si ya recibió un golpe.
     if (pending_hurt) {

         attack_elapsed += elapsed_seconds;

         // Si pasó la ventana, ignorar la animación Hurt.
         if (attack_elapsed > hurt_window) {

             pending_hurt = false;
         }
     }

     // Esperar a que termine completamente
     // la animación del ataque.
     if (image_index >= image_number - 1) {

         // La muerte tiene prioridad
         if (pending_death || hp <= 0) {

             boss_state = BOSS_DEATH;

             sprite_index = sprite_death;
             image_index = 0;
             image_speed = 1;
         }

         else {

             // Reiniciar contador de ataques
             attack_counter = 0;
             attack_ready = false;

             // Comprobar si debe reproducir Hurt
             if (pending_hurt) {

                 boss_state = BOSS_HURT;

                 sprite_index = sprite_hurt;
                 image_index = 0;
                 image_speed = 1;

                 pending_hurt = false;
             }

             else {

                 // Terminar ataque y volver a Idle
                 boss_state = BOSS_IDLE;

                 sprite_index = sprite_idle;
                 image_index = 0;
                 image_speed = 1;
             }
         }
     }
 }


 // ==========================================
 // ESTADO HURT
 // ==========================================

 else if (boss_state == BOSS_HURT) {

     // La muerte tiene prioridad
     if (hp <= 0 || pending_death) {

         boss_state = BOSS_DEATH;

         sprite_index = sprite_death;
         image_index = 0;
         image_speed = 1;
     }

     // Esperar a que termine la animación Hurt
     else if (image_index >= image_number - 1) {

         boss_state = BOSS_IDLE;

         sprite_index = sprite_idle;
         image_index = 0;
         image_speed = 1;

         // Si attack_ready ya es true,
         // comenzará el ataque en el siguiente Step.
     }
 }


 // ==========================================
 // ESTADO DEATH
 // ==========================================

 else if (boss_state == BOSS_DEATH) {

     if (image_index >= image_number - 1) {

         image_index = image_number - 1;
         image_speed = 0;

         is_dead = true;
     }
 }
