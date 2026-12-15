-- AuthServiceImpl consulta estas tablas con el datasource inicial, antes
-- de poder abrir la conexión PostgreSQL propia del usuario autenticado.
GRANT SELECT ON TABLE
    seguridad.tbaccesos,
    seguridad.tbusuariosroles,
    seguridad.tbroles,
    general.tbusuarios
TO sgra_app;
