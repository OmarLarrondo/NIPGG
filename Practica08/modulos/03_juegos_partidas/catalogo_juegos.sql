-- Juegos y partidas. Se carga después del DML base y antes de maquinas.sql.
-- Ana puede usar los idJuego 801 a 810 para las máquinas del mismo número.
-- Los juegos 801 a 805 tendrán partidas; 806 a 810 quedarán sin partidas.

INSERT INTO "tipoDeJuego" (
    "idTipo", "reglaPuntuacion", "condicion", "nombre"
)
VALUES
    (801, 'Se suman aciertos al seguir el ritmo de la canción.',
     'Completar la canción antes de agotar la barra de energía.', 'Ritmo'),
    (802, 'Se suman puntos por posición y tiempo de llegada.',
     'Terminar la carrera dentro del tiempo permitido.', 'Velocidad'),
    (803, 'Se suman puntos por cada enceste realizado.',
     'Conseguir encestes antes de que termine el tiempo.', 'Destreza');

-- Hay empates en 25 y 30 pesos, además de juegos de exactamente 30 pesos.
-- 805 y 809 superan el límite; 810 tiene otro tipo aunque cuesta 20 pesos.
INSERT INTO "Juego" ("idJuego", "costo", "nombre", "idTipo")
VALUES
    (801, 20, 'Pump It Up', 801),
    (802, 25, 'Dance Dance Revolution', 801),
    (803, 30, 'Mario Kart Arcade', 802),
    (804, 25, 'Initial D Arcade', 802),
    (805, 35, 'Wangan Midnight', 802),
    (806, 30, 'Taiko no Tatsujin', 801),
    (807, 25, 'DANCE aROUND', 801),
    (808, 30, 'Asphalt 9 Arcade', 802),
    (809, 40, 'Sound Voltex', 801),
    (810, 20, 'Basketball Pro', 803);
