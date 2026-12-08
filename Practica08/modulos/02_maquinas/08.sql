-- viii. Máquinas activas por sucursal
SELECT s."idSucursal",
       s."nombre" AS sucursal,
       COUNT(m."idMaquina") AS maquinas_activas
FROM "Sucursal" s
LEFT JOIN "Máquina" m
       ON m."idSucursal" = s."idSucursal"
      AND m."estado" = 'Activa'
GROUP BY s."idSucursal", s."nombre"
ORDER BY s."idSucursal";
