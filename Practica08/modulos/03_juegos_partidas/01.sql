-- i. Juegos de ritmo y velocidad hasta 30 pesos
SELECT
    j."nombre",
    t."nombre" AS "tipo de juego",
    j."costo"
FROM "Juego" AS j
JOIN "tipoDeJuego" AS t ON t."idTipo" = j."idTipo"
WHERE t."nombre" IN ('Ritmo', 'Velocidad')
  AND j."costo" <= 30
ORDER BY j."costo", j."nombre";
