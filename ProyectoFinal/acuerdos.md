# PuellaGame · Acuerdos entre módulos

## 10 de diciembre de 2026 · Omar (integrante 1) · Sucursales y personal

La base compartida son el [E–R](mer_centro_entretenimiento.drawio) y el [modelo relacional](mr_centro_entretenimiento.drawio) de la Práctica 05. Para probar mi módulo usé el DDL y el poblamiento de la entrega definitiva de la Práctica 08, que retoma el trabajo de las prácticas anteriores.

Mi módulo conserva `SUCURSAL`, `HORARIO_SUCURSAL`, `Administrar` y las tablas de personal por puesto del relacional de la Práctica 05. En `Administrar`, la CURP del gerente y el identificador de sucursal determinan la asignación en ambos sentidos. Dos referencias diferidas validan que cada sucursal tenga un gerente y cada gerente administre una sucursal. La adscripción laboral se conserva por separado. Los disparadores del módulo comprueban que la misma CURP corresponda a un solo puesto.

Completé la carga de gerencias, horarios, contactos y certificaciones que faltaba en esa base. Q02 y Q03 retoman las consultas de personal de la Práctica 08, y Q01 completa el análisis de distribución geográfica. Los dos modelos compartidos ya incluyen los horarios, la adscripción, la gerencia uno a uno y los cuatro puestos. Las salidas CSV y el [registro de pruebas](modulos/01_sucursales_personal/evidencias/validacion.json) se refieren a ese mismo esquema.

## Referencias para el equipo

| Referencia | Esquema base |
| --- | --- |
| Sucursal | `"SUCURSAL"("idSucursal" integer)`. Es la clave usada en las visitas, máquinas, recargas, inventarios y canjes de las prácticas. |
| Personal | `"Genrente"`, `"Cajero"`, `"Encargado de premios"` y `"Técnico"`, cada tabla con `"CURP" char(18)`. Los módulos que referencian personal pueden conservar las claves de la práctica. |
| Adscripción y gerencia | `"idSucursal"` en cada tabla de puesto identifica la adscripción laboral. `"Administrar"` identifica la sucursal a cargo del gerente. |

Antes de integrar el proyecto, el equipo debe cotejar la regla del caso sobre una tarjeta activa por cliente con la clave y la unicidad que usa el DDL de las prácticas.


## 13 de diciembre de 2026 · Yahir (integrante 2) · Clientes y tarjetas

Mi módulo conserva `"Cliente"`, `"correoElectrónico"`, `"teléfono"`, `"Tarjeta"` y `"VISITA"` del relacional de la Práctica 05. Para probarlo usé el DDL y el poblamiento de la Práctica 08, después el módulo 1 y al final mis archivos.

No modifiqué `"Cliente"` ni `"Tarjeta"`, porque otros módulos las referencian. Solo agregué a `"VISITA"` la restricción `uq_visita_dia` sobre (`idCliente`, `numeroTarjeta`, `idSucursal`, `fecha`), para que varias partidas en la misma sucursal y fecha cuenten como una visita, y el índice `idx_visita_fecha`. Completé la carga de correos, teléfonos y visitas de clientes. Q04 usa `"Cajero"` en solo lectura para obtener la sucursal de venta de cada tarjeta.

**Sobre la regla de una tarjeta activa por cliente.** El DDL tiene PK (`idCliente`, `numeroTarjeta`) y además `UNIQUE (idCliente)`. Con eso cada cliente tiene una sola tarjeta en total, no una sola activa. Cambiarlo afectaría a recargas, partidas, visitas y canjes, que referencian (`idCliente`, `numeroTarjeta`).

**Puntos y visitas (pendiente de decidir).** Cargué las visitas de forma independiente de `"Partida"`: una visita es tarjeta, sucursal y fecha. La categoría VIP no se guarda; se deriva en Q05 (10 o más visitas en un mes dan VIP el mes siguiente). No agregué columnas de puntos ni de VIP.

**Desviaciones del caso en los datos que conservé:**
- El estado de la tarjeta toma los valores Activa, Inactiva y Suspendida.
- El sexo conserva los valores de Mockaroo.
- El costo de adquisición no es fijo en $20.

| Referencia | Esquema base |
| --- | --- |
| Cliente | `"Cliente"("idCliente" integer)`. Los módulos de recargas y canjes la referencian con `"idCliente"`. |
| Tarjeta | PK (`"idCliente"` integer, `"numeroTarjeta"` integer), con `UNIQUE ("idCliente")`. Recargas y partidas la referencian con esa pareja. |
| Visita | `"VISITA"` (`"idCliente"`, `"numeroTarjeta"`, `"idSucursal"`, `"idVisita"`, `"fecha"`), con un registro por tarjeta, sucursal y día. |
