-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 7dWKgkngtDUL5Yg7bZJt5jEWY88EQfO2FhMeLu7EIQQfr7EVEGh6sfP4BKeqnHd

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: TABLE vw_materias_matriculadas_activas; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT ON TABLE academico.vw_materias_matriculadas_activas TO role_estudiante;
GRANT SELECT ON TABLE academico.vw_materias_matriculadas_activas TO role_docente;
GRANT SELECT,INSERT,UPDATE ON TABLE academico.vw_materias_matriculadas_activas TO role_coordinador;
GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.vw_materias_matriculadas_activas TO role_administrador;
GRANT SELECT ON TABLE academico.vw_materias_matriculadas_activas TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE academico.vw_materias_matriculadas_activas TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict 7dWKgkngtDUL5Yg7bZJt5jEWY88EQfO2FhMeLu7EIQQfr7EVEGh6sfP4BKeqnHd

