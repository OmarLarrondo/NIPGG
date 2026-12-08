SELECT s."idSucursal",
       s."nombre" AS sucursal,
       COUNT(*) AS maquinas_activas
FROM "SUCURSAL" s
JOIN "Máquina" m ON m."idSucursal" = s."idSucursal"
WHERE m."estado" = 'Activa'
GROUP BY s."idSucursal", s."nombre"
ORDER BY s."idSucursal";