-- i. Clientes cuyo nombre empiece con R.
SELECT "idCliente", "fechaNacimiento", "nombre", "apellidoMaterno",
       "apellidoPaterno", "sexo"
FROM "Cliente"
WHERE "nombre" LIKE 'R%'
ORDER BY "idCliente";
