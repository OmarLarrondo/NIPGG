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
