-- La especialización de Empleado es disjunta. Se conservan las cuatro tablas
-- de puesto de la práctica. El candado serializa altas simultáneas de una CURP.
CREATE FUNCTION verificar_puesto_exclusivo() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    PERFORM pg_advisory_xact_lock(hashtextextended(btrim(NEW."CURP"), 42710));
    IF EXISTS (
        SELECT 1 FROM (
            SELECT "CURP", 'Genrente' AS puesto FROM "Genrente" WHERE "CURP"=NEW."CURP"
            UNION ALL SELECT "CURP", 'Cajero' FROM "Cajero" WHERE "CURP"=NEW."CURP"
            UNION ALL SELECT "CURP", 'Encargado de premios' FROM "Encargado de premios" WHERE "CURP"=NEW."CURP"
            UNION ALL SELECT "CURP", 'Técnico' FROM "Técnico" WHERE "CURP"=NEW."CURP"
        ) p WHERE p.puesto<>TG_TABLE_NAME
    ) THEN
        RAISE EXCEPTION 'La CURP ya está registrada en otro puesto' USING ERRCODE='23505';
    END IF;
    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_exclusividad_puesto BEFORE INSERT OR UPDATE OF "CURP" ON "Genrente"
FOR EACH ROW EXECUTE FUNCTION verificar_puesto_exclusivo();
CREATE TRIGGER trg_exclusividad_puesto BEFORE INSERT OR UPDATE OF "CURP" ON "Cajero"
FOR EACH ROW EXECUTE FUNCTION verificar_puesto_exclusivo();
CREATE TRIGGER trg_exclusividad_puesto BEFORE INSERT OR UPDATE OF "CURP" ON "Encargado de premios"
FOR EACH ROW EXECUTE FUNCTION verificar_puesto_exclusivo();
CREATE TRIGGER trg_exclusividad_puesto BEFORE INSERT OR UPDATE OF "CURP" ON "Técnico"
FOR EACH ROW EXECUTE FUNCTION verificar_puesto_exclusivo();
