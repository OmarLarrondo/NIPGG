-- vi. Clientes con recarga y canje
SELECT c."idCliente" AS id_cliente,
       c."nombre",
       c."apellidoPaterno" AS apellido_paterno,
       c."apellidoMaterno" AS apellido_materno
FROM "Cliente" AS c
WHERE EXISTS (
    SELECT 1
    FROM "RECARGA" AS r
    WHERE r."idCliente" = c."idCliente"
)
AND EXISTS (
    SELECT 1
    FROM "Canje" AS cp
    WHERE cp."idCliente" = c."idCliente"
)
ORDER BY c."idCliente";
