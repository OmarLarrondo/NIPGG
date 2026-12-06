-- x. Total de recargas de noviembre de 2026
SELECT COALESCE(SUM(r."monto"), 0) AS total_recargas_mxn
FROM "RECARGA" AS r
WHERE r."fecha" >= DATE '2026-11-01'
  AND r."fecha" <  DATE '2026-12-01';
