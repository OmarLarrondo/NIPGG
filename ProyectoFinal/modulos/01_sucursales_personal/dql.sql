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
