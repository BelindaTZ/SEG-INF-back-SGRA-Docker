-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict KruYmL60m1qPERSYcUUCOL3K4iVZbeewcSEqh5dfg6H4wbEDhkbfHhtcrjxqI30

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
-- Name: FUNCTION fn_sl_teacher_session_history_page(p_user_id integer, p_page integer, p_size integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_page(p_user_id integer, p_page integer, p_size integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_page(p_user_id integer, p_page integer, p_size integer) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_session_history_page(p_user_id integer, p_page integer, p_size integer) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict KruYmL60m1qPERSYcUUCOL3K4iVZbeewcSEqh5dfg6H4wbEDhkbfHhtcrjxqI30

