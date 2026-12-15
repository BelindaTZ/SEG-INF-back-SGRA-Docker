-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict TLGjtdB7cXhJilXCI1Ti3y486jUHk7DjiH5vfNRqh9Tq8HeLzeReZr1qchHrD0a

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
-- Name: FUNCTION fn_sl_gconfiguracioncorreo(p_filtro_texto text, p_estado boolean); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_sl_gconfiguracioncorreo(p_filtro_texto text, p_estado boolean) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict TLGjtdB7cXhJilXCI1Ti3y486jUHk7DjiH5vfNRqh9Tq8HeLzeReZr1qchHrD0a

