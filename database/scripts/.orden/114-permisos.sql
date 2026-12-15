-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict uBUZQAIiRDVSbzz9hBBedxYd5cTat103FN7ZuPZjgnBiT8XQAsrLm0TNtqBKlgn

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
-- Name: FUNCTION fn_sl_teacher_availability_for_student(p_teacherid integer, p_periodid integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_availability_for_student(p_teacherid integer, p_periodid integer) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_sl_teacher_availability_for_student(p_teacherid integer, p_periodid integer) TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict uBUZQAIiRDVSbzz9hBBedxYd5cTat103FN7ZuPZjgnBiT8XQAsrLm0TNtqBKlgn

