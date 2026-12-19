-- PuellaGame | PostgreSQL | Consultas Q01 a Q15

-- Fuente: modulos/01_sucursales_personal/dql.sql
-- Q01 | Presencia geográfica por sede y peso de la entidad en toda la red.
WITH red AS (
    SELECT "idSucursal", "nombre", "estado",
           count(*) OVER (PARTITION BY "estado") AS sucursales_estado,
           count(*) OVER () AS sucursales_red
    FROM "SUCURSAL"
)
SELECT "idSucursal" AS id_sucursal, "nombre" AS sucursal, "estado",
       sucursales_estado, sucursales_red,
       round(100.0*sucursales_estado/sucursales_red,2) AS porcentaje_red,
       dense_rank() OVER (ORDER BY sucursales_estado DESC) AS posicion_estado
FROM red ORDER BY posicion_estado,"estado","idSucursal";
-- Q02 | Práctica 08, 04_personal/05.sql, con el identificador de sede para distinguir nombres repetidos.
-- v. Cajeros y encargados de premios por sucursal
SELECT
    'Cajero' AS puesto,
    c."RFC" AS rfc,
    c."Nombre" AS nombre,
    c."ApellidoPaterno" AS apellido_paterno,
    c."ApellidoMaterno" AS apellido_materno,
    TO_CHAR(c."horarioTrabajo", 'HH24:MI') AS horario_trabajo,
    s."idSucursal" AS id_sucursal,
    s."nombre" AS sucursal
FROM "Cajero" AS c
INNER JOIN "SUCURSAL" AS s ON c."idSucursal" = s."idSucursal"
UNION ALL
SELECT
    'Encargado de premios' AS puesto,
    e."RFC" AS rfc,
    e."Nombre" AS nombre,
    e."ApellidoPaterno" AS apellido_paterno,
    e."ApellidoMaterno" AS apellido_materno,
    TO_CHAR(e."horarioTrabajo", 'HH24:MI') AS horario_trabajo,
    s."idSucursal" AS id_sucursal,
    s."nombre" AS sucursal
FROM "Encargado de premios" AS e
INNER JOIN "SUCURSAL" AS s ON e."idSucursal" = s."idSucursal"
ORDER BY id_sucursal, puesto, rfc;
-- Q03 | Reutilizada de Práctica 08, 04_personal/12.sql.
-- xii. Empleados con salario superior al promedio
WITH personal (puesto, curp, nombre, apellido_paterno,
               apellido_materno, rfc, salario) AS (
    SELECT 'Gerente', "CURP", "Nombre", "ApellidoPaterno",
           "ApellidoMaterno", "RFC", "salario" FROM "Genrente"
    UNION ALL
    SELECT 'Cajero', "CURP", "Nombre", "ApellidoPaterno",
           "ApellidoMaterno", "RFC", "salario" FROM "Cajero"
    UNION ALL
    SELECT 'Encargado de premios', "CURP", "Nombre", "ApellidoPaterno",
           "ApellidoMaterno", "RFC", "salario" FROM "Encargado de premios"
    UNION ALL
    SELECT 'Técnico', "CURP", "Nombre", "ApellidoPaterno",
           "ApellidoMaterno", "RFC", "salario" FROM "Técnico"
)
SELECT puesto, curp, nombre, apellido_paterno, apellido_materno, rfc, salario
FROM personal
WHERE salario > (SELECT AVG(salario) FROM personal)
ORDER BY salario DESC;

-- Fuente: modulos/02_clientes_tarjetas/dql.sql
-- Clientes y tarjetas
-- Consultas 04 a 06. Verificar al menos 50 filas por consulta.


-- Q04 | Tarjetas en cada sucursal de venta
-- La tarjeta no guarda sucursal; se obtiene por el cajero que la vendió.
-- Una fila por sucursal con tarjetas vendidas: estados, saldo, puntos y posición por tarjetas activas.
SELECT s."idSucursal" AS id_sucursal,
       s."nombre" AS sucursal,
       s."estado" AS estado_republica,
       count(*) AS tarjetas,
       count(*) FILTER (WHERE t."estado" = 'Activa') AS activas,
       count(*) FILTER (WHERE t."estado" = 'Inactiva') AS inactivas,
       count(*) FILTER (WHERE t."estado" = 'Suspendida') AS suspendidas,
       round(100.0 * count(*) FILTER (WHERE t."estado" = 'Activa') / count(*), 2) AS porcentaje_activas,
       sum(t."saldo") AS saldo_total,
       round(avg(t."puntosAcumulados")) AS puntos_promedio,
       dense_rank() OVER (ORDER BY count(*) FILTER (WHERE t."estado" = 'Activa') DESC) AS posicion_activas
FROM "Tarjeta" AS t
INNER JOIN "Cajero" AS c ON c."CURP" = t."CURP"
INNER JOIN "SUCURSAL" AS s ON s."idSucursal" = c."idSucursal"
GROUP BY s."idSucursal", s."nombre", s."estado"
ORDER BY posicion_activas, tarjetas DESC, s."idSucursal";

-- Q05 | Obtención y conservación de la categoría VIP.
-- Regla: 10 o más visitas en un mes dan VIP el mes siguiente; se conserva si se repite.
-- Una visita es una fila de VISITA (tarjeta, sucursal y fecha únicas). Se evalúa de enero a diciembre de 2026.
WITH meses AS (
    SELECT g::date AS mes, row_number() OVER (ORDER BY g) AS n
    FROM generate_series(DATE '2025-12-01', DATE '2026-12-01', INTERVAL '1 month') AS g
), visitas_mes AS (
    SELECT "idCliente", date_trunc('month', "fecha")::date AS mes,
           count(DISTINCT ("idSucursal", "fecha")) AS visitas
    FROM "VISITA" GROUP BY "idCliente", date_trunc('month', "fecha")
), rejilla AS (
    SELECT c."idCliente", m.mes, m.n, coalesce(v.visitas, 0) AS visitas
    FROM "Cliente" AS c CROSS JOIN meses AS m
    LEFT JOIN visitas_mes AS v ON v."idCliente" = c."idCliente" AND v.mes = m.mes
), vip AS (
    SELECT *, coalesce(lag(visitas) OVER w >= 10, false) AS es_vip
    FROM rejilla WINDOW w AS (PARTITION BY "idCliente" ORDER BY mes)
), estatus AS (
    SELECT *,
           es_vip AND coalesce(lag(es_vip) OVER w, false) AS conserva,
           es_vip AND NOT coalesce(lag(es_vip) OVER w, false) AS obtiene,
           CASE WHEN es_vip THEN n - row_number() OVER (PARTITION BY "idCliente", es_vip ORDER BY mes) END AS isla
    FROM vip WINDOW w AS (PARTITION BY "idCliente" ORDER BY mes)
), rachas AS (
    SELECT "idCliente", isla, count(*) AS meses FROM estatus WHERE es_vip GROUP BY "idCliente", isla
), resumen AS (
    SELECT e."idCliente",
           count(*) FILTER (WHERE e.es_vip) AS meses_vip,
           count(*) FILTER (WHERE e.obtiene) AS veces_obtuvo,
           count(*) FILTER (WHERE e.conserva) AS veces_conservo,
           max(e.visitas) AS mejor_mes_visitas,
           bool_or(e.es_vip) FILTER (WHERE e.mes = DATE '2026-12-01') AS vip_diciembre
    FROM estatus AS e WHERE e.mes >= DATE '2026-01-01' GROUP BY e."idCliente"
)
SELECT c."idCliente" AS id_cliente,
       c."nombre" || ' ' || c."apellidoPaterno" || ' ' || c."apellidoMaterno" AS cliente,
       t."estado" AS estado_tarjeta,
       r.meses_vip, r.veces_obtuvo, r.veces_conservo,
       (SELECT max(meses) FROM rachas AS k WHERE k."idCliente" = r."idCliente") AS racha_maxima_meses,
       r.mejor_mes_visitas,
       CASE WHEN r.vip_diciembre THEN 'VIP' ELSE 'Sin categoría' END AS categoria_diciembre_2026,
       rank() OVER (ORDER BY r.meses_vip DESC, r.mejor_mes_visitas DESC) AS posicion
FROM resumen AS r
INNER JOIN "Cliente" AS c ON c."idCliente" = r."idCliente"
INNER JOIN "Tarjeta" AS t ON t."idCliente" = c."idCliente"
WHERE r.meses_vip > 0
ORDER BY posicion, c."idCliente";

-- Q06 | Frecuencia de visita de cada cliente? Periodo: junio a noviembre de 2026.
WITH periodo AS (
    SELECT DATE '2026-06-01' AS ini, DATE '2026-11-30' AS fin
), conteo AS (
    SELECT c."idCliente",
           count(v."fecha") AS visitas,
           count(DISTINCT v."idSucursal") AS sucursales_distintas,
           max(v."fecha") AS ultima_visita
    FROM "Cliente" AS c CROSS JOIN periodo AS p
    LEFT JOIN "VISITA" AS v ON v."idCliente" = c."idCliente" AND v."fecha" BETWEEN p.ini AND p.fin
    GROUP BY c."idCliente"
)
SELECT c."idCliente" AS id_cliente,
       c."nombre" || ' ' || c."apellidoPaterno" || ' ' || c."apellidoMaterno" AS cliente,
       t."estado" AS estado_tarjeta,
       n.visitas,
       round(n.visitas / 6.0, 1) AS visitas_por_mes,
       n.sucursales_distintas,
       n.ultima_visita,
       (SELECT fin FROM periodo) - n.ultima_visita AS dias_desde_ultima,
       ntile(4) OVER (ORDER BY n.visitas DESC) AS cuartil,
       CASE WHEN n.visitas >= 60 THEN 'Muy frecuente'
            WHEN n.visitas >= 30 THEN 'Frecuente'
            WHEN n.visitas >= 1  THEN 'Ocasional'
            ELSE 'Sin visitas' END AS frecuencia
FROM conteo AS n
INNER JOIN "Cliente" AS c ON c."idCliente" = n."idCliente"
INNER JOIN "Tarjeta" AS t ON t."idCliente" = c."idCliente"
ORDER BY n.visitas DESC, c."idCliente";

-- Fuente: modulos/03_juegos_mantenimiento/dql.sql
-- Juegos y mantenimiento
-- Consultas 07 a 09. Verificar al menos 50 filas por consulta.

-- Fuente: modulos/04_recargas_pagos/dql.sql
-- Q07 | Máquinas en mantenimiento o fuera de servicio.
SELECT s."idSucursal",
       s."nombre" AS sucursal,
       m."idMaquina",
       m."estado"
FROM "Máquina" m
JOIN "SUCURSAL" s ON s."idSucursal" = m."idSucursal"
WHERE m."estado" IN ('En mantenimiento', 'Fuera de servicio')
ORDER BY s."idSucursal", m."idMaquina";

-- Q08 | Juegos más utilizados y los ingresos que genera cada uno por sucursal.
SELECT s."nombre"            AS sucursal,
       j."nombre"            AS juego,
       count(p."idPartida")  AS partidas_jugadas,
       sum(j."costo")        AS ingresos
FROM "Partida" AS p
INNER JOIN "Máquina"  AS m ON p."idMaquina"  = m."idMaquina"
INNER JOIN "Juego"    AS j ON m."idJuego"    = j."idJuego"
INNER JOIN "SUCURSAL" AS s ON m."idSucursal" = s."idSucursal"
GROUP BY s."idSucursal", s."nombre", j."idJuego", j."nombre"
ORDER BY s."nombre", partidas_jugadas DESC, j."nombre", s."idSucursal", j."idJuego";

-- Q09 | Rendimiento de jugadores por juego.
-- Se agrupa por idJuego para no mezclar juegos con el mismo nombre.
SELECT
    j."nombre",
    t."nombre" AS "tipo de juego",
    MIN(p."puntajeObtenido") AS "puntaje mínimo",
    MAX(p."puntajeObtenido") AS "puntaje máximo",
    ROUND(AVG(p."puntajeObtenido"), 2) AS "puntaje promedio"
FROM "Juego" AS j
JOIN "tipoDeJuego" AS t ON t."idTipo" = j."idTipo"
JOIN "Máquina" AS m ON m."idJuego" = j."idJuego"
JOIN "Partida" AS p ON p."idMaquina" = m."idMaquina"
GROUP BY j."idJuego", j."nombre", t."nombre"
ORDER BY AVG(p."puntajeObtenido") DESC, j."nombre", j."idJuego";

-- Q10: Distribución de recargas por sucursal y método de abono.
-- Se obtiene la cantidad de operaciones y el monto recaudado
-- para cada combinación de sucursal y método de abono.
SELECT
    s."idSucursal" AS id_sucursal,
    s."nombre" AS sucursal,
    r."métodoAbono" AS metodo_abono,
    COUNT(*) AS cantidad_recargas,
    SUM(r."monto") AS monto_total,
    ROUND(AVG(r."monto"), 2) AS monto_promedio
FROM "RECARGA" AS r
INNER JOIN "SUCURSAL" AS s
    ON r."idSucursal" = s."idSucursal"
GROUP BY
    s."idSucursal",
    s."nombre",
    r."métodoAbono"
ORDER BY
    s."idSucursal",
    monto_total DESC;


-- Q11: Ingresos por recargas agrupados por mes y sucursal.
-- Se analiza el comportamiento de los ingresos durante el año.
SELECT
    EXTRACT(YEAR FROM r."fecha")::INTEGER AS anio,
    EXTRACT(MONTH FROM r."fecha")::INTEGER AS mes,
    s."idSucursal" AS id_sucursal,
    s."nombre" AS sucursal,
    COUNT(*) AS cantidad_recargas,
    SUM(r."monto") AS monto_total,
    ROUND(AVG(r."monto"), 2) AS monto_promedio
FROM "RECARGA" AS r
INNER JOIN "SUCURSAL" AS s
    ON r."idSucursal" = s."idSucursal"
GROUP BY
    EXTRACT(YEAR FROM r."fecha"),
    EXTRACT(MONTH FROM r."fecha"),
    s."idSucursal",
    s."nombre"
ORDER BY
    anio,
    mes,
    id_sucursal;

-- Q12: Recurrencia de recargas por tarjeta.
-- Se identifica la actividad de cada tarjeta y el monto
-- acumulado mediante sus operaciones de recarga.
SELECT
    t."idCliente" AS id_cliente,
    t."numeroTarjeta" AS numero_tarjeta,
    COUNT(*) AS cantidad_recargas,
    SUM(r."monto") AS monto_total_recargado,
    ROUND(AVG(r."monto"), 2) AS monto_promedio,
    MIN(r."fecha") AS primera_recarga,
    MAX(r."fecha") AS ultima_recarga
FROM "RECARGA" AS r
INNER JOIN "Tarjeta" AS t
    ON r."idCliente" = t."idCliente"
    AND r."numeroTarjeta" = t."numeroTarjeta"
GROUP BY
    t."idCliente",
    t."numeroTarjeta"
ORDER BY
    cantidad_recargas DESC,
    monto_total_recargado DESC;

-- Fuente: modulos/05_premios_canjes/dql.sql
-- Q13 | Popularidad de premios: unidades entregadas y participación en la demanda.
-- Se retoma la suma por idPremio de la Práctica 08 (11.sql). El nombre no es único.
WITH demanda AS (
    SELECT "idPremio", count(*) AS canjes,
           sum("cantidadPremios") AS unidades_canjeadas,
           sum("puntosUtilizados") AS puntos_utilizados,
           count(DISTINCT "idSucursal") AS sucursales_con_canjes
    FROM "Canje" GROUP BY "idPremio"
)
SELECT p."idPremio" AS id_premio, p."nombre" AS premio,
       p."categoría" AS categoria, p."rangoEdad" AS rango_edad,
       d.canjes, d.unidades_canjeadas, d.puntos_utilizados, d.sucursales_con_canjes,
       round(100.0 * d.unidades_canjeadas / sum(d.unidades_canjeadas) OVER (), 2) AS porcentaje_unidades,
       dense_rank() OVER (ORDER BY d.unidades_canjeadas DESC) AS posicion
FROM demanda AS d
INNER JOIN "Premio" AS p ON p."idPremio" = d."idPremio"
ORDER BY posicion, p."idPremio";

-- Q14 | Inventario por sucursal y premio, junto con la demanda histórica local.
-- LEFT JOIN conserva sucursales sin inventario y distingue ausencia de stock cero.
WITH demanda_local AS (
    SELECT "idSucursal", "idPremio", sum("cantidadPremios") AS unidades_canjeadas
    FROM "Canje" GROUP BY "idSucursal", "idPremio"
)
SELECT s."idSucursal" AS id_sucursal, s."nombre" AS sucursal,
       p."idPremio" AS id_premio, p."nombre" AS premio,
       p."categoría" AS categoria, d."cantidadDisponible" AS cantidad_disponible,
       coalesce(c.unidades_canjeadas, 0) AS unidades_canjeadas,
       CASE WHEN d."idPremio" IS NULL THEN 'Sin inventario registrado'
            WHEN d."cantidadDisponible" = 0 THEN 'Agotado'
            ELSE 'Disponible' END AS disponibilidad
FROM "SUCURSAL" AS s
LEFT JOIN "Disponer" AS d ON d."idSucursal" = s."idSucursal"
LEFT JOIN "Premio" AS p ON p."idPremio" = d."idPremio"
LEFT JOIN demanda_local AS c ON c."idSucursal" = d."idSucursal" AND c."idPremio" = d."idPremio"
ORDER BY s."idSucursal", d."cantidadDisponible" NULLS FIRST, p."idPremio";

-- Q15 | Frecuencia de canjes por cliente durante 2026, incluidos quienes no canjearon.
-- La agregación se hace antes de unir Tarjeta para no multiplicar los movimientos.
WITH actividad AS (
    SELECT "idCliente", count(*) AS canjes,
           sum("cantidadPremios") AS premios_obtenidos,
           sum("puntosUtilizados") AS puntos_utilizados,
           count(DISTINCT date_trunc('month', "fecha")) AS meses_con_canjes,
           min("fecha") AS primer_canje, max("fecha") AS ultimo_canje
    FROM "Canje" WHERE "fecha" >= DATE '2026-01-01' AND "fecha" < DATE '2027-01-01'
    GROUP BY "idCliente"
)
SELECT c."idCliente" AS id_cliente,
       c."nombre" || ' ' || c."apellidoPaterno" || ' ' || c."apellidoMaterno" AS cliente,
       coalesce(a.canjes, 0) AS canjes, coalesce(a.premios_obtenidos, 0) AS premios_obtenidos,
       coalesce(a.puntos_utilizados, 0) AS puntos_utilizados,
       coalesce(a.meses_con_canjes, 0) AS meses_con_canjes,
       a.primer_canje, a.ultimo_canje,
       round(coalesce(a.canjes, 0) / 12.0, 2) AS canjes_por_mes,
       t."puntosAcumulados" AS puntos_disponibles,
       dense_rank() OVER (ORDER BY coalesce(a.canjes, 0) DESC) AS posicion
FROM "Cliente" AS c
LEFT JOIN actividad AS a ON a."idCliente" = c."idCliente"
LEFT JOIN "Tarjeta" AS t ON t."idCliente" = c."idCliente"
ORDER BY posicion, c."idCliente";
