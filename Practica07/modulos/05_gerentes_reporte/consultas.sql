-- iii. Gerentes que hayan nacido en noviembre.
-- Se filtra por el mes de nacimiento, independientemente del año.
-- Se ordenan por día de nacimiento y apellidos.
SELECT
    "CURP",
    "idSucursal",
    "Nombre",
    "ApellidoMaterno",
    "ApellidoPaterno",
    "RFC",
    "fechaContratación",
    "salario",
    "fechaNacimiento",
    "cédulaProfesional"
FROM "Genrente"
WHERE EXTRACT(MONTH FROM "fechaNacimiento") = 11
ORDER BY EXTRACT(DAY FROM "fechaNacimiento"),
    "ApellidoPaterno", "ApellidoMaterno", "Nombre", "CURP";
