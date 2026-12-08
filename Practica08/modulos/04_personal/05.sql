-- v. Cajeros y encargados de premios por sucursal
SELECT
    'Cajero' AS puesto,
    c."RFC" AS rfc,
    c."Nombre" AS nombre,
    c."ApellidoPaterno" AS apellido_paterno,
    c."ApellidoMaterno" AS apellido_materno,
    TO_CHAR(c."horarioTrabajo", 'HH24:MI') AS horario_trabajo,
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
    s."nombre" AS sucursal
FROM "Encargado de premios" AS e
INNER JOIN "SUCURSAL" AS s ON e."idSucursal" = s."idSucursal";
