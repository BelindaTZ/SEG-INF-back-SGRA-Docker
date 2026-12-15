-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 9JN8jFIddNhnJPcmQI3L8XcoDl4rtBcot7LWZhCaXYD6oYC5b2Y8FVfJ6ndpR1W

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
-- Name: TABLE tbestudiantes; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.tbestudiantes TO role_administrador;
GRANT SELECT ON TABLE academico.tbestudiantes TO role_estudiante;
GRANT SELECT,INSERT,UPDATE ON TABLE academico.tbestudiantes TO role_coordinador;
GRANT SELECT ON TABLE academico.tbestudiantes TO role_docente;
GRANT SELECT ON TABLE academico.tbestudiantes TO role_pruebaprese;
GRANT SELECT ON TABLE academico.tbestudiantes TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict 9JN8jFIddNhnJPcmQI3L8XcoDl4rtBcot7LWZhCaXYD6oYC5b2Y8FVfJ6ndpR1W

