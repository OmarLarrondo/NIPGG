-- iii. Máquinas en mantenimiento o fuera de servicio
SELECT s."idSucursal",
       s."nombre" AS sucursal,
       m."idMaquina",
       m."estado"
FROM "Máquina" m
JOIN "SUCURSAL" s ON s."idSucursal" = m."idSucursal"
WHERE m."estado" IN ('En mantenimiento', 'Fuera de servicio')
ORDER BY s."idSucursal", m."idMaquina";
