# MANAVEIL — Documento de diseño del juego

> Estado: **borrador completo para aprobar**. Todo lo que no se marca como "decisión de la dueña" es una propuesta mía que se puede cambiar.
> Plataforma: **Roblox** (Roblox Studio + scripts en Luau). Idioma del juego: inglés y español.

Arte de referencia aprobado (carpeta `manaveil/art/`):
`logo.webp`, `academia.webp`, `personaje-humano.webp`, `personaje-lunar.webp`, `personaje-ember.webp`, `personaje-fae.webp`, `personaje-umbra.webp`.

---

## 1. En una frase

Manaveil es un juego de aventura y magia en equipo, con personajes de bloques, donde los jugadores estudian en una academia flotante y recorren cinco zonas peligrosas para reparar el **Corazón de Maná**, el cristal que protege su mundo.

## 2. Intención: para qué existe este juego

**Decisiones de la dueña**
- Un juego **público en Roblox**: cualquiera lo juega con su cuenta de Roblox.
- Estilo de **muñequitos de bloques** (como Roblox), con **magia y monstruos**.
- Mundo y criaturas **100% originales**. Nada de Harry Potter ni de otros juegos. El nombre es **Manaveil**.
- Personajes a elegir: **humano e híbridos** (5 especies).
- Debe tener **misiones, niveles, continuidad**, y una forma de **ganar dinero** (accesorios, pociones, magia extra, herramientas).
- Ella no programa: el trabajo técnico lo hace Claude y ella lo prueba en Roblox Studio (Windows).

**Mis suposiciones (corregibles)**
- Público principal: de **9 a 16 años**. Por eso: sin violencia explícita, sin sangre, sin PvP, y monstruos de aspecto simpático-extraño, no aterrador.
- Meta del proyecto: que **se publique pronto**, que la gente **vuelva a jugar** y que **venda cosas de forma justa**.

**Metas**
1. Una primera versión jugable y publicable pronto, con la Academia y la primera zona.
2. Historia con sentido y continuidad: cada zona abre la siguiente.
3. Dinero por **estilo y comodidad**, no por ganar ventaja injusta.
4. Fácil de ampliar: una zona nueva cada actualización.

**No-metas (por ahora)**
- Sin PvP (jugador contra jugador).
- Sin servidores propios ni página web propia: Roblox pone los servidores.
- Sin modelos 3D hechos a mano al principio: el mundo se construye con bloques por código.
- Sin voces grabadas.

**Anti-metas** (cosas que harían fracasar el juego aunque "funcione")
- Que se sienta como una copia de Harry Potter u otro juego.
- Que el que no paga no pueda terminar el juego.
- Que el que paga gane casi todos los combates ("pagar para ganar").
- Que sea confuso: un jugador nuevo debe saber qué hacer en 30 segundos.

---

## 3. La historia

### El mundo
Hace mil años, la magia del mundo se concentró en un cristal gigante, el **Corazón de Maná**, y de él nació el **Velo**: una barrera de luz que protege las islas flotantes de **Manaveil**. Sobre la isla central se levantó la **Academia Manaveil**, donde los aprendices estudian magia bajo la torre del Corazón.

### El problema
El Corazón de Maná **se está rompiendo**. Una grieta recorre el cristal y el Velo se debilita. Por las grietas entran las **Sombras del Vacío**, que despiertan y vuelven agresivas a las criaturas de cinco regiones.

Cada región guarda una **Esquirla del Corazón**, un fragmento que salió despedido al agrietarse el cristal. Si los aprendices las recuperan y las vuelven a unir, el Velo se repara.

### El villano
**Vaelor, el Rey Hueco**, fue el mejor alumno de la Academia. Años atrás intentó beberse la magia del Corazón para no morir jamás y fracasó: quedó "hueco", un ser hecho de vacío que **solo se llena con maná robado**. Fue él quien agrietó el cristal. Cada zona tiene un guardián que Vaelor corrompió. Al final, el jugador lo enfrenta en lo alto de la torre.

### Personajes importantes (todos originales)
| Nombre | Papel |
|---|---|
| **Directora Elowen Vael** | Arquimaga y directora de la Academia. Da la misión principal. |
| **Maestra Brisa** | Alquimista del Invernadero. Vende pociones y enseña a preparar elixires. |
| **Maestro Ónix** | Fabricante de varitas y báculos. Vende armas mágicas. |
| **Ábaco** | Búho que cuida la Biblioteca. Vende Grimorios (hechizos nuevos). |
| **Cassio Lumen** | Astrónomo del Observatorio. Guarda el bestiario y anuncia los eventos. |
| **Vaelor, el Rey Hueco** | Villano final. |

### Cómo termina
El jugador reúne las 5 Esquirlas, repara el Corazón y derrota a Vaelor. Esto cierra la historia principal. Después se abre el contenido de fin de juego (sección 10).

---

## 4. Qué se hace en el juego (el ciclo principal)

1. **Academia:** el jugador recibe misiones, compra equipo y se junta con otros jugadores.
2. **Portal:** entra a una zona con un grupo de hasta 4 jugadores.
3. **Combate:** lanza hechizos, esquiva y derrota monstruos. Recoge **Monedas de Maná** y objetos.
4. **Jefe:** al final de cada zona hay un jefe. Al vencerlo se consigue una **Esquirla** y se abre el siguiente portal.
5. **Regreso:** vuelve a la Academia, gasta sus monedas, sube de nivel y se prepara para la siguiente zona.

**Primeros cinco minutos del jugador nuevo** (propuesta):
1. Llega a la plaza al atardecer. Una escena corta muestra que el cristal de la torre se agrieta y se apaga una luz.
2. Elige su especie entre las 5 (humano, Lunar, Ember, Fae, Umbra).
3. La Directora Elowen le explica el problema. **Solo el portal verde está abierto**; los otros 4 están apagados y con cadenas.
4. Practica con muñecos de entrenamiento: moverse y lanzar el primer hechizo.
5. Cruza el portal verde y entra al Bosque Sombrío.

---

## 5. Las 5 especies (personajes a elegir)

Visual: ver `art/personaje-*.webp`. Todos usan la **túnica índigo con la estrella dorada** de la Academia. En Roblox las especies se implementan como **accesorios** (orejas, cola, alas, cuernos) sobre el avatar del jugador.

Cada especie tiene una **pasiva pequeña** y **una habilidad activa** (enfriamiento de 20 segundos). Están equilibradas: ninguna es mejor que otra.

| Especie | Pasiva | Habilidad activa |
|---|---|---|
| **Humano** | -10% de espera entre hechizos | **Sobrecarga Arcana:** +30% de daño durante 8 s |
| **Lunar** (mitad lobo) | +8% de velocidad al caminar | **Aullido Lunar:** +25% de velocidad y +15% de daño al grupo durante 8 s |
| **Ember** (mitad dragón) | 20% de resistencia al fuego | **Aliento de Dragón:** cono de fuego frente al jugador |
| **Fae** (hada) | Puede planear al caer (salto largo) | **Polvo Curativo:** cura un poco al grupo cercano |
| **Umbra** (mitad zorro de sombra) | Los monstruos lo pierden de vista a más distancia | **Paso de Sombra:** salto rápido en línea recta, sin recibir daño por 0,4 s |

Cambiar de especie cuesta Monedas de Maná en el **Espejo de Especies** (Academia). También se puede pagar con Robux para cambiar al instante.

---

## 6. La magia (hechizos)

Se equipan **4 hechizos + 1 definitivo**. En computadora se usan las teclas 1-4 y la Q para la definitiva, el clic para el ataque básico. En celular hay botones en pantalla.

| Hechizo | Elemento | Qué hace | Nivel |
|---|---|---|---|
| **Chispa Arcana** | Arcano | Ataque básico, gratis, sin espera | 1 |
| **Llama** | Fuego | Bola de fuego con daño en área pequeña | 3 |
| **Escarcha** | Hielo | Daño bajo y **ralentiza** al enemigo | 6 |
| **Rayo** | Rayo | Salta entre **3 enemigos** | 10 |
| **Raíz** | Naturaleza | **Inmoviliza** a un enemigo por 3 s | 14 |
| **Escudo Arcano** | Arcano | Reduce el daño recibido durante 5 s | 18 |
| **Luz Sanadora** | Luz | Cura al grupo cercano | 22 |
| **Tormenta de Meteoros** (definitiva) | Fuego | Lluvia de meteoros en un área grande | 30 |

**Magia extra:** los **Grimorios** son libros que enseñan hechizos adicionales o variantes (ver sección 9).

Cada hechizo tiene 5 niveles de mejora que se pagan con Monedas de Maná.

---

## 7. El mundo

### 7.1 La Academia (el centro del juego)
Referencia: `art/academia.webp`. Es un lugar **sin peligro**, siempre con otros jugadores.

| Lugar | Para qué sirve |
|---|---|
| **Plaza de los Portales** | 5 arcos de colores que llevan a las zonas. Brújula dorada en el suelo. |
| **Torre del Corazón** | Se ve el cristal. La Directora Elowen está dentro. Aquí se entrega la misión principal. |
| **Invernadero** | Maestra Brisa: tienda de pociones. |
| **Taller de Varitas** | Maestro Ónix: varitas, báculos, amuletos. |
| **Biblioteca** | Ábaco: Grimorios y hechizos. |
| **Observatorio** | Cassio Lumen: bestiario, eventos y recompensa diaria. |
| **Boutique de Manaveil** | Cosméticos y familiares (se pagan con Robux). |
| **Espejo de Especies** | Cambiar de especie. |
| **Muñecos de entrenamiento** | Práctica sin riesgo. |

### 7.2 Las cinco zonas

| # | Zona (portal) | Nivel | Ambiente | Jefe | Esquirla |
|---|---|---|---|---|---|
| 1 | **Bosque Sombrío** (verde) | 1-8 | Árboles gigantes, hongos que brillan, luciérnagas | **Madre Raíz** | Esquirla Verde |
| 2 | **Cavernas de Cristal** (azul) | 8-16 | Cuevas con cristales de colores y ríos de luz | **Prisma, el Gólem Facetado** | Esquirla Azul |
| 3 | **Pantano de Brumas** (morado) | 16-24 | Niebla, charcas, fuegos fatuos | **Reina Croa** | Esquirla Morada |
| 4 | **Ruinas del Cielo** (blanco) | 24-32 | Templos sobre las nubes, viento, relámpagos | **Centinela del Viento** | Esquirla Blanca |
| 5 | **Volcán Eterno** (rojo) | 32-40 | Lava, ceniza, puentes de roca | **Ignarax, Dragón de Magma** | Esquirla Roja |
| Final | **Cima de la Torre** | 40+ | El cristal roto | **Vaelor, el Rey Hueco** | Corazón reparado |

Cada zona tiene: 1 misión principal, 3 misiones secundarias, 1 mini-jefe y 1 jefe, y 4 tipos de monstruo.

---

## 8. Los enemigos (todos originales)

Los monstruos son **extraños pero simpáticos**, hechos de bloques. Los efectos son de luz y humo, sin sangre.

### Zona 1: Bosque Sombrío
| Enemigo | Comportamiento |
|---|---|
| **Esporín** | Hongo pequeño que corre hacia ti y **explota** en esporas si llega. |
| **Polilla Espectral** | Vuela y ataca en grupos de 3. Poca vida. |
| **Zarzagato** | Gato de espinas, rápido, salta sobre ti. |
| **Raicilla** | Raíz fija en el suelo: ataca solo si te acercas. |
| **Mini-jefe: Hongo Rey** | Invoca Esporines. |
| **JEFE: Madre Raíz** | Árbol anciano. Fase 1: invoca Raicillas. Fase 2 (al 60%): lluvia de esporas. Fase 3 (al 30%): se enfurece y ataca más rápido. |

### Zona 2: Cavernas de Cristal
| Enemigo | Comportamiento |
|---|---|
| **Cristalín** | Cristal pequeño que rueda y choca contra ti. |
| **Murciélago de Eco** | Su chillido te **aturde** un instante. |
| **Escarabajo de Cuarzo** | Armadura dura; hay que golpearlo por la espalda. |
| **Gólemcito** | Lento, daño fuerte, resiste mucho. |
| **JEFE: Prisma** | Gólem que refleja un color de hechizo a la vez. Hay que cambiar de elemento para dañarlo. |

### Zona 3: Pantano de Brumas
| Enemigo | Comportamiento |
|---|---|
| **Fuego Fatuo** | Orbe que te persigue y explota. |
| **Sapo Burbuja** | Escupe burbujas de **veneno** (daño con el tiempo). |
| **Sanguijuela Gigante** | Te **frena** al tocarte. |
| **Espectro del Pantano** | Atraviesa obstáculos; solo le hace daño la magia de Luz o Fuego. |
| **JEFE: Reina Croa** | Rana gigante. Salta con onda de choque, invoca ranas y llena la zona de niebla. |

### Zona 4: Ruinas del Cielo
| Enemigo | Comportamiento |
|---|---|
| **Arpía de Nube** | Vuela y se lanza en picada. |
| **Armadura Viva** | Tanque lento con mucha vida. |
| **Pájaro Trueno** | Lanza rayos desde lejos. |
| **Serafín Roto** | **Cura a otros monstruos**; hay que eliminarlo primero. |
| **JEFE: Centinela del Viento** | Pelea en plataformas que caen. Ráfagas que empujan. |

### Zona 5: Volcán Eterno
| Enemigo | Comportamiento |
|---|---|
| **Lagarto de Lava** | Escupe bolas de fuego. |
| **Diablillo de Ceniza** | Se teletransporta y ataca por detrás. |
| **Gólem de Magma** | Muy resistente; deja charcos de lava. |
| **Salamandra de Brasas** | Rápida, ataque en línea. |
| **JEFE: Ignarax** | Dragón de magma. Vuela, lanza fuego en abanico y hace temblar el suelo. |

### Jefe final: Vaelor, el Rey Hueco
Pelea de 3 fases que usa los poderes de las 5 zonas (raíces, cristal, veneno, viento y lava). En la última fase el jugador debe unir las 5 Esquirlas para reparar el Corazón.

---

## 9. Dificultad y niveles

### Niveles del jugador
- Nivel máximo: **50**. El jugador sube con **experiencia (XP)** que da cada monstruo, misión y jefe.
- Cada zona tiene un nivel recomendado (tabla de la sección 7.2). Si vas con un nivel mucho menor, la zona se siente difícil; con uno mayor, fácil.

### Modos de dificultad
| Modo | Cuándo se abre | Cambios |
|---|---|---|
| **Normal** | Desde el inicio | Base del juego. |
| **Difícil** | Al derrotar al jefe de la zona | +60% de vida y +40% de daño a los enemigos, +50% de recompensas. Da cosméticos exclusivos. |
| **Eclipse** | Al terminar la historia | +150% de vida, +80% de daño y modificadores aleatorios (niebla, enemigos más rápidos, etc.). Recomendado en grupo. |

### Juego en equipo
- Grupos de **1 a 4** jugadores.
- Por cada jugador extra, los enemigos tienen **+40% de vida**.
- Si un jugador cae, un compañero puede **levantarlo** en 5 segundos. Si todo el grupo cae, el grupo reaparece a la entrada de la zona.
- Al caer **no se pierde nada** (solo tiempo). Es un juego para público joven.

---

## 10. Misiones y fin de juego

- **Misión principal:** una por zona (conseguir la Esquirla).
- **Misiones secundarias:** 3 por zona (por ejemplo: "derrota 10 Esporines", "recoge 5 luciérnagas", "salva al aprendiz perdido").
- **Misiones diarias:** 3 por día, desde el Observatorio.
- **Bestiario:** completar la lista de monstruos da recompensas.

**Fin de juego (después de la historia):**
- Modo **Eclipse** en las 5 zonas.
- **La Torre del Vacío:** pisos infinitos de combate con enemigos mezclados y un ranking semanal.
- **Eventos temporales** (ejemplo: el Festival de los Faroles, con monstruos y recompensas especiales).

---

## 11. Tienda y economía (cómo se gana dinero)

### Principio de diseño
> **Gratis:** se puede terminar todo el juego sin pagar.
> **Pagado:** estilo, comodidad y ahorrar tiempo. Nada que haga ganar solo.

### Monedas
- **Monedas de Maná:** se ganan jugando. Se gastan en pociones, varitas, mejoras y cambio de especie.
- **Esquirlas del Corazón:** objetos de historia (solo 5, no se compran).
- **Robux:** se pagan directamente por pases y objetos. **No habrá una segunda moneda premium** en la primera versión.

### Lo que se compra con **Monedas de Maná** (se gana jugando)
| Categoría | Objetos |
|---|---|
| **Pociones** (Maestra Brisa) | Poción de Vida (pequeña, mediana y grande), Poción de Maná, Elixir de Velocidad, Elixir de Fuerza (+20% de daño por 60 s), Antídoto (contra veneno), Poción de Suerte (+ botín) |
| **Varitas y báculos** (Maestro Ónix) | Aprendiz (gratis), Adepto, Maestro. Las varitas son rápidas; los báculos, lentos pero con daño en área |
| **Amuletos y capas** | Dan bonos pequeños: +vida, +maná, +velocidad |
| **Grimorios** (Ábaco) | Enseñan hechizos extra: Tormenta, Luz, Escudo, etc. |
| **Mejoras de hechizos** | Subir cada hechizo hasta el nivel 5 |

Los **objetos legendarios** (rango Arcano) solo se consiguen como premio de jefes y modos difíciles. **No se venden.**

### Lo que se compra con **Robux**
**Pases (compra única):**
| Pase | Qué da |
|---|---|
| **Pase VIP** | Nombre dorado, +25% de Monedas de Maná, salón VIP con decoración y un familiar exclusivo |
| **Pase de Doble XP** | +100% de experiencia permanente |
| **Mochila Grande** | Más espacio de inventario |
| **Pase del Alquimista** | Una Poción de Vida gratis cada 10 minutos |

**Cosméticos (compra única, solo cambian el aspecto):**
- Sombreros y túnicas con otros colores y diseños.
- Alas, colas y cuernos alternativos (Alas de Cristal, Cola de Fuego, etc.).
- **Auras y estelas** de hechizo en otros colores.
- **Familiares** (mascotas que te siguen): Luciérnaga, Mini-gólem, Búho de Cristal, Zorrito de Humo.
- Gestos (bailes y saludos).
- Decoración para la sala personal del jugador.

**Productos repetibles:**
- Paquetes de pociones.
- **Poción de Resurrección** (revives al instante).
- Aumento de XP por 30 minutos.
- Paquetes de Monedas de Maná.
- Cambio de especie instantáneo.

**Pase de Temporada** (más adelante): recompensas gratis y premium por completar retos durante 8 semanas.

### Precios
Los precios en Robux los fijamos al montar la tienda. Rango orientativo: objetos pequeños 25-99, medianos 149-499, grandes 799-1.999.

### Cosas que evitamos
- **Cofres de pago con premio aleatorio** al inicio. Roblox pide revelar las probabilidades y tiene reglas por país. Si algún día los queremos, se revisa la política vigente.
- Vender objetos que hagan mucho más daño que los que se ganan jugando.
- Presionar a los niños a comprar.

---

## 12. Eventos y por qué volver

- **Recompensa diaria** en el Observatorio.
- **Misiones diarias.**
- **Eventos de temporada** (una vez cada 1-2 meses).
- **Ranking** de la Torre del Vacío.
- **Una zona nueva** de contenido en cada gran actualización (después de la zona 1).
- **Clanes de aprendices** (más adelante).

---

## 13. Seguridad y reglas de Roblox

- Chat y nombres: **los filtra Roblox**; no hay que hacer nada especial.
- Sin PvP, sin sangre, sin temas de miedo extremo.
- Roblox pide completar un **cuestionario de clasificación por edad** al publicar. Hay que responderlo con sinceridad.
- Para cobrar el dinero de Robux hay **requisitos de edad, verificación y un mínimo de Robux** (programa DevEx). La dueña debe revisar los requisitos vigentes antes de contar con ese ingreso.
- Todo debe ser **original**: ni nombres, ni personajes, ni objetos de otros juegos o libros.
- Marca: se recomienda buscar "Manaveil" en Roblox y en la base de marcas de su país antes de invertir mucho en promoción.

---

## 14. Cómo se construye

### Enfoque elegido: construir el mundo por código
Claude escribe scripts en **Luau** que al darle Play levantan la Academia y las zonas con bloques, colocan los NPC y activan el combate. La dueña los pega en Roblox Studio y prueba.
Más adelante se puede pasar a una conexión automática con **Rojo** para no tener que copiar y pegar.

### Estructura de carpetas (en el repositorio)
```
manaveil/
  docs/GAME_DESIGN.md     (este documento)
  art/                    (logo, Academia, personajes)
  src/
    ServerScriptService/  (mundo, combate, enemigos, misiones, tienda, guardado)
    ReplicatedStorage/    (datos: hechizos, enemigos, objetos, misiones)
    StarterPlayerScripts/ (controles, cámara)
    StarterGui/           (barras de vida y maná, tienda, selección de especie)
```

### Cómo se guarda el progreso
Con los **DataStores** de Roblox: nivel, monedas, especie, hechizos, objetos y misiones. Se guarda al salir y cada 2 minutos.

### Fases del trabajo
| Fase | Qué se entrega | Se puede publicar |
|---|---|---|
| **0** | Diseño y arte (este documento) | No |
| **1** | La Academia construida por código, selección de especie y NPC que hablan | Prueba privada |
| **2** | Combate básico (Chispa, Llama, Escarcha), Zona 1 completa con 4 enemigos, mini-jefe, Madre Raíz, misiones y guardado | **Sí, primera versión** |
| **3** | Monedas, tienda, inventario, pociones, varitas, pases y cosméticos de Robux | Sí |
| **4** | Zonas 2 a 5, una por actualización | Sí |
| **5** | Jefe final, modo Eclipse, Torre del Vacío y eventos | Sí |

### Primera versión publicable = Fases 1 + 2
Academia + elegir especie + 3 hechizos + Bosque Sombrío completo + Madre Raíz + guardado.

---

## 15. Qué decidió la dueña y qué decidí yo

**Decisiones de la dueña:** juego en Roblox, abierto al público; estilo de bloques; mundo mágico original; nombre Manaveil; 5 especies (humano, lobo, dragón, hada, zorro de sombra); Academia como centro y 5 zonas; misiones y niveles; monetización con accesorios, pociones, magia extra y herramientas; arte aprobado.

**Mis decisiones (propuestas):** toda la historia y los nombres de personajes y monstruos; habilidades de cada especie; lista de hechizos; niveles y rangos de cada zona; modos de dificultad; lista de objetos y pases; el principio de "gratis para jugar, pago por estilo"; fases de desarrollo; estructura técnica.

---

## 16. Riesgos y pendientes

1. **Verificar el nombre:** buscar "Manaveil" en Roblox y en la base de marcas antes de promocionar.
2. **El arte se verá más simple en Roblox** que en las ilustraciones: se mantiene la forma, los colores y el ambiente, pero no la iluminación exacta.
3. **No he probado el juego en Roblox desde aquí:** cada entrega la prueba la dueña en Studio y me avisa qué falla.
4. **Reglas y pagos de Roblox:** revisar requisitos de edad, DevEx y políticas de compras dentro del juego antes de abrir la tienda.
5. **Alcance:** es un juego grande. Por eso se entrega por fases y se publica desde la Fase 2.
6. **Balance:** los números de daño, vida y precios son una primera propuesta; se ajustan jugando.
