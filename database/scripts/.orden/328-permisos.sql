-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict wSZzgcHcHdQoR9LHGp3y0bfaMZVsgc4ZycIoBu3g7HlIvd7NduWoJbkNAotcxBq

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
-- Name: TABLE vw_reporte_coord_docentes; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT ON TABLE academico.vw_reporte_coord_docentes TO role_estudiante;
GRANT SELECT ON TABLE academico.vw_reporte_coord_docentes TO role_docente;
GRANT SELECT,INSERT,UPDATE ON TABLE academico.vw_reporte_coord_docentes TO role_coordinador;
GRANT ALL ON TABLE academico.vw_reporte_coord_docentes TO role_administrador;
GRANT SELECT ON TABLE academico.vw_reporte_coord_docentes TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict wSZzgcHcHdQoR9LHGp3y0bfaMZVsgc4ZycIoBu3g7HlIvd7NduWoJbkNAotcxBq

