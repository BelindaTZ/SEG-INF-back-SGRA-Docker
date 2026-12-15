-- Hibernate carga estas relaciones inversas al materializar al usuario
-- autenticado con el datasource inicial. No se otorgan permisos de escritura.
GRANT SELECT ON TABLE
    academico.tbcoordinaciones,
    academico.tbestudiantes,
    academico.tbdocentes,
    reforzamiento.tbgestorareastrabajos,
    seguridad.tbusuariosgestionusuarios
TO sgra_app;
