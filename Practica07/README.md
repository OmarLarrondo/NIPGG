# Práctica 07 — Documentación interna

Esta guía reúne el reparto de trabajo y los acuerdos que usa el equipo para avanzar en paralelo.

Cada integrante edita únicamente su carpeta de `modulos/`. Usen el [DDL de la Práctica 06](../Practica06/SQL/DDL.sql) como referencia para nombres, tipos y restricciones. Generen los datos con Mockaroo y guarden **al menos 150 filas por cada tabla poblada**. Cada consulta debe devolver **al menos cinco filas**.

| Integrante | Carpeta | Archivos que edita |
| --- | --- | --- |
| 1 | [01_clientes_tarjetas](modulos/01_clientes_tarjetas/) | `cliente.sql`, `tarjeta.sql`, `consultas.sql` (i), [documentacion.tex](modulos/01_clientes_tarjetas/documentacion.tex) |
| 2 | [02_sucursales_personal](modulos/02_sucursales_personal/) | `sucursal.sql`, `cajero.sql`, `encargado_premios.sql`, `claves.md`, [documentacion.tex](modulos/02_sucursales_personal/documentacion.tex) |
| 3 | [03_recargas](modulos/03_recargas/) | `recarga.sql`, `consultas.sql` (v), [documentacion.tex](modulos/03_recargas/documentacion.tex), `readme_borrador.md` |
| 4 | [04_premios_canjes](modulos/04_premios_canjes/) | `premio.sql`, `canje.sql`, `consultas.sql` (ii y iv), [documentacion.tex](modulos/04_premios_canjes/documentacion.tex) |
| 5 | [05_gerentes_reporte](modulos/05_gerentes_reporte/) | `gerente.sql`, `consultas.sql` (iii), [documentacion.tex](modulos/05_gerentes_reporte/documentacion.tex) |

## Llaves que se comparten al arrancar

- **Sucursal y cliente.** Como punto de partida, usen IDs consecutivos del 1 al 150 para `SUCURSAL.idSucursal` y `Cliente.idCliente`. Quienes usen esas llaves pueden trabajar con ese rango desde el inicio.
- **Tarjeta.** Usen una tarjeta por cliente y, para las primeras 150 filas, asignen `numeroTarjeta = 10000 + idCliente`. Las recargas deben usar el par exacto, por ejemplo `(1, 10001)`.
- **CURP.** El integrante 2 publica primero en [claves.md](modulos/02_sucursales_personal/claves.md) las CURP sintéticas que cargará. `Tarjeta` y `RECARGA` usan las de `Cajero`. `Canje` usa las de `Encargado de premios`. Si se cambia una llave acordada, avisen a los módulos que la referencian.

Escriban los `INSERT` con lista explícita de columnas y respeten las mayúsculas, los espacios y los acentos del DDL.

Al probar con datos reales del equipo, carguen primero sucursales y después cajeros, encargados y gerentes. Clientes y premios pueden cargarse de forma independiente. Tarjetas requieren clientes y cajeros. Canjes requieren sucursales, clientes, premios y encargados. Recargas requieren tarjetas, sucursales y cajeros.

## Reporte en LaTeX

Cada integrante redacta la subsección de su módulo en `documentacion.tex`. Incluyan la cantidad de filas por tabla, la configuración de Mockaroo, cómo respetaron las restricciones y el formato que exportaron. Si agregan capturas, guárdenlas dentro de su módulo y escriban las rutas de las imágenes desde `reporte/`, por ejemplo `../modulos/03_recargas/evidencias/mockaroo.png`.

El archivo [reporte/main.tex](reporte/main.tex) incluye las cinco subsecciones y tiene un espacio para documentar el procedimiento de carga del equipo al cerrar el reporte. Para previsualizarlo, ejecuten lo siguiente desde `Practica07/reporte/`.

```sh
pdflatex -halt-on-error main.tex
```

El comando genera `reporte/main.pdf`. El README de entrega se sigue preparando en [readme_borrador.md](modulos/03_recargas/readme_borrador.md).
