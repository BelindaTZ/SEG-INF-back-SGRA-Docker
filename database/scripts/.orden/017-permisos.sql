-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict NenVbZ1Lvtc9UvJERwobg1DFKhMFue1kc0vToLEPeKC6tFDXLnB5I0tTcEz0mCn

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
-- Name: FUNCTION fn_sl_ids_academicos(p_nombre_carrera character varying, p_nombre_modalidad character varying, p_nombre_periodo character varying); Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON FUNCTION academico.fn_sl_ids_academicos(p_nombre_carrera character varying, p_nombre_modalidad character varying, p_nombre_periodo character varying) TO sgra_app;
GRANT ALL ON FUNCTION academico.fn_sl_ids_academicos(p_nombre_carrera character varying, p_nombre_modalidad character varying, p_nombre_periodo character varying) TO role_coordinador;
GRANT ALL ON FUNCTION academico.fn_sl_ids_academicos(p_nombre_carrera character varying, p_nombre_modalidad character varying, p_nombre_periodo character varying) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict NenVbZ1Lvtc9UvJERwobg1DFKhMFue1kc0vToLEPeKC6tFDXLnB5I0tTcEz0mCn

