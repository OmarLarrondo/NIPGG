# Tarea 5 / Examen 3

## Propuesta para votar

**Moción.** Aprobar estos cinco bloques de trabajo. Después de la votación, el equipo puede decidir quién toma cada bloque.

| Bloque | Ejercicios | Trabajo propuesto |
|---|---|---|
| A | 1, 2 y 5 | Responder el repaso, construir los contraejemplos y llenar la tabla de verdadero/falso con las justificaciones pedidas. Al cierre, integrar el PDF y comprobar que estén todos los incisos. |
| B | 3 y 4 | Deducir dependencias y llaves de Pedido. Analizar las anomalías de las citas dentales y documentar su normalización a 3NF. |
| C | 6 y 10 | Analizar el formulario de medicación y verificar BCNF en las tablas propuestas. Formalizar las restricciones del caso de cirugías y normalizar su relación. |
| D | 7 y 8a | Resolver los dos esquemas de BCNF y el primer esquema de 3NF. Reutilizar las cerraduras y el análisis de llaves del esquema que aparece en ambos ejercicios. |
| E | 8b y 9 | Resolver el segundo esquema de 3NF, incluida su cubierta mínima, y documentar las violaciones y descomposiciones de los dos esquemas de 4NF. |

Los bloques pueden arrancar al mismo tiempo. El bloque A reúne ejercicios más cortos y reserva tiempo para integrar. Cada caso con varios incisos queda bajo un mismo bloque, salvo el ejercicio 8, cuyos esquemas son independientes.

## Estructura LaTeX

- `main.tex` ensambla los ejercicios en orden. Se compila desde esta carpeta.
- `portada.tex` contiene el título y los nombres del equipo.
- `ejercicios/01.tex` a `ejercicios/10.tex` contienen el desarrollo. El ejercicio 8 usa dos fragmentos independientes, `08a.tex` y `08b.tex`.
- `Tarea5Examen3_Normalizacion.pdf` es la consigna. La tabla del ejercicio 4 está en la página 2 y el formulario del ejercicio 6 está en la página 3.

Cada persona puede editar solo los fragmentos de su bloque y reemplazar los marcadores de pendiente. En cada normalización, documenten los pasos en orden, con la dependencia usada y las relaciones resultantes. Usen `\to` para dependencias funcionales, `\twoheadrightarrow` para multivaluadas y `X^{+}` para cerraduras, dentro del modo matemático.

Para generar el PDF localmente, ejecuten `pdflatex main.tex` desde esta carpeta. Si usan Overleaf, suban los fuentes manteniendo la carpeta `ejercicios/`, elijan `main.tex` como documento principal y seleccionen pdfLaTeX.
