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
