-- vii. Clientes sin canjes
SELECT c."idCliente" AS id_cliente,
       c."nombre",
       c."apellidoPaterno" AS apellido_paterno,
       c."apellidoMaterno" AS apellido_materno
FROM "Cliente" AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM "Canje" AS cp
    WHERE cp."idCliente" = c."idCliente"
)
ORDER BY c."idCliente";
