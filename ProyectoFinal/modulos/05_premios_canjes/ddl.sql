-- Complemento de la Práctica 08. Se conservan Premio, Disponer y Canje,
-- sus claves y las políticas de referencias de la Práctica 06.
ALTER TABLE "Premio"
    DROP CONSTRAINT ck_premio_puntos,
    ADD CONSTRAINT ck_premio_puntos CHECK ("puntosNecesarios" >= 20),
    ADD CONSTRAINT ck_premio_categoria_puntos CHECK (
        ("categoría" = 'Premios Bajos' AND "puntosNecesarios" BETWEEN 20 AND 1000)
        OR ("categoría" = 'Premios Medios' AND "puntosNecesarios" BETWEEN 1001 AND 3999)
        OR ("categoría" = 'Premios Grandes' AND "puntosNecesarios" >= 4000)
    ),
    ADD CONSTRAINT ck_premio_rango_edad
        CHECK ("rangoEdad" IN ('Infantil', 'Juvenil', 'Adulto'));

COMMENT ON CONSTRAINT ck_premio_categoria_puntos ON "Premio" IS
'Bandas del Caso de Uso: bajos 20-1000, medios 1001-3999 y grandes desde 4000 puntos.';
-- valorAproximado se conserva por premio: el caso habla de un valor aproximado
-- del 50 %, no de una igualdad monetaria exacta para todos los artículos.
