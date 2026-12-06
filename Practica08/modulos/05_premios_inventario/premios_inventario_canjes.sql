-- Agrega o ajusta premios, inventario y canjes. Usa las sucursales y encargados existentes. Usa las claves acordadas con el bloque de clientes.
-- Este fragmento se carga después de los datos de la práctica anterior.


-- Premios, inventario y canjes. Se carga después del bloque de clientes (clientes 801 a 810).
--
-- Datos de partida: la Práctica 07 no registró "Disponer", así que aquí se crea todo el
-- inventario. Los premios 33, 51, 64 y 94 ya traen 10, 9, 9 y 11 unidades canjeadas
-- Los canjes de cada premio se reparten en las sucursales 4, 8, 31 y 105 para probar que la
-- suma es global. Los canjes son de los clientes 801 a 805; 806 a 810 quedan sin canje.
-- Cada canje usa un encargado de la sucursal donde se registra y una hora dentro de su turno
-- (07:00 o 15:00). puntosUtilizados = puntosNecesarios * cantidadPremios.

INSERT INTO "Canje" (
    "idCanje", "idSucursal", "idCliente", "idPremio", "CURP",
    "hora", "puntosUtilizados", "cantidadPremios", "fecha"
)
VALUES
    (801,  31, 801, 104, 'REZN960513MDFJSH62', '16:00:00',  1692, 2, DATE '2026-11-03'),
    (802, 105, 802, 104, 'OMYA680518MDFHKK29', '17:07:13',  1692, 2, DATE '2026-11-04'),
    (803,   4, 803, 104, 'SGVV130314HDFGVF14', '11:14:26',  1692, 2, DATE '2026-11-05'),
    (804,   8, 804, 104, 'WQLO790417MDFWTK58', '10:21:39',  1692, 2, DATE '2026-11-06'),
    (805,  31, 805, 104, 'REZN960513MDFJSH62', '17:28:52',  1692, 2, DATE '2026-11-07'),
    (806, 105, 801, 110, 'JHBQ150313HDFKBG42', '21:35:05',  1008, 3, DATE '2026-11-08'),
    (807,   4, 802, 110, 'SGVV130314HDFGVF14', '09:42:18',  1008, 3, DATE '2026-11-09'),
    (808,   8, 803, 110, 'ABBO140714MDFFDK16', '13:49:31',  1008, 3, DATE '2026-11-10'),
    (809,  31, 804, 110, 'REZN960513MDFJSH62', '18:56:44',  1008, 3, DATE '2026-11-11'),
    (810,  31, 805, 112, 'XEYL800816HDFXLY27', '18:03:57',  2022, 3, DATE '2026-11-12'),
    (811, 105, 801, 112, 'OMYA680518MDFHKK29', '17:10:10',  2022, 3, DATE '2026-11-13'),
    (812,   4, 802, 112, 'ERZR720112HDFCRM96', '13:17:23',  2022, 3, DATE '2026-11-14'),
    (813,   8, 803, 112, 'WQLO790417MDFWTK58', '10:24:36',  1348, 2, DATE '2026-11-15'),
    (814,   8, 804, 117, 'ABBO140714MDFFDK16', '13:31:49',  1878, 3, DATE '2026-11-16'),
    (815,  31, 805, 117, 'REZN960513MDFJSH62', '18:38:02',  1878, 3, DATE '2026-11-17'),
    (816, 105, 801, 117, 'GECO050510HDFCDX55', '09:45:15',  1878, 3, DATE '2026-11-18'),
    (817,   8, 802, 124, 'ABBO140714MDFFDK16', '13:52:28',  3834, 3, DATE '2026-11-19'),
    (818,  31, 803, 124, 'XEYL800816HDFXLY27', '20:59:41',  3834, 3, DATE '2026-11-20'),
    (819, 105, 804, 124, 'GECO050510HDFCDX55', '09:06:54',  2556, 2, DATE '2026-11-21'),
    (820,   4, 805, 124, 'ERZR720112HDFCRM96', '12:13:07',  2556, 2, DATE '2026-11-22'),
    (821,   8, 801, 127, 'OKIS280812HDFWTW76', '19:20:20',  3712, 2, DATE '2026-11-23'),
    (822,  31, 802, 127, 'XEYL800816HDFXLY27', '18:27:33',  3712, 2, DATE '2026-11-24'),
    (823, 105, 803, 127, 'OMYA680518MDFHKK29', '17:34:46',  3712, 2, DATE '2026-11-25'),
    (824,   4, 804, 127, 'ERZR720112HDFCRM96', '13:41:59',  3712, 2, DATE '2026-11-26'),
    (825,   8, 805, 127, 'WQLO790417MDFWTK58', '10:48:12',  3712, 2, DATE '2026-11-27');

-- Inventario ("Disponer"): sucursales 4, 8, 31 y 105 con existencias; las demás sucursales
-- quedan sin premios para comprobar el LEFT JOIN del inciso iv. La sucursal 31 tiene un
-- premio con existencia 0 (tiene la fila, pero sin unidades).
INSERT INTO "Disponer" ("idSucursal", "idPremio", "cantidadDisponible")
VALUES
    (4, 104, 28),
    (4, 110, 43),
    (4, 112, 18),
    (4, 117, 33),
    (4, 124, 15),
    (4, 127, 11),
    (8, 104, 33),
    (8, 110, 48),
    (8, 112, 23),
    (8, 117, 38),
    (8, 124, 20),
    (8, 127, 16),
    (31, 104, 38),
    (31, 110, 53),
    (31, 112, 28),
    (31, 117, 43),
    (31, 124, 25),
    (31, 127, 0),
    (105, 104, 43),
    (105, 110, 58),
    (105, 112, 33),
    (105, 117, 48),
    (105, 124, 30),
    (105, 127, 26);