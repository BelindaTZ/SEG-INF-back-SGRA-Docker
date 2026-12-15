-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict GTbOpstbwT3xxNuUYsKn9eeg0G0wkI4Kik8jicdZuZtzeesofGQpswC7WHsD1Sj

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
-- Name: FUNCTION fn_vlboolean_docente_clase_asignada(p_identificador character varying, p_id_asignatura integer, p_id_periodo integer, p_id_paralelo integer); Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON FUNCTION academico.fn_vlboolean_docente_clase_asignada(p_identificador character varying, p_id_asignatura integer, p_id_periodo integer, p_id_paralelo integer) TO sgra_app;
GRANT ALL ON FUNCTION academico.fn_vlboolean_docente_clase_asignada(p_identificador character varying, p_id_asignatura integer, p_id_periodo integer, p_id_paralelo integer) TO role_coordinador;
GRANT ALL ON FUNCTION academico.fn_vlboolean_docente_clase_asignada(p_identificador character varying, p_id_asignatura integer, p_id_periodo integer, p_id_paralelo integer) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict GTbOpstbwT3xxNuUYsKn9eeg0G0wkI4Kik8jicdZuZtzeesofGQpswC7WHsD1Sj

