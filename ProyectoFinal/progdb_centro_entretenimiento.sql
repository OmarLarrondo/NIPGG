-- PuellaGame. Instalar después del DDL y antes del DML.
BEGIN;

-- 01_sucursales_personal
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

-- 04_recargas_pagos
-- Alta operativa de una recarga. El DML histórico ya trae el saldo conciliado.
-- El registro y el abono se aplican juntos en la transacción de la llamada.
CREATE PROCEDURE registrar_recarga(
    p_cliente integer, p_tarjeta integer, p_sucursal integer,
    p_recarga integer, p_cajero char(18), p_monto integer,
    p_fecha date, p_hora timetz, p_metodo varchar
) LANGUAGE plpgsql AS $$
DECLARE
    tarjeta "Tarjeta"%ROWTYPE;
BEGIN
    SELECT * INTO tarjeta
    FROM "Tarjeta"
    WHERE "idCliente" = p_cliente AND "numeroTarjeta" = p_tarjeta
    FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'La tarjeta no existe' USING ERRCODE = '23503';
    END IF;
    IF tarjeta."estado" <> 'Activa' OR p_fecha NOT BETWEEN tarjeta."fechaCompra" AND CURRENT_DATE THEN
        RAISE EXCEPTION 'La tarjeta debe estar activa y la fecha dentro de su vigencia'
            USING ERRCODE = '23514';
    END IF;
    IF NOT EXISTS (
        SELECT 1 FROM "Cajero"
        WHERE "CURP" = p_cajero AND "idSucursal" = p_sucursal
    ) THEN
        RAISE EXCEPTION 'El cajero no está adscrito a la sucursal de la recarga'
            USING ERRCODE = '23514';
    END IF;

    INSERT INTO "RECARGA" (
        "idCliente", "numeroTarjeta", "idSucursal", "idRecarga",
        "CURP", "monto", "fecha", "hora", "métodoAbono"
    ) VALUES (
        p_cliente, p_tarjeta, p_sucursal, p_recarga,
        p_cajero, p_monto, p_fecha, p_hora, p_metodo
    );

    UPDATE "Tarjeta" SET "saldo" = "saldo" + p_monto
    WHERE "idCliente" = p_cliente AND "numeroTarjeta" = p_tarjeta;
END;
$$;

COMMENT ON PROCEDURE registrar_recarga(integer, integer, integer, integer, char, integer, date, timetz, varchar) IS
'Registra una recarga nueva y abona su importe a una tarjeta activa. Aplica las restricciones de RECARGA.';

-- 05_premios_canjes
-- Cada alta consume los puntos vigentes del premio y sus unidades disponibles.
-- AFTER INSERT evita descontar un INSERT ... ON CONFLICT DO NOTHING omitido.
-- Si falla cualquier validación, PostgreSQL revierte toda la sentencia.
CREATE FUNCTION aplicar_canje() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE
    puntos_disponibles integer;
    costo_unitario integer;
BEGIN
    -- La unicidad de idCliente en Tarjeta garantiza una sola fila a descontar.
    -- El bloqueo evita que dos canjes gasten simultáneamente los mismos puntos.
    SELECT "puntosAcumulados" INTO puntos_disponibles
    FROM "Tarjeta" WHERE "idCliente" = NEW."idCliente" FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'El cliente no tiene tarjeta para realizar el canje'
            USING ERRCODE = '23503';
    END IF;

    SELECT "puntosNecesarios" INTO costo_unitario
    FROM "Premio" WHERE "idPremio" = NEW."idPremio" FOR SHARE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'El premio no existe' USING ERRCODE = '23503';
    END IF;
    IF NEW."puntosUtilizados"::bigint <> costo_unitario::bigint * NEW."cantidadPremios" THEN
        RAISE EXCEPTION 'Los puntos utilizados deben ser el costo por la cantidad de premios'
            USING ERRCODE = '23514';
    END IF;
    IF puntos_disponibles < NEW."puntosUtilizados" THEN
        RAISE EXCEPTION 'El cliente no tiene puntos suficientes' USING ERRCODE = '23514';
    END IF;

    -- La actualización condicional también protege el stock ante canjes simultáneos.
    UPDATE "Disponer"
    SET "cantidadDisponible" = "cantidadDisponible" - NEW."cantidadPremios"
    WHERE "idSucursal" = NEW."idSucursal" AND "idPremio" = NEW."idPremio"
      AND "cantidadDisponible" >= NEW."cantidadPremios";
    IF NOT FOUND THEN
        RAISE EXCEPTION 'No hay suficientes existencias del premio en la sucursal'
            USING ERRCODE = '23514';
    END IF;

    UPDATE "Tarjeta"
    SET "puntosAcumulados" = "puntosAcumulados" - NEW."puntosUtilizados"
    WHERE "idCliente" = NEW."idCliente";
    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_aplicar_canje AFTER INSERT ON "Canje"
FOR EACH ROW EXECUTE FUNCTION aplicar_canje();

-- Política de historial: no editar ni borrar eventos ya registrados. Así no se
-- separa el comprobante de los puntos y unidades que se descontaron al registrarlo.
-- Se conservan las correcciones de claves propagadas por las FK ON UPDATE CASCADE:
-- esas actualizaciones llegan desde otro disparador y no cambian los importes.
CREATE FUNCTION conservar_canje() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    IF TG_OP = 'UPDATE' AND pg_trigger_depth() > 1
       AND NEW."idCanje" = OLD."idCanje"
       AND NEW."cantidadPremios" = OLD."cantidadPremios"
       AND NEW."puntosUtilizados" = OLD."puntosUtilizados"
       AND NEW."fecha" = OLD."fecha" AND NEW."hora" = OLD."hora" THEN
        RETURN NEW;
    END IF;
    RAISE EXCEPTION 'El canje es historial: no se permite modificarlo ni eliminarlo'
        USING ERRCODE = '55000';
END;
$$;

CREATE TRIGGER trg_conservar_canje BEFORE UPDATE OR DELETE ON "Canje"
FOR EACH ROW EXECUTE FUNCTION conservar_canje();

-- El procedimiento facilita el alta: calcula el importe y deja al disparador
-- comprobar puntos y stock. idCanje conserva el identificador de las prácticas.
CREATE PROCEDURE registrar_canje(
    p_id_canje integer, p_id_sucursal integer, p_id_cliente integer,
    p_id_premio integer, p_curp char(18), p_cantidad integer,
    p_fecha date, p_hora time
) LANGUAGE plpgsql AS $$
DECLARE
    costo_unitario integer;
BEGIN
    IF p_cantidad IS NULL OR p_cantidad <= 0 THEN
        RAISE EXCEPTION 'La cantidad de premios debe ser positiva' USING ERRCODE = '23514';
    END IF;
    SELECT "puntosNecesarios" INTO costo_unitario
    FROM "Premio" WHERE "idPremio" = p_id_premio FOR SHARE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'El premio no existe' USING ERRCODE = '23503';
    END IF;
    INSERT INTO "Canje" (
        "idCanje", "idSucursal", "idCliente", "idPremio", "CURP",
        "cantidadPremios", "puntosUtilizados", "fecha", "hora"
    ) VALUES (
        p_id_canje, p_id_sucursal, p_id_cliente, p_id_premio, p_curp,
        p_cantidad, (costo_unitario::bigint * p_cantidad)::integer, p_fecha, p_hora
    );
END;
$$;

COMMENT ON PROCEDURE registrar_canje(integer, integer, integer, integer, char, integer, date, time) IS
'Registra un canje calculando su costo. trg_aplicar_canje descuenta puntos y stock; los errores revierten el alta completa.';

COMMIT;
