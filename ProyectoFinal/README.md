# PuellaGame · Proyecto final

El paquete de entrega local se genera en `output/entrega/ProyectoFinal_ÑIPGG.zip`.
El ZIP reúne el README del equipo, el reporte ejecutivo, los diagramas, los
cuatro scripts autónomos y las evidencias de Q01 a Q15. Git conserva las
fuentes y `output/` contiene archivos generados.

En una base PostgreSQL 18 vacía, ejecutar en este orden los archivos
`ddl_centro_entretenimiento.sql`, `progdb_centro_entretenimiento.sql`,
`dml_centro_entretenimiento.sql` y `dql_centro_entretenimiento.sql`.
El poblamiento requiere los disparadores de canjes activos.

Las fuentes de los dos PDF son `README_ÑIPGG.tex` y
`reporte_centro_entretenimiento.tex`. Para incorporar los PNG al anexo del
reporte, colocar las tres imágenes dentro de
`output/entrega/ProyectoFinal_ÑIPGG/Diagramas/` antes de compilar.

## Propuesta de reparto para votación

La propuesta es repartir PuellaGame en cinco áreas. Cada integrante se encargaría de las reglas de su área, el DDL, los datos de prueba, tres consultas y su sección del reporte. Los temas salen del enunciado. El alcance y las reglas de cada área se confirmarían con el Caso de Uso y la retroalimentación de laboratorio.

| Puesto | Área y carpeta en `modulos/` | Consultas propuestas por tema | Coordinación transversal |
| --- | --- | --- | --- |
| 1 | Sucursales y personal · `01_sucursales_personal` | **01–03**. Distribución geográfica, dotación por sucursal y salarios por puesto. | Registrar requerimientos y decisiones entre módulos. |
| 2 | Clientes y tarjetas · `02_clientes_tarjetas` | **04–06**. Estado de las tarjetas, permanencia VIP y frecuencia de visitas. | — |
| 3 | Juegos y mantenimiento · `03_juegos_mantenimiento` | **07–09**. Uso e ingresos por juego, disponibilidad de máquinas y actividad de mantenimiento. | Integrar el DDL y las rutinas PostgreSQL. Preparar un procedimiento y un disparador. |
| 4 | Recargas y pagos · `04_recargas_pagos` | **10–12**. Recargas por sucursal y método, montos por periodo y recurrencia por tarjeta. | Integrar el poblamiento y acordar datos comunes que produzcan resultados útiles en los cinco bloques. |
| 5 | Premios y canjes · `05_premios_canjes` | **13–15**. Popularidad de premios, inventario por sucursal y frecuencia de canjes. | Integrar el DQL y compilar el reporte ejecutivo. Preparar el segundo procedimiento y el segundo disparador. |

## Archivos que editaría cada integrante

Si el equipo aprueba el reparto, cada persona trabajaría en su carpeta dentro de `modulos/`. La estructura incluye los fragmentos SQL y LaTeX para empezar. Los dos diagramas de la raíz son archivos compartidos del equipo.

| Integrante | En su carpeta de módulo | Archivos integrados a su cargo |
| --- | --- | --- |
| 1 · `01_sucursales_personal/` | `ddl.sql`, `dml.sql`, `progdb.sql`, `dql.sql`, `reporte.tex` | `acuerdos.md` |
| 2 · `02_clientes_tarjetas/` | `ddl.sql`, `dml.sql`, `dql.sql`, `reporte.tex` | — |
| 3 · `03_juegos_mantenimiento/` | `ddl.sql`, `dml.sql`, `dql.sql`, `progdb.sql`, `reporte.tex` | `ddl_centro_entretenimiento.sql`, `progdb_centro_entretenimiento.sql` |
| 4 · `04_recargas_pagos/` | `ddl.sql`, `dml.sql`, `dql.sql`, `reporte.tex` | `dml_centro_entretenimiento.sql` |
| 5 · `05_premios_canjes/` | `ddl.sql`, `dml.sql`, `dql.sql`, `progdb.sql`, `reporte.tex` | `dql_centro_entretenimiento.sql`, `reporte_centro_entretenimiento.tex` |

El integrante 1 registra en `acuerdos.md` las decisiones entre módulos. Los integrantes 1 a 4 redactan sus aportaciones al cierre en sus propios `reporte.tex`. El integrante 5 incorpora esas aportaciones al documento principal y genera el PDF.

## Diagramas compartidos

- [Modelo E–R](mer_centro_entretenimiento.drawio). Editable de la Práctica 05, idéntico al E–R corregido de las prácticas 03, parte 2, y 04.
- [Modelo relacional](mr_centro_entretenimiento.drawio). Editable de la Práctica 05.

Ambos se trabajan en equipo. Para revisar sucursales y personal se usan estos mismos archivos. Los cambios acordados se registran en [acuerdos.md](acuerdos.md).

## Prueba del módulo 01

Extraer `SQL/DDL.sql` y `SQL/DML.sql` de la entrega definitiva de la Práctica 08 y ejecutarlos en ese orden en una base PostgreSQL vacía. Luego ejecutar `dml.sql`, `ddl.sql`, `progdb.sql` y `dql.sql` del [módulo 01](modulos/01_sucursales_personal/). La carga del módulo prepara las gerencias antes de aplicar sus restricciones. Las tres consultas, sus [evidencias](modulos/01_sucursales_personal/evidencias/) y la [sección LaTeX del reporte](modulos/01_sucursales_personal/reporte.tex) se organizan en esa carpeta.

## Convenciones propuestas

- **SQL.** Archivos UTF-8, identificadores en `snake_case`, sin tildes y en minúsculas. Nombres de tablas en singular y palabras clave SQL en mayúsculas. Una clave foránea conserva el nombre y tipo de la columna referenciada, salvo cuando el rol necesite distinguirse. Para restricciones con nombre, usar los prefijos `pk_`, `fk_`, `uq_` y `ck_`, seguidos de la tabla y de la columna o regla cuando haga falta.
- **Claves compartidas.** Cada tabla tiene un único módulo responsable. Ese módulo propone su clave y tipo. Los módulos que la referencian validan el acuerdo antes de escribir las claves foráneas. Dar prioridad a las claves naturales y documentar las razones de cualquier clave sustituta.
- **Consultas.** Identificar cada consulta con `Q01` a `Q15` tanto en `dql.sql` como en `reporte.tex`. Cada integrante añade la pregunta de negocio, el conteo de filas obtenido, una tabla o gráfica representativa y una conclusión basada en el resultado.
- **LaTeX y evidencias.** Cada módulo edita su `reporte.tex` y guarda sus imágenes, datos de salida y capturas en `modulos/<carpeta>/evidencias/` cuando los genere. Usar nombres en minúsculas y rutas relativas a la raíz del documento principal. Prefijar las etiquetas con el número de módulo, por ejemplo `fig:m03-mantenimiento`, para evitar duplicados.
- **Integración.** El integrante a cargo incorpora los fragmentos en el archivo final correspondiente y conserva el orden de dependencias. Si dos módulos necesitan referencias mutuas, crear primero sus tablas y agregar después las claves foráneas con `ALTER TABLE`. Antes de integrar cambios a una tabla compartida, comunicar el cambio a quienes la referencian.

## Cómo avanzar en paralelo

1. **Arranque común.** Revisar el Caso de Uso y las prácticas. Mantener en `acuerdos.md` una lista de las referencias entre áreas. Acordar quién crea cada tabla compartida, los nombres y tipos de las claves y las reglas que afectan a más de un módulo. Priorizar sucursal, empleado/técnico, cliente/tarjeta y el origen y consumo de puntos.
2. **Trabajo por módulo.** Desde el arranque cada integrante puede preparar reglas, preguntas de negocio y escenarios de prueba. Con las referencias acordadas, escribe sus fragmentos SQL y su sección LaTeX. En las consultas agregadas, elegir el nivel de detalle y los datos de prueba de forma que cada consulta devuelva al menos 50 filas útiles.
3. **Integración.** Revisar en equipo que los diagramas compartidos coincidan con el SQL final. En una base PostgreSQL vacía, ejecutar el DDL, instalar rutinas y cargar los datos respetando las claves foráneas. El integrante 3 y el 4 acuerdan el orden si alguna rutina modifica los datos de carga. Ejecutar las 15 consultas, contar filas, comprobar restricciones y registrar resultados e indicadores en LaTeX.

## Estructura LaTeX propuesta

El archivo principal `reporte_centro_entretenimiento.tex` incluye los cinco archivos `modulos/<carpeta>/reporte.tex` mediante `\input`. Cada integrante documentaría en su sección las tres consultas asignadas, con resultados e interpretación. El integrante 5 compilaría el PDF desde la raíz de `ProyectoFinal` con `latexmk -pdf reporte_centro_entretenimiento.tex` o seleccionaría ese mismo archivo como documento principal en Overleaf.

## Entregables del enunciado

- `mer_centro_entretenimiento.drawio` y `mr_centro_entretenimiento.drawio`. Explicitar llaves y dependencias funcionales válidas, y justificar las llaves sustitutas que se elijan.
- Opcional, con **10 % extra**: `mrnorm_centro_entretenimiento.drawio`, con procedimiento y justificación hasta 3FN.
- `ddl_centro_entretenimiento.sql` y `dml_centro_entretenimiento.sql`. Asegurar integridad de entidad, dominio y referencias. Generar datos variados y suficientes para probar el sistema. El enunciado señala 1 000 registros como mínimo para las tablas si se usa Mockaroo.
- `progdb_centro_entretenimiento.sql`, con al menos **dos procedimientos almacenados y dos disparadores** documentados.
- `dql_centro_entretenimiento.sql`, con al menos **15 consultas no triviales** y **50 filas como mínimo por consulta**.
- `reporte_centro_entretenimiento.pdf`, con requerimientos, decisiones de diseño, modelos, resultados e indicadores de las consultas, datos de integrantes y relación de archivos. Si se hace 3FN, incluir sus pasos y justificación.

La fecha de entrega indicada en el enunciado es el **18 de diciembre de 2026**. La asignación de los puestos y la decisión sobre 3FN quedan para la votación.
