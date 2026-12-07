-- ix. Rendimiento de jugadores por juego
-- Se agrupa por idJuego para no mezclar juegos con el mismo nombre.
SELECT
    j."nombre",
    t."nombre" AS "tipo de juego",
    MIN(p."puntajeObtenido") AS "puntaje mínimo",
    MAX(p."puntajeObtenido") AS "puntaje máximo",
    ROUND(AVG(p."puntajeObtenido"), 2) AS "puntaje promedio"
FROM "Juego" AS j
JOIN "tipoDeJuego" AS t ON t."idTipo" = j."idTipo"
JOIN "Máquina" AS m ON m."idJuego" = j."idJuego"
JOIN "Partida" AS p ON p."idMaquina" = m."idMaquina"
GROUP BY j."idJuego", j."nombre", t."nombre"
ORDER BY AVG(p."puntajeObtenido") DESC, j."nombre";
