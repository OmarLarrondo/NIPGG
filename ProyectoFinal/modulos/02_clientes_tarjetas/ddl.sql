-- Clientes y tarjetas
-- Se conservan las claves que comparten clientes, recargas, canjes y partidas.
ALTER TABLE "Tarjeta" DROP CONSTRAINT ck_tarjeta_costo,
    ADD CONSTRAINT ck_tarjeta_costo CHECK ("costoAdquisición" = 20);
COMMENT ON CONSTRAINT ck_tarjeta_costo ON "Tarjeta" IS
'El precio de emisión es de 20 pesos. La recarga inicial de 10 se registra aparte.';

-- Regla del Caso de Uso: varias partidas en la misma sucursal y fecha cuentan como una sola visita.
-- La PK incluye idVisita, así que por sí sola no impide dos visitas de una tarjeta en una sucursal el mismo día.
ALTER TABLE "VISITA" ADD CONSTRAINT uq_visita_dia
    UNIQUE ("idCliente", "numeroTarjeta", "idSucursal", "fecha");

-- Apoya los conteos mensuales de visitas (consultas Q05 y Q06).
CREATE INDEX idx_visita_fecha ON "VISITA" ("fecha");

COMMENT ON CONSTRAINT uq_visita_dia ON "VISITA" IS
'Una tarjeta registra a lo más una visita por sucursal y día: UNIQUE (idCliente, numeroTarjeta, idSucursal, fecha).';
COMMENT ON INDEX idx_visita_fecha IS
'Acelera las agregaciones de visitas por mes y por periodo.';
