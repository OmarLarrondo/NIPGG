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
