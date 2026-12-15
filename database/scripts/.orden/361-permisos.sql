-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict GrLPjsC3icjNgVSwruVGOhUx1kCCFLeh5PKh4wcDEZeAa3cs9IbhFVBeyLsWegD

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
-- Name: SEQUENCE tbpreferencias_idpreferencia_seq; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE general.tbpreferencias_idpreferencia_seq TO role_administrador;
GRANT SELECT,USAGE ON SEQUENCE general.tbpreferencias_idpreferencia_seq TO role_estudiante;
GRANT ALL ON SEQUENCE general.tbpreferencias_idpreferencia_seq TO role_coordinador;
GRANT SELECT,USAGE ON SEQUENCE general.tbpreferencias_idpreferencia_seq TO role_docente;
GRANT SELECT,USAGE ON SEQUENCE general.tbpreferencias_idpreferencia_seq TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict GrLPjsC3icjNgVSwruVGOhUx1kCCFLeh5PKh4wcDEZeAa3cs9IbhFVBeyLsWegD

