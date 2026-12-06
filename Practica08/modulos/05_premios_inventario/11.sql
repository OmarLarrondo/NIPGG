-- xi. Premios con al menos diez unidades canjeadas
-- Se agrupa por idPremio porque varios premios distintos comparten nombre.
SELECT
    p."nombre",
    p."categoría",
    SUM(c."cantidadPremios") AS "unidades canjeadas"
FROM "Canje" AS c
JOIN "Premio" AS p ON p."idPremio" = c."idPremio"
GROUP BY p."idPremio", p."nombre", p."categoría"
HAVING SUM(c."cantidadPremios") >= 10
ORDER BY "unidades canjeadas" DESC, p."nombre";