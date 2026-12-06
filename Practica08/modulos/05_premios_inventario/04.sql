-- iv. Inventario de premios por sucursal

-- SUCURSAL va a la izquierda para conservar todas las sucursales.
-- Se muestra idPremio porque hay premios distintos con el mismo nombre.
SELECT
    s."idSucursal",
    s."nombre"             AS "sucursal",
    d."idPremio",
    p."nombre"             AS "premio",
    d."cantidadDisponible" AS "cantidad disponible"
FROM "SUCURSAL" AS s
LEFT JOIN "Disponer" AS d ON d."idSucursal" = s."idSucursal"
LEFT JOIN "Premio"   AS p ON p."idPremio"   = d."idPremio"
ORDER BY s."idSucursal", d."idPremio";