-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict KdAdcpHePg3V7ELTVOeB8y4jubrzAdDEfnV4FrmqtlnwhaobdbgGell8wUkAeSv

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
-- Name: TABLE vw_catalogo_asignaturas_activas; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT ON TABLE academico.vw_catalogo_asignaturas_activas TO role_estudiante;
GRANT SELECT ON TABLE academico.vw_catalogo_asignaturas_activas TO role_docente;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE academico.vw_catalogo_asignaturas_activas TO role_coordinador;
GRANT ALL ON TABLE academico.vw_catalogo_asignaturas_activas TO role_administrador;
GRANT SELECT ON TABLE academico.vw_catalogo_asignaturas_activas TO sgra_app;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE academico.vw_catalogo_asignaturas_activas TO role_admin;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE academico.vw_catalogo_asignaturas_activas TO role_sistema;


--
-- PostgreSQL database dump complete
--

\unrestrict KdAdcpHePg3V7ELTVOeB8y4jubrzAdDEfnV4FrmqtlnwhaobdbgGell8wUkAeSv

