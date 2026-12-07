-- Requiere las máquinas 801 a 805 de Ana, ligadas a los juegos 801 a 805.
-- Los pares cliente/tarjeta (1, 10001), (2, 10002) y (3, 10003) son del DML base.
-- Se registran tres partidas por juego con puntajes distintos.
-- No se agregan partidas a las máquinas 806 a 810 ni a la extra del juego 801.
-- El ensamblador controla la transacción del DML completo.

INSERT INTO "Partida" (
    "idCliente", "numeroTarjeta", "idMaquina", "idPartida",
    "fecha", "puntosGanados", "hora", "puntajeObtenido"
)
VALUES
    (1, 10001, 801, 801, DATE '2026-11-03', 80, '16:00:00-06', 800),
    (2, 10002, 801, 802, DATE '2026-11-04', 95, '16:10:00-06', 950),
    (3, 10003, 801, 803, DATE '2026-11-05', 90, '16:20:00-06', 900),
    (1, 10001, 802, 804, DATE '2026-11-06', 70, '17:00:00-06', 700),
    (2, 10002, 802, 805, DATE '2026-11-07', 85, '17:10:00-06', 850),
    (3, 10003, 802, 806, DATE '2026-11-08', 90, '17:20:00-06', 900),
    (1, 10001, 803, 807, DATE '2026-11-09', 60, '18:00:00-06', 600),
    (2, 10002, 803, 808, DATE '2026-11-10', 75, '18:10:00-06', 750),
    (3, 10003, 803, 809, DATE '2026-11-11', 80, '18:20:00-06', 800),
    (1, 10001, 804, 810, DATE '2026-11-12', 50, '19:00:00-06', 500),
    (2, 10002, 804, 811, DATE '2026-11-13', 65, '19:10:00-06', 650),
    (3, 10003, 804, 812, DATE '2026-11-14', 70, '19:20:00-06', 700),
    (1, 10001, 805, 813, DATE '2026-11-15', 40, '20:00:00-06', 400),
    (2, 10002, 805, 814, DATE '2026-11-16', 55, '20:10:00-06', 550),
    (3, 10003, 805, 815, DATE '2026-11-17', 60, '20:20:00-06', 600);
