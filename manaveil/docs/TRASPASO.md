# Manaveil: traspaso para continuar en Claude Code (PC con Windows + Roblox Studio MCP)

Pega este documento como primer mensaje en Claude Code. Está escrito para Claude.

---

## Quién soy y cómo trabajar conmigo
- Soy la dueña o el dueño del proyecto. **No sé programar**. Háblame en **español**, con pasos simples, y explícame qué vas a cambiar antes de hacerlo.
- Estamos creando **Manaveil**, un juego de magia para **Roblox**. Tienes Roblox Studio conectado por **MCP** (servidor `Roblox_Studio`): puedes ver el juego, construir, escribir scripts y probar directamente.
- Todo debe ser **original**: nada de Harry Potter ni de otros juegos o marcas.

## El juego (resumen)
- Academia de magia flotante sobre las nubes. El **Corazón de Maná** (cristal cian en la torre) se está rompiendo. El jugador recorre 5 zonas por 5 portales, vence a un jefe en cada una y recupera 5 Esquirlas. Villano final: **Vaelor, el Rey Hueco**.
- 5 especies jugables: **Humano, Lunar** (mitad lobo), **Ember** (mitad dragón), **Fae** (hada), **Umbra** (mitad zorro de sombra).
- Paleta: azul medianoche y morado, piedra lila, techos índigo, dorado, cian para la magia, ventanas amarillas.
- Diseño completo: `manaveil/docs/GAME_DESIGN.md` en el repositorio de GitHub `CLASIFICADOSSUBASTA/General`, rama `claude/kind-galileo-6eagxu` (también te lo puedo pegar).
- Arte de referencia aprobado (estilo **juguete tipo LEGO**, con tachuelas en los bloques): `manaveil/art/` en el mismo repositorio.

## Lo que ya existe en mi Studio (lugar "Place1")
- `Workspace.Academia`: la Academia construida por código (plaza flotante 200x180 con la parte de arriba en y=0, Torre del Corazón al fondo en z negativo, 5 portales en fila en z=22 con x=-60/-30/0/30/60, Taller de Varitas, Biblioteca, Boutique, Espejo de Especies, islas del Observatorio y del Invernadero con puentes, faroles, árboles, nubes). Solo el portal verde (Bosque) está "abierto"; los portales tienen los atributos `Zona` y `Bloqueado` en su parte `Superficie`.
- `Workspace.SpawnPlaza`: punto de aparición. Ya se borraron el Baseplate y el terreno de la plantilla.
- Iluminación: atardecer (ClockTime 18, Future, Atmosphere, Bloom y ColorCorrection "ManaveilBloom"/"ManaveilColor").
- `ServerScriptService.Especies` + `StarterPlayerScripts.SeleccionEspecie` + RemoteEvents `ElegirEspecie` y `MostrarSeleccion` en ReplicatedStorage: pantalla "Elige tu especie" al entrar, accesorios de bloques por especie y un ProximityPrompt en el Espejo para cambiar de especie. **Funciona** (probado).
- Quizá ejecuté también `03_DetallesAcademia` (materiales con textura, baldosas, runas delante de los portales, banderas, bancas, pinos, luciérnagas, faroles flotantes). Revisa si existe `Workspace.Academia.Detalles`.

Los scripts fuente están en `manaveil/src/` del repositorio (01_ConstruirAcademia, 02_InstalarEspecies, 03_DetallesAcademia, Especies.server, SeleccionEspecie.client).

## Lo que quiero ahora (en este orden)
1. **Que el mundo se parezca al arte: estilo LEGO con mucho detalle.** Hoy se ve demasiado simple y plano. Prueba primero si Roblox muestra las tachuelas (`TopSurface = Studs` con material `Plastic`); si no, busca otra forma. Luego sube el detalle edificio por edificio, empezando por la Torre del Corazón y los portales: ventanas con marcos, bordes dorados, tejas, ladrillos de dos tonos, barandas, plantas. Los materiales con textura (ladrillo/pizarra) del paso 03 probablemente no van con el estilo LEGO: cámbialos a plástico.
2. **Personajes fijos por especie** (decidido: opción B). Al elegir especie, el jugador recibe un personaje completo como en el arte: túnica índigo con borde dorado y estrella, botas, peinado y los rasgos de la especie. Correcciones pendientes de la versión actual: las alas de Fae salen casi blancas (deberían ser rosa arriba y turquesa abajo); las alas de Ember parecen un bloque (abrirlas como de murciélago); la cola de Ember debe curvarse hacia abajo. El fondo de la pantalla de elección debe ser más opaco.
3. Después: **Fase 2** del diseño (combate con hechizos, Zona 1 Bosque Sombrío, enemigos, jefe Madre Raíz, misiones y guardado).

## Reglas de trabajo
- Antes de borrar o reconstruir algo grande, dime qué se va a perder.
- Prueba en Studio (playtest) y dime qué viste; muéstrame capturas o descríbemelo.
- Recuérdame guardar con **Ctrl + S**.
