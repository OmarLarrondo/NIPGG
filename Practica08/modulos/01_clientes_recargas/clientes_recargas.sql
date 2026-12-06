-- Datos sintéticos de los clientes 801 a 810. El bloque de premios
-- registra los canjes para 801 a 805. Los clientes 806 a 810 quedan sin canje.
INSERT INTO "Cliente" (
    "idCliente", "fechaNacimiento", "nombre", "apellidoPaterno",
    "apellidoMaterno", "sexo"
)
VALUES
    (801, DATE '1990-03-12', 'Lucía', 'Ríos', 'Solís', 'Femenino'),
    (802, DATE '1988-07-04', 'Mateo', 'Luna', 'Díaz', 'Masculino'),
    (803, DATE '1995-01-18', 'Inés', 'Paz', 'Vega', 'Femenino'),
    (804, DATE '1992-06-23', 'Bruno', 'Cruz', 'Pardo', 'Masculino'),
    (805, DATE '1997-12-09', 'Elena', 'Mora', 'León', 'Femenino'),
    (806, DATE '1994-08-14', 'Pablo', 'Reyes', 'Nava', 'Masculino'),
    (807, DATE '1999-10-05', 'Clara', 'Soto', 'Peña', 'Femenino'),
    (808, DATE '1989-11-28', 'Julián', 'Lara', 'Ruiz', 'Masculino'),
    (809, DATE '2000-02-16', 'Marta', 'Gil', 'Rojas', 'Femenino'),
    (810, DATE '1996-04-22', 'Hugo', 'Ortiz', 'Ramos', 'Masculino');

-- Los cajeros ya existen en el DML de la Práctica 07.
INSERT INTO "Tarjeta" (
    "idCliente", "numeroTarjeta", "CURP", "costoAdquisición",
    "fechaCompra", "saldo", "estado", "puntosAcumulados"
)
VALUES
    (801, 10801, 'SKIU810511HDFCYR13', 25, DATE '2026-10-25', 425, 'Activa', 30000),
    (802, 10802, 'TEMI330217HDFXXV05', 25, DATE '2026-10-25', 180, 'Activa', 30000),
    (803, 10803, 'FGYT180412HDFRPW26', 25, DATE '2026-10-25', 250, 'Activa', 30000),
    (804, 10804, 'SKIU810511HDFCYR13', 25, DATE '2026-10-25', 90, 'Activa', 30000),
    (805, 10805, 'TEMI330217HDFXXV05', 25, DATE '2026-10-25', 120, 'Activa', 30000),
    (806, 10806, 'SKIU810511HDFCYR13', 25, DATE '2026-10-25', 60, 'Activa', 0),
    (807, 10807, 'TEMI330217HDFXXV05', 25, DATE '2026-10-25', 0, 'Activa', 0),
    (808, 10808, 'SKIU810511HDFCYR13', 25, DATE '2026-10-25', 0, 'Activa', 0),
    (809, 10809, 'TEMI330217HDFXXV05', 25, DATE '2026-10-25', 0, 'Activa', 0),
    (810, 10810, 'SKIU810511HDFCYR13', 25, DATE '2026-10-25', 0, 'Activa', 0);

-- 801 tiene varias recargas. Las fechas de octubre y diciembre
-- quedan fuera del total de noviembre. 806 tiene recarga y queda sin canje.
INSERT INTO "RECARGA" (
    "idCliente", "numeroTarjeta", "idSucursal", "idRecarga", "CURP",
    "monto", "fecha", "hora", "métodoAbono"
)
VALUES
    (801, 10801,  4, 801, 'SKIU810511HDFCYR13',  75, DATE '2026-10-31', '10:00:00-06', 'Efectivo'),
    (801, 10801,  4, 802, 'SKIU810511HDFCYR13', 150, DATE '2026-11-01', '10:15:00-06', 'Efectivo'),
    (801, 10801,  4, 803, 'SKIU810511HDFCYR13',  80, DATE '2026-11-30', '11:30:00-06', 'Efectivo'),
    (801, 10801,  4, 804, 'SKIU810511HDFCYR13', 120, DATE '2026-12-01', '11:45:00-06', 'Efectivo'),
    (802, 10802, 34, 805, 'TEMI330217HDFXXV05', 180, DATE '2026-11-05', '10:00:00-06', 'Efectivo'),
    (803, 10803, 36, 806, 'FGYT180412HDFRPW26', 250, DATE '2026-11-12', '10:00:00-06', 'Efectivo'),
    (804, 10804,  4, 807, 'SKIU810511HDFCYR13',  90, DATE '2026-11-18', '10:00:00-06', 'Efectivo'),
    (805, 10805, 34, 808, 'TEMI330217HDFXXV05', 120, DATE '2026-11-25', '10:00:00-06', 'Efectivo'),
    (806, 10806,  4, 809, 'SKIU810511HDFCYR13',  60, DATE '2026-11-26', '10:00:00-06', 'Efectivo');
