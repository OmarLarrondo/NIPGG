-- ii. Premios medios para adultos
-- En el DML base, los valores son 'Adulto' y 'Premios Medios'.

SELECT
    "nombre",
    "valorAproximado" AS "valor monetario",
    "puntosNecesarios" AS "puntos requeridos"
FROM "Premio"
WHERE "rangoEdad" = 'Adulto'
  AND "categoría" = 'Premios Medios'
ORDER BY "nombre", "valorAproximado";