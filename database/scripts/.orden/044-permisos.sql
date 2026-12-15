-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict XH6kP8svrzLJ00gsdbaizmCRmB9DoE6IWmDmd4ikmmTYP7gJGJEtckYftbaEA9l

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
-- Name: PROCEDURE sp_sv_configrespaldolocal(IN p_ruta text, IN p_idusuario integer, IN p_master_key text); Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE general.sp_sv_configrespaldolocal(IN p_ruta text, IN p_idusuario integer, IN p_master_key text) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict XH6kP8svrzLJ00gsdbaizmCRmB9DoE6IWmDmd4ikmmTYP7gJGJEtckYftbaEA9l

