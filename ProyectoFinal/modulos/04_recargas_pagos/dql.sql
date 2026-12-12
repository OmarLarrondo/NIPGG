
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
