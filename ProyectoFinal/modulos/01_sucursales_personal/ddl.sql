-- Complemento de la Práctica 08. Una gerencia por sede y por gerente.
-- Se conservan las tablas y claves del modelo de la Práctica 05.
ALTER TABLE "SUCURSAL" ADD CONSTRAINT fk_sucursal_gerencia
    FOREIGN KEY ("idSucursal") REFERENCES "Administrar" ("idSucursal")
    DEFERRABLE INITIALLY DEFERRED;
ALTER TABLE "Genrente" ADD CONSTRAINT fk_gerente_administracion
    FOREIGN KEY ("CURP") REFERENCES "Administrar" ("CURP")
    DEFERRABLE INITIALLY DEFERRED;
