-- Clientes y tarjetas
-- Preparar los datos de prueba del módulo, incluidas las referencias acordadas.
-- VISITA se carga de forma independiente de Partida.
-- Una visita = tarjeta + sucursal + fecha.

-- 1. Contactos de clientes (dominio reservado .example). Todos tienen un correo y un teléfono;
--    los pares tienen además un segundo correo y un tercio un segundo teléfono.
INSERT INTO "correoElectrónico" ("idCliente", "correoElectrónico")
SELECT "idCliente", 'cliente' || "idCliente" || '@correo.example' FROM "Cliente"
UNION ALL
SELECT "idCliente", 'cliente' || "idCliente" || '.alt@correo.example' FROM "Cliente" WHERE "idCliente" % 2 = 0
ON CONFLICT DO NOTHING;

INSERT INTO "teléfono" ("idCliente", "teléfono")
SELECT "idCliente", '55' || lpad((("idCliente" * 7919) % 100000000)::text, 8, '0') FROM "Cliente"
UNION ALL
SELECT "idCliente", '56' || lpad((("idCliente" * 104729) % 100000000)::text, 8, '0') FROM "Cliente" WHERE "idCliente" % 3 = 0
ON CONFLICT DO NOTHING;

-- 2. Visitas de enero a noviembre de 2026.
--    Perfil de cada cliente (frecuente, medio, ocasional, casi inactivo) y estado de la tarjeta:
--    las tarjetas Inactiva y Suspendida dejan de registrar visitas a mitad del año.
--    Cada mes tiene un número de días de visita que varía alrededor del perfil, de modo que
--    haya meses con 10 o más visitas (VIP), rachas que se conservan y rachas que se rompen.
--    El 75 % de las visitas ocurre en la sucursal que vendió la tarjeta (la del cajero).
CREATE FUNCTION pg_temp.u(semilla text) RETURNS numeric LANGUAGE sql IMMUTABLE AS
$$ SELECT (('x' || substr(md5(semilla), 1, 8))::bit(32)::bigint) / 4294967296.0 $$;

INSERT INTO "VISITA" ("idCliente", "numeroTarjeta", "idSucursal", "idVisita", "fecha")
WITH suc AS (
    SELECT array_agg("idSucursal" ORDER BY "idSucursal") AS ids FROM "SUCURSAL"
), tj AS (
    SELECT t."idCliente", t."numeroTarjeta", t."fechaCompra", c."idSucursal" AS suc_base,
           CASE WHEN pg_temp.u('p' || t."idCliente") < 0.30 THEN 12
                WHEN pg_temp.u('p' || t."idCliente") < 0.60 THEN 7
                WHEN pg_temp.u('p' || t."idCliente") < 0.88 THEN 3
                ELSE 1 END AS base,
           CASE t."estado"
                WHEN 'Activa'     THEN 11
                WHEN 'Inactiva'   THEN 1 + floor(pg_temp.u('l' || t."idCliente") * 6)::int
                ELSE                   6 + floor(pg_temp.u('l' || t."idCliente") * 4)::int
           END AS ultimo_mes
    FROM "Tarjeta" t
    JOIN "Cajero" c ON c."CURP" = t."CURP"
), dias AS (
    SELECT tj.*, g::date AS fecha, extract(month FROM g)::int AS mes
    FROM tj
    JOIN generate_series(DATE '2026-01-01', DATE '2026-11-30', INTERVAL '1 day') AS g
      ON extract(month FROM g) <= tj.ultimo_mes AND g::date >= tj."fechaCompra"
), elegidos AS (
    SELECT dias.*,
           row_number() OVER (PARTITION BY "idCliente", mes
                              ORDER BY md5("idCliente" || '-' || fecha)) AS orden,
           round(base * (0.55 + 0.9 * pg_temp.u('m' || "idCliente" || '-' || mes))) AS n
    FROM dias
), visitas AS (
    SELECT e."idCliente", e."numeroTarjeta", e.fecha,
           CASE WHEN pg_temp.u('s' || e."idCliente" || '-' || e.fecha) < 0.75 THEN e.suc_base
                ELSE suc.ids[1 + floor(pg_temp.u('o' || e."idCliente" || '-' || e.fecha)
                                       * cardinality(suc.ids))::int]
           END AS "idSucursal"
    FROM elegidos e CROSS JOIN suc
    WHERE e.orden <= e.n
)
SELECT "idCliente", "numeroTarjeta", "idSucursal",
       row_number() OVER (PARTITION BY "idCliente", "numeroTarjeta", "idSucursal" ORDER BY fecha),
       fecha
FROM visitas;