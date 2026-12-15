-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict imRXeGri0cBPkA0jVhukWBDVu2MSi7wkGDFCnZy8HJojW3YKGfrkVK0qakeqxHS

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
-- Name: FUNCTION fn_sl_recursos_por_solicitud_estudiante(p_user_id integer, p_request_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_recursos_por_solicitud_estudiante(p_user_id integer, p_request_id integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_recursos_por_solicitud_estudiante(p_user_id integer, p_request_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict imRXeGri0cBPkA0jVhukWBDVu2MSi7wkGDFCnZy8HJojW3YKGfrkVK0qakeqxHS

