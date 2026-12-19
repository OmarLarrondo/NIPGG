-- PuellaGame. Esquema autónomo para una base PostgreSQL vacía.

-- Práctica 06 | Equipo ÑIPGG | PostgreSQL 18
-- Ejecutar en base vacía: psql -X -v ON_ERROR_STOP=1 -f SQL/DDL.sql
-- Conserva la estructura de práctica 05 y aplica ALTER TABLE.
BEGIN;

-- Práctica 05 · Equipo ÑIPGG
-- PostgreSQL 18. Ejecutar en una base vacía.
-- Restricciones mediante ALTER TABLE; ensamblado autónomo.


-- FUENTE: modulos/01_clientes_contactos/tablas.sql
-- Práctica 05 | Clientes y contactos
-- Responsable: Miguel
-- Fuente de estructura: Practica04/Diagramas/RelacionalÑIPGG.drawio.
-- Se conservan nombres, columnas y llaves del diagrama relacional entregado.
-- Los contactos de personal apuntan directamente a cada puesto (criterio de Diego).
-- Las comillas conservan mayúsculas, acentos y espacios del modelo.
-- Todas las restricciones se agregan por separado mediante ALTER TABLE.

CREATE TABLE "Cliente" (
    "idCliente" integer,
    "fechaNacimiento" date,
    "nombre" varchar(50),
    "apellidoMaterno" varchar(50),
    "apellidoPaterno" varchar(50),
    "sexo" varchar(50)
);

CREATE TABLE "correoElectrónico" (
    "idCliente" integer,
    "correoElectrónico" varchar(100)
);

CREATE TABLE "teléfono" (
    "idCliente" integer,
    "teléfono" char(10)
);

CREATE TABLE "Tarjeta" (
    "idCliente" integer,
    "numeroTarjeta" integer,
    "CURP" char(18),
    "costoAdquisición" integer,
    "fechaCompra" date,
    "saldo" integer,
    "estado" varchar(50),
    "puntosAcumulados" integer
);

CREATE TABLE "Partida" (
    "idCliente" integer,
    "numeroTarjeta" integer,
    "idMaquina" integer,
    "idPartida" integer,
    "fecha" date,
    "puntosGanados" integer,
    "hora" timetz,
    "puntajeObtenido" integer
);

CREATE TABLE "CorreoElectrónicoGerente" (
    "CURP" char(18),
    "correoGerente" varchar(50)
);

CREATE TABLE "TeléfonoGerente" (
    "CURP" char(18),
    "telefonoGerente" char(10)
);

CREATE TABLE "CorreoElectrónicoCajero" (
    "CURP" char(18),
    "correoCajero" varchar(50)
);

CREATE TABLE "TeléfonoCajero" (
    "CURP" char(18),
    "telefonoCajero" char(10)
);

CREATE TABLE "CorreoElectrónicoEncargado" (
    "CURP" char(18),
    "correoEncargado" varchar(50)
);

CREATE TABLE "TeléfonoEncargado" (
    "CURP" char(18),
    "telefonoEncargado" char(10)
);

CREATE TABLE "CorreoElectrónicoTécnico" (
    "CURP" char(18),
    "correoTécnico" varchar(50)
);

-- El diagrama rotula "TeléfonoTécnivo" con v; se conserva el nombre literal.
CREATE TABLE "TeléfonoTécnivo" (
    "CURP" char(18),
    "telefonoTécnico" char(10)
);


-- FUENTE: modulos/02_juegos_maquinas_tecnicos/tablas.sql
-- Práctica 05 | Juegos, máquinas y técnicos
-- Estructura literal de Diagramas/RelacionalÑIPGG.drawio.
-- Las restricciones se agregan mediante ALTER TABLE.

CREATE TABLE "tipoDeJuego" (
    "idTipo" integer,
    "reglaPuntuacion" text,
    "condicion" text,
    "nombre" varchar(50)
);

CREATE TABLE "Juego" (
    "idJuego" integer,
    "costo" integer,
    "nombre" varchar(50),
    "idTipo" integer
);

CREATE TABLE "Máquina" (
    "idMaquina" integer,
    "estado" varchar(50),
    "idJuego" integer,
    "idSucursal" integer
);

CREATE TABLE "Mantenimiento" (
    "idMaquina" integer,
    "idMantenimiento" integer,
    "fecha" date,
    "descripcionProblema" text,
    "tipoMantenimiento" varchar(50),
    "CURP" char(18)
);

CREATE TABLE "Técnico" (
    "CURP" char(18),
    "idSucursal" integer,
    "Nombre" varchar(100),
    "ApellidoMaterno" varchar(100),
    "ApellidoPaterno" varchar(100),
    "RFC" char(13),
    "fechaContratación" date,
    "salario" numeric(10,2),
    "fechaNacimiento" date,
    "áreaEspecialidad" varchar(100)
);

CREATE TABLE "Certificaciones" (
    "CURP" char(18),
    "Certificaciones" varchar(80)
);


-- FUENTE: modulos/03_premios_canjes/tablas.sql
-- Práctica 05 | Omar | Modelo: Practica04.drawio.xml proporcionado.
-- Restricciones separadas mediante ALTER TABLE.

CREATE TABLE "Premio" (
    "idPremio" integer,
    "valorAproximado" integer,
    "puntosNecesarios" integer,
    "nombre" varchar(50),
    "categoría" varchar(50),
    "rangoEdad" varchar(50)
);

CREATE TABLE "Canje" (
    "idCanje" integer,
    "idSucursal" integer,
    "idCliente" integer,
    "idPremio" integer,
    "CURP" char(18),
    "hora" time,
    "puntosUtilizados" integer,
    "cantidadPremios" integer,
    "fecha" date
);

CREATE TABLE "Disponer" (
    "idSucursal" integer,
    "idPremio" integer,
    "cantidadDisponible" integer
);


-- FUENTE: modulos/04_sucursales_operaciones/tablas.sql
-- Práctica 05 | Sucursales y operaciones
-- Responsable: Yahir
-- Tablas asignadas: Sucursal, HorarioSucursal, Visita, Recarga
-- Definir únicamente las tablas, columnas y tipos mediante CREATE TABLE. Las restricciones se escriben en los otros archivos mediante ALTER TABLE.
-- Las comillas conservan mayúsculas, acentos y espacios del modelo.
-- Conserve los nombres en mayúsculas, acentos y espacios del modelo.

CREATE TABLE "SUCURSAL" (
    "idSucursal" integer,
    "nombre" varchar(50),
    "teléfono" char(10),
    "calle" varchar(100),
    "númeroExterior" integer,
    "númeroInterior" integer,
    "colonia" varchar(50),
    "estado" varchar(50)
);

CREATE TABLE "HORARIO_SUCURSAL" (
    "idSucursal" integer,
    "horario" varchar(50)
);

CREATE TABLE "VISITA" (
    "idCliente" integer,
    "numeroTarjeta" integer,
    "idSucursal" integer,
    "idVisita" integer,
    "fecha" date
);

CREATE TABLE "RECARGA" (
    "idCliente" integer,
    "numeroTarjeta" integer,
    "idSucursal" integer,
    "idRecarga" integer,
    "CURP" char(18),
    "monto" integer,
    "fecha" date,
    "hora" timetz,
    "métodoAbono" varchar(50)
);


-- FUENTE: modulos/05_personal_administracion/tablas.sql
-- Práctica 05 | Personal y administración
-- Responsable: Diego
-- Tablas: "Genrente", "Cajero", "Encargado de premios", "Administrar"
-- Definir únicamente las tablas, columnas y tipos mediante CREATE TABLE. Las restricciones se escriben en los otros archivos mediante ALTER TABLE.

-- 1. "Genrente"
CREATE TABLE "Genrente" (
    "CURP" CHAR(18),
    "idSucursal" INT,
    "Nombre" VARCHAR(100),
    "ApellidoMaterno" VARCHAR(100),
    "ApellidoPaterno" VARCHAR(100),
    "RFC" CHAR(13),
    "fechaContratación" DATE,
    "salario" NUMERIC(10,2),
    "fechaNacimiento" DATE,
    "cédulaProfesional" VARCHAR(8)
);

-- 2. "Cajero"
CREATE TABLE "Cajero" (
    "CURP" CHAR(18),
    "idSucursal" INT,
    "Nombre" VARCHAR(100),
    "ApellidoMaterno" VARCHAR(100),
    "ApellidoPaterno" VARCHAR(100),
    "RFC" CHAR(13),
    "fechaContratación" DATE,
    "salario" NUMERIC(10,2),
    "fechaNacimiento" DATE,
    "horarioTrabajo" TIME
);

-- 3. "Encargado de premios"
CREATE TABLE "Encargado de premios" (
    "CURP" CHAR(18),
    "idSucursal" INT,
    "Nombre" VARCHAR(100),
    "ApellidoMaterno" VARCHAR(100),
    "ApellidoPaterno" VARCHAR(100),
    "RFC" CHAR(13),
    "fechaContratación" DATE,
    "salario" NUMERIC(10,2),
    "fechaNacimiento" DATE,
    "horarioTrabajo" TIME
);

-- 4. "Administrar"
CREATE TABLE "Administrar" (
    "CURP" CHAR(18),
    "idSucursal" INT
);


-- FUENTE: modulos/01_clientes_contactos/dominios.sql
-- Práctica 05 | Clientes y contactos
-- Responsable: Miguel
-- Ejecutar después de tablas.sql. Todas las columnas son obligatorias.
-- No se fijan valores predeterminados ni catálogos ausentes del informe.

ALTER TABLE "Cliente"
    ALTER COLUMN "idCliente" SET NOT NULL,
    ALTER COLUMN "fechaNacimiento" SET NOT NULL,
    ALTER COLUMN "nombre" SET NOT NULL,
    ALTER COLUMN "apellidoMaterno" SET NOT NULL,
    ALTER COLUMN "apellidoPaterno" SET NOT NULL,
    ALTER COLUMN "sexo" SET NOT NULL,
    ADD CONSTRAINT ck_cliente_id CHECK ("idCliente" > 0),
    ADD CONSTRAINT ck_cliente_nacimiento
        CHECK (isfinite("fechaNacimiento") AND "fechaNacimiento" <= CURRENT_DATE),
    ADD CONSTRAINT ck_cliente_nombre CHECK ("nombre" ~ '[^[:space:]]'),
    ADD CONSTRAINT ck_cliente_apellido_materno CHECK ("apellidoMaterno" ~ '[^[:space:]]'),
    ADD CONSTRAINT ck_cliente_apellido_paterno CHECK ("apellidoPaterno" ~ '[^[:space:]]'),
    ADD CONSTRAINT ck_cliente_sexo CHECK ("sexo" ~ '[^[:space:]]');

-- Comprobación básica de correo: un @, partes no vacías y sin espacios.
-- No verifica la existencia del buzón ni toda la sintaxis de correo.
ALTER TABLE "correoElectrónico"
    ALTER COLUMN "idCliente" SET NOT NULL,
    ALTER COLUMN "correoElectrónico" SET NOT NULL,
    ADD CONSTRAINT ck_correo_cliente_id CHECK ("idCliente" > 0),
    ADD CONSTRAINT ck_correo_cliente_direccion
        CHECK ("correoElectrónico" ~ '^[^[:space:]@]+@[^[:space:]@]+$');

ALTER TABLE "teléfono"
    ALTER COLUMN "idCliente" SET NOT NULL,
    ALTER COLUMN "teléfono" SET NOT NULL,
    ADD CONSTRAINT ck_telefono_cliente_id CHECK ("idCliente" > 0),
    ADD CONSTRAINT ck_telefono_cliente_numero CHECK ("teléfono" ~ '^[0-9]{10}$');

ALTER TABLE "Tarjeta"
    ALTER COLUMN "idCliente" SET NOT NULL,
    ALTER COLUMN "numeroTarjeta" SET NOT NULL,
    ALTER COLUMN "costoAdquisición" SET NOT NULL,
    ALTER COLUMN "fechaCompra" SET NOT NULL,
    ALTER COLUMN "saldo" SET NOT NULL,
    ALTER COLUMN "estado" SET NOT NULL,
    ALTER COLUMN "puntosAcumulados" SET NOT NULL,
    ALTER COLUMN "CURP" SET NOT NULL,
    ADD CONSTRAINT ck_tarjeta_cliente CHECK ("idCliente" > 0),
    ADD CONSTRAINT ck_tarjeta_numero CHECK ("numeroTarjeta" > 0),
    ADD CONSTRAINT ck_tarjeta_costo CHECK ("costoAdquisición" >= 0),
    ADD CONSTRAINT ck_tarjeta_fecha_compra CHECK (isfinite("fechaCompra")),
    ADD CONSTRAINT ck_tarjeta_saldo CHECK ("saldo" >= 0),
    ADD CONSTRAINT ck_tarjeta_estado CHECK ("estado" ~ '[^[:space:]]'),
    ADD CONSTRAINT ck_tarjeta_puntos CHECK ("puntosAcumulados" >= 0);

ALTER TABLE "Partida"
    ALTER COLUMN "idCliente" SET NOT NULL,
    ALTER COLUMN "numeroTarjeta" SET NOT NULL,
    ALTER COLUMN "idMaquina" SET NOT NULL,
    ALTER COLUMN "idPartida" SET NOT NULL,
    ALTER COLUMN "fecha" SET NOT NULL,
    ALTER COLUMN "hora" SET NOT NULL,
    ALTER COLUMN "puntosGanados" SET NOT NULL,
    ALTER COLUMN "puntajeObtenido" SET NOT NULL,
    ADD CONSTRAINT ck_partida_cliente CHECK ("idCliente" > 0),
    ADD CONSTRAINT ck_partida_numero_tarjeta CHECK ("numeroTarjeta" > 0),
    ADD CONSTRAINT ck_partida_maquina CHECK ("idMaquina" > 0),
    ADD CONSTRAINT ck_partida_id CHECK ("idPartida" > 0),
    ADD CONSTRAINT ck_partida_fecha CHECK (isfinite("fecha")),
    ADD CONSTRAINT ck_partida_puntos CHECK ("puntosGanados" >= 0),
    ADD CONSTRAINT ck_partida_puntaje CHECK ("puntajeObtenido" >= 0);

-- Cada CURP debe existir en el puesto correspondiente; el dominio se hereda por FK.
ALTER TABLE "CorreoElectrónicoGerente"
    ALTER COLUMN "CURP" SET NOT NULL,
    ALTER COLUMN "correoGerente" SET NOT NULL,
    ADD CONSTRAINT ck_correo_gerente_formato
        CHECK ("correoGerente" ~ '^[^[:space:]@]+@[^[:space:]@]+$');

ALTER TABLE "TeléfonoGerente"
    ALTER COLUMN "CURP" SET NOT NULL,
    ALTER COLUMN "telefonoGerente" SET NOT NULL,
    ADD CONSTRAINT ck_telefono_gerente_formato
        CHECK ("telefonoGerente" ~ '^[0-9]{10}$');

ALTER TABLE "CorreoElectrónicoCajero"
    ALTER COLUMN "CURP" SET NOT NULL,
    ALTER COLUMN "correoCajero" SET NOT NULL,
    ADD CONSTRAINT ck_correo_cajero_formato
        CHECK ("correoCajero" ~ '^[^[:space:]@]+@[^[:space:]@]+$');

ALTER TABLE "TeléfonoCajero"
    ALTER COLUMN "CURP" SET NOT NULL,
    ALTER COLUMN "telefonoCajero" SET NOT NULL,
    ADD CONSTRAINT ck_telefono_cajero_formato
        CHECK ("telefonoCajero" ~ '^[0-9]{10}$');

ALTER TABLE "CorreoElectrónicoEncargado"
    ALTER COLUMN "CURP" SET NOT NULL,
    ALTER COLUMN "correoEncargado" SET NOT NULL,
    ADD CONSTRAINT ck_correo_encargado_formato
        CHECK ("correoEncargado" ~ '^[^[:space:]@]+@[^[:space:]@]+$');

ALTER TABLE "TeléfonoEncargado"
    ALTER COLUMN "CURP" SET NOT NULL,
    ALTER COLUMN "telefonoEncargado" SET NOT NULL,
    ADD CONSTRAINT ck_telefono_encargado_formato
        CHECK ("telefonoEncargado" ~ '^[0-9]{10}$');

ALTER TABLE "CorreoElectrónicoTécnico"
    ALTER COLUMN "CURP" SET NOT NULL,
    ALTER COLUMN "correoTécnico" SET NOT NULL,
    ADD CONSTRAINT ck_correo_tecnico_formato
        CHECK ("correoTécnico" ~ '^[^[:space:]@]+@[^[:space:]@]+$');

ALTER TABLE "TeléfonoTécnivo"
    ALTER COLUMN "CURP" SET NOT NULL,
    ALTER COLUMN "telefonoTécnico" SET NOT NULL,
    ADD CONSTRAINT ck_telefono_tecnico_formato
        CHECK ("telefonoTécnico" ~ '^[0-9]{10}$');


-- FUENTE: modulos/02_juegos_maquinas_tecnicos/dominios.sql
-- Práctica 05 | Juegos, máquinas y técnicos
-- Responsable: Ana
-- Tablas: tipoDeJuego, Juego, Máquina, Mantenimiento, Técnico, Certificaciones
-- Definir mediante ALTER TABLE la nulabilidad, CHECK y valores predeterminados que correspondan al modelo acordado.
-- Ejecutar después de tablas.sql. Todas las columnas son obligatorias.

ALTER TABLE "tipoDeJuego"
    ALTER COLUMN "idTipo" SET NOT NULL,
    ALTER COLUMN "reglaPuntuacion" SET NOT NULL,
    ALTER COLUMN "condicion" SET NOT NULL,
    ALTER COLUMN "nombre" SET NOT NULL,
    ADD CONSTRAINT ck_tipo_juego_id CHECK ("idTipo" > 0),
    ADD CONSTRAINT ck_tipo_juego_regla CHECK ("reglaPuntuacion" ~ '[^[:space:]]'),
    ADD CONSTRAINT ck_tipo_juego_condicion CHECK ("condicion" ~ '[^[:space:]]'),
    ADD CONSTRAINT ck_tipo_juego_nombre CHECK ("nombre" ~ '[^[:space:]]');

ALTER TABLE "Juego"
    ALTER COLUMN "idJuego" SET NOT NULL,
    ALTER COLUMN "idTipo" SET NOT NULL,
    ALTER COLUMN "nombre" SET NOT NULL,
    ALTER COLUMN "costo" SET NOT NULL,
    ADD CONSTRAINT ck_juego_id CHECK ("idJuego" > 0),
    ADD CONSTRAINT ck_juego_tipo CHECK ("idTipo" > 0),
    ADD CONSTRAINT ck_juego_nombre CHECK ("nombre" ~ '[^[:space:]]'),
    ADD CONSTRAINT ck_juego_costo CHECK ("costo" >= 0);

ALTER TABLE "Máquina"
    ALTER COLUMN "idMaquina" SET NOT NULL,
    ALTER COLUMN "idJuego" SET NOT NULL,
    ALTER COLUMN "idSucursal" SET NOT NULL,
    ALTER COLUMN "estado" SET NOT NULL,
    ADD CONSTRAINT ck_maquina_id CHECK ("idMaquina" > 0),
    ADD CONSTRAINT ck_maquina_juego CHECK ("idJuego" > 0),
    ADD CONSTRAINT ck_maquina_sucursal CHECK ("idSucursal" > 0),
    ADD CONSTRAINT ck_maquina_estado CHECK ("estado" ~ '[^[:space:]]');

ALTER TABLE "Mantenimiento"
    ALTER COLUMN "idMantenimiento" SET NOT NULL,
    ALTER COLUMN "idMaquina" SET NOT NULL,
    ALTER COLUMN "fecha" SET NOT NULL,
    ALTER COLUMN "descripcionProblema" SET NOT NULL,
    ALTER COLUMN "tipoMantenimiento" SET NOT NULL,
    ALTER COLUMN "CURP" SET NOT NULL,
    ADD CONSTRAINT ck_mantenimiento_id CHECK ("idMantenimiento" > 0),
    ADD CONSTRAINT ck_mantenimiento_maquina CHECK ("idMaquina" > 0),
    ADD CONSTRAINT ck_mantenimiento_fecha CHECK (isfinite("fecha") AND "fecha" <= CURRENT_DATE),
    ADD CONSTRAINT ck_mantenimiento_descripcion CHECK ("descripcionProblema" ~ '[^[:space:]]'),
    ADD CONSTRAINT ck_mantenimiento_tipo CHECK ("tipoMantenimiento" ~ '[^[:space:]]'),
    ADD CONSTRAINT ck_mantenimiento_curp CHECK ("CURP" ~ '^[A-Z]{4}[0-9]{6}[HM][A-Z]{5}[0-9A-Z]{2}$');

ALTER TABLE "Técnico"
    ALTER COLUMN "CURP" SET NOT NULL,
    ALTER COLUMN "idSucursal" SET NOT NULL,
    ALTER COLUMN "Nombre" SET NOT NULL,
    ALTER COLUMN "ApellidoMaterno" SET NOT NULL,
    ALTER COLUMN "ApellidoPaterno" SET NOT NULL,
    ALTER COLUMN "RFC" SET NOT NULL,
    ALTER COLUMN "fechaContratación" SET NOT NULL,
    ALTER COLUMN "salario" SET NOT NULL,
    ALTER COLUMN "fechaNacimiento" SET NOT NULL,
    ALTER COLUMN "áreaEspecialidad" SET NOT NULL,
    ADD CONSTRAINT ck_tecnico_curp CHECK ("CURP" ~ '^[A-Z]{4}[0-9]{6}[HM][A-Z]{5}[0-9A-Z]{2}$'),
    ADD CONSTRAINT ck_tecnico_sucursal CHECK ("idSucursal" > 0),
    ADD CONSTRAINT ck_tecnico_nombre CHECK ("Nombre" ~ '[^[:space:]]'),
    ADD CONSTRAINT ck_tecnico_apellido_materno CHECK ("ApellidoMaterno" ~ '[^[:space:]]'),
    ADD CONSTRAINT ck_tecnico_apellido_paterno CHECK ("ApellidoPaterno" ~ '[^[:space:]]'),
    ADD CONSTRAINT ck_tecnico_rfc CHECK ("RFC" ~ '^[A-ZÑ&]{3,4}[0-9]{6}[A-Z0-9]{3}$'),
    ADD CONSTRAINT ck_tecnico_fecha_contratacion CHECK (isfinite("fechaContratación") AND "fechaContratación" <= CURRENT_DATE),
    ADD CONSTRAINT ck_tecnico_salario CHECK ("salario" >= 0 AND "salario" <> 'NaN'::numeric),
    ADD CONSTRAINT ck_tecnico_especialidad CHECK ("áreaEspecialidad" ~ '[^[:space:]]'),
    ADD CONSTRAINT ck_tecnico_fecha_nacimiento CHECK (isfinite("fechaNacimiento") AND "fechaNacimiento" <= CURRENT_DATE);

ALTER TABLE "Certificaciones"
    ALTER COLUMN "CURP" SET NOT NULL,
    ALTER COLUMN "Certificaciones" SET NOT NULL,
    ADD CONSTRAINT ck_certificacion_tecnico_curp CHECK ("CURP" ~ '^[A-Z]{4}[0-9]{6}[HM][A-Z]{5}[0-9A-Z]{2}$'),
    ADD CONSTRAINT ck_certificacion_tecnico_certificaciones CHECK ("Certificaciones" ~ '[^[:space:]]');


-- FUENTE: modulos/03_premios_canjes/dominios.sql
-- Práctica 05 | Omar | Modelo: Practica04.drawio.xml proporcionado.
-- Todas las columnas obligatorias; no se definen valores predeterminados.

ALTER TABLE "Premio"
    ALTER COLUMN "idPremio" SET NOT NULL,
    ALTER COLUMN "valorAproximado" SET NOT NULL,
    ALTER COLUMN "puntosNecesarios" SET NOT NULL,
    ALTER COLUMN "nombre" SET NOT NULL,
    ALTER COLUMN "categoría" SET NOT NULL,
    ALTER COLUMN "rangoEdad" SET NOT NULL,
    ADD CONSTRAINT ck_premio_id CHECK ("idPremio" > 0),
    ADD CONSTRAINT ck_premio_valor CHECK ("valorAproximado" >= 0),
    ADD CONSTRAINT ck_premio_puntos CHECK ("puntosNecesarios" > 0),
    ADD CONSTRAINT ck_premio_nombre CHECK ("nombre" ~ '[^[:space:]]'),
    ADD CONSTRAINT ck_premio_categoria CHECK ("categoría" ~ '[^[:space:]]'),
    ADD CONSTRAINT ck_premio_edad CHECK ("rangoEdad" ~ '[^[:space:]]');

ALTER TABLE "Canje"
    ALTER COLUMN "idCanje" SET NOT NULL,
    ALTER COLUMN "idSucursal" SET NOT NULL,
    ALTER COLUMN "idCliente" SET NOT NULL,
    ALTER COLUMN "idPremio" SET NOT NULL,
    ALTER COLUMN "CURP" SET NOT NULL,
    ALTER COLUMN "hora" SET NOT NULL,
    ALTER COLUMN "puntosUtilizados" SET NOT NULL,
    ALTER COLUMN "cantidadPremios" SET NOT NULL,
    ALTER COLUMN "fecha" SET NOT NULL,
    ADD CONSTRAINT ck_canje_id CHECK ("idCanje" > 0),
    ADD CONSTRAINT ck_canje_sucursal CHECK ("idSucursal" > 0),
    ADD CONSTRAINT ck_canje_cliente CHECK ("idCliente" > 0),
    ADD CONSTRAINT ck_canje_premio CHECK ("idPremio" > 0),
    ADD CONSTRAINT ck_canje_curp CHECK ("CURP" ~ '^[A-Z]{4}[0-9]{6}[HM][A-Z]{5}[0-9A-Z]{2}$'),
    ADD CONSTRAINT ck_canje_puntos CHECK ("puntosUtilizados" > 0),
    ADD CONSTRAINT ck_canje_cantidad CHECK ("cantidadPremios" > 0),
    ADD CONSTRAINT ck_canje_fecha CHECK (isfinite("fecha"));

ALTER TABLE "Disponer"
    ALTER COLUMN "idSucursal" SET NOT NULL,
    ALTER COLUMN "idPremio" SET NOT NULL,
    ALTER COLUMN "cantidadDisponible" SET NOT NULL,
    ADD CONSTRAINT ck_disponer_sucursal CHECK ("idSucursal" > 0),
    ADD CONSTRAINT ck_disponer_premio CHECK ("idPremio" > 0),
    ADD CONSTRAINT ck_disponer_cantidad CHECK ("cantidadDisponible" >= 0);


-- FUENTE: modulos/04_sucursales_operaciones/dominios.sql
-- Práctica 05 | Sucursales y operaciones
-- Responsable: Yahir
-- Tablas asignadas: Sucursal, HorarioSucursal, Visita, Recarga
-- Definir mediante ALTER TABLE la nulabilidad, CHECK y valores predeterminados que correspondan al modelo acordado.

ALTER TABLE "SUCURSAL"
    ALTER COLUMN "idSucursal" SET NOT NULL,
    ALTER COLUMN "nombre" SET NOT NULL,
    ALTER COLUMN "teléfono" SET NOT NULL,
    ALTER COLUMN "calle" SET NOT NULL,
    ALTER COLUMN "númeroExterior" SET NOT NULL,
    ALTER COLUMN "númeroInterior" SET NOT NULL,
    ALTER COLUMN "colonia" SET NOT NULL,
    ALTER COLUMN "estado" SET NOT NULL,
    ADD CONSTRAINT ck_sucursal_id CHECK ("idSucursal" > 0),
    ADD CONSTRAINT ck_sucursal_nombre CHECK ("nombre" ~ '[^[:space:]]'),
    ADD CONSTRAINT ck_sucursal_telefono CHECK ("teléfono" ~ '^[0-9]{10}$'),
    ADD CONSTRAINT ck_sucursal_calle CHECK ("calle" ~ '[^[:space:]]'),
    ADD CONSTRAINT ck_sucursal_num_ext CHECK ("númeroExterior" >= 0),
    ADD CONSTRAINT ck_sucursal_num_int CHECK ("númeroInterior" >= 0),
    ADD CONSTRAINT ck_sucursal_colonia CHECK ("colonia" ~ '[^[:space:]]'),
    ADD CONSTRAINT ck_sucursal_codigo CHECK ("estado" ~ '[^[:space:]]');

ALTER TABLE "HORARIO_SUCURSAL"
    ALTER COLUMN "idSucursal" SET NOT NULL,
    ALTER COLUMN "horario" SET NOT NULL,
    ADD CONSTRAINT ck_horario_sucursal_id CHECK ("idSucursal" > 0),
    ADD CONSTRAINT ck_horario_sucursal_texto CHECK ("horario" ~ '[^[:space:]]');

ALTER TABLE "VISITA"
    ALTER COLUMN "idCliente" SET NOT NULL,
    ALTER COLUMN "numeroTarjeta" SET NOT NULL,
    ALTER COLUMN "idSucursal" SET NOT NULL,
    ALTER COLUMN "idVisita" SET NOT NULL,
    ALTER COLUMN "fecha" SET NOT NULL,
    ADD CONSTRAINT ck_visita_cliente CHECK ("idCliente" > 0),
    ADD CONSTRAINT ck_visita_tarjeta CHECK ("numeroTarjeta" > 0),
    ADD CONSTRAINT ck_visita_sucursal CHECK ("idSucursal" > 0),
    ADD CONSTRAINT ck_visita_id CHECK ("idVisita" > 0),
    ADD CONSTRAINT ck_visita_fecha CHECK (isfinite("fecha"));

ALTER TABLE "RECARGA"
    ALTER COLUMN "idCliente" SET NOT NULL,
    ALTER COLUMN "numeroTarjeta" SET NOT NULL,
    ALTER COLUMN "idSucursal" SET NOT NULL,
    ALTER COLUMN "idRecarga" SET NOT NULL,
    ALTER COLUMN "CURP" SET NOT NULL,
    ALTER COLUMN "monto" SET NOT NULL,
    ALTER COLUMN "fecha" SET NOT NULL,
    ALTER COLUMN "hora" SET NOT NULL,
    ALTER COLUMN "métodoAbono" SET NOT NULL,
    ADD CONSTRAINT ck_recarga_cliente CHECK ("idCliente" > 0),
    ADD CONSTRAINT ck_recarga_tarjeta CHECK ("numeroTarjeta" > 0),
    ADD CONSTRAINT ck_recarga_sucursal CHECK ("idSucursal" > 0),
    ADD CONSTRAINT ck_recarga_id CHECK ("idRecarga" > 0),
    ADD CONSTRAINT ck_recarga_curp CHECK ("CURP" ~ '[^[:space:]]'),
    ADD CONSTRAINT ck_recarga_monto CHECK ("monto" >= 0),
    ADD CONSTRAINT ck_recarga_fecha CHECK (isfinite("fecha")),
    ADD CONSTRAINT ck_recarga_metodo CHECK ("métodoAbono" ~ '[^[:space:]]');


-- FUENTE: modulos/05_personal_administracion/dominios.sql
-- Práctica 05 | Personal y administración
-- Responsable: Diego
-- Tablas: "Genrente", "Cajero", "Encargado de premios", "Administrar"
-- Definir mediante ALTER TABLE la nulabilidad, CHECK y valores predeterminados que correspondan al modelo acordado.

-- 1. "Genrente"
ALTER TABLE "Genrente"
    ALTER COLUMN "CURP" SET NOT NULL,
    ALTER COLUMN "idSucursal" SET NOT NULL,
    ALTER COLUMN "Nombre" SET NOT NULL,
    ALTER COLUMN "ApellidoMaterno" SET NOT NULL,
    ALTER COLUMN "ApellidoPaterno" SET NOT NULL,
    ALTER COLUMN "RFC" SET NOT NULL,
    ALTER COLUMN "fechaContratación" SET NOT NULL,
    ALTER COLUMN "salario" SET NOT NULL,
    ALTER COLUMN "fechaNacimiento" SET NOT NULL,
    ALTER COLUMN "cédulaProfesional" SET NOT NULL;

ALTER TABLE "Genrente"
    ADD CONSTRAINT ckgerentecurp
        CHECK ("CURP" ~ '^[A-Z]{4}[0-9]{6}[HM][A-Z]{5}[0-9A-Z]{2}$'),
    ADD CONSTRAINT ckgerenteidsucursalpositivo
        CHECK ("idSucursal" > 0),
    ADD CONSTRAINT ckgerentenombrenovacio
        CHECK (length(btrim("Nombre")) > 0),
    ADD CONSTRAINT ckgerenteapellidomaternonovacio
        CHECK (length(btrim("ApellidoMaterno")) > 0),
    ADD CONSTRAINT ckgerenteapellidopaternonovacio
        CHECK (length(btrim("ApellidoPaterno")) > 0),
    ADD CONSTRAINT ckgerenterfc
        CHECK ("RFC" ~ '^[A-Z&Ñ]{3,4}[0-9]{6}[A-V1-9][A-Z0-9][0-9A]$'),
    ADD CONSTRAINT ckgerentesalariononegativo
        CHECK ("salario" >= 0 AND "salario" <> 'NaN'::numeric),
    ADD CONSTRAINT ckgerentefechacontrataciónfutura
        CHECK (isfinite("fechaContratación") AND "fechaContratación" <= CURRENT_DATE),
    ADD CONSTRAINT ckgerentefechanacimientonofutura
        CHECK (isfinite("fechaNacimiento") AND "fechaNacimiento" <= CURRENT_DATE),
    ADD CONSTRAINT ckgerentecedulaprofesional
        CHECK ("cédulaProfesional" ~ '^[0-9]{7,8}$');

-- 2. "Cajero"
ALTER TABLE "Cajero"
    ALTER COLUMN "CURP" SET NOT NULL,
    ALTER COLUMN "idSucursal" SET NOT NULL,
    ALTER COLUMN "Nombre" SET NOT NULL,
    ALTER COLUMN "ApellidoMaterno" SET NOT NULL,
    ALTER COLUMN "ApellidoPaterno" SET NOT NULL,
    ALTER COLUMN "RFC" SET NOT NULL,
    ALTER COLUMN "fechaContratación" SET NOT NULL,
    ALTER COLUMN "salario" SET NOT NULL,
    ALTER COLUMN "fechaNacimiento" SET NOT NULL,
    ALTER COLUMN "horarioTrabajo" SET NOT NULL;

ALTER TABLE "Cajero"
    ADD CONSTRAINT ckcajerocurp
        CHECK ("CURP" ~ '^[A-Z]{4}[0-9]{6}[HM][A-Z]{5}[0-9A-Z]{2}$'),
    ADD CONSTRAINT ckcajeroidsucursalpositivo
        CHECK ("idSucursal" > 0),
    ADD CONSTRAINT ckcajeronombrenovacio
        CHECK (length(btrim("Nombre")) > 0),
    ADD CONSTRAINT ckcajeroapellidomaternonovacio
        CHECK (length(btrim("ApellidoMaterno")) > 0),
    ADD CONSTRAINT ckcajeroapellidopaternonovacio
        CHECK (length(btrim("ApellidoPaterno")) > 0),
    ADD CONSTRAINT ck_ajerorfc
        CHECK ("RFC" ~ '^[A-Z&Ñ]{3,4}[0-9]{6}[A-V1-9][A-Z0-9][0-9A]$'),
    ADD CONSTRAINT ckcajerosalariononegativo
        CHECK ("salario" >= 0 AND "salario" <> 'NaN'::numeric),
    ADD CONSTRAINT ckgerentefechacontrataciónfutura
        CHECK (isfinite("fechaContratación") AND "fechaContratación" <= CURRENT_DATE),
    ADD CONSTRAINT ckcajero_echanacimientonofutura
        CHECK (isfinite("fechaNacimiento") AND "fechaNacimiento" <= CURRENT_DATE),
    ADD CONSTRAINT ckcajerohorariotrabajo
        CHECK ("horarioTrabajo" IN (TIME '07:00:00', TIME '15:00:00'));

-- 3. "Encargado de premios"
ALTER TABLE "Encargado de premios"
    ALTER COLUMN "CURP" SET NOT NULL,
    ALTER COLUMN "idSucursal" SET NOT NULL,
    ALTER COLUMN "Nombre" SET NOT NULL,
    ALTER COLUMN "ApellidoMaterno" SET NOT NULL,
    ALTER COLUMN "ApellidoPaterno" SET NOT NULL,
    ALTER COLUMN "RFC" SET NOT NULL,
    ALTER COLUMN "fechaContratación" SET NOT NULL,
    ALTER COLUMN "salario" SET NOT NULL,
    ALTER COLUMN "fechaNacimiento" SET NOT NULL,
    ALTER COLUMN "horarioTrabajo" SET NOT NULL;

ALTER TABLE "Encargado de premios"
    ADD CONSTRAINT ckencargadopremioscurp
        CHECK ("CURP" ~ '^[A-Z]{4}[0-9]{6}[HM][A-Z]{5}[0-9A-Z]{2}$'),
    ADD CONSTRAINT ckencargadopremiosidsucursalpositivo
        CHECK ("idSucursal" > 0),
    ADD CONSTRAINT ckencargadopremiosnombrenovacio
        CHECK (length(btrim("Nombre")) > 0),
    ADD CONSTRAINT ckencargadopremiosapellidomaternonovacio
        CHECK (length(btrim("ApellidoMaterno")) > 0),
    ADD CONSTRAINT ckencargadopremios_pellidopaternonovacio
        CHECK (length(btrim("ApellidoPaterno")) > 0),
    ADD CONSTRAINT ckencargadopremiosrfc
        CHECK ("RFC" ~ '^[A-Z&Ñ]{3,4}[0-9]{6}[A-V1-9][A-Z0-9][0-9A]$'),
    ADD CONSTRAINT ckencargadopremiossalariononegativo
        CHECK ("salario" >= 0 AND "salario" <> 'NaN'::numeric),
    ADD CONSTRAINT ckencargadopremiosfechacontrataciónfutura
        CHECK (isfinite("fechaContratación") AND "fechaContratación" <= CURRENT_DATE),
    ADD CONSTRAINT ck_ncargadopremiosfechanacimientonofutura
        CHECK (isfinite("fechaNacimiento") AND "fechaNacimiento" <= CURRENT_DATE),
    ADD CONSTRAINT ckencargadopremioshorariotrabajo
        CHECK ("horarioTrabajo" IN (TIME '07:00:00', TIME '15:00:00'));

-- 4. "Administrar"
ALTER TABLE "Administrar"
    ALTER COLUMN "CURP" SET NOT NULL,
    ALTER COLUMN "idSucursal" SET NOT NULL;

ALTER TABLE "Administrar"
    ADD CONSTRAINT ck_administrar_curp
        CHECK ("CURP" ~ '^[A-Z]{4}[0-9]{6}[HM][A-Z]{5}[0-9A-Z]{2}$'),
    ADD CONSTRAINT ck_administrar_idsucursal_positivo
        CHECK ("idSucursal" > 0);


-- FUENTE: modulos/01_clientes_contactos/claves.sql
-- Práctica 05 | Clientes y contactos
-- Responsable: Miguel
-- Llaves primarias tomadas de las marcas PK del diagrama relacional.

ALTER TABLE "Cliente"
    ADD CONSTRAINT pk_cliente PRIMARY KEY ("idCliente");

ALTER TABLE "correoElectrónico"
    ADD CONSTRAINT pk_correo_cliente PRIMARY KEY ("idCliente", "correoElectrónico");

ALTER TABLE "teléfono"
    ADD CONSTRAINT pk_telefono_cliente PRIMARY KEY ("idCliente", "teléfono");

ALTER TABLE "Tarjeta"
    ADD CONSTRAINT pk_tarjeta PRIMARY KEY ("idCliente", "numeroTarjeta");

-- La PK del diagrama es (idCliente, numeroTarjeta).
-- La arista con Cliente es 1:1: UNIQUE(idCliente) impide dos tarjetas por cliente.
ALTER TABLE "Tarjeta"
    ADD CONSTRAINT uq_tarjeta_cliente UNIQUE ("idCliente");

ALTER TABLE "Partida"
    ADD CONSTRAINT pk_partida PRIMARY KEY ("idCliente", "numeroTarjeta", "idMaquina", "idPartida");

ALTER TABLE "CorreoElectrónicoGerente"
    ADD CONSTRAINT pk_correo_gerente PRIMARY KEY ("CURP", "correoGerente");

ALTER TABLE "TeléfonoGerente"
    ADD CONSTRAINT pk_telefono_gerente PRIMARY KEY ("CURP", "telefonoGerente");

ALTER TABLE "CorreoElectrónicoCajero"
    ADD CONSTRAINT pk_correo_cajero PRIMARY KEY ("CURP", "correoCajero");

ALTER TABLE "TeléfonoCajero"
    ADD CONSTRAINT pk_telefono_cajero PRIMARY KEY ("CURP", "telefonoCajero");

ALTER TABLE "CorreoElectrónicoEncargado"
    ADD CONSTRAINT pk_correo_encargado PRIMARY KEY ("CURP", "correoEncargado");

ALTER TABLE "TeléfonoEncargado"
    ADD CONSTRAINT pk_telefono_encargado PRIMARY KEY ("CURP", "telefonoEncargado");

ALTER TABLE "CorreoElectrónicoTécnico"
    ADD CONSTRAINT pk_correo_tecnico PRIMARY KEY ("CURP", "correoTécnico");

ALTER TABLE "TeléfonoTécnivo"
    ADD CONSTRAINT pk_telefono_tecnico PRIMARY KEY ("CURP", "telefonoTécnico");

-- Los contactos son únicos por propietario; no se impone unicidad global
-- a correos, teléfonos, numeroTarjeta ni al discriminante idPartida.


-- FUENTE: modulos/02_juegos_maquinas_tecnicos/claves.sql
-- Práctica 05 | Claves del modelo relacional.

ALTER TABLE "tipoDeJuego"
    ADD CONSTRAINT pk_tipo_juego PRIMARY KEY ("idTipo");

ALTER TABLE "Juego"
    ADD CONSTRAINT pk_juego PRIMARY KEY ("idJuego");

ALTER TABLE "Máquina"
    ADD CONSTRAINT pk_maquina PRIMARY KEY ("idMaquina");

ALTER TABLE "Mantenimiento"
    ADD CONSTRAINT pk_mantenimiento PRIMARY KEY ("idMaquina", "idMantenimiento");

ALTER TABLE "Técnico"
    ADD CONSTRAINT pk_tecnico PRIMARY KEY ("CURP");

ALTER TABLE "Certificaciones"
    ADD CONSTRAINT pk_certificacion_tecnico PRIMARY KEY ("CURP", "Certificaciones");


-- FUENTE: modulos/03_premios_canjes/claves.sql
-- Práctica 05 | Omar | Modelo: Practica04.drawio.xml proporcionado.
-- Canje: el diagrama marca solamente idCanje como PK.
-- Disponer: una fila por pareja sucursal-premio de la relación M:N.
ALTER TABLE "Premio"
    ADD CONSTRAINT pk_premio PRIMARY KEY ("idPremio");
ALTER TABLE "Canje"
    ADD CONSTRAINT pk_canje PRIMARY KEY ("idCanje");
ALTER TABLE "Disponer"
    ADD CONSTRAINT pk_disponer PRIMARY KEY ("idSucursal", "idPremio");
-- No se agrega UNIQUE a nombres ni a las FK de Canje.


-- FUENTE: modulos/04_sucursales_operaciones/claves.sql
-- Práctica 05 | Sucursales y operaciones
-- Responsable: Yahir
-- Tablas asignadas: Sucursal, HorarioSucursal, Visita, Recarga
-- Definir mediante ALTER TABLE las PRIMARY KEY simples o compuestas y las restricciones UNIQUE.

ALTER TABLE "SUCURSAL"
    ADD CONSTRAINT pk_sucursal PRIMARY KEY ("idSucursal");

ALTER TABLE "HORARIO_SUCURSAL"
    ADD CONSTRAINT pk_horario_sucursal PRIMARY KEY ("idSucursal", "horario");

ALTER TABLE "VISITA"
    ADD CONSTRAINT pk_visita PRIMARY KEY ("idCliente", "numeroTarjeta", "idSucursal", "idVisita");

ALTER TABLE "RECARGA"
    ADD CONSTRAINT pk_recarga PRIMARY KEY ("idCliente", "numeroTarjeta", "idSucursal", "idRecarga", "CURP");


-- FUENTE: modulos/05_personal_administracion/claves.sql
-- Práctica 05 | Personal y administración
-- Responsable: Diego
-- Tablas: "Genrente", "Cajero", "Encargado de premios", "Administrar"
-- Definir mediante ALTER TABLE las PRIMARY KEY simples o compuestas y las restricciones UNIQUE.

-- 1. "Genrente"
ALTER TABLE "Genrente"
    ADD CONSTRAINT pkgerente PRIMARY KEY ("CURP");

ALTER TABLE "Genrente"
    ADD CONSTRAINT uqgerenterfc UNIQUE ("RFC");

-- 2. "Cajero"
ALTER TABLE "Cajero"
    ADD CONSTRAINT pkcajero PRIMARY KEY ("CURP");

ALTER TABLE "Cajero"
    ADD CONSTRAINT uqcajerorfc UNIQUE ("RFC");

-- 3. "Encargado de premios"
ALTER TABLE "Encargado de premios"
    ADD CONSTRAINT pkencargadodepremios PRIMARY KEY ("CURP");

ALTER TABLE "Encargado de premios"
    ADD CONSTRAINT uqencargadodepremiosrfc UNIQUE ("RFC");

-- 4. "Administrar"
ALTER TABLE "Administrar"
    ADD CONSTRAINT pkadministrar PRIMARY KEY ("CURP", "idSucursal");

ALTER TABLE "Administrar"
    ADD CONSTRAINT uqadministrarsucursal UNIQUE ("idSucursal");

ALTER TABLE "Administrar"
    ADD CONSTRAINT uqadministrargerente UNIQUE ("CURP");


-- FUENTE: modulos/01_clientes_contactos/referencias.sql
-- Práctica 05 | Clientes y contactos
-- Responsable: Miguel
-- Ejecutar después de tablas, dominios y claves de TODOS los módulos.
-- Dependencias verificadas en el contrato técnico final:
-- módulo 02: "Máquina"("idMaquina" integer) y "Técnico"("CURP" char(18));
-- módulo 05: "Genrente", "Cajero" y "Encargado de premios", con "CURP" char(18).
-- Cada columna destino debe tener PK/UNIQUE; se conservan los nombres del diagrama.
-- NO ACTION impide cambios que dejen referencias sin destino.

ALTER TABLE "correoElectrónico"
    ADD CONSTRAINT fk_correo_cliente FOREIGN KEY ("idCliente")
        REFERENCES "Cliente" ("idCliente")
        ON UPDATE NO ACTION ON DELETE NO ACTION;

ALTER TABLE "teléfono"
    ADD CONSTRAINT fk_telefono_cliente FOREIGN KEY ("idCliente")
        REFERENCES "Cliente" ("idCliente")
        ON UPDATE NO ACTION ON DELETE NO ACTION;

ALTER TABLE "Tarjeta"
    ADD CONSTRAINT fk_tarjeta_cliente FOREIGN KEY ("idCliente")
        REFERENCES "Cliente" ("idCliente")
        ON UPDATE NO ACTION ON DELETE NO ACTION,
    ADD CONSTRAINT fk_tarjeta_cajero FOREIGN KEY ("CURP")
        REFERENCES "Cajero" ("CURP")
        ON UPDATE NO ACTION ON DELETE NO ACTION;

ALTER TABLE "Partida"
    ADD CONSTRAINT fk_partida_tarjeta FOREIGN KEY ("idCliente", "numeroTarjeta")
        REFERENCES "Tarjeta" ("idCliente", "numeroTarjeta")
        ON UPDATE NO ACTION ON DELETE NO ACTION,
    ADD CONSTRAINT fk_partida_maquina FOREIGN KEY ("idMaquina")
        REFERENCES "Máquina" ("idMaquina")
        ON UPDATE NO ACTION ON DELETE NO ACTION;

ALTER TABLE "CorreoElectrónicoGerente"
    ADD CONSTRAINT fk_correo_gerente FOREIGN KEY ("CURP")
        REFERENCES "Genrente" ("CURP")
        ON UPDATE NO ACTION ON DELETE NO ACTION;

ALTER TABLE "TeléfonoGerente"
    ADD CONSTRAINT fk_telefono_gerente FOREIGN KEY ("CURP")
        REFERENCES "Genrente" ("CURP")
        ON UPDATE NO ACTION ON DELETE NO ACTION;

ALTER TABLE "CorreoElectrónicoCajero"
    ADD CONSTRAINT fk_correo_cajero FOREIGN KEY ("CURP")
        REFERENCES "Cajero" ("CURP")
        ON UPDATE NO ACTION ON DELETE NO ACTION;

ALTER TABLE "TeléfonoCajero"
    ADD CONSTRAINT fk_telefono_cajero FOREIGN KEY ("CURP")
        REFERENCES "Cajero" ("CURP")
        ON UPDATE NO ACTION ON DELETE NO ACTION;

ALTER TABLE "CorreoElectrónicoEncargado"
    ADD CONSTRAINT fk_correo_encargado FOREIGN KEY ("CURP")
        REFERENCES "Encargado de premios" ("CURP")
        ON UPDATE NO ACTION ON DELETE NO ACTION;

ALTER TABLE "TeléfonoEncargado"
    ADD CONSTRAINT fk_telefono_encargado FOREIGN KEY ("CURP")
        REFERENCES "Encargado de premios" ("CURP")
        ON UPDATE NO ACTION ON DELETE NO ACTION;

ALTER TABLE "CorreoElectrónicoTécnico"
    ADD CONSTRAINT fk_correo_tecnico FOREIGN KEY ("CURP")
        REFERENCES "Técnico" ("CURP")
        ON UPDATE NO ACTION ON DELETE NO ACTION;

ALTER TABLE "TeléfonoTécnivo"
    ADD CONSTRAINT fk_telefono_tecnico FOREIGN KEY ("CURP")
        REFERENCES "Técnico" ("CURP")
        ON UPDATE NO ACTION ON DELETE NO ACTION;


-- FUENTE: modulos/02_juegos_maquinas_tecnicos/referencias.sql
-- Práctica 05 | Juegos, máquinas y técnicos
-- Responsable: Ana
-- Ejecutar después de tablas, dominios y claves de TODOS los módulos.
-- Dependencias verificadas en el contrato técnico final:
-- módulo 04: "SUCURSAL"("idSucursal" integer);
-- Cada columna destino debe tener PK/UNIQUE; se conservan los nombres del diagrama.
-- NO ACTION impide cambios que dejen referencias sin destino.

ALTER TABLE "Mantenimiento"
    ADD CONSTRAINT fk_mantenimiento_maquina FOREIGN KEY ("idMaquina")
        REFERENCES "Máquina" ("idMaquina")
        ON UPDATE NO ACTION ON DELETE NO ACTION,
    ADD CONSTRAINT fk_mantenimiento_tecnico FOREIGN KEY ("CURP")
        REFERENCES "Técnico" ("CURP")
        ON UPDATE NO ACTION ON DELETE NO ACTION;

ALTER TABLE "Máquina"
    ADD CONSTRAINT fk_maquina_juego FOREIGN KEY ("idJuego")
        REFERENCES "Juego" ("idJuego")
        ON UPDATE NO ACTION ON DELETE NO ACTION,
    ADD CONSTRAINT fk_maquina_sucursal FOREIGN KEY ("idSucursal")
        REFERENCES "SUCURSAL" ("idSucursal")
        ON UPDATE NO ACTION ON DELETE NO ACTION;

ALTER TABLE "Juego"
    ADD CONSTRAINT fk_juego_tipo FOREIGN KEY ("idTipo")
        REFERENCES "tipoDeJuego" ("idTipo")
        ON UPDATE NO ACTION ON DELETE NO ACTION;

ALTER TABLE "Técnico"
    ADD CONSTRAINT fk_tecnico_sucursal FOREIGN KEY ("idSucursal")
        REFERENCES "SUCURSAL" ("idSucursal")
        ON UPDATE NO ACTION ON DELETE NO ACTION;

ALTER TABLE "Certificaciones"
    ADD CONSTRAINT fk_certificacion_tecnico FOREIGN KEY ("CURP")
        REFERENCES "Técnico" ("CURP")
        ON UPDATE NO ACTION ON DELETE NO ACTION;


-- FUENTE: modulos/03_premios_canjes/referencias.sql
-- Práctica 05 | Omar | Modelo: Practica04.drawio.xml proporcionado.
-- Ejecutar después de todas las tablas y claves. NO ACTION evita huérfanos.

ALTER TABLE "Canje"
    ADD CONSTRAINT fk_canje_sucursal FOREIGN KEY ("idSucursal")
        REFERENCES "SUCURSAL" ("idSucursal")
        ON UPDATE NO ACTION ON DELETE NO ACTION,
    ADD CONSTRAINT fk_canje_cliente FOREIGN KEY ("idCliente")
        REFERENCES "Cliente" ("idCliente")
        ON UPDATE NO ACTION ON DELETE NO ACTION,
    ADD CONSTRAINT fk_canje_premio FOREIGN KEY ("idPremio")
        REFERENCES "Premio" ("idPremio")
        ON UPDATE NO ACTION ON DELETE NO ACTION,
    ADD CONSTRAINT fk_canje_encargado FOREIGN KEY ("CURP")
        REFERENCES "Encargado de premios" ("CURP")
        ON UPDATE NO ACTION ON DELETE NO ACTION;

ALTER TABLE "Disponer"
    ADD CONSTRAINT fk_disponer_sucursal FOREIGN KEY ("idSucursal")
        REFERENCES "SUCURSAL" ("idSucursal")
        ON UPDATE NO ACTION ON DELETE NO ACTION,
    ADD CONSTRAINT fk_disponer_premio FOREIGN KEY ("idPremio")
        REFERENCES "Premio" ("idPremio")
        ON UPDATE NO ACTION ON DELETE NO ACTION;


-- FUENTE: modulos/04_sucursales_operaciones/referencias.sql
-- Práctica 05 | Sucursales y operaciones
-- Responsable: Yahir
-- Tablas asignadas: Sucursal, HorarioSucursal, Visita, Recarga
-- Definir mediante ALTER TABLE las FOREIGN KEY de las tablas de este módulo; acordar nombre, tipo y clave destino con su responsable.

ALTER TABLE "HORARIO_SUCURSAL"
    ADD CONSTRAINT fk_horario_sucursal FOREIGN KEY ("idSucursal")
        REFERENCES "SUCURSAL" ("idSucursal")
        ON UPDATE NO ACTION ON DELETE NO ACTION;

ALTER TABLE "VISITA"
    ADD CONSTRAINT fk_visita_tarjeta FOREIGN KEY ("idCliente", "numeroTarjeta")
        REFERENCES "Tarjeta" ("idCliente", "numeroTarjeta")
        ON UPDATE NO ACTION ON DELETE NO ACTION,
    ADD CONSTRAINT fk_visita_sucursal FOREIGN KEY ("idSucursal")
        REFERENCES "SUCURSAL" ("idSucursal")
        ON UPDATE NO ACTION ON DELETE NO ACTION;

ALTER TABLE "RECARGA"
    ADD CONSTRAINT fk_recarga_tarjeta FOREIGN KEY ("idCliente", "numeroTarjeta")
        REFERENCES "Tarjeta" ("idCliente", "numeroTarjeta")
        ON UPDATE NO ACTION ON DELETE NO ACTION,
    ADD CONSTRAINT fk_recarga_sucursal FOREIGN KEY ("idSucursal")
        REFERENCES "SUCURSAL" ("idSucursal")
        ON UPDATE NO ACTION ON DELETE NO ACTION,
    ADD CONSTRAINT fk_recarga_cajero FOREIGN KEY ("CURP")
        REFERENCES "Cajero" ("CURP")
        ON UPDATE NO ACTION ON DELETE NO ACTION;


-- FUENTE: modulos/05_personal_administracion/referencias.sql
-- Práctica 05 | Personal y administración
-- Responsable: Diego
-- Tablas: "Genrente", "Cajero", "Encargado de premios", "Administrar"
-- Definir mediante ALTER TABLE las FOREIGN KEY de las tablas de este módulo; acordar "Nombre", tipo y clave destino con su responsable.

-- 1. "Genrente" -> Sucursal
ALTER TABLE "Genrente"
	ADD CONSTRAINT fkgerentesucursal
	FOREIGN KEY ("idSucursal")
	REFERENCES "SUCURSAL" ("idSucursal");

-- 2. "Cajero" -> Sucursal
ALTER TABLE "Cajero"
	ADD CONSTRAINT fkcajerosucursal
	FOREIGN KEY ("idSucursal")
	REFERENCES "SUCURSAL" ("idSucursal");

-- 3. "Encargado de premios" -> Sucursal
ALTER TABLE "Encargado de premios"
	ADD CONSTRAINT fkencargadopremiossucursal
	FOREIGN KEY ("idSucursal")
	REFERENCES "SUCURSAL" ("idSucursal");

-- 4. "Administrar" -> "Genrente"
ALTER TABLE "Administrar"
	ADD CONSTRAINT fkadministrargerente
	FOREIGN KEY ("CURP")
	REFERENCES "Genrente" ("CURP");

-- 5. "Administrar" -> Sucursal
ALTER TABLE "Administrar"
	ADD CONSTRAINT fkadministrarsucursal
	FOREIGN KEY ("idSucursal")
	REFERENCES "SUCURSAL" ("idSucursal");


-- 01_clientes_tarjetas_partidas / politicas.sql
-- Práctica 06 | Módulo 01 | Omar Alejandro Juárez Larrondo
-- Requiere el DDL completo de práctica 05. Aplicar antes de comentarios.sql.

-- El contacto carece de utilidad sin su cliente; una corrección del identificador conserva su asociación.
ALTER TABLE "correoElectrónico" DROP CONSTRAINT fk_correo_cliente;
ALTER TABLE "correoElectrónico" ADD CONSTRAINT fk_correo_cliente
    FOREIGN KEY ("idCliente")
    REFERENCES "Cliente" ("idCliente")
    ON DELETE CASCADE ON UPDATE CASCADE NOT DEFERRABLE;

-- El teléfono es dependiente del cliente; eliminar al propietario elimina sus contactos y corregir su identificador los conserva.
ALTER TABLE "teléfono" DROP CONSTRAINT fk_telefono_cliente;
ALTER TABLE "teléfono" ADD CONSTRAINT fk_telefono_cliente
    FOREIGN KEY ("idCliente")
    REFERENCES "Cliente" ("idCliente")
    ON DELETE CASCADE ON UPDATE CASCADE NOT DEFERRABLE;

-- La tarjeta conserva saldo y puntos: se impide eliminar al cliente que la posee; una corrección del identificador se propaga.
ALTER TABLE "Tarjeta" DROP CONSTRAINT fk_tarjeta_cliente;
ALTER TABLE "Tarjeta" ADD CONSTRAINT fk_tarjeta_cliente
    FOREIGN KEY ("idCliente")
    REFERENCES "Cliente" ("idCliente")
    ON DELETE NO ACTION ON UPDATE CASCADE NOT DEFERRABLE;

-- Se conserva la atribución de la venta al cajero; se impide su eliminación y se propagan correcciones de CURP.
ALTER TABLE "Tarjeta" DROP CONSTRAINT fk_tarjeta_cajero;
ALTER TABLE "Tarjeta" ADD CONSTRAINT fk_tarjeta_cajero
    FOREIGN KEY ("CURP")
    REFERENCES "Cajero" ("CURP")
    ON DELETE NO ACTION ON UPDATE CASCADE NOT DEFERRABLE;

-- La partida es historial: se impide eliminar su tarjeta y se propagan los dos componentes de la clave.
ALTER TABLE "Partida" DROP CONSTRAINT fk_partida_tarjeta;
ALTER TABLE "Partida" ADD CONSTRAINT fk_partida_tarjeta
    FOREIGN KEY ("idCliente", "numeroTarjeta")
    REFERENCES "Tarjeta" ("idCliente", "numeroTarjeta")
    ON DELETE NO ACTION ON UPDATE CASCADE NOT DEFERRABLE;

-- La partida conserva la máquina usada; se impide eliminarla y se propagan correcciones de su identificador.
ALTER TABLE "Partida" DROP CONSTRAINT fk_partida_maquina;
ALTER TABLE "Partida" ADD CONSTRAINT fk_partida_maquina
    FOREIGN KEY ("idMaquina")
    REFERENCES "Máquina" ("idMaquina")
    ON DELETE NO ACTION ON UPDATE CASCADE NOT DEFERRABLE;



-- 02_juegos_maquinas_tecnicos / politicas.sql
-- Práctica 06 | Módulo 02 | Miguel Ángel Jiménez Ramírez
-- Requiere el DDL completo de práctica 05. Aplicar antes de comentarios.sql.

-- El correo depende del técnico; eliminarlo limpia sus contactos y corregir la CURP conserva su asociación.
ALTER TABLE "CorreoElectrónicoTécnico" DROP CONSTRAINT fk_correo_tecnico;
ALTER TABLE "CorreoElectrónicoTécnico" ADD CONSTRAINT fk_correo_tecnico
    FOREIGN KEY ("CURP")
    REFERENCES "Técnico" ("CURP")
    ON DELETE CASCADE ON UPDATE CASCADE NOT DEFERRABLE;

-- El teléfono depende del técnico; eliminarlo limpia sus contactos y corregir la CURP conserva su asociación.
ALTER TABLE "TeléfonoTécnivo" DROP CONSTRAINT fk_telefono_tecnico;
ALTER TABLE "TeléfonoTécnivo" ADD CONSTRAINT fk_telefono_tecnico
    FOREIGN KEY ("CURP")
    REFERENCES "Técnico" ("CURP")
    ON DELETE CASCADE ON UPDATE CASCADE NOT DEFERRABLE;

-- El mantenimiento es historial del equipo: impide borrar la máquina referenciada y propaga correcciones de su identificador a la PK compuesta.
ALTER TABLE "Mantenimiento" DROP CONSTRAINT fk_mantenimiento_maquina;
ALTER TABLE "Mantenimiento" ADD CONSTRAINT fk_mantenimiento_maquina
    FOREIGN KEY ("idMaquina")
    REFERENCES "Máquina" ("idMaquina")
    ON DELETE NO ACTION ON UPDATE CASCADE NOT DEFERRABLE;

-- Se conserva la atribución del mantenimiento al técnico; se impide borrar al responsable y se propagan correcciones de CURP.
ALTER TABLE "Mantenimiento" DROP CONSTRAINT fk_mantenimiento_tecnico;
ALTER TABLE "Mantenimiento" ADD CONSTRAINT fk_mantenimiento_tecnico
    FOREIGN KEY ("CURP")
    REFERENCES "Técnico" ("CURP")
    ON DELETE NO ACTION ON UPDATE CASCADE NOT DEFERRABLE;

-- El juego clasifica equipos con existencia propia; no se eliminan máquinas al borrar su juego y se propagan correcciones de idJuego.
ALTER TABLE "Máquina" DROP CONSTRAINT fk_maquina_juego;
ALTER TABLE "Máquina" ADD CONSTRAINT fk_maquina_juego
    FOREIGN KEY ("idJuego")
    REFERENCES "Juego" ("idJuego")
    ON DELETE NO ACTION ON UPDATE CASCADE NOT DEFERRABLE;

-- Una sucursal no debe borrar equipos como efecto secundario; se impide eliminarla mientras tenga máquinas y se propaga su identificador.
ALTER TABLE "Máquina" DROP CONSTRAINT fk_maquina_sucursal;
ALTER TABLE "Máquina" ADD CONSTRAINT fk_maquina_sucursal
    FOREIGN KEY ("idSucursal")
    REFERENCES "SUCURSAL" ("idSucursal")
    ON DELETE NO ACTION ON UPDATE CASCADE NOT DEFERRABLE;

-- El tipo es un catálogo compartido; se impide borrarlo mientras clasifique juegos y se propagan correcciones de idTipo.
ALTER TABLE "Juego" DROP CONSTRAINT fk_juego_tipo;
ALTER TABLE "Juego" ADD CONSTRAINT fk_juego_tipo
    FOREIGN KEY ("idTipo")
    REFERENCES "tipoDeJuego" ("idTipo")
    ON DELETE NO ACTION ON UPDATE CASCADE NOT DEFERRABLE;

-- La sucursal no es propietaria de la identidad laboral del técnico; se impide borrarla mientras tenga técnicos y se propaga su identificador.
ALTER TABLE "Técnico" DROP CONSTRAINT fk_tecnico_sucursal;
ALTER TABLE "Técnico" ADD CONSTRAINT fk_tecnico_sucursal
    FOREIGN KEY ("idSucursal")
    REFERENCES "SUCURSAL" ("idSucursal")
    ON DELETE NO ACTION ON UPDATE CASCADE NOT DEFERRABLE;

-- La certificación es un valor dependiente de su técnico; se elimina con él y se conserva al corregir la CURP, incluida su PK compuesta.
ALTER TABLE "Certificaciones" DROP CONSTRAINT fk_certificacion_tecnico;
ALTER TABLE "Certificaciones" ADD CONSTRAINT fk_certificacion_tecnico
    FOREIGN KEY ("CURP")
    REFERENCES "Técnico" ("CURP")
    ON DELETE CASCADE ON UPDATE CASCADE NOT DEFERRABLE;



-- 03_premios_canjes_encargados / politicas.sql
-- Práctica 06 | Módulo 03 | Responsable: Ana Lilia Carballido Camacateco
-- Estado: implementado; ver decisiones.csv y justificacion.md.
-- Base: ../../base/DDL_practica05.sql cargada en una base de pruebas.
-- Cada FK se recrea con DROP CONSTRAINT y ADD CONSTRAINT con el mismo nombre,
-- con ON DELETE y ON UPDATE explícitos, dentro de una transacción.

-- El correo carece de utilidad sin su encargado; una corrección de CURP conserva su asociación.
ALTER TABLE "CorreoElectrónicoEncargado" DROP CONSTRAINT fk_correo_encargado;
ALTER TABLE "CorreoElectrónicoEncargado" ADD CONSTRAINT fk_correo_encargado
    FOREIGN KEY ("CURP")
    REFERENCES "Encargado de premios" ("CURP")
    ON DELETE CASCADE ON UPDATE CASCADE NOT DEFERRABLE;

-- El teléfono es dependiente del encargado; eliminar al propietario elimina sus contactos y corregir su CURP los conserva.
ALTER TABLE "TeléfonoEncargado" DROP CONSTRAINT fk_telefono_encargado;
ALTER TABLE "TeléfonoEncargado" ADD CONSTRAINT fk_telefono_encargado
    FOREIGN KEY ("CURP")
    REFERENCES "Encargado de premios" ("CURP")
    ON DELETE CASCADE ON UPDATE CASCADE NOT DEFERRABLE;

-- El canje es historial: se impide eliminar la sucursal que lo registró; una corrección del identificador se propaga.
ALTER TABLE "Canje" DROP CONSTRAINT fk_canje_sucursal;
ALTER TABLE "Canje" ADD CONSTRAINT fk_canje_sucursal
    FOREIGN KEY ("idSucursal")
    REFERENCES "SUCURSAL" ("idSucursal")
    ON DELETE RESTRICT ON UPDATE CASCADE NOT DEFERRABLE;

-- El canje respalda puntos y premios del cliente: se impide eliminarlo mientras tenga canjes; una corrección de idCliente se propaga.
ALTER TABLE "Canje" DROP CONSTRAINT fk_canje_cliente;
ALTER TABLE "Canje" ADD CONSTRAINT fk_canje_cliente
    FOREIGN KEY ("idCliente")
    REFERENCES "Cliente" ("idCliente")
    ON DELETE RESTRICT ON UPDATE CASCADE NOT DEFERRABLE;

-- El canje conserva el premio entregado; se impide eliminarlo del catálogo y se propagan correcciones de idPremio.
ALTER TABLE "Canje" DROP CONSTRAINT fk_canje_premio;
ALTER TABLE "Canje" ADD CONSTRAINT fk_canje_premio
    FOREIGN KEY ("idPremio")
    REFERENCES "Premio" ("idPremio")
    ON DELETE RESTRICT ON UPDATE CASCADE NOT DEFERRABLE;

-- Se conserva la atribución del canje al encargado; se impide su eliminación y se propagan correcciones de CURP.
ALTER TABLE "Canje" DROP CONSTRAINT fk_canje_encargado;
ALTER TABLE "Canje" ADD CONSTRAINT fk_canje_encargado
    FOREIGN KEY ("CURP")
    REFERENCES "Encargado de premios" ("CURP")
    ON DELETE RESTRICT ON UPDATE CASCADE NOT DEFERRABLE;

-- La existencia por sucursal es estado, no historial: se elimina con la sucursal y una corrección del identificador se conserva.
ALTER TABLE "Disponer" DROP CONSTRAINT fk_disponer_sucursal;
ALTER TABLE "Disponer" ADD CONSTRAINT fk_disponer_sucursal
    FOREIGN KEY ("idSucursal")
    REFERENCES "SUCURSAL" ("idSucursal")
    ON DELETE CASCADE ON UPDATE CASCADE NOT DEFERRABLE;

-- Si el premio sale del catálogo sus existencias carecen de utilidad; fk_canje_premio protege a los premios ya canjeados.
ALTER TABLE "Disponer" DROP CONSTRAINT fk_disponer_premio;
ALTER TABLE "Disponer" ADD CONSTRAINT fk_disponer_premio
    FOREIGN KEY ("idPremio")
    REFERENCES "Premio" ("idPremio")
    ON DELETE CASCADE ON UPDATE CASCADE NOT DEFERRABLE;

-- El encargado no puede quedar sin sucursal: se impide eliminarla mientras tenga personal y se propagan correcciones de idSucursal.
ALTER TABLE "Encargado de premios" DROP CONSTRAINT fkencargadopremiossucursal;
ALTER TABLE "Encargado de premios" ADD CONSTRAINT fkencargadopremiossucursal
    FOREIGN KEY ("idSucursal")
    REFERENCES "SUCURSAL" ("idSucursal")
    ON DELETE RESTRICT ON UPDATE CASCADE NOT DEFERRABLE;



-- 04_sucursales_operaciones / politicas.sql
-- Módulo 04 | Responsable: Yahir
-- Base: ../../base/DDL_practica05.sql cargada en una base de pruebas.

-- El horario es dependiente de la sucursal: forma parte de su clave primaria y
-- no tiene sentido sin ella. Eliminar la sucursal elimina sus horarios; una
-- corrección del identificador se propaga a la PK compuesta del hijo.
ALTER TABLE "HORARIO_SUCURSAL" DROP CONSTRAINT fk_horario_sucursal;
ALTER TABLE "HORARIO_SUCURSAL" ADD CONSTRAINT fk_horario_sucursal
    FOREIGN KEY ("idSucursal")
    REFERENCES "SUCURSAL" ("idSucursal")
    ON DELETE CASCADE ON UPDATE CASCADE NOT DEFERRABLE;

-- La visita registra el uso de la tarjeta: es historial y no debe perderse.
-- Se impide eliminar una tarjeta con visitas; una corrección de la pareja de
-- identificadores se propaga a la PK compuesta de la visita.
ALTER TABLE "VISITA" DROP CONSTRAINT fk_visita_tarjeta;
ALTER TABLE "VISITA" ADD CONSTRAINT fk_visita_tarjeta
    FOREIGN KEY ("idCliente", "numeroTarjeta")
    REFERENCES "Tarjeta" ("idCliente", "numeroTarjeta")
    ON DELETE RESTRICT ON UPDATE CASCADE NOT DEFERRABLE;

-- La visita conserva el registro por sucursal: se impide eliminar una sucursal
-- con visitas asociadas y se propagan correcciones del identificador a la PK
-- compuesta del hijo.
ALTER TABLE "VISITA" DROP CONSTRAINT fk_visita_sucursal;
ALTER TABLE "VISITA" ADD CONSTRAINT fk_visita_sucursal
    FOREIGN KEY ("idSucursal")
    REFERENCES "SUCURSAL" ("idSucursal")
    ON DELETE RESTRICT ON UPDATE CASCADE NOT DEFERRABLE;

-- La recarga es un movimiento monetario: no debe perderse.
-- Se protege el historial financiero ante el borrado de la tarjeta; una
-- corrección de la pareja de identificadores se propaga a la PK compuesta.
ALTER TABLE "RECARGA" DROP CONSTRAINT fk_recarga_tarjeta;
ALTER TABLE "RECARGA" ADD CONSTRAINT fk_recarga_tarjeta
    FOREIGN KEY ("idCliente", "numeroTarjeta")
    REFERENCES "Tarjeta" ("idCliente", "numeroTarjeta")
    ON DELETE RESTRICT ON UPDATE CASCADE NOT DEFERRABLE;

-- Se preserva el historial de recargas por sucursal. Se impide eliminar una
-- sucursal con recargas asociadas y se propagan correcciones del identificador
-- a la PK compuesta del hijo.
ALTER TABLE "RECARGA" DROP CONSTRAINT fk_recarga_sucursal;
ALTER TABLE "RECARGA" ADD CONSTRAINT fk_recarga_sucursal
    FOREIGN KEY ("idSucursal")
    REFERENCES "SUCURSAL" ("idSucursal")
    ON DELETE RESTRICT ON UPDATE CASCADE NOT DEFERRABLE;

-- La recarga documenta quién procesó el cobro. Se impide eliminar un cajero con
-- recargas asociadas y se propagan correcciones de CURP a la PK compuesta.
ALTER TABLE "RECARGA" DROP CONSTRAINT fk_recarga_cajero;
ALTER TABLE "RECARGA" ADD CONSTRAINT fk_recarga_cajero
    FOREIGN KEY ("CURP")
    REFERENCES "Cajero" ("CURP")
    ON DELETE RESTRICT ON UPDATE CASCADE NOT DEFERRABLE;



-- 05_personal_administracion / politicas.sql
-- Módulo 05 | Responsable: Diego
-- Base: ../../base/DDL_practica05.sql cargada en una base de pruebas.

-- 1. CorreoElectrónicoGerente -> Genrente
ALTER TABLE "CorreoElectrónicoGerente"
    DROP CONSTRAINT fk_correo_gerente;

ALTER TABLE "CorreoElectrónicoGerente"
    ADD CONSTRAINT fk_correo_gerente
    FOREIGN KEY ("CURP")
    REFERENCES "Genrente" ("CURP")
    ON DELETE CASCADE
    ON UPDATE CASCADE
    NOT DEFERRABLE;

-- 2. TeléfonoGerente -> Genrente
ALTER TABLE "TeléfonoGerente"
    DROP CONSTRAINT fk_telefono_gerente;

ALTER TABLE "TeléfonoGerente"
    ADD CONSTRAINT fk_telefono_gerente
    FOREIGN KEY ("CURP")
    REFERENCES "Genrente" ("CURP")
    ON DELETE CASCADE
    ON UPDATE CASCADE
    NOT DEFERRABLE;

-- 3. CorreoElectrónicoCajero -> Cajero
ALTER TABLE "CorreoElectrónicoCajero"
    DROP CONSTRAINT fk_correo_cajero;

ALTER TABLE "CorreoElectrónicoCajero"
    ADD CONSTRAINT fk_correo_cajero
    FOREIGN KEY ("CURP")
    REFERENCES "Cajero" ("CURP")
    ON DELETE CASCADE
    ON UPDATE CASCADE
    NOT DEFERRABLE;

-- 4. TeléfonoCajero -> Cajero
ALTER TABLE "TeléfonoCajero"
    DROP CONSTRAINT fk_telefono_cajero;

ALTER TABLE "TeléfonoCajero"
    ADD CONSTRAINT fk_telefono_cajero
    FOREIGN KEY ("CURP")
    REFERENCES "Cajero" ("CURP")
    ON DELETE CASCADE
    ON UPDATE CASCADE
    NOT DEFERRABLE;

-- 5. Genrente -> SUCURSAL
ALTER TABLE "Genrente"
    DROP CONSTRAINT fkgerentesucursal;

ALTER TABLE "Genrente"
    ADD CONSTRAINT fkgerentesucursal
    FOREIGN KEY ("idSucursal")
    REFERENCES "SUCURSAL" ("idSucursal")
    ON DELETE NO ACTION
    ON UPDATE CASCADE
    NOT DEFERRABLE;

-- 6. Cajero -> SUCURSAL
ALTER TABLE "Cajero"
    DROP CONSTRAINT fkcajerosucursal;

ALTER TABLE "Cajero"
    ADD CONSTRAINT fkcajerosucursal
    FOREIGN KEY ("idSucursal")
    REFERENCES "SUCURSAL" ("idSucursal")
    ON DELETE NO ACTION
    ON UPDATE CASCADE
    NOT DEFERRABLE;

-- 7. Administrar -> Genrente
ALTER TABLE "Administrar"
    DROP CONSTRAINT fkadministrargerente;

ALTER TABLE "Administrar"
    ADD CONSTRAINT fkadministrargerente
    FOREIGN KEY ("CURP")
    REFERENCES "Genrente" ("CURP")
    ON DELETE CASCADE
    ON UPDATE CASCADE
    NOT DEFERRABLE;

-- 8. Administrar -> SUCURSAL
ALTER TABLE "Administrar"
    DROP CONSTRAINT fkadministrarsucursal;

ALTER TABLE "Administrar"
    ADD CONSTRAINT fkadministrarsucursal
    FOREIGN KEY ("idSucursal")
    REFERENCES "SUCURSAL" ("idSucursal")
    ON DELETE CASCADE
    ON UPDATE CASCADE
    NOT DEFERRABLE;



-- 01_clientes_tarjetas_partidas / comentarios.sql
-- Práctica 06 | Módulo 01 | Omar Alejandro Juárez Larrondo
-- Ejecutar después de politicas.sql. Incluye NOT NULL de PostgreSQL 18.

COMMENT ON TABLE "Cliente" IS 'Personas registradas como clientes del centro de entretenimiento.';
COMMENT ON COLUMN "Cliente"."idCliente" IS 'Identificador positivo del cliente; llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Cliente"."fechaNacimiento" IS 'Fecha de nacimiento finita, no posterior al día actual. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Cliente"."nombre" IS 'Nombre del cliente, con al menos un carácter distinto de espacio. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Cliente"."apellidoMaterno" IS 'Apellido materno del cliente, no vacío. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Cliente"."apellidoPaterno" IS 'Apellido paterno del cliente, no vacío. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Cliente"."sexo" IS 'Dato de sexo registrado; texto no vacío, sin catálogo impuesto. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON TABLE "correoElectrónico" IS 'Direcciones de correo de cada cliente; dependientes de su propietario.';
COMMENT ON COLUMN "correoElectrónico"."idCliente" IS 'Cliente propietario; parte de la llave primaria y referencia a Cliente. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "correoElectrónico"."correoElectrónico" IS 'Dirección de correo; parte de la llave primaria. Un @, sin espacios y con ambas partes no vacías; no certifica la existencia del buzón. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON TABLE "teléfono" IS 'Números telefónicos de cada cliente; dependientes de su propietario.';
COMMENT ON COLUMN "teléfono"."idCliente" IS 'Cliente propietario; parte de la llave primaria y referencia a Cliente. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "teléfono"."teléfono" IS 'Número de exactamente diez dígitos; parte de la llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON TABLE "Tarjeta" IS 'Tarjeta asociada al cliente, con saldo, puntos y cajero que realizó la venta.';
COMMENT ON COLUMN "Tarjeta"."idCliente" IS 'Propietario de la tarjeta; parte de la llave primaria. UNIQUE limita a una tarjeta por cliente. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Tarjeta"."numeroTarjeta" IS 'Número positivo de tarjeta; se identifica junto con idCliente, no se supone único globalmente. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Tarjeta"."CURP" IS 'CURP del cajero que realizó la venta; debe existir en Cajero. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Tarjeta"."costoAdquisición" IS 'Costo de adquisición entero no negativo; se conserva la unidad del esquema original. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Tarjeta"."fechaCompra" IS 'Fecha finita de compra; el esquema no prohíbe fechas futuras. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Tarjeta"."saldo" IS 'Saldo entero no negativo. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Tarjeta"."estado" IS 'Estado de la tarjeta como texto no vacío; sin catálogo impuesto. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Tarjeta"."puntosAcumulados" IS 'Puntos disponibles acumulados, enteros no negativos. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON TABLE "Partida" IS 'Historial de partidas de una tarjeta en una máquina; se conserva frente al borrado de sus referencias.';
COMMENT ON COLUMN "Partida"."idCliente" IS 'Primer componente de la referencia compuesta a Tarjeta y de la llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Partida"."numeroTarjeta" IS 'Segundo componente de la referencia compuesta a Tarjeta y de la llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Partida"."idMaquina" IS 'Máquina utilizada; referencia a Máquina y componente de la llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Partida"."idPartida" IS 'Identificador positivo de partida dentro de la llave primaria compuesta. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Partida"."fecha" IS 'Fecha finita de la partida; el esquema no prohíbe fechas futuras. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Partida"."puntosGanados" IS 'Puntos ganados, enteros no negativos. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Partida"."hora" IS 'Hora de la partida con zona horaria (timetz). Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Partida"."puntajeObtenido" IS 'Puntaje alcanzado, entero no negativo. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON CONSTRAINT "Cliente_apellidoMaterno_not_null" ON "Cliente" IS 'Exige un valor no nulo en "apellidoMaterno".';
COMMENT ON CONSTRAINT "Cliente_apellidoPaterno_not_null" ON "Cliente" IS 'Exige un valor no nulo en "apellidoPaterno".';
COMMENT ON CONSTRAINT "Cliente_fechaNacimiento_not_null" ON "Cliente" IS 'Exige un valor no nulo en "fechaNacimiento".';
COMMENT ON CONSTRAINT "Cliente_idCliente_not_null" ON "Cliente" IS 'Exige un valor no nulo en "idCliente".';
COMMENT ON CONSTRAINT "Cliente_nombre_not_null" ON "Cliente" IS 'Exige un valor no nulo en nombre.';
COMMENT ON CONSTRAINT "Cliente_sexo_not_null" ON "Cliente" IS 'Exige un valor no nulo en sexo.';
COMMENT ON CONSTRAINT "ck_cliente_apellido_materno" ON "Cliente" IS 'Valida el dominio de los datos: CHECK ((("apellidoMaterno")::text ~ ''[^[:space:]]''::text)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_cliente_apellido_paterno" ON "Cliente" IS 'Valida el dominio de los datos: CHECK ((("apellidoPaterno")::text ~ ''[^[:space:]]''::text)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_cliente_id" ON "Cliente" IS 'Valida el dominio de los datos: CHECK (("idCliente" > 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_cliente_nacimiento" ON "Cliente" IS 'Valida el dominio de los datos: CHECK ((isfinite("fechaNacimiento") AND ("fechaNacimiento" <= CURRENT_DATE))). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_cliente_nombre" ON "Cliente" IS 'Valida el dominio de los datos: CHECK (((nombre)::text ~ ''[^[:space:]]''::text)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_cliente_sexo" ON "Cliente" IS 'Valida el dominio de los datos: CHECK (((sexo)::text ~ ''[^[:space:]]''::text)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "pk_cliente" ON "Cliente" IS 'Identifica cada fila sin duplicados ni nulos mediante PRIMARY KEY ("idCliente").';
COMMENT ON CONSTRAINT "Partida_fecha_not_null" ON "Partida" IS 'Exige un valor no nulo en fecha.';
COMMENT ON CONSTRAINT "Partida_hora_not_null" ON "Partida" IS 'Exige un valor no nulo en hora.';
COMMENT ON CONSTRAINT "Partida_idCliente_not_null" ON "Partida" IS 'Exige un valor no nulo en "idCliente".';
COMMENT ON CONSTRAINT "Partida_idMaquina_not_null" ON "Partida" IS 'Exige un valor no nulo en "idMaquina".';
COMMENT ON CONSTRAINT "Partida_idPartida_not_null" ON "Partida" IS 'Exige un valor no nulo en "idPartida".';
COMMENT ON CONSTRAINT "Partida_numeroTarjeta_not_null" ON "Partida" IS 'Exige un valor no nulo en "numeroTarjeta".';
COMMENT ON CONSTRAINT "Partida_puntajeObtenido_not_null" ON "Partida" IS 'Exige un valor no nulo en "puntajeObtenido".';
COMMENT ON CONSTRAINT "Partida_puntosGanados_not_null" ON "Partida" IS 'Exige un valor no nulo en "puntosGanados".';
COMMENT ON CONSTRAINT "ck_partida_cliente" ON "Partida" IS 'Valida el dominio de los datos: CHECK (("idCliente" > 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_partida_fecha" ON "Partida" IS 'Valida el dominio de los datos: CHECK (isfinite(fecha)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_partida_id" ON "Partida" IS 'Valida el dominio de los datos: CHECK (("idPartida" > 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_partida_maquina" ON "Partida" IS 'Valida el dominio de los datos: CHECK (("idMaquina" > 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_partida_numero_tarjeta" ON "Partida" IS 'Valida el dominio de los datos: CHECK (("numeroTarjeta" > 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_partida_puntaje" ON "Partida" IS 'Valida el dominio de los datos: CHECK (("puntajeObtenido" >= 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_partida_puntos" ON "Partida" IS 'Valida el dominio de los datos: CHECK (("puntosGanados" >= 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "fk_partida_maquina" ON "Partida" IS 'La partida conserva la máquina usada; se impide eliminarla y se propagan correcciones de su identificador. ON DELETE NO ACTION; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "fk_partida_tarjeta" ON "Partida" IS 'La partida es historial: se impide eliminar su tarjeta y se propagan los dos componentes de la clave. ON DELETE NO ACTION; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "pk_partida" ON "Partida" IS 'Identifica cada fila sin duplicados ni nulos mediante PRIMARY KEY ("idCliente", "numeroTarjeta", "idMaquina", "idPartida").';
COMMENT ON CONSTRAINT "Tarjeta_CURP_not_null" ON "Tarjeta" IS 'Exige un valor no nulo en "CURP".';
COMMENT ON CONSTRAINT "Tarjeta_costoAdquisición_not_null" ON "Tarjeta" IS 'Exige un valor no nulo en "costoAdquisición".';
COMMENT ON CONSTRAINT "Tarjeta_estado_not_null" ON "Tarjeta" IS 'Exige un valor no nulo en estado.';
COMMENT ON CONSTRAINT "Tarjeta_fechaCompra_not_null" ON "Tarjeta" IS 'Exige un valor no nulo en "fechaCompra".';
COMMENT ON CONSTRAINT "Tarjeta_idCliente_not_null" ON "Tarjeta" IS 'Exige un valor no nulo en "idCliente".';
COMMENT ON CONSTRAINT "Tarjeta_numeroTarjeta_not_null" ON "Tarjeta" IS 'Exige un valor no nulo en "numeroTarjeta".';
COMMENT ON CONSTRAINT "Tarjeta_puntosAcumulados_not_null" ON "Tarjeta" IS 'Exige un valor no nulo en "puntosAcumulados".';
COMMENT ON CONSTRAINT "Tarjeta_saldo_not_null" ON "Tarjeta" IS 'Exige un valor no nulo en saldo.';
COMMENT ON CONSTRAINT "ck_tarjeta_cliente" ON "Tarjeta" IS 'Valida el dominio de los datos: CHECK (("idCliente" > 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_tarjeta_costo" ON "Tarjeta" IS 'Valida el dominio de los datos: CHECK (("costoAdquisición" >= 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_tarjeta_estado" ON "Tarjeta" IS 'Valida el dominio de los datos: CHECK (((estado)::text ~ ''[^[:space:]]''::text)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_tarjeta_fecha_compra" ON "Tarjeta" IS 'Valida el dominio de los datos: CHECK (isfinite("fechaCompra")). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_tarjeta_numero" ON "Tarjeta" IS 'Valida el dominio de los datos: CHECK (("numeroTarjeta" > 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_tarjeta_puntos" ON "Tarjeta" IS 'Valida el dominio de los datos: CHECK (("puntosAcumulados" >= 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_tarjeta_saldo" ON "Tarjeta" IS 'Valida el dominio de los datos: CHECK ((saldo >= 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "fk_tarjeta_cajero" ON "Tarjeta" IS 'Se conserva la atribución de la venta al cajero; se impide su eliminación y se propagan correcciones de CURP. ON DELETE NO ACTION; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "fk_tarjeta_cliente" ON "Tarjeta" IS 'La tarjeta conserva saldo y puntos: se impide eliminar al cliente que la posee; una corrección del identificador se propaga. ON DELETE NO ACTION; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "pk_tarjeta" ON "Tarjeta" IS 'Identifica cada fila sin duplicados ni nulos mediante PRIMARY KEY ("idCliente", "numeroTarjeta").';
COMMENT ON CONSTRAINT "uq_tarjeta_cliente" ON "Tarjeta" IS 'Impide que un cliente tenga más de una tarjeta: UNIQUE ("idCliente").';
COMMENT ON CONSTRAINT "ck_correo_cliente_direccion" ON "correoElectrónico" IS 'Valida el dominio de los datos: CHECK ((("correoElectrónico")::text ~ ''^[^[:space:]@]+@[^[:space:]@]+$''::text)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_correo_cliente_id" ON "correoElectrónico" IS 'Valida el dominio de los datos: CHECK (("idCliente" > 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "correoElectrónico_correoElectrónico_not_null" ON "correoElectrónico" IS 'Exige un valor no nulo en "correoElectrónico".';
COMMENT ON CONSTRAINT "correoElectrónico_idCliente_not_null" ON "correoElectrónico" IS 'Exige un valor no nulo en "idCliente".';
COMMENT ON CONSTRAINT "fk_correo_cliente" ON "correoElectrónico" IS 'El contacto carece de utilidad sin su cliente; una corrección del identificador conserva su asociación. ON DELETE CASCADE; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "pk_correo_cliente" ON "correoElectrónico" IS 'Identifica cada fila sin duplicados ni nulos mediante PRIMARY KEY ("idCliente", "correoElectrónico").';
COMMENT ON CONSTRAINT "ck_telefono_cliente_id" ON "teléfono" IS 'Valida el dominio de los datos: CHECK (("idCliente" > 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_telefono_cliente_numero" ON "teléfono" IS 'Valida el dominio de los datos: CHECK (("teléfono" ~ ''^[0-9]{10}$''::text)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "fk_telefono_cliente" ON "teléfono" IS 'El teléfono es dependiente del cliente; eliminar al propietario elimina sus contactos y corregir su identificador los conserva. ON DELETE CASCADE; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "pk_telefono_cliente" ON "teléfono" IS 'Identifica cada fila sin duplicados ni nulos mediante PRIMARY KEY ("idCliente", "teléfono").';
COMMENT ON CONSTRAINT "teléfono_idCliente_not_null" ON "teléfono" IS 'Exige un valor no nulo en "idCliente".';
COMMENT ON CONSTRAINT "teléfono_teléfono_not_null" ON "teléfono" IS 'Exige un valor no nulo en "teléfono".';



-- 02_juegos_maquinas_tecnicos / comentarios.sql
-- Práctica 06 | Módulo 02 | Miguel Ángel Jiménez Ramírez
-- PostgreSQL 18. Aplicar después de todas las sustituciones de FK.

COMMENT ON TABLE "tipoDeJuego" IS 'Catálogo de tipos que clasifica los juegos y describe sus reglas de puntuación y condiciones.';
COMMENT ON COLUMN "tipoDeJuego"."idTipo" IS 'Identificador positivo del tipo de juego; clave primaria. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "tipoDeJuego"."reglaPuntuacion" IS 'Regla de puntuación del tipo; texto con al menos un carácter no blanco. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "tipoDeJuego"."condicion" IS 'Condición del tipo de juego; texto con al menos un carácter no blanco, sin imponer un catálogo adicional. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "tipoDeJuego"."nombre" IS 'Nombre del tipo de juego; no puede estar compuesto solo por espacios. Obligatoria (NOT NULL); sin DEFAULT.';

COMMENT ON TABLE "Juego" IS 'Catálogo de juegos disponibles; cada juego pertenece a un tipo y puede ser usado por varias máquinas.';
COMMENT ON COLUMN "Juego"."idJuego" IS 'Identificador positivo del juego; clave primaria. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Juego"."costo" IS 'Costo del juego expresado como entero no negativo; el DDL no fija una moneda. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Juego"."nombre" IS 'Nombre del juego; debe contener al menos un carácter no blanco. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Juego"."idTipo" IS 'Tipo de juego existente que clasifica este juego; identificador positivo. Obligatoria (NOT NULL); sin DEFAULT.';

COMMENT ON TABLE "Máquina" IS 'Equipo de juego asignado a una sucursal; conserva su identidad para partidas y mantenimientos.';
COMMENT ON COLUMN "Máquina"."idMaquina" IS 'Identificador positivo de la máquina; clave primaria referenciada por Partida y Mantenimiento. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Máquina"."estado" IS 'Estado operativo del equipo; texto no blanco sin catálogo cerrado en el DDL. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Máquina"."idJuego" IS 'Juego existente instalado o asociado al equipo; identificador positivo. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Máquina"."idSucursal" IS 'Sucursal existente a la que se asigna el equipo; identificador positivo. Obligatoria (NOT NULL); sin DEFAULT.';

COMMENT ON TABLE "Mantenimiento" IS 'Historial de intervenciones sobre máquinas, con su fecha, problema, tipo y técnico responsable.';
COMMENT ON COLUMN "Mantenimiento"."idMaquina" IS 'Máquina atendida; identificador positivo y componente de la clave primaria. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Mantenimiento"."idMantenimiento" IS 'Discriminante positivo del mantenimiento dentro de una máquina; completa la PK compuesta. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Mantenimiento"."fecha" IS 'Fecha finita del mantenimiento; no puede ser posterior a CURRENT_DATE al validar la fila. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Mantenimiento"."descripcionProblema" IS 'Descripción del problema atendido; texto con al menos un carácter no blanco. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Mantenimiento"."tipoMantenimiento" IS 'Tipo de intervención; texto no blanco sin catálogo adicional. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Mantenimiento"."CURP" IS 'CURP del técnico responsable; 18 caracteres sujetos al patrón del DDL y a referencia obligatoria. Obligatoria (NOT NULL); sin DEFAULT.';

COMMENT ON TABLE "Técnico" IS 'Personal técnico asignado a una sucursal; registra identidad, contratación, salario y especialidad.';
COMMENT ON COLUMN "Técnico"."CURP" IS 'Identificador del técnico; clave primaria de 18 caracteres con el patrón declarado, que no valida una CURP oficial. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Técnico"."idSucursal" IS 'Sucursal existente de asignación del técnico; identificador positivo. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Técnico"."Nombre" IS 'Nombre del técnico; debe contener al menos un carácter no blanco. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Técnico"."ApellidoMaterno" IS 'Apellido materno; debe contener al menos un carácter no blanco. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Técnico"."ApellidoPaterno" IS 'Apellido paterno; debe contener al menos un carácter no blanco. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Técnico"."RFC" IS 'RFC de 13 caracteres sujeto al patrón declarado; no valida su existencia fiscal. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Técnico"."fechaContratación" IS 'Fecha finita de contratación; no puede ser posterior a CURRENT_DATE al validar la fila. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Técnico"."salario" IS 'Salario numérico no negativo y distinto de NaN; el DDL no define periodicidad. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Técnico"."fechaNacimiento" IS 'Fecha finita de nacimiento; no puede ser posterior a CURRENT_DATE al validar la fila. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Técnico"."áreaEspecialidad" IS 'Área de especialidad; texto con al menos un carácter no blanco. Obligatoria (NOT NULL); sin DEFAULT.';

COMMENT ON TABLE "Certificaciones" IS 'Valores de certificación asociados a cada técnico; no constituyen un catálogo independiente.';
COMMENT ON COLUMN "Certificaciones"."CURP" IS 'Técnico propietario de la certificación; referencia obligatoria y componente de la PK. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "Certificaciones"."Certificaciones" IS 'Nombre o descripción no blanca de una certificación; completa la PK y evita repetirla para el mismo técnico. Obligatoria (NOT NULL); sin DEFAULT.';

COMMENT ON TABLE "CorreoElectrónicoTécnico" IS 'Direcciones de correo dependientes del técnico; únicas por propietario y dirección.';
COMMENT ON COLUMN "CorreoElectrónicoTécnico"."CURP" IS 'Técnico propietario del correo; referencia obligatoria y componente de la PK. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "CorreoElectrónicoTécnico"."correoTécnico" IS 'Dirección sin espacios, con una arroba y partes no vacías; el patrón no comprueba la existencia del buzón. Obligatoria (NOT NULL); sin DEFAULT.';

COMMENT ON TABLE "TeléfonoTécnivo" IS 'Teléfonos dependientes del técnico; se conserva el nombre literal TeléfonoTécnivo del esquema anterior.';
COMMENT ON COLUMN "TeléfonoTécnivo"."CURP" IS 'Técnico propietario del teléfono; referencia obligatoria y componente de la PK. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON COLUMN "TeléfonoTécnivo"."telefonoTécnico" IS 'Número de exactamente diez dígitos; completa la PK, sin unicidad global entre técnicos. Obligatoria (NOT NULL); sin DEFAULT.';
COMMENT ON CONSTRAINT "ck_certificacion_tecnico_certificaciones" ON "Certificaciones" IS 'Valida el dominio de los datos: CHECK ("Certificaciones" ~ ''[^[:space:]]''). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_certificacion_tecnico_curp" ON "Certificaciones" IS 'Valida el dominio de los datos: CHECK ("CURP" ~ ''^[A-Z]{4}[0-9]{6}[HM][A-Z]{5}[0-9A-Z]{2}$''). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "fk_certificacion_tecnico" ON "Certificaciones" IS 'La certificación es un valor dependiente de su técnico; se elimina con él y se conserva al corregir la CURP, incluida su PK compuesta. ON DELETE CASCADE; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "pk_certificacion_tecnico" ON "Certificaciones" IS 'Identifica cada fila sin duplicados ni nulos mediante PRIMARY KEY ("CURP", "Certificaciones").';
COMMENT ON CONSTRAINT "ck_correo_tecnico_formato" ON "CorreoElectrónicoTécnico" IS 'Valida el dominio de los datos: CHECK ("correoTécnico" ~ ''^[^[:space:]@]+@[^[:space:]@]+$''). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "fk_correo_tecnico" ON "CorreoElectrónicoTécnico" IS 'El correo depende del técnico; eliminarlo limpia sus contactos y corregir la CURP conserva su asociación. ON DELETE CASCADE; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "pk_correo_tecnico" ON "CorreoElectrónicoTécnico" IS 'Identifica cada fila sin duplicados ni nulos mediante PRIMARY KEY ("CURP", "correoTécnico").';
COMMENT ON CONSTRAINT "ck_juego_costo" ON "Juego" IS 'Valida el dominio de los datos: CHECK ("costo" >= 0). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_juego_id" ON "Juego" IS 'Valida el dominio de los datos: CHECK ("idJuego" > 0). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_juego_nombre" ON "Juego" IS 'Valida el dominio de los datos: CHECK ("nombre" ~ ''[^[:space:]]''). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_juego_tipo" ON "Juego" IS 'Valida el dominio de los datos: CHECK ("idTipo" > 0). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "fk_juego_tipo" ON "Juego" IS 'El tipo es un catálogo compartido; se impide borrarlo mientras clasifique juegos y se propagan correcciones de idTipo. ON DELETE NO ACTION; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "pk_juego" ON "Juego" IS 'Identifica cada fila sin duplicados ni nulos mediante PRIMARY KEY ("idJuego").';
COMMENT ON CONSTRAINT "ck_mantenimiento_curp" ON "Mantenimiento" IS 'Valida el dominio de los datos: CHECK ("CURP" ~ ''^[A-Z]{4}[0-9]{6}[HM][A-Z]{5}[0-9A-Z]{2}$''). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_mantenimiento_descripcion" ON "Mantenimiento" IS 'Valida el dominio de los datos: CHECK ("descripcionProblema" ~ ''[^[:space:]]''). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_mantenimiento_fecha" ON "Mantenimiento" IS 'Valida el dominio de los datos: CHECK (isfinite("fecha") AND "fecha" <= CURRENT_DATE). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_mantenimiento_id" ON "Mantenimiento" IS 'Valida el dominio de los datos: CHECK ("idMantenimiento" > 0). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_mantenimiento_maquina" ON "Mantenimiento" IS 'Valida el dominio de los datos: CHECK ("idMaquina" > 0). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_mantenimiento_tipo" ON "Mantenimiento" IS 'Valida el dominio de los datos: CHECK ("tipoMantenimiento" ~ ''[^[:space:]]''). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "fk_mantenimiento_maquina" ON "Mantenimiento" IS 'El mantenimiento es historial del equipo: impide borrar la máquina referenciada y propaga correcciones de su identificador a la PK compuesta. ON DELETE NO ACTION; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "fk_mantenimiento_tecnico" ON "Mantenimiento" IS 'Se conserva la atribución del mantenimiento al técnico; se impide borrar al responsable y se propagan correcciones de CURP. ON DELETE NO ACTION; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "pk_mantenimiento" ON "Mantenimiento" IS 'Identifica cada fila sin duplicados ni nulos mediante PRIMARY KEY ("idMaquina", "idMantenimiento").';
COMMENT ON CONSTRAINT "ck_maquina_estado" ON "Máquina" IS 'Valida el dominio de los datos: CHECK ("estado" ~ ''[^[:space:]]''). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_maquina_id" ON "Máquina" IS 'Valida el dominio de los datos: CHECK ("idMaquina" > 0). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_maquina_juego" ON "Máquina" IS 'Valida el dominio de los datos: CHECK ("idJuego" > 0). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_maquina_sucursal" ON "Máquina" IS 'Valida el dominio de los datos: CHECK ("idSucursal" > 0). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "fk_maquina_juego" ON "Máquina" IS 'El juego clasifica equipos con existencia propia; no se eliminan máquinas al borrar su juego y se propagan correcciones de idJuego. ON DELETE NO ACTION; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "fk_maquina_sucursal" ON "Máquina" IS 'Una sucursal no debe borrar equipos como efecto secundario; se impide eliminarla mientras tenga máquinas y se propaga su identificador. ON DELETE NO ACTION; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "pk_maquina" ON "Máquina" IS 'Identifica cada fila sin duplicados ni nulos mediante PRIMARY KEY ("idMaquina").';
COMMENT ON CONSTRAINT "ck_telefono_tecnico_formato" ON "TeléfonoTécnivo" IS 'Valida el dominio de los datos: CHECK ("telefonoTécnico" ~ ''^[0-9]{10}$''). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "fk_telefono_tecnico" ON "TeléfonoTécnivo" IS 'El teléfono depende del técnico; eliminarlo limpia sus contactos y corregir la CURP conserva su asociación. ON DELETE CASCADE; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "pk_telefono_tecnico" ON "TeléfonoTécnivo" IS 'Identifica cada fila sin duplicados ni nulos mediante PRIMARY KEY ("CURP", "telefonoTécnico").';
COMMENT ON CONSTRAINT "ck_tecnico_apellido_materno" ON "Técnico" IS 'Valida el dominio de los datos: CHECK ("ApellidoMaterno" ~ ''[^[:space:]]''). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_tecnico_apellido_paterno" ON "Técnico" IS 'Valida el dominio de los datos: CHECK ("ApellidoPaterno" ~ ''[^[:space:]]''). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_tecnico_curp" ON "Técnico" IS 'Valida el dominio de los datos: CHECK ("CURP" ~ ''^[A-Z]{4}[0-9]{6}[HM][A-Z]{5}[0-9A-Z]{2}$''). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_tecnico_especialidad" ON "Técnico" IS 'Valida el dominio de los datos: CHECK ("áreaEspecialidad" ~ ''[^[:space:]]''). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_tecnico_fecha_contratacion" ON "Técnico" IS 'Valida el dominio de los datos: CHECK (isfinite("fechaContratación") AND "fechaContratación" <= CURRENT_DATE). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_tecnico_fecha_nacimiento" ON "Técnico" IS 'Valida el dominio de los datos: CHECK (isfinite("fechaNacimiento") AND "fechaNacimiento" <= CURRENT_DATE). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_tecnico_nombre" ON "Técnico" IS 'Valida el dominio de los datos: CHECK ("Nombre" ~ ''[^[:space:]]''). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_tecnico_rfc" ON "Técnico" IS 'Valida el dominio de los datos: CHECK ("RFC" ~ ''^[A-ZÑ&]{3,4}[0-9]{6}[A-Z0-9]{3}$''). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_tecnico_salario" ON "Técnico" IS 'Valida el dominio de los datos: CHECK ("salario" >= 0 AND "salario" <> ''NaN''::numeric). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_tecnico_sucursal" ON "Técnico" IS 'Valida el dominio de los datos: CHECK ("idSucursal" > 0). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "fk_tecnico_sucursal" ON "Técnico" IS 'La sucursal no es propietaria de la identidad laboral del técnico; se impide borrarla mientras tenga técnicos y se propaga su identificador. ON DELETE NO ACTION; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "pk_tecnico" ON "Técnico" IS 'Identifica cada fila sin duplicados ni nulos mediante PRIMARY KEY ("CURP").';
COMMENT ON CONSTRAINT "ck_tipo_juego_condicion" ON "tipoDeJuego" IS 'Valida el dominio de los datos: CHECK ("condicion" ~ ''[^[:space:]]''). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_tipo_juego_id" ON "tipoDeJuego" IS 'Valida el dominio de los datos: CHECK ("idTipo" > 0). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_tipo_juego_nombre" ON "tipoDeJuego" IS 'Valida el dominio de los datos: CHECK ("nombre" ~ ''[^[:space:]]''). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_tipo_juego_regla" ON "tipoDeJuego" IS 'Valida el dominio de los datos: CHECK ("reglaPuntuacion" ~ ''[^[:space:]]''). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "pk_tipo_juego" ON "tipoDeJuego" IS 'Identifica cada fila sin duplicados ni nulos mediante PRIMARY KEY ("idTipo").';

-- PostgreSQL 18 representa NOT NULL como constraints comentables en pg_constraint.
-- Se usa el catálogo para conservar sus nombres reales, incluidos identificadores con acentos.
DO $$
DECLARE r record;
BEGIN
  FOR r IN
    SELECT k.conname, c.relname, a.attname
    FROM pg_constraint k
    JOIN pg_class c ON c.oid=k.conrelid
    JOIN pg_attribute a ON a.attrelid=c.oid AND a.attnum=k.conkey[1]
    WHERE k.contype='n' AND c.relnamespace='public'::regnamespace
      AND c.relname IN ('tipoDeJuego', 'Juego', 'Máquina', 'Mantenimiento', 'Técnico', 'Certificaciones', 'CorreoElectrónicoTécnico', 'TeléfonoTécnivo')
  LOOP
    EXECUTE format('COMMENT ON CONSTRAINT %I ON public.%I IS %L',
                   r.conname, r.relname, 'Exige un valor no nulo en ' || quote_ident(r.attname) || '.');
  END LOOP;
END $$;



-- 03_premios_canjes_encargados / comentarios.sql
-- Práctica 06 | Módulo 03 | Responsable: Ana
-- Base: ../../base/DDL_practica05.sql con politicas.sql ya aplicado.
-- Aplicar después de las políticas para no perder comentarios al recrear FK.

-- Tablas y columnas
COMMENT ON TABLE "Premio" IS 'Catálogo de premios que los clientes pueden canjear con los puntos de su tarjeta.';
COMMENT ON COLUMN "Premio"."idPremio" IS 'Identificador positivo del premio; llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Premio"."valorAproximado" IS 'Valor monetario aproximado del premio, entero no negativo; se conserva la unidad del esquema original. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Premio"."puntosNecesarios" IS 'Puntos que se descuentan por cada unidad canjeada, enteros positivos. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Premio"."nombre" IS 'Nombre del premio, con al menos un carácter distinto de espacio. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Premio"."categoría" IS 'Categoría del premio como texto no vacío; sin catálogo impuesto. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Premio"."rangoEdad" IS 'Rango de edad al que se dirige el premio como texto no vacío; sin catálogo impuesto. Obligatorio (NOT NULL); sin valor predeterminado.';

COMMENT ON TABLE "Canje" IS 'Historial de canjes de premios: cliente, sucursal, premio y encargado que intervinieron, con los puntos utilizados; se conserva frente al borrado de sus referencias.';
COMMENT ON COLUMN "Canje"."idCanje" IS 'Identificador positivo del canje; llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Canje"."idSucursal" IS 'Sucursal donde se realizó el canje; referencia a SUCURSAL. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Canje"."idCliente" IS 'Cliente que realizó el canje; referencia a Cliente. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Canje"."idPremio" IS 'Premio entregado; referencia a Premio. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Canje"."CURP" IS 'CURP del encargado de premios que atendió el canje; debe existir en Encargado de premios. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Canje"."hora" IS 'Hora del canje, sin zona horaria (time). Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Canje"."puntosUtilizados" IS 'Puntos descontados en el canje, enteros positivos. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Canje"."cantidadPremios" IS 'Unidades del premio entregadas, enteros positivos. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Canje"."fecha" IS 'Fecha finita del canje; el esquema no prohíbe fechas futuras. Obligatorio (NOT NULL); sin valor predeterminado.';

COMMENT ON TABLE "Disponer" IS 'Existencia actual de cada premio en cada sucursal; una fila por pareja sucursal-premio de la relación M:N.';
COMMENT ON COLUMN "Disponer"."idSucursal" IS 'Sucursal que tiene el premio; referencia a SUCURSAL y parte de la llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Disponer"."idPremio" IS 'Premio del que se registra la existencia; referencia a Premio y parte de la llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Disponer"."cantidadDisponible" IS 'Unidades disponibles en la sucursal, enteros no negativos; 0 indica que no hay existencia. Obligatorio (NOT NULL); sin valor predeterminado.';

COMMENT ON TABLE "Encargado de premios" IS 'Personal de sucursal que atiende los canjes de premios; se identifica por su CURP.';
COMMENT ON COLUMN "Encargado de premios"."CURP" IS 'CURP de 18 caracteres del encargado; llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Encargado de premios"."idSucursal" IS 'Sucursal a la que está adscrito el encargado; referencia a SUCURSAL. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Encargado de premios"."Nombre" IS 'Nombre del encargado, con al menos un carácter distinto de espacio. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Encargado de premios"."ApellidoMaterno" IS 'Apellido materno del encargado, no vacío. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Encargado de premios"."ApellidoPaterno" IS 'Apellido paterno del encargado, no vacío. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Encargado de premios"."RFC" IS 'RFC de 13 caracteres del encargado; único entre encargados. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Encargado de premios"."fechaContratación" IS 'Fecha finita de contratación, no posterior al día actual. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Encargado de premios"."salario" IS 'Salario con dos decimales, no negativo. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Encargado de premios"."fechaNacimiento" IS 'Fecha de nacimiento finita, no posterior al día actual. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "Encargado de premios"."horarioTrabajo" IS 'Hora de inicio del turno; solo se admiten las 07:00 y las 15:00. Obligatorio (NOT NULL); sin valor predeterminado.';

COMMENT ON TABLE "CorreoElectrónicoEncargado" IS 'Direcciones de correo de cada encargado de premios; dependientes de su propietario.';
COMMENT ON COLUMN "CorreoElectrónicoEncargado"."CURP" IS 'Encargado propietario; parte de la llave primaria y referencia a Encargado de premios. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "CorreoElectrónicoEncargado"."correoEncargado" IS 'Dirección de correo; parte de la llave primaria. Un @, sin espacios y con ambas partes no vacías; no certifica la existencia del buzón. Obligatorio (NOT NULL); sin valor predeterminado.';

COMMENT ON TABLE "TeléfonoEncargado" IS 'Números telefónicos de cada encargado de premios; dependientes de su propietario.';
COMMENT ON COLUMN "TeléfonoEncargado"."CURP" IS 'Encargado propietario; parte de la llave primaria y referencia a Encargado de premios. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "TeléfonoEncargado"."telefonoEncargado" IS 'Número de exactamente diez dígitos; parte de la llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';

-- Restricciones: Premio
COMMENT ON CONSTRAINT "pk_premio" ON "Premio" IS 'Llave primaria: idPremio identifica de forma única cada premio.';
COMMENT ON CONSTRAINT "ck_premio_id" ON "Premio" IS 'Exige idPremio mayor que cero.';
COMMENT ON CONSTRAINT "ck_premio_valor" ON "Premio" IS 'Exige valorAproximado no negativo.';
COMMENT ON CONSTRAINT "ck_premio_puntos" ON "Premio" IS 'Exige puntosNecesarios mayor que cero.';
COMMENT ON CONSTRAINT "ck_premio_nombre" ON "Premio" IS 'Exige nombre con al menos un carácter distinto de espacio.';
COMMENT ON CONSTRAINT "ck_premio_categoria" ON "Premio" IS 'Exige categoría con al menos un carácter distinto de espacio.';
COMMENT ON CONSTRAINT "ck_premio_edad" ON "Premio" IS 'Exige rangoEdad con al menos un carácter distinto de espacio.';
COMMENT ON CONSTRAINT "Premio_idPremio_not_null" ON "Premio" IS 'Exige un valor no nulo en "idPremio".';
COMMENT ON CONSTRAINT "Premio_valorAproximado_not_null" ON "Premio" IS 'Exige un valor no nulo en "valorAproximado".';
COMMENT ON CONSTRAINT "Premio_puntosNecesarios_not_null" ON "Premio" IS 'Exige un valor no nulo en "puntosNecesarios".';
COMMENT ON CONSTRAINT "Premio_nombre_not_null" ON "Premio" IS 'Exige un valor no nulo en "nombre".';
COMMENT ON CONSTRAINT "Premio_categoría_not_null" ON "Premio" IS 'Exige un valor no nulo en "categoría".';
COMMENT ON CONSTRAINT "Premio_rangoEdad_not_null" ON "Premio" IS 'Exige un valor no nulo en "rangoEdad".';

-- Restricciones: Canje
COMMENT ON CONSTRAINT "pk_canje" ON "Canje" IS 'Llave primaria: idCanje identifica de forma única cada canje.';
COMMENT ON CONSTRAINT "ck_canje_id" ON "Canje" IS 'Exige idCanje mayor que cero.';
COMMENT ON CONSTRAINT "ck_canje_sucursal" ON "Canje" IS 'Exige idSucursal mayor que cero.';
COMMENT ON CONSTRAINT "ck_canje_cliente" ON "Canje" IS 'Exige idCliente mayor que cero.';
COMMENT ON CONSTRAINT "ck_canje_premio" ON "Canje" IS 'Exige idPremio mayor que cero.';
COMMENT ON CONSTRAINT "ck_canje_curp" ON "Canje" IS 'Exige el formato de CURP: cuatro letras, seis dígitos, H o M, cinco letras y dos caracteres alfanuméricos.';
COMMENT ON CONSTRAINT "ck_canje_puntos" ON "Canje" IS 'Exige puntosUtilizados mayor que cero.';
COMMENT ON CONSTRAINT "ck_canje_cantidad" ON "Canje" IS 'Exige cantidadPremios mayor que cero.';
COMMENT ON CONSTRAINT "ck_canje_fecha" ON "Canje" IS 'Exige fecha finita.';
COMMENT ON CONSTRAINT "fk_canje_sucursal" ON "Canje" IS 'Referencia a SUCURSAL(idSucursal). ON DELETE RESTRICT conserva el historial; ON UPDATE CASCADE propaga correcciones del identificador.';
COMMENT ON CONSTRAINT "fk_canje_cliente" ON "Canje" IS 'Referencia a Cliente(idCliente). ON DELETE RESTRICT impide borrar clientes con canjes; ON UPDATE CASCADE propaga correcciones del identificador.';
COMMENT ON CONSTRAINT "fk_canje_premio" ON "Canje" IS 'Referencia a Premio(idPremio). ON DELETE RESTRICT impide borrar premios ya canjeados; ON UPDATE CASCADE propaga correcciones del identificador.';
COMMENT ON CONSTRAINT "fk_canje_encargado" ON "Canje" IS 'Referencia a Encargado de premios(CURP). ON DELETE RESTRICT conserva la atribución del canje; ON UPDATE CASCADE propaga correcciones de CURP.';
COMMENT ON CONSTRAINT "Canje_idCanje_not_null" ON "Canje" IS 'Exige un valor no nulo en "idCanje".';
COMMENT ON CONSTRAINT "Canje_idSucursal_not_null" ON "Canje" IS 'Exige un valor no nulo en "idSucursal".';
COMMENT ON CONSTRAINT "Canje_idCliente_not_null" ON "Canje" IS 'Exige un valor no nulo en "idCliente".';
COMMENT ON CONSTRAINT "Canje_idPremio_not_null" ON "Canje" IS 'Exige un valor no nulo en "idPremio".';
COMMENT ON CONSTRAINT "Canje_CURP_not_null" ON "Canje" IS 'Exige un valor no nulo en "CURP".';
COMMENT ON CONSTRAINT "Canje_hora_not_null" ON "Canje" IS 'Exige un valor no nulo en "hora".';
COMMENT ON CONSTRAINT "Canje_puntosUtilizados_not_null" ON "Canje" IS 'Exige un valor no nulo en "puntosUtilizados".';
COMMENT ON CONSTRAINT "Canje_cantidadPremios_not_null" ON "Canje" IS 'Exige un valor no nulo en "cantidadPremios".';
COMMENT ON CONSTRAINT "Canje_fecha_not_null" ON "Canje" IS 'Exige un valor no nulo en "fecha".';

-- Restricciones: Disponer
COMMENT ON CONSTRAINT "pk_disponer" ON "Disponer" IS 'Llave primaria compuesta: una sola fila por pareja sucursal-premio.';
COMMENT ON CONSTRAINT "ck_disponer_sucursal" ON "Disponer" IS 'Exige idSucursal mayor que cero.';
COMMENT ON CONSTRAINT "ck_disponer_premio" ON "Disponer" IS 'Exige idPremio mayor que cero.';
COMMENT ON CONSTRAINT "ck_disponer_cantidad" ON "Disponer" IS 'Exige cantidadDisponible no negativa.';
COMMENT ON CONSTRAINT "fk_disponer_sucursal" ON "Disponer" IS 'Referencia a SUCURSAL(idSucursal). ON DELETE CASCADE elimina las existencias de una sucursal sin actividad; ON UPDATE CASCADE propaga correcciones del identificador.';
COMMENT ON CONSTRAINT "fk_disponer_premio" ON "Disponer" IS 'Referencia a Premio(idPremio). ON DELETE CASCADE elimina las existencias de un premio sin canjes; ON UPDATE CASCADE propaga correcciones del identificador.';
COMMENT ON CONSTRAINT "Disponer_idSucursal_not_null" ON "Disponer" IS 'Exige un valor no nulo en "idSucursal".';
COMMENT ON CONSTRAINT "Disponer_idPremio_not_null" ON "Disponer" IS 'Exige un valor no nulo en "idPremio".';
COMMENT ON CONSTRAINT "Disponer_cantidadDisponible_not_null" ON "Disponer" IS 'Exige un valor no nulo en "cantidadDisponible".';

-- Restricciones: Encargado de premios
COMMENT ON CONSTRAINT "pkencargadodepremios" ON "Encargado de premios" IS 'Llave primaria: la CURP identifica de forma única a cada encargado.';
COMMENT ON CONSTRAINT "uqencargadodepremiosrfc" ON "Encargado de premios" IS 'Exige RFC único entre encargados.';
COMMENT ON CONSTRAINT "ckencargadopremioscurp" ON "Encargado de premios" IS 'Exige el formato de CURP: cuatro letras, seis dígitos, H o M, cinco letras y dos caracteres alfanuméricos.';
COMMENT ON CONSTRAINT "ckencargadopremiosidsucursalpositivo" ON "Encargado de premios" IS 'Exige idSucursal mayor que cero.';
COMMENT ON CONSTRAINT "ckencargadopremiosnombrenovacio" ON "Encargado de premios" IS 'Exige Nombre no vacío.';
COMMENT ON CONSTRAINT "ckencargadopremiosapellidomaternonovacio" ON "Encargado de premios" IS 'Exige ApellidoMaterno no vacío.';
COMMENT ON CONSTRAINT "ckencargadopremios_pellidopaternonovacio" ON "Encargado de premios" IS 'Exige ApellidoPaterno no vacío.';
COMMENT ON CONSTRAINT "ckencargadopremiosrfc" ON "Encargado de premios" IS 'Exige el formato de RFC: letras, fecha de seis dígitos y homoclave.';
COMMENT ON CONSTRAINT "ckencargadopremiossalariononegativo" ON "Encargado de premios" IS 'Exige salario no negativo y distinto de NaN.';
COMMENT ON CONSTRAINT "ckencargadopremiosfechacontrataciónfutura" ON "Encargado de premios" IS 'Exige fechaContratación finita y no posterior al día actual.';
COMMENT ON CONSTRAINT "ck_ncargadopremiosfechanacimientonofutura" ON "Encargado de premios" IS 'Exige fechaNacimiento finita y no posterior al día actual.';
COMMENT ON CONSTRAINT "ckencargadopremioshorariotrabajo" ON "Encargado de premios" IS 'Exige horarioTrabajo igual a 07:00:00 o 15:00:00.';
COMMENT ON CONSTRAINT "fkencargadopremiossucursal" ON "Encargado de premios" IS 'Referencia a SUCURSAL(idSucursal). ON DELETE RESTRICT impide borrar sucursales con encargados; ON UPDATE CASCADE propaga correcciones del identificador.';
COMMENT ON CONSTRAINT "Encargado de premios_CURP_not_null" ON "Encargado de premios" IS 'Exige un valor no nulo en "CURP".';
COMMENT ON CONSTRAINT "Encargado de premios_idSucursal_not_null" ON "Encargado de premios" IS 'Exige un valor no nulo en "idSucursal".';
COMMENT ON CONSTRAINT "Encargado de premios_Nombre_not_null" ON "Encargado de premios" IS 'Exige un valor no nulo en "Nombre".';
COMMENT ON CONSTRAINT "Encargado de premios_ApellidoMaterno_not_null" ON "Encargado de premios" IS 'Exige un valor no nulo en "ApellidoMaterno".';
COMMENT ON CONSTRAINT "Encargado de premios_ApellidoPaterno_not_null" ON "Encargado de premios" IS 'Exige un valor no nulo en "ApellidoPaterno".';
COMMENT ON CONSTRAINT "Encargado de premios_RFC_not_null" ON "Encargado de premios" IS 'Exige un valor no nulo en "RFC".';
COMMENT ON CONSTRAINT "Encargado de premios_fechaContratación_not_null" ON "Encargado de premios" IS 'Exige un valor no nulo en "fechaContratación".';
COMMENT ON CONSTRAINT "Encargado de premios_salario_not_null" ON "Encargado de premios" IS 'Exige un valor no nulo en "salario".';
COMMENT ON CONSTRAINT "Encargado de premios_fechaNacimiento_not_null" ON "Encargado de premios" IS 'Exige un valor no nulo en "fechaNacimiento".';
COMMENT ON CONSTRAINT "Encargado de premios_horarioTrabajo_not_null" ON "Encargado de premios" IS 'Exige un valor no nulo en "horarioTrabajo".';

-- Restricciones: CorreoElectrónicoEncargado
COMMENT ON CONSTRAINT "pk_correo_encargado" ON "CorreoElectrónicoEncargado" IS 'Llave primaria compuesta: un correo no se repite para el mismo encargado.';
COMMENT ON CONSTRAINT "ck_correo_encargado_formato" ON "CorreoElectrónicoEncargado" IS 'Comprobación básica de correo: un @, partes no vacías y sin espacios; no verifica la existencia del buzón.';
COMMENT ON CONSTRAINT "fk_correo_encargado" ON "CorreoElectrónicoEncargado" IS 'Referencia a Encargado de premios(CURP). ON DELETE CASCADE elimina los correos con su encargado; ON UPDATE CASCADE propaga correcciones de CURP.';
COMMENT ON CONSTRAINT "CorreoElectrónicoEncargado_CURP_not_null" ON "CorreoElectrónicoEncargado" IS 'Exige un valor no nulo en "CURP".';
COMMENT ON CONSTRAINT "CorreoElectrónicoEncargado_correoEncargado_not_null" ON "CorreoElectrónicoEncargado" IS 'Exige un valor no nulo en "correoEncargado".';

-- Restricciones: TeléfonoEncargado
COMMENT ON CONSTRAINT "pk_telefono_encargado" ON "TeléfonoEncargado" IS 'Llave primaria compuesta: un teléfono no se repite para el mismo encargado.';
COMMENT ON CONSTRAINT "ck_telefono_encargado_formato" ON "TeléfonoEncargado" IS 'Exige telefonoEncargado de exactamente diez dígitos.';
COMMENT ON CONSTRAINT "fk_telefono_encargado" ON "TeléfonoEncargado" IS 'Referencia a Encargado de premios(CURP). ON DELETE CASCADE elimina los teléfonos con su encargado; ON UPDATE CASCADE propaga correcciones de CURP.';
COMMENT ON CONSTRAINT "TeléfonoEncargado_CURP_not_null" ON "TeléfonoEncargado" IS 'Exige un valor no nulo en "CURP".';
COMMENT ON CONSTRAINT "TeléfonoEncargado_telefonoEncargado_not_null" ON "TeléfonoEncargado" IS 'Exige un valor no nulo en "telefonoEncargado".';



-- 04_sucursales_operaciones / comentarios.sql
-- Práctica 06 | Módulo 04 | Yahir
-- Ejecutar después de politicas.sql. Incluye NOT NULL de PostgreSQL 18.

COMMENT ON TABLE "SUCURSAL" IS 'Sucursal del centro de entretenimiento; sus visitas, recargas y horarios dependen de ella.';
COMMENT ON COLUMN "SUCURSAL"."idSucursal" IS 'Identificador positivo de la sucursal; llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "SUCURSAL"."nombre" IS 'Nombre de la sucursal, con al menos un carácter distinto de espacio. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "SUCURSAL"."teléfono" IS 'Teléfono de contacto de exactamente diez dígitos. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "SUCURSAL"."calle" IS 'Calle del domicilio, con al menos un carácter distinto de espacio. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "SUCURSAL"."númeroExterior" IS 'Número exterior entero no negativo. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "SUCURSAL"."númeroInterior" IS 'Número interior entero no negativo. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "SUCURSAL"."colonia" IS 'Colonia del domicilio, con al menos un carácter distinto de espacio. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "SUCURSAL"."estado" IS 'Estado de la República, con al menos un carácter distinto de espacio. Obligatorio (NOT NULL); sin valor predeterminado.';

COMMENT ON TABLE "HORARIO_SUCURSAL" IS 'Horarios de atención de cada sucursal; dependen de la sucursal y se eliminan con ella.';
COMMENT ON COLUMN "HORARIO_SUCURSAL"."idSucursal" IS 'Sucursal a la que pertenece el horario; parte de la llave primaria y referencia a SUCURSAL. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "HORARIO_SUCURSAL"."horario" IS 'Texto descriptivo del horario de atención; parte de la llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';

COMMENT ON TABLE "VISITA" IS 'Historial de visitas de una tarjeta a una sucursal; se conserva ante el borrado de sus referencias.';
COMMENT ON COLUMN "VISITA"."idCliente" IS 'Primer componente de la referencia compuesta a Tarjeta y de la llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "VISITA"."numeroTarjeta" IS 'Segundo componente de la referencia compuesta a Tarjeta y de la llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "VISITA"."idSucursal" IS 'Sucursal visitada; referencia a SUCURSAL y componente de la llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "VISITA"."idVisita" IS 'Identificador positivo de la visita dentro de la llave primaria compuesta. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "VISITA"."fecha" IS 'Fecha finita de la visita; el esquema no prohíbe fechas futuras. Obligatorio (NOT NULL); sin valor predeterminado.';

COMMENT ON TABLE "RECARGA" IS 'Historial de recargas monetarias por sucursal y tarjeta; conserva la atribución al cajero.';
COMMENT ON COLUMN "RECARGA"."idCliente" IS 'Primer componente de la referencia compuesta a Tarjeta y de la llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "RECARGA"."numeroTarjeta" IS 'Segundo componente de la referencia compuesta a Tarjeta y de la llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "RECARGA"."idSucursal" IS 'Sucursal donde se realizó la recarga; referencia a SUCURSAL y componente de la llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "RECARGA"."idRecarga" IS 'Identificador positivo de la recarga dentro de la llave primaria compuesta. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "RECARGA"."CURP" IS 'CURP del cajero que procesó la recarga; referencia a Cajero y componente de la llave primaria. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "RECARGA"."monto" IS 'Monto entero no negativo recargado. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "RECARGA"."fecha" IS 'Fecha finita de la recarga; el esquema no prohíbe fechas futuras. Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "RECARGA"."hora" IS 'Hora de la recarga con zona horaria (timetz). Obligatorio (NOT NULL); sin valor predeterminado.';
COMMENT ON COLUMN "RECARGA"."métodoAbono" IS 'Método de abono registrado, texto no vacío; sin catálogo impuesto. Obligatorio (NOT NULL); sin valor predeterminado.';

COMMENT ON CONSTRAINT "SUCURSAL_idSucursal_not_null" ON "SUCURSAL" IS 'Exige un valor no nulo en "idSucursal".';
COMMENT ON CONSTRAINT "SUCURSAL_nombre_not_null" ON "SUCURSAL" IS 'Exige un valor no nulo en nombre.';
COMMENT ON CONSTRAINT "SUCURSAL_teléfono_not_null" ON "SUCURSAL" IS 'Exige un valor no nulo en "teléfono".';
COMMENT ON CONSTRAINT "SUCURSAL_calle_not_null" ON "SUCURSAL" IS 'Exige un valor no nulo en calle.';
COMMENT ON CONSTRAINT "SUCURSAL_númeroExterior_not_null" ON "SUCURSAL" IS 'Exige un valor no nulo en "númeroExterior".';
COMMENT ON CONSTRAINT "SUCURSAL_númeroInterior_not_null" ON "SUCURSAL" IS 'Exige un valor no nulo en "númeroInterior".';
COMMENT ON CONSTRAINT "SUCURSAL_colonia_not_null" ON "SUCURSAL" IS 'Exige un valor no nulo en colonia.';
COMMENT ON CONSTRAINT "SUCURSAL_estado_not_null" ON "SUCURSAL" IS 'Exige un valor no nulo en estado.';

COMMENT ON CONSTRAINT "ck_sucursal_id" ON "SUCURSAL" IS 'Valida el dominio de los datos: CHECK (("idSucursal" > 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_sucursal_nombre" ON "SUCURSAL" IS 'Valida el dominio de los datos: CHECK ((("nombre")::text ~ ''[^[:space:]]''::text)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_sucursal_telefono" ON "SUCURSAL" IS 'Valida el dominio de los datos: CHECK (("teléfono" ~ ''^[0-9]{10}$''::text)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_sucursal_calle" ON "SUCURSAL" IS 'Valida el dominio de los datos: CHECK ((("calle")::text ~ ''[^[:space:]]''::text)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_sucursal_num_ext" ON "SUCURSAL" IS 'Valida el dominio de los datos: CHECK (("númeroExterior" >= 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_sucursal_num_int" ON "SUCURSAL" IS 'Valida el dominio de los datos: CHECK (("númeroInterior" >= 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_sucursal_colonia" ON "SUCURSAL" IS 'Valida el dominio de los datos: CHECK ((("colonia")::text ~ ''[^[:space:]]''::text)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_sucursal_codigo" ON "SUCURSAL" IS 'Valida el dominio de los datos: CHECK ((("estado")::text ~ ''[^[:space:]]''::text)). No sustituye la obligatoriedad de las columnas.';

COMMENT ON CONSTRAINT "pk_sucursal" ON "SUCURSAL" IS 'Identifica cada fila sin duplicados ni nulos mediante PRIMARY KEY ("idSucursal").';

COMMENT ON CONSTRAINT "HORARIO_SUCURSAL_idSucursal_not_null" ON "HORARIO_SUCURSAL" IS 'Exige un valor no nulo en "idSucursal".';
COMMENT ON CONSTRAINT "HORARIO_SUCURSAL_horario_not_null" ON "HORARIO_SUCURSAL" IS 'Exige un valor no nulo en horario.';

COMMENT ON CONSTRAINT "ck_horario_sucursal_id" ON "HORARIO_SUCURSAL" IS 'Valida el dominio de los datos: CHECK (("idSucursal" > 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_horario_sucursal_texto" ON "HORARIO_SUCURSAL" IS 'Valida el dominio de los datos: CHECK ((("horario")::text ~ ''[^[:space:]]''::text)). No sustituye la obligatoriedad de las columnas.';

COMMENT ON CONSTRAINT "fk_horario_sucursal" ON "HORARIO_SUCURSAL" IS 'El horario es dependiente de la sucursal: eliminar la sucursal elimina sus horarios y una corrección del identificador se propaga. ON DELETE CASCADE; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "pk_horario_sucursal" ON "HORARIO_SUCURSAL" IS 'Identifica cada fila sin duplicados ni nulos mediante PRIMARY KEY ("idSucursal", "horario").';

COMMENT ON CONSTRAINT "VISITA_idCliente_not_null" ON "VISITA" IS 'Exige un valor no nulo en "idCliente".';
COMMENT ON CONSTRAINT "VISITA_numeroTarjeta_not_null" ON "VISITA" IS 'Exige un valor no nulo en "numeroTarjeta".';
COMMENT ON CONSTRAINT "VISITA_idSucursal_not_null" ON "VISITA" IS 'Exige un valor no nulo en "idSucursal".';
COMMENT ON CONSTRAINT "VISITA_idVisita_not_null" ON "VISITA" IS 'Exige un valor no nulo en "idVisita".';
COMMENT ON CONSTRAINT "VISITA_fecha_not_null" ON "VISITA" IS 'Exige un valor no nulo en fecha.';

COMMENT ON CONSTRAINT "ck_visita_cliente" ON "VISITA" IS 'Valida el dominio de los datos: CHECK (("idCliente" > 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_visita_tarjeta" ON "VISITA" IS 'Valida el dominio de los datos: CHECK (("numeroTarjeta" > 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_visita_sucursal" ON "VISITA" IS 'Valida el dominio de los datos: CHECK (("idSucursal" > 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_visita_id" ON "VISITA" IS 'Valida el dominio de los datos: CHECK (("idVisita" > 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_visita_fecha" ON "VISITA" IS 'Valida el dominio de los datos: CHECK (isfinite("fecha")). No sustituye la obligatoriedad de las columnas.';

COMMENT ON CONSTRAINT "fk_visita_tarjeta" ON "VISITA" IS 'La visita registra el uso de la tarjeta: se impide eliminar una tarjeta con visitas y se propagan correcciones de la pareja de identificadores. ON DELETE RESTRICT; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "fk_visita_sucursal" ON "VISITA" IS 'La visita conserva el registro por sucursal: se impide eliminar una sucursal con visitas asociadas y se propagan correcciones del identificador. ON DELETE RESTRICT; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "pk_visita" ON "VISITA" IS 'Identifica cada fila sin duplicados ni nulos mediante PRIMARY KEY ("idCliente", "numeroTarjeta", "idSucursal", "idVisita").';

COMMENT ON CONSTRAINT "RECARGA_idCliente_not_null" ON "RECARGA" IS 'Exige un valor no nulo en "idCliente".';
COMMENT ON CONSTRAINT "RECARGA_numeroTarjeta_not_null" ON "RECARGA" IS 'Exige un valor no nulo en "numeroTarjeta".';
COMMENT ON CONSTRAINT "RECARGA_idSucursal_not_null" ON "RECARGA" IS 'Exige un valor no nulo en "idSucursal".';
COMMENT ON CONSTRAINT "RECARGA_idRecarga_not_null" ON "RECARGA" IS 'Exige un valor no nulo en "idRecarga".';
COMMENT ON CONSTRAINT "RECARGA_CURP_not_null" ON "RECARGA" IS 'Exige un valor no nulo en "CURP".';
COMMENT ON CONSTRAINT "RECARGA_monto_not_null" ON "RECARGA" IS 'Exige un valor no nulo en monto.';
COMMENT ON CONSTRAINT "RECARGA_fecha_not_null" ON "RECARGA" IS 'Exige un valor no nulo en fecha.';
COMMENT ON CONSTRAINT "RECARGA_hora_not_null" ON "RECARGA" IS 'Exige un valor no nulo en hora.';
COMMENT ON CONSTRAINT "RECARGA_métodoAbono_not_null" ON "RECARGA" IS 'Exige un valor no nulo en "métodoAbono".';

COMMENT ON CONSTRAINT "ck_recarga_cliente" ON "RECARGA" IS 'Valida el dominio de los datos: CHECK (("idCliente" > 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_recarga_tarjeta" ON "RECARGA" IS 'Valida el dominio de los datos: CHECK (("numeroTarjeta" > 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_recarga_sucursal" ON "RECARGA" IS 'Valida el dominio de los datos: CHECK (("idSucursal" > 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_recarga_id" ON "RECARGA" IS 'Valida el dominio de los datos: CHECK (("idRecarga" > 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_recarga_curp" ON "RECARGA" IS 'Valida el dominio de los datos: CHECK ((("CURP")::text ~ ''[^[:space:]]''::text)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_recarga_monto" ON "RECARGA" IS 'Valida el dominio de los datos: CHECK (("monto" >= 0)). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_recarga_fecha" ON "RECARGA" IS 'Valida el dominio de los datos: CHECK (isfinite("fecha")). No sustituye la obligatoriedad de las columnas.';
COMMENT ON CONSTRAINT "ck_recarga_metodo" ON "RECARGA" IS 'Valida el dominio de los datos: CHECK ((("métodoAbono")::text ~ ''[^[:space:]]''::text)). No sustituye la obligatoriedad de las columnas.';

COMMENT ON CONSTRAINT "fk_recarga_tarjeta" ON "RECARGA" IS 'La recarga es un movimiento monetario: se protege el historial ante el borrado de la tarjeta y se propagan correcciones de la pareja de identificadores. ON DELETE RESTRICT; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "fk_recarga_sucursal" ON "RECARGA" IS 'Se preserva el historial de recargas por sucursal: se impide eliminar una sucursal con recargas y se propagan correcciones del identificador. ON DELETE RESTRICT; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "fk_recarga_cajero" ON "RECARGA" IS 'La recarga documenta quién procesó el cobro: se impide eliminar un cajero con recargas y se propagan correcciones de CURP. ON DELETE RESTRICT; ON UPDATE CASCADE; comprobación no diferible.';
COMMENT ON CONSTRAINT "pk_recarga" ON "RECARGA" IS 'Identifica cada fila sin duplicados ni nulos mediante PRIMARY KEY ("idCliente", "numeroTarjeta", "idSucursal", "idRecarga", "CURP").';



-- 05_personal_administracion / comentarios.sql
-- Módulo 05 | Responsable: Diego
-- Aplicar después de las políticas para no perder comentarios al recrear FK.
-- Completar COMMENT ON TABLE, COLUMN y CONSTRAINT de todos los objetos propios.
-- Describir finalidad, significado de columnas y reglas de las restricciones.
-- Consultar nombres de constraints en ../../base/DDL_practica05.sql.

-- 1. TABLA Genrente
COMMENT ON TABLE "Genrente" IS
'Contiene la información personal, laboral y profesional de los gerentes. Cada gerente pertenece a una sucursal.';

COMMENT ON COLUMN "Genrente"."CURP" IS 'Identificador del gerente y llave primaria de la tabla.';
COMMENT ON COLUMN "Genrente"."idSucursal" IS 'Identificador de la sucursal a la que pertenece el gerente.';
COMMENT ON COLUMN "Genrente"."Nombre" IS 'Nombre del gerente.';
COMMENT ON COLUMN "Genrente"."ApellidoMaterno" IS 'Apellido materno del gerente.';
COMMENT ON COLUMN "Genrente"."ApellidoPaterno" IS 'Apellido paterno del gerente.';
COMMENT ON COLUMN "Genrente"."RFC" IS 'Registro Federal de Contribuyentes del gerente.';
COMMENT ON COLUMN "Genrente"."fechaContratación" IS 'Fecha en la que el gerente fue contratado.';
COMMENT ON COLUMN "Genrente"."salario" IS 'Salario asignado al gerente.';
COMMENT ON COLUMN "Genrente"."fechaNacimiento" IS 'Fecha de nacimiento del gerente.';
COMMENT ON COLUMN "Genrente"."cédulaProfesional" IS 'Número de cédula profesional del gerente.';

-- 2. TABLA Cajero
COMMENT ON TABLE "Cajero" IS
'Contiene la información personal y laboral de los cajeros que trabajan en las sucursales.';

COMMENT ON COLUMN "Cajero"."CURP" IS 'Identificador del cajero y llave primaria de la tabla.';
COMMENT ON COLUMN "Cajero"."idSucursal" IS 'Identificador de la sucursal donde trabaja el cajero.';
COMMENT ON COLUMN "Cajero"."Nombre" IS 'Nombre del cajero.';
COMMENT ON COLUMN "Cajero"."ApellidoMaterno" IS 'Apellido materno del cajero.';
COMMENT ON COLUMN "Cajero"."ApellidoPaterno" IS 'Apellido paterno del cajero.';
COMMENT ON COLUMN "Cajero"."RFC" IS 'Registro Federal de Contribuyentes del cajero.';
COMMENT ON COLUMN "Cajero"."fechaContratación" IS 'Fecha en la que el cajero fue contratado.';
COMMENT ON COLUMN "Cajero"."salario" IS 'Salario asignado al cajero.';
COMMENT ON COLUMN "Cajero"."fechaNacimiento" IS 'Fecha de nacimiento del cajero.';
COMMENT ON COLUMN "Cajero"."horarioTrabajo" IS 'Horario de trabajo asignado al cajero.';

-- 3. TABLA Administrar

COMMENT ON TABLE "Administrar" IS
'Representa la relación entre gerentes y sucursales que administran. Cada gerente y cada sucursal participan como máximo en una asignación.';

COMMENT ON COLUMN "Administrar"."CURP" IS 'CURP del gerente que administra la sucursal.';
COMMENT ON COLUMN "Administrar"."idSucursal" IS 'Identificador de la sucursal administrada.';

-- 4. TABLA CorreoElectrónicoGerente
COMMENT ON TABLE "CorreoElectrónicoGerente" IS
'Almacena las direcciones de correo electrónico correspondientes a los gerentes.';

COMMENT ON COLUMN "CorreoElectrónicoGerente"."CURP" IS 'CURP del gerente propietario del correo electrónico.';
COMMENT ON COLUMN "CorreoElectrónicoGerente"."correoGerente" IS 'Dirección de correo electrónico del gerente.';

-- 5. TABLA TeléfonoGerente
COMMENT ON TABLE "TeléfonoGerente" IS
'Almacena los números telefónicos correspondientes a los gerentes.';

COMMENT ON COLUMN "TeléfonoGerente"."CURP" IS 'CURP del gerente propietario del número telefónico.';
COMMENT ON COLUMN "TeléfonoGerente"."telefonoGerente" IS 'Número telefónico del gerente.';

-- 6. TABLA CorreoElectrónicoCajero
COMMENT ON TABLE "CorreoElectrónicoCajero" IS
'Almacena las direcciones de correo electrónico correspondientes a los cajeros.';

COMMENT ON COLUMN "CorreoElectrónicoCajero"."CURP" IS 'CURP del cajero propietario del correo electrónico.';
COMMENT ON COLUMN "CorreoElectrónicoCajero"."correoCajero" IS 'Dirección de correo electrónico del cajero.';

-- 7. TABLA TeléfonoCajero
COMMENT ON TABLE "TeléfonoCajero" IS
'Almacena los números telefónicos correspondientes a los cajeros.';

COMMENT ON COLUMN "TeléfonoCajero"."CURP" IS 'CURP del cajero propietario del número telefónico.';
COMMENT ON COLUMN "TeléfonoCajero"."telefonoCajero" IS 'Número telefónico del cajero.';

-- 8. RESTRICCIONES NOT NULL DE Genrente
COMMENT ON CONSTRAINT "Genrente_CURP_not_null" ON "Genrente" IS
'Exige que el CURP del gerente no sea nulo.';

COMMENT ON CONSTRAINT "Genrente_idSucursal_not_null" ON "Genrente" IS
'Exige que el gerente tenga asignada una sucursal.';

COMMENT ON CONSTRAINT "Genrente_Nombre_not_null" ON "Genrente" IS
'Exige que el gerente tenga un nombre.';

COMMENT ON CONSTRAINT "Genrente_ApellidoMaterno_not_null" ON "Genrente" IS
'Exige que el gerente tenga un apellido materno.';

COMMENT ON CONSTRAINT "Genrente_ApellidoPaterno_not_null" ON "Genrente" IS
'Exige que el gerente tenga un apellido paterno.';

COMMENT ON CONSTRAINT "Genrente_RFC_not_null" ON "Genrente" IS
'Exige que el gerente tenga un RFC.';

COMMENT ON CONSTRAINT "Genrente_fechaContratación_not_null" ON "Genrente" IS
'Exige que se registre la fecha de contratación del gerente.';

COMMENT ON CONSTRAINT "Genrente_salario_not_null" ON "Genrente" IS
'Exige que se registre el salario del gerente.';

COMMENT ON CONSTRAINT "Genrente_fechaNacimiento_not_null" ON "Genrente" IS
'Exige que se registre la fecha de nacimiento del gerente.';

COMMENT ON CONSTRAINT "Genrente_cédulaProfesional_not_null" ON "Genrente" IS
'Exige que se registre la cédula profesional del gerente.';

-- 9. RESTRICCIONES CHECK DE Genrente

COMMENT ON CONSTRAINT ckgerentecurp ON "Genrente" IS
'Valida que el CURP del gerente cumpla con el formato establecido.';

COMMENT ON CONSTRAINT ckgerenteidsucursalpositivo ON "Genrente" IS
'Valida que el identificador de la sucursal sea positivo.';

COMMENT ON CONSTRAINT ckgerentenombrenovacio ON "Genrente" IS
'Evita que el nombre del gerente sea una cadena vacía o de espacios.';

COMMENT ON CONSTRAINT ckgerenteapellidomaternonovacio ON "Genrente" IS
'Evita que el apellido materno sea una cadena vacía o de espacios.';

COMMENT ON CONSTRAINT ckgerenteapellidopaternonovacio ON "Genrente" IS
'Evita que el apellido paterno sea una cadena vacía o de espacios.';

COMMENT ON CONSTRAINT ckgerenterfc ON "Genrente" IS
'Valida que el RFC del gerente cumpla con el formato establecido.';

COMMENT ON CONSTRAINT ckgerentesalariononegativo ON "Genrente" IS
'Valida que el salario sea mayor o igual a cero y no sea NaN.';

COMMENT ON CONSTRAINT ckgerentefechacontrataciónfutura ON "Genrente" IS
'Valida que la fecha de contratación sea finita y no sea posterior a la fecha actual.';

COMMENT ON CONSTRAINT ckgerentefechanacimientonofutura ON "Genrente" IS
'Valida que la fecha de nacimiento sea finita y no sea posterior a la fecha actual.';

COMMENT ON CONSTRAINT ckgerentecedulaprofesional ON "Genrente" IS
'Valida que la cédula profesional contenga entre siete y ocho dígitos.';

-- 10. LLAVES DE Genrente
COMMENT ON CONSTRAINT pkgerente ON "Genrente" IS
'Llave primaria que identifica de manera única a cada gerente mediante su CURP.';

COMMENT ON CONSTRAINT uqgerenterfc ON "Genrente" IS
'Impide que dos gerentes tengan el mismo RFC.';

COMMENT ON CONSTRAINT fkgerentesucursal ON "Genrente" IS
'Relaciona al gerente con una sucursal. Impide eliminar una sucursal que tenga gerentes asignados y propaga las actualizaciones de su identificador. ON DELETE NO ACTION; ON UPDATE CASCADE.';

-- 11. RESTRICCIONES NOT NULL DE Cajero
COMMENT ON CONSTRAINT "Cajero_CURP_not_null" ON "Cajero" IS
'Exige que el CURP del cajero no sea nulo.';

COMMENT ON CONSTRAINT "Cajero_idSucursal_not_null" ON "Cajero" IS
'Exige que el cajero tenga asignada una sucursal.';

COMMENT ON CONSTRAINT "Cajero_Nombre_not_null" ON "Cajero" IS
'Exige que el cajero tenga un nombre.';

COMMENT ON CONSTRAINT "Cajero_ApellidoMaterno_not_null" ON "Cajero" IS
'Exige que el cajero tenga un apellido materno.';

COMMENT ON CONSTRAINT "Cajero_ApellidoPaterno_not_null" ON "Cajero" IS
'Exige que el cajero tenga un apellido paterno.';

COMMENT ON CONSTRAINT "Cajero_RFC_not_null" ON "Cajero" IS
'Exige que el cajero tenga un RFC.';

COMMENT ON CONSTRAINT "Cajero_fechaContratación_not_null" ON "Cajero" IS
'Exige que se registre la fecha de contratación del cajero.';

COMMENT ON CONSTRAINT "Cajero_salario_not_null" ON "Cajero" IS
'Exige que se registre el salario del cajero.';

COMMENT ON CONSTRAINT "Cajero_fechaNacimiento_not_null" ON "Cajero" IS
'Exige que se registre la fecha de nacimiento del cajero.';

COMMENT ON CONSTRAINT "Cajero_horarioTrabajo_not_null" ON "Cajero" IS
'Exige que se registre el horario de trabajo del cajero.';

-- 12. RESTRICCIONES CHECK DE Cajero
COMMENT ON CONSTRAINT ckcajerocurp ON "Cajero" IS
'Valida que el CURP del cajero cumpla con el formato establecido.';

COMMENT ON CONSTRAINT ckcajeroidsucursalpositivo ON "Cajero" IS
'Valida que el identificador de la sucursal sea positivo.';

COMMENT ON CONSTRAINT ckcajeronombrenovacio ON "Cajero" IS
'Evita que el nombre del cajero sea una cadena vacía o de espacios.';

COMMENT ON CONSTRAINT ckcajeroapellidomaternonovacio ON "Cajero" IS
'Evita que el apellido materno sea una cadena vacía o de espacios.';

COMMENT ON CONSTRAINT ckcajeroapellidopaternonovacio ON "Cajero" IS
'Evita que el apellido paterno sea una cadena vacía o de espacios.';

COMMENT ON CONSTRAINT ck_ajerorfc ON "Cajero" IS
'Valida que el RFC del cajero cumpla con el formato establecido.';

COMMENT ON CONSTRAINT ckcajerosalariononegativo ON "Cajero" IS
'Valida que el salario sea mayor o igual a cero y no sea NaN.';

COMMENT ON CONSTRAINT ckgerentefechacontrataciónfutura ON "Cajero" IS
'Valida que la fecha de contratación del cajero sea finita y no sea posterior a la fecha actual.';

COMMENT ON CONSTRAINT ckcajero_echanacimientonofutura ON "Cajero" IS
'Valida que la fecha de nacimiento del cajero sea finita y no sea posterior a la fecha actual.';

COMMENT ON CONSTRAINT ckcajerohorariotrabajo ON "Cajero" IS
'Limita el horario de trabajo del cajero a las 07:00 o a las 15:00 horas.';

-- 13. LLAVES DE Cajero
COMMENT ON CONSTRAINT pkcajero ON "Cajero" IS
'Llave primaria que identifica de manera única a cada cajero mediante su CURP.';

COMMENT ON CONSTRAINT uqcajerorfc ON "Cajero" IS
'Impide que dos cajeros tengan el mismo RFC.';

COMMENT ON CONSTRAINT fkcajerosucursal ON "Cajero" IS
'Relaciona al cajero con una sucursal. Impide eliminar una sucursal que tenga cajeros asignados y propaga las actualizaciones de su identificador. ON DELETE NO ACTION; ON UPDATE CASCADE.';

-- 14. RESTRICCIONES DE Administrar
COMMENT ON CONSTRAINT "Administrar_CURP_not_null" ON "Administrar" IS
'Exige que la relación tenga un gerente asociado.';

COMMENT ON CONSTRAINT "Administrar_idSucursal_not_null" ON "Administrar" IS
'Exige que la relación tenga una sucursal asociada.';

COMMENT ON CONSTRAINT ck_administrar_curp ON "Administrar" IS
'Valida que el CURP del gerente cumpla con el formato establecido.';

COMMENT ON CONSTRAINT ck_administrar_idsucursal_positivo ON "Administrar" IS
'Valida que el identificador de la sucursal sea positivo.';

COMMENT ON CONSTRAINT pkadministrar ON "Administrar" IS
'Llave primaria compuesta por CURP e idSucursal que identifica cada relación de administración.';

COMMENT ON CONSTRAINT uqadministrarsucursal ON "Administrar" IS
'Impide que una sucursal tenga más de un gerente asignado en esta relación.';

COMMENT ON CONSTRAINT uqadministrargerente ON "Administrar" IS
'Impide que un gerente tenga más de una sucursal asignada en esta relación.';

COMMENT ON CONSTRAINT fkadministrargerente ON "Administrar" IS
'Relaciona la asignación administrativa con un gerente. Elimina la relación cuando se elimina al gerente y propaga las correcciones de CURP. ON DELETE CASCADE; ON UPDATE CASCADE.';

COMMENT ON CONSTRAINT fkadministrarsucursal ON "Administrar" IS
'Relaciona la asignación administrativa con una sucursal. Elimina la relación cuando se elimina la sucursal y propaga las correcciones de su identificador. ON DELETE CASCADE; ON UPDATE CASCADE.';

-- 15. RESTRICCIONES DE CorreoElectrónicoGerente
COMMENT ON CONSTRAINT "CorreoElectrónicoGerente_CURP_not_null" ON "CorreoElectrónicoGerente" IS
'Exige que cada correo electrónico esté asociado con un gerente.';

COMMENT ON CONSTRAINT "CorreoElectrónicoGerente_correoGerente_not_null" ON "CorreoElectrónicoGerente" IS
'Exige que se registre una dirección de correo electrónico.';

COMMENT ON CONSTRAINT ck_correo_gerente_formato ON "CorreoElectrónicoGerente" IS
'Valida que el correo del gerente contenga una dirección con formato básico y sin espacios.';

COMMENT ON CONSTRAINT pk_correo_gerente ON "CorreoElectrónicoGerente" IS
'Llave primaria compuesta por CURP y correoGerente para identificar cada correo de un gerente.';

COMMENT ON CONSTRAINT fk_correo_gerente ON "CorreoElectrónicoGerente" IS
'Relaciona el correo electrónico con su gerente. Elimina el contacto al eliminar al gerente y propaga las correcciones de CURP. ON DELETE CASCADE; ON UPDATE CASCADE.';

-- 16. RESTRICCIONES DE TeléfonoGerente
COMMENT ON CONSTRAINT "TeléfonoGerente_CURP_not_null" ON "TeléfonoGerente" IS
'Exige que cada número telefónico esté asociado con un gerente.';

COMMENT ON CONSTRAINT "TeléfonoGerente_telefonoGerente_not_null" ON "TeléfonoGerente" IS
'Exige que se registre un número telefónico.';

COMMENT ON CONSTRAINT ck_telefono_gerente_formato ON "TeléfonoGerente" IS
'Valida que el teléfono del gerente contenga exactamente diez dígitos.';

COMMENT ON CONSTRAINT pk_telefono_gerente ON "TeléfonoGerente" IS
'Llave primaria compuesta por CURP y telefonoGerente para identificar cada teléfono de un gerente.';

COMMENT ON CONSTRAINT fk_telefono_gerente ON "TeléfonoGerente" IS
'Relaciona el teléfono con su gerente. Elimina el contacto al eliminar al gerente y propaga las correcciones de CURP. ON DELETE CASCADE; ON UPDATE CASCADE.';

-- 17. RESTRICCIONES DE CorreoElectrónicoCajero
COMMENT ON CONSTRAINT "CorreoElectrónicoCajero_CURP_not_null" ON "CorreoElectrónicoCajero" IS
'Exige que cada correo electrónico esté asociado con un cajero.';

COMMENT ON CONSTRAINT "CorreoElectrónicoCajero_correoCajero_not_null" ON "CorreoElectrónicoCajero" IS
'Exige que se registre una dirección de correo electrónico.';

COMMENT ON CONSTRAINT ck_correo_cajero_formato ON "CorreoElectrónicoCajero" IS
'Valida que el correo del cajero contenga una dirección con formato básico y sin espacios.';

COMMENT ON CONSTRAINT pk_correo_cajero ON "CorreoElectrónicoCajero" IS
'Llave primaria compuesta por CURP y correoCajero para identificar cada correo de un cajero.';

COMMENT ON CONSTRAINT fk_correo_cajero ON "CorreoElectrónicoCajero" IS
'Relaciona el correo electrónico con su cajero. Elimina el contacto al eliminar al cajero y propaga las correcciones de CURP. ON DELETE CASCADE; ON UPDATE CASCADE.';

-- 18. RESTRICCIONES DE TeléfonoCajero
COMMENT ON CONSTRAINT "TeléfonoCajero_CURP_not_null" ON "TeléfonoCajero" IS
'Exige que cada número telefónico esté asociado con un cajero.';

COMMENT ON CONSTRAINT "TeléfonoCajero_telefonoCajero_not_null" ON "TeléfonoCajero" IS
'Exige que se registre un número telefónico.';

COMMENT ON CONSTRAINT ck_telefono_cajero_formato ON "TeléfonoCajero" IS
'Valida que el teléfono del cajero contenga exactamente diez dígitos.';

COMMENT ON CONSTRAINT pk_telefono_cajero ON "TeléfonoCajero" IS
'Llave primaria compuesta por CURP y telefonoCajero para identificar cada teléfono de un cajero.';

COMMENT ON CONSTRAINT fk_telefono_cajero ON "TeléfonoCajero" IS
'Relaciona el teléfono con su cajero. Elimina el contacto al eliminar al cajero y propaga las correcciones de CURP. ON DELETE CASCADE; ON UPDATE CASCADE.';



COMMIT;

BEGIN;


-- 01_sucursales_personal
-- Complemento de la Práctica 08. Una gerencia por sede y por gerente.
-- Se conservan las tablas y claves del modelo de la Práctica 05.
ALTER TABLE "SUCURSAL" ADD CONSTRAINT fk_sucursal_gerencia
    FOREIGN KEY ("idSucursal") REFERENCES "Administrar" ("idSucursal")
    DEFERRABLE INITIALLY DEFERRED;
ALTER TABLE "Genrente" ADD CONSTRAINT fk_gerente_administracion
    FOREIGN KEY ("CURP") REFERENCES "Administrar" ("CURP")
    DEFERRABLE INITIALLY DEFERRED;


-- 02_clientes_tarjetas
-- Clientes y tarjetas
-- Se conservan las claves que comparten clientes, recargas, canjes y partidas.
ALTER TABLE "Tarjeta" DROP CONSTRAINT ck_tarjeta_costo,
    ADD CONSTRAINT ck_tarjeta_costo CHECK ("costoAdquisición" = 20);
COMMENT ON CONSTRAINT ck_tarjeta_costo ON "Tarjeta" IS
'El precio de emisión es de 20 pesos. La recarga inicial de 10 se registra aparte.';

-- Regla del Caso de Uso: varias partidas en la misma sucursal y fecha cuentan como una sola visita.
-- La PK incluye idVisita, así que por sí sola no impide dos visitas de una tarjeta en una sucursal el mismo día.
ALTER TABLE "VISITA" ADD CONSTRAINT uq_visita_dia
    UNIQUE ("idCliente", "numeroTarjeta", "idSucursal", "fecha");

-- Apoya los conteos mensuales de visitas (consultas Q05 y Q06).
CREATE INDEX idx_visita_fecha ON "VISITA" ("fecha");

COMMENT ON CONSTRAINT uq_visita_dia ON "VISITA" IS
'Una tarjeta registra a lo más una visita por sucursal y día: UNIQUE (idCliente, numeroTarjeta, idSucursal, fecha).';
COMMENT ON INDEX idx_visita_fecha IS
'Acelera las agregaciones de visitas por mes y por periodo.';


-- 03_juegos_mantenimiento
-- Juegos y mantenimiento
-- Crear las tablas y restricciones a cargo del módulo.
-- Registrar las dependencias entre módulos en acuerdos.md.
-- Complemento de la Práctica 08. Juego y mantenimiento.
-- Se conservan las tablas y restricciones de la Práctica 05.

-- El catálogo solo admite los 4 tipos de juego del sistema
ALTER TABLE "tipoDeJuego"
    ADD CONSTRAINT ck_tipo_juego_id_rango
    CHECK ("idTipo" BETWEEN 801 AND 804);

-- El costo de un juego debe ser múltiplo de 10
ALTER TABLE "Juego"
    ADD CONSTRAINT ck_juego_costo_multiplo
    CHECK ("costo" % 10 = 0);

    -- Dominios posibles para estado de máquina y tipo de mantenimiento
ALTER TABLE "Máquina"
    ADD CONSTRAINT ck_maquina_estado_valores
    CHECK ("estado" IN ('Activa', 'En mantenimiento', 'Fuera de servicio'));

ALTER TABLE "Mantenimiento"
    ADD CONSTRAINT ck_mantenimiento_tipo_valores
    CHECK ("tipoMantenimiento" IN ('Preventivo', 'Correctivo'));


-- 04_recargas_pagos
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


-- 05_premios_canjes
-- Complemento de la Práctica 08. Se conservan Premio, Disponer y Canje,
-- sus claves y las políticas de referencias de la Práctica 06.
ALTER TABLE "Premio"
    DROP CONSTRAINT ck_premio_puntos,
    ADD CONSTRAINT ck_premio_puntos CHECK ("puntosNecesarios" >= 20),
    ADD CONSTRAINT ck_premio_categoria_puntos CHECK (
        ("categoría" = 'Premios Bajos' AND "puntosNecesarios" BETWEEN 20 AND 1000)
        OR ("categoría" = 'Premios Medios' AND "puntosNecesarios" BETWEEN 1001 AND 3999)
        OR ("categoría" = 'Premios Grandes' AND "puntosNecesarios" >= 4000)
    ),
    ADD CONSTRAINT ck_premio_rango_edad
        CHECK ("rangoEdad" IN ('Infantil', 'Juvenil', 'Adulto'));

COMMENT ON CONSTRAINT ck_premio_categoria_puntos ON "Premio" IS
'Bandas del Caso de Uso: bajos 20-1000, medios 1001-3999 y grandes desde 4000 puntos.';
-- valorAproximado se conserva por premio: el caso habla de un valor aproximado
-- del 50 %, no de una igualdad monetaria exacta para todos los artículos.

COMMIT;
