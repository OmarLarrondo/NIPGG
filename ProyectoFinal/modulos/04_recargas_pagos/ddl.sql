-- Complemento de la Práctica 08.
-- Módulo 04 | Recargas y pagos.

-- 1. El monto debe ser positivo y múltiplo de 10.
ALTER TABLE "RECARGA"
    DROP CONSTRAINT ck_recarga_monto,
    ADD CONSTRAINT ck_recarga_monto
        CHECK ("monto" > 0 AND "monto" % 10 = 0);

-- 2. El método de abono debe corresponder a una de las
-- opciones establecidas en el Caso de Uso.
ALTER TABLE "RECARGA"
    DROP CONSTRAINT ck_recarga_metodo,
    ADD CONSTRAINT ck_recarga_metodo
        CHECK ("métodoAbono" IN (
            'Efectivo',
            'Tarjeta de crédito o débito',
            'PayPal'
        ));
