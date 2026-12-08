# Práctica 08 · Reparto del equipo ÑIPGG

El enunciado anuncia 10 consultas y enumera 13, de i a xiii. Esta estructura cubre los 13 incisos de las páginas 7 y 8 impresas. Los incisos xii y xiii requieren subconsultas. Cada inciso lleva una captura del resultado y una explicación cuando devuelve menos de cinco filas.

## Bloques para votar

El equipo decide por votación quién toma cada bloque y quién coordina el armado del ZIP.

En cada carpeta de `modulos/`, los números indican el inciso. Por ejemplo, `03.sql` contiene la consulta iii, `03.tex` contiene su explicación y `evidencias/03.png` contiene su captura. El reporte importa la consulta directamente desde el `.sql`.

| Bloque | Carpeta e incisos | Trabajo y archivos de datos |
| --- | --- | --- |
| **1. Clientes y recargas** | [01_clientes_recargas](modulos/01_clientes_recargas/) · **vi, vii, x** · `06`, `07`, `10` | Clientes con recarga y canje, clientes sin canje y total de recargas de noviembre de 2026. Edita `clientes_recargas.sql`. |
| **2. Máquinas** | [02_maquinas](modulos/02_maquinas/) · **iii, viii** · `03`, `08` | Máquinas en mantenimiento o fuera de servicio y conteo de máquinas activas por sucursal. Los datos están en `Maquina.sql`, `Tecnico.sql` y `Mantenimiento.sql`. Incluye máquinas activas, inactivas y sucursales con cero activas. |
| **3. Juegos y partidas** | [03_juegos_partidas](modulos/03_juegos_partidas/) · **i, ix, xiii** · `01`, `09`, `13` | Juegos de ritmo y velocidad hasta $30, rendimiento por juego y juegos activos sin partidas. Edita `catalogo_juegos.sql` y `partidas.sql`. |
| **4. Personal** | [04_personal](modulos/04_personal/) · **v, xii** · `05`, `12` | Personal por sucursal y empleados por encima del salario promedio global. Edita `personal.sql` si necesita datos adicionales para probar los cuatro puestos del esquema. |
| **5. Premios e inventario** | [05_premios_inventario](modulos/05_premios_inventario/) · **ii, iv, xi** · `02`, `04`, `11` | Premios medios para adultos, inventario con y sin premios por sucursal y demanda por unidades canjeadas. Edita `premios_inventario_canjes.sql`. |

Los comentarios de cada inciso indican los casos que conviene comprobar. Cada integrante edita la carpeta del bloque que le toque, incluidas sus capturas. Quien coordine la entrega se encarga de los archivos comunes en la raíz y `reporte/`, la prueba completa, los números de cuenta y el ZIP. Si usan Git, hagan una rama por bloque y agreguen a cada commit solo los archivos de esa carpeta.

## Datos compartidos para trabajar en paralelo

Las copias en `base/` provienen de la Práctica 07. El esquema contiene las tablas de juegos, máquinas, partidas e inventario que la carga anterior dejó vacías. Cada integrante puede escribir su consulta desde el inicio con ese esquema y preparar datos locales para probarla. Usen estos identificadores propuestos para integrar los datos que se cruzan entre carpetas.

| Acuerdo | Bloques |
| --- | --- |
| Juegos **801–805** con partidas y **806–810** con al menos una máquina activa y sin partidas. Usar `Ritmo` y `Velocidad` en el catálogo y preparar juegos elegibles para el inciso i, incluido uno de exactamente $30. | **Juegos y partidas** registra el catálogo y las partidas. |
| La carga definitiva usa máquinas **1–100**. Las máquinas **16, 21, 2, 1 y 32** corresponden, respectivamente, a los juegos **801–805**. Los juegos **806–810** tienen máquinas activas sin partidas; el juego **801** tiene otras máquinas activas sin partidas para comprobar xiii. | **Máquinas** carga las máquinas. **Juegos y partidas** registra partidas en **16, 21, 2, 1 y 32**, usando pares válidos de cliente y tarjeta, como **(1, 10001)** del DML base. |
| Clientes **801–805** con recarga y con canje, y **806–810** sin canje. | **Clientes y recargas** registra clientes, tarjetas y recargas. **Premios e inventario** registra canjes para **801–805**. |
| Usar sucursales, cajeros y encargados de la carga base para los nuevos movimientos. Registrar inventario al menos en una sucursal y dejar otra sin él. | **Máquinas**, **Clientes y recargas** y **Premios e inventario** usan las claves existentes. **Premios e inventario** prepara además premios con 9 y 10 unidades canjeadas y cruza sucursales para probar la suma. |

Los archivos de datos de los módulos se ejecutan dentro de la transacción del DML ensamblado. Escriban ahí las sentencias de datos, dejando el control de la transacción al ensamblador. Si necesitan corregir el modelo, coordinen el cambio con el equipo para sincronizar el DDL y los diagramas ER y relacional modificados.

## Probar y preparar los PDF

Desde la raíz de `Practica08`, ejecuten lo siguiente con Python 3.9 o superior, PostgreSQL y XeLaTeX instalado. Sustituyan `BASE_VACIA` por una base nueva para reproducir la prueba.

```powershell
python armar_sql.py
psql -X -v ON_ERROR_STOP=1 -d BASE_VACIA -f compilado/SQL/DDL.sql
psql -X -v ON_ERROR_STOP=1 -d BASE_VACIA -f compilado/SQL/DML.sql
psql -X -v ON_ERROR_STOP=1 -d BASE_VACIA -f compilado/SQL/Query.sql
xelatex -halt-on-error -interaction=nonstopmode -output-directory=compilado Practica08.tex
xelatex -halt-on-error -interaction=nonstopmode -output-directory=compilado README_NIPGG.tex
```

Para ejecutar un inciso suelto en una base ya cargada, pasa a `psql -f` la ruta de su `.sql`. Los fragmentos `.tex` se compilan desde los archivos principales de la raíz. Guarda las fuentes en UTF-8 y parte las líneas largas de SQL para que se lean completas en el reporte. Las vistas previas muestran los espacios pendientes mientras el equipo trabaja.

Al integrar, cada integrante revisa sus resultados con la carga unificada y actualiza su captura si cambió el resultado. En el inciso x, el total de todo noviembre de 2026 produce una sola fila por definición. Incluyan esa justificación en `modulos/01_clientes_recargas/10.tex`, junto con la captura del total.

## Archivos del ZIP final

Cuando estén las 13 consultas, las 13 capturas, las justificaciones y los números de cuenta en `reporte/equipo.tex`, armen `Práctica08_ÑIPGG.zip` con la siguiente estructura.

```text
SQL/
  DDL.sql
  DML.sql
  Query.sql
Docs/
  Práctica08.pdf
README_ÑIPGG.pdf
```

`SQL/` se toma de `compilado/SQL/`. El PDF generado desde `Practica08.tex` va en `Docs/` con el nombre `Práctica08.pdf`. El generado desde `README_NIPGG.tex` va en la raíz del ZIP con el nombre `README_ÑIPGG.pdf`. Si hubo cambios de modelo, adjunten también los diagramas ER y relacional modificados conforme a la consigna.
