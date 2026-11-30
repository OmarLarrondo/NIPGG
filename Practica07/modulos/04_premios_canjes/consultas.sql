-- ii. Canjes posteriores al 1 de octubre de 2026 y anteriores al 3 de noviembre de 2026.
SELECT *
FROM "Canje"
WHERE "fecha" > '2026-10-01' AND "fecha" < '2026-11-03'
ORDER BY "fecha";

-- iv. Premios juveniles que requieran más de 2000 puntos.
SELECT *
FROM "Premio"
WHERE "rangoEdad" = 'Juvenil' AND "puntosNecesarios" > 2000
ORDER BY "puntosNecesarios" DESC;
