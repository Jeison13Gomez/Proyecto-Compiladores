# Proyecto Toby

Toby es un lenguaje de JetBrains MPS 2026.2 para encontrar y comprobar rutinas de cuidado de una mascota virtual. En un **Plan de cuidado**, el usuario escribe la meta y Toby busca la secuencia mínima con el estado inicial y las acciones del catálogo. Un **ModeloMascota** permite configurar estos datos y, si se quiere, proponer una rutina para evaluarla. Si la rutina falla, la búsqueda en anchura devuelve una alternativa mínima o informa que la meta es inalcanzable.

## Abrir y probar

1. Abre JetBrains MPS y elige **Open**. Selecciona la carpeta que contiene este README y la carpeta oculta `.mps`.
2. Si MPS tiene abierta una versión anterior del proyecto, vuelve a abrirlo. Si necesitas regenerar el lenguaje, haz clic derecho sobre **co.compiladores.toby** y selecciona **Rebuild Language**.
3. Expande **co.compiladores.toby.sandbox → casos**. Abre **Valido_00_PlanDesdeMeta** para la primera demostración y **Valido_02_AlternativaMinima** para la segunda.
4. En cada caso, selecciona **Preview Generated Text** con clic derecho sobre su nombre. Para guardar reportes en disco, genera el modelo **casos** desde su menú contextual. También puedes reproducir las comprobaciones con `.\Verificar-Toby.ps1`. El script guarda los textos en `reportes`.

Para probar otra meta, cambia los umbrales en **Valido_00_PlanDesdeMeta** o crea un **Plan de cuidado** desde el menú **New** del modelo **casos**. El modelo **catalogo** contiene la configuración compartida de la que parte un plan.

En **practica → Practica_02_Energia60** se conserva la variante con energía inicial 60, en la que la rutina propuesta sí alcanza la meta. El caso del taller parte de 50 para que se vea el bloqueo.

Controles del editor: **Ctrl+Espacio** abre el selector de conceptos y referencias. La lista de acciones, la rutina y las metas compuestas son listas de nodos editables. En una referencia de tipo acción, el selector muestra las acciones de la misma mascota. Las propiedades enumeradas ofrecen atributos y comparadores mediante autocompletado.

## Casos incluidos

| Modelo | Resultado esperado |
|---|---|
| `Valido_00_PlanDesdeMeta` | Con energía ≥ 80 y felicidad ≥ 80, Toby arma el plan mínimo `Dormir → Consentir → Consentir`. |
| `Valido_01_RutinaCumple` | La rutina cumple todos los conteos y condiciones finales. |
| `Valido_02_AlternativaMinima` | El segundo `Jugar` se bloquea en el paso 5. Se encuentra una alternativa de seis pasos. |
| `Valido_03_MetaImposible` | La rutina termina con Pancita llena en 50. La meta pide al menos 60 y es inalcanzable. |
| `Invalido_01_ReferenciaAjena` | Un paso apunta a `Jugar` de otro modelo y está fuera del alcance. |
| `Invalido_02_CantidadNegativa` | Una meta exige una cantidad de acciones negativa. |
| `Invalido_03_EnergiaFueraDeRango` | El estado inicial tiene energía 150, fuera del intervalo de 0 a 100. |

Abre el modelo **invalidos** para mostrar el análisis estático. Los diagnósticos del razonador se demuestran con **casos**, que contiene los cuatro casos bien formados.

## Dónde está cada componente

- `languages/toby/languageModels` contiene Structure, Editor, Behavior, Constraints, Typesystem y TextGen.
- `solutions/sandbox/models` contiene los casos editables.
- `runtime/src/toby/runtime/Razonador.java` implementa la simulación, las metas, la búsqueda en anchura y el reporte. El módulo `runtime` incluye el jar para que MPS pueda llamar a esa clase.
- `solutions/pruebas` contiene pruebas de nodos del razonador en `jetbrains.mps.lang.test`.
- `tools/VerificarToby.java` abre el proyecto con MPS, genera reportes con TextGen y comprueba los alcances y diagnósticos de tipos contra los ejemplos.

## Sustentación en equipo

- **00:00 a 03:00.** La primera persona presenta el problema, la pregunta de investigación, el árbol de sintaxis y la idea de las acciones como transiciones.
- **03:00 a 07:00.** La segunda persona recorre Structure, el editor, el alcance y el sistema de tipos. Puede abrir los tres casos inválidos.
- **07:00 a 12:00.** La tercera persona muestra que Toby arma una rutina de tres pasos a partir de una meta. Luego muestra el bloqueo en el paso 5 de la rutina propuesta y cómo Toby obtiene una alternativa de seis pasos.
- **12:00 a 15:00.** El equipo comenta por qué BFS encuentra una secuencia mínima, por qué termina y cómo crece el espacio de búsqueda al agregar indicadores y conteos.
