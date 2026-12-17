-- Juegos y mantenimiento
-- Crear las tablas y restricciones a cargo del módulo.
-- Registrar las dependencias entre módulos en acuerdos.md.
-- Complemento de la Práctica 08. Juego y mantenimiento.
-- Se conservan las tablas y restricciones de la Práctica 05.

-- El catálogo solo admite los 4 tipos de juego del sistema
ALTER TABLE "tipoDeJuego"
    ADD CONSTRAINT ck_tipo_juego_id_rango
    CHECK ("idTipo" BETWEEN 801 AND 804);

-- El costo de un juego debe ser múltiplo de 10
ALTER TABLE "Juego"
    ADD CONSTRAINT ck_juego_costo_multiplo
    CHECK ("costo" % 10 = 0);

    -- Dominios posibles para estado de máquina y tipo de mantenimiento
ALTER TABLE "Máquina"
    ADD CONSTRAINT ck_maquina_estado_valores
    CHECK ("estado" IN ('Activa', 'En mantenimiento', 'Fuera de servicio'));

ALTER TABLE "Mantenimiento"
    ADD CONSTRAINT ck_mantenimiento_tipo_valores
    CHECK ("tipoMantenimiento" IN ('Preventivo', 'Correctivo'));