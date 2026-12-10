# 04 — Registro de decisiones

> **Qué es este documento:** cada decisión importante del proyecto, con las **alternativas** que había y el **por qué** de la elección. Sirve para no volver a discutir lo mismo y para entender el proyecto dentro de unos meses.
>
> **Cómo se agrega una decisión:** copia el formato de abajo con el número siguiente. Si una decisión se cambia, **no se borra**: se marca como *Reemplazada por D-0xx* y se agrega la nueva.

---

### D-001 · Motor: Godot 4 con GDScript
- **Fecha:** 2026-09-27 · **Estado:** Aceptada · **Decidió:** Lucas
- **Alternativas:** Web (TypeScript + Phaser), Unity (C#).
- **Por qué:** motor gratuito, liviano, excelente para 2D, con editor visual. GDScript es sencillo de aprender y está integrado en el editor.
- **Consecuencia:** Claude no puede ver el juego en ejecución; puede leer y escribir código y ejecutar tests por consola si Godot está en el `PATH`. **Las pruebas visuales las hace Lucas** y le cuenta a Claude lo que ve (una captura de pantalla ayuda mucho).

### D-002 · Vista 2D desde arriba, con formas simples *(formas reemplazadas por dibujos en D-023)*
- **Fecha:** 2026-09-27 · **Estado:** Aceptada · **Decidió:** Lucas
- **Alternativas:** pixel art desde el principio; 3D.
- **Por qué:** permite enfocarse en que el juego sea divertido. Los gráficos se cambian en M4 sin tocar la lógica, porque cada torre/enemigo se dibuja en un solo lugar (`_draw()`).

### D-003 · Camino fijo + construir en cualquier casilla libre
- **Fecha:** 2026-09-27 · **Estado:** Aceptada · **Decidió:** Lucas
- **Alternativas:** laberinto libre (los enemigos buscan su ruta); solo puntos fijos de construcción.
- **Por qué:** es el formato más simple de programar (no hace falta búsqueda de caminos) y aun así da decisiones interesantes (dónde poner cada torre).

### D-004 · Alcance "juego mediano", construido por hitos M0–M4
- **Fecha:** 2026-09-27 · **Estado:** Aceptada · **Decidió:** Lucas (alcance) / Claude (división en hitos)
- **Alternativas:** prototipo chico; experimento técnico.
- **Por qué:** el objetivo es un juego mediano, pero construirlo "todo a la vez" es la forma más común de no terminarlo. El hito M1 ya es un juego completo pequeño; cada hito siguiente agrega sobre algo que ya funciona.

### D-005 · Números de balance en Resources (`.tres`)
- **Fecha:** 2026-09-27 · **Estado:** Aceptada · **Decidió:** Claude
- **Alternativas:** constantes en el código; archivos JSON.
- **Por qué:** los `.tres` se editan en el Inspector de Godot, tienen tipos (el editor no te deja poner texto donde va un número) y se pueden referenciar entre sí (un `SpawnGroup` apunta directamente a `tank.tres`). JSON obligaría a escribir código de lectura y validación.

### D-006 · Una sola escena para todas las torres (y otra para todos los enemigos)
- **Fecha:** 2026-09-27 · **Estado:** Aceptada · **Decidió:** Claude
- **Alternativas:** una escena por tipo (`cannon.tscn`, `frost.tscn`…) con herencia.
- **Por qué:** las torres solo se diferencian en **números** (daño, área, ralentización), no en comportamiento. Una escena + datos evita duplicar código. Si en el futuro aparece una torre con un comportamiento realmente distinto, se revisa esta decisión.

### D-007 · Movimiento de enemigos con distancia + `Curve2D`, sin `PathFollow2D`
- **Fecha:** 2026-09-27 · **Estado:** Aceptada · **Decidió:** Claude
- **Alternativas:** `PathFollow2D` por enemigo; movimiento de casilla en casilla.
- **Por qué:** ver plan §6.2. Menos nodos, sirve igual para voladores, y "cuánto le falta para llegar" (necesario para apuntar al Primero) sale directo.

### D-008 · Proyectiles que siempre impactan
- **Fecha:** 2026-09-27 · **Estado:** Aceptada · **Decidió:** Claude
- **Alternativas:** proyectiles con física que pueden fallar; daño instantáneo sin proyectil.
- **Por qué:** fallar disparos hace el balance impredecible y frustrante. El daño instantáneo se ve pobre. El proyectil teledirigido es predecible y se ve bien.

### D-009 · Sin autoloads hasta M3
- **Fecha:** 2026-09-27 · **Estado:** Aceptada · **Decidió:** Claude
- **Alternativas:** un autoload `GameState` global desde el principio.
- **Por qué:** los globales hacen que "reiniciar" sea propenso a errores (hay que acordarse de limpiar todo a mano). Si el estado vive en la escena, reiniciar = recargar la escena. Solo se agregan globales cuando algo **debe** sobrevivir a un cambio de escena (progreso, opciones, música).

### D-010 · Idioma: documentos en español, código en inglés
- **Fecha:** 2026-09-27 · **Estado:** Aceptada · **Decidió:** Claude (se puede cambiar si Lucas prefiere)
- **Por qué:** ver constitución P9.

### D-011 · Resolución base 1280×720, casillas de 64 px, mapa de 20×9
- **Fecha:** 2026-09-27 · **Estado:** Aceptada · **Decidió:** Claude
- **Alternativas:** mapa de 20×10 (no deja espacio para el HUD en 720 px de alto).
- **Por qué:** 16:9 es el formato de casi todos los monitores; 64 px es un tamaño cómodo para hacer clic y para dibujar; 20×9 deja 144 px para la interfaz (arriba y abajo).

### D-012 · Tests con GUT
- **Fecha:** 2026-09-27 · **Estado:** Aceptada · **Decidió:** Claude
- **Alternativas:** GdUnit4.
- **Por qué:** GUT es simple, está en la AssetLib y se ejecuta por consola. Ambas opciones son válidas; lo importante es tener tests desde el día uno.

### D-013 · Porcentajes como enteros y valores por defecto en 0
- **Fecha:** 2026-09-28 · **Estado:** Aceptada · **Decidió:** Claude (durante T10)
- **Alternativas:** guardar `0.7` y `0.08` como decimales (lo que decía el plan original); valores de ejemplo como defaults en las clases de datos.
- **Por qué (porcentajes):** los decimales en la computadora no son exactos. Con `0.7`, 16 de cada 101 ventas de múltiplos de 10 se redondeaban mal (por ejemplo `170 × 0.7 = 118,999…` → 118 en vez de 119). Con enteros (`70`) la cuenta es exacta. Lo vigila `test_sell_refund_has_no_rounding_errors`.
- **Por qué (defaults en 0):** con defaults distintos de 0, un número de balance viviría en el código (contra P2), y Godot no lo escribiría en el `.tres` por ser igual al default.
- **No afecta a la spec:** 70 % y 8 % siguen siendo los mismos valores; solo cambia cómo se guardan.

### D-014 · Las torres detectan enemigos midiendo distancias, no con `Area2D`
- **Fecha:** 2026-09-28 · **Estado:** Aceptada · **Decidió:** Claude (durante T19)
- **Alternativas:** `Area2D` en cada torre y capas de colisión (lo que decía el plan original).
- **Por qué:** las áreas de colisión se actualizan solo en frames de física reales. Los tests simulan el tiempo más rápido que eso, así que las torres no habrían "visto" a nadie en los tests. Medir distancias es más simple, determinista y fácil de testear.
- **Costo:** unos 36.000 cálculos de distancia por segundo en el peor caso (60 torres × 200 enemigos × 3 disparos/s). Se mide en T39; si fuera lento, se optimiza midiendo primero.
- **Consecuencia:** el enemigo pasa a ser un `Node2D` y las capas de colisión quedan reservadas sin uso.

### D-015 · Balance del nivel 1 revisado con un bot
- **Fecha:** 2026-09-28 · **Estado:** Aceptada · **Decidió:** Claude (T25), confirmado jugando por Lucas
- **Qué:** vida base ×1,5, aumento por oleada 8 % → 40 %, daño del Cañón 12 → 20. Detalle y resultados en spec §7.1.
- **Por qué:** con los números del borrador se ganaba sin perder vidas incluso poniendo torres al azar, y el Cañón nunca convenía.
- **Herramienta:** `tools/balance_sim.gd` juega solo con tres estrategias. Se vuelve a correr cada vez que cambie el balance.

### D-016 · Adelantar el pulido visual (M1.5) antes de la profundidad (M2)
- **Fecha:** 2026-09-28 · **Estado:** Aceptada · **Decidió:** Lucas
- **Alternativas:** seguir el orden original (M2 → M3 → M4 con el pulido al final).
- **Por qué:** con M1 terminado, Lucas confirmó que el juego es divertido, que era la condición de la constitución P4 para dejar de lado "solo formas simples". Ver el juego más vivo motiva a seguir.
- **Cómo:** se mantiene el **estilo geométrico** (sin dibujos ni sprites) porque la ambientación todavía no está decidida; así nada de este trabajo se pierde si después se cambian las formas por arte. Los efectos son solo visuales y no cambian ninguna regla.

### D-017 · "Épocas" entra al backlog como candidata a ambientación
- **Fecha:** 2026-09-28 · **Estado:** Propuesta (sin fecha) · **Propuso:** Lucas
- **Qué:** idea B-01 de la spec §13: armas y enemigos que evolucionan a través de las épocas.
- **Por qué no ahora:** cambia la ambientación, el arte y quizás la estructura de la campaña. Hacerlo antes de tener M2 (profundidad) y M3 (campaña y guardado) obligaría a rehacer trabajo. M1.5 mantiene el estilo geométrico justamente para que nada se pierda si se elige esta ambientación.
- **Próximo paso:** ninguno por ahora. Lucas decidió dejar las tres variantes (A, B, C) documentadas sin elegir ninguna; se retoma cuando él quiera.

### D-018 · Balance de los enemigos de M2 y oleadas nuevas del nivel 1
- **Fecha:** 2026-09-28 · **Estado:** Aceptada · **Decidió:** Claude (T38), pendiente de confirmar jugando
- **Qué:** Volador 25 → 18 de vida, Blindado 45 → 30 de vida y armadura 4 → 3, Jefe 800 → 300. Oleadas nuevas que presentan un enemigo nuevo por vez (Blindados en la 4, Voladores en la 5, Jefe en la 10). Detalle en spec §7 y §7.1.
- **Por qué:** con los valores del borrador (pensados antes del +40 % por oleada) se perdía con cualquier estrategia. Con los nuevos, el bot que mezcla torres gana con 13 vidas, el de solo Ametralladoras con 10 y el que pone torres al azar pierde en la oleada 7: la variedad de torres ahora importa.
- **Herramienta:** el bot aprendió a tener en cuenta el camino aéreo al elegir casillas para torres antiaéreas.

### D-019 · Cada nivel puede tener su propio aumento de vida por oleada
- **Fecha:** 2026-09-28 · **Estado:** Aceptada · **Decidió:** Claude (T43; era una pregunta abierta de la spec)
- **Qué:** `LevelData.health_scale_percent_per_wave`. Si vale 0, se usa el general de `BalanceConfig` (40 %).
- **Por qué:** con +40 % por oleada, un nivel de 20 oleadas termina con enemigos 9 veces más fuertes. Con el bot, el nivel 3 se perdía siempre en la oleada 6. Los niveles largos necesitan un aumento menor. Valores elegidos en la spec §7.4.

### D-020 · Sonidos y música sintetizados con código
- **Fecha:** 2026-09-28 · **Estado:** Aceptada · **Decidió:** Claude (T48)
- **Alternativas:** descargar sonidos con licencia libre (CC0); usar un editor como *jsfxr*.
- **Por qué:** descargar archivos de internet requiere revisar la licencia de cada uno y el permiso de Lucas. Sintetizarlos con `tools/make_sounds.gd` (ondas + envolventes) da sonidos "retro" que combinan con el estilo geométrico, sin dependencias externas, y se pueden regenerar cuando se quiera.
- **Cómo reemplazarlos:** poner un `.wav` con el mismo nombre en `assets/audio/`. El juego no necesita cambios.

### D-021 · Versión Android de prueba con adaptaciones mínimas
- **Fecha:** 2026-09-28 · **Estado:** Aceptada · **Decidió:** Lucas (pidió el `.apk`) / Claude (alcance)
- **Qué:** exportar el mismo proyecto a Android (Godot lo hace sin portar nada) con solo tres adaptaciones: horizontal fijo, botón "atrás" = Esc, y tocar = clic (spec §9.4).
- **Por qué mínimo:** "Versión para móvil" estaba fuera de alcance (spec §11). Lucas pidió hacerlo solo si no era muy complejo. Todo lo necesario ya estaba instalado (Android Studio: SDK y Java 21; plantillas de Godot). Un rediseño táctil de verdad (arrastrar para construir, botones más grandes, zoom) sigue fuera de alcance.
- **Riesgo conocido:** la interfaz fue pensada para 1280×720 con mouse; en pantallas chicas los botones pueden quedar pequeños. Se evalúa al probar (TA3).

### D-022 · Arte y lore entran al backlog
- **Fecha:** 2026-09-28 · **Estado:** Propuesta (sin fecha) · **Propuso:** Lucas
- **Qué:** ideas B-02 (diseño de assets) y B-03 (lore) de la spec §13. Lucas aclaró que no las hacemos ahora.
- **Relación:** Épocas (B-01), lore (B-03) y arte (B-02) se deciden juntos: el lore elige el mundo, el mundo elige el arte.

### D-023 · Arte provisional: dibujos SVG hechos a mano
- **Fecha:** 2026-09-28 · **Estado:** Aceptada · **Decidió:** Lucas (pidió dibujos simples "para rellenar", como primer intento) / Claude (técnica y estilo)
- **Qué:** 22 dibujos en `assets/sprites/` (torres, enemigos, proyectiles y mapa), estilo caricatura con borde oscuro (spec §9.6). No elige ambientación: el arte definitivo sigue en el backlog (B-02).
- **Alternativas:** pixel art generado con código (se ve más tosco y cuesta editarlo); descargar un paquete gratuito, por ejemplo los de Kenney (licencia CC0), que requiere el permiso de Lucas para descargar y revisar la licencia; esperar a un diseñador (B-02).
- **Por qué SVG:** es un formato de **texto** (Claude lo puede escribir y en git se ve qué cambió), Godot lo importa sin agregados, y cualquiera lo puede abrir y retocar en Inkscape (gratis), Figma o Illustrator.
- **Cómo se importan:** al **doble** de tamaño (`svg/scale=2.0`: 128×128 píxeles por casilla), para que se vean nítidos en pantalla completa, y con **mipmaps** (`mipmaps/generate=true`), que son copias achicadas que Godot usa para que el dibujo se vea suave cuando se muestra chico. Las dos opciones están en el `.import` de cada dibujo.
- **Filtro:** el proyecto sigue usando el filtro "Nearest" por defecto, porque con otro filtro aparecen líneas finas entre las casillas del mapa. Solo los nodos que dibujan sprites usan "Linear con mipmaps".
- **Cómo reemplazar un dibujo:** guardar el nuevo con el **mismo nombre** en la misma carpeta, o elegir otro archivo en el Inspector (en el `.tres` de la torre o del enemigo). Sirve cualquier imagen: SVG o PNG de 128×128. Los enemigos, las torretas y los proyectiles se dibujan **mirando a la derecha**; las torretas giran sobre el **centro** de la imagen.

### D-024 · Mapas fáciles de crear y mods entran al backlog
- **Fecha:** 2026-09-29 · **Estado:** Escalón 1 aceptado (D-031); editor y mods, sin fecha · **Propuso:** Lucas / **Analizó:** Claude
- **Qué:** idea B-04 de la spec §13: mapas en archivos de texto (JSON), después un editor dentro del juego y, por último, mods de datos.
- **Recomendación de Claude:** empezar por los mapas en JSON y pasar a ese formato los 5 niveles actuales; los mods, **solo con datos** (JSON e imágenes, sin código), por seguridad.
- **Por qué no ahora:** Lucas pidió analizarlo y dejarlo anotado, no hacerlo todavía.

### D-025 · Cada comportamiento nuevo es un dato que se puede combinar
- **Fecha:** 2026-09-29 · **Estado:** Aceptada · **Decidió:** Lucas (pidió que crear contenido y mods sea fácil) / Claude (cómo)
- **Qué:** quemadura, varios objetivos, ráfaga en círculo, rayo en cadena (torres) y regeneración y crías (enemigos) son **campos** de `TowerLevelData` y `EnemyData`, que valen 0 cuando no se usan (spec RF-164). El código no pregunta nunca "¿es el Troll?" o "¿es la Eléctrica?": pregunta "¿este enemigo se regenera?".
- **Alternativa descartada:** programar cada torre y enemigo nuevo como un caso aparte. Es más rápido la primera vez, pero cada contenido nuevo (o cada mod) necesitaría código.
- **Consecuencia:** una torre nueva puede combinar cosas que hoy no existen juntas (por ejemplo, un rayo que quema) sin programar nada. La guía `CONTENIDO.md` explica cada campo.

### D-026 · Barra de torres compacta, para 8 torres
- **Fecha:** 2026-09-29 · **Estado:** Aceptada · **Decidió:** Claude (T77)
- **Qué:** los botones de torres muestran dibujo, costo y tecla; el nombre y la frase de la torre aparecen al pasar el mouse y al elegirla (spec RF-170, RF-171). Teclas 1–8.
- **Por qué:** con 8 torres, los botones de 184 px con el nombre no entran en la barra de 1280 px (quedaría tapada "Próxima oleada").

### D-027 · Modos y enemigo espejo entran al backlog
- **Fecha:** 2026-09-29 · **Estado:** Propuesta (sin fecha) · **Propuso:** Lucas
- **Qué:** B-05 (modos de juego; el actual sería "Torres y Bestias", y el de historia usaría imperios reales) y B-06 (enemigo espejo que aturde a las torres cercanas). Lucas pidió solo anotarlos. Además decidió que Épocas (B-01) sea un **modo aparte**.

### D-028 · Modo de pruebas en un ejecutable aparte y con guardado aparte
- **Fecha:** 2026-09-29 · **Estado:** Aceptada · **Decidió:** Lucas (ejecutable aparte) / Claude (el resto)
- **Qué:** el modo de pruebas (spec §10.2) solo existe en `JuegoA_pruebas.exe` (preset "Windows (pruebas)", que agrega la característica `pruebas`) y al jugar desde el editor con `--pruebas`. Usa `save_pruebas.json`.
- **Alternativas:** una clave de administrador dentro del juego; una combinación secreta de teclas.
- **Por qué:** es un juego de un solo jugador que guarda en la computadora del jugador: una "contraseña de admin" no protege nada (el guardado es un archivo de texto que cualquiera puede editar). Lo que importa es que el jugador normal **no vea** las herramientas de prueba y que las pruebas **no ensucien** el progreso ni los récords reales. El ejecutable aparte y el guardado aparte resuelven las dos cosas.

### D-029 · Récords estilo arcade: top 5 por nivel y Salón de la fama
- **Fecha:** 2026-09-29 · **Estado:** Aceptada · **Decidió:** Lucas (qué) / Claude (cómo se calcula)
- **Qué:** puntos = oro de cada enemigo muerto × 10 + vidas que quedan × 100 al ganar (spec RF-190). Top 5 por nivel con 3 letras; Salón de la fama con 5 letras para quien ganó todos los niveles.
- **Cómo se suma el Salón de la fama:** la suma del **mejor puntaje en victoria de cada nivel** de la partida guardada. Alternativa descartada: sumar una "corrida" de la campaña de principio a fin, que obligaría a registrar corridas y a no poder repetir niveles en el medio.
- **Detalle:** se guarda el último total anotado para no volver a pedir letras por el mismo total; se vuelve a entrar solo si el total sube.

### D-030 · Tests automáticos en GitHub Actions
- **Fecha:** 2026-09-29 · **Estado:** Aceptada · **Decidió:** Lucas (hacerlo) / Claude (cómo)
- **Qué:** en cada *push* a `main` y en cada *pull request*, GitHub corre en Linux (`ubuntu-24.04`, fijo para que no cambie solo) el mismo Godot 4.7.2 que usamos, importa el proyecto desde cero, revisa que compilen las herramientas de `tools/` y corre todos los tests de GUT ([`.github/workflows/tests.yml`](../.github/workflows/tests.yml)).
- **Alternativas:** una imagen de Docker ya armada con Godot (por ejemplo `barichello/godot-ci`) o una *action* de terceros; exportar también los ejecutables en cada push.
- **Por qué:** bajar Godot del sitio oficial y guardarlo en la caché es simple, no depende de terceros y fija la versión exacta. Exportar necesita las plantillas de exportación (~1 GB) y no agrega seguridad a los tests: queda para más adelante, si hace falta publicar versiones.
- **Detalle:** GUT **saltea sin avisar** un archivo de test con un error de sintaxis y termina en verde. Por eso el workflow falla también si el registro tiene "SCRIPT ERROR", "Parse Error" o "Failed to load script": una corrida sana no tiene ninguna de esas líneas.
- **Costo:** el repositorio es privado; GitHub da 2000 minutos por mes gratis y cada corrida tarda unos pocos minutos.

### D-031 · Los niveles pasan a archivos JSON (B-04, escalón 1)
- **Fecha:** 2026-09-29 · **Estado:** Aceptada · **Decidió:** Lucas (hacerlo) / Claude (cómo, siguiendo las recomendaciones de B-04)
- **Qué:** cada nivel es un `data/levels/<id>.json` con el mapa dibujado con letras y las oleadas; la campaña es `data/campaign.json` (spec §7.8). El juego arma el mapa al vuelo. Se borran las escenas `level_0N.tscn`, los `level_0N.tres` y `campaign.tres`, y `tools/make_levels.gd` (que escribía los mapas dentro del código).
- **Formato JSON y no `.tres`:** se escribe a mano, Godot lo lee sin agregados y no puede traer código (importa para los mods). Las claves van en castellano (`oro`, `oleadas`, `cada`…), porque el archivo lo edita una persona, no un programador; el código sigue en inglés (constitución).
- **El recorrido es el camino más corto, y un empate es un error:** así el mapa de letras alcanza para describir el nivel (no hay que listar esquinas), y nunca hay un recorrido "adivinado". Se comprobó que los 6 niveles actuales dan exactamente los mismos recorridos.
- **Qué NO incluye:** el editor dentro del juego, cargar mapas de `user://` o de una carpeta de mods, y los dibujos elegidos por casilla (una `X` sigue eligiendo roca, árbol o arbusto sola). Son los escalones 2 y 3 de B-04.
- **Un nivel inválido no rompe el juego:** se saltea con su error en el registro. Los niveles oficiales, además, los revisa un test (y GitHub, D-030) en cada push.

### D-032 · Nivel 7 hecho en JSON y versión para GNU/Linux
- **Fecha:** 2026-09-29 · **Estado:** Aceptada · **Decidió:** Lucas (pidió el nivel 7 y la versión de Linux) / Claude (el diseño y los números)
- **Qué:** el nivel 7 "Cruce" (spec §7.9) es el primero que nace como archivo de texto, para probar el formato de M7 con contenido nuevo. Y se agrega un preset de exportación "Linux" (un solo archivo `JuegoA.x86_64` de 64 bits, con los datos adentro) más un `.tar.gz` que conserva el permiso de ejecución.
- **Aumento de vida 24 %:** se probó con 15, 20, 24, 30 y 45 %. Con 15 y 20 % el bot que mezcla las 8 torres ganaba sin perder vidas; con 30 %, perdía en la oleada 18. Con 24 % el bot que mezcla gana con 7 vidas y el de las 4 torres viejas pierde en la 18: el nivel final exige usar las torres nuevas.
- **Consecuencia:** el Salón de la fama (D-029) pide ganar **todos** los niveles de la campaña, así que ahora exige ganar también el 7. Quien ya lo tenía anotado con 6 niveles vuelve a poder entrar cuando gane el 7 y su total suba.
- **Linux, lo que NO se probó:** el ejecutable se exportó pero no se abrió en una computadora Linux (no había una a mano). Los tests sí corren en Linux en cada push (D-030).
- **Alternativas para Linux:** un AppImage o un paquete Flatpak (más cómodos de instalar, pero piden herramientas y pasos extra); un `.deb`. Quedan para cuando haya jugadores que los pidan.

### D-033 · Prioridades después de M8: editor de mapas y mapas de la comunidad
- **Fecha:** 2026-09-29 · **Estado:** Aceptada (sin fecha de inicio) · **Decidió:** Lucas
- **Qué:** de las ideas para seguir, Lucas eligió **el editor de mapas dentro del juego** y **los mapas de la comunidad** (B-04, escalones 2 y 3). Las demás quedaron en el backlog: mapas más ricos (B-08), rutas explícitas y cruces (B-09), más niveles y niveles difíciles (B-10), compartir un mapa como texto (B-11), mapas al azar y modo desafío (B-12) y una sola app con modo admin (B-13).
- **El editor entra primero en `JuegoA_pruebas.exe`,** como herramienta de administración, junto al panel de pruebas (§10.2). Después se decide si pasa al juego normal o si se unifica todo en una app con modo admin (B-13). Sigue valiendo D-028: lo de administración usa su propio guardado y no ensucia el progreso real.
- **Dónde guarda el editor:** `user://maps/` (el `.exe` no puede escribir en `res://`). Para hacer oficial un mapa se copia a `data/levels/` en el repositorio y se suma a `campaign.json`.
- **Requisito previo:** la selección de nivel debe soportar cualquier cantidad de niveles (hoy es una fila fija de tarjetas que ya se angostó dos veces, al pasar a 6 y a 7 niveles).
- **Los mapas no se ofuscan (ver D-034 para los mapas de la comunidad):** los archivos de nivel viajan legibles dentro del `.exe` y no hay nada que proteger (juego de un solo jugador, sin servidor ni claves), y ofuscarlos rompería los diffs de git, la revisión automática (D-030), `check_level` y los mods. Lo que sí se cuida: la clave de firma de Android no se sube nunca a git.

### D-034 · Mapas de la comunidad: una carpeta, progreso aparte y límites
- **Fecha:** 2026-09-29 · **Estado:** Aceptada · **Decidió:** Lucas (qué: mapas de la comunidad, como segunda prioridad después del editor) / Claude (cómo)
- **Qué:** todo `.json` de `user://maps/` es un mapa de la comunidad y aparece en una solapa de la selección de nivel, en cualquier versión (spec §10.4).
- **Una sola carpeta, la misma del editor:** el editor ya guarda en `user://maps/` (D-033). Así un mapa hecho con el editor de pruebas aparece **solo** en el juego normal, sin un paso de "publicar" ni una carpeta `mods/` aparte. **Alternativa descartada:** una carpeta `mods/` con paquetes (mapas + enemigos + torres + dibujos): es el escalón siguiente del B-04, y Lucas pidió solo la parte de mapas. La carpeta única no impide agregarla después.
- **Progreso aparte, con el id `comunidad_<archivo>`:** el prefijo evita que un archivo llamado `level_03.json` o `hall_of_fame.json` se confunda con un nivel oficial o con el Salón de la fama en el guardado. Los mapas de la comunidad **no desbloquean nada** y **no suman** a las estrellas ni al Salón: si sumaran, cualquiera podría regalarse el "ranking de rankings" con un mapa fácil hecho a medida.
- **Límites para cualquier archivo ajeno (RF-223):** un mapa con `"cantidad": 1000000000` o con 5000 oleadas colgaría el juego. Los topes valen para todos los niveles y coinciden con los del editor. **Solo datos, nunca código:** por eso JSON y no `.tres` (un `.tres` puede traer scripts).
- **Un archivo roto no rompe nada:** se muestra como tarjeta deshabilitada con el motivo (así quien crea el mapa sabe qué arreglar) y el resto sigue andando.
- **Lo que NO incluye:** descargar mapas desde el juego, compartirlos por internet o por código de texto (B-11), calificarlos, y mapas en el celular (la carpeta `user://` no se ve desde el Android). Cualquier alternativa que use internet necesitaría un servidor y otras reglas de seguridad.
- **Riesgo conocido:** un mapa puede ser imposible o demasiado fácil. Los récords de los mapas de la comunidad son **solo del jugador que los juega** (no hay ranking compartido), así que no hay nada que "hacer trampa".

### D-035 · Wiki en el juego: categorías, entradas y bloques, con los datos como fuente
- **Fecha:** 2026-09-29 · **Estado:** Aceptada · **Decidió:** Lucas (qué: una wiki con enemigos, torres y algo más, escalable) / Claude (cómo)
- **Qué:** una pantalla "Wiki" en el menú principal (spec §10.5). La pantalla es **genérica**: dibuja categorías → entradas → bloques (`titulo`, `texto`, `tabla`) y no sabe qué es un enemigo. Lo que sabe de enemigos, torres y artículos está en `Wiki` ([`wiki.gd`](../scripts/logic/wiki.gd)), que arma las entradas **leyendo los datos**.
- **Por qué así (escalabilidad):** agregar un enemigo o una torre a `data/` lo agrega solo a la wiki (nada de listas a mano que se olviden); agregar un artículo es soltar un `.json` en `data/wiki/`; agregar una categoría entera (Niveles, Lore, Épocas…) es **una función más** en `Wiki` que devuelve entradas, sin tocar la pantalla. Las entradas son datos simples y por eso se prueban sin abrir ninguna ventana.
- **Los números salen de los datos** (constitución P2): la vida, el daño o el costo que se ven en la wiki son los del `.tres`. Los artículos escritos a mano explican reglas, no repiten números.
- **Se refactoriza el texto de la torre:** el panel de la torre ya armaba las líneas "Daño, cadencia, área, quema…" a mano; ahora vive en `TowerText` y lo usan el panel y la wiki, así no hay dos versiones que se desincronicen.
- **Alternativas descartadas:** (1) una escena con una página dibujada a mano por enemigo: cada enemigo nuevo obligaría a editar la escena; (2) un solo archivo grande de texto con todo: se duplicarían los números de los `.tres`. (3) Ocultar lo que el jugador todavía no vio: no se hace por ahora (RF-238); queda como B-15.
- **Lo que NO incluye:** buscador, enlaces entre entradas, bestiario que se llena, imágenes propias en los artículos (B-15).

### D-036 · Bestiario: los enemigos se abren al verlos
- **Fecha:** 2026-09-29 · **Estado:** Aceptada · **Decidió:** Lucas
- **Qué:** en la wiki (D-035) un enemigo está cerrado ("???", silueta) hasta que el jugador lo ve por primera vez en una partida (spec §10.5, RF-238 a RF-240). Torres y Guía se ven siempre; el modo de pruebas lo ve todo.
- **Por qué así:** el guardado ya recordaba qué enemigos se vieron (RF-134), así que **no hay datos nuevos que guardar** y los jugadores que ya jugaron encuentran abiertos los que ya vieron. Coleccionar enemigos le da una razón más para explorar los niveles y no arruina las sorpresas (un jefe, un volador).
- **Cómo:** `Wiki.categories()` recibe una función "¿lo vio?"; la entrada cerrada es un `WikiEntry` con `locked = true` que **no lleva** los datos reales (así ni un error de la pantalla los puede filtrar). La pantalla solo dibuja la silueta y el "???".
- **Alternativa descartada:** ocultar del todo las entradas cerradas: el jugador no sabría que existen más ni cuántos faltan. Con "???" hay algo que completar.
- **Consecuencia:** un enemigo visto en un mapa de la comunidad también se abre (es el mismo guardado y el mismo aviso de RF-134).

### D-037 · Mapas más grandes con zoom (cámara), no con desplazamiento
- **Fecha:** 2026-09-29 · **Estado:** Aceptada · **Decidió:** Lucas (qué: un mapa un poco más grande, solo para los niveles 9 y 10) / Claude (cómo)
- **Qué:** un mapa puede medir de 20×9 a 26×12 casillas y el juego lo achica para que entre entero (spec §7.10, RF-250 a RF-255).
- **Cómo:** una `Camera2D` con `zoom` y centrada en el mapa, solo cuando el mapa no es de 20×9. **Es lo que menos toca:** una cámara **no cambia las coordenadas del mundo**: `global_position`, los alcances en píxeles y la casilla bajo el mouse (`get_global_mouse_position`) siguen valiendo lo mismo. Si en cambio se hubiera achicado el nodo `Game`, cada distancia entre torres y enemigos (más de 50 usos de `global_position`) habría quedado multiplicada por el zoom y todo el combate habría cambiado sin avisar. La barra de arriba y la de torres son `CanvasLayer`, que la cámara no toca.
- **Por qué solo hasta 26×12:** con zoom 0,75 las casillas miden 48 px en la pantalla lógica de 1280×720; más chico se vuelve difícil de tocar con el dedo. Lucas pidió "no mucho".
- **Alternativa descartada:** cámara que se desplaza (mapas enormes): peor en el celular (el dedo ya selecciona torres), obliga a pensar qué se ve y qué no, y cambia mucho más.
- **Lo que NO incluye:** cambiar el tamaño desde el editor (RF-254), tamaños menores a 20×9, zoom manual del jugador.

### D-038 · El editor de mapas es para todos (opción 2 de B-13)
- **Fecha:** 2026-09-29 · **Estado:** Aceptada · **Decidió:** Lucas
- **Qué:** el botón "Editor de mapas" pasa al juego normal (spec §10.3, RF-210). Sigue siendo del modo de pruebas el panel de pruebas y **jugar cualquier nivel de la campaña** (RF-183, RF-184): Lucas quiere que la comunidad haga mapas, pero que los niveles de la campaña se ganen.
- **Cómo:** una línea en el menú. Se **mantienen los dos ejecutables** (opción 2 de la propuesta): no hace falta un archivo `pruebas.txt` ni una app unificada todavía (B-13 sigue abierta).
- **Consecuencia que Lucas conoce:** el editor guarda en la misma carpeta que lee la solapa de los mapas de la comunidad (D-034), así que **un mapa hecho por un jugador aparece solo en su propia lista**, sin publicar nada. No hay riesgo para nadie más: los mapas de la comunidad son solo datos (RF-223) y con progreso propio.
- **En el celular no se ofrece:** el editor es de mouse y teclado (Ctrl+Z, teclas 1 a 5) y la carpeta de mapas no se ve desde el Android (RF-220).
- **El editor puede abrir los niveles oficiales** (para mirarlos o partir de uno): no se pueden pisar, hay que guardarlos con otro nombre (RF-216).

### D-039 · Leyenda y temas: dos campos opcionales, un catálogo cerrado de dibujos
- **Fecha:** 2026-09-29 · **Estado:** **Aceptada** (Lucas, 2026-09-29: aprobó los temas, sumó bosque, pantano y ruinas, y el estilo de arte; el editor va en otra etapa) · **Decidió:** Lucas (qué) / Claude (cómo)
- **Qué:** un nivel puede tener `"tema"` (paisaje de todo el mapa) y `"leyenda"` (letras nuevas con un dibujo del catálogo y si se puede construir). Spec §7.11.
- **Por qué campos opcionales:** los 7 niveles y los mapas de la comunidad que ya existen no cambian ni se tocan, y un archivo viejo se sigue leyendo igual (misma idea que `aumento_vida`, D-019).
- **Por qué un catálogo cerrado de dibujos (y no imágenes propias en el archivo):** un mapa de la comunidad tiene que ser **solo datos** (D-034): una imagen dentro de un JSON es más peso, más superficie de error y, con archivos ajenos, más riesgo. Los mods con imágenes propias siguen siendo el escalón siguiente de B-04, y un catálogo no lo impide.
- **Por qué una letra de leyenda nunca es camino:** así **no se toca el cálculo de los recorridos** (§7.8, RF-202), que es lo más delicado del formato y está muy probado. Para el juego una letra de leyenda es pasto o bloqueada; el resto es dibujo. Un "puente" (camino que se ve distinto) queda para después.
- **Cómo (plan §6.12):** `MapGrid` entiende las letras de la leyenda como pasto o bloqueada y recuerda cuál es cuál; `LevelDecor` recibe el tema y el dibujo de cada casilla. Los temas son **paletas y listas de decoración en código**, no un TileSet por tema: tres colores planos y decoración dibujada encima ya es como está hecho hoy (RF-126).
- **Alternativas descartadas:** (1) un TileSet distinto por tema: hay que rehacer el suelo y los tests de casillas para pintar tres colores; (2) que la leyenda pueda declarar **caminos**: obliga a rehacer el cálculo de recorridos; (3) un tema por casilla: sin uso claro y multiplica los casos.
- **El editor queda para M16:** Lucas prefirió hacer primero lo que se ve en el juego y después los botones del editor. Mientras tanto un mapa con tema y leyenda se escribe a mano y el editor **lo conserva** al abrirlo y guardarlo.
- **Riesgos conocidos:** el **arte** es el grueso del trabajo (unos 25 dibujos nuevos: siete temas con su decoración y los dibujos de la leyenda) y hay que cuidar el estilo (RF-151). Un mapa con muchas letras de agua se puede ver repetitivo hasta que haya una decoración más rica (B-08).

### D-040 · Guía de arte y reglas por carpeta; qué se toma del repositorio Claude Code Game Studios
- **Fecha:** 2026-09-30 · **Estado:** Aceptada · **Decidió:** Lucas
- **Qué:** se escribe la **guía de arte** ([`05-guia-de-arte.md`](05-guia-de-arte.md)) a partir del rediseño de los nueve enemigos (T127) y se ponen **reglas por carpeta** para Claude en `.claude/rules/` (`gdscript.md`, `tests.md`, `datos.md`, `arte.md`, `specs.md`). Cada archivo declara a qué carpetas aplica y solo se carga cuando se trabaja ahí.
- **De dónde viene:** Lucas propuso revisar el repositorio **Claude Code Game Studios** (49 agentes, 74 comandos, 12 hooks, 13 reglas por carpeta). Se leyó a través de un resumen de su página, **no su código**.
- **Qué se toma:** la idea del **director de arte** (→ guía de arte) y de las **reglas por carpeta** (→ `.claude/rules/`). Quedan anotadas como sugerencias (backlog): informe de prueba, auditoría de recursos, notas de versión y registro de deuda técnica.
- **Qué NO se toma:** los 49 agentes, los sprints y retrospectivas, las plantillas de documentos de diseño y los **hooks** (Lucas: `validate-commit` no hace falta). El flujo actual (spec, decisiones, tareas, tests, commit) ya cubre lo que ese marco resuelve, con menos contexto y sin ejecutar scripts ajenos.
- **Por qué reglas por carpeta y no todo en un solo archivo:** son **cortas, específicas y se cargan solo donde se trabaja**; la constitución sigue siendo la fuente y las reglas la recuerdan junto con los errores que ya nos pasaron (tabuladores, `StringName`, `JSON.parse_string`, funciones que cambian de pantalla en los tests).

### D-041 · El orden de las próximas etapas
- **Fecha:** 2026-09-30 · **Estado:** Aceptada · **Decidió:** Lucas
- **Qué:** después de leyenda y temas (M15) el orden es: **1)** enemigos con aura, **Guardián y Curandero**; **2)** **Chamán y Espejo**, con la regla nueva de "torre aturdida"; **3)** **torre 2×2 que se construye directo** (B-16, forma B); **4)** **sinergias entre torres vecinas** (B-16, forma C); **5)** los **niveles 8, 9 y 10**, que estrenan todo lo anterior. La **fusión** de 4 torres (B-16, forma A) queda **para más adelante**, sin fecha. El **editor con tema y leyenda** (M16) queda también para otra etapa.
- **Por qué los niveles al final:** cada nivel nuevo debe estrenar enemigos, torres y paisajes que ya existan; hacerlos antes obligaría a rehacerlos (D-036 y D-039 dejaron listas las piezas visuales y de datos).
- **Detalle de los enemigos** (aspecto, datos, números de partida y contrajuego): B-07 ampliado. **Detalle de las torres:** B-16.

### D-042 · Las auras se "pulsan" y caducan, en vez de calcularse en un administrador central
- **Fecha:** 2026-09-30 · **Estado:** Aceptada · **Decidió:** Claude (cómo), sobre lo que Lucas aprobó (D-041)
- **Qué:** cada portador de aura, cada 0,25 s, busca a los enemigos cercanos (la misma búsqueda por grupo que usa el rayo en cadena) y les da el efecto **por 0,35 s**. Cuando no lo refrescan, el efecto **caduca solo**.
- **Por qué:** (1) **no hay un nodo administrador** que recorra a todos: cada enemigo es autosuficiente (constitución P6); (2) si el portador muere, se va o llega a la salida, **no hay que "quitar" nada a nadie**: el efecto caduca en menos de medio segundo; (3) la pausa y el x2 funcionan solos porque se cuenta con el tiempo del mundo; (4) con 200 enemigos y unos pocos portadores el costo es despreciable.
- **Cómo no se pisan dos auras:** el que recibe guarda **el mayor** valor y cuándo caduca. Un aura más débil no refresca a una más fuerte, así que si el portador fuerte muere, su valor caduca y recién ahí entra el débil.
- **Alternativas descartadas:** (a) un administrador que recalcula todo cada frame: acopla todo y es más lento; (b) que cada afectado busque a los portadores: obliga a cada enemigo a mirar a todos.
- **Consecuencia:** entre la muerte del portador y el fin del efecto pasan hasta 0,35 s. Es intencional y se ve como un "apagarse" natural.

### D-043 · "Torre aturdida" es un estado de la torre; el disparo lleva la torre que lo hizo
- **Fecha:** 2026-09-30 · **Estado:** Aceptada · **Decidió:** Claude (cómo), sobre lo que Lucas aprobó (D-041)
- **Qué:** `Tower` tiene un contador de aturdimiento (`stun`, `is_stunned`, `stun_left`) y un grupo (`Tower.GROUP`) para que un enemigo las encuentre. Un `Projectile` recuerda **qué torre lo disparó** (`source`).
- **Por qué:** el Chamán necesita **encontrar torres** y el Espejo necesita saber **quién le pegó** para aturdirla. Antes nada de eso existía: un proyectil no sabía de dónde venía y las torres no tenían estados.
- **Cómo se evita romper nada:** el aturdimiento solo **impide disparar** (el resto de la torre sigue igual: apuntar, mejorar, vender). Un proyectil sin torre de origen (los de los tests y los sueltos) se comporta como siempre.
- **Los rebotes:** ocurren al **impactar** y miden la distancia entre la torre y el Espejo en ese momento, no al disparar. Así una torre que dispara de lejos y el enemigo se acerca **sí rebota** si al llegar está cerca. Es coherente con el "castigo a las torres pegadas al camino".
- **Alternativas descartadas:** (a) rebotar al **disparar** según la distancia de ese instante: un tiro que sale de lejos y llega de cerca no rebotaría; (b) que la quemadura también rebote: haría inútil a la Incendiaria contra el Espejo, cuando el diseño dice que es una de sus respuestas.
- **Consecuencia conocida:** el Espejo es muy fuerte contra las torres pegadas al camino con poco alcance (Ráfaga, Eléctrica); es su papel. Con 2,5 casillas de rebote y 2 s de aturdimiento, las de largo alcance (Francotirador, y las de nivel 3 a 3,5 casillas) lo golpean sin problema.

### D-044 · Las torres grandes: el tamaño es un dato y la torre recuerda sus casillas
- **Fecha:** 2026-09-30 · **Estado:** Aceptada · **Decidió:** Lucas (hacer el Mortero 2×2 primero, D-041) y Claude (cómo)
- **Qué:** `TowerData.footprint` (lado en casillas, 1 por defecto). `BuildController` anota **las cuatro casillas** de una torre grande en el registro de ocupadas y la torre guarda cuáles son; vender las libera todas. La torre se coloca en el **centro** del cuadrado y apunta y mide desde ahí. La vista previa se centra en el mouse.
- **Por qué un dato y no una clase aparte:** una torre grande es la misma torre con otro tamaño (constitución D-006: una sola escena). Así la fusión de cuatro torres (B-16 forma A) podrá reusar todo esto sin tocar la ocupación.
- **Por qué el mouse va al centro:** con la esquina arriba a la izquierda, el cuadrado se "escapaba" hacia abajo y a la derecha y costaba apuntar; centrado, lo que se ve es lo que se construye.
- **Por qué reusar las bases:** `base_1`, `base_2` y `base_3` son dibujos vectoriales que escalan sin perder nitidez; hacer tres bases nuevas solo para el Mortero sería trabajo de arte que la fusión ya no necesitaría. Solo se dibuja la torreta y la bomba.
- **Alternativas descartadas:** (a) una escena aparte para las torres grandes: duplica mejorar, vender, aturdir y apuntar; (b) guardar solo la casilla de arriba a la izquierda y calcular el resto al vender: cada consulta "¿está ocupada?" tendría que recorrer todas las torres.
- **Riesgos conocidos:** en los mapas de 20×9 hay pocos lugares con 2×2 libres cerca del camino; el Mortero es de **largo alcance** (5 casillas) justamente para no necesitar estar pegado. Al ser la novena torre, la barra queda más apretada en pantallas chicas (se revisa en T140).

### D-045 · El Mortero es una torre reservada: solo los niveles que la piden la tienen
- **Fecha:** 2026-09-30 · **Estado:** Aceptada · **Decidió:** Lucas ("la torre de 4 no me terminó de convencer, dejarla solo para el nivel 10")
- **Qué:** `TowerData.reserved` y el campo `"torres_extra"` del archivo de nivel (`LevelData.extra_towers`). `Game.available_towers` (lo que ven la barra y las teclas) sale de `tower_types` filtrando las reservadas no habilitadas. El Mortero sigue en `tower_types`, en la Wiki y en los tests.
- **Por qué así y no un "nivel desde el que se desbloquea":** la campaña todavía no tiene desbloqueos de torres; un campo en el nivel es lo más chico que sirve hoy y deja a los mapas de la comunidad habilitar torres reservadas si quieren. Más adelante puede crecer a un sistema de desbloqueos sin cambiar los archivos.
- **Alternativa descartada:** sacar el Mortero del juego hasta el nivel 10: perdería su ficha, sus tests y la prueba de que el 2×2 funciona.
- **Consecuencia:** hasta que exista el nivel 10, el Mortero solo se juega con un mapa que lo habilite. La restricción es de **interfaz**: `BuildController.try_build` no rechaza una torre reservada (los tests y el bot construyen directo).

### D-046 · Sinergias en dos etapas: primero reacciones por estado, después vecinas
- **Fecha:** 2026-09-30 · **Estado:** Aceptada · **Decidió:** Lucas (elegir A y B1 en dos etapas, 8 casillas de vecindad, combos de +25 a 30 %); Claude propuso las opciones y los números
- **Qué:** etapa A (M20): `bonus_vs_slowed_percent` y `bonus_vs_burning_percent` en `TowerLevelData`; el proyectil mira los estados del enemigo **al impactar** y le pasa el daño ya multiplicado. Etapa B1 (M21): pares de torres vecinas, por especificar.
- **Por qué empezar por A:** prueba la idea de "combinar ataques" **barata** (sin interfaz de vecindad ni líneas) usando estados que el juego ya muestra; si los combos no divierten, se descubre antes de construir la parte cara.
- **Por qué el bono va antes de la armadura:** el golpe "vale más" y después la armadura resta lo de siempre (RF-80). Así un bono sobre un daño grande rinde casi entero, y sobre uno chico se lo come la armadura, como debe ser.
- **Por qué los dos porcentajes se suman y no se multiplican:** son fáciles de explicar ("+25 % y +30 % = +55 %") y no se disparan si se agregan más estados.
- **Alternativas descartadas:** (a) bonus para todas las torres: borra la identidad de cada una; (b) un estado nuevo ("mojado", "empapado") para combinar: más reglas que enseñar cuando ya hay dos estados visibles; (c) que el bono dependa de **cuánto** está ralentizado: los números dejarían de poder anunciarse en el panel.
- **Riesgo conocido:** con Hielo y Cañón juntos en el camino, las partidas se vuelven más fáciles en los niveles 1 a 7 (que no se pensaron con esto). Se mide con el bot (T145) y, si hace falta, se baja el bono o se rebalancean oleadas.

### D-047 · El combo primero se lee y se descubre; si falta peso, una regla nueva (no más porcentaje)
- **Fecha:** 2026-10-01 · **Estado:** Aceptada · **Decidió:** Lucas (empezar por que se lea y se descubra, el color según el estado, y "una regla nueva está bien" si después falta peso); Claude investigó y propuso
- **De dónde sale:** Lucas sospechaba que el combo de la etapa A (D-046) quedaba "flojo". Una investigación con capturas de partidas reales y **784 partidas del bot** (copia instrumentada, 8 semillas por caso) encontró tres causas:
  1. **No se lee:** el "¡Combo!" usaba el mismo tamaño, subida y corrimiento que los números de daño y se encimaba con ellos; era del **mismo dorado** que el "+N" del oro (que sale justo cuando el golpe mata); su anillo se confundía con la onda naranja del Cañón; y con los números apagados desaparecía entero.
  2. **Pesa poco porque pasa poco:** los enemigos están ralentizados apenas el **3 a 14 %** del tiempo (un Hielo frena **un** enemigo por segundo), así que el bonus aporta el **1,6 a 7,7 %** del daño total. Con 25/30 % el bot `mix` gana 48 de 56 partidas (43 sin bonus); con **50/60 %**, 51: duplicar el porcentaje **casi no cambia** las partidas (en la mayoría de las semillas terminan igual).
  3. **Nada lo hace descubrir:** solo lo decía el panel de la torre que aprovecha; el Hielo, la Incendiaria, la barra y la Wiki no.
- **Qué:** RF-315 a RF-318. El número de daño del golpe **es** el aviso (más grande, con "!", del color del estado: **celeste** = ralentizado, **naranja** = quemado), "¡Combo de hielo!" / "¡Combo de fuego!" la primera vez en la partida, sin amontonar (0,15 s y 40 px), anillo y sonido aunque los números estén apagados, tope propio; un sonido propio; el combo se dice desde la torre que pone el estado (armado desde los datos) y en la barra; y una marca de "vulnerable" en el enemigo cuando hay en el mapa una torre que lo aprovecha. **Los porcentajes no cambian.**
- **Por qué el color según el estado (y no uno solo para todos los combos):** enseña la **causa** ("celeste = por el hielo") con los mismos colores que el juego ya usa para esos estados (escarcha, llamitas). Lo eligió Lucas.
- **Por qué no dorado:** en el juego el dorado ya significa **oro** (RF-124, el "+N" y la barra de arriba).
- **Por qué no marcar en la vista previa con quién combina:** en la etapa A la ubicación **no importa** (el bot que pone Hielo y Cañón pegados ganó **menos** que el que los reparte: 43 contra 48 de 56, porque amontonarlos pierde cobertura del camino). Una línea entre torres haría creer que tienen que estar juntas, que es justamente la regla de la B1 (vecinas), donde sí se marcará.
- **Si después falta peso:** Lucas aprobó una **regla nueva** en vez de subir porcentajes: el combo frena en seco al enemigo un instante (el "quiebre"). Se especifica, con sus números y una medición del bot, cuando se tome (después de que Lucas lo pruebe a mano).
- **Alternativas descartadas:** (a) subir los porcentajes a 40/50 o 50/60 %: barato, pero el bot muestra que casi no se siente; (b) un "¡Combo!" mejor ubicado pero aparte del número: siguen siendo dos textos por golpe; (c) un color único para todos los combos: más simple de reconocer pero no enseña la causa.
- **Hallazgo de paso (herramientas):** el bot de balance **no era repetible** cuando corren varias copias a la vez: el temblor de pantalla (RF-128) usa `randf` sin semilla fija, y en el nivel 7 eso cambiaba el resultado (8 de 10 corridas perdían en la oleada 11 y 2 en la 18). Parte del "derrota en la 18 → en la 11" de T145 era ese ruido. Se anotó como sugerencia (fijar la semilla en el bot); no cambia el juego.


### D-048 · El modo de pruebas puede empezar en cualquier oleada, con el oro que habría juntado
- **Fecha:** 2026-10-01 · **Estado:** Aceptada (Lucas, 2026-10-01: "dale, hacelo, pero sobre un PR") · **Decidió:** Lucas (aprobó la mejora, que sale del análisis de la skill `godot-test-mode`); Claude propone el cómo
- **Qué:** RF-319 a RF-325: oleada inicial y oro inicial al elegir nivel, cinco velocidades (x0,25 a x4) que se ven en el cartel, cinco atajos de teclado (`F2` a `F4`, `F6` y `F7`) para las acciones más usadas del panel y un informe de estadísticas de la partida.
- **Por qué:** para ver la oleada 18 o mirar el aviso de combo (RF-315 a RF-318) hoy hay que jugar el nivel entero, y la única velocidad extra (x4) vuelve ilegible justo lo que se quiere mirar. La referencia es el modo de pruebas de Former Walker (saltar a cualquier etapa con equipo inicial).
- **Cómo se calcula el oro por defecto:** oro inicial del nivel + recompensas de **todos** los enemigos de las oleadas saltadas (con sus crías, `death_spawn`) + bono de cada una. Es lo que juntaría quien no deja pasar a nadie. **Por qué así y no solo "oro del nivel + bonos":** sin las recompensas, quien salta a la oleada 15 llega con poco oro y no puede defenderla; la prueba no serviría. **Por qué no un número medido con el bot:** el bot es tosco (T145) y su resultado cambia con cada estrategia; la fórmula sale de los datos y se actualiza sola si cambia una recompensa. En T150 se **contrasta** con el bot (oro que le queda + lo que gastó en torres, al terminar la oleada N-1) y las diferencias se escriben tal cual, sin ajustar la fórmula para que coincida.
- **Por qué se empieza sin torres:** restaurar "la defensa que habría armado" exigiría elegir torres y lugares: una decisión de diseño que no es de esta herramienta. Con el oro alcanza para armarla a mano en un minuto (en pausa).
- **Por qué una franja en la selección de nivel y no un cuadro al elegir cada nivel:** es un clic menos (se prueba mucho el mismo nivel). El costo: el máximo de oleadas depende del nivel y no se conoce hasta elegirlo; por eso un valor mayor se ajusta a la última oleada.
- **Por qué esa partida no guarda progreso:** una victoria desde la oleada 6 daría estrellas y récords que no valen. Se trata como el nivel probado desde el editor (RF-217). Con la oleada 1 se guarda como antes.
- **Por qué `F2` a `F4`, `F6` y `F7` (y no `F5`):** `F5` la usa Godot en los cuadros de archivos (`ui_filedialog_refresh`); lo encontró el test que recorre el `InputMap`. Y `1`-`9`, `Esc`, `Espacio`, `P`, `F`, `U` y `S` ya están en uso, y las teclas de función no las usa ningún jugador. Son acciones del `InputMap` creadas solo en el modo de pruebas (el juego normal no las tiene) y un test recorre el `InputMap` para que ninguna choque, hoy y cuando se agregue otra acción.
- **Por qué la velocidad se ve en el cartel:** es lo que más fácil se olvida activado, y el cartel de MODO PRUEBAS ya es lo que ve todo el que usa esta herramienta. Vuelve a x1 al salir (RF-105).
- **Alternativas descartadas:** (a) un deslizador de velocidad: más difícil de repetir y de leer el valor exacto que cinco botones; (b) guardar "puntos de control" de partidas reales para saltar a ellos: serviría para probar con una defensa real, pero es mucho más trabajo y queda como idea; (c) cambiar el juego normal: no, es una herramienta de administración (B-13).
- **Riesgos conocidos:** a x0,25 la cuenta atrás y las animaciones también van lentas (es lo pedido); el oro automático es un **techo** (nadie deja pasar a ningún enemigo), así que probar con él es probar con una defensa algo más rica que la real.
- **Estadísticas (RF-325):** Lucas dijo que sí. Van **al final**, porque son más útiles cuando ya se llega rápido a la oleada que se quiere medir. Se escriben en `user://pruebas_stats.json` con los datos del informe del bot y sus nombres pasados al inglés (`wave`, `lives`, `gold`, `towers`, `result`), para compararlos a ojo o con un script. Una partida **reemplaza** el archivo: es el informe de una prueba, no un historial.

### D-049 · Tres familias visuales, sprites con ocho vistas

**Fecha:** 2026-10-02. **Estado:** aceptada por el pedido de Lucas. **Refs:** RF-326 a RF-328.

Lucas eligió A para el cañón, B para las torretas y C para hielo. Se extiende A al mortero, B a básica/francotirador/fuego/múltiple/ráfaga y C a Tesla. Las imágenes renderizadas se conservan en PNG con alfa; no se vuelven a aproximar con polígonos SVG. Ocho vistas mantienen volumen y luz al apuntar en el juego 2D. La base se separa del mecanismo que gira. El atlas se corta y normaliza mediante una herramienta reproducible de Godot y se conserva una vista de 128×128 para consumidores antiguos. Se descarta rotar una imagen de perspectiva fija, porque haría girar también la vertical y la iluminación. Se conserva la ruta de una sola textura para datos sin atlas. No se cambia el balance.

### D-050 · Monstruos M24: copias de producción de una sola vista, sin espejo, y evoluciones sin integrar

**Fecha:** 2026-10-02. **Estado:** aceptada por el pedido de Lucas. **Refs:** RF-329 a RF-333.

Lucas aprobó diablillo rojo, bestia turquesa, ogro verde y el logo corregido. Los PNG generados son una sola vista con la luz arriba a la izquierda. **Decisión:** (1) se hacen copias de producción de 256×256 con una herramienta reproducible de Godot (las fuentes no se tocan) que recorta el cuerpo, lo escala y apoya los pies siempre a la misma altura; (2) estos enemigos **no se reflejan en espejo** al caminar a la izquierda, porque el espejo movería la luz a la derecha, y se acepta que miren siempre hacia el mismo lado hasta tener vistas propias (campo `flip_when_walking_left`, por enemigo); (3) el menú usa el logo y un tema propio para los botones, sin tocar el tema del resto del juego; (4) las evoluciones **no se integran**: usarlas como atlas de ocho vistas sería inventar vistas que no existen. **Alternativas descartadas:** reflejar igual (la luz quedaría en el lado equivocado); rotar la imagen (gira también la luz y la vertical, como ya se descartó en D-049); fabricar cuatro u ocho vistas con deformaciones (daría un resultado falso); teñir las torres por nivel (el plan M24 pide evitarlo); un tema global para todos los botones (cambiaría pantallas que nadie pidió revisar). **Consecuencia:** el movimiento es solo el bamboleo y el monstruo mira siempre al mismo lado; la siguiente entrega artística necesita vistas laterales izquierda/derecha con la misma luz (plan §6.20).

## D-051 · Texturas M26 sobre el mapa lógico
LevelDecor dibuja los PNG preparados sobre el TileMap existente. MapThemes centraliza los recursos y conserva el fallback a pradera. Se descarta reemplazar el TileSet: sus datos de construcción y navegación no necesitan cambios. Las superficies especiales de leyenda conservan su dibujo actual.

## D-052 · Evoluciones discretas y entrega artística separada
Generar niveles 2 y 3 usando los atlas aprobados como referencia: identidad, ocho vistas y luz fija. Preparar copias normalizadas y muestras antes de integrar; los cinco especiales son conceptos estáticos para revisión, con su función visible en la silueta. No se sustituyen datos de producción con fuentes sin validar.

## D-053 · Atlas opcional por nivel
TowerLevelData contiene un atlas visual opcional; Tower lo elige según stats() con fallback al atlas del tipo. Los especiales siguen el contrato estático M24. Se conservan todas las cifras de balance.

## D-054 · Prototipos aislados para revisar M28
Usar los cinco físicos aprobados y los ciclos M25 existentes, comparar aumentos solo visuales y reducir deformación global. Comparar ventana1920×1080 con y sin cambio de lienzo lógico, porque más resolución por sí sola no agranda las unidades. Evaluar montaje y contacto entre mecanismo y base antes de producir nuevos atlas.

## D-055 · Escala visual, poses reales y encastre C
Lucas aprobó +20 %, ciclos de patas y montaje C de M28. La escala vive en EnemyData y se dibuja con anclaje a los pies, sin modificar size_tiles. EnemyVisual selecciona cuadros por distancia (caminar) o tiempo físico (aleteo), evitando deformaciones de todo el sprite. Se integran los ciclos existentes, sin inventar poses para los nueve estáticos. El montaje C utiliza un asiento fijo nuevo con contacto y mecanismos de ocho vistas; el cañón se rediseña siguiendo el concepto C. El lienzo lógico sigue en1280×720: cambiarlo a1920×1080 dejaría huecos o alteraría coordenadas y balance. Solo la ventana de escritorio crece y se limita al área útil del monitor. Se descartan reflejos que cambian la luz y rotaciones de sprites planos.

## D-056 · Reflejos aditivos sobre las mejoras existentes
Los atlas por nivel ya cambian, pero el brillo pintado es sutil a escala de partida. Añadir un Sprite2D con shader de reflejos localizados sobre los píxeles claros del mecanismo; intensidad por nivel y color por familia. La textura y el cuadro son los de producción, sin recolorear el cuerpo entero ni sumar sombras. El tiempo viene del proceso físico, respetando pausa. Se descarta redibujar todos los atlas para este detalle. Los nueve enemigos sin ciclo quedan registrados, sin inventar animaciones de patas.

## D-057 · Completar nueve ciclos conservando el contrato M29
Generar una hoja independiente por criatura tomando su PNG aprobado como referencia estricta, cuatro direcciones por cuatro fases reales (16cuadros). Empaquetar por conectividad de alfa en Godot, escala constante por especie, pies fila191; calibrar el enmarcado frente a la pose estática para que no se achique al animarse. Integrar con walk_atlas/stride/art_scale existentes, sin otra máquina de estados ni efectos de combate nuevos. Se descartan imágenes reflejadas, deformación global y sustituir habilidades por efectos dibujados.

## D-058 · Renovación rápida de HUD y monitor
2026-10-02, aprobada por Lucas. Reutilizar tema hierro/bronce; barra con borde, pausa y panel agrupados. Hud posee el monitor y DevPanel emite la activación: cerrar el panel no lo oculta. FPS/ms estimados bastan; se descartan métricas adicionales costosas y telemetría remota.

## D-059 · Un tema reutilizable para submenús
2026-10-02, aprobada por Lucas (B-19). Extender el tema existente con deslizadores, casillas y listas desplegables; aplicarlo localmente a submenús y paneles, sin tema global ni cambios de guardados. Conservar el marco dorado del Salón de la Fama y todos los flujos.

## D-060 · APK independientes para instalación local
2026-10-02, pedido por Lucas. Reusar exportación Android sin Gradle, arm64 y feature pruebas solo en variante de administración. Firmar con clave de depuración local para instalación directa, sin publicación en Play Store. iOS requiere macOS/Xcode y firma Apple, no se genera APK ni se promete IPA desde Windows.

## D-061 · Panel compacto con contenido desplazable
2026-10-03, autorizado por Lucas al iniciar el orden de mejoras (B-28). Reutilizar el tema local hierro/bronce y separar métricas, descripción/efectos y acciones. Mantener270 píxeles de ancho y fijar la altura; desplazar solo el detalle para que textos de mods y sinergias no empujen los botones fuera de pantalla. Conservar señales y lógica de Game/BuildController. Se descarta ampliar el ancho o recortar los efectos. El foco de teclado usa el tema existente; no se toma automáticamente al seleccionar con el mouse.

## D-062 · Cierre completo del rango B-20 a B-27
2026-10-03, Lucas aclaró que autoriza completar todo el rango. Implementar B-20/24/25/26/27 y entregar investigación B-21/22/23 conforme a su alcance registrado. Efectos dibujados y shaders sobre arte existente: no inventar ciclos de muerte deformando poses ni regenerar monstruos. Residuo de muerte conserva la pose/silueta antes de disolverse; remaches quedan en la base y no dependen del brillo. Audio original por síntesis con ataque/final suaves y variantes/menu-combate; sin descargas/licencias ajenas. Prototipos de vista quedan fuera del paquete y no autorizan migración ni merge. Esta tanda se verifica y registra como una tarea completa con sus ocho entregables.

## D-063 · Depurar el backlog y separar documentación futura
2026-10-03, decisión de Lucas. Cerrar B-02 y resolver arte futuro mediante detalles específicos. Retirar el bestiario ya hecho de B-15 y descartar búsqueda/enlaces, categoría Niveles e imágenes adicionales. Trasladar lore y documentación de Épocas a B-03; separar Wiki de mods (B-29) y comunidad (B-30), sin duplicar sistemas de B-04 ni renumerar ids anteriores. B-01 conserva la mecánica de Épocas. B-21/22/23 continúan abiertos: los informes M36 son rápidos/preliminares, no decisiones ni diseños definitivos. Se descarta mantener un bloque genérico de mejoras de Wiki o arte permanentemente abierto.

## D-064 · Progresión por fuentes y apoyo antes de desgaste
2026-10-03, Lucas aprueba desarrollo por etapas. Una fuente de avance distinta por nivel1–5, colección genérica persistente más permiso por nivel; Estandarte desde6, admin habilita sin colección. La oleada debe completarse antes de una derrota para conservar el drop; abandonar no conserva. Elegir un portador aleatorio entre enemigos originales garantiza oportunidad si se matan todos, evitando azar sin límite y duplicados por farmear un solo nivel. Se descarta introducir amenazas nuevas en1–5 o agregar ahora niveles8–15 sin diseño/balance. Ladrón periódico con piso10 y Embestidor al final de rectas pasan a siguientes etapas; mecánico reparador después. Vida/destrucción/reconstrucción quedan como alternativa futura, no se mezclan con aturdimiento ni se implementan ahora. Estatua e icono plateado iniciales son vectoriales nativos; no reemplazan arte aprobado existente.

## D-065 · Avances integrados al HUD
2026-10-03, Lucas pide mover avances a la barra superior respetando icono/valor y seguir las etapas pendientes en feature/avances-estandarte. Se retira el cartel sobre el mapa; estado en ayuda del icono. No cambia la colección ni los primeros cinco niveles. Ramas nuevas siempre feature/, por pedido explícito de Lucas.

## D-066 · Efecto económico por señal y grupos opcionales
Lucas autorizó continuar las etapas, 2026-10-03. Enemy mide tiempo y emite solicitud; Game aplica LevelSession.steal, sin acceso del enemigo a economía global. Probabilidad por grupo y límite por EnemyData permiten nuevos encuentros sin codificar ids. No cambia el guardado ni se reemplazan enemigos existentes. Robo de un monto fijo al escapar descartado según el pedido. Balance6/7 de prueba; intensidad8/9 y diseño10–15 quedan para su creación.


## D-067 · Carga por geometría y desgaste sin destrucción
Lucas aprobó el extremo de la recta y la cercanía al camino. ChargeRules fusiona puntos colineales del recorrido; Enemy acumula preparación solo en esa recta y evalúa sus extremos al cruzarlos. WearRules conserva lógica pura; límite en BalanceConfig y cifras del impacto en EnemyData. Torres mantienen inversión/huella y se pueden reparar en T186. Alternativa futura registrada: vida/destrucción, reparación pagada, precios de reconstrucción, interfaz económica y rebalanceo; no activada en esta etapa.


## D-068 · Reparación automática y no acumulable
Lucas autorizó desgaste reparable y el rol del Mecánico. Tower consulta fuentes activas dentro de radio; repara con la mayor tasa en tiempo físico, sin trabajo global ni referencias persistentes. Tasas2/3/4 en TowerLevelData; no crea nueva economía, botones ni monedas. El daño del propio Mecánico reduce prestaciones para que el Embestidor tenga efecto real en toda torre; otro Mecánico puede restaurarlo. La alternativa de economía/reparación manual/destrucción queda anotada en D-067 y fuera de esta etapa. Costos actuales se mantienen como base para laboratorio6/7.


## D-069 · Lista acotada y selección rápida en Pruebas
Lucas, 2026-10-04, aprobó corregir recorte y sumar rueda conservando clic. Se mantiene OptionButton y PopupMenu nativo con máximo320 píxeles lógicos y scroll, fondo opaco y hover sin sombra exterior; no se reemplaza por otro sistema de listas. gui_input recibe la rueda solo sobre el selector, limita índice y consume el evento. B-31 registra los cuatro rediseños pedidos; usar Curandero como base de Embestidor se evaluará con muestras, no cambia arte en esta tarea.


## D-070 · Producción B-31 por familias de silueta
2026-10-04, autorizado por Lucas (“Dale avanza”). Embestidor toma anatomía del antiguo Curandero, cambia bulbo por armadura/frente de impacto; no se intercambian archivos sin adaptar identidad. Curandero nuevo erguido, con semilla medicinal en herramienta. Ciclos nativos 4×4 por distancia, sin deformaciones para fingir animación; Ladrón encapuchado con bolsa y Mecánico fijo renderizado sobre bases existentes. Generación integrada con imagegen, fuentes intactas y empaquetado en Godot; no cambia balance. B-31 sigue pendiente de revisión visual de Lucas antes de arte definitivo.


## D-071 · Aprobación visual B31 y entrega multiplataforma
2026-10-04, Lucas: “Excelente los apruebo. Podes generarme los dos exe y las apk?”. Aprueba los cuatro diseños M43, cierra B31 y autoriza generar Windows normal/pruebas y Android normal/pruebas con presets existentes. APK debug para instalación directa, con paquetes separados; comprobar integridad/firma y distinguir verificación estática de prueba física.

## D-072 · Laboratorio de balance6/7 con mejoras y ubicación
2026-10-04, Lucas autorizó avanzar con comparación de compra de Mecánico, colocación, mejoras y frecuencia de especiales. Comparar semillas iguales y estrategias explícitas antes de rebalancear. Variantes de frecuencia se aplican solo en memoria: evitar alterar niveles1–5 y preservar incertidumbre humana. La falta de impactos en bot no prueba falta de utilidad reparadora; medir también exposición/colocación cerca de extremos de rectas.

**D072, hallazgo del laboratorio:** pasos0.1s dejan residuos≈1e-14 en desgaste y el guard is_equal_approx impedía asignar0. Corregir terminal sin introducir umbral de balance: aplicar is_zero_approx y permitir transición positiva→0 aunque la variación sea aproximada. Verificar señal/tasa e indicador.

**D072, reproducibilidad:** fijar el RNG global antes de instanciar Game además del spawner (D047). Descartar exploraciones sin esa condición. Usar física60Hz y APPDATA independiente; comparar controles de misma semilla y repetir un caso. Las ablaciones modifican también recompensas/tiempos y no demuestran causalidad aislada. DPS nominal es proxy de ubicación, no potencia total.

**D072, conclusión:** conservar costos/aura/tasas y frecuencia6/7.38 corridas reproducibles más repetición idéntica. Nivel6 con mejoras termina20 vidas en tres semillas; Mecánico temprano pierde con semilla42. En7, apoyo tardío por cantidad con mejoras termina18–19 frente a7–10 sin apoyo en esos perfiles. Presión reforzada permite impactos y reparación natural, pero cambia recompensas/compras y no tiene efecto monotónico en vidas: no adoptar esa frecuencia automáticamente. Diseñar8/9 con posiciones expuestas y margen económico. B22 permanece abierto; balance humano pendiente. Evidencia completa art/balance-m44.

## D-073 · Producción de campaña8/9
2026-10-04. Lucas autoriza continuar8/9 y excluye regenerar APK/EXE. Respetar debut Guardián8/Curandero9 ya aprobado en D041; encuentros después de preparación, separados antes de combinarse.8 concentra enseñanza en una entrada;9 combina dos entradas y auras. Reutilizar sistemas/assets actuales y mantener datos1–7/globales. El Mecánico sigue opcional, con permiso8/9 y cinco avances persistentes. Ajustar solo mapas/oleadas/economía local si las comparaciones lo justifican; no extrapolar frecuencia reforzada M44 como receta.

**D073, compatibilidad:** el antiguo último nivel no guardaba desbloqueo del siguiente inexistente. GameFlow consulta victoria del nivel anterior además de la marca explícita. Inferencia solo de acceso, sin migración ni escritura del guardado y sin adelantar más de una posición.

**D073, calibración:** exploración22% terminó con20 vidas en8/9.40% vuelve8 demasiado exigente para el perfil de apoyo: primera versión final8=32%,9=40%. El bot se amplía solo en el laboratorio para considerar cobertura aérea al mejorar; conserva controles anteriores. Un encuentro con la oleada8 oficial, torre expuesta y apoyo legal demuestra40 puntos recibidos/reparados sin forzar el efecto; la ubicación por daño del bot puede no cubrir extremos. No imponer compra del apoyo como condición de victoria ni extrapolar ese encuentro mínimo a balance humano.

**D073, resultado:**24 corridas finales más repetición idéntica;8 ganador en todos los perfiles,9 con control variado gana11 vidas y compra tardía por daño8 en tres semillas. La heurística de mejoras puede perder; no es optimización ni prueba humana. Oleada8 oficial con defensa mínima expuesta causa/repara40 puntos en ambos mapas, sin forzar efectos. Configuración32%/40% aceptada como primera versión automatizada, pendiente validación jugando. No crear10–15 ni regenerar paquetes en esta tarea.

## D-074 · Estudio de vista B-21 v2: método y recomendación
2026-10-06. **Estado: recomendación de Claude, decisión pendiente de Lucas.** Lucas pidió revisar B-21 con un análisis y pruebas nuevos, y considerar también no aplicarlo. El estudio de M36 no alcanzaba para decidir: sus muestras no tenían monstruos, HUD ni vista previa, la "oblicua" era un paralelogramo y la "3D" un plano girado en diagonal, y los costos no se habían medido.

**D074, método:** las cuatro vistas se arman sobre la partida real (`game.tscn`), con la misma escena, y solo cambia la presentación. A es la actual. B es el relieve dibujado en la misma cuadrícula, con orden por profundidad. C suma una cámara Camera2D con zoom (1; 0,8) y endereza lo que está de pie. D es una maqueta 3D con la lógica 2D oculta copiada en cada cuadro. Se mide tamaño de casilla, superficie, 615 clics de ida y vuelta y rendimiento con la carga de P7 en tres rondas, con un control que oculta los actores 2D. Cada vista además se puede jugar. El relieve se mide también "horneado" en una textura, porque así sería en producción.

**D074, recomendación:** no cambiar la proyección. Si se quiere más profundidad, B por etapas: (1) orden por profundidad y decoración como objetos, con capa superior para barras, coronas e íconos; (2) relieve horneado en la Pradera; (3) los otros temas y los suelos de la leyenda. Así cuesta lo mismo que A (92 contra 92 FPS) y no rompe mapas, clics ni guardados.
- **C (oblicua):** queda condicionada a que Lucas la prefiera. Cuesta B más 5 a 8 días, achica la casilla a 64 × 51 px y deja el tablero en el 80 % del área. Va en un PR *breaking change*.
- **D (3D real):** descartada para este juego. Son 4 a 8 semanas de una capa de presentación nueva, la casilla del fondo baja a 53 × 38 px, el tablero ocupa el 66 % y el celular es incierto. Su número de rendimiento no es comparable: omite casi todos los detalles por enemigo.
- **A (no cambiar):** es una alternativa válida que libera tiempo para B-22.

Nada de esto se integra sin la elección de Lucas. Evidencia en `art/b21-vista/`.

## D-075 · El 3D va a una segunda entrega: Monsters & Canons 3D
2026-10-07, **decisión de Lucas.** Después de ver el análisis v2 de B-21, la maqueta 3D le pareció la mejor, pero exige adaptar o rehacer los dibujos y repensar el espacio: en 3D no tiene sentido un mapa en forma de laberinto plano. Por eso el 3D no se integra en la V1 y pasa a una segunda entrega, *Monsters & Canons 3D*, que conserva lo de la V1 y sirve de campo de pruebas antes de una eventual *Monsters & Canons 2*. Esa segunda entrega tendrá dos desarrollos, PC (preferido) y celular (Lucas es desarrollador mobile), y cámara no fija. **Antes de empezarla se termina todo lo pendiente de la V1**, que tampoco tiene que ser perfecta: también es campo de pruebas.

**D075, alternativas descartadas:**
- **Convertir la V1 al 3D:** son 4 a 8 semanas de una presentación nueva sobre mapas pensados para 2D, y se pierde legibilidad en el celular.
- **Adoptar el relieve (B) o la oblicua (C) en la V1 como sustituto del 3D:** no conforma la sensación buscada.
- **Planificar ya M&C 2:** es demasiado lejano.

**D075, propuestas de Claude, para que Lucas las confirme ítem por ítem:**
- Un solo proyecto con dos productos (PC y celular) en lugar de dos proyectos.
- Cámara de estratega con giro de ±30° mientras se usen los dibujos actuales; el giro de 360° pide modelos (prueba de cámara de T194).
- Arte por etapas: terreno y decoración, después torres (rígidas, fáciles en 3D) y por último monstruos.
- Escribir el lore en la V1 (B-03).
- Probar en 2D la colina de B-08 y los puentes de B-09.
- Cerrar la V1 en un orden en el que lo que cambia el balance va antes de los niveles 10–15.

La etapa 1 del relieve (orden por profundidad) queda como opcional en la V1. Documento: `specs/06-monsters-canons-3d.md`.

## D-076 · Épocas pasa al otro juego y la V1 se regala
2026-10-07, **decisión de Lucas.**
- **Épocas (B-01)**, con sus imperios reales, torres y monstruos por época, **no se hace en la V1**: pasa al backlog de *Monsters & Canons 3D* o de *M&C 2* (`specs/06-monsters-canons-3d.md` §15, entrada 3D-01). Viaja con todo lo ya decidido: es un modo aparte, con imperios reales representados con respeto.
- **Los modos (B-05)** se prueban en chico en la V1, unificados con el gestor de mapas.
- **La V1 se va a regalar.** Por eso Lucas propone llevar el modo de pruebas a Opciones y unificar ejecutables y APK (B-13).
- **Estado de la V1:** Lucas informó que ya probó la APK en su celular. El lore (B-03) lo está trabajando con otro agente.

**D076, alternativas descartadas:**
- Hacer Épocas completo en la V1: es casi un juego nuevo.
- Hacer en la V1 una rebanada de Épocas: Lucas prefiere probar los modos con algo más chico.

**Pendiente:** el diseño de la prueba de modos y del modo de pruebas en Opciones son propuestas de Claude; no se implementan hasta el OK de Lucas.

## D-077 · Modo de pruebas en Opciones, una sola app y licencia GPL
- **Fecha:** 2026-10-07 · **Estado:** Aceptada · **Decidió:** Lucas (qué) / Claude (cómo)
- **Qué:**
  - El modo de pruebas se activa desde Opciones en el menú principal, con confirmación, y se desactiva desde el mismo lugar (RF-383, RF-384).
  - El juego siempre arranca normal; `--pruebas` al iniciar se conserva para desarrollo (RF-385).
  - Un solo ejecutable o APK por plataforma (RF-386).
  - Licencia GPL-3.0-or-later (RF-387).
  - Reemplaza la parte "ejecutable aparte" de D-028. Se mantiene el guardado aparte, que es lo que protege el progreso y los récords reales.
- **Por qué:**
  - El juego se regala y es de un solo jugador: esconder las herramientas no protege nada (D-028 ya lo decía) y duplicaba exportaciones, presets y paquetes de Android.
  - Arrancar siempre normal evita que alguien abra el juego, vea el guardado de pruebas y crea que perdió su progreso.
  - La sección no aparece en la pausa para no cambiar de guardado en medio de una partida.
- **Licencia:**
  - Lucas pidió "tipo GNU 3.0". Se usa "versión 3 o posterior", que es el aviso que recomienda la FSF; si se prefiere "solo versión 3", es un cambio de una línea.
  - Cubre todo lo propio del proyecto. Lucas tiene los derechos de su obra, así que podría relicenciarla más adelante.
  - Componentes de terceros: el motor **Godot** es MIT y su aviso tiene que acompañar a los ejecutables (va en la Wiki); **GUT** es MIT y solo se usa en desarrollo (se excluye de las exportaciones).
  - **Consecuencia:** quien reparte ejecutables bajo GPL tiene que ofrecer también el código fuente. El repositorio de GitHub hoy es privado, así que antes de publicar hay que hacerlo público o adjuntar el código.
- **Alternativas descartadas:**
  - Recordar el modo de pruebas entre sesiones: confunde, porque parece que se perdió el progreso.
  - Combinación secreta de teclas: ya descartada en D-028.
  - Licencias permisivas (MIT, Apache): Lucas eligió GPL.
  - Separar arte y sonido con Creative Commons: suma complejidad sin pedido.

## D-078 · Modos como paquetes de datos unificados con el gestor de mapas
- **Fecha:** 2026-10-07 · **Estado:** Aceptada, hecha en T197 · **Decidió:** Lucas (prueba chica de modos, unificada con el gestor de mapas) / Claude (diseño)
- **Qué:** un modo es una carpeta con `modo.json` y mapas JSON; los oficiales en `data/modos/` y los propios en `user://modos/`. La selección de nivel muestra Campaña, modos oficiales, Comunidad y modos propios. El progreso va por modo, y el editor puede guardar mapas dentro de un modo propio. El modo oficial de prueba es "Asedio" (RF-388 a RF-392), con vida 115 % según el bot (T197).
- **Por qué:**
  - Un modo y un mapa de la comunidad son el mismo concepto en distinto tamaño, así que comparten carga, validación, progreso y editor.
  - Asedio no necesita arte ni reglas nuevas y cubre los niveles difíciles de B-10.
  - El formato sirve después para los mods completos (B-04) y para Épocas en el otro juego (3D-01).
- **Alternativas descartadas:**
  - Modos como una lista más en `campaign.json`: no une con la comunidad ni con el editor.
  - Modos con torres y monstruos propios desde ya: eso es B-04 y agranda la prueba.

**D078, ajustes de T197:**
- **Mapas reusados:** un mapa de un modo se busca primero en su carpeta y después entre los niveles oficiales, así Asedio no copia los nueve niveles.
- **Editor:** "Guardar" no cambió (así siguen valiendo sus tests y la costumbre); el destino se elige con la acción nueva "En un modo…".
- **Balance de Asedio, con el bot `mix`:**
  - Con vida 150 % y oro 80 % perdía en la oleada 4 de los mapas 1 a 3; con 125 % y el mismo oro también perdía temprano. Con reglas neutras da exactamente lo mismo que la campaña, oleada por oleada, así que el camino del modo está bien.
  - Valor elegido: **vida 115 %, el mismo oro**. Gana los mapas 1, 3 y 5 con 3, 6 y 4 vidas; en la campaña gana 8 de 9.
  - Es un modo claramente más difícil. Este bot es simple, así que hace falta una prueba jugando; 110 % es la alternativa si resulta demasiado.
- **Limitación conocida:** con más de dos modos propios, las solapas no entran en la fila de 1280 px.

**Revisada por D-095 (T256, 2026-10-10):** el esquema del modo gana una tabla opcional de porcentajes de vida por mapa y Asedio pasa a los 15 mapas. Lo de arriba (nueve niveles, 115 % uniforme) **queda como historial** de T197.

## D-079 · Torres por mapa: lista de las que se ofrecen
- **Fecha:** 2026-10-08 · **Estado:** Aceptada, hecha en T203 · **Decidió:** Lucas (Q-29 y Q-30 del cuestionario 09) / Claude (formato)
- **Qué:** el nivel gana el campo opcional `"torres"` con la lista de las torres que ofrece; la tarjeta de la selección muestra sus íconos y marca "Nueva" donde una torre debuta. Con un modo, vale la intersección. Detalle en RF-393 a RF-397.
- **Por qué:**
  - El 07 §4 dice que la rotación de torres va **por datos del mapa** y que **no hay pantalla de mazo**: el jugador no arma nada, el mapa decide.
  - Una lista de las que **se ofrecen** se lee de un vistazo (qué hay en este mapa) y se escribe igual que `"torres"` de los modos (RF-388), así que el formato y la validación se copian.
  - Sin el campo todo queda como hoy: los 9 niveles actuales no cambian.
  - "Nueva" se calcula desde los datos y no se guarda, así no hay nada que migrar ni que se desincronice.
- **Alternativas descartadas:**
  - Una lista de torres **a quitar** (`"sin_torres"`): hay que saber cuáles son las comunes para entender qué queda, y si mañana se suma una torre común, entra sola en todos los mapas sin que nadie lo decida.
  - Una pantalla de mazo antes del nivel: el 07 §4 la descarta.
  - Guardar en el guardado qué torres "ya vio" el jugador: complica el guardado y deja de ser un dato del contenido.

## D-080 · Removibles y puntos de extracción: se declaran en la leyenda del mapa
- **Fecha:** 2026-10-08 · **Estado:** Aceptada en la spec (RF-398 a RF-403), a la espera del OK de Lucas (G3) · **Decidió:** Lucas (Q-09, Q-17, Q-19, Q-31 y Q-38 del cuestionario 09) / Claude (formato)
- **Qué:** un removible o un punto de extracción es una **letra de la leyenda** del mapa (RF-262) que lleva `"removible"` o `"extraccion"` con su `clase`. Los números de cada clase (costo, tiempo, recursos, probabilidad, producción, reserva) están en `data/obstaculos.json` y la letra puede sobrescribirlos. Intacto es una casilla bloqueada, despejado es pasto construible, y **nunca es camino**.
- **Por qué:**
  - La leyenda ya es el lugar donde un mapa dice "esta letra se dibuja así y se construye o no" (RF-262 a RF-265). Extenderla sirve al editor, a la comunidad y a los modos sin formato nuevo (Q-31), y mantiene el principio de que un mapa es solo datos (RF-204).
  - **Por clase, en datos** (Q-09): lo pidió Lucas, y es P2 (los números no van en el código). Que la letra pueda sobrescribir un valor deja ajustar un mapa sin tocar la clase.
  - Que **nunca sea camino** (RF-264, Q-17) deja intactos los recorridos, el cálculo de RF-202 y el bot: despejar solo abre casillas laterales. No hay atajos.
  - `dibujo` opcional evita que el mapa se contradiga (una `clase: roca` con `dibujo: arbol`).
- **Alternativas descartadas:**
  - **Un campo aparte** (`"obstaculos": [{"fila": 2, "columna": 5, …}]`): hay que mantenerlo sincronizado con el mapa de letras y el editor tendría que pintar en dos lugares.
  - **Un solo archivo de datos sin sobrescritura**: obliga a clases nuevas para cada ajuste de un mapa.
  - **Subir el tope de 10 letras ya**: no hace falta todavía; se decide en la tarea del nivel que se pase (punto 6 de "Para revisar en G3").
  - **Que despejar vuelva la casilla camino**: abre atajos y rutas dinámicas, que la V1 no incluye (07 §5).

## D-081 · Demolición directa: se cobra al ordenar, tarda en tiempo de juego, una a la vez
- **Fecha:** 2026-10-08 · **Estado:** Aceptada en la spec (RF-404 a RF-410), a la espera del OK de Lucas (G3) · **Decidió:** Lucas (Q-09 a Q-12 y Q-14 a Q-17, 2026-10-08) / Claude (detalle)
- **Qué:** tocar un removible abre un panel con costo, tiempo y recompensa; **Demoler** cobra el oro y empieza un trabajo que dura segundos de juego (pausa y velocidad respetadas). Hay uno solo a la vez y sin cola. Se puede cancelar con reembolso total. Al terminar se despeja la casilla y se entrega la recompensa **una sola vez**. Al terminar la oleada sigue; al terminar la partida se pierde.
- **Por qué:**
  - **Se cobra al ordenar** (Q-11): así nadie se queda sin oro a mitad de un trabajo, y cancelar devuelve todo; como la recompensa llega recién al final, no hay ganancia posible cancelando.
  - **El trabajo tarda tiempo de juego** (07 §5): la demolición es una **decisión de inversión** (oro ahora, casilla útil después), no un clic instantáneo. Tiene que respetar pausa y velocidad para no ser trampa ni frustrante, igual que el reloj del Ladrón (RF-363).
  - **Una sola a la vez y sin cola** (Q-15): lo acordado en el 07 y lo más simple; el panel dice por qué no se puede.
  - **Tocar el objeto** (Q-16) reusa la selección de torres, sin gestos nuevos (§11). Los removibles se marcan para no confundirlos con lo permanente.
  - **Solo se pierde al terminar la partida** (Q-14), porque se demuele en preparación y en las oleadas.
  - No es una "habilidad activa del jugador" (§11 la excluye): es una compra con espera, como construir.
- **Alternativas descartadas:**
  - **Cobrar al terminar:** se puede quedar sin oro a mitad de trabajo y hay que definir qué pasa.
  - **Cancelar con reembolso parcial o nulo:** castiga el error y complica; con el total no hay ganancia.
  - **Cola de órdenes o varias demoliciones a la vez:** más reglas y más interfaz sin pedido.
  - **Demolición instantánea:** no sería una decisión de inversión.
  - **Entregar la recompensa al ordenar:** sería ganancia al cancelar.

## D-082 · Demoledora: una compra global, sin venta, baja precio y un poco el tiempo
- **Fecha:** 2026-10-08 · **Estado:** Aceptada en la spec (RF-411 a RF-414), a la espera del OK de Lucas (G3); el valor del tiempo es provisional · **Decidió:** Lucas (Q-08, Q-10 ✎ y Q-13) / Claude (fórmulas)
- **Qué:** si el nivel dice `"demoledora": true`, el HUD tiene un botón "Infraestructura" donde se compra la máquina una vez (**180 de oro**). Desde ahí, cada demolición cuesta el 10 % (mínimo 5) y tarda el 80 % del tiempo. No se vende.
- **Por qué:**
  - **Botón global, no estructura** (Q-08): el descuento ya está acordado como global (07 §5), así que no tiene sentido que ocupe una casilla; evita construir un objeto más con vida, estado y arte propios.
  - **Sin venta** (Q-13): comprarla y venderla sería una forma de ganar plata.
  - **Precio 3 × una roca** (Q-13, 07 §5): convierte la decisión en un cálculo de amortización. Con los valores iniciales se paga sola desde 4 rocas, 6 árboles o 3 escombros (RF-414).
  - **También baja el tiempo** (Q-10 ✎): Lucas lo cambió respecto de la recomendación ("solo baja el precio"). Lo que no se pudo cerrar es **cuánto**: Lucas pidió fijarlo "con el bot", y como la demolición no existe, el bot no puede medirla. Se dejó **80 %** como valor provisional en datos y se revisa en T214 y T223. *Anotado como pendiente en "Para revisar en G3".*
  - **Un trabajo ya ordenado conserva su precio y su tiempo**: es más simple y justo; la diferencia no se reembolsa.
- **Alternativas descartadas:**
  - **Máquina como estructura en una casilla:** ocupa lugar, hay que dibujarla y animarla (07 pide que se vea el trabajo solo sobre el objeto) y no cambia el descuento.
  - **Descuento por radio local:** el 07 lo descarta.
  - **Máquina vendible con reembolso parcial:** abre ganancias y casos borde sin pedido.
  - **Que baje solo el precio (la recomendación original):** Lucas pidió que baje también el tiempo.

## D-083 · Recursos locales: un solo tipo, sin guardar, con drop al azar con semilla y torres que cuestan recursos
- **Fecha:** 2026-10-08 · **Estado:** Aceptada en la spec (RF-415 a RF-421 y RF-432 a RF-433), a la espera del OK de Lucas (G3); los números son iniciales · **Decidió:** Lucas (Q-18 ✎, Q-21 ✎, Q-22, Q-23, Q-24 y Q-07) / Claude (detalle)
- **Qué:**
  - Un recurso genérico, **local** a la partida (en `LevelSession`), que no se guarda ni da puntaje. El contador solo se ve en mapas **con fuentes**.
  - Los removibles entregan 1 recurso **con una probabilidad por clase** (50 % inicial), sorteada **al empezar la partida** con una semilla que el bot y los tests fijan. Es la única excepción a "sin sorteos".
  - `TowerData.resource_cost` (el **Mortero**, 300 + 3, debuta en el nivel 9) y `alt_gold_cost` / `alt_resource_cost` (el **Francotirador**: 150 de oro o 120 + 1 recurso). Mejorar no cuesta recursos y vender devuelve el 70 % redondeado hacia abajo.
  - **Regla de oro:** todo mapa de la campaña con recursos se gana con la estrategia `sin_recursos` (4 de 5 semillas).
- **Por qué:**
  - **Local y sin guardar** (07 §7, Q-24): evita acumular recursos varios niveles y una economía persistente.
  - **Desde el nivel 7 y al azar** (Q-18 ✎): Lucas quiso que la mecánica empiece antes del 10. Para que los recursos "tengan uso donde aparecen" (plan 08 §2.2), el Francotirador gana una forma de pago chica con recurso, y el Mortero ya cuesta recursos desde el 9.
  - **Sorteo fijado al empezar, no al terminar:** el resultado no depende del orden de demolición ni de cancelar y reordenar (nadie puede "tirar de nuevo"), y el bot compara estrategias sobre **la misma** partida. El jugador no ve el resultado hasta terminar, así que sigue habiendo sorpresa.
  - **Contador solo con fuentes:** con "torres que cuestan recursos" como criterio, aparecería en los niveles 1 a 6 por el Francotirador, donde no hay forma de conseguir recursos.
  - **Dos formas de pago a la vez** (Q-21 ✎): la de oro cuesta lo mismo que hoy, así que el Francotirador y los niveles 1 a 6 no cambian, y nunca es indispensable.
  - **Mejorar no cuesta recursos** (Q-22): menos reglas. **Vender devuelve con el mismo %** (Q-23): comprar y vender no da ganancia.
  - **Regla de oro** (07 §7, Q-07): es lo que garantiza que los recursos son "una estrategia más" y no un requisito encubierto; se mide con el bot y después con las partidas de Lucas.
- **Alternativas descartadas:**
  - **Sortear al terminar cada demolición:** depende del orden y de las cancelaciones, y el bot no compara bien las estrategias.
  - **Una semilla escrita en el archivo del mapa:** el resultado sería siempre el mismo y desaparecería el azar que pidió Lucas (punto 2 de "Para revisar en G3").
  - **Recursos con costo en las mejoras** (Q-22) y **que sobrantes den puntaje** (Q-24): más reglas, y el puntaje cambiaría.
  - **Varias monedas** (madera, piedra): el 07 pide un recurso genérico.
  - **Que el recurso empiece en el 10** (la recomendación original): Lucas lo adelantó al 7.
  - **Que el mapa decida si "usa recursos" con una bandera propia:** se deduce de las fuentes, sin otro campo que mantener.

## D-084 · Extracción finita: se habilita con oro y produce al completar oleadas hasta agotar la reserva
- **Fecha:** 2026-10-08 · **Estado:** Aceptada en la spec (RF-422 a RF-424), a la espera del OK de Lucas (G3) · **Decidió:** Lucas (Q-19 y Q-20) / Claude (detalle)
- **Qué:** una mina o un bosque explotable se habilita pagando **100 de oro** tocándolo como un removible, produce **2 recursos por oleada completada** hasta agotar una **reserva de 8**, y no produce por esperar. No hay límite de puntos activos. Mina y bosque funcionan igual; cambia el dibujo.
- **Por qué:**
  - **Pagar oro para habilitar** (07 §6): la extracción es una **inversión** que hay que recuperar con las oleadas.
  - **Solo por oleada completada** (07 §6): evita generar recursos esperando y repitiendo; la **reserva finita** evita que la economía crezca sin tope.
  - **Sin límite de puntos** (Q-20): lo limita el oro; es lo más simple.
  - **Que cuente la oleada en curso:** habilitar en medio de una oleada ya aprovecha su final; no se pidió algo más estricto y cuesta menos explicarlo ("produce cada oleada que se completa mientras está activa").
  - **No la abarata la demoledora:** no es una demolición.
  - Con los valores iniciales, 100 de oro compran 8 recursos; si **no se recupera** frente al valor de lo que se compra con ellos, es un dato para el balance (T214), no un error de la regla.
- **Alternativas descartadas:**
  - **Producción por tiempo:** premia esperar y deja de ser una decisión.
  - **Límite de puntos activos o de extracción simultánea:** más reglas, y el oro ya lo limita.
  - **Reserva infinita o que se recupera:** rompe "finito" (07 §6).
  - **Que la producción empiece con la oleada siguiente:** más estricta pero más difícil de explicar (punto 5 de "Para revisar en G3").

## D-085 · Colecciones por tecnología: varias en `progression.json`, con pieza en una ruina
- **Fecha:** 2026-10-08 · **Estado:** Aceptada en la spec (RF-425 a RF-431), a la espera del OK de Lucas (G3) · **Decidió:** Lucas (Q-25 a Q-27 y Q-31) / Claude (formato)
- **Qué:** `progression.json` admite **varias colecciones**; cada una dice cuántas piezas necesita y qué niveles son su fuente. La nueva, `disruptor`, tiene 3 piezas fijas, una en una ruina de los niveles **8, 9 y 10**. Una pieza se **recoge** al terminar la demolición de la ruina y se **confirma** como los avances actuales (RF-359). Una ruina ya recuperada da 1 recurso si el mapa tiene recursos. **Solo en la campaña.**
- **Por qué:**
  - **Mismas reglas que los avances de hoy** (Q-26): una sola idea de "recogido, pendiente y confirmado" para el jugador, y el código de M37 se reutiliza.
  - **Guardado igual que hoy:** la pieza es el id del nivel dentro de la lista de su colección. No cambia la versión del guardado, un guardado viejo carga igual, y una versión anterior del juego que lea uno nuevo ignora la colección que no conoce (aunque al volver a guardar la descartaría).
  - **`technology` queda idéntica**: el `origen` por omisión es `"portador"`, y los tests de M37 y M38 siguen valiendo sin tocarlos.
  - **Pieza fija y garantizada, sin sorteos** (Q-27, 07 §8): nadie tiene que repetir un mapa por suerte; la identidad única evita duplicados por repetir la ruina.
  - **Solo campaña** (Q-31, RF-358): los mapas de la comunidad o un editor no pueden "fabricar" piezas.
  - **La ruina ya recuperada da 1 recurso** (Q-27) para que repetir un mapa tenga algún sentido sin dar piezas repetidas.
- **Alternativas descartadas:**
  - **Una pieza por enemigo portador** (como los 5 avances): no sirve para una ruina que se demuele.
  - **Piezas sorteadas** o un 2.º hallazgo por ruina: lo descarta Q-27.
  - **Un guardado nuevo con versión 2:** migraciones y riesgo sin necesidad.
  - **Que la comunidad pueda dar piezas:** se podrían fabricar.
  - **Un id global distinto del nivel:** hoy una pieza por colección y nivel alcanza (RF-426); si hiciera falta más de una, se cambia con una `D` nueva.

## D-086 · Disruptora: una torre de pulso que apaga el aura de los emisores, no una segunda Eléctrica
- **Fecha:** 2026-10-08 · **Estado:** Aceptada en la spec (RF-438 a RF-452), a la espera de que Lucas revise los puntos de "Para revisar" de M51 · **Decidió:** Lucas (Q-33 y 07 §9) / Claude (detalle)
- **Qué:** la Disruptora (bobina Tesla, pedido de Lucas) emite cada 4 s un **pulso** en un radio de 2,5 casillas (3 y 3,5 al mejorar). Los enemigos **con aura** (Guardián, Curandero y cualquiera con `has_aura()`) que el pulso alcanza **no emiten su aura** durante 2,5 s (3 y 3,5 al mejorar). Todos los alcanzados reciben 5 de daño. Cuesta 130 de oro + 2 recursos y pide la colección `disruptor`. **Solo apaga auras:** ninguna otra habilidad enemiga.
- **Por qué:**
  - **Suprimir al que emite** (y no cortar el efecto en el que lo recibe): el aura ya tiene una vida corta (0,35 s, D-042), así que dejar de emitir la apaga **en menos de medio segundo** sin tocar el código de los receptores, y sigue la frase de Lucas en Q-33 ("pierden su aura 2,5 s"). Es un estado más del enemigo, como la ralentización o la quemadura, y se muestra igual (RF-449).
  - **Es otra cosa que la Eléctrica** (la torre con la que más se parece por el aspecto de bobina): la **Eléctrica** pega fuerte a varios con un rayo y es la respuesta al **grupo**; la **Disruptora** casi no daña (≈13 % del daño por segundo de la Eléctrica de nivel 1) y es la respuesta a **la ayuda** que dan el Guardián y el Curandero. Sin ella, la contramedida era "matarlos primero" (D-041); con ella hay una segunda, que además **combina** con el resto (el Mecánico la acelera, el Hielo y el Cañón rematan). No hay forma de que la Disruptora reemplace a la Eléctrica ni al revés.
  - **Frente al Aislador** (relegado en 07 §9): el 07 solo lo llama "defensivo preventivo" y dice que Lucas lo encontró parecido al Disruptor; **no tiene reglas escritas**. Se lo dejó de lado para no tener dos torres que hacen casi lo mismo, y la Disruptora es la que quedó con reglas concretas (Q-33): actúa **sobre los enemigos con aura, durante la oleada** y se paga con una colección. No se comparan más detalles porque no hay de dónde sacarlos.
  - **Un ritmo con huecos a propósito** (cobertura 62,5 % a 87,5 %): una torre que apaga un aura **para siempre** haría inútiles al Guardián y al Curandero, y los niveles que los usan perderían sentido. Cubrirlo todo pide invertir (nivel 3 + Mecánico o dos Disruptoras, RF-445).
  - **Daño bajo a todos** (Q-33): el pulso no es un efecto sin cuerpo; el daño es tan chico que no compite con las demás torres, pero termina a los enemigos débiles que ya venían heridos.
  - **Los números son de Lucas** (Q-33). Lo que Q-33 no fija (el costo en oro de mejorar) quedó como **valor inicial** y se ajusta con el bot.
- **Alternativas descartadas:**
  - **Suprimir todas las habilidades enemigas:** 07 §9 dice que no se da por aprobado; Q-33 descartó al Chamán, al Espejo y a otras habilidades. Una torre que apaga todo es una respuesta única a todos los enemigos especiales.
  - **Cortar el aura ya recibida en el receptor:** toca RF-271 y RF-272 (M17) para ganar menos de 0,35 s (RF-443).
  - **Una zona que apaga auras mientras el emisor está adentro:** pide una entidad persistente, estados que entran y salen y más dibujos; Q-33 describe un estado de segundos, no una zona.
  - **Más daño y menos supresión** (una Eléctrica con un extra): 07 §9 pide una torre que "interrumpe" con "poco daño directo", y con más daño se parecería a la Eléctrica.
  - **Una torre pasiva o un aura propia:** la distinguiría menos del Mecánico (apoyo) y no tendría el ritmo de pulsos.
  - **Que dispare un proyectil al emisor:** reabre reglas de proyectiles, bloqueos y el Espejo; el pulso en área es más simple y se lee mejor.

## D-087 · Disruptora: reglas de borde (espera a un emisor, el Espejo queda fuera, lo recibido no se corta)
- **Fecha:** 2026-10-08 · **Estado:** Aceptada en la spec (RF-440, RF-443, RF-444, RF-445 y RF-448), a la espera de que Lucas revise los puntos 1, 3, 4 y 5 de "Para revisar" de M51 · **Decidió:** Claude (detalle) sobre lo que dijo Lucas en Q-33
- **Qué:**
  - **Cuándo pulsa:** cuando está lista **y** hay al menos un emisor de aura a su alcance. Sin emisor no pulsa ni gasta su espera.
  - **Quién queda fuera:** el **Espejo** (por su dato `reflect_range_tiles`, no por el nombre) no recibe nada del pulso, y por eso no hay rebote. El Chamán, el Ladrón y el Embestidor reciben el golpe de daño bajo pero **conservan su habilidad**.
  - **Lo ya recibido** del aura no se corta: caduca solo (0,35 s).
  - **Las otras torres:** el Chamán la aturde como a cualquiera; el desgaste del Embestidor y el Mecánico cambian su cadencia como en todas las torres; la barra sigue el orden canónico y la Disruptora es la décima.
- **Por qué:**
  - **Esperar un emisor:** los pulsos de 4 s son escasos; gastarlos con cualquier enemigo los pierde justo cuando aparece el Guardián. También la separa de la Eléctrica (D-086).
  - **El Espejo:** RF-284 dice que **todo** golpe de torre que lo alcanza rebota, incluidos los de área. Si el pulso lo tocara, la Disruptora quedaría aturdida, lo que contradice Q-33 ("no afecta al Espejo"). Dejarlo fuera **sin tocar RF-284** es lo más chico: ningún RF existente cambia y los proyectiles siguen rebotando como siempre.
  - **El Chamán, el Ladrón y el Embestidor reciben el golpe:** Q-33 habla de **habilidades**, no de inmunidad. Recibir 5 de daño no cambia lo que hacen. Si Lucas prefiere que no los toque en nada, es un cambio chico (punto 1 de "Para revisar").
  - **Lo ya recibido no se corta:** el aura caduca en 0,35 s (RF-273); cortarla antes exigiría tocar a los receptores (D-086).
  - **La décima torre:** la barra y las teclas llegan a 9 (RF-297). No se agrega una tecla nueva en esta etapa; los niveles del bloque 3 eligen qué ofrecen (RF-393).
- **Alternativas descartadas:**
  - **Pulsar siempre que haya cualquier enemigo:** más "viva" a la vista, pero deja huecos (punto 3 de "Para revisar").
  - **Que el pulso rebote en el Espejo o lo aturda:** contradice Q-33.
  - **Que el pulso no toque al Chamán, al Ladrón ni al Embestidor:** posible (punto 1 de "Para revisar"); queda como alternativa de un cambio chico.
  - **Excluir al Espejo por su `id`:** rompe el principio de que todo son datos (RF-164); con `reflect_range_tiles` un enemigo nuevo con rebote queda fuera solo.
  - **Una tecla `0` para la décima torre:** cambia el HUD y el mapa de teclas (RF-297); no hace falta si cada nivel ofrece 9.

## D-088 · La barra de abajo con pestañas por tipo (Cañones e Infraestructura) y una flecha al menú principal
- **Fecha:** 2026-10-08 · **Estado:** **Aprobada por Lucas el 2026-10-08** (preguntas P1 a P8 de M53, todas con la recomendación de cada una: pestañas por datos del mapa, teclas `1`–`9` más `0` y `Tab`, cuatro tarjetas en «Infraestructura», la flecha «← Menú» en todos los niveles con confirmación, el menú de pausa sin tocar); programada en T248 · **Decidió:** Lucas (el pedido y las dos pestañas) / Claude (el detalle: medidas, teclas, textos y recomendaciones de las preguntas P1 a P8)
- **Qué:**
  - Los niveles que **usan infraestructura** (demoledora, removibles o extracción; hoy del 6 al 10) tienen una barra con **dos pestañas**: **«Cañones»** (las torres de hoy) e **«Infraestructura»** (trabajo en curso, demoledora, extracción y recursos). Los niveles 1 a 5 no cambian.
  - Las teclas: `1`–`9` para las torres 1 a 9, **`0` para la décima** y **`Tab`** para cambiar de pestaña. Los botones de torre se achican (de 76 a 56 px como mínimo) para que entren hasta 11.
  - El botón y el panel «Infraestructura» de arriba a la derecha **desaparecen**: la pestaña es el único lugar. Tocar un objeto del mapa **funciona igual** que hoy, en cualquier pestaña, y no cambia la pestaña sola.
  - Una **flecha «← Menú»** arriba a la izquierda, en todos los niveles, que **pide confirmación** y dice qué se pierde (las piezas de colección de la partida, aunque estén confirmadas, y la demolición en curso). El menú de pausa **no cambia**.
- **Por qué:**
  - **Hace falta lugar y no hay:** con el Mecánico, el Mortero y la Disruptora hay hasta 11 torres y las teclas llegan al 9. Seguir apretando botones en una sola fila no escala; una pestaña por tipo sí: una torre o herramienta nueva de otro tipo es **una pestaña nueva**, no un rediseño (Lucas: «poder sumar más torres y herramientas en la misma barra»).
  - **Todo lo de infraestructura en un solo lugar:** hoy el panel de la demoledora cae, por las coordenadas del código, encima de Pausa y Velocidad; el trabajo en curso solo se ve tocando el objeto; y la extracción solo se ve tocando la mina. La pestaña reúne el estado del trabajo, la compra y la extracción con las **mismas** reglas y los mismos controladores (nada de lógica nueva).
  - **Por datos y no por número de nivel:** para la campaña da lo mismo que «a partir del 6», pero un mapa de la comunidad o de un modo con demolición tiene el mismo problema y la misma solución; y los niveles 1 a 5 quedan intactos porque no tienen ningún dato de infraestructura.
  - **`0` para la décima:** es la continuación natural de la fila de números y no pide una tecla nueva que memorizar. **`Tab`** no choca con ninguna tecla de la partida y es la tecla que se espera para cambiar de pestaña. La torre 11 queda sin tecla, como hoy la décima: se elige con el mouse o el dedo, y todo lo de este bloque se puede hacer sin teclado (celular).
  - **La pestaña no cambia sola:** quien está construyendo toca rocas sin querer; sacarlo de su barra de torres cada vez molesta más de lo que ayuda. Para no perder de vista el trabajo, la pestaña muestra el tiempo que falta.
  - **La flecha siempre pregunta:** abandonar descarta las piezas de colección de la partida **aunque ya estén confirmadas** (se guardan recién al mostrar el resultado, RF-359 y RF-427), y eso se descubre tarde. La flecha queda cerca de Pausa y Velocidad, así que un toque de más no tiene que costar una pieza.
  - **El menú de pausa queda como está:** no se pidió cambiarlo. Que sus dos botones también confirmen es una idea mía, anotada en §13 y como pregunta P7.
- **Alternativas descartadas:**
  - **Una segunda fila de botones debajo o encima de la actual:** la barra mide 96 px y lo de arriba es el mapa; una fila más le quita alto al área del mapa (de 48 a 624 px, RF-251) y obliga a achicar el zoom de los mapas grandes.
  - **Desplazar la barra de torres de costado o pasar de página con flechas:** funciona con mouse pero en el celular pide arrastrar (gestos, §11) y esconde torres; las pestañas muestran todas las de su tipo a la vez.
  - **Dejar el panel «Infraestructura» arriba a la derecha y sumar solo la fila de torres con más teclas:** no resuelve el panel pegado arriba ni la compra de la demoledora y la extracción en un solo lugar.
  - **Menú radial o ventana emergente de torres:** más tocadas por construcción; la barra fija es lo que el juego ya enseña.
  - **«Nivel ≥ 6» como regla de aparición:** deja sin pestañas a mapas con demolición que no son de la campaña, y obliga a tocar código cada vez que cambie la lista de niveles.
  - **Pestañas que se abren solas al tocar un objeto:** deja el estado a la vista pero saca al jugador de su barra de torres (decide Lucas, P4).
  - **Teclas `Q`/`E` o `C`/`I` para las pestañas:** son posibles (pregunta P2); `Tab` quedó porque no se pisa con nada y vale igual con dos pestañas o con cinco.
  - **Una tecla propia para la flecha:** se descarta a propósito: salir del juego no debe estar a un `Espacio` de distancia.
  - **Que la flecha abra el menú de pausa:** duplica `Esc` y no sirve para el caso de salir de una vez; el menú de pausa sigue donde estaba.
  - **Guardar la última pestaña usada:** un guardado más sin ganancia; arrancar siempre en «Cañones» es lo previsible.

- **Ajustes al programarla (T248, 2026-10-08)** *(no cambian lo decidido; salieron de medir en una ventana real)*:
  - «Infraestructura» a 13 pt no entra en 96 px (mide 96): las pestañas usan 12 pt con 3 px de margen. Los botones de torre miden 71, 63 y 57 px con 9, 10 y 11 torres, como la cuenta; el costo y la insignia de la segunda forma de pago se achican en los botones angostos (RF-455).
  - Sin pestañas y con 10 o más torres (mapa de la comunidad o de un modo) los botones miden 73 y 66 px: la spec dejaba «siempre 76» en una frase y «se achican» en otra, y a 76 la décima tapaba «Próxima oleada» (RF-454).
  - `Tab` se atiende en `_input` y no en `_unhandled_input`: los íconos de arriba aceptan el foco del teclado y, con uno enfocado, el motor se quedaba `Tab` para mover el foco. Probado con un ícono enfocado en la ventana real.
  - El nivel 6 no tiene demoledora (solo el 7): la tarjeta de la demoledora no se dibuja en el 6.
## D-089 · Se enmienda §11: entran los textos breves, el Lore de la Wiki, el epílogo y la intro; siguen fuera los diálogos, las cinemáticas animadas y las voces
- **Fecha:** 2026-10-08 · **Estado:** Aprobada por Lucas (la enmienda, Q-01) · **Decidió:** Lucas (la enmienda y sus límites, respuesta **Q-01 ✔** del cuestionario `09-decisiones-pendientes-v1.md`, el 2026-10-08) / Claude (el texto de la enmienda y de su nota en §11)
- **Cita de la respuesta de Lucas (Q-01):** *«Sí, de forma acotada. Se permiten textos breves por nivel (entrada de hasta 3 líneas y victoria de hasta 2), una categoría Lore en la Wiki, un epílogo en la victoria del 15 y una intro de láminas que se pueda omitir y volver a ver. Siguen excluidos: diálogos entre personajes, cinemáticas animadas y voces.»* (respondida con ✔: Lucas aceptó la recomendación tal cual).
- **Qué:**
  - En §11 («Qué NO incluye este juego»), la línea «Historia, diálogos o cinemáticas» pasa a **«Diálogos entre personajes, cinemáticas animadas y voces»**, con una nota que manda a **M52** (`01-spec.md`) y a `specs/11-textos-lore.md`.
  - Lo que entra queda acotado por M52: un campo opcional `"textos"` por nivel (lugar, entrada de hasta 3 líneas, victoria de hasta 2, y un epílogo de 3 a 5 líneas solo en el último nivel), una categoría **Lore** en la Wiki y créditos. La **intro de láminas** también queda permitida, pero su spec es de T240 y todavía no existe.
- **Por qué:**
  - El 07 pide que la victoria muestre el logro y su costo, y que las explicaciones esenciales estén **dentro del juego**. Sin textos no hay dónde decirlo, y la constitución (P4) pide enmendar §11 **antes** de agregar algo que figura como excluido.
  - Se mantiene excluido lo que cambiaría el tipo de juego: personajes que hablan, escenas animadas y voces piden guion, animación y actores, y no hacen falta para un cierre ambiguo y sobrio (biblia §8).
- **Alternativas descartadas:**
  - **No enmendar §11 y contar todo con las señales del terreno:** el 07 §12 pide explicaciones esenciales dentro del juego; las señales por sí solas no cuentan el logro y el costo de la victoria.
  - **Sacar «Historia» de §11 por completo:** abría la puerta a diálogos y cinemáticas, que Lucas dejó fuera.
  - **Enmendar §11 sin límites de largo:** los límites (3 líneas, 2 líneas, 3 a 5 de epílogo) son los que hacen que los textos sean «breves» y no una novela; sin límite, un texto de la comunidad podría tapar la pantalla.

## D-090 · Los textos viven en el archivo de cada nivel y la Wiki Lore se abre por niveles ganados, sin campos nuevos en el guardado
- **Fecha:** 2026-10-08 · **Estado:** Propuesta en la spec (RF-464 a RF-473, M52), **a la espera del OK de Lucas** · **Decidió:** Lucas (la forma general: texto de entrada/victoria por nivel, Lore en la Wiki que se desbloquea y epílogo en el 15; Q-01 y 07 §1, §2 y §12) / Claude (el detalle: formato, límites, cartel, desbloqueo y recomendaciones de las preguntas P1 a P8 de M52)
- **Qué:**
  - El campo opcional **`"textos"`** vive **en el JSON del nivel**, con `lugar`, `entrada`, `victoria` y `epilogo` (límites de RF-464). Es un dato como la leyenda: lo conserva el editor, lo valida `check_level` y un mapa de la comunidad lo puede traer.
  - La entrada es un **cartel al empezar** que **pausa** la partida mientras se lee, se omite con un toque y no vuelve al reintentar. La victoria sale en la pantalla de victoria; el lugar, en la tarjeta de selección (solo si el nivel está desbloqueado).
  - La Wiki suma **«Lore»**: artículos en `data/wiki/lore/*.json` con una clave `"desbloqueo"` (el id del nivel que los abre). Se abren con `SaveManager.is_completed`: **no hay campos nuevos en el guardado**.
  - El **epílogo** es un botón en la pantalla de victoria del último nivel, que abre una pantalla con la imagen, el texto y «Créditos» (`data/creditos.json`). «Campaña terminada» se **deduce** (los 15 niveles completados).
  - Los textos mismos viven en **un solo documento**, `specs/11-textos-lore.md`, y las tareas los copian tal cual.
- **Por qué:**
  - **En el archivo del nivel, no en un archivo aparte:** un nivel nuevo (o un mapa de la comunidad) trae su historia con él, sin tocar código ni otra lista (constitución P2 y P10). Es lo que dice el pedido: «salvo que el mapa los traiga».
  - **Pausar mientras se lee:** un cartel que no pausa obliga a leer con la cuenta atrás corriendo; un jugador de celular perdería segundos. No es el menú de pausa: no cambia ninguna regla.
  - **Reintentar sin cartel:** el cartel es para entrar al nivel; repetirlo cinco veces cansa y empuja a saltearlo siempre.
  - **Desbloquear por nivel ganado y no por un campo nuevo:** el guardado ya sabe qué niveles se ganaron. Así los guardados viejos abren los artículos retroactivamente, no hay migración y no hay nada que se pueda desincronizar.
  - **Un solo documento de textos:** los textos se corrigen y se aprueban en un lugar; evita que la spec, la ficha de cada nivel y los JSON digan cosas distintas.
- **Alternativas descartadas:**
  - **Un archivo de textos aparte (`data/lore.json`) con todos los niveles:** el mapa de la comunidad no podría traer sus textos, y renombrar o sumar un nivel obligaría a tocar dos archivos.
  - **Que el cartel no pause:** más simple, pero castiga la lectura (ver arriba).
  - **Guardar «visto» por texto o por artículo:** un campo más en el guardado y una migración, sin ganancia: reaparecería lo que ya se vio solo si se borra el guardado, que es lo esperable.
  - **Un estado «campaña terminada» en el guardado:** se deduce sin guardar nada y no puede quedar mal.
  - **Un modo «ver historia» aparte, con todos los textos en fila:** es una pantalla nueva que nadie pidió. La Wiki Lore cumple ese papel para el que la quiera releer.
  - **Mostrar los textos también en Asedio:** Asedio reusa los mapas con monstruos más fuertes; «asegurar este lugar» no es lo que pasa ahí (decide Lucas, P2).

## D-091 · Bloque 3 (niveles 11 a 15): fichas por datos, rotación sin Ametralladora, central de cuatro dibujos y las dudas de G4 marcadas
- **Fecha:** 2026-10-08 · **Estado:** Propuesta en la spec (RF-474 a RF-480, §7.13 a §7.17), **a la espera del OK de Lucas** · **Decidió:** Lucas (la rotación, Q-29; Chamán en el 11 y Espejo en el 12, Q-35; jefe supremo nuevo en el 15, Q-32 ✎; Disruptora desde el 11 con su balance a reevaluar ahí, T217; recursos desde el 7 y Mortero en el 9, Q-18 ✎ y Q-21 ✎) / Claude (el detalle de las fichas y los valores iniciales)
- **Qué:**
  - Los niveles **11 a 15** tienen el campo `"torres"` con las del juego **menos la Ametralladora** (Q-29); la Disruptora, el Mortero y el Mecánico entran en la lista y la colección de las dos que la tienen sigue mandando (RF-395).
  - Cada nivel tiene su **ficha de 9 puntos** (07 §3) como subsección de §7 y su RF de campaña. Las fichas dicen **qué** debe tener cada mapa y los **números iniciales**; las coordenadas y las oleadas las arma cada tarea con el bot.
  - **Debuts:** Chamán en el 11 y Espejo en el 12, **solos** en su primera oleada (07 §4); el 13 es **cómo vienen** (la escolta coordinada, solo con oleadas, RF-203); el 14 junta todo; el 15 deja un **hueco** para el jefe supremo de T243.
  - **La central de energía** se arma con **cuatro dibujos de 64 × 64** al lado de la salida, sin sistema nuevo de objetos grandes.
  - **Lo que depende de la partida de Lucas del 6 al 10 (T226, G4) está marcado «A REVISAR TRAS G4»:** (a) si la demolición convence, (b) si el Mortero del 9 se alcanza y (c) si la Disruptora rinde. Se confirman antes de arrancar cada nivel.
- **Por qué:**
  - **Fichas por datos y no un mapa dibujado:** las coordenadas de los niveles 6 a 10 se rehicieron varias veces con el bot (T223 a T225 y T245). Fijar casillas acá, sin que Lucas haya jugado el 6 al 10, sería fijar lo que probablemente cambie.
  - **Sin Ametralladora desde el 11:** es la rotación que pidió Lucas (07 §4: «algunas torres baratas o repetidas pueden retirarse»); el riesgo es la apertura, y por eso la comprueba el bot con la regla de RF-475.
  - **El hueco del jefe supremo:** Lucas pidió que su diseño sea de T243 y que **nadie lo invente** fuera de esa spec. *(Resuelto el 2026-10-09: D-092, el Coloso.)*
  - **La central como cuatro dibujos:** un objeto grande de verdad (que ocupe 2 × 2 casillas con un solo dibujo) es un sistema nuevo de decoración; con cuatro cuartos se resuelve con lo que la leyenda ya hace.
  - **Marcar G4 en vez de esperar:** Lucas pidió dejar la spec lista para su OK sin frenar por la partida; marcar cada punto dudoso permite aprobar lo firme hoy y corregir lo marcado después.
- **Alternativas descartadas:**
  - **Esperar a G4 para escribir las fichas:** frena el lore y los textos, que sí están firmes.
  - **Fichas con las coordenadas y las oleadas completas:** se rehacen al medir; solo suman ruido a la revisión de Lucas.
  - **Retirar más torres en el bloque 3 (por ejemplo la Ráfaga):** Q-29 retiró solo la Ametralladora; más cambios empeoran la apertura y el 07 no los pide.
  - **La central como la salida del mapa:** exige un objeto de salida nuevo y tocar el recorrido; es un sistema nuevo.
  - **Que el 15 repita el Soberano con escolta:** la respuesta Q-32 de Lucas cambió esto (jefe supremo nuevo).
  - **Agregar el Lanzamisiles al 13:** Q-28 lo dejó para una actualización posterior.

## D-092 · El jefe supremo del nivel 15 es el Coloso: una masa de piedra que se parte en tres pedazos, con datos que ya existen
- **Fecha:** 2026-10-09 · **Estado:** Aprobada por Lucas (concepto, vidas, oleadas, nombre y pertenencia) · **Decidió:** Lucas (eligió el concepto C y aceptó las propuestas de las otras cuatro preguntas del informe de T243, el 2026-10-09) / Claude (los conceptos, los números iniciales y el texto)
- **Qué:**
  - El nivel 15 trae al **Coloso** (`colossus`) y a su **Pedazo** (`colossus_shard`) en lugar del Soberano (RF-481 a RF-484, §7.17). El Coloso tiene 600 de vida base, velocidad 0.5, armadura 5 y resiste la mitad de la ralentización; al morir por daño **suelta 3 Pedazos** (180 de vida, velocidad 1.0, sin armadura) con `death_spawn` (RF-166). **Quita 12 de las 20 vidas** si llega; cada Pedazo, 4.
  - Aparece en las oleadas **26, 28 y 30**; la **escolta completa** (Guardián + Curandero + Chamán) viene **solo con la 30**. Las cantidades exactas las cierra T234 con el bot.
  - **Nombre «Coloso»** (nombre de informe, por el tamaño) y **pertenencia ambigua** a los Moradores, como el Espejo: el juego no lo aclara y el Coloso no lleva el símbolo A. *(Nota T509, 2026-10-26: la regla vigente se expresa como «no lleva el símbolo de los Moradores»; la A era el glifo anterior.)*
  - **No hay sistema nuevo ni campo nuevo en `EnemyData`:** son dos archivos de datos, un dibujo del cuerpo y otro del Pedazo (con ciclo de caminata), y el texto de la Wiki Lore.
- **Por qué:**
  - **Es un cierre y no «un jefe más» (10 §4.4, punto 1).** La ficha del 15 dice que el nivel no enseña nada nuevo, sino que **junta lo aprendido**. El Coloso castiga a quien juega con una sola idea: la primera mitad pide golpe fuerte (la lección del Blindado) y la segunda pide área y ralentización (la lección del Hielo, el Cañón y la Araña). Ninguno de los otros jefes obliga a tener las dos cosas a la vez.
  - **Tiene función propia.** El Soberano es vida y armadura; el Guardián, aura; el Chamán, sabotaje. «Se parte» es una función que nadie tiene.
  - **No exige nada nuevo** (la ficha de T243 manda frenar si hacía falta un sistema). `death_spawn` ya existe, está probado con la Araña y las Crías, y la Wiki ya sabe escribir «Al morir suelta» y «Lo suelta al morir».
  - **La contramedida está entre las torres comunes** (Francotirador, Cañón, Incendiaria, Hielo, Tesla), así que `sin_recursos` puede ganarle sin Disruptora, Mortero ni Mecánico (ficha del 15, punto 8).
  - **12 vidas de 20:** una sola fuga lo deja en el límite y dos pierden la partida, así que es «la amenaza más grande del juego» (más que las 10 del Soberano) sin ser una derrota automática. **3 Pedazos × 4 vidas = 12**: matarlo y dejarlo pasar cuestan lo mismo en el peor caso, y nadie queda castigado por haberlo roto.
  - **Oleadas 26, 28 y 30 y escolta completa solo en la 30:** el jefe se anuncia, se aprende y recién en la última oleada se combina con todo (07 §4: primero se enseña la amenaza, después se combina).
  - **Pertenencia ambigua:** un gólem de la misma piedra que los Guardianes haría la escolta más natural, pero lo acercaría a «el líder de ellos», y el tono de la biblia (10 §8) pide **no tener un villano**. Un cuerpo que se parte no tiene intención ni mensaje: avanza.
- **Alternativas descartadas:**
  - **A · «El Custodio» (el muro que avanza):** un gólem con 700 de vida, armadura 4 y un aura más grande que la del Guardián. Es **un Soberano con aura** y repite la función del Guardián, que la ficha pedía no repetir; se sentía como «el jefe de siempre, más grande». Queda como plan B barato si T244 no llegara a dibujar dos cuerpos; no hizo falta.
  - **B · «El Vocero» (el gran sabotaje):** un Chamán mayor que aturde **4 torres** a la vez. Repite la función del Chamán y, con poca vida, es más molesto que peligroso; subirle la vida lo vuelve un Chamán gordo. Además **necesitaba un campo nuevo** (`stun_targets` en `EnemyData`) y un cambio de código. Si Lucas quiere un Chamán mayor, queda para una entrega futura.
  - **Una mezcla** (el informe ofrecía, por ejemplo, el Coloso con el aura de A): Lucas eligió el concepto C tal cual. Un aura sobre el Coloso repetiría la función del Guardián, que es justamente lo que se le criticaba a A; la armadura de aura de los demás la sigue poniendo el Guardián de la escolta.
  - **Más de 12 vidas, o menos:** con 20 o más, una sola fuga pierde; con 10 o menos, es el Soberano. Con 12 la decisión de dejarlo pasar o romperlo importa.
  - **Que el Pedazo no tenga ficha propia en la Wiki:** la Cría la tiene y el Pedazo es un enemigo distinto (sin armadura, rápido); sin ficha, quien lo ve por primera vez no sabría qué es.

## D-093 · El tope de letras de la leyenda de un nivel sube de 10 a 12 (el nivel 15 necesita 12)
- **Fecha:** 2026-10-09 · **Estado:** Aplicada en T234 · **Decidió:** Claude (Sonnet 5.5), dentro de lo que la spec de M50 ya dejaba previsto («si un nivel se pasa, el tope se sube en la tarea del nivel con una `D` nueva», riesgo 6); Lucas lo ve en el Resultado de T234.
- **Qué:** `LevelFile.MAX_LEGEND` pasa de **10 a 12** letras (RF-262, RF-265, RF-399 y RF-434). Es el único cambio: los mapas que ya existen tienen 7 letras o menos, así que cargan igual; el editor avisa «La leyenda ya tiene 12 letras» en lugar de 10.
- **Por qué:** la ficha del 15 (§7.17) pide **cuatro cuartos de la central** (`central_1` a `central_4`, una letra cada uno, P5 de M52), **de 2 a 4 piezas de la cadena de abastecimiento**, **una mina**, **un bosque explotable** (las dos fuentes comparten letra), **removibles**, **`campamento_vacio`** y **`roca_marcada`**. Con el mínimo de dos piezas de la cadena son 11 letras; con la tercera, que ayuda a que la cadena se lea de punta a punta del borde, son 12. Son 12 y no 11 para dejar el tope redondo.
- **Alternativas descartadas:**
  - **Sacar la `roca_marcada` del 15** para quedarse en 10: la ficha la pide («de nuevo, como en el 1») y es la única señal que cierra el círculo con el nivel 1.
  - **Un solo cuarto con un dibujo de 128 × 128:** exige un objeto grande nuevo (P5 de M52 lo descartó: es un sistema nuevo).
  - **Compartir letra entre las piezas de la cadena:** se perdería la diferencia entre depósito, poste y vagoneta, que es justamente lo que cuenta la cadena.
  - **Subir el tope a un número mayor:** 12 alcanza y un mapa de la comunidad con más letras que eso ya es difícil de leer.
- **Qué cambia:** `scripts/logic/level_file.gd` (la constante), los tests de la leyenda y del editor (que ahora leen la constante), `01-spec.md` (RF-265, RF-399, RF-434 y el riesgo 6 de M50), `CONTENIDO.md`. **Los mapas de la comunidad hechos con 11 o 12 letras se rechazan en una versión anterior del juego** (como pasó con la clave `"leyenda"` en RF-267).

## D-094 · La Cuadrilla: una banda de criaturas independientes (Rateros y Cargador), con datos que ya existen, en los niveles 7, 10, 13 y 14
- **Fecha:** 2026-10-10 · **Estado:** Aprobada y **cargada en T253** (2026-10-10). Lucas aprobó el concepto (opción A del informe de T251, y que entre en la V1) y, el mismo día, los niveles 7, 10, 13 y 14, los nombres, las frases, el artículo de la Wiki y el arte provisional (P1, P3, P4, P5 y P6 de M55). *(Nota T509, 2026-10-26: la regla vigente se expresa como «sin la marca de los Moradores»; «símbolo A» describe el glifo anterior.)* **Queda abierta P2 (Asedio 7):** hoy hereda la Cuadrilla · **Decidió:** Lucas (el concepto, que sean criaturas independientes sin jefe ni símbolo A, que entre en la V1 y que quede como semilla para la v2 en 3D) / Claude (los niveles, los números iniciales, los textos y el artículo de la Wiki, medidos con el bot en T252)
- **Qué:**
  - El juego suma dos enemigos, el **Ratero** (`ratero`: 14 de vida, velocidad 2.2, 1 vida, roba 2 de oro cada 2 s) y el **Cargador** (`cargador`: 110 de vida, velocidad 0.9, armadura 1, 2 vidas, roba 4 de oro cada 2 s), que forman **La Cuadrilla** (RF-485 a RF-491, M55). Son criaturas **independientes**: **no son Moradores, no llevan el símbolo A y no tienen jefe**. *(Nota T509, 2026-10-26: la regla vigente se expresa como «no llevan el símbolo de los Moradores»; se conserva el texto original como registro histórico.)*
  - Entran en los niveles **7** (donde debutan), **10**, **13** y **14**, con **cuatro apariciones** por nivel (6 Rateros + 1 Cargador, 8 + 1, 8 + 1 y 10 + 2) en oleadas sin auras ni jefe. No entran en el 6, el 8, el 9, el 11, el 12 ni el 15.
  - Un artículo nuevo de la Wiki Lore, **«La Cuadrilla»** (el 11, se abre al ganar el 7), y una **semilla** en la biblia para la v2 en 3D (sin preparar nada de 3D).
  - **No hay campo ni sistema nuevo:** el robo (`gold_drain_*`, RF-363) ya existe y `optional_wave_limit` queda en 0.
- **Por qué:**
  - **Respeta la biblia sin enmiendas.** La capa 2 (criaturas independientes) «no obedece a nadie» (07 §2.3), y el Ladrón ya demostró que una criatura puede robar sin ser un Morador. Una banda que **no se manda a sí misma** conserva eso; una «tribu» no (ver abajo).
  - **Es otra especie y no «más Ladrones».** El artículo aprobado de la Wiki dice que el Ladrón **«va solo»**: con una especie nueva ese texto sigue siendo cierto y no hay que corregir nada que Lucas ya aprobó.
  - **Tiene dientes, medido.** T251 dudaba de que el robo mordiera (el bot deja miles de oro sin gastar). Con el bot, la Cuadrilla roba **326 a 807 de oro por partida** en los niveles propuestos, contra **21 a 66** del Ladrón solo: es de **8 a 16 veces más**. Las cuatro apariciones, si el bot las mata todas, le dan unos 310 de oro: en neto **cuesta oro**, sin dejar al jugador sin nada.
  - **Dos tamaños obligan a cubrir con dos cosas.** El Ratero (rápido, sin armadura) se barre con área y Hielo; el Cargador (armadura 1, lento, mucha vida) pide daño sostenido o golpe fuerte. Una defensa de una sola idea deja pasar a uno de los dos. La contramedida está **entre las torres comunes**, así que `sin_recursos` puede ganar (RF-432).
  - **Los niveles salen de las mediciones, no de las ganas** (informe de T252, 135 partidas): con las dos formas de armar la oleada, **el 7, el 10, el 13 y el 14** ganan 5 de 5 y terminan con 3 vidas o más; el **14 sigue en 3 y el 15 en 2**, así que el 15 sigue siendo el más difícil (RF-475, punto 3). Además, el 7 y el 10 **no estrenan otro enemigo** (RF-453) y el 7 es el nivel con más holgura (16 vidas). El **6 se rompe** (0 de 5).
  - **No arregla Asedio, y se dice.** Lucas propuso un grupo nuevo pensando en Asedio (T251); el informe mostró que ningún grupo nuevo hace ganable Asedio al 115 %. La Cuadrilla entra por lo que le aporta al juego y al lore, no como arreglo de Asedio (M55, «Lo que M55 no incluye»).
- **Alternativas descartadas:**
  - **B · «Los Correos»** (un enemigo de los Moradores que corre y quita 3 vidas por fuga): exige **enmendar la biblia** (un cuarto oficio) y Lucas eligió A. Queda como idea del informe de T251.
  - **C · «Las Luminarias»** (inmunes al Hielo): es la que más riesgo tiene de romper la regla de oro (el bot abre con Cañón + Hielo, T229), pide dibujar luz con alfa y no se eligió. Sin fecha.
  - **Una «tribu de ladrones» de los Moradores** (capa 3): convertiría a los habitantes en ladrones, que es lo que 10 §8 pide evitar («ni habitantes villanos»), y exigiría la misma enmienda de la biblia que B.
  - **Más Ladrones, sin enemigo nuevo** (subir las apariciones del que ya hay): contradice el texto aprobado «va solo», no trae el segundo tamaño y su tope de uno por oleada (RF-364) es justamente lo que lo vuelve un hecho aislado.
  - **Un solo enemigo nuevo** (un «Ladrón de banda»): sin el contraste Ratero/Cargador la jugada es el Ladrón multiplicado y alcanza con área; el segundo tamaño es lo que obliga a combinar.
  - **Un cabecilla o un aura de la banda** (velocidad compartida, mando): pide **código nuevo** (campo en `EnemyData` y cambios en `enemy.gd`) y contradice «no obedecen a nadie». T251 §4.4 ya lo había descartado.
  - **Que tengan probabilidad, como el Ladrón** (RF-364): el debut tiene que verse **siempre** en la oleada que lo trae (07 §4: enseñar antes de exigir), y la medición con 5 semillas no puede depender de que salga o no.
  - **Un párrafo nuevo en el artículo 5 de Lore** (lo que proponía el informe de T251): ese artículo se abre al ganar el 6 y la Cuadrilla debuta en el 7, y **un artículo nunca nombra algo que debuta después de su nivel** (`11-textos-lore.md` §4). Además el artículo 5 está aprobado. Va en un **artículo propio**.
  - **Debutar en el 11 o el 12** (donde el oro es más justo, como sugería el informe): con la Cuadrilla el 11 y el 12 **terminan a 2 vidas, empatando con el 15** en alguna de las dos formas de armar la oleada, y ya debutan al Chamán y al Espejo.
  - **Debutar en el 10** (la mina, «lo que brilla»): RF-453 dice que el 10 **no estrena enemigos** a propósito (cierra el bloque con extracción y pieza). Se mantiene como cuarta aparición, no como debut.
  - **Entrar también en el 8 y el 9, o en todos del 6 al 14:** el 6 **pierde 5 de 5**; el 8 y el 9 ganan sumando la Cuadrilla, pero con la **misma vida total** (reemplazando relleno) terminan con **1 a 4 vidas**, al borde de un precipicio.
  - **Solo en Asedio:** los textos no se ven ahí (RF-468), no se cuenta nada del lore, y no arregla Asedio.
  - **En el 15:** ya tiene al Coloso y termina con 2 vidas; el pedido fue no tocarlo.
- **Qué cambia:** `01-spec.md` (M55, RF-485 a RF-491; una línea en B-07), `10-universo.md` (§4.2, §7 y §9: la Cuadrilla y la semilla), `11-textos-lore.md` (§4.11, borrador), `02-plan-tecnico.md` (M55), `03-tareas.md` (T252 hecha; T253 y T257 pendientes), `08-plan-cierre-v1.md` (tres filas), `specs/tareas/T253-cuadrilla-datos-y-reajuste.md` y el informe `specs/tareas/informes/T252-medicion-cuadrilla.md`. **No cambia ningún dato ni código:** los `.tres`, las oleadas, el artículo de la Wiki y los tests los hace T253.

## D-095 · Asedio con los 15 mapas y un porcentaje de vida por mapa (115 % global y una tabla opcional por id de mapa)
- **Fecha:** 2026-10-10 · **Estado:** Estructura aprobada por Lucas; **los números de la tabla son iniciales** (medidos en T255 sin La Cuadrilla; los mapas 7, 10, 13 y 14 a remedir), a la espera de G5 · **Decidió:** Lucas (conservar los 15 mapas y la campaña, 115 % global y una tabla opcional de porcentajes por id de mapa) / Claude (formato, validación y valores iniciales, medidos con el bot en T255). **Revisa D-078** y conserva su historial.
- **Qué:**
  - El modo oficial **Asedio** pasa de los mapas 1 a 9 a los **15 mapas de la campaña**, con sus mismas oleadas, caminos y enemigos y **sin copiar ningún mapa** (RF-493).
  - El `modo.json` gana, dentro de `"reglas"`, una **tabla opcional `"vida_monstruos_por_mapa_%"`** con un porcentaje entero por id de mapa. Para cada mapa vale **primero la tabla, después `vida_monstruos_%` y después 100** (RF-492). La `"version"` sigue en 1 y todos los paquetes que ya existen cargan igual.
  - `vida_monstruos_%` queda en **115 %** como regla global y la tabla trae **13 excepciones**: 105 % en los mapas 1, 2 y 3; 108 % en el 5; 101 % en el 6, 8, 9, 11 y 13; 103 % en el 7; 110 % en el 12; 118 % en el 10 y el 14. Los mapas **4 y 15** toman el 115 % global (RF-494).
  - El margen de cada mapa se comprueba con el bot, **cinco semillas, política fija por mapa y tres vidas o más** (RF-495).
  - **La campaña no cambia.**
- **Por qué:**
  - **Un solo número no alcanza.** Con 115 % para todos, el bot gana **3 de 15 mapas** y, aun mejorando torres, **6 de 15** (T255). Con la tabla gana **75 de 75** partidas (cinco semillas en cada uno de los 15 mapas). Los porcentajes que dejan al bot ganando con margen van **de 101 % a 118 %**: cada mapa multiplica una base de vida distinta, así que no se pueden juntar bajo un número.
  - **Resuelve el pendiente de T235.** Lucas había dicho que Asedio tuviera los 15 (Q-37) y T235 frenó porque el bot no ganaba el 10 a 15 al 115 %, con las opciones de dejarlo en 9, sumar solo el 10 y el 12, sumar los 15 igual o bajar el porcentaje de los últimos. Esta decisión es **«los 15, con porcentaje por mapa»**: no pierde ningún mapa ni toca la campaña.
  - **No hay que tocar nada de la campaña ni de sus niveles.** Se conservan sus oleadas, y su regla de oro y sus tablas del bot (RF-432, RF-475) quedan como estaban.
  - **Cambia lo mínimo del formato:** una clave opcional dentro de `reglas`, validada con las mismas reglas de `vida_monstruos_%` y el mismo lector. Un id desconocido es un error, no se ignora.
  - **Los valores salen de datos y no de las ganas,** con cinco semillas por mapa. El caso del mapa 14 lo muestra: **122 %** ganaba con una semilla y perdía las otras cuatro, mientras que **118 %** gana las cinco. Se usó el segundo.
  - **Se conserva la honestidad sobre lo que no se sabe.** La tabla no demuestra que Lucas sienta bien la progresión (nadie la jugó) ni una curva estricta mapa por mapa (el 4 recompensa mejorar temprano, el 7 deja más vidas que el 6): solo que **el bot gana con margen y los bloques bajan** (16,00 · 11,72 · 6,84 vidas). Por eso es «inicial» y se juega en G5.
- **Alternativas descartadas:**
  - **Dejar Asedio en 9 mapas** (opción a de T235): sacrifica seis mapas ya hechos y contradice lo que Lucas pidió en Q-37.
  - **Sumar solo el 10 y el 12** (opción b de T235): son los únicos de esos seis que el bot gana en la campaña con `mix`, pero así se elige por lo que gana el bot y no por lo que Lucas quiere para el modo; tampoco arregla los mapas 1 a 9, donde el 115 % ya deja al bot con 3 vidas en el 1 y lo hace perder el 2, el 4, el 6, el 7, el 8 y el 9 (sin mejoras, T255).
  - **Un porcentaje único más bajo** (por ejemplo 105 % o 101 %): con 101 a 105 % el bot gana la apertura, pero **los mapas 10 y 14 quedarían con mucho margen** (al 115 % y mejorando, el bot los gana con 10 y con 12 a 14 vidas) y recién se acercan al borde con 118 %: con un solo número unos mapas quedan regalados y otros imposibles.
  - **Seis copias de los mapas 10 a 15 con menos aumento de vida por oleada** (la alternativa de T255 §5): **no necesita código** (RF-388 ya busca los mapas en la carpeta del modo) y mantiene la apertura al 115 %, pero **no corrige los picos de 1 a 9**, hay que **sincronizar las copias** cada vez que cambie la campaña y el modo deja de ser «mismas oleadas». Queda como **plan B** si Lucas prefiere no extender el formato, copiando solo los mapas que el 115 % no deja ganar y con la validación de cinco semillas.
  - **Un campo `vida_monstruos_%` dentro del JSON de cada nivel:** `LevelFile` **no lo acepta** y haría que un mapa de la campaña o de la comunidad traiga una regla que es del modo.
  - **Convertir `"mapas"` en una lista de objetos** (`{"mapa": "level_07", "vida_%": 103}`): rompe el formato de la versión 1 y todo lector existente, y obliga a subir la versión del paquete sin necesidad.
  - **Porcentajes por bloque** (`"1-5": 105`): más corta, pero **se mueve sola** si se reordena o se suma un mapa; por id es explícito.
  - **Escribir los 15 porcentajes, incluidos el 4 y el 15:** el global dejaría de significar algo y mover el 115 % no mueve a esos dos. Se escriben las 13 excepciones.
  - **Bajar la dificultad de la campaña para que el bot de la regla de oro gane el mapa 2:** el mapa 2 lo pierde `sin_recursos` por su orden de compra y lo gana `smart` (T236), no es un fallo del juego.
  - **Hacer que el bot de referencia mejore siempre y cambiar así las tablas de campaña:** se confundiría el instrumento con la dificultad. Las variantes con mejoras se **suman** como opciones de la herramienta; la referencia histórica (`sin_recursos` sin mejoras) queda (RF-495, punto 6).
- **Qué cambia:** `01-spec.md` (M56, RF-492 a RF-496; notas en el encabezado de M49 y en RF-388, RF-389, RF-390, RF-391, RF-392, RF-432, RF-475 y RF-491), `02-plan-tecnico.md` (M56), `03-tareas.md` (T256 hecha; T258 pendiente; una nota en T235), `08-plan-cierre-v1.md` (dos filas), `09-decisiones-pendientes-v1.md` (una línea en Q-37), `specs/tareas/T258-asedio-porcentajes-por-mapa.md` y el informe `specs/tareas/informes/T255-curva-dificultad-asedio.md` como respaldo. **No cambia ningún dato ni código:** el `modo.json`, `ModePacks`, el bot y los tests los hace T258.

## D-096 · La intro es una pantalla de siete láminas con texto abajo, hecha con un archivo de datos, que se ve una vez al tocar «Jugar» y se vuelve a ver desde la Wiki
- **Fecha:** 2026-10-11 · **Estado:** Propuesta, a la espera del OK de Lucas (G6; P1 a P5 de M57) · **Decidió:** Lucas (qué es: una mini película casera de láminas con el texto abajo, con sensación de nave y de viaje, que termina en una panorámica del oasis y sigue con el mapa jugable; entra en la 1.0; se ve la primera vez que se toca «Jugar», se omite siempre, se vuelve a ver y avanza con un toque o sola) / Claude (el guion, los números, el campo del guardado, el destino al terminar y dónde se vuelve a ver). **No revisa D-089:** la intro ya estaba permitida (Q-01) con los mismos límites.
- **Qué:**
  - La intro es una pantalla con **siete láminas quietas** (imagen 16:9 y, abajo, 1 o 2 líneas de texto) y un fundido entre una y otra. Las láminas, los textos y las duraciones salen de **`data/intro/intro.json`** (de 5 a 8 láminas, 90 caracteres por línea y 160 en total, de 4 a 12 segundos) (RF-497). El guion está en `specs/intro/guion.md`.
  - **Se ve sola una vez:** al tocar «Jugar» si el guardado no tiene `"intro_seen": true`, una clave **nueva y aditiva** (sin subir `SAVE_VERSION`). Se marca **al abrirse**. Un guardado anterior la ve una vez. En el modo de pruebas no salta sola (RF-498).
  - **Se maneja con un toque o sola**, y siempre se puede omitir: botón «Omitir», `Esc` y el «atrás» de Android. La lámina se ve entera y la música de menú sigue (RF-499).
  - **Al terminar:** el **nivel 1** si el guardado no tiene niveles ganados; la **selección de niveles** si ya los tiene (RF-500).
  - **Se vuelve a ver** con un botón «Ver la intro» en la **solapa Lore de la Wiki**, sin tocar el guardado (RF-501).
  - **Nunca bloquea jugar:** si el archivo falla, «Jugar» va a la selección de niveles como siempre.
- **Por qué:**
  - **Datos y no código.** La intro es contenido que Lucas va a querer corregir (un texto, una duración, una lámina): en un archivo se cambia sin programar y sin riesgo, igual que los textos de los niveles (D-090). Los números van en `data/` (`.claude/rules/gdscript.md`).
  - **Imágenes quietas con fundido** es lo que Lucas pidió («imágenes tipo diapositiva») y lo que Q-01 permite: **no hace falta animar nada** para dar sensación de viaje, la da el guion (una nave chica, años a bordo, motores que se apagan) y el color (el verde recién aparece en el final).
  - **«Se ve la primera vez» necesita recordarse**, y la única forma es un campo del guardado. Aditivo, como `collections` y `hall_total`: un guardado viejo lo lee como «no vista» y se ve una vez, que es lo que Lucas quiere para quien ya venía jugando; el guardado nuevo sigue cargando en la versión anterior.
  - **Se marca al abrirse y no al terminar** porque la intro se puede omitir siempre y quien cierra el juego a la mitad ya la vio lo suficiente; verla otra vez sola sería la molestia que Lucas quiere evitar. Si quiere verla de nuevo, el botón está.
  - **Al terminar, el nivel 1 y no la selección** porque con un guardado nuevo la selección solo tiene un nivel abierto: es un toque de más entre la última lámina (el oasis) y el mapa, justo donde Lucas quiere que «aparezca el mapa jugable». Con progreso guardado, la selección es lo que corresponde. *(Es la P1 de M57; si Lucas prefiere otra cosa, cambia RF-500 y nada más.)*
  - **«Ver la intro» en la Wiki y no en el menú principal.** El menú arma su alto con la cantidad de botones (RF-331) y en el celular ya está justo; la Wiki ya tiene la solapa de la historia (Lore) y es donde alguien que se la salteó va a buscarla. *(P2 de M57.)*
  - **El modo de pruebas no la dispara:** usa un guardado aparte (RF-181), así que en cada guardado de pruebas nuevo volvería a salir y estorbaría a quien prueba; quien la quiera, la pide en la Wiki. Igual criterio que RF-468 con los carteles.
  - **Un archivo roto no frena el juego.** La intro es un adorno: nadie tiene que quedar sin poder jugar porque un PNG falte.
- **Alternativas descartadas:**
  - **Una cinemática animada o un video:** la excluye Q-01 (D-089), pesa mucho en la APK y es lo opuesto a lo que Lucas pidió («diapositivas»).
  - **Un zoom lento sobre cada lámina:** no estaba en el pedido ni lo habilita Q-01; queda como sugerencia en §13 y **no se implementa** sin el OK de Lucas.
  - **Mostrarla cada vez que se abre el juego o con cada guardado nuevo:** cansa; Lucas pidió «la primera vez que se toca Jugar».
  - **Marcarla como vista al terminarla:** quien la omite a mitad la vería otra vez. Para el que la omite, «omitir» tiene que significar «ya está».
  - **Una casilla en Opciones para elegir:** más superficie para una pantalla que dura un minuto; el botón de la Wiki alcanza.
  - **Un botón «Intro» en el menú principal:** es lo que dice el pedido («o un botón Intro»), pero le saca alto al logo (RF-331) y no se justifica si la Wiki la ofrece. Queda como alternativa en P2.
  - **Ir siempre a la selección de niveles:** no es el «mapa jugable» que Lucas describió y suma un toque con un guardado nuevo.
  - **Que el texto vaya dibujado en la imagen:** lo pone el juego (legible a cualquier tamaño, corregible sin volver a dibujar, y T241 no depende de que Codex dibuje letras).
  - **Un campo `"intro_seen"` por perfil o por modo:** no hay perfiles; el guardado es uno (y el de pruebas, aparte).
  - **Subir `SAVE_VERSION`:** un cambio de versión descarta guardados (`save_manager.gd`: «se empieza de cero»); una clave aditiva no.
  - **Textos en `11-textos-lore.md`:** ese documento es el único lugar de los textos de los niveles y la Wiki, pero la intro necesita sus **ilustraciones, su hoja de continuidad y sus preguntas** al lado de cada texto. Se deja en `specs/intro/guion.md` y `11-textos-lore.md` lo apunta.
- **Qué cambia:** `01-spec.md` (M57, RF-497 a RF-501; §11 y M52 apuntan a ella; una sugerencia en §13), `02-plan-tecnico.md` (M57), `03-tareas.md` (T240 hecha a la espera del OK; T241 y T242 pendientes), `08-plan-cierre-v1.md` (fila de T240), `11-textos-lore.md` (una nota), `specs/intro/guion.md` (nuevo), y las fichas `specs/tareas/T241-arte-intro.md` y `specs/tareas/T242-intro-integracion.md`. **No cambia ningún dato ni código:** el archivo `intro.json`, las láminas, la pantalla, el botón de la Wiki y el campo del guardado los hacen T241 y T242.

## D-097 · El celular tiene su propio modo de interfaz: carrito y salir flotantes, barra de la torre elegida, torre fantasma con tilde y cruz, y zoom con los dedos
- **Fecha:** 2026-10-16 · **Estado:** Propuesta, a la espera del OK de Lucas sobre la spec M58 (las decisiones de fondo ya las tomó Lucas en G7) · **Decidió:** Lucas (qué: solo celular; carrito y X flotantes, arrastrables y pegados a un costado, con la posición guardada; barra de arriba sin «Menú»; barra de abajo como barra de la torre elegida, alternativa A de T263; torre fantasma con tilde y cruz, C1 de T264; zoom Z1; tarjetas con Insignias; PC igual que hoy; interruptor en Opciones; qué queda fuera) / Claude (los números, los casos de error, el campo del guardado y lo que figura en «Lo que decidí por defecto» de M58).
- **Qué:**
  - Un **modo de interfaz «celular»** distinto del de PC. Se elige solo (`OS.has_feature("mobile")`) y se puede forzar desde Opciones (**Automática / Celular / PC**, clave `ui_mode` en `settings`) para probar sin celular (RF-502).
  - **Nada se compra ni se elige al apoyar el dedo**; se decide al soltar, y dos dedos o un dedo que se movió más de 2 mm nunca construyen (RF-504).
  - **Colocar** en dos pasos: el catálogo (carrito) elige, el **fantasma** se mueve (toque o arrastre relativo) y la **tilde** construye; la **cruz** cancela; la torre se deselecciona al colocarla (RF-505, RF-510).
  - **Zoom** con pinza y dos dedos para desplazar, «Ver todo» solo en el celular; rueda y botón central en PC, sin botón (RF-506).
  - **Dos botones flotantes** (carrito y X) de 7,6 mm o más, arrastrables y pegados al borde, con la posición en una clave nueva **`ui_prefs`** del guardado (lado y altura; si falla la lectura, valor por omisión) y con reglas para no tapar el fantasma (RF-507 a RF-509, RF-511).
  - **Barra de abajo** = barra de la torre elegida, con estados vacía / fantasma / elegida, «Mejorar» y «Vender» en extremos opuestos, y **Vender con segundo toque** (RF-512, RF-513).
  - **Tarjetas de nivel con Insignias** en PC y celular (RF-514).
  - Los números sueltos (56, 64, 82 px, 2 mm, 150 ms, 3 s, 0,4 s, 0,35 s, 45 %) van en un archivo de datos y se ajustan después de la prueba real.
- **Por qué:**
  - **Porque hoy el celular es la PC achicada y se nota (T262):** botones de 3 mm, un panel que tapa el 13 % del mapa, y 11 de 49 toques corridos alrededor de «Mejorar» que **venden la torre**. Un modo propio permite arreglar el celular **sin tocar la PC**, que Lucas pidió que quede igual.
  - **Fantasma con tilde (C1) y no compra al apoyar** porque T264 midió que arrastrar o pinzar con una torre elegida hoy **compra por error** y que con tilde las compras por error de los ocho casos pasaron de 3 a 0. El arrastre relativo evita que el dedo tape el fantasma, y la tilde y la cruz van del lado contrario al botón para que tampoco los tape.
  - **Carrito flotante y no barra de torres fija** porque el catálogo ocupa el mapa solo cuando se compra; las tarjetas muestran nombre y costo y miden 18 × 10 mm (hoy 7,1 × 5,6 mm y sin nombre). Cuesta **un toque más** al cambiar de torre (T264 §4.2); Lucas lo aceptó al elegirlo.
  - **Botones flotantes arrastrables y pegados a un costado** porque la mano que juega, el tamaño del celular y la funda son de cada persona: nadie tapa su propio mapa si puede poner el botón donde le queda cómodo. Pegados al borde porque en el medio estorban.
  - **La barra de abajo con la torre elegida (A)** porque tapa **0 %** del mapa, deja «Vender» a unos 35 mm de «Mejorar» y combina con el zoom (no depende de dónde esté la torre en pantalla); B y C tenían que seguir a la torre al mover el mapa.
  - **La preferencia en el guardado y no en un archivo aparte:** el guardado ya es por dispositivo y se lee con tolerancia a errores (RF-115). Una clave aditiva no sube `SAVE_VERSION` (como `intro_seen` en D-096): un guardado viejo carga con los valores por omisión y uno nuevo carga en una versión anterior. `ui_mode` va en `settings` porque es una opción más; `ui_prefs` es aparte porque guarda texto y números que `settings` no admite hoy.
  - **El corrimiento automático de los botones es temporal:** si cambiara la preferencia, el botón quedaría en un lugar que el jugador no eligió.
- **Alternativas descartadas:**
  - **Un solo modo para todos (más grande y con zoom también en PC):** cambia lo que Lucas pidió que quede igual y no ayuda a la PC.
  - **Detectar el celular solo por `OS.has_feature("mobile")` sin interruptor:** no se podría probar en la PC de Lucas, que no tiene celular ni SVM para el emulador (G7, punto 9).
  - **Colocación automática protegida (C2 de T264):** más rápida (7 contra 11 toques en cinco torres) pero exige zoom antes de colocar y deja un «Deshacer» que toca reglas de oro y recursos. Lucas eligió C1.
  - **Compra al soltar el dedo sin fantasma (C0 corregido):** evita comprar al apoyar pero no deja corregir antes de pagar.
  - **Barra plegable (S3) o botones grandes en la barra (S1):** no liberan el mapa o no entran con 10 torres (T264 §4.2).
  - **Barra de torre como ficha junto a la torre (B) o panel al costado (C):** tapan el mapa justo alrededor de la torre y «Vender» queda a 1,3 mm de «Mejorar».
  - **Un solo botón flotante que despliega varias acciones (menú, pausa, velocidad):** Lucas dejó Pausa y x2 arriba y la X sola; un menú desplegable agrega un toque a cada acción.
  - **Un diálogo al vender:** el segundo toque en el mismo botón protege igual, sin una ventana más (B-34 pide menos diálogos).
  - **Guardar la posición de los botones en un archivo aparte o en `settings`:** el primero duplica la lectura tolerante; el segundo solo guarda números y booleanos hoy.
  - **Que los botones se pausen o desaparezcan con el fantasma:** no se ven si no hay forma de abrir el carrito o salir; semitransparentes y que se corran alcanza.
  - **Nuevas teclas o gestos de desplazamiento con un dedo:** un dedo ya selecciona y mueve el fantasma; desplazar con uno sería otra fuente de errores (T264, G3).
- **Qué cambia:** `01-spec.md` (M58, RF-502 a RF-515; notas en RF-104, RF-113, RF-143, RF-251 y RF-459; backlog B-40 a B-44), `02-plan-tecnico.md` (M58), `03-tareas.md` (T269 hecha; T270 a T277 pendientes), `CONTENIDO.md`, `README.md`, `ONBOARDING.md` y `CHANGELOG.md` (notas), y `12-plan-t262-t268.md` (estado). **No cambia ningún dato ni código:** el modo de interfaz, los botones, los gestos, el fantasma, el zoom, la barra, las tarjetas y el archivo de números los hacen T270 a T276.

## D-098 · Las estatuas decorativas de los mapas son estatuas de torres de piedra erosionada, no de personas con espada
- **Fecha:** 2026-10-16 · **Estado:** Propuesta (dirección decidida por Lucas; qué torres se esculpen, abierto: P6 de M58) · **Decidió:** Lucas (el cambio de concepto: «estatuas de las torres, no de hombres con espada, porque son nuestras armas y no hay hombres con espadas en el juego»; de las muestras de T267a, la estatua es la única que le convence) / Claude (el material, la casilla y la regla para no confundirla con el Estandarte).
- **Qué:** la estatua decorativa de los niveles 1, 3 y 5 (`assets/sprites/map/estatua.svg`) pasa a representar **torres**: **piedra gris erosionada** (con **musgo** en la pradera y **escarcha** en la nieve), con **pedestal**, de **una casilla**, **sin círculo de alcance**, **no seleccionable** y **distinta del Estandarte mecánico** (RF-515; regla de arte en `05-guia-de-arte.md` §9).
- **Por qué:**
  - **Lore y coherencia:** en el universo (`10-universo.md`) no hay personas con espada; las armas de la colonia son las torres. Una estatua de una torre cuenta que la Compañía las honra, sin inventar una cultura.
  - **Piedra y no metal** porque el Estandarte mecánico es una torre jugable «estatua de ingeniería» de hierro, plata y bronce (`10-universo.md` §3); la decoración tiene que leerse como **piedra vieja** a primera vista, para que nadie intente tocarla creyendo que es la torre de apoyo.
  - **Musgo y escarcha** porque los temas del mapa (§5 de la guía de arte) ya cambian la textura del suelo; la estatua tiene que vivir en el mismo clima.
  - **Sin círculo de alcance ni selección** para que ni siquiera al tocarla parezca una torre (y para que no se pueda construir encima como si fuera una).
- **Alternativas descartadas:**
  - **Conservar la estatua del hombre con espada:** Lucas la rechazó.
  - **Estatuas de metal o bronce:** se confundirían con el Estandarte y con las torres reales.
  - **Que las estatuas se puedan seleccionar y muestren una descripción:** agrega una interacción que nadie pidió y puede confundirse con el panel de torres.
  - **Una sola variante en todos los niveles:** posible y barata, pero queda como la pregunta P6 para que Lucas elija cuántas.
- **Qué cambia:** `01-spec.md` (RF-515), `05-guia-de-arte.md` (§9), `03-tareas.md` (T277). **No cambia ningún asset ni código:** el dibujo y su integración son T277, con muestras aprobadas por Lucas antes de integrarse.

## D-099 · Los picos de los niveles 2 y 7 se corrigen aplanando solo el escalón de oleadas (un Jefe menos en el 2, enjambres más chicos en el 7), sin tocar el aumento de vida
- **Fecha:** 2026-10-16 · **Estado:** Aprobada en lo que decide (Lucas, G7); su implementación (T279) y la validación con partidas (T280) están pendientes · **Decidió:** Lucas (que se ajusten estos dos niveles con la opción A del informe y con los números del 7) / Claude (los requisitos, el orden de medición y qué queda fuera)
- **Qué:** en `data/levels/level_02.json`, la oleada 15 pasa de 2 Jefes a **1** y pierde el último grupo de 12 Blindados (RF-516). En `data/levels/level_07.json`, las oleadas 2, 11 y 18 pasan de 15 + 15, 30 y 40 Rápidos + 25 Voladores a **10 + 10, 22 y 30 + 20** (RF-517). Nada más cambia: ni el aumento de vida (35 % y 24 %), ni oro, ni vidas, ni La Cuadrilla, ni los niveles 13 a 15 (RF-518).
- **Por qué:**
  - **El reporte del tester se reproduce hoy** (T266): el 2 lo pierden en la oleada 15 `mix` y `basic` (solo `smart` gana, con 17 vidas) y el 7 lo pierde en la 18 quien usa solo las cuatro torres clásicas (`smart`, 0 de 5). Son **picos tempranos sin justificación**: el Jefe del 2 es el más duro de los niveles 1 a 7 (1770 de vida con armadura 3) y el 7 tiene enjambres por dos entradas sin aviso de contramedida.
  - **La causa es un escalón puntual, no la vida general.** Bajar el aumento no alcanza: en el 2, entre 28 y 32 % `mix` gana siempre con exactamente 10 (se le sigue escapando un Jefe) y con mejoras tempranas pierde o queda en 2; en el 7, con 20 % `smart` sigue perdiendo en la 18.
  - **Con A, `mix` y `smart` quedan parejos** (16 y 17 vidas) y **solo Ametralladoras sigue perdiendo**, que es lo que pide la spec del 2 (§7.4: desde el nivel 2 hay que mezclar torres). En el 7 las **tres** oleadas hacen falta (con la 11 sola no cambia nada; con 2 y 11 `smart` gana 2 de 5): `smart` pasa a 5 de 5 con 5 a 6 vidas, `mix` queda en 12 y desaparece la semilla con 5.
  - **No es un ajuste para un bot:** cada variante se midió con varias estrategias y con mejoras tempranas, 5 semillas (T266 §5), y el 7 sigue siendo el nivel más exigente de su trío para quien no usa área.
  - **Los niveles 13 a 15 están al borde** (RF-432: 14 en 3 vidas, 15 en 2): ningún dato de ellos se toca y `check_rule=1` con 5 semillas lo comprueba.
- **Alternativas descartadas:**
  - **Bajar el aumento de vida del 2 (28, 30 o 32 %) o del 7 (20 %):** ajusta para el bot `mix` sin arreglar la causa (arriba).
  - **Sacar solo un Jefe del 2 (sin quitar los Blindados):** el último grupo de Blindados llega cuando las torres todavía pelean con el Jefe; `mix` gana con 6 en lugar de 16.
  - **Variante B del 2 (aumento 30 % + 1 Jefe):** más generosa (`mix` 20, `smart` 18, y gana hasta con solo Ametralladoras, 10) pero deja el 2 tan fácil como el 1 y afloja más a Asedio 2 (de 13 a 18 vidas). **Queda preparada** si las partidas humanas con A todavía se sienten un muro; pasarla sería D-100.
  - **Tocar solo la oleada 11 o las oleadas 2 y 11 del 7:** no alcanza (T266 §5.2).
  - **Agregar un consejo de contramedida en los carteles de entrada** («Cañón y Francotirador» en el 2; «Múltiple, Ráfaga o Eléctrica» en el 7): son textos de lore y nadie lo pidió; sigue en «Sugerencias de Claude» (§13).
  - **Subir el porcentaje de Asedio de los mapas 2 y 7 dentro de M59:** se remide primero (RF-519) y se decide aparte.
- **Qué cambia:** `01-spec.md` (M59, RF-516 a RF-519; notas en §7.2, §7.4, §7.9 y RF-487), `02-plan-tecnico.md` (M59), `03-tareas.md` (T278 hecha; T279 y T280 pendientes; nota en T266), `12-plan-t262-t268.md` (estado) y `CHANGELOG.md` (nota). **No cambia ningún dato ni código:** los dos archivos de nivel se tocan recién en T279.

## D-101 · Controles móviles compactos y coherentes con el juego

- **Fecha:** 2026-10-16. **Estado:** autorizado por Lucas al probar el PR #10. **Refs:** RF-504, RF-505, RF-507, RF-512, T287.
- **Qué:** carrito y X responden al toque en el borde, distinguiendo arrastre de pulsación y evitando acciones duplicadas por mouse emulado. Carrito, X, tilde y cruz redondeados de 64 px, mínimo físico 6 mm; tilde sin precio. Barra inferior con tema oscuro y bronce. Fondo del terreno en los márgenes y un solo borde al pie de la barra superior.
- **Por qué:** Lucas encontró que el carrito abría al separarlo del borde; los controles tapaban demasiado mapa y no compartían la estética del juego. Prefiere controles más compactos al mínimo anterior de 7,6 mm para estas cuatro acciones. Mejorar y Vender conservan sus tamaños y protección.
- **Alternativa descartada:** conservar el tema genérico y repetir el precio dentro de la tilde. El catálogo y la barra ya lo muestran.
- **Límite:** las pruebas de escritorio no reemplazan el tacto ni la legibilidad en el celular de Lucas.

## D-110 · El catálogo del celular es una sola grilla con las torres del nivel

- **Fecha:** 2026-10-19. **Estado:** decidido por Lucas (respuestas D1 y D2 de la auditoría T289). **Refs:** RF-540, RF-541, H-02 y H-20 de T289, T301.
- **Qué:** se saca la pestaña «Infraestructura» del catálogo del celular; queda una única grilla, que abre siempre en las torres, y muestra **solo** las torres que el nivel ofrece (las no disponibles ya no aparecen apagadas). La compra de la Demoledora queda como última tarjeta de esa grilla.
- **Por qué:** en los niveles 6 a 15 el catálogo abría y volvía solo a «Infraestructura» con cada cambio de oro (un `TabContainer` usa `visible` para elegir la pestaña), y la compra costaba tres toques en vez de dos. Mostrar las 11 torres mezcladas, tres de cada cuatro apagadas en el nivel 1, obligaba a desplazar y ocupaba lugar con cosas que no se pueden usar. Lucas pidió un solo catálogo, sin dividirlo por tipo.
- **Alternativas descartadas:** recordar la última pestaña usada (D1, opción 2): sigue siendo un catálogo dividido y no arregla el salto; mostrar las no disponibles al final (D2, opción b): sigue ocupando lugar; pasar a 4 columnas: con 18 mm por tarjeta no entran en 800 px.
- **Supuesto (para que Lucas lo confirme):** la Demoledora queda en la grilla de torres porque Lucas no la mencionó; si prefiere otro lugar (por ejemplo, junto al botón de demolición), se mueve sin tocar lo demás.
- **Límite:** no se probó en un celular real; las capturas de escritorio no reemplazan el tacto.

## D-111 · Un botón flotante de demolición y una herramienta que reconoce el objeto

- **Fecha:** 2026-10-19. **Estado:** decidido por Lucas (respuesta D3 de T289). **Refs:** RF-542, RF-543, H-09 de T289, T302.
- **Qué:** la herramienta de infraestructura («Demoler» / «Habilitar») sale del catálogo y pasa a un **tercer botón flotante**, con su estado en la barra de abajo (línea + cruz) y la herramienta que se suelta sola al salir bien. Hay **una sola** herramienta: decide demoler o habilitar según el objeto tocado (removible o punto de extracción).
- **Por qué:** en el catálogo había una opción por clase de objeto (hasta cuatro o cinco en un nivel), y al elegir una el catálogo se cerraba sin dejar a la vista cómo salir (H-09). Un botón propio sale en un toque, tiene estado visible y cruz, y reconocer el objeto evita elegir antes la clase.
- **Alternativas descartadas:** mantener las tarjetas por clase (obliga a abrir el catálogo para cada demolición y hace falta elegir la clase); un botón por herramienta (dos botones más, y tapan más el mapa).
- **Convivencia con los otros botones (RF-509):** las reglas de semitransparencia, corrimiento y apertura de la tilde y la cruz ahora cuentan tres botones; la separación entre botones se aplica solo entre los **del mismo lado** (antes se aplicaba también entre lados opuestos).
- **Límite:** la posición por omisión (derecha, abajo) no se probó con un dedo; se puede mover y se guarda.

## D-112 · El celular se pausa solo al pasar a segundo plano

- **Fecha:** 2026-10-19. **Estado:** decidido por Lucas (respuesta D5 de T289, que era una sugerencia de Claude). **Refs:** RF-544, H-22 de T289, T303.
- **Qué:** al recibir `NOTIFICATION_APPLICATION_PAUSED` (o `FOCUS_OUT` en un dispositivo móvil) la partida se pausa con la misma pausa de siempre (RF-104). En PC, perder el foco de la ventana no pausa.
- **Por qué:** con una llamada o el botón de inicio, la oleada seguía corriendo sin que nadie mirara.
- **Alternativas descartadas:** abrir el menú de pausa (más intrusivo y no pedido); pausar también en PC (Lucas pidió no cambiar la PC).
- **Límite:** no se probó el aviso del sistema en un Android real, solo que la notificación, entregada al nodo, pausa.

## D-113 · «Ver todo» aparece también con el encuadre corrido

- **Fecha:** 2026-10-19. **Estado:** decidido por Lucas (respuesta D9 de T289). **Refs:** RF-545, H-12 de T289, T304.
- **Qué:** se elige la opción «se permite correr y aparece “Ver todo”» (y no la de bloquear): el botón sale cuando el encuadre difiere del de RF-251, incluso con el zoom mínimo; en PC, con el botón central, aparece solo con el zoom mínimo y el mapa corrido.
- **Por qué:** con el zoom mínimo el mapa se podía correr hacia un costado y no había cómo recentrarlo.
- **Alternativas descartadas:** bloquear el desplazamiento con el zoom mínimo (se pierde la libertad que pidió Lucas); mostrar el botón en PC también con la rueda (cambia la PC más de lo pedido).
- **Supuesto:** en PC el botón es el mismo del celular, en el mismo lugar; hasta ahora la PC no tenía ninguno (RF-506). Si Lucas lo prefiere sin botón, se cambia por un atajo del teclado o por el reencuadre al soltar el botón central.


## D-115 · Los menús del celular tienen distribución propia (dos columnas) y un desplazamiento táctil propio

- **Fecha:** 2026-10-19. **Estado:** pedido de Lucas; la distribución exacta queda **a validar** en un celular real. **Refs:** RF-550, RF-551, RF-555, T312 a T314.
- **Qué:** en el modo celular, el menú principal y Opciones pasan a dos columnas, todo control de menú mide al menos 56 px de alto (el mínimo de M58) y las listas se desplazan con **un dedo, con inercia**, incluso si el dedo empieza sobre un botón. Un nodo `TouchScroller` colgado de cada `ScrollContainer` hace el arrastre; `MenuTouch` aplica el mínimo y los `TouchScroller` a una pantalla entera. En PC no cambia nada, salvo que Opciones se desplaza si no entra (RF-555).
- **Por qué:** con 1280 × 720 virtuales (lo que ve un celular apaisado, 16:9 y 20:9) el menú principal ya no deja margen con botones de 56 px y Opciones no entra ni en PC. El `ScrollContainer` de Godot solo arrastra bien sobre fondos y etiquetas; sobre un botón no (el botón se queda con el toque).
- **Alternativas descartadas:** (a) dejar el `ScrollContainer` de Godot y solo engrosar la barra: no resuelve arrastrar sobre tarjetas, que es casi toda la pantalla de niveles; (b) achicar los menús con un zoom: botones de menos de 56 px; (c) paginar la lista de niveles: cambia el flujo y no lo pidió nadie.
- **Límite:** el tacto, la inercia y los 12 px de umbral están calibrados en escritorio con eventos sintéticos; hay que probarlos con un dedo.

## D-116 · En el modo celular el mouse real hace de dedo y el emulado se descarta: manda el dispositivo, no la plataforma

- **Fecha:** 2026-10-19. **Estado:** **propuesta mía, a validar por Lucas** (contesta D6 del informe T289: «¿aceptar la limitación o distinguir el mouse real del emulado?»; Lucas pidió hacerlo lo más multiplataforma posible). **Refs:** RF-552, H-10 y H-18 de T289, T311.
- **Qué:** el modo celular deja de mirar `OS.has_feature("mobile")` para decidir si acepta un clic. Mira `event.device`: el clic con `DEVICE_ID_EMULATION` (lo fabrica Godot desde un toque) se descarta; cualquier otro clic es un mouse real y se trata como un dedo de índice −1. Un filtro `PointerFilter` (lógica pura) descarta además un clic no marcado que cae a 500 ms y 32 px de un toque. Esto vale igual en Android, Windows y Linux, con o sin pantalla táctil.
- **Por qué:** en Android con mouse (DeX, Chromebook, teclado y mouse) no se podía tocar el mapa ni el carrito. En Windows y Linux con pantalla táctil el clic emulado se contaba como segundo dedo y rompía la pinza (H-10). Con una sola regla por dispositivo se arreglan los dos y no hace falta elegir «Interfaz: PC».
- **Alternativas descartadas:** (a) aceptar la limitación (obliga a cambiar el ajuste a mano); (b) cambiar el modo solo al detectar un mouse (parpadeo y estados a medias, y un Chromebook usa los dos); (c) apagar la emulación de mouse desde un toque (`input_devices/pointing/emulate_mouse_from_touch`): rompe los botones y menús de Godot, que se manejan con ese mouse emulado.
- **Límite:** que Android entregue `DEVICE_ID_EMULATION` en el clic emulado sale del código de `Input` de Godot (el mismo que usa la PC en las pruebas), no de un celular. **No se probó con DeX ni con un teléfono.** Si alguna combinación entrega los dos eventos sin marcar, la red de 500 ms y 32 px lo atrapa; si deja de funcionar, se ajustan esos dos números en `data/ui/mobile_ui.json`.

## D-117 · La versión vive en `config/version` de `project.godot`; hoy es «Beta»

- **Fecha:** 2026-10-19. **Estado:** pedido de Lucas. **Refs:** RF-553, RF-554, T315.
- **Qué:** se agrega `config/version="beta"` a `project.godot`. Opciones muestra «Beta» (o «Beta X.Y.Z» con un número menor a 1, o «Versión X.Y.Z» desde la 1.0.0). El `version/name` de Android, que decía `1.0.0` a mano, se deja **vacío**: Godot usa entonces la versión del proyecto. Los de Windows (`file_version`, `product_version`) exigen un número y no pueden decir «beta»: pasan de `1.0.0` a `0.0.0.0` y se actualizan a mano cuando la versión del proyecto sea un número. `version/code` de Android (entero que sube con cada APK) no se toca.
- **Por qué:** «1.0.0» en las exportaciones era mentira mientras el juego está en beta, y repetir la versión en tres archivos garantiza que se desfasen.
- **Alternativas descartadas:** una constante en GDScript o un archivo `data/version.json` (otro lugar más para editar; `project.godot` ya viaja en las exportaciones).
- **Límite:** que Godot tome la versión del proyecto cuando `version/name` queda vacío sale de su documentación; **no se exportó** (no se generan ejecutables en esta tarea). Hay que mirar la versión del primer APK o `.exe` que se exporte.
## D-120 · Las láminas de la intro se importan sin pérdida y sin mipmaps; el WebP con pérdida queda como decisión de Lucas
- **Fecha:** 2026-10-19 · **Estado:** la parte sin pérdida, aplicada (T320); la parte con pérdida, aplicada en D-150 (T390) · **Decidió:** Claude (lo que no cambia ningún píxel) / Lucas (cualquier pérdida de imagen)
- **Qué:** `mipmaps/generate=false` en los siete `assets/intro/*.png.import` (sigue `compress/mode=0`, sin pérdida). Medido en `.ctex` reales: **24,46 MiB → 17,88 MiB (−27 %)**; píxeles idénticos al PNG. La medición completa y los recortes lado a lado están en `art/intro-v1/peso/comparison.html` (los reproduce `art/intro-v1/peso.py`).
- **Por qué:** el hallazgo de T289 (H-22) fue que las imágenes de 1920 × 1080 pesan ~28 MB en la APK, con mipmaps (+33 %) y sin pérdida. **Recodificar los PNG no baja nada** (Godot guarda el recurso en WebP sin pérdida a partir de los píxeles, no del PNG) y `etc2_astc=true` no interviene porque el modo 0 no usa compresión de VRAM, así que tampoco infla. Quitar los mipmaps es lo único que reduce el peso sin cambiar un píxel.
- **Con pérdida (no aplicado, mediciones de las 7 láminas):**

| Variante | Recurso importado | % del actual | PSNR medio |
|---|---:|---:|---:|
| actual (sin pérdida, con mipmaps) | 24,46 MiB | 100 % | idéntico |
| **sin pérdida, sin mipmaps (aplicada)** | **17,88 MiB** | **73 %** | **idéntico** |
| WebP calidad 0,95 | 5,56 MiB | 23 % | 40,2 dB |
| WebP calidad 0,90 | 4,00 MiB | 16 % | 38,5 dB |
| WebP calidad 0,85 | 3,04 MiB | 12 % | 36,9 dB |

  La calidad 0,95 ahorra otros ~12 MiB y a ojo es casi imposible de distinguir, pero **sí cambia píxeles** (suaviza algo el trazo fino y la trama; diferencia máxima por canal de 32 a 49 sobre 255 en los peores puntos). Por la instrucción de Lucas («si el arte cambia visualmente algo, frená») **no se aplica**: se deja la muestra.
- **Alternativas descartadas:**
  - **Recodificar o cuantizar los PNG de origen:** no cambia el peso en la APK (arriba) y la cuantización sí cambia colores.
  - **Compresión de VRAM (ASTC/ETC2):** una ilustración con degradés mostraría bloques; cambia más que WebP. No se midió.
  - **Bajar la resolución de las láminas:** contradice RF-497 (1920 × 1080).
- **Para decidir:** Lucas mira `art/intro-v1/peso/comparison.html`; si elige WebP, se cambia `compress/mode=1` y `compress/lossy_quality=0.95` (o 0,9) en los siete `.import` y se mide la APK (decisión nueva, D-124 reservada).
- **Qué cambia:** `assets/intro/*.png.import`, `art/intro-v1/peso.py` y `peso/`, `01-spec.md` (RF-560), `03-tareas.md` (T320).

## D-121 · El documento editable de la intro es una vista del JSON, no una fuente nueva
- **Fecha:** 2026-10-19 · **Estado:** aprobada para implementar (pedido de Lucas, M62) · **Decidió:** Claude (el formato) / Lucas (que exista)
- **Qué:** `specs/intro/intro-editable.md` se genera desde `data/intro/intro.json` y se vuelve a cargar con `tools/intro_doc.gd`. **El juego sigue leyendo solo el JSON.** Las notas del documento no van al juego.
- **Por qué:** Lucas pidió editar a mano sin tocar JSON ni comillas escapadas. Mantener el JSON como fuente evita que el juego dependa de un parser de Markdown y conserva `IntroData` (RF-497) como única validación del juego. El parser vive en `scripts/logic/intro_doc.gd` y **reusa `IntroData.parse`**, así que el documento no puede aceptar lo que el juego rechazaría.
- **Alternativas descartadas:**
  - **Que el juego lea el Markdown:** más superficie de error en tiempo de ejecución y dos validadores.
  - **Un CSV o un JSON con otra forma:** más incómodos para textos de dos líneas.
  - **Reemplazar `guion.md` por el nuevo documento:** `guion.md` es el guion aprobado (G6) y un test lo compara con los datos; fusionarlos es una decisión de Lucas. Hoy: si cambia un texto, el test avisa y se actualiza el guion.
- **Qué cambia:** `01-spec.md` (RF-561 a RF-563), `scripts/logic/intro_doc.gd`, `tools/intro_doc.gd`, `tests/test_intro_doc.gd`, `specs/intro/intro-editable.md`, `CONTENIDO.md`, `03-tareas.md` (T321).

## D-125 · El tutorial del nivel 1 es una tarjeta con un resaltado que espera la acción del jugador, y nunca bloquea el juego
- **Fecha:** 2026-10-19 · **Estado:** implementada en T331; los textos son borrador a la espera del OK de Lucas · **Decidió:** Lucas (que haya un tutorial en el nivel 1, paso a paso, con resaltado, esperando la acción, salteable y sin bloquear de más) / Claude (cómo se ve y cómo se comporta)
- **Qué:** al entrar al nivel 1 desde el menú aparece una **tarjeta** de hierro y bronce con un texto corto y, sobre el control o la casilla que hay que usar, un **recuadro amarillo que parpadea con una flecha**. Los pasos son de **lectura** (se pasan con «Siguiente») o de **acción** (esperan que el jugador la haga de verdad: elegir una torre, construirla, empezar la oleada, cambiar la velocidad…). La partida **no se pausa**; «Saltar tutorial» está siempre a la vista (RF-570 a RF-574).
- **Por qué:**
  - **Aprender haciendo.** Un texto que se lee y se olvida enseña menos que tocar el botón señalado; por eso los pasos de acción **esperan el evento real** (la señal que ya emite el juego: torre elegida, torre construida, oleada empezada…), no un «Siguiente».
  - **Sin bloquear.** El nivel 1 es tranquilo: la primera oleada no sale sola (el nivel arranca en preparación) y esa oleada son 8 criaturas básicas. Pausar para leer no hace falta, y una pausa agregaría un estado más para romper (el menú de pausa, el cartel de entrada y el diálogo de salida ya la usan). La tarjeta es una capa por encima del HUD (12) y por debajo de esos tres (20 y 21), y deja pasar el mouse y los toques en todo menos en sí misma.
  - **El jugador manda.** Se puede adelantar (lo que ya hizo se da por hecho), arrepentirse (si suelta la torre o cierra el catálogo vuelve a un paso anterior) y saltar en cualquier momento. Lo único que el tutorial hace por su cuenta es **volver a elegir la torre construida** para que «Mejorar» y «Vender» se vean (no cobra ni cambia nada).
  - **Una sola pieza, dos modos.** Lo que cambia entre PC y celular (carrito, catálogo, fantasma, tilde y doble toque) son **pasos distintos** con textos distintos; lo demás se comparte. Los controles se señalan con **el control real** (se le pregunta su rectángulo en cada cuadro), así que sigue a lo que se mueva y no hay coordenadas escritas a mano.
- **Alternativas descartadas:**
  - **Pantallas explicativas a pantalla completa o un video:** se leen una vez y no se hacen; en el celular tapan el mapa. Ya existe la intro para contar la historia (M57) y no explica cómo se juega a propósito.
  - **Pausar el juego en cada paso:** más simple de programar pero más intrusivo, y el paso «pausa» no tendría sentido.
  - **Obligar a seguir el orden** (bloquear todo lo que no sea el control señalado): frustra a quien ya sabe y puede dejar el juego trabado si algo cambia (una torre que no alcanza de oro, un fantasma cancelado).
  - **Dejar solo las ayudas de la Wiki:** nadie la abre antes de jugar el primer nivel.
  - **Que el tutorial construya o empiece la oleada solo, «para mostrar»:** rompe «esperando que el jugador haga la acción» y toca el balance del nivel 1 (que no se debe tocar).
- **Qué cambia:** `01-spec.md` (M63, RF-570 a RF-578), `02-plan-tecnico.md` (M63), `03-tareas.md` (T330 y T331). **No cambia ningún dato de nivel ni de balance.**

## D-126 · El tutorial se activa, se apaga y se vuelve a ver en Opciones («Tutorial del nivel 1» y «Volver a verlo»), no en la Wiki ni en el menú principal
- **Fecha:** 2026-10-19 · **Estado:** decidida por Claude (Lucas dijo «decidí con criterio y justificalo»); **a la espera del OK de Lucas** · **Decidió:** Claude
- **Qué:** una fila en Opciones, debajo de «Mostrar números de daño»: una **casilla «Tutorial del nivel 1»** (apagada = no sale; volver a prenderla = sale de nuevo) y un botón **«Volver a verlo»** que borra la marca de «hecho» y dice «Se verá en el nivel 1». Funciona desde el menú principal y desde la pausa (RF-576).
- **Por qué:**
  - **Lucas pidió una opción en Opciones** «como la intro». La intro se apaga sola al verse una vez (`intro_seen`) y se vuelve a ver desde la Wiki porque es **una pantalla aparte** que se puede abrir en cualquier momento. **El tutorial no:** vive **dentro del nivel 1** y necesita la partida para tener algo que señalar; desde la Wiki habría que arrancar el nivel, y la Wiki vuelve a la Wiki (RF-500). Por eso el «volver a verlo» **no abre nada**: deja armado el tutorial para la próxima vez que se entre al nivel 1.
  - **Opciones es donde se busca «apagar algo».** Es el lugar de las demás preferencias (volumen, pantalla completa, números de daño, interfaz) y ya existe en el menú principal y en la pausa. Quien lo ve de más lo apaga ahí; quien lo salteó sin querer, lo prende ahí.
  - **Dos controles porque son dos pedidos distintos:** «no quiero verlo» (la casilla; no borra lo que ya hizo) y «quiero verlo otra vez» (el botón; borra la marca). Una sola casilla no los distingue: está prendida **incluso después de completarlo**, así que apagarla y prenderla para repetirlo no se descubre.
  - **Una sola fila:** el panel de Opciones ya no entraba en 720 de alto desde que se sumó «Interfaz» (M58): el panel medía 691 px sin la sección de pruebas y unos 780 con ella (cuenta mía: 691 medidos + 22 + 44 + 2 separaciones). Se agregó una fila compacta y se envolvieron las filas en un contenedor que se **desplaza** si no entran (RF-576); si entran, se ve igual que antes.
- **Alternativas descartadas:**
  - **Botón «Ver el tutorial» en la Wiki, como la intro:** ver arriba; obligaría a un nivel «de práctica» que nadie pidió.
  - **Botón en la tarjeta del nivel 1 de la selección:** es lo más cercano a donde se usa, pero toca las tarjetas de M58 (Insignias) y agrega un control a una sola de las quince. Queda anotado como posible mejora si Lucas lo prefiere.
  - **Botón en el menú principal:** cada botón le saca alto al logo (RF-331).
  - **Mostrarlo siempre que se entra al nivel 1:** cansa a quien rejuega la campaña (como el cartel de entrada, §13).
  - **Un botón «Tutorial» en el menú de pausa:** se puede entrar a Opciones desde la pausa; un botón más no aporta.
- **Qué cambia:** `01-spec.md` (RF-576), `scenes/ui/options_menu.gd`, `04-decisiones.md`. **Pregunta para Lucas:** ¿Opciones está bien, o prefiere el botón en la tarjeta del nivel 1?

## D-127 · El guardado suma `"tutorial_done"` y la opción `"tutorial_enabled"`; un guardado viejo con el nivel 1 ganado no lo ve; no se guarda el paso
- **Fecha:** 2026-10-19 · **Estado:** implementada en T330 · **Decidió:** Claude
- **Qué:** clave nueva y aditiva `"tutorial_done"` en la raíz del guardado (como `intro_seen`) y `"tutorial_enabled"` (por omisión `true`) en `settings`. Sin la clave, vale «hecho» si el guardado ya ganó el nivel 1 y «no hecho» si no; una clave booleana explícita manda. `SAVE_VERSION` sigue en 1 (RF-575).
- **Por qué:**
  - **Compatibilidad:** como con `collections`, `hall_total`, `intro_seen` y `ui_prefs`, una clave aditiva **no rompe** ni los guardados viejos ni una versión anterior del juego (la ignora). `tests/test_old_saves.gd` lo comprueba con los guardados de cada época.
  - **Quien ya ganó el nivel 1 no necesita aprender a jugar.** Sin la migración, todo jugador con progreso vería el tutorial la próxima vez que rejuegue el nivel 1: justo lo que Lucas no quiere («que no se repita si ya lo completó»). El nivel 1 ganado es la señal más fiable que ya tenemos (no se puede ganar sin construir). Una clave explícita `false` sí se respeta: es lo que escribe «Volver a verlo».
  - **Preferencia y progreso separados:** la opción (`settings`) es una preferencia como las demás; la marca (raíz) es progreso. Así «Volver a verlo» y la casilla no se pisan.
  - **Completar y saltar cuentan igual:** si lo salta es porque no lo quiere ver otra vez; si quiere, lo pide en Opciones.
  - **No se guarda el paso:** un tutorial de un minuto no justifica un estado más; si el jugador cierra el juego o reintenta a la mitad, empieza de nuevo (y puede saltarlo).
- **Alternativas descartadas:**
  - **`SAVE_VERSION` 2:** el cargador descarta los guardados de otra versión («se empieza de cero»): perdería todo el progreso de quien vuelva a una versión anterior.
  - **Sin migración (todos lo ven una vez):** molesta a todos los veteranos.
  - **Una sola clave en `settings`:** mezcla preferencia con progreso y no deja distinguir «lo apagué» de «lo completé».
  - **Guardar el paso actual:** estado de más para casi ningún beneficio.
- **Qué cambia:** `01-spec.md` (RF-575), `scripts/autoload/save_manager.gd`, `tests/test_old_saves.gd`.

## D-128 · Los pasos y los textos del tutorial viven en `data/tutorial/tutorial.json`; qué espera cada paso es del código; los textos son borrador hasta el OK de Lucas
- **Fecha:** 2026-10-19 · **Estado:** implementada en T330; los textos esperan el OK de Lucas · **Decidió:** Lucas (textos en un archivo de datos, fácil de retocar, con borrador y validador) / Claude (el formato)
- **Qué:** un JSON con `version`, `borrador`, `nivel`, los rótulos de la tarjeta (`interfaz`) y **dos listas de pasos**, `pc` y `celular`. Cada paso es `{"paso": <uno de los que conoce el juego>, "texto": …}`. El texto, el orden y cuáles se usan los cambia Lucas; **qué evento hace avanzar a cada paso** y qué control señala es del código (RF-571 a RF-574). Un validador en castellano (`TutorialData`, `tools/check_tutorial.gd`) revisa el archivo; un test revisa el oficial.
- **Por qué:**
  - **Textos fáciles de retocar sin tocar código** (P2 y el pedido). Los textos cortos también son un dato de interfaz con límites (2 líneas, 80 por línea, 160 en total) que se validan, como los de los niveles y los de la intro.
  - **Dos listas y no una con textos por modo:** los pasos **no son los mismos** (carrito, catálogo y tilde no existen en PC; elegir y colocar en un clic no existe en el celular), y un orden por modo es más claro de leer y de reordenar.
  - **Los pasos que existen son del código y los textos son del archivo:** poner las condiciones («cuando se construya una torre») en un JSON sería armar un lenguaje de scripts que nadie pidió (P4). El archivo elige entre pasos que ya funcionan.
  - **Obligatorios y orden:** sin `pause` + `resume` la partida quedaría en pausa; sin `place_tower` el tutorial dejaría de enseñar lo que Lucas pidió. El validador lo dice en castellano en lugar de dejar un tutorial roto.
  - **`"borrador": true` solo informa:** Lucas quiere los textos marcados hasta su OK, pero un tutorial que no se ve no se puede probar. Se ven en el juego, el archivo y el validador dicen «BORRADOR», y al aprobarlos se pasa a `false`.
  - **No repiten números** de otros datos (costos, tiempos): si cambia el precio de una torre, el tutorial no miente.
- **Alternativas descartadas:**
  - **Los textos en el código o en un `.tres`:** más difícil de retocar y de revisar; los demás textos del juego van en JSON.
  - **No cargar los textos hasta el OK** (como el lore, M52): Lucas pidió el tutorial funcionando; el borrador solo avisa.
  - **Un archivo por modo:** dos archivos para mantener sincronizados.
  - **Que el JSON defina el evento de cada paso:** ver arriba.
- **Qué cambia:** `01-spec.md` (RF-571 y RF-578), `CONTENIDO.md` (cómo retocar el tutorial), `data/tutorial/tutorial.json`, `scripts/logic/tutorial_data.gd`, `tools/check_tutorial.gd`.

## D-150 · Las láminas de la intro pasan a WebP: archivo sin pérdida en `assets/intro/` y calidad 0,90 al importar (≈4,0 MiB en vez de 17,88)
- **Fecha:** 2026-10-20 · **Estado:** aplicada (T390) · **Decidió:** Lucas (vio `art/intro-v1/peso/comparison.html` y aprobó la calidad 0,90). Cierra la parte pendiente de D-120 (la «D-124 reservada» se usó como D-150).
- **Qué:** las siete láminas son ahora `assets/intro/NN_nombre.webp` (mismo nombre base, 1920 × 1080). El archivo del repo es WebP **sin pérdida** (mismos píxeles que el PNG normalizado de antes, diferencia máxima 0) y cada `.webp.import` lleva `compress/mode=1` (con pérdida), `compress/lossy_quality=0.9` y `mipmaps/generate=false`. Los PNG originales siguen intactos en `art/intro-v1/sources/` y los de `assets/intro/` se borraron.
- **Por qué:** el recurso importado (lo que entra al .pck y a la APK) pasa de **17,88 MiB a 4,00 MiB (−78 %)**, que era el peso que dolía en el celular (H-22, T289). La pérdida es la ya medida y aprobada en D-120: PSNR medio 38,5 dB.
- **Mediciones (7 láminas, `.ctex` en `.godot/imported/`):**

| Variante | Recurso importado | Nota |
|---|---:|---|
| PNG, sin pérdida, sin mipmaps (T320, antes) | 17,88 MiB | píxeles idénticos |
| WebP en archivo + import sin pérdida (`mode=0`) | 16,01 MiB | no ahorra: Godot reguarda los píxeles |
| **WebP sin pérdida en archivo + import `mode=1` q0,90 (aplicada)** | **4,00 MiB** (4.190.444 B) | PSNR 38,5 dB, igual que lo aprobado |
| WebP con pérdida q90 en archivo + import `mode=1` q0,90 | 3,59 MiB | **descartada**: pierde dos veces (PSNR 37,1 dB, peor lámina 35,2 dB) |
| WebP con pérdida q90 en archivo + import `mode=1` q0,95 | 4,48 MiB | descartada: más pesada y también con doble pérdida |

  Por lámina (`.ctex`, B): 01 500.328; 02 937.300; 03 854.478; 04 794.078; 05 805.316; 06 933.446; 07 1.008.122. No se infla en Android: `compress/mode=1` guarda WebP dentro del `.ctex` (no es compresión de VRAM, no interviene `etc2_astc`). La APK real **no se generó** ni se midió (no se pidió); el número es el del `.ctex`.
- **Por qué el archivo es sin pérdida:** si el WebP del repo ya tuviera pérdida, Godot lo comprimiría otra vez al importar (doble pérdida, tabla de arriba). Con el archivo sin pérdida, lo que se ve es la compresión única que Lucas aprobó. El archivo pesa 2,1 a 2,9 MB (menos que el PNG, 2,8 a 4,0 MB) pero no entra al ejecutable.
- **Alternativas descartadas:**
  - **Calidad 0,95** (5,56 MiB, 40,2 dB): más fiel pero ~1,5 MiB más; Lucas eligió 0,90.
  - **Calidad 0,85** (3,04 MiB, 36,9 dB): ahorra ~1 MiB más, pero suaviza más el trazo fino.
  - **Sin cambio** (17,88 MiB): el peso en el celular era el problema.
  - **WebP con pérdida en el repo + import sin pérdida:** 16,01 MiB, no ahorra nada.
- **Mirado a ojo:** capturas de `IntroScreen` a 1280 × 720 de las láminas 1, 4 y 7: sin diferencias visibles ni bandas.
- **Qué cambia:** `assets/intro/*.webp(.import)`, `data/intro/intro.json`, `specs/intro/intro-editable.md`, `art/intro-v1/{pack.py,peso.py,manifest.json}`, tests de la intro, `01-spec.md` (RF-560), `02-plan-tecnico.md`, `03-tareas.md` (T390), `CONTENIDO.md`, `README.md`, `ONBOARDING.md`, `CHANGELOG.md`.
## D-130 · Un servicio único de cambio de escena (`SceneTransition`) con un núcleo sin dependencias y una capa fina en `GameFlow`
- **Fecha:** 2026-10-19 · **Estado:** implementada en T340 · **Decidió:** Lucas (una pantalla de carga general y reutilizable) / Claude (el diseño)
- **Qué:** una clase `SceneTransition` (`scripts/logic/scene_transition.gd`) que cambia de escena mostrando la capa de carga, y que **no nombra nada del juego** (ni autoloads, ni guardado, ni escenas, ni colores propios: todo se le pasa por propiedades). `GameFlow` la crea en `_ready`, le pone el tema de los menús, el mínimo y los colores, y manda **todos** sus cambios por `_change_scene`. Un test lee el archivo y falla si aparece un nombre del proyecto.
- **Por qué:** el pedido es reutilizarla en otros juegos; separar núcleo y conexión es lo que lo permite, y además deja probar el núcleo con una escena falsa (`swapper`) sin cortar la corrida de GUT (`.claude/rules/tests.md`).
- **Alternativas descartadas:**
  - **Un autoload propio:** un autoload más en `project.godot` y un orden de carga más; `GameFlow` ya es el dueño de los cambios de pantalla.
  - **Meterlo todo en `GameFlow`:** no se puede reutilizar y se prueba peor.
- **Qué cambia:** `01-spec.md` (RF-580, RF-581), `scripts/logic/scene_transition.gd`, `scripts/autoload/game_flow.gd`.

## D-131 · El defecto se corrige en dos capas: las funciones del flujo salen si hay un cambio en curso, y la ventana ignora la entrada
- **Fecha:** 2026-10-19 · **Estado:** implementada en T340 · **Decidió:** Claude
- **Qué:** (1) `GameFlow.is_changing()` y cada función que cambia de pantalla (`start_*`, `go_to_*`, `next_level`, `play_test`, `reload_current`) **sale antes de tocar el estado**. (2) Durante el cambio y unos cuadros después, `get_tree().root.set_disable_input(true)` descarta toques, mouse, teclas y «atrás»; la capa (control con `MOUSE_FILTER_STOP`) frena además el mouse. (3) El «atrás» de Android no simula `cancel` si hay un cambio en curso.
- **Por qué:** una sola defensa no alcanza. Solo el bloqueo de la ventana no protege si algo llama al flujo por código; solo la guarda no descarta los eventos acumulados que se entregan cuando la escena nueva ya está. `Viewport.disable_input` es el único bloqueo que corta también `_input`/`_unhandled_input` (un `Control` que cubre la pantalla no frena las teclas ni el «atrás»).
- **Alternativas descartadas:**
  - **Solo una capa de pantalla completa que come toques:** deja pasar teclas y «atrás», y no descarta lo acumulado.
  - **Desactivar los botones de la selección:** hay que hacerlo en cada pantalla y se olvida en la próxima.
  - **Solo un `bool` en `GameFlow`:** corrige este defecto pero no el «atrás» ni las teclas.
- **Qué cambia:** `01-spec.md` (RF-582, RF-583), `scripts/autoload/game_flow.gd`, `scripts/logic/scene_transition.gd`.

## D-132 · Carga en un hilo, con tiempo mínimo y gracia posterior medidos en tiempo real
- **Fecha:** 2026-10-19 · **Estado:** implementada en T340 · **Decidió:** Claude
- **Qué:** `ResourceLoader.load_threaded_request` y `load_threaded_get_status` cada cuadro; mínimo de 0,4 s con la capa visible; después de `change_scene_to_packed` se esperan 2 cuadros y 0,15 s con la entrada todavía bloqueada. Todo con `Time.get_ticks_msec`. Instanciar y el `_ready` de la escena nueva siguen en el hilo principal (Godot no permite otra cosa): ahí la barra se congela, y por eso el bloqueo sigue unos instantes.
- **Por qué:** el reloj real hace que la pausa y `Engine.time_scale` no cambien el comportamiento; el mínimo evita un destello de 1 cuadro en escenas livianas; la gracia absorbe los toques acumulados mientras el motor armaba la escena.
- **Alternativas descartadas:** `load()` directo (congela el cuadro y la capa no se llega a dibujar); usar `delta` (se estira con la pausa); un mínimo en `data/balance.tres` (es de interfaz, no de balance).
- **Qué cambia:** `01-spec.md` (RF-584, RF-585), `scripts/logic/scene_transition.gd`.

## D-133 · La pantalla de carga se dibuja por código y vive en una capa propia
- **Fecha:** 2026-10-19 · **Estado:** implementada en T340 · **Decidió:** Claude
- **Qué:** un `CanvasLayer` en la capa 128 con un fondo liso (el de los menús), el texto «Cargando…» (tema de los menús) y una barra (un riel y un tramo que va y viene; si hay avance real, el riel se llena). Sin escenas ni imágenes.
- **Por qué:** sin archivos que copiar, el núcleo se puede llevar a otro juego como un único `.gd`; el fondo liso se ve igual en PC y en el celular y no depende de cargar nada.
- **Alternativas descartadas:** una escena `.tscn` (dos archivos y rutas); el mapa de fondo de los menús (hay que armarlo, o sea, trabajo pesado justo mientras se carga).
- **Qué cambia:** `01-spec.md` (RF-580), `scripts/logic/scene_transition.gd`.
- **Enmienda condicionada (D-206/RF-703–706, 2026-10-23):** admitir textura opcional inyectada desde GameFlow solo después del anexo de medición en celular real al informe T454 y aprobación escrita de Lucas. La ficha T454 vigente no incluye esa medición. Se conserva el núcleo genérico, el respaldo liso y el bloqueo.

## D-134 · «Reintentar» también carga por la pantalla de carga, con la ruta de la escena actual
- **Fecha:** 2026-10-19 · **Estado:** implementada en T340 · **Decidió:** Claude
- **Qué:** `Game.restart` llama a `GameFlow.reload_current()`, que pide `SceneTransition.go(scene_file_path)` de la escena actual (si no tiene ruta, usa `reload_current_scene`).
- **Por qué:** es el mismo problema (un toque de más durante la recarga) y el mismo remedio.
- **Alternativas descartadas:** dejar `reload_current_scene` (un hueco en el bloqueo).
- **Qué cambia:** `01-spec.md` (RF-584), `scenes/game/game.gd`, `scripts/autoload/game_flow.gd`.
## D-135 · La animación de mejora es un solo efecto de sprites en 2 variantes (nivel 2 y nivel 3), teñido con el color de la torre
- **Fecha:** 2026-10-19 · **Estado:** implementada con arte provisional (T363, 2026-10-19; el arte definitivo espera el OK de Lucas y T364) · **Decidió:** Lucas (un efecto breve, distinto por nivel de mejora, liviano en el celular) / Claude (la forma)
- **Qué:** un atlas de 8 cuadros por variante («refuerzo» para el nivel 2, 0,5 s; «maestría» para el nivel 3, 0,7 s), dibujado claro y neutro. Un `Sprite2D` lo reproduce con un `Tween` sobre la región y el juego lo tiñe con `TowerVisual.upgrade_glow_color(id)`, que ya existe. Reemplaza al anillo de construir en las mejoras si la opción está prendida (RF-590).
- **Por qué:**
  - **Distinto por nivel sin multiplicar el arte:** 2 atlas sirven para las 11 torres; el tinte ya está resuelto para el brillo permanente.
  - **Liviano:** un nodo, sin `_process`, sin shaders ni partículas; se borra solo. En el celular el costo es casi nulo.
  - **Coherente con el resto de los efectos finitos** (M36): respetan la pausa y la velocidad y tienen tope.
- **Alternativas descartadas:**
  - **Un efecto propio por torre (11 × 2 atlas):** más peso en la APK (M62 acaba de bajar el de la intro) y más arte para aprobar, para una diferencia que el tinte ya da.
  - **Un efecto por familia de arte (A, B, C de la guía §7):** 6 atlas; el tinte alcanza. Queda como pregunta P-65-6.
  - **Partículas de Godot (`CPUParticles2D`):** nodos y trabajo por cuadro en el celular, y su forma es más difícil de aprobar con una muestra.
  - **Un shader sobre la torre (flash, borde brillante):** toca el material de la torre, que ya tiene el shader del brillo permanente; riesgo de pisar el aturdimiento.
  - **Solo reutilizar el anillo de RF-75:** es lo que hay hoy y no distingue el nivel.
- **Qué cambia:** `01-spec.md` (RF-590, RF-595), `EffectsLayer`, `Game._on_tower_upgraded`, `data/ui/mejoras.json`, `assets/sprites/effects/mejora/`.

## D-136 · El texto con lo que suma la mejora sale de los datos de la torre, con una tabla de estadísticas en un archivo, mostrando solo lo que cambió
- **Fecha:** 2026-10-19 · **Estado:** implementada (T361 y T363, 2026-10-19), con las recomendaciones de Claude en P-65-2, P-65-3 y P-65-5 hasta que Lucas conteste · **Decidió:** Lucas (un texto flotante con lo que suma la mejora) / Claude (cómo se calcula y se escribe)
- **Qué:** `UpgradeDeltas` (lógica pura) resta el nivel anterior al nuevo de `TowerData.levels` para cada campo de una tabla (`data/ui/mejoras.json`: campo, etiqueta, formato). Solo se muestran los que cambian, hasta 4 en 2 renglones, más una cabecera «¡Nivel N!» (RF-591).
- **Por qué:**
  - **Sin duplicar números** (P2): el texto se arma con los mismos `.tres` que usa el combate; si cambia el balance, el texto lo sigue solo.
  - **Las torres son distintas** (la tabla de la spec lo muestra): un texto fijo «+daño, +alcance» mentiría en la Disruptora, que no sube daño, o en el Francotirador, que en el nivel 2 solo sube daño.
  - **La tabla en un archivo:** sumar un campo nuevo a `TowerLevelData` (por ejemplo, un tipo de daño futuro) es agregar una línea, sin tocar código.
- **Alternativas descartadas:**
  - **Textos escritos a mano en cada `.tres`:** se desactualizan al balancear y repiten números.
  - **Mostrar todas las estadísticas, aunque no cambien:** ruido («+0 alcance»).
  - **Mostrar porcentajes:** exageran los valores bajos (Hielo 2→4 sería «+100 %»); queda como pregunta P-65-2.
  - **Mostrar costos o el total invertido:** no es «lo que suma la mejora» y ya está en el panel de la torre.
  - **Un renglón por estadística (hasta 4 renglones):** tapa demasiado mapa; con 2 por renglón son 3 en total.
- **Qué cambia:** `01-spec.md` (RF-591, RF-594), `scripts/logic/upgrade_deltas.gd`, `tools/check_mejoras.gd`, `tests/test_upgrade_deltas.gd`.

## D-137 · Una sola opción en Opciones, «Animaciones de mejora», prendida por omisión, que controla el efecto y el texto; clave aditiva en `settings`
- **Fecha:** 2026-10-19 · **Estado:** implementada (T363, 2026-10-19), con la recomendación de Claude en P-65-1 hasta que Lucas conteste · **Decidió:** Lucas (una opción para apagarlas, «como números de daño») / Claude (una sola casilla y la clave)
- **Qué:** casilla «Animaciones de mejora» debajo de «Mostrar números de daño» (RF-593); ajuste `"upgrade_fx"` en `settings`, sin subir `SAVE_VERSION`. Apagada: sin efecto ni texto, pero con el anillo y el sonido de siempre.
- **Por qué:**
  - **Opciones ya está justa en el celular** (M61, RF-555): una fila menos que dos.
  - **Independiente de los números de daño:** quien apaga los números por claridad quizá quiera igual ver la mejora, y al revés.
  - **Aditiva y prendida por omisión:** igual que `damage_numbers` y `tutorial_enabled`; un guardado viejo no se rompe y la novedad se ve.
  - **El sonido y el anillo no se apagan:** el jugador siempre tiene la confirmación mínima de que mejoró (como RF-132 con el combo).
- **Alternativas descartadas:**
  - **Colgarla de `damage_numbers`:** mezcla dos cosas y quien quiere ver los daños pero no la mejora no puede elegir.
  - **Dos casillas (efecto y texto):** más filas en el celular; queda como pregunta P-65-1.
  - **Sin opción:** Lucas pidió poder apagarlas.
- **Qué cambia:** `01-spec.md` (RF-593), `SaveManager.DEFAULT_SETTINGS`, `OptionsMenu`, `tests/test_old_saves.gd`, `CONTENIDO.md` y `CHANGELOG.md` cuando se programe.

## D-138 · La entrada del jefe es un destello en el mundo más un cartel de 1,6 s que no pausa, no mueve la cámara y se salta con un toque
- **Fecha:** 2026-10-19 · **Estado:** programada con arte provisional (T366/T368; el arte espera el OK de Lucas, T367/T369) · **Decidió:** Lucas (animación corta, que no pause de más ni bloquee, salteable) / Claude (la forma)
- **Qué:** dos partes (RF-597): un destello con grieta en la entrada del camino, en el instante en que nace el jefe, y un cartel arriba del mapa con su retrato, nombre y frase. La partida no se toca (RF-598) y un toque en el cartel lo retira (RF-599).
- **Por qué:**
  - **El jugador mira el mapa, no el centro de la pantalla:** el destello marca *dónde* entra y el cartel dice *quién* es; juntos duran menos de 3 s.
  - **No cambia el juego:** el jefe nace en el mismo instante y la partida no se pausa, así que el balance no se toca (el nivel 1 ya está ajustado, M59). Una entrada que pausara obligaría a rehacer los tiempos y a explicar por qué el reloj se detiene.
  - **El celular:** la cámara tiene zoom y desplazamiento propios (M58, M60); mover la cámara los pelea.
  - **Reutiliza lo que el jefe ya tiene** (retrato, nombre, color, frase): cero arte nuevo por jefe.
- **Alternativas descartadas:**
  - **Pausar o frenar el juego mientras dura (cinemática):** cambia cómo se juega la oleada final, molesta a quien repite el nivel y obliga a manejar la pausa dentro de la pausa; Lucas pidió que no pause de más.
  - **Acercar la cámara al jefe:** pelea con el zoom del celular y puede marear.
  - **Un pantallazo completo con el jefe en grande:** tapa el mapa; en el celular, la mitad de la pantalla.
  - **Retrasar el nacimiento del jefe hasta que termine:** cambia el tiempo de la oleada final.
  - **Reutilizar la tarjeta «Nuevo enemigo» (RF-134):** sale una sola vez en la vida del jugador, no es una entrada.
- **Qué cambia:** `01-spec.md` (RF-597 a RF-599, RF-602), `HUD` (el cartel), `EffectsLayer` (el destello), `Game._on_enemy_spawned`, `data/ui/entrada_jefes.json`, `assets/sprites/effects/jefe/`.

**Estado histórico:** reemplazada por D-188 a D-190 y RF-666 a RF-673 (2026-10-23); el piloto sin pausa ya no rige.

## D-139 · La entrada es un dato del enemigo (`EnemyData.entrance`), con la lista de niveles en el propio recurso; el piloto es solo el Jefe en el nivel 1
- **Fecha:** 2026-10-19 · **Estado:** programada con arte provisional (T366/T368; el arte espera el OK de Lucas, T367/T369) · **Decidió:** Lucas (piloto en el jefe del nivel 1, generalizable por datos) / Claude (dónde viven los datos)
- **Qué:** `BossEntranceData` (`levels`, `line`, `sound`) colgado de `EnemyData.entrance`. Vacío = el enemigo no hace entrada. El piloto: `boss.tres` con `levels = ["level_01"]`. Los tiempos y tamaños, en `data/ui/entrada_jefes.json`.
- **Por qué:**
  - **Lo que se agrega a `data/enemies/` ya aparece solo en el juego y en la Wiki** (`.claude/rules/datos.md`); la entrada sigue la misma costumbre: un enemigo nuevo con jefe lleva su entrada en su propio archivo.
  - **Generalizar es editar un dato:** vaciar `levels` o agregar una `entrance` al Coloso, sin código ni arte (el destello se tiñe con el color del enemigo).
  - **El piloto es una lista, no una rama de código:** `levels = ["level_01"]` se quita cuando Lucas lo apruebe.
  - **Números fuera del código** (P2) y **sin lenguaje de scripts** (P4): el archivo elige si hay entrada, dónde y qué frase; qué hace la animación es del código.
- **Alternativas descartadas:**
  - **Condicionar por `Rules.is_dangerous` (todos los peligrosos):** activaría el Jefe en 14 niveles y el Coloso de golpe, sin prueba piloto.
  - **Un archivo JSON aparte con todos los jefes:** otro lugar para mantener sincronizado con `data/enemies/`; se desactualiza si se agrega un jefe.
  - **Una condición `if enemy.id == "boss" and level == 1` en el código:** es el piloto, pero no se puede generalizar sin tocar código.
  - **Campos sueltos en `EnemyData` (`entrance_line`, `entrance_sound`…):** ensucia un recurso que usan todos los enemigos; un sub-recurso opcional lo deja limpio.
- **Qué cambia:** `01-spec.md` (RF-601), `scripts/data/enemy_data.gd`, `scripts/data/boss_entrance_data.gd`, `data/enemies/boss.tres`, `tests/test_content.gd`, `CONTENIDO.md`.

**Estado histórico:** reemplazada en alcance por D-189/D-191 y RF-668/RF-671 (2026-10-23); no elimina la posibilidad de reutilizar datos después de revisión.

## D-140 · «Entrada de los jefes» es una casilla de Opciones (clave aditiva `boss_entrance`, prendida por omisión); la tarjeta «Nuevo enemigo» espera y no se solapa
- **Fecha:** 2026-10-19 · **Estado:** programada con arte provisional (T366/T368; el arte espera el OK de Lucas, T367/T369) · **Decidió:** Lucas (activable y desactivable) / Claude (dónde y cómo se combina con lo que ya hay)
- **Qué:** casilla en Opciones debajo de «Animaciones de mejora» (RF-600), ajuste `"boss_entrance"` en `settings`, sin subir `SAVE_VERSION`. El cartel de aparición espera a que se retire el cartel de oleada, y la tarjeta RF-134 espera al cartel de aparición (RF-597).
- **Por qué:**
  - **Igual que las otras opciones de presentación** (`damage_numbers`, `tutorial_enabled`, M65): un guardado viejo no se rompe y la función se ve sin hacer nada.
  - **Tres cosas hablan del mismo jefe a la vez** (cartel de oleada «¡Llega el Jefe!», tarjeta «Nuevo enemigo» y la entrada): si salen juntas se pisan en pantalla y ninguna se lee. Una cola corta (cada una espera a la anterior) es lo más simple que las separa, sin tocar sus reglas.
  - **Una opción y no dos:** el destello y el cartel son una sola función para quien juega.
- **Alternativas descartadas:**
  - **Una opción en el menú principal o en la pausa:** Lucas pidió «como las otras opciones», que viven en Opciones.
  - **Reemplazar la tarjeta «Nuevo enemigo» por el cartel de aparición:** la tarjeta explica qué hace el enemigo en todos los enemigos y debe seguir.
  - **Que el cartel de aparición tape el de oleada:** se leerían mal los dos y el de oleada tiene más información (número de oleada).
  - **Mostrar la entrada solo la primera vez:** queda como pregunta P-66-2.
- **Qué cambia:** `01-spec.md` (RF-597, RF-600), `SaveManager.DEFAULT_SETTINGS`, `OptionsMenu`, `HUD.show_enemy_intro` (espera), `tests/test_old_saves.gd`.

**Estado histórico:** reemplazada por D-190 y RF-669/RF-670/RF-672 (2026-10-23); la tarjeta del jefe se omite según aclaración de Lucas y PR #59.

## D-141 · «Novedades de esta versión» es una pantalla propia sobre el menú principal, que sale sola una vez por versión y se vuelve a ver desde Opciones
- **Fecha:** 2026-10-19 · **Estado:** implementada (T371, T373, T374); el arte (T372) y los textos aprobados esperan el OK de Lucas · **Decidió:** Lucas (una pantalla al abrir el juego, una vez por versión, con opción para volver a verla) / Claude (la forma y dónde vive)
- **Qué:** una capa (`NewsScreen`, `CanvasLayer` como `CreditsScreen`) que `MainMenu` abre al terminar de armarse si corresponde (RF-603), con cabecera, título, lista desplazable de hasta 8 novedades y «Entendido» fijo (RF-604). Se vuelve a ver con un botón en Opciones → «Créditos y versión» (RF-607).
- **Por qué:**
  - **Es lo que Lucas pidió** («una pantalla al abrir el juego») y sigue el molde que ya conoce quien juega: la intro y el tutorial se muestran solos una vez y se piden de nuevo desde otro lugar.
  - **Una capa y no una escena nueva:** no cambia el flujo del menú ni de `GameFlow` (el menú sigue siendo el mismo árbol; la pantalla se abre y se cierra encima).
  - **El celular:** el menú principal ya tiene seis botones de 56 px (M61); un botón nuevo no entra. Opciones, en cambio, tiene la sección «Créditos y versión» y su panel se desplaza.
  - **Reutilizable:** como no depende de qué se cuenta, sirve igual para la presentación de la 1.0.0 y para las «Mejoras» de las siguientes (RF-609).
- **Alternativas descartadas:**
  - **Una tarjeta chica (aviso) en una esquina del menú:** se ignora; Lucas quiere una pantalla.
  - **Mostrarla al tocar «Jugar»:** la intro ya usa «Jugar» (RF-498); dos pantallas seguidas en el primer arranque cansan y la de novedades es la primera cosa que debería verse, no la última.
  - **Mostrarla en cada arranque:** molesta; Lucas pidió una sola vez por versión.
  - **Un artículo de la Wiki «Novedades»:** la Wiki explica el juego, no la versión, y casi nadie la abre al instalar.
  - **Un botón nuevo en el menú principal o en la pausa:** rompe el diseño del celular (M61).
  - **Una casilla en Opciones «No mostrar novedades»:** una opción más para algo que sale una vez; queda como pregunta P-67-7.
- **Qué cambia:** `01-spec.md` (RF-603, RF-604, RF-607, RF-608), `scenes/ui/news_screen.gd` (nuevo), `MainMenu`, `OptionsMenu`, `tests/`.

## D-142 · La última versión vista se guarda como `"news_version"` (texto) en la raíz del guardado; se compara por igualdad; un guardado viejo ve la presentación de la 1.0.0 una vez
- **Fecha:** 2026-10-19 · **Estado:** implementada (T371, T373) · **Decidió:** Lucas (guardar la última versión vista, compatible con guardados viejos) / Claude (la clave y la semántica)
- **Qué:** clave aditiva `"news_version"` (texto) en la raíz, como `intro_seen` y `tutorial_done`. Sin la clave, o con una que no es texto, vale `""`. Sale cuando `GameVersion.raw()` es distinta de ella y hay entrada aprobada (RF-603). Una entrada de tipo «mejoras» en un guardado nuevo se marca en silencio (RF-603 punto 4).
- **Por qué:**
  - **Compatibilidad:** `SAVE_VERSION` descarta los guardados de otra versión («se empieza de cero»); una clave aditiva **no rompe** ni los guardados viejos ni una versión anterior del juego (la ignora), igual que `collections`, `hall_total`, `intro_seen`, `ui_prefs` y `tutorial_done` (D-127). `tests/test_old_saves.gd` lo comprueba con los guardados de cada época.
  - **Una cadena y no un booleano:** hay que distinguir «vio la 1.0.0» de «vio la 1.1.0».
  - **Todos ven la 1.0.0 una vez:** un guardado viejo no tiene la clave y la 1.0.0 es una *presentación*; es lo que Lucas quiere para la salida.
  - **Igualdad exacta:** `config/version` es un texto que Lucas escribe; interpretarlo como número agregaría reglas (¿`1.0.0-rc1` es anterior a `1.0.0`?) para ganar muy poco. Si alguien vuelve a una versión anterior, la ve de nuevo: aceptable y raro.
  - **Los jugadores nuevos no ven los «Mejoras»:** una lista de cambios respecto de algo que nunca usaron no les sirve (pero sí ven la presentación).
- **Alternativas descartadas:**
  - **`SAVE_VERSION` 2:** el cargador descarta los guardados de otra versión y se perdería todo el progreso de quien vuelva a una versión anterior.
  - **Un booleano `news_seen`:** no distingue una versión de otra; habría que borrarlo en cada versión.
  - **Guardarla dentro de `settings`:** mezcla preferencia con progreso (lo mismo que se descartó en D-127).
  - **Comparar `X.Y.Z` como número y mostrar todo lo que se pasó entre la última vista y la instalada:** requiere ordenar versiones y juntar entradas; Lucas pidió «lo nuevo de la versión instalada».
  - **Marcar la versión al cerrar la pantalla:** quien cierra el juego a la mitad la vería de nuevo; la intro marca al abrirse (RF-498) y esto sigue ese criterio.
- **Qué cambia:** `01-spec.md` (RF-603, RF-606), `scripts/autoload/save_manager.gd`, `tests/test_old_saves.gd`.

## D-143 · El contenido vive en `data/novedades/novedades.json`, una entrada por versión, con borrador y validador; el juego no lee `CHANGELOG.md`
- **Fecha:** 2026-10-19 · **Estado:** implementada (T371, T374); la entrada 1.0.0 está cargada como borrador, a la espera del OK de Lucas · **Decidió:** Lucas (contenido en un archivo de datos fácil de retocar, presentación primero y «Mejoras» después) / Claude (el formato)
- **Qué:** un JSON con rótulos de interfaz y una lista `versiones`, de la más nueva a la más vieja; cada entrada con `id`, `tipo` (`presentacion` o `mejoras`), `borrador`, título, subtítulo, cabecera y de 1 a 8 novedades con título, texto e ícono opcional (RF-605). Una entrada en borrador no sale sola, pero se ve desde Opciones con un rótulo (RF-603, RF-607).
- **Por qué:**
  - **Fácil de retocar sin tocar código** (P2) y con la misma costumbre que `intro.json` y `tutorial.json`, que Lucas ya conoce, con límites de largo validados en castellano.
  - **Una entrada por versión, todas en el mismo archivo:** agregar una versión es pegar un bloque al principio (RF-609); las viejas quedan como historial.
  - **`CHANGELOG.md` es otra cosa:** 75 secciones de cambios técnicos por tarea, pensado para el repositorio. Lo que se muestra al jugador es una selección corta de 8 ítems como máximo; automatizarlo daría una lista larga e inentendible. El `CHANGELOG` sigue siendo la **fuente** para escribir las novedades, a mano.
  - **El borrador protege la salida:** como con el tutorial (D-128), Lucas quiere ver el texto antes de aprobarlo; acá además la pantalla se abre sola, así que *no* sale mientras sea borrador (se ve desde Opciones).
- **Alternativas descartadas:**
  - **Leer y recortar `CHANGELOG.md` en tiempo de ejecución:** frágil (depende del formato del markdown), largo y en tono técnico.
  - **Un archivo por versión (`novedades_1.0.0.json`):** más archivos para mantener y para listar; con 8 ítems por versión no hace falta.
  - **Los textos en el código o en un `.tres`:** más difícil de retocar y de revisar.
  - **No cargar los textos hasta el OK de Lucas (como el lore, M52):** Lucas necesita verla funcionando para aprobarla; el borrador resuelve las dos cosas.
  - **Que el JSON defina el diseño de la pantalla (colores, posiciones):** es del código; el archivo solo trae contenido.
- **Qué cambia:** `01-spec.md` (RF-605, RF-609), `CONTENIDO.md` (cómo agregar una versión), `data/novedades/novedades.json`, `scripts/logic/news_data.gd`, `tools/check_novedades.gd`.

## D-144 · Dispara el cambio de `config/version` **con** una entrada aprobada; `beta`, el modo de pruebas y el editor no la disparan; si falta la entrada, no sale una pantalla vacía
- **Fecha:** 2026-10-19 · **Estado:** implementada (T371, T373) · **Decidió:** Lucas (usar `config/version`; no en modo de pruebas ni en el editor) / Claude (qué cuenta como «hay novedades»)
- **Qué:** `NewsFlow.should_auto_show(raw_version, seen_version, entry, dev_enabled, in_editor, new_save)` es verdadero si la versión instalada no está vacía y difiere de la vista, existe una entrada aprobada y válida con ese `id`, no se está en el modo de pruebas ni en el editor, y no es el caso «mejoras + guardado nuevo» (que se marca en silencio). Sin entrada, el menú abre normal y **no** se marca nada (RF-603).
- **Por qué:**
  - **`config/version` es la única fuente de la versión** (RF-554): la misma que ya muestra «Créditos y versión». No hay un segundo número para mantener.
  - **`beta` no dispara:** hoy el juego es beta y cada compilación se probaría con la misma pantalla; con la 1.0.0, la presentación sale una vez y se acabó.
  - **Sin entrada, silencio:** si Lucas sube la versión y no escribió las novedades, es mejor un menú normal (más un aviso en `tools/check_novedades.gd`) que una pantalla vacía o con texto equivocado.
  - **Modo de pruebas y editor:** son las formas de trabajar sobre el juego, no de jugarlo; la pantalla lo interrumpiría en cada arranque. El modo de pruebas ya usa un guardado aparte (RF-181).
  - **Recordatorio, no obstáculo:** una prueba que fallara al subir la versión sin entrada bloquearía una exportación; un aviso del validador y la lista de T375 alcanzan.
- **Alternativas descartadas:**
  - **Disparar con cualquier cambio de versión y mostrar lo que haya:** pantalla vacía o desactualizada.
  - **Inferir las novedades comparando versiones o el `CHANGELOG`:** ver D-142 y D-143.
  - **Detectar «primera instalación» con otra marca:** ya se deduce del guardado (ningún nivel ganado, intro sin ver) y solo hace falta para las «mejoras».
  - **Una prueba que falle si falta la entrada de la versión:** ver arriba.
- **Qué cambia:** `01-spec.md` (RF-603, RF-608), `scripts/logic/news_flow.gd`, `MainMenu`, `tests/test_news_flow.gd`.
## D-102 · Antes de la primera escritura de cada ejecución, el juego copia el `save.json` existente a `save_respaldo_<versión>.json`: una copia por versión de la build, en silencio, sin pisar nunca una anterior
- **Fecha:** 2026-10-16 · **Estado:** Propuesta (a la espera del OK de Lucas a la spec M60); la implementación es T281 · **Decidió:** Lucas (que haya copia automática antes de la primera escritura y que nunca pise una anterior) / Claude (el nombre, el criterio de «una por versión», el tope, el silencio y los casos de borde; Lucas puede cambiarlos)
- **Qué:** en `SaveManager.save()`, antes de abrir `save.json` para escribir y **una sola vez por ejecución**, si `save_path` es el guardado normal y el archivo existe y no está vacío, se copia **byte a byte** (sin interpretarlo) a `user://save_respaldo_<versión>.json`, donde `<versión>` sale de `application/config/version` (nueva clave en `project.godot`, valor `1.0.0`). Si ese archivo ya existe, no se hace nada. La copia pasa por un `.tmp` y un renombrado. Tope de 10 respaldos. Si falla, `push_warning` y el guardado sigue. El modo de pruebas y los tests no generan copias. Detalle en `01-spec.md` M60 (RF-520 a RF-522).
- **Por qué:**
  - **El motivo es real y está medido:** la primera apertura de la build nueva sobre un guardado sin `intro_seen` **reescribe el archivo** apenas se abre la intro (T268a §0.4 y §4, RF-498), y ese primer `save()` descarta las claves que la build no conoce (§5.6) y pisa los archivos dañados (§5.7). Sin copia previa, el original del tester se pierde por solo abrir el juego.
  - **Una copia por versión de la build** y no «una por ejecución» ni «una por día»: lo que se quiere conservar es **el estado en que la build anterior dejó el archivo**, y eso es un único momento por cada build nueva. Una copia por ejecución llenaría el tope con copias casi idénticas de la misma sesión de juego y, al llegar al tope, dejaría de proteger justo cuando llega la build siguiente.
  - **Con la versión en el nombre, Lucas sabe qué es cada copia** (`save_respaldo_1.0.0.json` es «lo que había antes de que 1.0.0 lo tocara») y puede restaurar la que quiera. El nombre termina en `.json`, así se abre con doble clic y con `tools/verify_save.gd`.
  - **Nunca pisar = no existe ninguna ruta que borre o sobrescriba un respaldo final**, ni siquiera si el `save.json` cambió: lo que vale es el **más viejo**. Por eso también el `.tmp`: un corte de luz a mitad de la copia no deja un respaldo incompleto con el nombre final, que después bloquearía para siempre las copias de esa versión.
  - **Se copian los archivos dañados** (son justo los que el primer guardado destruye) **y no los de 0 bytes** (no hay nada que conservar).
  - **Si la copia falla, se guarda igual:** el progreso nuevo del jugador vale más que la red de seguridad; el `push_warning` queda en el registro para que se vea. No se reintenta en la misma ejecución para no llenar el log.
  - **Silencioso:** nadie pidió un aviso, el jugador no tiene qué hacer con él, y un cartel «se hizo una copia» en la primera apertura asusta más de lo que ayuda (Lucas, que lo recomendó así, lo puede cambiar).
  - **En la misma carpeta que `save.json`** (`JuegoA`, la que ya usa Lucas para respaldar a mano en T268a §6): no hay que aprender una ruta nueva. En Windows, `%APPDATA%\Godot\app_userdata\JuegoA`; en Linux, `~/.local/share/JuegoA`.
  - **Solo el guardado normal:** el modo de pruebas tiene su propio `save_pruebas.json` (RF-181) y Lucas pidió que nunca toque el real; los tests usan `user://test_*.json` y no pueden ensuciar la carpeta real (`.claude/rules/tests.md`).
  - **Tope de 10 conservando las más viejas:** evita que la carpeta crezca sin límite si alguien sube la versión en cada build, y mantiene lo que más importa (lo original).
- **Alternativas descartadas:**
  - **`save.json.bak` (un solo archivo):** es lo más simple, pero obliga a decidir «¿se pisa o no?». Si se pisa, la segunda build destruye el original (lo contrario de lo pedido); si no se pisa, la segunda build ya no tiene copia propia y nadie sabe de qué build es la que hay. Además la extensión `.bak` no se abre con doble clic en Windows.
  - **Copias numeradas (`save.1.json`, `save.2.json`, …) en cada ejecución:** conservan todo, pero se llenan en pocas sesiones con copias casi iguales y no dicen de qué build son.
  - **Una copia por ejecución con rotación (la nueva reemplaza a la más vieja):** pisa lo más valioso, que es lo original.
  - **Nombre con la fecha** (`save_2026-10-16.json`): dice cuándo pero no de qué build, y dos builds el mismo día se pisan o se confunden.
  - **Nombre con un hash del contenido:** evita duplicados pero es ilegible para Lucas y obliga a leer y calcular el hash del archivo en cada guardado.
  - **Versión sacada del código (una constante en `save_manager.gd`):** hay que acordarse de subirla en dos lugares; `application/config/version` es el lugar que Godot ya ofrece para esto y se puede leer también desde el exportador.
  - **Subcarpeta `respaldos/`:** más prolija, pero obliga a crear la carpeta (otro punto de falla) y a Lucas a buscar en dos lugares. Queda como pregunta P2 de M60.
  - **Copiar al cargar (`load_save`) en vez de al guardar:** copiaría también en cada apertura en la que el jugador solo mira el menú, y sin escritura no hay nada que proteger. Copiar justo antes de escribir hace que la copia coincida con el último estado intacto.
  - **Avisar al jugador en pantalla:** descartado por ahora (ver Por qué).
  - **Bloquear el guardado si la copia falla:** el jugador no podría guardar por un problema que no es suyo (disco lleno, antivirus).
  - **Reintentar en cada `save()` si falló:** un aviso por cada guardado llena el registro sin ayudar.
  - **Depender solo del respaldo manual (T268a §6):** sigue siendo obligatorio para el archivo real del tester, pero el tester puede abrir el juego antes de que alguien lo respalde, y los demás jugadores nunca lo harían.
- **Límites aceptados:** si dos builds comparten la misma `config/version`, la segunda no hace copia propia (se conserva la primera); subir la versión es un paso manual de cada build de envío. En Android la carpeta es privada de la app, así que la copia existe pero Lucas no la alcanza sin herramientas, y una APK con otro paquete empieza vacía igual (T268a §5.3).
- **Qué cambia:** `01-spec.md` (M60, RF-520 a RF-522; nota en RF-115), `02-plan-tecnico.md` (M60 y §7.1), `03-tareas.md` (T281 nueva; T268 actualizada), `12-plan-t262-t268.md` (estado), `CHANGELOG.md` y `ONBOARDING.md`. **No cambia ningún código, dato ni asset todavía:** eso es T281.

## D-103 · En el nivel 9, los tres escombros comunes pasan de 50 % a 100 % de dar su recurso, para que el Mortero se pueda comprar; no se toca ningún otro número ni nivel
- **Fecha:** 2026-10-16 · **Estado:** Propuesta (a la espera del OK de Lucas a la spec M61); la implementación es T282 y la validación final, T283 · **Decidió:** Lucas (subir la probabilidad de recursos en el nivel 9) / Claude (que sea solo la letra `e`, el criterio de «alcanzable», las opciones de respaldo y la medición; Lucas puede cambiarlos)
- **Qué:** en `data/levels/level_09.json`, la leyenda `e` (`escombro` con `"recursos":1.0`) pasa de `"probabilidad":50.0` a `"probabilidad":100.0`. Las tres casillas `e` del 9 (3,2), (14,2) y (7,8) entregan siempre su recurso: demolerlas (3 × 90 = 270 de oro) da **3 recursos**, justo lo que cuesta el Mortero (300 de oro + 3 recursos, RF-420). Detalle en `01-spec.md` M61 (RF-523 a RF-525).
- **Por qué:**
  - **Está medido que hoy no se alcanza** (T245, punto 4): el 9 no tiene minas ni bosques; los únicos recursos vienen de demoler; lo máximo que juntó el bot fueron 2, y con tres sorteos al 50 % las chances de sacar los 3 son 1 en 8. Un debut del Mortero que casi nunca se puede comprar contradice el motivo de Q-21 («el mejor cañón»).
  - **Lo mínimo que lo arregla:** un número en un archivo de un nivel. Cambia lo que se pidió y nada más, así que el resto del balance (que acaba de ajustarse en T279 y todavía espera a Lucas en T280) no se mueve.
  - **No se cuenta con la ruina de la pieza:** RF-428 dice que, con la pieza pendiente, la ruina entrega la pieza y ningún recurso. Esa corrección a la lectura de T245 es la razón de que haga falta el 100 % en los **tres** escombros y no en dos.
  - **El sorteo no se corre de lugar:** con `probabilidad` 100 el removible entrega siempre, pero sigue consumiendo el generador con semilla en el mismo orden (RF-417); el resto del azar de la partida queda igual.
  - **Es un dato del nivel:** RF-398 permite sobrescribir la probabilidad por letra, así que no hace falta tocar la clase `escombro`, que usan los niveles 8 y 10 a 15.
- **Alternativas descartadas:**
  - **Subir la probabilidad de la clase `escombro` en `data/obstaculos.json`:** cambiaría también el 8 y los niveles 10 a 15, justo los que están al borde (13 = 5, 14 = 3, 15 = 2 vidas).
  - **Dos escombros al 100 % y uno al 50 %:** deja el Mortero otra vez librado al azar.
  - **Agregar una mina o un bosque al 9:** es rediseñar el mapa y las oleadas; mucho más grande que lo pedido.
  - **Bajar el costo de recursos o de oro del Mortero:** cambia el Mortero de todos los niveles que lo ofrecen, no solo del 9 (opción C de RF-525).
  - **Que la ruina de la pieza dé siempre un recurso, aun pendiente:** da margen de 1, pero contradice RF-428; queda como opción B si la medición lo pide.
  - **Bajar el costo de demoler solo en el 9 (opción A):** puede hacer falta si la medición muestra que alcanzar el Mortero cuesta demasiadas vidas; se decide con datos y con Lucas, no antes.
- **Límites aceptados:** (1) 270 de oro de demoliciones más 300 del Mortero son 570 de oro en un mapa de 320 de arranque: **alcanzar** el Mortero no garantiza **poder permitírselo sin perder vidas**; se mide en T282 y lo juzga Lucas en T283. (2) La primera vez hay exactamente 3 recursos: quien pague un Francotirador con su segunda forma (120 + 1 recurso) ya no llega al Mortero en esa partida. (3) El panel dirá «Puede dar 1 recurso (100 %)», con la redacción de siempre. (4) Las vidas del bot no predicen las de una persona.
- **Qué cambia:** `01-spec.md` (M61, RF-523 a RF-525; nota en RF-420), `02-plan-tecnico.md` (M61), `03-tareas.md` (T282 y T283 nuevas), `09-decisiones-pendientes-v1.md` (nota en Q-21), `CHANGELOG.md` y `CONTENIDO.md`. **No cambia ningún código, dato ni asset todavía:** eso es T282.

## D-160 · Con la partida en pausa, el carrito y la demolición del celular se apagan; no se puede «planear» en pausa
- **Fecha:** 2026-10-20 · **Estado:** implementada (T401) · **Decidió:** Lucas (respuesta a D10 del informe T289: «bloquear el carrito en pausa»; además quiere pensar para qué sirve la pausa, sin apuro) / Claude (que también se apague la demolición y cómo se avisa)
- **Qué:** `MobileHud.set_paused(true)` cierra el catálogo, deja el carrito y el botón de demolición con el estilo de apagado y corta sus acciones (`_on_cart_pressed`, el toque soltado sobre la demolición y `open_catalog`); la línea de abajo dice «En pausa: seguí la partida para construir». `Game` lo conecta a `pause_changed`, así vale para el botón, el menú de pausa, el cartel de entrada y la pausa en segundo plano.
- **Por qué:**
  - **Es lo que Lucas decidió** y lo que RF-104 ya decía para la PC: en pausa no se construye. Antes, en el celular, el carrito dejaba **elegir** una torre y el fantasma, y el error aparecía recién al confirmar: una regla que falla tarde.
  - **La demolición es otra forma de gastar oro:** dejarla viva en pausa sería la misma trampa por la otra puerta.
  - **El aviso en la barra** evita que el jugador crea que el botón se rompió; es un texto, no un control nuevo.
- **Alternativas descartadas:**
  - **Dejar poner el fantasma en pausa y que la tilde diga «En pausa»** (la segunda opción de D10): es lo que T262 echaba de menos (planear con calma), pero cambia para qué sirve la pausa, y Lucas quiere pensarlo antes. Queda como idea futura.
  - **Ocultar el carrito en pausa:** el botón desaparece y vuelve, y su lugar arrastrado cambia el diseño; apagado se entiende más rápido.
  - **Pausar sin tocar la interfaz y dejar que `can_build` falle:** es lo que había.
- **Límites aceptados:** probado con la escena y toques simulados, **no en un celular real**.
- **Qué cambia:** `01-spec.md` (M68, RF-610 y RF-611), `02-plan-tecnico.md` (M68), `03-tareas.md` (T401), `CHANGELOG.md`

## D-161 · «Ver todo» en PC: botón igual que en el celular y una tecla propia (acción de input `view_all`, la V)
- **Fecha:** 2026-10-20 · **Estado:** implementada (T402); **la parte del botón de PC fue enmendada por D-192 (2026-10-23)**, la tecla sigue vigente · **Decidió:** Lucas («botón y combinación de teclas, configurable, ambos») / Claude (la V por omisión, los choques y que valga en pausa)
- **Qué:** el botón de la PC (RF-545) se ve con otro zoom **o** con el mapa corrido, como en el celular; la acción `view_all` (V) hace lo mismo y la tecla se cambia desde Opciones con un botón que espera la próxima tecla.
- **Por qué:**
  - **Ya había un botón, pero solo con el zoom mínimo y el mapa corrido.** Quien acerca con la rueda no tenía cómo volver salvo la rueda hacia atrás; ahora tiene botón y tecla.
  - **Una acción de `InputMap` y no una tecla escrita en el código:** es lo que Godot ofrece para remapear y es como ya están `pause` y `upgrade`.
  - **V por omisión:** libre (las teclas `1` a `0`, `Tab`, `Espacio`, `P`, `F`, `U`, `S`, `Esc` están usadas), mnemotécnica («Ver»).
  - **Vale en pausa:** mover la cámara no cambia la partida, y en pausa es cuando uno mira el mapa con calma.
  - **Se rechazan las teclas ocupadas** con un aviso, en vez de dejar dos acciones en la misma tecla.
- **Alternativas descartadas:**
  - **Combinaciones con modificadores (Ctrl+V…):** más difícil de capturar y de explicar; «combinación» se entendió como una tecla elegible. Si Lucas quiere modificadores, se agrega.
  - **Un menú general de teclas:** mucho más grande que lo pedido (idea para el backlog).
  - **Dejar el botón como estaba (solo zoom mínimo):** no resuelve el caso de la rueda.
- **Límites aceptados:** solo se configura una tecla simple (sin modificadores) y una sola por acción; no se probó con teclados que no sean QWERTY (se guarda el código físico, así la V es la misma tecla física en cualquier distribución).
- **Qué cambia:** `project.godot` (acción `view_all`), `01-spec.md` (M68, RF-612 a RF-614; nota en RF-545), `02-plan-tecnico.md`, `03-tareas.md` (T402), `CHANGELOG.md`, `ONBOARDING.md`

## D-162 · La tecla de «Ver todo» se guarda en `ui_prefs` como un campo aditivo, sin tocar `SAVE_VERSION`
- **Fecha:** 2026-10-20 · **Estado:** implementada (T402) · **Decidió:** Lucas (que sea configurable, sin romper guardados) / Claude (dónde y cómo)
- **Qué:** `UiPrefs.view_all_key` (entero, el código físico), con la V por omisión; `to_dict` lo escribe y `read` lo valida (entero positivo que no sea `Esc` ni un modificador). Ausente = V sin aviso; inválido = V con `push_warning`. `SaveManager` aplica la tecla al cargar y al guardar las preferencias (`ViewAllBinding.apply`).
- **Por qué:**
  - **Aditivo, como `demolish_side` (RF-542), `intro_seen` y `news_version`:** `SAVE_VERSION` descarta los guardados de otra versión («se empieza de cero»); un campo más no rompe nada ni a los guardados viejos ni a una versión anterior del juego.
  - **`ui_prefs` ya es el lugar de las preferencias de interfaz** (RF-508), con su lectura defensiva y sus tests.
  - **Código físico y no la letra:** la misma tecla del teclado en cualquier distribución.
- **Alternativas descartadas:**
  - **Guardarla en `settings`:** `settings` trae sus valores por omisión en `DEFAULT_SETTINGS` y se valida por tipo; mezclaría una preferencia de interfaz con el volumen.
  - **Un archivo aparte (`user://input.cfg`):** otro archivo que respaldar y que se desincroniza del guardado.
  - **Subir `SAVE_VERSION`:** perdería el progreso de todos para guardar un entero.
- **Qué cambia:** `01-spec.md` (RF-615), `02-plan-tecnico.md` (M68), `03-tareas.md` (T402), `tests/test_view_all_binding.gd`

## D-163 · «Mejorar» muestra el antes → después con `UpgradeDeltas` y `data/ui/mejoras.json` (opción C de T350)
- **Fecha:** 2026-10-20 · **Estado:** implementada (T403, T404) · **Decidió:** Lucas (la opción C) / Claude (dónde se muestra y cuántas estadísticas)
- **Qué:** `UpgradeDeltas.before_after` / `preview` devuelven, para las mismas estadísticas que `compute`, el valor antes y después (con la escala de la tabla) y el texto «daño 5 → 8». El panel de la PC lo muestra encima de «Mejorar»; el celular, como un renglón más de la barra de abajo.
- **Por qué:**
  - **Reusa lo que ya existe (P2, P10):** la tabla de estadísticas, su orden, la tolerancia y el tope ya los ajusta quien toca `mejoras.json`; mostrar la misma lista antes de pagar y después de mejorar evita que el jugador vea dos cosas distintas.
  - **Decidir con información:** hoy el botón dice solo el costo; el jugador no sabe qué compra.
  - **En el celular, un renglón de la barra y no dentro del botón:** el botón mide 196 × 84 px y ya tiene dos renglones; la barra tiene ancho de sobra.
- **Alternativas descartadas:**
  - **Poner el detalle en la ayuda (tooltip) del botón:** en el celular no hay pasar-el-mouse.
  - **Mostrar todas las estadísticas, también las que no cambian:** ruido; se pierde lo que importa.
  - **Un archivo de datos nuevo:** `mejoras.json` ya existe y es del mismo asunto.
- **Límites aceptados:** el panel de la PC crece unas dos líneas; el texto del celular se mide a 1280 × 720 en un test de existencia, **no con una captura en un celular real**.
- **Qué cambia:** `scripts/logic/upgrade_deltas.gd`, `scenes/ui/tower_panel.gd`, `scenes/game/mobile_hud.gd`, `01-spec.md` (RF-616 a RF-618), `tests/test_upgrade_preview.gd`

## D-164 · La franja de borde de 56 px de RF-507 se saca de la spec; «te sobra oro» queda descartada y el consejo en la derrota pasa a M70
- **Fecha:** 2026-10-20 · **Estado:** implementada (T405) · **Decidió:** Lucas (D4 del informe T289 y propuestas A y B de T350)
- **Qué:** RF-507 ya no habla de la franja, y se borra el dato `franja_px` de `data/ui/mobile_ui.json` y de `MobileUiConfig`. La propuesta B («te sobra oro») queda descartada en §13. La A se reencuadra como «qué torre conviene para las oleadas» y se hace en M70. El `README.md` pasa de 9 a 11 torres.
- **Por qué:**
  - **La franja no se usaba en ningún lado** (T289, H-14 f): los botones se pegan al borde y quedan encima del mapa. Un dato que nadie lee confunde a quien edite el archivo.
  - **B y A:** decisión de Lucas; no se vuelve a proponer B.
- **Alternativas descartadas:** reservar de verdad la franja (achicar el mapa a los costados): Lucas prefirió sacarla.
- **Qué cambia:** `01-spec.md` (RF-507, M60, §13), `02-plan-tecnico.md`, `CONTENIDO.md`, `README.md`, `specs/tareas/informes/T289-auditoria-mobile-implementado.md` (§7), `CHANGELOG.md`

## D-165 · [parte de jefes RETIRADA 2026-10-23] El atlas del efecto de mejora se integra en `Sprite2D` (un solo efecto teñido por `modulate`, mezcla normal)
- **Fecha:** 2026-10-20 · **Estado:** vigente solo para `UpgradeEffect` (T411–T415). El arte y el código del concepto viejo de jefes no estaban aprobados para la presentación nueva y se retiraron en T461 (2026-10-23): `BossEntranceBurst`, `BossEntranceCard` y sus tres PNG ya no están en el juego. La presentación nueva sigue M66/T448; no reutiliza esos recursos. · **Decidió:** Lucas (aprobó el estilo de las muestras de mejora T362; el piloto viejo de jefes no fue aprobado) / Claude (cómo se conecta al código de mejora)
- **Qué:** `UpgradeEffect` usa únicamente `upgrade_l2.png` / `upgrade_l3.png`, importados sin mipmaps. Los comportamientos de mejora (`Tween`, sin `_process`, opción, pausa y velocidad) no cambian.
- **Por qué:**
  - **Un `Sprite2D` con `hframes`/`vframes` es lo más barato** que hay en Godot para un atlas: un nodo, una textura, cero código por cuadro más allá de elegir el número. Cumple RF-595 y RF-629 sin gastar en dibujar curvas cada cuadro, que es lo que hacía el `_draw` provisional.
  - **`modulate` y mezcla normal:** las muestras de mejora fueron revisadas multiplicadas por el color de la torre (`upgrade_glow_color`); la mezcla aditiva nunca se vio en Godot (Codex lo dejó como «no verificado»).
  - **Las opciones siguen mandando:** el efecto de mejora solo se crea con su opción prendida (RF-596).
- **Alternativas descartadas:**
  - **Un `AnimatedSprite2D` con `SpriteFrames`:** más nodos y recursos por una animación que el `Tween` ya mueve (y que se congela con la pausa y acompaña la velocidad sin trabajo extra).
  - **Mezcla aditiva:** sin revisión visual en Godot; se puede probar después con un cambio de una línea.
  - **Efecto distinto por familia de torre:** sigue siendo P-65-6; se aprobó el efecto único teñido.
- **Qué cambia:** `01-spec.md` (M71 solo para mejoras; los RF-626/627 de jefes quedan retirados y no se reutilizan), `02-plan-tecnico.md`, `03-tareas.md` (T410 a T415; los restos de jefe se retiraron en T461), `scenes/effects/upgrade_effect.gd`, `assets/sprites/effects/mejora/`, `CHANGELOG.md`, `CONTENIDO.md`, `README.md`, `ONBOARDING.md`.

## D-176 · Importar los atlas de M71 a media resolución y compensar su escala *(vigente solo para los dos atlas de mejora; el destello del jefe quedó retirado el 2026-10-23)*
- **Fecha:** 2026-10-20 · **Estado:** aprobada para optimización y medición (T414) · **Decidió:** Lucas (autorizó reducir atlas para RF-629) / Codex (importación y compensación).
- **Qué:** `process/size_limit` de 384 en los dos atlas de mejora. El límite de 512 del destello quedó retirado junto con el concepto de jefes en T461; sus PNG ya no están en `assets/`. Se mantiene el tamaño visual de los atlas de mejora con escala 2 y el punto de pies con el offset reducido a la mitad antes de escalar.
- **Por qué:** reduce de 835.584 a 208.896 texels entre los dos atlas (75 %), sin eliminar poses ni cambiar tiempos. La reducción de memoria es concreta; la mejora de tiempo por cuadro debe medirse y no se presupone.
- **Alternativas descartadas:** regenerar el arte aprobado; quitar cuadros; cambiar las reglas o la cola del cartel y de «Nuevo enemigo» para favorecer el banco.
- **Medición:** una partida, 200 enemigos, 60 torres realmente construidas, semilla fija, pares con/sin efecto, preferencias y guardados aislados. Jefe conocido solo en memoria en ambos lados para evitar que la tarjeta «Nuevo enemigo» y su cola sesguen la comparación. Promedio de seis segundos y ventana activa simétrica. Los números antiguos con dos partidas o 8–9 torres no son comparables.
- **Límites:** no se certifica aspecto en celular real ni se atribuye toda variación de proceso a la textura; se registra cualquier incumplimiento RF-629 y la base por debajo de 60 FPS.
## D-170 · Integrar el arte aprobado de Novedades sin publicar la 1.0.0
- **Fecha:** 2026-10-20 · **Estado:** Aceptada · **Decidió:** Lucas (aprobación del arte y encargo de T375); Codex (detalle de integración).
- **Qué:** copiar los diez `news_*.png` de `art/t372-muestras/` sin cambios a `assets/ui/novedades/`, con importación sin pérdida y sin mipmaps. Conectar la cabecera y siete medallones desde JSON. El octavo medallón y la banda sobria quedan disponibles sin inventar contenido. Cabecera proporcional al ancho interior, texto debajo sobre el panel y medallones de 48 px en PC / 64 px en celular. Se conserva el rombo si falta ícono y la carga al abrir de RF-604.
- **Por qué:** respeta las muestras aprobadas y su lectura a escala real. El informe del arte mide contraste insuficiente sobre la ilustración sola: el panel oscuro existente sostiene el texto sin modificar ni oscurecer la imagen.
- **Alternativas descartadas:** redibujar o recomprimir con pérdida los PNG aprobados (innecesario con estos pesos); mantener cabecera de altura fija (no aprovecha el ancho ni las dos proporciones); superponer texto sin soporte (contraste insuficiente); publicar la versión o aprobar los textos por inferencia (fuera del pedido).
- **Límites:** aprobar el arte no aprueba los textos; `borrador` sigue en `true`. Sin exportaciones, commit ni push por instrucción de Lucas. La verificación en celular físico queda pendiente.

## D-171 · Un solo consejo de torre, sin avisos sobre oro ni mejoras
- **Fecha:** 2026-10-20 · **Estado:** decidida · **Decidió:** Lucas (M70 trata de qué torre conviene; «te sobra oro» descartado).
- **Qué:** la derrota muestra como máximo un consejo de torre, el de mayor peso (RF-633). No hay segunda línea de oro o mejoras: RF-634 queda retirado.
- **Por qué:** respetar el alcance aprobado y mantener corto el mensaje de derrota. La comparación antes/después de Mejorar pertenece a M68.
- **Alternativas descartadas:** varios consejos juntos y el recordatorio de oro/mejoras heredado del trabajo local incompleto, sin autorización en las decisiones vigentes.
- **Qué cambia:** datos, lógica, pantalla y tests muestran solo el consejo de torre.

## D-172 · El consejo sale solo en la derrota
- **Fecha:** 2026-10-20 · **Estado:** decidida (T420) · **Decidió:** Lucas (pantalla de derrota) / Claude (nada en la victoria)
- **Qué:** solo `show_defeat` lo muestra (RF-630).
- **Por qué:** es cuando el jugador busca por qué perdió. Ganar con fugas no es un problema que haya que explicarle, y el registro de fugas de una victoria no dice qué falló.
- **Alternativas descartadas:**
  - **Siempre, también al ganar con vidas perdidas:** es ruido en el momento de celebrar; las estrellas ya dicen cuánto se perdió.
  - **Durante la partida (aviso en vivo):** es el aviso «te sobra oro» que Lucas descartó.
- **Qué cambia:** `01-spec.md` (RF-630), `scenes/ui/end_screen.gd`.

## D-173 · El consejo no se apaga en Opciones
- **Fecha:** 2026-10-20 · **Estado:** decidida (T420) · **Decidió:** Claude (recomendación; Lucas puede pedir la opción)
- **Qué:** no hay opción nueva ni clave nueva en el guardado.
- **Por qué:** son una o dos líneas **solo cuando se pierde**; no tapan ni frenan nada (los botones siguen en su orden). Una opción más obligaría a una clave de guardado, a una fila de Opciones (que ya se desplaza porque no entra) y a tests de guardados viejos, para esconder dos frases. El tutorial sí se apaga porque tapa el juego (D-126); esto no.
- **Alternativas descartadas:**
  - **Opción «Consejos al perder» (por omisión sí):** costo de guardado y de interfaz mayor que el problema. Si a Lucas le molesta, se agrega en una tarea chica.
  - **Mostrarlo solo las primeras N derrotas:** estado de más en el guardado.
- **Qué cambia:** nada en el guardado. `01-spec.md` (RF-630).

## D-174 · Las reglas se escriben por comportamiento del enemigo y criterio de torre, no por nombre
- **Fecha:** 2026-10-20 · **Estado:** decidida (T420) · **Decidió:** Claude
- **Qué:** una regla dice «enemigos con `is_flying`», «con armadura ≥ 2»… y «torres que cumplen el criterio `aire`»; el criterio se define en el mismo archivo sobre los **datos reales del nivel 1 de la torre** (RF-632).
- **Por qué:** cumple «usar solo datos reales» y no se desactualiza: un enemigo o torre nuevo entra sin tocar el archivo, y si cambian los números de una torre, el criterio la incluye o la saca sola. Los textos y los umbrales son lo único que Lucas retoca.
- **Alternativas descartadas:**
  - **Tabla por id (`flyer → Ametralladora, Múltiple`):** se rompe con cada enemigo o torre nuevo y puede nombrar torres que el nivel no ofrece.
  - **Calcular el consejo en código sin tabla:** los textos y los umbrales quedarían escondidos (P2).
  - **Elegir por simulación (cuál torre mata más de ese enemigo):** costoso, difícil de explicar y fuera del alcance.
- **Qué cambia:** `01-spec.md` (RF-632), `data/consejos/consejos.json`, `scripts/logic/advice_data.gd`.

## D-175 · El peso de cada enemigo: vidas quitadas por las fugas, y la oleada final como complemento
- **Fecha:** 2026-10-20 · **Estado:** decidida (T420) · **Decidió:** Lucas (fugas y oleada de la derrota) / Claude (la fórmula)
- **Qué:** `peso = vidas_quitadas_por_sus_fugas + peso_oleada × vidas_que_quita × cantidad_en_la_oleada_final`, con `peso_oleada` = 0,25, y un piso de `participacion_minima_%` = 30 (RF-633).
- **Por qué:** lo que **realmente** te quitó vidas manda (un Jefe que pasó pesa 10; una Cría, 1). La oleada final cuenta poco: avisa lo que vino pero no es el único motivo de haber perdido; sirve para completar cuando hay pocas fugas. El piso evita un consejo por un detalle (un solo Rápido entre 20 Normales).
- **Alternativas descartadas:**
  - **Solo el que más vidas quitó:** ignora la oleada de la derrota que Lucas pidió mirar.
  - **Solo la oleada final:** no refleja lo que ya se colaba antes.
  - **Contar fugas sin las vidas que quita:** una Cría valdría lo mismo que un Jefe.
- **Qué cambia:** `01-spec.md` (RF-633), `data/consejos/consejos.json` (los números), `scripts/logic/defeat_advice.gd`.

## D-177 · La persona puede ocultar los consejos de derrota en Opciones
- **Fecha:** 2026-10-21 · **Estado:** decidida · **Decidió:** Lucas.
- **Qué:** «Consejos en la derrota» aparece en Opciones y está prendido por omisión. Se guarda en `settings`; apagarlo omite tanto el cálculo como la presentación del consejo. Guardados anteriores y valores inválidos se interpretan como prendido.
- **Por qué:** el consejo puede quedar aunque su utilidad no esté demostrada, pero quien juega elige no verlo.
- **Alternativas descartadas:** quitar los consejos hasta tener evidencia de eficacia; permitir solo ocultar el texto mientras se sigue procesando cada derrota; pedir una confirmación en cada partida.
- **Qué cambia:** RF-630/RF-644, `SaveManager`, `OptionsMenu`, `Game` y sus tests. No sube `SAVE_VERSION`.
- **Relación con D-173:** esta decisión reemplaza la recomendación de no ofrecer la opción; queda registrada para conservar el motivo original.

## D-178 · El selector de niveles desktop tiene dos estilos con una preferencia de interfaz

> **Revisada por D-198/D-199/D-200:** mapa inicial también celular, migración de una vez y geografía nueva aprobable; se conserva la alternativa de tarjetas.
- **Fecha:** 2026-10-21 · **Estado:** decidida · **Decidió:** Lucas.
- **Qué:** conservar el selector de tarjetas rediseñado y sumar el mapa planetario 2D como estilo alternativo. La elección se guarda en `settings`; un guardado anterior usa tarjetas.
- **Por qué:** Lucas pidió poder elegir el selector actual mejorado o el mapa; la preferencia no forma parte del progreso de campaña.
- **Alternativas descartadas:** reemplazar el selector actual; persistir el modo en los datos de campaña; cambiar el modo móvil automáticamente.
- **Qué cambia:** RF-645, selector desktop y preferencia de interfaz; no cambia `SAVE_VERSION` ni desbloqueos.

## D-179 · Las regiones visualizan el resultado vigente, sin crear progresión nueva
- **Fecha:** 2026-10-21 · **Estado:** decidida · **Decidió:** Lucas.
- **Qué:** tres estrellas representan región tomada; una o dos dejan presencia rebelde. Bloqueados y niveles sin victoria tienen estados propios. El aterrizaje es el origen visual fijo del recorrido.
- **Por qué:** representa «ganar la zona» sin confundirlo con un sistema de campaña adicional.
- **Alternativas descartadas:** guardar regiones, cambiar el desbloqueo, hacer geografía jugable o basar conquista en otra estadística.
- **Qué cambia:** RF-647/RF-648 y la presentación del mapa; no cambia `RF-93`, `RF-111` ni el guardado de progreso.

## D-180 · Las mejoras desktop preservan las reglas de interacción y separan mobile
- **Fecha:** 2026-10-21 · **Estado:** decidida · **Decidió:** Lucas.
- **Qué:** selector, panel de torre y tarjeta de entrada se pulen para desktop. Mouse y teclado deben conservar acceso; el flujo táctil sigue como está. Un panel transparente no se considera por sí solo una solución al solapamiento de clics.
- **Por qué:** el pedido de Lucas es explícitamente desktop y la opacidad visual no garantiza que los clics lleguen al mapa.
- **Alternativas descartadas:** aplicar el rediseño a mobile por semejanza; cambiar la venta/mejora; resolver el clic debajo solo con alfa.
- **Qué cambia:** RF-646 y RF-649 a RF-654, tareas T426 y T429–T430.
## D-181 · El poste de nivel 6 refleja si la campaña ya ganó ese nivel

> **Regla retirada por D-203/RF-696:** veinte postes en la campaña; solo 3 estrellas cambia a jugador. La alternativa que acá se descartó fue aprobada después por Lucas.

- **Fecha:** 2026-10-21 · **Estado:** decidida · **Decidió:** Lucas.
- **Qué:** el poste de nivel 6 usa los estandartes enemigos mientras el nivel no figure completado en el guardado, y los del jugador tras cualquier victoria registrada, sin umbral de estrellas.
- **Por qué:** da una señal visual de conquista en el propio mapa del nivel.
- **Alternativas descartadas:** exigir tres estrellas o agregar una marca de progreso nueva.
- **Qué cambia:** RF-656; es solo presentación, no modifica progreso, guardado ni balance.

## D-182 · El estado de campaña se pasa explícitamente al mapa

> **Ampliada por D-203/RF-697:** se conserva el paso de contexto explícito; el estado depende de estrellas y no de cualquier victoria.

- **Fecha:** 2026-10-21 · **Estado:** decidida · **Decidió:** Codex a partir del alcance de D-181.
- **Qué:** Game obtiene SaveManager.is_completed() solo al cargar un nivel de campaña y pasa un booleano al mapa; modos, comunidad, editor, pruebas y escenas sueltas usan el estado de reserva enemigo.
- **Por qué:** mantiene la decoración desacoplada del autoload y evita interpretar el ID de un mapa ajeno como campaña.
- **Qué cambia:** RF-657; no cambia la persistencia ni las reglas del editor.

## D-183 · Las piezas nuevas siguen la decoración dimensional vigente

- **Fecha:** 2026-10-21 · **Estado:** propuesta para revisión de Lucas.
- **Qué:** rehacer tronco, helecho y poste en PNG RGBA, con el acabado volumétrico de T277; el poste tiene variantes enemiga y del jugador con la misma composición.
- **Por qué:** las propuestas planas previas se alejaban del estilo vigente.
- **Qué cambia:** RF-655 y RF-658. Las muestras y capturas se entregan para revisión antes de considerar el arte definitivo.

## D-184 · Los dos editores se agrupan bajo Herramientas

- **Fecha:** 2026-10-22 · **Estado:** decidida · **Decidió:** Lucas.
- **Qué:** reemplazar el acceso «Editor de mapas» del menú por «Herramientas», un hub con entradas independientes a «Editor de mapas» y «Editor de banderines».
- **Por qué:** Lucas pidió un editor general junto con el editor de mapas y avanzar con la propuesta.
- **Alternativas descartadas:** agregar un botón más al menú principal; integrar edición de banderines dentro del editor de mapas.
- **Qué cambia:** RF-660 y RF-661; el editor de mapas conserva su escena y su flujo de borrador.

## D-185 · El editor de banderines empieza en desktop y deja fija la facción enemiga

- **Fecha:** 2026-10-22 · **Estado:** decidida · **Decidió:** Lucas al autorizar avanzar con la propuesta de MVP.
- **Qué:** primera versión desktop; personaliza solo el emblema del jugador usado en el poste del nivel 6 ganado. El enemigo mantiene la variante fija. Sin editor mobile en esta entrega.
- **Por qué:** permite cerrar un alcance chico que aprovecha el poste de conquista implementado en T437, sin abrir decisiones de canon o controles táctiles.
- **Alternativas descartadas:** editar ambos banderines, aplicar el diseño a todo el mapa planetario, o cubrir mobile en el mismo cambio.
- **Qué cambia:** RF-662 a RF-665; no cambia progreso ni disponibilidad del editor de mapas.

## D-186 · La receta cosmética vive fuera del guardado de campaña

- **Fecha:** 2026-10-22 · **Estado:** decidida para el MVP · **Decidió:** Codex a partir de la recomendación de T438 y la autorización de Lucas.
- **Qué:** guardar ids estables de una receta cosmética en un archivo `user://` propio. Si falta o está dañado, usar los valores predeterminados. La receta no entra en `SaveManager`, `settings` ni `SAVE_VERSION`.
- **Por qué:** es una preferencia visual independiente del progreso y un archivo inválido no debe impedir jugar.
- **Alternativas descartadas:** ampliar el guardado de campaña o persistir una imagen generada por usuario.
- **Qué cambia:** RF-664 y las tareas T442–T443.

## D-187 · La presentación de jefes es una excepción nominada a §11

- **Fecha:** 2026-10-23 · **Estado:** decidida · **Decidió:** Lucas.
- **Qué:** permitir únicamente la presentación animada de jefes M66 como excepción explícita a D-089; las demás cinemáticas animadas siguen fuera.
- **Por qué:** Lucas aprobó esta secuencia específica sin abrir el alcance a otras cinemáticas.
- **Alternativas descartadas:** mantener la exclusión absoluta; habilitar cinemáticas como categoría general.
- **Qué cambia:** RF-666 a RF-673 y §11 de `01-spec.md`.

## D-188 · La presentación cubre la ventana y pausa la partida

- **Fecha:** 2026-10-23 · **Estado:** decidida · **Decidió:** Lucas.
- **Qué:** secuencia a pantalla completa que pausa la partida desde el nacimiento del jefe.
- **Por qué:** es la presentación aprobada para acercar M66 a V1.0.0.
- **Alternativas descartadas:** destello y cartel pequeño sin pausa del piloto T368; ralentizar la partida sin pausa.
- **Qué cambia:** RF-667 y RF-673; no altera datos de combate ni tiempos de oleada.

## D-189 · Duración por jefe y partida

- **Fecha:** 2026-10-23 · **Estado:** decidida · **Decidió:** Lucas.
- **Qué:** 5 s la primera vez que ese jefe se ve en el guardado y 3 s en apariciones posteriores. La secuencia ocurre en la primera oleada con jefe de cada partida; reintentar inicia otra partida.
- **Por qué:** presenta con más tiempo al enemigo desconocido y reduce repeticiones posteriores. El dato `seen_enemies` ya guardado es la fuente para distinguir ambas duraciones.
- **Alternativas descartadas:** duración única de 3 s o 5 s; mostrarla cada vez que entra un jefe; mostrarla una sola vez en la vida del guardado.
- **Qué cambia:** RF-666 y RF-668; no agrega clave ni cambia `SAVE_VERSION`.

## D-190 · Salteo, modos, tarjeta y opción

- **Fecha:** 2026-10-23 · **Estado:** decidida · **Decidió:** Lucas.
- **Qué:** salteo con cualquier tecla o toque desde 0,3 s; `P` saltea y deja la partida pausada. No sale en Asedio ni en modo de pruebas; queda para campaña normal iniciada desde el menú. Se omite la tarjeta «Nuevo enemigo» para jefes, según aclaración posterior de Lucas y el comportamiento de PR #59. La opción existente se renombra «Presentación de los jefes» dentro de «Partida y ayudas», conservando su clave.
- **Por qué:** conserva un control rápido, respeta la pausa explícita y evita duplicar la presentación del jefe con la tarjeta.
- **Alternativas descartadas:** toque/clic solo sobre un botón; mostrar la tarjeta después; incluir Asedio o modo de pruebas; crear una opción nueva y migrar guardados.
- **Qué cambia:** RF-666, RF-669, RF-670 y RF-672.

## D-191 · Fondos propios y animación por código

- **Fecha:** 2026-10-23 · **Estado:** decidida · **Decidió:** Lucas.
- **Qué:** fondos propios para el Jefe actual, el Coloso y el jefe supremo del nivel 15; movimiento por código sobre ilustraciones quietas, sin marca de entrada en el mapa. El arte del jefe supremo espera la definición de T243.
- **Por qué:** Lucas pidió fondos asociados a cada jefe y aprobó la animación programática sobre imágenes estáticas.
- **Alternativas descartadas:** fondo genérico teñido; animación cuadro a cuadro; destello en el punto de entrada.
- **Qué cambia:** RF-671 y las fichas T367/T461–T463; el arte queda sujeto a aprobación de Lucas.

## D-198 · El mapa es la vista inicial en PC y celular, con migración de una vez

- **Fecha:** 2026-10-23 · **Estado:** decidida por Lucas; contrato técnico de T459 pendiente de su revisión. **Decidió:** Lucas, T449 y ampliación.
- **Qué:** mapa primero en ambas interfaces, tarjetas disponibles y preferencia persistida; todos los archivos anteriores pasan al mapa una vez con `settings.selector_map_migrated`, sin subir `SAVE_VERSION`.
- **Por qué:** Lucas pidió el mapa como presentación principal y aclaró que también llega al celular. El guardado actual no distingue «elegí tarjetas» de su valor inicial.
- **Alternativas descartadas:** tarjetas iniciales, mapa solo PC, migrar solo guardados nuevos, intentar deducir elección previa, quitar tarjetas.
- **Enmienda:** D-178/RF-645/RF-653; RF-687/RF-689. No convierte una aprobación de dirección en aprobación del arte nuevo.

## D-199 · En el mapa se selecciona antes de jugar; un dedo desplaza

- **Fecha:** 2026-10-23 · **Estado:** decidida · **Decidió:** Lucas.
- **Qué:** clic/toque solo selecciona; doble clic y segundo clic no inician; Jugar o Enter confirman. Tarjetas conservan activación con un clic. En celular, un dedo desplaza con umbral y Jugar permanece fijo abajo; scroll solo si hay desborde.
- **Por qué:** permite explorar el planeta sin entrar por accidente y mantiene disponible la confirmación al desplazarlo.
- **Alternativas descartadas:** clic que inicia, doble clic para iniciar, trasladar selección previa a las tarjetas, dejar celular fuera, arrastre que termina seleccionando, forzar scroll cuando todo entra.
- **Enmienda:** RF-648; RF-688/RF-690. Umbral y área táctil se toman del sistema vigente, no se inventa otro gesto.

## D-200 · Geografía orgánica en serrucho de oeste a este

- **Fecha:** 2026-10-23 · **Estado:** dirección decidida; muestra y coordenadas pendientes de aprobación 🎨 · **Decidió:** Lucas.
- **Qué:** revisar el mapa planetario actualmente integrado por T428 (basado en la muestra T427): aterrizaje en tierra, avance en serrucho oeste→este, biomas canónicos y regiones orgánicas; zonas no conquistadas más grises. Codex prepara una revisión visual antes de integrar esos cambios; ancho y posiciones definitivos se revisan en esa muestra. Se conservan los elementos ya aprobados del mapa aplicado.
- **Por qué:** el aterrizaje actual cae fuera de tierra y el anillo artificial no expresa el avance pedido.
- **Alternativas descartadas:** mover solo el aterrizaje, conservar anillo, forzar ancho grande/scroll, convertir el planeta en mapa jugable o inventar otro canon.
- **Enmienda:** D-178/D-179, muestra T427 e integración T428; conserva RF-647/RF-652 y agrega RF-691. T427 queda como antecedente de la versión aplicada por T428; la revisión de T469 parte del mapa aplicado, no reemplaza la base aprobada.

## D-201 · Asedio se abre por victoria del mismo mapa de campaña

- **Fecha:** 2026-10-23 · **Estado:** decidida; migración técnica pendiente de revisión T459 · **Decidió:** Lucas.
- **Qué:** Asedio N se abre al ganar campaña N, sin depender de Asedio N−1. Se conserva acceso anterior de los guardados que ya jugaron Asedio y sus récords; pruebas abre todo y usa su archivo separado. Marcas aditivas `siege_access_migrated` y `siege_legacy_unlocked` conservan derechos anteriores de una vez, no resultados de pruebas.
- **Por qué:** Lucas eligió vincular el regreso al lugar con una victoria previa, conservando el acceso de quienes ya usaron el modo. No cambia dificultad ni relata un contraataque.
- **Alternativas descartadas:** abrir todo desde el principio, secuencia propia de Asedio, abrir toda la solapa al ganar otro nivel, cerrar mapas ya accesibles, copiar progreso de pruebas a normal.
- **Enmienda:** RF-390/RF-496, solo acceso de Asedio; RF-692/RF-693. La confirmación humana del 7 al 101 % queda en G5.

## D-202 · Absorber T235 y limpiar el selector sin inventar otra jerarquía

- **Fecha:** 2026-10-23 · **Estado:** decidida en su alcance; solución técnica de scroll y selector de récords propuesta para revisión · **Decidió:** Lucas absorbe T235; T459 concreta su remanente.
- **Qué:** solapas alcanzables con más de dos modos propios y top 5 separado por modo. Se mantiene el orden RF-389. Se eliminan rótulos redundantes de estados del mapa y ceros iniciales de los números de nivel en todas las pantallas; ids/rutas permanecen.
- **Por qué:** quedan dos deudas reales de T235 y Lucas pidió limpiar mapa y números. El informe recomendaba un grupo Desafíos, pero la sección final de decisiones no lo aprueba.
- **Alternativas descartadas:** declarar T235 implementada al absorberla, fusionar campaña/modos, adoptar Desafíos por inferencia, quitar candados o información de por qué no se puede jugar, renombrar `level_01`.
- **Refs:** RF-694/RF-695; T473/T474. T235 queda retirada como ejecución independiente, conservando el historial de lo hecho por T258.

## D-203 · Conquista de tres estrellas: insignias y veinte postes cosméticos

- **Fecha:** 2026-10-23 · **Estado:** regla decidida; posiciones de 15 mapas y muestras de insignias pendientes de Lucas · **Decidió:** Lucas, ampliación de T449.
- **Qué:** en selector, sin victoria fondo rebelde, 1–2 estrellas mitad rebelde/mitad jugador, 3 estrellas jugador. En partida, 1 poste en niveles 1–10 y 2 en 11–15; rebelde hasta 2 estrellas y jugador con 3, sin estado intermedio. Solo casillas permanentemente no utilizables; propuesta y aprobación por cada mapa. La receta del editor es siempre estética y se rescata en la parte del jugador.
- **Por qué:** Lucas unificó la cantidad para toda la campaña y corrigió el poste del 6, que hoy cambia con cualquier victoria. Es representación de estrellas existentes, sin progreso adicional.
- **Alternativas descartadas:** solo niveles 2/3 y últimos cinco, cambiar con cualquier victoria, poste partido con 1–2 estrellas, ocupar casillas construibles/removibles, dar bonus por receta, aprobar ubicaciones por el OK a esta spec.
- **Enmienda:** RF-656/RF-657/RF-664, D-181/D-182 y alcance de M74; RF-695 a RF-697. No aprueba un emblema canónico nuevo ni habilita editor mobile.

## D-192 · «Ver todo»: solo la tecla en PC, lupa flotante en el celular y un aviso de una vez

- **Fecha:** 2026-10-23 · **Estado:** decidida, enmendada por D-207 (sin implementar en `main`; código T464 en PR #70) · **Decidió:** Lucas, sobre las propuestas de T451 §1.
- **Qué:** en la PC desaparece el botón «Ver todo» y queda solo la tecla de `view_all` (V por omisión, configurable como hoy). En el celular se conserva un botón flotante, ahora con una lupa, que aparece **solo al hacer zoom** (no por desplazar el mapa sin acercarlo). El aviso de una línea, sin pulso, sale una sola vez al aumentar el zoom; D-207 aclara que alejar o desplazar sin acercar no lo activa; se recuerda con `ui_prefs.view_all_hint_seen`. Textos aprobados por Lucas: PC «Acercaste el mapa. Apretá V para volver a verlo entero.»; celular «Acercaste el mapa. Tocá la lupa para volver a verlo entero.»
- **Por qué:** el problema de T451 era que «Ver todo» no se entendía (podía leerse como «mostrar todo el HUD»); Lucas prefirió sacar el botón en PC, donde hay teclado y no hace falta tapar el mapa, y comunicar mejor el del celular, donde no hay otra forma de volver.
- **Alternativas descartadas:** mantener botón y tecla en la PC (lo que decía D-161); cambiar el rótulo a «Ver mapa completo» o «Centrar mapa»; un pulso de resalte la primera vez; esconder el botón detrás de un menú.
- **Qué cambia:** enmienda D-161 (la parte del botón de PC) y RF-545/RF-612; RF-674 a RF-676 de `01-spec.md`. La acción `view_all`, la V, RF-613, RF-614 y RF-615 no cambian.
- **Riesgos aceptados:** en la PC, quien corre el mapa con el botón central y no conoce la V depende del aviso para volver. El ícono de la lupa es arte nuevo y necesita la aprobación de Lucas.


## D-193 · Panel de torre: propuesta A, sin «Al nivel N:» ni «Nivel N/3», cada dato una vez

- **Fecha:** 2026-10-23 · **Estado:** decidida (sin implementar; T465) · **Decidió:** Lucas, sobre T451 §2.4.
- **Qué:** se elimina el bloque «Al nivel N:»; lo que cambia con la mejora se muestra en su lugar con «antes → después» (daño, cadencia, alcance y efectos); un único formato decimal con coma; se quita el texto «Nivel N/3» y los tres rectángulos de la tarjeta de nivel pasan a bronce, plata y oro.
- **Por qué:** T451 midió que la misma información salía dos y tres veces en menos de 160 px (R1 a R3) y con dos formatos decimales (I1). El nivel ya se ve en los indicadores de la torre y en la tarjeta, así que escribirlo repetía otra vez; la tarjeta de tres colores de metales hace que el avance se lea de un vistazo.
- **Alternativas descartadas:** la conservadora (solo borrar «Al nivel N:» y dejar el bloque con «Mejora:»); escribir «Nivel N/3» al lado de la tarjeta.
- **Qué cambia:** enmienda RF-616 y RF-650; RF-677; los tests que fijan el texto de la vista previa. El celular (RF-617) conserva su renglón «Al mejorar:», pero toma el formato decimal único.
- **Riesgos aceptados:** que «0,75 → 0,85/s» no entre en la columna de 270 px (no se midió); el plan lo resuelve achicando la fuente de esas filas o pasando la cadencia a una línea propia.

## D-194 · El alcance se oculta salvo en el fantasma; opción Oculto / Sutil / Completo, Oculto por omisión

- **Fecha:** 2026-10-23 · **Estado:** decidida (sin implementar; T466) · **Decidió:** Lucas, sobre T451 §3.
- **Qué:** el fantasma proyecta siempre el alcance completo; la torre construida no lo muestra al seleccionarla. Una opción de Opciones, «Círculo de alcance» con **Oculto / Sutil / Completo**, gobierna cómo se ve para la torre seleccionada; **Oculto** es el valor por omisión, también en guardados viejos. Se guarda como `settings.range_display` (entero), sin subir `SAVE_VERSION`.
- **Por qué:** el círculo completo al tocar una torre tapaba el mapa y se confundía con el arco de apoyo; al construir, en cambio, es la única referencia (y en el celular no hay mouse). Tres valores son más fáciles de entender que los cinco que proponía T451.
- **Alternativas descartadas:** Sutil o Completo por omisión; los valores «Solo al construir», «Solo al pasar el mouse» (no existe en el celular) y «Oculto también el fantasma» (construir a ciegas); dejar el círculo como estaba.
- **Qué cambia:** enmienda RF-40, RF-73 y RF-113; RF-678, RF-679 y RF-685.
- **Riesgos aceptados:** un jugador nuevo ya no ve el alcance al tocar una torre, solo el número y la ampliación al mejorar; el aspecto de Sutil sobre cada fondo no se probó.

## D-195 · La ampliación del alcance vive en «Mejorar»: hover en PC, dos toques en el celular; la animación es cosmética

- **Fecha:** 2026-10-23 · **Estado:** decidida (sin implementar; T467) · **Decidió:** Lucas, sobre T451 §3 (el «dos toques» lo aceptó Lucas).
- **Qué:** el alcance reaparece como parte del efecto de la mejora y, en la PC, al pasar el mouse sobre «Mejorar» (la ampliación, animada). En el celular el primer toque en «Mejorar» muestra la ampliación y el segundo confirma. La mejora se aplica al instante: la animación es solo presentación, queda prendida por omisión y se apaga con la casilla «Animaciones de mejora» que ya existe.
- **Por qué:** sin círculo permanente, la mejora es el momento en que más importa ver hasta dónde crece el alcance; el celular no tiene mouse, así que el primer toque cumple el papel del hover. Reusar `upgrade_fx` evita una opción más.
- **Alternativas descartadas:** una espera real o cuenta atrás al mejorar (cambiaría el juego); una casilla nueva solo para la animación del alcance; mostrar la ampliación solo con el valor Completo.
- **Qué cambia:** enmienda RF-593 y RF-512; RF-680 a RF-682. El bloqueo de 0,35 s de RF-512 se conserva.
- **Riesgos aceptados:** en el celular una mejora cuesta un toque más (el texto del paso «Mejorar» del tutorial del nivel 1, M63, no menciona el segundo toque, y quien juega rápido pierde un toque); no se probó en un teléfono real.

## D-196 · El arco celeste del Estandarte mecánico sigue la opción de alcance

- **Fecha:** 2026-10-23 · **Estado:** decidida (sin implementar; T466) · **Decidió:** Lucas, sobre T451 §3.4 (que proponía lo contrario: no apagarlo).
- **Qué:** el arco de las torres de apoyo (`support_only`) deja de ser fijo: con Oculto no se dibuja, con Sutil o Completo se ve siempre.
- **Por qué:** Lucas decidió que el arco siga la misma opción; así una sola regla gobierna todos los círculos de alcance y no hay una excepción que explicar.
- **Alternativas descartadas:** dejarlo siempre visible (propuesta de T451, porque indica a quién apoya); un segundo ajuste solo para el arco.
- **Qué cambia:** el arco de `tower.gd`; RF-683.
- **Riesgos aceptados:** con el valor por omisión nadie ve a quién da apoyo el Estandarte sin seleccionarlo y mejorarlo; es un cambio de información visible en un guardado que ya existe.

## D-197 · Opciones en cinco grupos; «Interfaz» y «Automática» en Avanzado

- **Fecha:** 2026-10-23 · **Estado:** decidida (sin implementar; T468) · **Decidió:** Lucas, sobre T451 §4.
- **Qué:** Sonido, Pantalla, Partida y ayudas, Controles (solo PC) y Avanzado, con la distribución de RF-684. «Interfaz» queda en Avanzado con Automática por omisión. El orden se declara en una lista por grupo en vez de `move_child` relativos.
- **Por qué:** «Visualización» tenía nueve filas, de las cuales solo tres eran de pantalla, y el orden era el de llegada. Lucas decidió que «Interfaz» (con Automática por omisión) quede en Avanzado.
- **Alternativas descartadas:** «Interfaz» en Pantalla (propuesta de T451); el nombre «Acerca de y pruebas»; esconder «Controles» mientras tenga una sola tecla (Lucas aprobó el grupo); «Controles» vacío visible en el celular.
- **Qué cambia:** enmienda RF-113, RF-576, RF-593, RF-607, RF-614 y RF-644 (de «debajo de…» a «en el grupo…»); RF-684; los tests de posición.
- **Riesgos aceptados:** quien necesite forzar la interfaz de celular o de PC debe buscarla en «Avanzado»; la distribución anterior en dos columnas no se midió en 720 px.
- **Enmienda visual:** D-208 conserva las cinco categorías pero cambia su presentación a solapas superiores, a pedido posterior de Lucas.

## D-204 · Pintar fuera del marco lógico sin pasar el juego a expand

- **Fecha:** 2026-10-23 · **Estado:** aprobada por Lucas; host persistente con `SubViewportContainer` autorizado para T476 el 2026-10-23.
- **Qué:** las franjas se rellenan con dibujo temático manteniendo tablero/HUD en 1280×720 con escala uniforme. Una superficie física cubre la ventana y aloja un viewport lógico centrado; el render del contenido se adapta al tamaño del marco y el `SubViewportContainer` reenvía la entrada dentro de sus límites. El contenido jugable no usa `expand`.
- **Por qué:** no se puede poner una imagen en las franjas actuales con un CanvasLayer dentro de `keep`. Lucas pidió imagen y preservar la zona jugable; T450 registra «no se pasa a expand». Lucas aprobó esta arquitectura después de revisar sus efectos en escenas, input y transiciones.
- **Alternativas descartadas:** `expand` jugable con HUD elástico; solo color liso como solución definitiva; zoom para tapar franjas; una ventana de fondo separada del juego; dibujar dentro de keep y afirmar que cubre fuera; keep_width/height que recortan HUD.
- **Refs:** RF-699/RF-702. Revisión de scope obligatoria en T476: si alojar escenas/overlays exige alterar mecánicas, se informa y no se compensa agrandando mapa/HUD.

## D-205 · Fondo por terreno como más allá del mapa, fijo y recortado en ejecución

- **Fecha:** 2026-10-23 · **Estado:** dirección decidida por Lucas; muestras/encuadres pendientes 🎨.
- **Qué:** fondo temático por terreno del nivel, fijo respecto del zoom, recorte uniforme en ejecución y tope absoluto de zoom 1,0. Codex prepara muestra de composición por terreno antes de finales/integración; al aprobarse las muestras del PR #66, T478 las integra. El tope rige en PC y celular, aunque el dato de máximo sea mayor. Sin nivel se conserva respaldo liso externo y fondo de menú actual.
- **Por qué:** Lucas pidió continuidad del paisaje fuera del mapa sin más casillas ni movimiento con la cámara. El recorte evita duplicar archivos por aspecto y 1,0 conserva la escala jugable.
- **Alternativas descartadas:** fondo que se mueve con zoom/pan; negro/color liso definitivo para partidas; estirar sprites; recortes de archivo por resolución; aumentar zoom; inventar geografía/casillas fuera del mapa.
- **Refs:** RF-700/RF-701; T477 muestra, T478 integración después del OK. La aprobación funcional no aprueba un fondo ni su encuadre.

## D-206 · Láminas de intro en la carga, condicionadas al costo real en celular

- **Fecha:** 2026-10-23 · **Estado:** elección de Lucas condicionada a T454; no habilita implementación de T479 todavía.
- **Qué:** una lámina de intro por cambio aceptado, rotación sin repetir consecutiva con al menos dos válidas y recorte runtime; GameFlow la elige e inyecta en el núcleo. Color/barra primero, imagen opcional asíncrona y sin demorar la transición. Medir primero en teléfono real y obtener aprobación de Lucas con esos datos.
- **Por qué:** reutiliza ilustraciones aprobadas; la medición headless PC de T450 no determina costo ni memoria reales en Android. Cargar la imagen síncronamente antes de mostrar la capa dañaría el objetivo de M64.
- **Alternativas descartadas:** asumir tiempos Android a partir de PC; habilitar sin medir; poner rutas de intro en SceneTransition; cargar siete imágenes juntas; esperar el fundido antes de continuar; generar archivos precortados; reducir/importar a otra resolución sin decisión.
- **Enmienda:** RF-580, lista de exclusiones M64 y D-133, solo admisión de imagen opcional. RF-581–588 mantienen independencia, exclusión mutua, bloqueo, pausa, tiempo mínimo y fallos. RF-703–706; T479 depende de T454 + aprobación escrita, además de T460.

## D-207 · Aviso de cámara solo al acercar

- **Fecha:** 2026-10-24 · **Estado:** decidida y registrada en RF-676; aplicación en código en T464 · **Decidió:** Lucas, al precisar la consulta sobre el momento del aviso.
- **Qué:** el aviso de una vez se activa únicamente cuando aumenta el zoom. Alejar y desplazar el mapa sin acercar no lo activa. Si el mapa se desplazó sin que apareciera el aviso, un acercamiento posterior lo muestra, salvo las exclusiones vigentes de RF-676. Se conservan los textos aprobados, la duración aproximada de 3 s y la marca aditiva por guardado.
- **Por qué:** «Acercaste el mapa» describe el gesto de acercamiento, y el botón del celular también aparece al acercar. Avisar por un paneo o por alejar daría una instrucción que no corresponde al gesto.
- **Alternativa de comportamiento descartada:** dispararlo ante cualquier cambio de encuadre (zoom hacia adentro o afuera, o paneo). **Alternativa técnica descartada:** dispararlo solo cuando el botón celular pasa de oculto a visible, porque no aplica a PC y puede perder un acercamiento ocurrido durante una exclusión como el tutorial.
- **Qué cambia:** enmienda RF-676, D-192 y el plan de T464. No modifica RF-674/RF-675, textos, guardado, duración ni exclusiones.


## D-208 · Opciones navega por solapas superiores

- **Fecha:** 2026-10-24 · **Estado:** decidida por Lucas; implementación en T481.
- **Qué:** las cinco categorías de RF-684 se muestran como solapas horizontales arriba de Opciones. Se ve una página por vez y la primera solapa activa es «Sonido». En celular hay cuatro solapas: «Controles» se omite. «Volver» queda fijo y la página puede desplazarse dentro del panel. No cambian las filas, sus categorías, valores ni claves de guardado.
- **Por qué:** Lucas pidió una navegación familiar, con pestañas en la parte superior, como es común en juegos; la lista de categorías de D-197 sigue siendo útil, pero las dos columnas o los títulos en una lista larga no presentan el acceso como él esperaba.
- **Alternativas descartadas:** mantener las secciones apiladas; repartirlas en dos columnas en celular; renombrar o volver a agrupar las opciones.
- **Qué cambia:** RF-708 y la presentación de RF-684; solo navegación y visibilidad del contenido.
- **Riesgos aceptados:** una preferencia queda en otra solapa hasta que se navega a ella; la anchura de cinco solapas debe seguir legible en ventanas angostas y el contenido alto conserva el scroll de RF-555.

## D-209 · Atlas que se descubre por zonas, derivado del desbloqueo existente

- **Fecha:** 2026-10-25 · **Estado:** propuesta de Claude sobre la idea de Lucas (T485); Lucas confirmó los cuatro puntos abiertos el 2026-10-25 (opciones recomendadas); falta su OK al PR de T486 antes de implementar · **Propone:** Claude (T486).
- **Qué:** el atlas muestra la zona A (1–5) siempre, la B (6–10) cuando el nivel 6 está desbloqueado y la C (11–15) cuando lo está el 11. El descubrimiento se **calcula** a partir de `levels[*].unlocked`; no se guarda nada. Una zona sin descubrir se dibuja gris/niebla y sus regiones no se pueden seleccionar ni reciben foco. Descubrir una zona no abre niveles: el acceso sigue siendo N→N+1.
- **Por qué:** Lucas quiere que el mapa se vaya revelando por grupos de cinco, pero sin cambiar la regla de acceso de RF-111. Derivarlo evita claves nuevas, migraciones y guardados incoherentes: un guardado viejo ya muestra lo que le corresponde, y el modo de pruebas (todo desbloqueado) muestra las tres zonas sin lógica extra.
- **Alternativas descartadas:** (a) **desbloquear cinco niveles de golpe** al entrar en una zona (contradice RF-111 y cambia la dificultad/progresión); (b) **guardar una marca por zona** (`zones_seen`): obliga a migrar guardados viejos, puede quedar desfasada del progreso y duplica una verdad que ya está en `unlocked`; (c) **descubrir por conquista** (ganar los cinco niveles de la zona anterior): retrasa el mapa respecto del acceso real, porque el 6 se abre con solo ganar el 5; (d) mostrar números con candado en la zona oculta (Lucas lo descartó el 2026-10-25); (e) animación de revelado con marca guardada (Lucas la descartó para esta versión).
- **Qué cambia:** agrega RF-709 a RF-711. No enmienda RF-111 ni RF-695. Precisa RF-688 (foco) y RF-691 (el atlas). La vista de tarjetas no cambia.
- **Riesgos aceptados:** si más adelante Lucas quiere una animación de una sola vez habrá que agregar una clave aditiva; hasta entonces la zona simplemente aparece al volver al mapa. El tono gris de lo no descubierto sigue pendiente de la muestra T485/T469.

## D-210 · Mejorar los assets de los niveles altos con muestras aprobadas antes de integrar

- **Fecha:** 2026-10-25 · **Estado:** propuesta de Claude sobre un pedido de Lucas. **Actualizado el 2026-10-26 (T522):** pinos y cabezas están integrados (T497/T498); piedra y marcas pasan a M80/T506; Lucas aprobó muestras para los seis adornos adicionales, con T523/T524 por delante. Las ocho preguntas originales quedan resueltas por elecciones directas o por los resultados T498/T516; ver transcripción fechada en el tablero. **Actualizado el 2026-10-27 (T524):** Lucas eligió cactus 02 y campamento vacío 02; los otros cuatro motivos aprobados el 2026-10-26 quedaron integrados en sus usos existentes, con dos variantes estables por coordenada. Capturas reales del motor y verificación en el tablero. T509 (2026-10-26) actualizó las reglas vigentes; la antigua alternativa (c), que consideraba la A canon intocable, queda reemplazada por D-212 y el OK A→H de Lucas.
- **Decisión propuesta:** abrir M79 (RF-712 a RF-714) como una mejora **solo de arte** de la decoración de los niveles altos (10 a 15, y 8 y 9 por la piedra con la A si Lucas lo confirma): la piedra con la A (`roca_marcada` y `simbolo_ruina`), los pinos nevados (nivel 13) y las cabezas de ganado (`huesos`, desierto). Flujo con compuerta 🎨: inventario → muestras por caso (para las cabezas, al menos cuatro, con cabezas de «monstruo» o de criatura alienígena) → Lucas elige → integración. Estética **actual** (atlas de Cántaro M76/T471, postes T437/T475, decoración renderizada T277, UI vigente), nunca la vieja.
- **Por qué:** Lucas ve que esos tres dibujos, planos y de M4/M5, desentonan con la decoración y los postes dimensionales ya integrados. Las muestras primero evitan integrar arte que él no eligió, igual que en T267b y T437.
- **Alternativas descartadas:** (a) **rehacer todos los dibujos planos** del tramo sin muestras ni aprobación: ensancha el alcance y toca la identidad de las ruinas del 14; Lucas autorizó muestras limitadas para seis casos y decide cada integración; (b) **integrar la primera propuesta** sin elegir: contradice el pedido de «varios ejemplos» y la regla de aprobación 🎨; (c) **cambiar el significado o la posición de la A** (por ejemplo, sacarla de la roca): era canon aprobado en G2 y solo se tocaría su ejecución gráfica. *(Alternativa histórica, reemplazada por D-212 y la aprobación A→H de Lucas el 2026-10-26.)*; (d) **modificar mapas o leyendas** para acomodar el arte: rompe «solo arte», los tests de cada nivel y los postes de T475; (e) **usar Codex para el arte final**: Lucas lo descartó para la propuesta original; la ampliación aprobada en T522 permite Codex solo para muestras de los seis adornos nuevos, que Lucas revisa antes de integrar; (f) **volver al SVG plano** porque es más simple: choca con el requisito de estética actual y con la guía §4; (g) **la palabra «alien» en los textos**: el canon fija «monstruo» como palabra general (§4) y evita «aliens» (§8), así que «alien» es solo una pista de forma para las muestras.
- **Qué cambia:** agrega RF-712 a RF-714. No enmienda RF previos. Cuando se integre, hay que actualizar la tabla de la guía de arte §4 con los archivos nuevos y los tests que listan los dibujos. No toca `SAVE_VERSION`.
- **Riesgos aceptados:** una cabeza muy extraña puede leerse como enemigo o como especie nueva (se juzga en la hoja a 34 px y queda la pregunta 6); el arte renderizado pesa más que el SVG y no se afirma nada sobre rendimiento; si el poste cubre una señal (niveles 8 y 9) el arte nuevo de esa señal no se verá en esa casilla.
- **Respuestas de Lucas a las muestras (2026-10-26, transcripción; no decide nada más que lo que dijo).**
  - **Piedra con la A (PR #95, T492):** las tres variantes de «roca marcada» y las tres de «piedra de ruina» **se descartan** (la A salía como letra tipográfica sobre una lápida). Literal: *«Hagamos un modelo de roca genérico en 3 colores. Mejor hagamos 2 o 3 modelos de roca realistas en línea con lo que ya venimos trabajando en 3 colores para poder usarlos en distintos mapas. Y usemos el mismo sistema que usamos para los banderines pero para poner distintas cosas, idealmente un símbolo no una A, ya que estamos que sea una H algo rara simulando un estilo gótico quizá. Así que sería rehacer con este enfoque».* → pasa a **M80 / D-212** (RF-716 a RF-719). T496 queda reemplazada.
  - **Pinos y abetos nevados (PR #96, T493):** integrar, **sin elegir variante propia**: se usan las que recomienda el informe de T493: **pino 01, abeto 01 y roca nevada 01**. T497 queda habilitada.
  - **Cabezas del desierto (PR #97, T494):** elegida la variante **01 · dos pares de cuernos**. T498 queda habilitada.
  - **Máscara gris de zonas ocultas:** Lucas eligió **G2** (es de M78/T488; la registra su propia tarea). **Bordes 12–13:** **A+B** (lo toma otro agente; no se toca acá).
  - **Estado de las ocho preguntas de M79 (actualizado en T522, 2026-10-26):** (1) niveles 8–9: sí, por tabla M80; (2) roca: pasa a M80; (3) misma huella por casilla; (4) nieve: pino/abeto/roca 01; (5) cabeza 01; (6) T498 verificó que no representa enemigo concreto; (7) T516 retiró pino, abeto, roca nieve y huesos; (8) Lucas autorizó muestras de seis adornos nuevos, sujetas a aprobación por pieza antes de integrar. T495 queda completada.

## D-211 · Halo punteado para «disponible» y tarjetas con las mismas insignias

- **Fecha:** 2026-10-25 · **Estado:** pedido de Lucas (T499 y T501) · **Propone:** Claude.
- **Qué:** con las insignias V3 (T474), un nivel desbloqueado sin victoria usa la insignia rebelde y se veía igual que uno ya jugado. Se lo marca con un halo dorado punteado (24 rayitas, radio 28,5 px a escala del mapa: afuera del borde de 26 px de la insignia y adentro del aro de selección de 31 px; el foco blanco queda en 36 px). La vista de tarjetas dibuja la misma insignia, número, candado y halo con el mismo código (`CampaignRegion.draw_badge`/`draw_halo`) a escala 0,69.
- **Por qué:** RF-695 pide que las dos vistas coincidan y que el estado no dependa solo del color; el halo es una señal de forma, estática, que no pelea con la selección (continua) ni con el foco (blanco). Reutilizar el mismo código evita que mapa y tarjetas se desalineen.
- **Alternativas descartadas:** (a) halo como en la muestra T469 (radio 22,7 px, **dentro** de la insignia real de 26 px: queda tapado); (b) pulso o brillo animado (RF-710 prohíbe la animación); (c) un cuarto color de insignia (arte nuevo que nadie aprobó, D-203); (d) dibujar las tarjetas con arte propio (se desalinean con el mapa).
- **Qué cambia:** agrega RF-715. No toca RF-111, RF-710 ni la receta del editor (RF-697). La tarjeta lleva un cuadro de 40 px arriba a la izquierda y baja el nombre del nivel a esa altura.
- **Riesgos aceptados:** en una tarjeta desktop el número de la insignia mide ~10 px; en celular real podría estar al límite y no se probó. Con las coordenadas actuales el aro de selección (31 px) y el de foco (36 px) de una región pisan a su vecina en el par 12–13 (ver T500): no se resolvió porque mover un nodo toca el atlas aprobado.

## D-212 · Rocas genéricas y marcas por datos; el símbolo de los Moradores pasa de la A a una H

- **Fecha:** 2026-10-26 · **Estado actualizado (2026-10-26, T509):** M80 especificada en PR #100; Lucas aprobó G2, tres modelos × tres colores, grabada/estela/pintada, tabla de niveles y reemplazos en T506. T507 y T508 están integradas (#126 y #127); T509 actualiza ahora el canon y las menciones vigentes. Lucas eligió además roca oscura para las cuatro señales del nivel 13 nevado. El canon A→H tiene OK escrito de Lucas (2026-10-26).
- **Decisión:** abrir M80 (RF-716 a RF-719): (1) **2 o 3 modelos de roca genérica en 3 colores**, realistas y en la estética actual, reutilizables en distintos mapas, que reemplazan el papel decorativo de `roca_marcada` y `simbolo_ruina` (9 niveles, 28 casillas; tabla en M80); (2) un **sistema de marcas por datos sobre el mecanismo de los banderines** (`postes_campana.json` / `CampaignPosts` / `overlay_post_cells()`): una capa visual que pone marcas de distintos tipos en casillas de un nivel, sin ocupar casillas jugables ni superponerse con otro ítem; (3) el **símbolo de los Moradores pasa de la A a una «H» rara de estilo gótico** (Lucas eligió G2, de bucle abierto). Nace de la respuesta de Lucas (2026-10-26) al PR #95: *«Hagamos un modelo de roca genérico en 3 colores… y usemos el mismo sistema que usamos para los banderines para poner distintas cosas, idealmente un símbolo no una A… una H algo rara simulando un estilo gótico quizá. Así que sería rehacer con este enfoque»*.
- **Por qué:** las muestras de T492 eran una A como letra tipográfica sobre una lápida: el problema no era el material sino que la roca y el símbolo estaban fundidos en un solo dibujo y la A parecía texto. Separar la **roca** (genérica, reutilizable) de la **marca** (dato + glifo) resuelve las dos cosas: la roca se usa en cualquier mapa y la marca se cambia, se agrega o se mueve sin rehacer arte ni tocar los JSON de los niveles. Los banderines ya probaron ese camino (T437, T475): los datos viven en un archivo visual, la capa se dibuja encima y ningún mapa jugable cambia.
- **Alternativas descartadas:** (a) **conservar la A** y rehacer solo el material: Lucas pidió expresamente otro símbolo, y las tres variantes de PR #95 ya mostraron que la A tipográfica no funciona; (b) **un único modelo de roca**: con 28 casillas en 9 niveles, y vecinas de a dos y tres, se repetiría visiblemente (y Lucas pidió 2 o 3); (c) **marcas pintadas sobre la roca como un asset único** (un PNG por roca-con-símbolo): cada cambio de glifo o de color obliga a rehacer todas las combinaciones, no sirve para poner marcas donde no hay roca y es justo lo que se descartó; (d) **hacer la marca una casilla nueva en la leyenda de cada nivel**: toca los `data/levels/*.json`, que M80 no puede tocar, y rompe los tests de cada nivel; (e) **dejar que la marca se superponga a otro ítem** (columna, flores, removible, otra marca, poste): el juego base no permite dos ítems en una casilla; (f) **destrabar los niveles 8 y 9 moviendo el poste**: es decisión de Lucas sobre T475, no de acá; (g) **editar el canon antes del OK de Lucas** por ser «solo una letra»: el cambio A→H ya tiene OK escrito de Lucas (T506, 2026-10-26); la edición documental sigue después de la integración, en T509.
- **Qué cambia:** agrega RF-716 a RF-719. **Enmienda sin reusar números:** reemplaza RF-713 (a) y las preguntas 1, 2, 3 y 7 de M79 en lo que toca a la piedra con la A; deja de valer en D-210 la frase de que la A es canon intocable y que «solo se toca su ejecución gráfica» (alternativa (c) de D-210), **confirmado por Lucas el 2026-10-26**. RF-713 (b) y (c), RF-712 y RF-714 siguen vigentes (RF-714 se precisa en RF-719). T496 queda reemplazada por T507 y T508; T492 queda cerrada como descartada. No toca `SAVE_VERSION`, mapas ni balance.
- **Menciones anteriores del símbolo A (inventario verificado en `origin/main` `b1f178f`, 2026-10-26; las rutas y líneas documentan el punto de partida). T509 ya actualizó las menciones vigentes de canon y reglas; las frases que permanecen son históricas, registran la propuesta reemplazada o describen el cambio aprobado.** *Cambiar* identificaba las referencias que requerían edición con el OK escrito de Lucas, ya recibido. *Histórica* = relata lo hecho en una fecha (resultados, ficha de una tarea cerrada, CHANGELOG ya publicado, arte ya entregado): **no se reescribe**, a lo sumo una nota «entonces A; ver D-212». *Regla* = prohíbe el símbolo en enemigos, la intro, etc.: la regla sigue vigente y T509 cambió la palabra por «el símbolo de los Moradores».
  - **Canon (`specs/10-universo.md`) — cambiar:** líneas 82 (ruinas «El símbolo A en piedra»), 92 (principio 2: «El símbolo A aparece en todas las regiones»), 173 (opción de nombre «B · Marcados»: «Por el símbolo A»; el nombre puede quedar), 230 (campamentos: «Todas llevan el símbolo A»), 239 («Qué significa el símbolo A»), 253 (tabla de señales: roca marcada, «La marca es **el símbolo A**»), 257 (símbolo en piedra de ruina), 268 (qué se aprende en 6–10), 274 (regla 3: «El símbolo A se repite… lo dibuja T218»), 289 (nivel 5), 295 (nivel 7), 296 (nivel 8), 306 (nivel 14) y 356 (lista de consistencia: «El símbolo A es el mismo…»). **Regla — cambiar la palabra:** 154 (Ladrón: «nunca lleva el símbolo A»), 159 y 160 (Cuadrilla), 208 (Coloso: «No lleva el símbolo A») y 373 (Cuadrilla en la v2 en 3D). Dato que no se resuelve acá: la línea 253 ubica la roca marcada en «1 y 5; las ruinas del 8», pero los JSON de 1 y 5 usan `estatua` y las rocas están en 7, 11, 12, 13 y 15.
  - **Textos del juego (`specs/11-textos-lore.md`, `data/`): no hay que cambiar nada.** Verificado con búsqueda: ninguno de los dos nombra la letra; hablan de «la marca» o «la misma marca» (`11-textos-lore.md` líneas 37, 40, 130, 322, 390; `data/levels/level_08.json:16`; `data/wiki/lore/las_ruinas.json:14`). `11-textos-lore.md` queda sin tocar aunque Lucas confirme el cambio; si Lucas prefiere que el texto nombre el símbolo, es otra decisión.
  - **Specs vigentes — cambiar (ya actualizado por T509):** `specs/01-spec.md:430` (nivel 14) y `:838` (nivel 10), y `CONTENIDO.md:479` (leyenda `s`). La búsqueda en el `README.md` actual no encontró esa mención que el inventario inicial atribuía a su línea 316. **Regla — actualizar la palabra (hecho por T509):** `specs/01-spec.md:1049` (Coloso), `:2715` y `:2782` (Cuadrilla); `specs/04-decisiones.md:776`, `:805` y `:807` (Coloso y Cuadrilla; son decisiones históricas con regla vigente: se agrega una nota, no se reescribe el texto de la decisión); `specs/05-guia-de-arte.md:121` (Ratero y Cargador); `specs/intro/guion.md:39`, `:53` y `:232` (la intro no la muestra); fichas vigentes de arte con la regla: `specs/tareas/T241-arte-intro.md:14`, `T244-arte-jefe-supremo.md:13`, `T257-arte-cuadrilla.md:11`, `T372-arte-novedades.md:11` y `:54`.
  - **Histórica — no se reescribe:** `specs/01-spec.md:770` y `:772` (T223/T224), `:1752` (reporte de Lucas del 2026-10-08); `specs/08-plan-cierre-v1.md:118`, `:122`, `:129`, `:130` y `specs/09-decisiones-pendientes-v1.md:75` (plan y preguntas de la V1); `specs/03-tareas.md:1612`, `:1690`, `:1755`, `:1758`, `:1772`, `:1784`, `:1787`, `:1840`, `:1852`, `:2012`, `:2022`, `:2065`, `:2106` y `:2613` (Resultados); `specs/tareas/T218-arte-senales.md:4`, `:18`, `:22`, `T223-niveles-6-7.md:15`, `T224-niveles-8-9.md:13`; `CHANGELOG.md:328`, `:361`, `:376` y `:391` (versiones ya publicadas; la entrada de la H se incorporó en T508); arte ya entregado en `art/t218-senales/`, `art/t219-removibles/prompts.md`, `art/t249-mejoras/prompts.md`, `art/t260-decoration/README.md`, `art/intro-v1/`, `art/t257-cuadrilla/` y `art/t372-muestras/prompts.md`.
  - **Código y tests — sin cambios en T509:** `tests/test_level_14.gd:2` y `:159` describen el glifo anterior en un comentario y un mensaje de test; la ficha limita esos cambios a un pedido explícito de Lucas, que no hizo falta para actualizar el canon documental. Los ids `roca_marcada` y `simbolo_ruina` **no cambian** (`specs/01-spec.md:953`, `:965`, `:970` y `:975` del nivel 14 los nombran como ids de leyenda). En T508 se retiran `assets/sprites/map/roca_marcada.svg`, `simbolo_ruina.svg` y `escombro.svg` al integrar sus reemplazos, según el OK de Lucas del 2026-10-26. El escombro activo (`assets/sprites/map/rendered/rubble_idle.png`) recibe H G2.
  - **Falsos positivos (la «A» de otra cosa; no se tocan):** la entrada A del mapa y la zona A del atlas (`specs/01-spec.md:288`, `:1782`, `:3856`; `CONTENIDO.md:513`; `scripts/logic/campaign_map.gd:188`, `scripts/logic/level_draft.gd:795`; `tests/test_level_draft.gd:107` y `:119`, `tests/test_map_editor.gd:180`, `tests/test_map_grid.gd:129`).
  - **Referencias de M79/M80 en el inventario inicial:** `specs/01-spec.md:1462` (B-62), `specs/02-plan-tecnico.md:1766`, `specs/03-tareas.md:79`, `:2842`, `:2848`, `:2850`, `:2864`, esta decisión y las fichas T490/T492/T494/T496. T509 actualiza el canon y B-63; el registro del arte aprobado de M79 queda en D-210 y T524.
- **Riesgos aceptados:** (1) **la H puede caer en lo mismo que la A** (leerse como letra de fuente, no como signo): por eso el glifo se juzga a 34 px sobre la roca y no se aprueba en una hoja ampliada; (2) cambiar el canon de una letra toca documentos aprobados en G2 y la intro, y se puede olvidar una mención: el listado de arriba es de una búsqueda con las frases «símbolo A», «piedra con la A», «A tallada» y «la A», y puede haber una forma de decirlo que no capturó; T509 repite la búsqueda antes de cerrar; (3) la marca grabada es una roca con dos capas dibujadas en un solo ítem: si el test de casillas se vuelve complejo, se hace que `grabada` sea siempre una entrada del archivo y no un caso especial; (4) una marca que oculta el ítem de atrás de una `X` cambia levemente la densidad visual del tema en ese nivel (ya pasa con los postes); (5) el arte renderizado pesa más que el SVG y no se afirma nada sobre rendimiento; (6) los niveles 8 y 9 siguen sin poste y su señal en `(0, 4)` queda como está.

### Registro de respuestas de Lucas (2026-10-26; T506/T522 y aclaración posterior)

- **Rocas:** tres modelos × tres colores; gris calizo para pradera/bosque, rojizo de arenisca para desierto y oscuro para ruinas. En su respuesta posterior sobre la nieve, Lucas eligió roca oscura para las cuatro señales del nivel 13; la roca decorativa nevada de T497 se conserva.
- **Glifo y canon:** G2, H gótica de bucle abierto; OK escrito al cambio A→H ya recibido.
- **Marcas:** grabada, estela y pintada, en biomas compatibles.
- **Niveles:** tabla M80, posiciones en niveles 7–15; no mover/destrabar los postes de 8 y 9.
- **Escombro:** cambiar el recurso activo `rubble_idle.png` a la H G2 y retirar el SVG legado `escombro.svg` al integrar.
- **Retiro de señales:** `roca_marcada.svg` y `simbolo_ruina.svg` se retiran al integrar sus reemplazos.

## D-213 · Separar los pares 12–13 con más escala y el nodo 13 al este

- **Fecha:** 2026-10-26 · **Estado:** decidido por Lucas (2026-10-26, combinando las opciones A y B de T500) · **Propone:** Claude (T500 midió y planteó A, B y C).
- **Qué:** (A) `CampaignMapView.MAP_SCALE` sube de 1,14 a **1,26**; (B) el nodo 13 del atlas pasa de (1000, 287) a **(1006, 287)** (6 unidades al este) y sus dos curvas vecinas se corren igual para que las tangentes no cambien (tramo 12→13: segundo control (984, 280) → (990, 280); tramo 13→14: primer control (1023, 293) → (1029, 293)). El resto del atlas, la costa, el fondo y los otros 14 nodos no se tocan.
- **Por qué:** con 1,14 y el nodo en 1000, los nodos 12 y 13 quedaban a 56,2 px: las insignias de 26 px no se pisaban (4,2 px de aire), pero el aro de selección (31 px) y sobre todo el de foco (36 px) de una región entraban en la insignia de la vecina. Con 1,26 y el nodo corrido quedan a **69,6 px**: 17,6 px entre bordes de insignia y **7,6 px** entre el aro de foco de una y la insignia de la otra. Es el par más apretado; los demás tienen entre 13,6 y 51,7 px con foco.
- **Alternativas descartadas:** (C sola) achicar los aros a borde + 3 y borde + 6: cambia lo que Lucas aprobó en T469 y no resuelve nada más; (dejarlo) aceptar el cruce de aros en 12–13: es justo el par que se ve al terminar la campaña, con foco de teclado o de mando; (A sola) llegar a 1,26 deja el par 12–13 en 62 px, es decir sin aire entre aro de foco e insignia vecina; (B sola) 6 unidades al 1,14 dan 62,9 px, con apenas 0,9 px de holgura con foco.
- **Qué cambia:** el lienzo del mapa pasa de 1413,6 a **1562,4 px** de ancho (472 px más que la vista de 1090: hay más desplazamiento horizontal en PC, es esperado). La altura (380 px) no cambia; la franja del atlas visible arranca igual en `MAP_TOP` = 160 y ahora cubre 301,6 unidades de alto en lugar de 333,3. No cambia ningún RF (RF-690 sigue pidiendo áreas táctiles de 56 px sin pisarse; ahora ni los aros se pisan). El fondo (`assets/ui/campaign_map_background.svg`) no cambia: no dibuja nodos ni ruta.
- **Riesgos aceptados:** (1) **los rótulos** de 82 px («10 · La mina vieja», «11 · Puesto sec…», «12 · El cañadón», «13 · Paso alto») **siguen montándose** porque los nodos están a 70–80 px: no se resolvió y no se implementa sin decisión de diseño (ver T502) **[resuelto el 2026-10-26 por decisión de Lucas en T515: el rótulo completo solo en el nivel elegido o con foco]**; (2) más desplazamiento en celular; (3) la máscara G2 (T488) y cualquier arte futuro del mapa deben usar estas coordenadas y esta escala.

## D-214 · Panel de torre: PC-A en la PC y CEL-B en el celular

- **Fecha:** 2026-10-26 · **Estado:** decidida (sin implementar; T513 y T514) · **Decidió:** Lucas, eligiendo entre las maquetas de T510 («PC-A» y «CEL-B»); **propone:** Claude (T510 recomendaba PC-A + CEL-A; Lucas eligió CEL-B).
- **Qué:** (PC) ficha PC-A: 270 px de ancho, alto según el contenido (tope de 320 px) y sin barra de desplazamiento; Daño, Cadencia y Alcance en filas rótulo-valor a la misma letra; el «antes → después» **dentro de la frase de cada efecto**; sin filas que no aplican (ni «DAÑO 0» ni «Apuntar» apagado); «Voladores» como ícono con tooltip; «Mejorar» sin oro dice «faltan N»; botones de hierro y bronce, con Apuntar y Vender a media anchura. (Celular) barra CEL-B: se mantiene el orden de hoy, el texto queda en dos renglones cortos, «Mejorar» (320 px) lleva abajo el cambio que se compra y Apuntar se reduce a un ícono con el modo. Además, el error de la barra del celular (formato y desborde) se corrige ya y por separado (T511, PR #106).
- **Por qué:** Lucas pidió repensar el panel porque «es necesario pero ocupa mucho espacio y no me parece estético». T510 midió que la PC tapa ≈ 12 % del mapa con 320 px fijos, que 6 de 13 casos necesitan scroll y que el efecto que cambia **desaparece** de su renglón (la Eléctrica nunca dice que el rayo salta; el Estandarte no dice que da apoyo). PC-A deja entre 61 y 81 % del área de hoy, sin scroll, cumple RF-677.1 tal como estaba escrito y reutiliza una sola función de `TowerText` para las frases. CEL-B cabe en los 96 px que ya tiene la barra sin tocar el tamaño de los botones y pone el «antes → después» donde se decide la compra, en el propio botón.
- **Alternativas descartadas:** **PC-B** («lo que tenés y lo que comprás»: tarjeta-botón con lista de cambios): exige enmendar RF-677.1 y RF-618 con rótulos de panel nuevos (`etiqueta_panel`), y deja el cambio lejos de su efecto; **PC-C** (tira mínima de 256 × 132 con un tooltip «i»): esconde información de decisión, pide íconos nuevos (compuerta de arte) y cambia casi todos los textos esperados; **CEL-A** (texto de ~650 px entre Vender y Mejorar, con el cambio en su lugar): era la recomendada de T510 y es de bajo costo, pero Lucas prefirió que el cambio viva en el botón que lo compra; **CEL-C** (barra mínima y hoja de detalle): un toque más para ver números, hay que resolver los gestos de cierre y la convivencia con el zoom y el carrito; **las propuestas de Codex** (`gpt-6.1-sol`: ficha de 340 × 308, franja de 700 × 220, banda de celular de 1280 × 280 y otras): coinciden en la flecha dentro de la frase y en no tener scroll, pero resuelven el espacio **agrandando** el panel, lo contrario de lo que pidió Lucas; **dejar el panel como estaba**: el celular se corta y la PC tiene scroll y pierde información.
- **Qué cambia:** enmienda con fecha RF-616, RF-617, RF-650, RF-677 (puntos 1, 2 y 4: aclaraciones), RF-686 y RF-512 (estado «torre»); nuevos RF-721 (PC-A) y RF-722 (CEL-B); plan M75 (puntos 7 y 8); tareas T513 (PC-A) y T514 (CEL-B); T465 no se cierra hasta T513 y T514. **No cambia** D-193 (sigue vigente: cada dato una vez, sin «Al nivel N:» ni «Nivel N/3»), ni D-194 a D-197 (el hover de «Mejorar», los dos toques, el arco del Estandarte y Opciones siguen igual), ni `data/ui/mejoras.json`, precios, daño, venta, reglas de mejora ni `SAVE_VERSION`.
- **Riesgos aceptados:** (1) las maquetas son HTML del navegador y no del motor: puede haber ±1 renglón en frases largas; (2) los íconos de las maquetas (ala, moneda, mira, cruz) **no son arte aprobado**: si T513/T514 los usan, pasan por la compuerta de arte; (3) la maqueta CEL-B deja ≈ 312 px entre Mejorar y Vender y la cuenta de 35 mm da ≈ 376 px (ver RF-722): **T514 lo midió en el motor** (390 px de borde a borde con los 35 mm conservados; la maqueta equivale a ≈ 29 mm) y resolvió corriendo el texto, que queda en 204 px con letra de 16 a 20 px; **Lucas decide** si prefiere los 29 mm con más lugar para el texto; (4) ningún teléfono real ni Windows probó nada.

## D-215 · Selector de niveles: Mesa de mando y rótulo «Comunidad» (2026-10-26)

- **Decisión:** adoptar la composición Mesa de mando de T518 y reemplazar el rótulo «Mapas de la comunidad» por «Comunidad», como pidió Lucas el 2026-10-26. La resolución funcional es horizontal 1280×720 en PC y celular; la navegación se adapta en anchos menores y no se toma como referencia la maqueta vertical 720×1280. Se conservan el atlas, las tarjetas, el orden y comportamiento de páginas, el progreso, la carpeta, los modos dinámicos, el selector Mapa/Tarjetas y la tira de pruebas.
- **Motivo:** la vista actual concentra controles y contenido en una columna rígida y deja mal aprovechado el espacio; Mesa de mando da jerarquía y navegación acorde con la UI actual. El mapa y las tarjetas ya están aprobados como contenido y no necesitan rediseño interno.
- **Alcance:** RF-723 regula el marco y distribución; T520 implementa y verifica. No agrega arte, modos, datos ni reglas de selección. T520 depende de T519 integrado. Los PR de spec y código apuntan ambos a `main`; el de código explica esa dependencia.
- **Riesgo/condición:** no afirmar prueba de celular real. Si Mesa de mando exige cambiar el contenido visual o la interacción aprobada del atlas o las tarjetas, se conserva lo existente y se consulta a Lucas antes de ampliar el alcance.

## D-216 · Pasar las partidas manuales de campaña a después de V1 (2026-10-27)

- **Decidió:** Lucas, respuesta explícita del 2026-10-27.
- **Qué:** las pruebas manuales de campaña T280 (niveles 2 y 7), T226 (6–10), T283 (nivel 9 con Mortero), su sesión conjunta T453 y T238 (campaña completa 1–15 en PC y celular, desde un guardado nuevo) se hacen después de publicar V1. T266 queda abierta hasta la validación humana de T280, pero esa validación deja de bloquear la publicación. T239 ya no depende de T238; puede usar las capturas vigentes de T236. T238 pasa a ser seguimiento de la versión publicada y cualquier problema se registra como tarea para una actualización, sin cambiar silenciosamente la versión publicada.
- **Guardados:** no se prueba ni migra el guardado viejo del primer tester. La campaña post-V1 comienza desde cero. El análisis de guardados nuevos para balance/rendimiento sigue diferido hasta después de V1, como quedó registrado en T522.
- **T268:** sigue antes de V1 para preparar/identificar la build y sostener el checklist de publicación. No se valida el archivo viejo del tester; la lista de salida de 1.0.0 está en T375.
- **Motivo:** Lucas quiere cerrar/publicar la V1 antes de invertir en las partidas completas; el guardado anterior ya quedó en el pasado y la validación se hará sobre el guardado nuevo.
- **Alternativa descartada:** mantener T238 como compuerta de T239 y dejar toda la campaña manual dentro del cierre previo a publicar.
- **Riesgo aceptado:** la versión publicada todavía no tendrá resultados de esas partidas humanas; si muestran un defecto, habrá que priorizar y publicar una actualización. La decisión no marca pruebas como hechas ni reemplaza pruebas de código, mediciones ni la revisión de arte.

## D-217 · Hacer más clara la presentación y ofrecer el juego completo en inglés (2026-10-27)

- **Decidió:** Lucas, pedidos directos en la conversación del 2026-10-27; selector de idioma confirmado en su respuesta posterior.
- **Qué:** (1) el modo Tarjetas omite niveles de campaña bloqueados, manteniendo visibles e inspeccionables en el mapa según RF-688; (2) el diálogo para volver al menú conserva título y botones y quita el texto contextual largo, con como máximo «No se guardará el progreso de esta partida.»; (3) las franjas laterales existentes bajan brillo/saturación sin ampliar la vista jugable; (4) el idioma por defecto es español y Opciones ofrece una preferencia persistente Español/Inglés para todo el texto visible del juego.
- **Motivo:** el mapa y las tarjetas deben mostrar un acceso coherente; el diálogo debe comunicar la decisión sin apartados largos; las franjas deben acompañar al juego sin competir con él; el inglés permite jugar todo el contenido con una sola preferencia.
- **Alternativas descartadas:** conservar tarjetas bloqueadas que el jugador no puede abrir; mantener el inventario detallado de progreso en el cuadro breve de salida; rediseñar o expandir las franjas 2D; agregar selector de idioma sin traducir todo el contenido visible.
- **Alcance:** RF-724 a RF-727 y tareas T531 a T534. El cambio de franjas usa los fondos existentes; no produce arte. La traducción cubre textos dinámicos, accesibilidad, contenido y pantallas del juego, con nombres propios/canon preservados; no traduce identificadores internos ni documentación de desarrollo.
- **Riesgos/condiciones:** la localización requiere inventariar tanto textos codificados como datos visibles, mantener placeholders/plurales y revisar límites de UI en PC y celular simulado. Un texto no inventariado no debe dejarse en español dentro del modo inglés. No se afirma prueba en teléfono real.
- **Fuera de alcance:** alterar progreso, balance, reglas, formato del guardado de campaña, `SAVE_VERSION`, vista 2D, arte o música. La canción original de ciencia ficción queda como decisión/tarea aparte tras confirmar su destino (menú, combate o ambos).

## D-218 · Flora de Cántaro: las tres muestras aprobadas rotan por casilla

- **Fecha:** 2026-10-27 · **Decidió:** Lucas, respuesta directa a T540.
- **Qué:** conservar las tres variantes T540 (A trompetas, B cápsulas, C roseta) y rotarlas entre las casillas del dibujo `flores`. La selección será determinista por coordenada: una casilla no cambia de planta al volver a abrir el nivel. Los PNG nuevos de la familia pintada dimensional vigente son los modelos aprobados para convertirse en activos mediante T542; hasta ese merge el runtime todavía carga `assets/sprites/map/flores.svg`. Después, la SVG se conserva como histórico, sin uso en runtime ni autoridad estilística.
- **Dirección de Cántaro:** Lucas aprobó las tres muestras y señaló que se perciben como plantas terrestres extrañas; se conserva esa lectura vegetal, con sus pliegues, asimetría y paleta inusual como señal de otro planeta. No se agrega lore, nombre de especie ni propiedad biológica. Los PNG aprobados se integran sin redibujar ni recolorear.
- **Alcance:** RF-728 amplía el dibujo `flores` existente para las casillas oficiales de los niveles 1, 3, 4 y 5 y mapas de comunidad que ya lo declaran. No se alteran leyendas, ubicaciones, casillas, balance, progreso o guardados. T541 documenta; T542 implementa tras el merge de T540 (#139) y T541.
- **Alternativa descartada:** elegir una sola variante o cambiar al azar por partida; Lucas pidió conservar las tres, y la aleatoriedad haría que una misma casilla cambiara de aspecto entre sesiones. También se descarta seguir usando la SVG histórica como modelo visual porque no pertenece a la familia actual.


## D-219 · El final del juego muestra una imagen luminosa solo con toda la campaña en 3 estrellas

- **Fecha:** 2026-10-28 · **Decidió:** Lucas, pedido directo en la conversación (la frase del epílogo y la regla de las dos imágenes).
- **Qué:** el epílogo conserva su estructura y su frase única, y tiene **dos variantes de imagen**: la luminosa (colonia iluminada, fuegos de los Moradores alejándose) **solo** si los 15 niveles de la campaña tienen 3 estrellas; en cualquier otro caso, la misma escena con una **referencia oscura** (clima y colores en un punto lejano). Lo especifica RF-729.
- **Motivo:** el final deja la pregunta «¿por cuánto tiempo más? ¿A qué costo?» abierta a propósito; la imagen refleja que el logro perfecto cierra con esperanza y cualquier otro cierre deja una sombra lejana. Premia dominar la campaña sin agregar mecánicas ni contenido de juego.
- **Cómo se decide:** se **deriva** al abrir el epílogo de `GameFlow.level_stars()` (que sale de la mejor cantidad de vidas guardada, RF-93), igual que `is_campaign_complete()` deriva «campaña terminada» de los niveles completados. Una función nueva `GameFlow.is_campaign_perfect()` lo expresa.
- **Alternativas descartadas:**
  - **Un campo nuevo en el guardado** («final luminoso desbloqueado»): obligaría a agregar una clave (aunque aditiva), a decidir cuándo escribirla, a arreglar guardados existentes y a que el epílogo escriba al verse (hoy no escribe nada, RF-471). Con la derivación el resultado siempre coincide con las estrellas reales del guardado y no toca `SAVE_VERSION`.
  - **Contar solo las estrellas de la partida que acaba de terminar:** un jugador perfecto que gana el 15 con 2 estrellas por una vida perdida vería la oscura aunque ya tuvo 3 en ese nivel; las estrellas del juego son por mejor marca (RF-93).
  - **Un umbral más laxo** (por ejemplo, 14 de 15 niveles, o un promedio): Lucas pidió «todos con 3 estrellas».
  - **Una sola imagen para todos:** pierde el premio por completar la campaña.
  - **Una tercera imagen intermedia:** no la pidió Lucas; queda como pregunta Q2 de RF-729. No se agrega por cuenta propia.
- **Alcance:** RF-729 (enmienda de RF-471). Sin cambios en el guardado, `SAVE_VERSION`, balance, desbloqueos, créditos ni en el texto del epílogo. T546 implementa tras T545 y la aprobación de las muestras; T547 retira el arte viejo de T233.
- **Enmienda (2026-10-28, Lucas):** la luminosa **no es arte nuevo**: es la imagen vigente `assets/sprites/story/epilogue.png` (T233), sin cambios ni retiro; las dos muestras luminosas nuevas se descartan. La oscura es la muestra «Oscura 01» de `art/t546-final/`, integrada como `assets/sprites/story/epilogue_dark.png`. Créditos iguales, sin variante intermedia, frase sin cambios. La regla de estrellas y el cálculo al abrir no cambian. La «Alternativa descartada» de la tercera imagen queda cerrada: son dos.
- **Riesgos/condiciones:** (1) si en el futuro cambia `Rules.stars_for`, cambia quién ve la luminosa, sin tocar guardados; (2) la regla recorre `level_count()`, así que una campaña con más o menos de 15 niveles sigue funcionando; (3) las muestras de arte fuera de `assets/` necesitan OK escrito de Lucas y la compuerta de estilo de `05-guia-de-arte.md`; hoy no hay arte aprobado, así que la integración no puede cerrarse sin él.


## D-220 · El paquete exportado excluye `Capturas/`

- **Fecha:** 2026-10-28 · **Decidió:** Claude (política técnica de empaquetado, a partir del hallazgo H1 de la auditoría T538 pedida por Lucas); sin cambios de jugabilidad. **Estado:** vigente salvo que Lucas diga otra cosa.
- **Qué:** el `exclude_filter` de los tres presets suma `Capturas/*` y la carpeta lleva un `.gdignore`. Lo especifica RF-730.
- **Motivo:** el export de hoy empaquetaba 257 capturas de documentación importadas sin pérdida: **176 MB de 236,8 MB del `.pck` (74 %)**, sin que el juego las use (ningún `.gd`, `.tscn`, `.tres`, `.json` ni `project.godot` las nombra). Con la exclusión el `.pck` pesa 60,7 MB. Es un cambio de configuración, sin tocar arte, código ni datos.
- **Alternativas descartadas:**
  - **Mover o borrar `Capturas/` del repositorio** (Releases, LFS, otra rama): es la decisión D1 del informe T538 y es de Lucas; el `README.md` muestra tres capturas de `T520-*` desde esa carpeta. No se decide acá.
  - **Reescribir el historial** para sacar los blobs (141 MB): decisión D2 de Lucas; implica `push --force`, que está prohibido sin permiso.
  - **Solo `.gdignore`, sin filtro:** una carpeta ignorada no entra al paquete, pero el filtro es explícito, se ve en `export_presets.cfg` y protege si alguien quita el `.gdignore`. Se hacen las dos cosas.
  - **Solo el filtro, sin `.gdignore`:** Godot seguiría importando las capturas (unos 170 MB de caché y minutos de `--import`, en CI y en cada worktree) y generaría archivos `.import` sin seguimiento que ensucian `git status`. Se comprobó que ninguna herramienta (`tools/*.gd`, `art/**/capture*.gd`) ni test lee `res://Capturas`, así que el `.gdignore` es seguro.
  - **Excluir más carpetas:** `art/*` ya estaba excluido y el baseline no muestra otra carpeta de documentación en el paquete (`scenes`, `scripts` y `data` suman menos de 1 MB). No hay nada más que filtrar.
- **Alcance:** RF-730, T550. Sin cambios de guardado, balance ni jugabilidad.
- **Riesgos/condiciones:** (1) quien quiera ver las capturas desde el editor de Godot ya no las ve en el panel de archivos; siguen en disco y en GitHub; (2) una herramienta nueva que cargue `res://Capturas/...` fallaría: tendría que leer desde disco o usar otra carpeta.

## D-221 · La receta cosmética del editor solo se ve en los postes, no en las insignias del selector

- **Fecha:** 2026-10-28 · **Decidió:** Lucas (propuesta aceptada: «T553 con la enmienda»). **Estado:** vigente.
- **Qué:** RF-697 dejaba abierto que la mitad del jugador de la insignia del selector (mapa y tarjetas) usara la receta del editor de banderines. Se enmienda para que la receta se vea **solo en los postes del jugador con 3 estrellas**. La insignia del selector sigue con las V3 aprobadas fijas, que es lo que hace el código.
- **Motivo:** el código nunca lo implementó; hacerlo exigía pasar el contexto de la receta por Game hasta `CampaignRegion` y cambiar lo que se ve en el selector de forma no trivial, a pocas semanas de la V1.
- **Alternativas descartadas:** implementarlo ya (más superficie y riesgo antes de publicar; se puede retomar después de la V1 si Lucas lo quiere).
- **Alcance:** RF-697 y RF-664 (texto), T553. Sin cambios de código, guardado, balance ni jugabilidad.

## D-222 · Inglés por tandas: nombres propios, Lore diferido y selector oculto hasta que esté coherente (2026-10-28)

- **Fecha:** 2026-10-28 · **Decidió:** Lucas (respuestas a los puntos a decidir del inventario de T533, pasadas al ejecutor de T534). **Estado:** vigente.
- **Qué:** (1) se traducen los nombres comunes (Moradores → *Dwellers*, lugares y objetos comunes) pero se conservan **«Cántaro»** y **«Compañía Meridiana»**; (2) los textos de Lore (lugar, entrada y victoria de los 15 niveles, nombres y descripciones de niveles, epílogo, créditos, artículos de Lore de la Wiki e intro narrativa) se traducen **después de T545**, que cambia la redacción española: hasta entonces no se tocan y, en modo inglés, siguen saliendo en español por el respaldo del catálogo (excepción conocida y documentada); (3) el inglés del Lore lo aprueba Lucas; (4) «Monsters & Canons», las iniciales de los récords y el formato de números y versión son iguales en ambos idiomas. Además, T534 se entrega **por tandas**: cada pantalla que pasa al catálogo conserva el español idéntico, y el selector de idioma (`Localization.SELECTOR_ENABLED`) **no se muestra** hasta que el modo inglés quede coherente salvo el Lore documentado.
- **Motivo:** traducir el Lore antes de T545 obligaría a traducir dos veces; mostrar un selector con la mitad de las pantallas en español rompería RF-727 («ningún texto normal queda en español»). Migrar por pantallas permite revisar cada tanda y deja el español intacto (los tests de siempre siguen verdes con el catálogo `es`).
- **Alternativas descartadas:** traducir también el Lore ya (retrabajo); traducir «Cántaro» y «Compañía Meridiana» (son el canon de `specs/10-universo.md`); habilitar el selector con el inglés parcial; usar el texto en español como clave (se rompería al corregir la redacción).
- **Alcance:** RF-727 (estado de implementación), T534. Sin cambios de guardado (`settings.language` ya existe; el idioma se conserva al entrar y salir del modo de pruebas), balance ni canon.
- **Riesgos/condiciones:** (1) mientras el selector siga oculto, nadie puede elegir inglés desde el juego; solo los tests y `tools/capture_menus.gd` lo usan; (2) los textos aún no migrados salen en español en modo inglés; (3) el inglés de esta tanda lo revisa Lucas junto con el del Lore.
- **Segunda tanda (2026-10-29):** se aplicó la misma regla a la partida, resultados, tutorial, selector, Wiki, novedades, torres y enemigos. Criterios que se fijaron al hacerlo: los archivos de `data/` conservan el español y el inglés vive en el catálogo con la clave `<dominio>.<id>.<campo>` (`Localization.data_text`); los números siguen con coma decimal en los dos idiomas; «1 oleadas» en español no se corrige (un test lo exige y no es parte de esta tarea); los mensajes de validación para quienes hacen mapas, modos o datos y los avisos de consola quedan en español por ahora. Falta todavía el Lore, el editor y esos mensajes, así que el selector sigue oculto.
- **Tercera tanda (2026-10-29):** se tradujo el editor de mapas y de banderines, los mensajes de validación para quienes hacen mapas, modos y datos de obstáculos (`LevelFile`, `MapGrid`, `LevelDraft`, `ModePacks`, `CommunityMaps`, `LevelTexts`, `ObstacleCatalog`) y el panel del modo de pruebas. Criterios que se fijaron: (1) el español de cada mensaje no cambia ni una letra y los marcadores son `{nombre}` (los plurales usan `.one`/`.other`); (2) las claves de JSON que un mensaje cita entre comillas (`"cantidad"`, `mapa:`) **no se traducen**, porque quien edita el archivo las escribe en español; (3) los mensajes de validación de los **datos de desarrollo** (tutorial, intro, consejos, novedades, artículos de la Wiki, créditos, configuraciones de alcance y de mejoras, el propio catálogo de idiomas, `balance_args`, `collection_definitions`) **quedan en español**: solo salen por `push_warning`/`push_error` o en tests, nunca en una pantalla, y D-222 ya dejó fuera la consola; (4) «Meridiana» (paleta de banderines) y «Chevron» quedan iguales en inglés por ser el nombre de la compañía y una palabra de heráldica ya inglesa. **Qué falta para habilitar el selector:** el inglés del Lore (lugar/entrada/victoria y nombres de nivel, epílogo, créditos, 11 artículos de Lore, intro) y que **Lucas apruebe** poner `Localization.SELECTOR_ENABLED = true`; hasta entonces el inglés solo se ve con los tests y `tools/capture_menus.gd`.


## D-223 · El zoom llega a 2,0 y un dedo mueve el mapa acercado

- **Fecha:** 2026-11-02 · **Estado:** propuesta desde las notas de Lucas; aprobada al mergear T562. **Reemplaza en parte a D-205**: solo el tope de 1,0 y su alternativa descartada «aumentar zoom».
- **Qué:** tope de zoom 2,0 en PC y celular (RF-731). Con zoom y sin fantasma, un dedo desplaza el mapa (RF-732).
- **Por qué:** Lucas informó que el acercamiento es muy chico y que no se puede mover libremente. La causa está medida: en 20 × 9 el zoom va de 0,97 a 1,0, y los niveles 1 a 9 son todos de ese tamaño. D-205 fijó el tope para conservar la escala jugable, pero en la práctica deja sin zoom a casi toda la campaña.
- **Alternativas descartadas:** subir el tope solo en el celular (son el mismo código y el mismo dato, y la PC tampoco acerca en 20 × 9); achicar el encuadre mínimo (el mapa ya entra entero); desplazar con un dedo también en el zoom mínimo (se movería el mapa por accidente al intentar tocar una casilla).
- **Riesgos:** el suelo y los adornos pueden verse blandos a 2,0. T568 lo muestra en capturas; si se ve mal, Lucas elige un tope menor cambiando el dato.
- **Refs:** RF-731, RF-732, RF-505, RF-506, RF-701, H-07 de T454.

## D-224 · Los costados se usan para controles, no para más mapa

- **Fecha:** 2026-11-02 · **Estado:** propuesta desde las notas de Lucas; aprobada al mergear T562. **Mantiene D-204**: el juego sigue en un marco de 1280 × 720. **Enmienda RF-702**: un botón del riel sí actúa; el resto de la franja, no.
- **Qué:** rieles de botones en las franjas cuando hay al menos 96 px lógicos por lado (RF-733, RF-734). La presentación de jefes también cubre esas franjas (RF-738). **No** se hacen mapas más largos para el celular por ahora (B-64).
- **Por qué:** Lucas preguntó si conviene hacer mapas más largos o usar ese espacio para despejar la pantalla, y las dos ideas compiten por los mismos píxeles. Los rieles sirven en los 15 niveles sin tocar el balance y dejan los controles donde caen los pulgares. Los mapas largos exigirían salir del marco lógico (D-204), mantener variantes por pantalla de cada nivel y volver a balancearlas, y no servirían en 16:9. Además, los niveles 12 a 15 ya usan 26 columnas de ancho.
- **Alternativas descartadas:** pasar a `expand` (ya descartado en D-204); agrandar la barra de abajo (tapa más mapa); rieles también en 16:9 (no hay lugar sin tapar el mapa).
- **Riesgos:** los botones viven fuera del `SubViewport`, así que el tutorial no los puede señalar con su capa (RF-739 lo resuelve) y hay que evitar una doble acción por toque. El área segura del sistema (H-19 de T454) puede comerse el riel: por eso el ancho se mide después de descontarla.
- **Refs:** RF-699, RF-702, RF-733, RF-734, RF-738, B-64.

## D-225 · «Menú» reemplaza a la X en el celular

- **Fecha:** 2026-11-02 · **Estado:** propuesta desde las notas de Lucas; aprobada al mergear T562. Enmienda RF-511.
- **Qué:** el botón abre el menú de pausa de la PC, y «Salir» confirma con RF-460 (RF-735).
- **Por qué:** Lucas pidió que el botón de salir sea el menú de opciones que hay en la PC antes de elegir salir. La confirmación se mantiene en el celular porque hoy ya protege contra perder la partida, y queda un toque más lejos.
- **Alternativas descartadas:** dejar la X y sumar un botón «Opciones» (más botones sobre el mapa); salir sin confirmar, como el menú de pausa de la PC (el dedo se equivoca más que el mouse).
- **Refs:** RF-114, RF-460, RF-511, RF-735.

## D-226 · La barra de la torre: cerrar a la izquierda, vender lejos y marca de selección

- **Fecha:** 2026-11-02 · **Estado:** propuesta desde las notas de Lucas; aprobada al mergear T562. Enmienda RF-512, RF-513 y RF-722 en el orden, no en los tamaños.
- **Qué:** nuevo orden de RF-736 y marca de RF-737.
- **Por qué:** Lucas informó que «Vender» cae donde estaba «Empezar oleada» y no le convence aunque pida confirmación, que la × debe ir totalmente a la izquierda y que no se ve qué torre está elegida. El reordenamiento entra sin achicar nada: los anchos de hoy suman 1263 px de los 1264 disponibles.
- **Consecuencia aceptada:** sin rieles, «Mejorar» pasa a ocupar la zona de «Empezar oleada». Es el mal menor: un toque de más solo lo arma, sin cobrar (RF-681). Con rieles, la zona de «Vender» queda en otro costado.
- **Alternativas descartadas:** ocultar «Vender» detrás de un submenú (un toque más para una acción común); cambiar «Empezar oleada» de lugar (es el botón más repetido y funciona).
- **Refs:** RF-513, RF-681, RF-722, RF-736, RF-737.

## D-227 · Doble toque en una casilla vacía: el catálogo en el celular y la barra en la PC

- **Fecha:** 2026-11-02 · **Estado:** propuesta desde las notas de Lucas; aprobada al mergear T562.
- **Qué:** RF-740.
- **Por qué:** Lucas pidió que el doble toque abra el carrito en PC y celular. La PC no tiene carrito: tiene las torres siempre a la vista en la barra. Lo más fiel y barato es llevar al jugador a esa pestaña y hacerla pulsar. El gesto con fantasma ya confirma una compra (RF-505), así que se conserva.
- **Alternativas descartadas:** portar el catálogo a la PC (`MobileHud` no existe en ese modo y duplicaría la barra); abrir también en camino o en bloqueadas (ahí no se puede construir).
- **Refs:** RF-505, RF-510, RF-740.

## D-228 · La Ráfaga mejora su cadencia 0,8 / 1,1 / 1,4

- **Fecha:** 2026-11-02 · **Estado:** propuesta desde las notas de Lucas; aprobada al mergear T562.
- **Qué:** RF-742. La cadencia sube +37 % y +27 % por nivel, frente a +12 % y +11 % de hoy.
- **Por qué:** Lucas informó que el aumento se nota poco y que casi nadie compra la torre. La Ametralladora sube +25 % y +20 %; la Ráfaga queda apenas por encima porque es una torre de corto alcance que falla muchas púas.
- **Límite honesto:** subir la mejora no cambia por sí solo la decisión de comprar el nivel 1. Si después de T563 se sigue sin comprar, lo siguiente a mirar es su alcance de 2 casillas (sugerencia anotada en §13).
- **Alternativas descartadas:** bajar el precio o subir el alcance (no se pidió).
- **Refs:** RF-162, RF-742.

## D-229 · Recursos, agua y estandartes se deciden con un informe antes de tocar el tutorial

- **Fecha:** 2026-11-02 · **Estado:** propuesta desde las notas de Lucas; aprobada al mergear T562. Lucas eligió el 2026-11-03; ver D-231 a D-234 y las preguntas aún abiertas.
- **Qué:** T575 (Opus) propone cómo cerrar recursos y estandartes, si el agua es un recurso, qué enseña el nivel 1 y qué se presenta o se guarda para la parte 2 y la versión 3D. **Lucas elige** y recién ahí se escriben los `RF` y arrancan T576 y T577.
- **Por qué:** Lucas pidió que el primer nivel explique todas las mecánicas, pero reconoció que recursos y estandartes todavía no están afinados. Hoy el nivel 1 no tiene ni unos ni otros: el Estandarte exige cinco avances y no se puede construir en los niveles 1 a 5 (RF-360), y RF-577 prohíbe cambiar el mapa, el oro y las oleadas de ese nivel. Enseñar eso exige decidir antes cuál regla cambia. El agua además toca canon: el oasis y el nombre Cántaro ya dependen de ella (`10-universo.md`).
- **Alternativas descartadas:** escribir ya el tutorial completo (se rehace cuando cambien las mecánicas); decidir el agua en esta spec (Lucas pidió pensarlo bien).
- **Refs:** RF-360, RF-361, RF-398, RF-417, RF-574, RF-577, `10-universo.md`, `06-monsters-canons-3d.md`.

## D-230 · PvP: solo investigación

- **Fecha:** 2026-11-02 · **Estado:** pedido de Lucas. El multijugador sigue excluido de la V1.
- **Qué:** T578 (Opus) investiga qué tan fácil es una competencia en tiempo real, con dos teléfonos o PC en la misma red. **No se escribe código del juego.**
- **Por qué:** Lucas lo pidió como investigación, sin aplicarlo todavía.
- **Refs:** T578.


## D-231 · Tutorial escalonado T-2
- **Fecha:** 2026-11-03 · **Decidió:** Lucas · **Estado:** elegido.
- **Qué y por qué:** el nivel 1 presenta gestos, avance y lo que viene; lecciones breves en 6–11 enseñan cada mecánica al aparecer. Evita modificar el mapa básico y reparte la enseñanza. T576 y T581; RF-743–744.
- **Alternativas:** T-1 sola no enseña luego cada mecánica; T-3 exige cambiar mapa y progresión. Textos finales sujetos a aprobación de Lucas.

## D-232 · Recursos confiables, estratégicos y canjeables
- **Fecha:** 2026-11-03 · **Decidió:** Lucas · **Estado:** dirección elegida; valores y activación del bloque pendientes.
- **Qué y por qué:** R1/R2, menos oro alto medido, fuentes de distinta duración y canje unitario bajo y por bloque con bonus; hacer los recursos comprensibles y útiles. RF-745, RF-746, RF-748; T581–T585.
- **Alternativas:** no se eligió cobrar recursos por mejoras ni nuevos precios de torres; se mantiene Q-22, RF-418 y D-083. Claude propone aviso o botón en vez de canje silencioso por el Mortero; es propuesta sin OK. Tasas deben evitar subir oro neto en 13–15.

## D-233 · Agua suma a los recursos existentes
- **Fecha:** 2026-11-03 · **Decidió:** Lucas · **Estado:** dirección elegida; mapas y sinergia pendientes.
- **Qué y por qué:** clase `pozo` con producción constante y sinergia entre varios; no crea segunda moneda en V1. RF-747, T577. El agua como economía separada queda como semilla futura.
- **Alternativas:** segunda moneda ahora o dejar el agua solo como historia. No se dio OK a los valores ni al reemplazo de mina propuestos en el informe.

## D-234 · Estandarte: explicar, asegurar avance y diseñar apoyos
- **Fecha:** 2026-11-03 · **Decidió:** Lucas · **Estado:** base elegida; rediseño pendiente de compuerta.
- **Qué y por qué:** E1 nombre y explicación, E2 avance al ganar aun si escapa, E3 medición; desarrollar mejor el Estandarte y apoyos ahora mediante diseño T589, con B-66 y parte 2/3D. RF-749–750, T586–T589.
- **Alternativas:** solo explicar y postergar todo el desarrollo; implementar de inmediato un rediseño concreto, que Lucas todavía no eligió.

## D-235 · Alcance propuesto para el cierre de V1

- **Fecha** · 2026-11-17. **Estado** · dirección pedida por Lucas y propuesta de implementación por confirmar. RF-358–362, RF-418–420, RF-432 y RF-745–750 describen las reglas vigentes o ya especificadas hasta su enmienda explícita.
- **Estandarte en V1.** Ocultar el sistema de cinco avances y habilitar directamente su recompensa. La propuesta concreta es dejar disponible el Estandarte mecánico en los mapas que ya lo ofrecen (6–15 en campaña), sin exigir ni otorgar avances, con sus costos de construcción y su aura local actuales. «Sin pedir nada a cambio» se aplica al desbloqueo. Si Lucas también quiere sacar la torre del tablero y dar su efecto automáticamente, hay que definir a qué torres alcanza, su potencia y su reparación antes de programar. El efecto global o gratuito es otra variante de balance.
- **Futuro de los apoyos.** Conservar código, arte, datos y avances de guardados. M&C 2 y M&C 3D recuperan como material de diseño la colección, el aura de cadencia y reparación y T586–T589, junto con B-66 y B-68. En V1, el poste de conquista y los banderines cosméticos son elementos distintos del Estandarte mecánico. La colección de tres hallazgos de la Disruptora es independiente.
- **Economía de V1.** Reducir el exceso de oro en mapas altos donde las mediciones lo confirmen y usar los recursos existentes como segunda vía de compra. Propuesta mínima: oro solo o menos oro más recursos en torres seleccionadas, con el Francotirador como precedente. Los precios mixtos obligatorios existentes y la regla de ganar sin recursos (RF-432) orientan el piloto. La parte de D-232 sobre fuentes nuevas y canje, el pozo de D-233 y las lecciones extendidas de D-231 se proponen para una actualización posterior. Los recursos se explican al aparecer en los mapas afectados.
- **Implementación.** El [plan 08 §15](08-plan-cierre-v1.md#15-cierre-de-v1--alcance-propuesto-el-2026-11-17) ordena la medición, las decisiones de alcance y la entrega. Los cambios de juego empiezan con la enmienda de RF y las fichas correspondientes.

## D-236 · Ejecutar el cierre con más peso para los recursos

Lucas aprobó el plan y pidió subir el rendimiento de demolición, bajar el oro necesario en las compras mixtas y hacer explícita la elección de pago. Para V1 se toma el acceso directo a la torre del plan de D-235. El alcance, las condiciones del piloto económico y el candidato de prueba quedan en M91 (RF-751–755) y T592–T596. Se conserva la idea de publicar primero una V1 jugable y continuar el pulido de celular mediante actualizaciones. La publicación sigue a cargo de Lucas (T239).

## D-237 · Publicar en Android por Google Play

**Fecha:** 2026-11-24 · **Estado:** aceptada · **Decidió:** Lucas (canal e identificador); Claude propuso la forma técnica.

Lucas se dio de alta como desarrollador en Google Play y quiere subir el juego. Hasta ahora el plan de publicación (T239) pensaba en itch.io con una APK de depuración. Play exige un **Android App Bundle** (AAB) firmado con una clave propia, un identificador que no se puede cambiar nunca y una ficha con política de privacidad.

- **Canal:** Google Play para Android. itch.io (PC y APK) sigue siendo una opción de T239 y no se descarta.
- **Identificador:** `com.monsterscanonsv1.game`, elegido por Lucas. Reemplaza a `com.monsterscanons.v1` también en el preset de APK, para que haya un solo identificador. Consecuencia: una APK de prueba ya instalada con el paquete viejo queda como otra app y su progreso no pasa a la nueva (lo mismo que pasó con T237).
- **AAB con Gradle:** se agrega el preset «Android Play» y se conserva el de APK (más rápido, sin Gradle, sirve para probar a mano). La carpeta `android/` que instala Godot no se versiona: se instala con `--install-android-build-template` en cada máquina.
- **Firma:** *Play App Signing* (Google guarda la clave de la app) con una **clave de subida** que crea y guarda Lucas. Ningún agente crea ni escribe contraseñas de firma.
- **Primero pruebas, después producción:** la primera subida va a **prueba interna**. Las cuentas personales nuevas tienen que pasar una prueba cerrada (según las reglas vigentes de Google, 12 testers durante 14 días) antes de pedir producción; Lucas lo confirma en su consola.
- **Versión:** `version/code = 4` en los dos presets de Android; `version/name` queda vacío para que Android use `config/version` del proyecto (una sola fuente, como pide `test_game_version.gd`). Mientras T268/T375 no la pase a `1.0.0`, la versión que muestra Play es «beta», lo que alcanza para la prueba interna.

**Alternativas descartadas.** (1) Subir la APK: Play no acepta APK en apps nuevas. (2) Mantener `com.monsterscanons.v1`: Lucas prefirió otro nombre antes de que quede fijo. (3) Versionar `android/`: son cientos de archivos generados por Godot que se pueden reinstalar con un comando. (4) Automatizar la subida desde GitHub Actions ya: requiere una cuenta de servicio y la clave en los secretos; queda en Sugerencias de Claude (§13) hasta que Lucas lo pida.

### D-238 · Nueva historia de llegada y expedición científico-militar
- **Fecha:** 2026-11-24 · **Estado:** Aceptada · **Decidió:** Lucas
- **Decisión:** usar el texto acordado y las cinco imágenes elegidas; la expedición incluye científicos, personal técnico y soldados. La Compañía llega para quedarse a un planeta habitado.
- **Presentación:** el último texto se reparte en dos láminas con la misma imagen, para conservarlo y respetar los límites y tiempos de lectura existentes. Esta decisión actualiza el contenido anterior de D-096.

### D-239 · Renovar el ícono del juego
- **Fecha:** 2026-11-24 · **Estado:** Aceptada · **Decidió:** Lucas
- **Decisión:** usar la ilustración aprobada para Google Play también en Android, Windows y Linux.
- **Implementación:** conservar el PNG compartido y la copia para la ficha de Play. El generador histórico escribe fuera de los recursos del juego (RF-159, T600).

### D-240 · Publicar la 1.0.0 en itch.io (web y descargable)
- **Fecha:** 2026-12-10 · **Estado:** Aceptada · **Decidió:** Lucas (plataformas y cierre de versión); Claude propuso la forma técnica.
- **Contexto:** Lucas se registró en itch.io (Q-05 ya lo elegía como canal gratuito) y quiere la versión web y la descargable. El juego seguía en «beta» y con las Novedades 1.0 en borrador.
- **Decisión:** en itch se suben **Web, Windows y Linux**; Android sigue por Google Play (D-237) y no se sube APK a itch. Se cierra la **1.0.0** (`config/version` y Novedades aprobadas). La web se exporta **sin hilos**.
- **Por qué sin hilos:** con hilos el navegador exige *cross-origin isolation* (SharedArrayBuffer). itch.io lo ofrece como opción experimental y rompe otras cosas (por ejemplo, ventanas emergentes y algunos navegadores de celular). El juego no usa hilos propios, y Godot 4.7 trae audio para la variante sin hilos.
- **Alternativas descartadas:** (1) web con hilos: más requisitos y menos navegadores. (2) Subir también la APK a itch: Lucas eligió dejar Android en Play. (3) Seguir en beta: Lucas pidió cerrar la versión.
- **Límite conocido:** en un navegador de celular el juego arranca con la interfaz de PC (`OS.has_feature("mobile")` es falso en la web); se puede elegir «Interfaz: Celular» en Opciones. No se cambia la detección automática sin consultarlo (va a sugerencias, §13).
