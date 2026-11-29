-- v. Todas las recargas registradas.
-- Escribe aquí el SELECT y comprueba que devuelva al menos cinco filas.
-- Se ordenan por fecha y hora descendente para mostrar primero las más recientes.
SELECT 
    "idRecarga",
    "idCliente",
    "numeroTarjeta",
    "idSucursal",
    "CURP",
    "monto",
    "fecha",
    "hora",
    "métodoAbono"
FROM "RECARGA"
ORDER BY "fecha" DESC, "hora" DESC;