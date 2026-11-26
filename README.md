# Proyecto Toby

Toby es un lenguaje de JetBrains MPS 2026.2 para diseñar y comprobar rutinas de cuidado de una mascota virtual. El usuario edita el estado inicial, las acciones con sus requisitos y efectos, la rutina y su objetivo. El modelo es la entrada de un simulador que explica el primer bloqueo o la meta incumplida. Si la rutina falla, la búsqueda en anchura devuelve una alternativa mínima o informa que la meta es inalcanzable.

## Abrir y probar

1. Abre JetBrains MPS y elige **Open**. Selecciona la carpeta que contiene este README y la carpeta oculta `.mps`.
2. En el panel **Project**, haz clic derecho sobre **co.compiladores.toby** y reconstruye el lenguaje con **Rebuild Language**. Espera a que termine.
3. Expande **co.compiladores.toby.sandbox → casos** y abre **Valido_02_AlternativaMinima**. Prueba cambiar el nombre de `Jugar` en la lista de acciones. Los pasos y la meta comparten esa referencia.
4. Guarda con **Ctrl+S**. Genera el modelo **casos** desde su menú contextual. TextGen escribe un `.txt` por modelo de mascota bajo `solutions/sandbox/source_gen`. Si prefieres producir y comprobar los tres reportes fuera de la interfaz, ejecuta `.\Verificar-Toby.ps1` desde PowerShell con el lenguaje ya reconstruido. Los resultados aparecen en `reportes`.

Controles del editor: **Ctrl+Espacio** abre el selector de conceptos y referencias. La lista de acciones, la rutina y las metas compuestas son listas de nodos editables. En una referencia de tipo acción, el selector muestra las acciones de la misma mascota. Las propiedades enumeradas ofrecen atributos y comparadores mediante autocompletado.

## Casos incluidos

| Modelo | Resultado esperado |
|---|---|
| `Valido_01_RutinaCumple` | La rutina cumple todos los conteos y condiciones finales. |
| `Valido_02_AlternativaMinima` | El segundo `Jugar` se bloquea en el paso 5. Se encuentra una alternativa de seis pasos. |
| `Valido_03_MetaImposible` | La rutina termina con Pancita llena en 50. La meta pide al menos 60 y es inalcanzable. |
| `Invalido_01_ReferenciaAjena` | Un paso apunta a `Jugar` de otro modelo y está fuera del alcance. |
| `Invalido_02_CantidadNegativa` | Una meta exige una cantidad de acciones negativa. |
| `Invalido_03_EnergiaFueraDeRango` | El estado inicial tiene energía 150, fuera del intervalo de 0 a 100. |

Abre el modelo **invalidos** para mostrar el análisis estático. Los diagnósticos del razonador se demuestran con **casos**, que contiene los tres modelos bien formados.

## Dónde está cada componente

- `languages/toby/languageModels` contiene Structure, Editor, Behavior, Constraints, Typesystem y TextGen.
- `solutions/sandbox/models` contiene los casos editables.
- `runtime/src/toby/runtime/Razonador.java` implementa la simulación, las metas, la búsqueda en anchura y el reporte. El módulo `runtime` incluye el jar para que MPS pueda llamar a esa clase.
- `solutions/pruebas` contiene pruebas de nodos del razonador en `jetbrains.mps.lang.test`.
- `tools/VerificarToby.java` abre el proyecto con MPS, genera reportes con TextGen y comprueba los alcances y diagnósticos de tipos contra los ejemplos.

## Sustentación en equipo

- **00:00 a 03:00.** La primera persona presenta el problema, la pregunta de investigación, el árbol de sintaxis y la idea de las acciones como transiciones.
- **03:00 a 07:00.** La segunda persona recorre Structure, el editor, el alcance y el sistema de tipos. Puede abrir los tres casos inválidos.
- **07:00 a 12:00.** La tercera persona demuestra el bloqueo en el paso 5, genera el reporte y explica la alternativa mínima. Una persona del equipo cambia un requisito en MPS y vuelve a generar para mostrar que la salida depende del modelo.
- **12:00 a 15:00.** El equipo comenta por qué BFS encuentra una secuencia mínima, por qué termina y cómo crece el espacio de búsqueda al agregar indicadores y conteos.
