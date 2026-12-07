-- xii. Empleados con salario superior al promedio
SELECT e.puesto, e.curp, e.nombre, e.apellido_paterno, e.apellido_materno, e.rfc, e.salario
FROM (
    SELECT
        'Gerente' AS puesto,
        "CURP" AS curp,
        "Nombre" AS nombre,
        "ApellidoPaterno" AS apellido_paterno,
        "ApellidoMaterno" AS apellido_materno,
        "RFC" AS rfc,
        "salario" AS salario
    FROM "Genrente"
    UNION ALL
    SELECT 
        'Cajero', 
        "CURP", 
        "Nombre", 
        "ApellidoPaterno", 
        "ApellidoMaterno", 
        "RFC", 
        "salario"
    FROM "Cajero"
    UNION ALL
    SELECT 
        'Encargado de premios', 
        "CURP", 
        "Nombre", 
        "ApellidoPaterno", 
        "ApellidoMaterno", 
        "RFC", 
        "salario"
    FROM "Encargado de premios"
    UNION ALL
    SELECT 
        'Técnico', 
        "CURP", 
        "Nombre", 
        "ApellidoPaterno", 
        "ApellidoMaterno", 
        "RFC", 
        "salario"
    FROM "Técnico"
) AS e
WHERE e.salario > (
    SELECT AVG(todos.salario)
    FROM (
        SELECT "salario" AS salario
        FROM "Genrente"
        UNION ALL
        SELECT "salario"
        FROM "Cajero"
        UNION ALL
        SELECT "salario"
        FROM "Encargado de premios"
        UNION ALL
        SELECT "salario"
        FROM "Técnico"
    ) AS todos
)
ORDER BY e.salario DESC;







