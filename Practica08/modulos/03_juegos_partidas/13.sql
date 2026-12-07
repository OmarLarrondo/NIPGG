-- xiii. Juegos activos sin partidas
-- Un juego está activo si tiene al menos una máquina activa.
-- Se buscan partidas en todas sus máquinas, cualquiera que sea su estado.
SELECT
    j."nombre",
    t."nombre" AS "tipo de juego",
    j."costo"
FROM "Juego" AS j
JOIN "tipoDeJuego" AS t ON t."idTipo" = j."idTipo"
WHERE EXISTS (
    SELECT 1
    FROM "Máquina" AS m
    WHERE m."idJuego" = j."idJuego"
      AND m."estado" = 'Activa'
)
AND NOT EXISTS (
    SELECT 1
    FROM "Máquina" AS m
    JOIN "Partida" AS p ON p."idMaquina" = m."idMaquina"
    WHERE m."idJuego" = j."idJuego"
)
ORDER BY j."nombre";
