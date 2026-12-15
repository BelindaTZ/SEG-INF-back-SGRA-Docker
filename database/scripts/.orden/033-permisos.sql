-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 3jle9mfOV1ZPnjZgzAWAIRdbNaGxe4eISrbP4mxNeCc0g0zTC28fSZYvipbKdO8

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
-- Name: PROCEDURE sp_in_carga_docente(IN p_json_data jsonb, INOUT p_mensaje character varying, INOUT p_exito boolean); Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE academico.sp_in_carga_docente(IN p_json_data jsonb, INOUT p_mensaje character varying, INOUT p_exito boolean) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict 3jle9mfOV1ZPnjZgzAWAIRdbNaGxe4eISrbP4mxNeCc0g0zTC28fSZYvipbKdO8

