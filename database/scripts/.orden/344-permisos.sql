-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict 7VTtGDbC4CFWnvUUmslaYNWfy2zj9pBjqMMT65NeG1mWx59dSboF46quPTIbSCe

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
-- Name: TABLE tbgeneros; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE general.tbgeneros TO role_administrador;
GRANT SELECT ON TABLE general.tbgeneros TO role_estudiante;
GRANT SELECT ON TABLE general.tbgeneros TO role_coordinador;
GRANT SELECT ON TABLE general.tbgeneros TO role_docente;
GRANT SELECT ON TABLE general.tbgeneros TO role_pruebaprese;


--
-- PostgreSQL database dump complete
--

\unrestrict 7VTtGDbC4CFWnvUUmslaYNWfy2zj9pBjqMMT65NeG1mWx59dSboF46quPTIbSCe

