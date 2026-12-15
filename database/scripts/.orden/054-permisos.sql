-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict DtrhsufFN4C6mf4JiFl1NKbY1iqF8eDujncM5NEkjKcuh0gxFejbaxAzs28hRoo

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
-- Name: FUNCTION fn_in_nueva_solicitud_estudiante_v2(p_user_id integer, p_subject_id integer, p_teacher_id integer, p_session_type_id integer, p_reason character varying, p_period_id integer, p_preferred_day smallint, p_preferred_slot integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_in_nueva_solicitud_estudiante_v2(p_user_id integer, p_subject_id integer, p_teacher_id integer, p_session_type_id integer, p_reason character varying, p_period_id integer, p_preferred_day smallint, p_preferred_slot integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_in_nueva_solicitud_estudiante_v2(p_user_id integer, p_subject_id integer, p_teacher_id integer, p_session_type_id integer, p_reason character varying, p_period_id integer, p_preferred_day smallint, p_preferred_slot integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict DtrhsufFN4C6mf4JiFl1NKbY1iqF8eDujncM5NEkjKcuh0gxFejbaxAzs28hRoo

