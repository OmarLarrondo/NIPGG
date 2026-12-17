-- Juegos y mantenimiento
-- Consultas 07 a 09. Verificar al menos 50 filas por consulta.

-- Q07| Máquinas fuera de servicioo en mantenimiento.Se reutiliza la consulta de Práctica 08, 02_maquinas/03.sql.
-- iii. Máquinas en mantenimiento o fuera de servicio
SELECT s."idSucursal",
       s."nombre" AS sucursal,
       m."idMaquina",
       m."estado"
FROM "Máquina" m
JOIN "SUCURSAL" s ON s."idSucursal" = m."idSucursal"
WHERE m."estado" IN ('En mantenimiento', 'Fuera de servicio')
ORDER BY s."idSucursal", m."idMaquina";

-- Q08 | Juegos más utilizados y los ingresos que genera cada uno por sucursal.
SELECT s."nombre"            AS sucursal,
       j."nombre"            AS juego,
       count(p."idPartida")  AS partidas_jugadas,
       sum(j."costo")        AS ingresos
FROM "Partida" AS p
INNER JOIN "Máquina"  AS m ON p."idMaquina"  = m."idMaquina"
INNER JOIN "Juego"    AS j ON m."idJuego"    = j."idJuego"
INNER JOIN "SUCURSAL" AS s ON m."idSucursal" = s."idSucursal"
GROUP BY s."idSucursal", s."nombre", j."idJuego", j."nombre"
ORDER BY s."nombre", partidas_jugadas DESC, j."nombre";

-- Q09| Se reutiliza la consulta de Práctica 08, 03_juegos_mantenimiento/09.sql. 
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


