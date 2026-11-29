# Borrador del README de entrega

## Archivos de la práctica

A continuación se describe la función de cada archivo incluido en la entrega del equipo:

*   **DDL.sql**: Contiene el Lenguaje de Definición de Datos de la Práctica 06. Incluye la creación de todas las tablas, dominios, llaves primarias, llaves foráneas y políticas de integridad del Centro de Entretenimiento Familiar.
*   **DML.sql**: Contiene el Lenguaje de Manipulación de Datos. Incluye las sentencias `INSERT` para poblar las tablas de la base de datos con al menos 150 registros cada una. Los datos fueron generados utilizando la herramienta **Mockaroo**, respetando las restricciones de integridad y las llaves compartidas.
*   **Query.sql**: Contiene las 5 consultas básicas solicitadas en la práctica.
*   **Práctica07.pdf** (Reporte): Documento que detalla el proceso de generación de datos con Mockaroo, la configuración de los campos, fórmulas y listas utilizadas, así como la justificación de cómo se respetaron las restricciones del DDL.


## Ejecución

Para garantizar la integridad referencial de la base de datos, los scripts deben ejecutarse en el siguiente orden estricto:

1.  **Creación de la estructura:**
    *   Ejecutar `DDL.sql` en una base de datos PostgreSQL vacía.
2.  **Carga de datos (DML):** 
    *   Ejecutar los scripts de población en el siguiente orden para respetar las llaves foráneas:
        1.  `SUCURSAL` 
        2.  `Cajero`, `Encargado de premios` y `Gerente`
        3.  `Cliente` 
        4.  `Premio` 
        5.  `Tarjeta` (requiere Cliente y Cajero)
        6.  `Canje` y `Disponer` (requieren Sucursal, Cliente, Premio y Encargado)
        7.  `RECARGA` (requiere Tarjeta, Sucursal y Cajero)
3.  **Comprobaciones del equipo:**
    *   Verificar que cada tabla poblada cuente con al menos 150 registros (usando `SELECT COUNT(*) FROM "NombreTabla";`).
    *   Ejecutar `Query.sql` y comprobar que cada consulta devuelva al menos 5 filas.
    *   Validar que no existan errores de llaves foráneas.