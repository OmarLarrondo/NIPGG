-- Complemento de la Práctica 08. Ejecutar una vez, después de ddl.sql y progdb.sql.
-- Datos sintéticos generados con SQL de PostgreSQL, sin servicios externos.
-- Se conservan los premios y canjes anteriores. No se alteran las claves compartidas.

-- Completar el catálogo hasta 1000 premios a partir de los nombres de la práctica.
-- Hay variantes con el mismo nombre: su identidad sigue siendo idPremio.
WITH modelos AS (
    SELECT *, row_number() OVER (ORDER BY "idPremio") AS n,
           count(*) OVER () AS total FROM "Premio"
), nuevos AS (
    SELECT i AS id, 20 + 2 * (i % 491) AS bajos,
           1002 + 2 * (i % 1499) AS medios, 4000 + 2 * (i % 3001) AS grandes
    FROM generate_series((SELECT max("idPremio") + 1 FROM "Premio"), 1000) AS i
), premios AS (
    SELECT n.id, m."nombre", m."rangoEdad",
           CASE WHEN m."categoría" = 'Premios Bajos' THEN n.bajos
                WHEN m."categoría" = 'Premios Medios' THEN n.medios ELSE n.grandes END AS puntos
    FROM nuevos AS n JOIN modelos AS m ON m.n = 1 + (n.id - 1) % m.total
)
INSERT INTO "Premio" ("idPremio", "valorAproximado", "puntosNecesarios", "nombre", "categoría", "rangoEdad")
SELECT id, puntos / 2, puntos, "nombre",
       CASE WHEN puntos <= 1000 THEN 'Premios Bajos'
            WHEN puntos <= 3999 THEN 'Premios Medios' ELSE 'Premios Grandes' END, "rangoEdad"
FROM premios;

-- Veinte artículos por sede. Reservar una sede sin actividad para el caso sin
-- inventario, y ceros para distinguirlo de un artículo agotado.
INSERT INTO "Disponer" ("idSucursal", "idPremio", "cantidadDisponible")
SELECT s."idSucursal", p."idPremio",
       CASE WHEN g % 7 = 0 THEN 0 ELSE 10 + (s."idSucursal" + g) % 45 END
FROM "SUCURSAL" AS s CROSS JOIN generate_series(1, 20) AS g
JOIN "Premio" AS p ON p."idPremio" = 1 + ((s."idSucursal" * 17 + g * 31) % 1000)
WHERE s."idSucursal" <> coalesce((
    SELECT min(s0."idSucursal") FROM "SUCURSAL" AS s0
    WHERE NOT EXISTS (SELECT 1 FROM "Canje" WHERE "idSucursal" = s0."idSucursal")
      AND NOT EXISTS (
          SELECT 1 FROM "Tarjeta" AS t JOIN "Cajero" AS c ON c."CURP" = t."CURP"
          WHERE c."idSucursal" = s0."idSucursal"
      )
), 0)
ON CONFLICT DO NOTHING;

-- Dar soporte de inventario al historial que no lo traía. No se vuelve a descontar.
INSERT INTO "Disponer" ("idSucursal", "idPremio", "cantidadDisponible")
SELECT DISTINCT "idSucursal", "idPremio", 15 FROM "Canje"
ON CONFLICT DO NOTHING;

-- Doce nuevos eventos por tarjeta con presupuesto suficiente. Se eligen premios
-- cuyo costo por dos unidades no exceda 1/12 del saldo INICIAL de puntos.
-- Así la carga usa puntos existentes y el mismo disparador que las altas manuales.
CREATE TEMP TABLE canjes_m05 AS
SELECT row_number() OVER (ORDER BY t."idCliente", g) + (SELECT max("idCanje") FROM "Canje") AS id,
       t."idCliente", e."idSucursal", e."CURP", p."idPremio",
       1 + g % 2 AS cantidad,
       greatest(t."fechaCompra", DATE '2026-01-01' + ((t."idCliente" * 7 + g * 13) % 330)) AS fecha,
       e."horarioTrabajo" + INTERVAL '1 hour' AS hora
FROM "Tarjeta" AS t
JOIN "Cajero" AS c ON c."CURP" = t."CURP"
JOIN LATERAL (
    SELECT "CURP", "idSucursal", "horarioTrabajo" FROM "Encargado de premios"
    WHERE "idSucursal" = c."idSucursal" ORDER BY "CURP" LIMIT 1
) AS e ON true
CROSS JOIN generate_series(1, 12) AS g
JOIN LATERAL (
    SELECT "idPremio" FROM "Premio"
    WHERE "puntosNecesarios" <= t."puntosAcumulados" / 24
    ORDER BY md5(t."idCliente" || '-' || g || '-' || "idPremio"), "idPremio" LIMIT 1
) AS p ON true
-- Conservar los cinco clientes sin canje reservados en la Práctica 08.
WHERE t."idCliente" NOT BETWEEN 806 AND 810;

INSERT INTO "Disponer" ("idSucursal", "idPremio", "cantidadDisponible")
SELECT "idSucursal", "idPremio", sum(cantidad)::integer + 20
FROM canjes_m05 GROUP BY "idSucursal", "idPremio"
ON CONFLICT ("idSucursal", "idPremio") DO UPDATE
SET "cantidadDisponible" = greatest("Disponer"."cantidadDisponible", EXCLUDED."cantidadDisponible");

INSERT INTO "Canje" ("idCanje", "idSucursal", "idCliente", "idPremio", "CURP",
                     "cantidadPremios", "puntosUtilizados", "fecha", "hora")
SELECT c.id::integer, c."idSucursal", c."idCliente", c."idPremio", c."CURP",
       c.cantidad, c.cantidad * p."puntosNecesarios", c.fecha, c.hora
FROM canjes_m05 AS c JOIN "Premio" AS p ON p."idPremio" = c."idPremio"
ORDER BY c.id;
DROP TABLE canjes_m05;
