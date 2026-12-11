-- La Práctica 08 trae gerentes y sedes sin filas en Administrar ni horarios.
-- Como dato de prueba, cada gerente empieza administrando su sede de adscripción.
INSERT INTO "Administrar" ("CURP", "idSucursal")
SELECT "CURP", "idSucursal" FROM "Genrente";

INSERT INTO "HORARIO_SUCURSAL" ("idSucursal", "horario")
SELECT "idSucursal", 'Lunes a viernes 07:00-23:00' FROM "SUCURSAL"
UNION ALL
SELECT "idSucursal", 'Sábado y domingo 09:00-21:00' FROM "SUCURSAL";

-- Contactos de ejemplo bajo el dominio reservado .example.
INSERT INTO "CorreoElectrónicoGerente"
SELECT "CURP", lower(trim("CURP")) || '@puellagame.example' FROM "Genrente";
INSERT INTO "TeléfonoGerente"
SELECT "CURP", '000001' || lpad(row_number() OVER (ORDER BY "CURP")::text,4,'0') FROM "Genrente";
INSERT INTO "CorreoElectrónicoCajero"
SELECT "CURP", lower(trim("CURP")) || '@puellagame.example' FROM "Cajero";
INSERT INTO "TeléfonoCajero"
SELECT "CURP", '000002' || lpad(row_number() OVER (ORDER BY "CURP")::text,4,'0') FROM "Cajero";
INSERT INTO "CorreoElectrónicoEncargado"
SELECT "CURP", lower(trim("CURP")) || '@puellagame.example' FROM "Encargado de premios";
INSERT INTO "TeléfonoEncargado"
SELECT "CURP", '000003' || lpad(row_number() OVER (ORDER BY "CURP")::text,4,'0') FROM "Encargado de premios";
INSERT INTO "CorreoElectrónicoTécnico"
SELECT "CURP", lower(trim("CURP")) || '@puellagame.example' FROM "Técnico";
INSERT INTO "TeléfonoTécnivo"
SELECT "CURP", '000004' || lpad(row_number() OVER (ORDER BY "CURP")::text,4,'0') FROM "Técnico";
INSERT INTO "Certificaciones"
SELECT "CURP", 'Seguridad de equipos recreativos' FROM "Técnico";
