-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict Uzfwqz0toah85MgtPTt4J0w9WpzlpIOhIuJPIpzdGgfHnaUEdOLK14E1LFZMCxI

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
-- Name: PROCEDURE sp_in_carga_detalle_matricula(IN p_json_data jsonb, OUT p_mensaje character varying, OUT p_exito boolean); Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE academico.sp_in_carga_detalle_matricula(IN p_json_data jsonb, OUT p_mensaje character varying, OUT p_exito boolean) TO role_coordinador;
GRANT ALL ON PROCEDURE academico.sp_in_carga_detalle_matricula(IN p_json_data jsonb, OUT p_mensaje character varying, OUT p_exito boolean) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict Uzfwqz0toah85MgtPTt4J0w9WpzlpIOhIuJPIpzdGgfHnaUEdOLK14E1LFZMCxI

