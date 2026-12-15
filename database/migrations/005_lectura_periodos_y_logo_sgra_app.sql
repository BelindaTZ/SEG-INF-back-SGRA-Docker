-- El listado de periodos y el logo institucional usan el datasource
-- principal del backend (sgra_app), no el pool del usuario autenticado.
-- Se otorga únicamente lectura; no se otorga escritura.
--
-- Precondición: base reconstruida con la línea base 001-004.
-- Impacto: permite GET /api/academic/periods/list-periods y la lectura del
-- logo activo. No modifica datos ni credenciales.
-- Recuperación: REVOKE SELECT ON TABLE ... FROM sgra_app.

BEGIN;

GRANT SELECT ON TABLE academico.tbperiodos TO sgra_app;
GRANT SELECT ON TABLE seguridad.tblogoinstituciones TO sgra_app;
GRANT SELECT ON TABLE general.tbinstituciones TO sgra_app;

COMMIT;
