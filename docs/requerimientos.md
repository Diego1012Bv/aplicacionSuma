# Requerimientos de Fruti Sumas

## 1. Base del proyecto

El documento académico define el proyecto como un juego digital o físico dirigido a niños de 4 a 6 años para aprender a sumar. La experiencia debe combinar diversión y aprendizaje y explicar las instrucciones mediante una fruti novela.

## 2. Requerimientos funcionales

| ID | Requerimiento | Prioridad | Estado de esta versión |
|---|---|---|---|
| RF-01 | Mostrar un menú principal sencillo. | Alta | Implementado con Play grande e iconos |
| RF-02 | Mostrar instrucciones mediante una fruti novela. | Alta | Cuatro escenas visuales con flechas grandes; sin voz |
| RF-03 | Permitir iniciar una partida. | Alta | Implementado |
| RF-04 | Presentar sumas con apoyo visual de frutas. | Alta | Implementado |
| RF-05 | Permitir seleccionar niveles desbloqueados. | Alta | Implementado con frutas, estrellas y candados visuales |
| RF-06 | Bloquear niveles que todavía no se desbloquean. | Alta | Implementado |
| RF-07 | Mostrar retroalimentación positiva al responder. | Alta | Implementado |
| RF-08 | Ofrecer una pista visual o textual al equivocarse. | Alta | Implementado junto con Plátano Sabio animado |
| RF-09 | Registrar estrellas de cada partida. | Alta | Implementado |
| RF-10 | Guardar el mejor resultado por nivel. | Media | Implementado |
| RF-11 | Desbloquear stickers como recompensa. | Media | Implementado |
| RF-12 | Consultar la colección de stickers. | Media | Implementado |
| RF-13 | Conservar el progreso al cerrar la aplicación. | Alta | Implementado localmente |
| RF-14 | Configurar volumen de música y efectos. | Media | Implementado; no hay control de voz |
| RF-15 | Permitir reiniciar el progreso desde un área para adultos. | Media | Implementado con pregunta de acceso y confirmación |
| RF-16 | Dar la bienvenida al iniciar un nivel mediante Manzana Mágica animada. | Alta | Implementado con rebote suave y botón Play |
| RF-17 | Mostrar ánimo al equivocarse mediante cuatro variantes de Plátano Sabio. | Alta | Implementado con cuatro movimientos y mensajes genéricos |

## 3. Requerimientos no funcionales

- La interfaz debe ser sencilla y visualmente atractiva para niños de 4 a 6 años.
- Los botones y áreas táctiles deben ser grandes y fáciles de identificar.
- Las acciones principales deben reconocerse por iconos y formas; no depender de voz ni de instrucciones escritas largas.
- El contenido debe utilizar colores vivos y personajes amigables.
- Los mensajes de error no deben avergonzar ni castigar al niño.
- La aplicación debe funcionar sin conexión a Internet.
- El progreso debe almacenarse localmente; esta primera versión no requiere cuentas ni servidor.
- La aplicación debe funcionar en orientación vertical.
- La aplicación debe evitar recopilar datos personales de los niños.

## 4. Fuera del alcance de esta versión

No se incluyen cuentas de usuario, sincronización en la nube, panel institucional, conexión a servidor, voz sintética ni grabaciones de voz. Se incluye música instrumental de fondo ajustable y se reservan efectos breves opcionales en la carpeta de audio.

## 5. Criterios de aceptación principales

1. El niño puede recorrer las cuatro escenas mediante imágenes y flechas grandes.
2. Al iniciar cualquier nivel, aparece la bienvenida animada de Manzana Mágica antes de la primera pregunta.
3. El niño puede comenzar tocando el botón Play; no hay reproducción automática de voz.
4. Cada partida contiene cinco sumas.
5. Las sumas respetan los límites definidos por nivel.
6. Una respuesta incorrecta no resta estrellas y muestra Plátano Sabio con una de cuatro variantes de ánimo.
7. La animación y el mensaje de Plátano Sabio no repiten la misma variante dos veces seguidas.
8. Al obtener cuatro o más estrellas se desbloquea el siguiente nivel, salvo que ya se haya alcanzado el último.
9. Con tres o más estrellas se puede obtener un sticker nuevo mientras queden stickers disponibles.
10. El progreso y las preferencias permanecen después de cerrar y abrir la aplicación.
