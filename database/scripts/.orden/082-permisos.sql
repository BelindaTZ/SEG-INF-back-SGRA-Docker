-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict eJSbomPbD8Kp8NSoWV4tRKSOGWiUivzZaYjmy1OYTv2BfvtqVd3UbA7zyrLa3vD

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
-- Name: FUNCTION fn_sl_mis_solicitudes_ui(p_user_id integer, p_period_id integer, p_status_id integer, p_session_type_id integer, p_subject_id integer, p_search character varying, p_page integer, p_size integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_mis_solicitudes_ui(p_user_id integer, p_period_id integer, p_status_id integer, p_session_type_id integer, p_subject_id integer, p_search character varying, p_page integer, p_size integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_mis_solicitudes_ui(p_user_id integer, p_period_id integer, p_status_id integer, p_session_type_id integer, p_subject_id integer, p_search character varying, p_page integer, p_size integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict eJSbomPbD8Kp8NSoWV4tRKSOGWiUivzZaYjmy1OYTv2BfvtqVd3UbA7zyrLa3vD

