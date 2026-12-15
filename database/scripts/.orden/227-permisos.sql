-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 5VhgZWaIGKi3Cv8rc9OWhaIPj57gnZ0FmPdqV8v0pbM843US6qSCy9U0LUmEHKT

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
-- Name: PROCEDURE sp_up_auditoriaacceso(IN p_idauditoriaacceso integer, IN p_accion character varying); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE seguridad.sp_up_auditoriaacceso(IN p_idauditoriaacceso integer, IN p_accion character varying) TO role_estudiante;
GRANT ALL ON PROCEDURE seguridad.sp_up_auditoriaacceso(IN p_idauditoriaacceso integer, IN p_accion character varying) TO role_docente;


--
-- PostgreSQL database dump complete
--

\unrestrict 5VhgZWaIGKi3Cv8rc9OWhaIPj57gnZ0FmPdqV8v0pbM843US6qSCy9U0LUmEHKT

