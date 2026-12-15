-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict gCSL9YUzEiMZT774aGGTsy7PexQCd1BHaOXZtKnszhby3aGQCfmWf2hj7by0DJp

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
-- Name: TABLE tbdetallematricula; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.tbdetallematricula TO role_administrador;
GRANT SELECT ON TABLE academico.tbdetallematricula TO role_estudiante;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE academico.tbdetallematricula TO role_coordinador;
GRANT SELECT ON TABLE academico.tbdetallematricula TO role_docente;
GRANT SELECT ON TABLE academico.tbdetallematricula TO role_pruebaprese;


--
-- PostgreSQL database dump complete
--

\unrestrict gCSL9YUzEiMZT774aGGTsy7PexQCd1BHaOXZtKnszhby3aGQCfmWf2hj7by0DJp

