-- El procedimiento existente guarda la ruta local con privilegios del
-- invocador, que es el datasource principal del backend.
GRANT SELECT, INSERT, UPDATE ON TABLE general.tbconfigrespaldolocal TO sgra_app;
