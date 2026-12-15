-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict s9wmmmr0zp4TAmw2PIGCgnowJ0QMaYNYAvMknZPIbgI47RQVP7P6zvtC1H04x4S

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
-- Name: fn_sl_teacher_session_attendance(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_session_attendance(p_user_id integer, p_scheduled_id integer) RETURNS TABLE(idasistencia integer, idparticipante integer, student_name text, asistencia boolean)
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF NOT reforzamiento.fn_teacher_owns_session(p_user_id, p_scheduled_id) THEN
        RAISE EXCEPTION 'Sesion no encontrada o no pertenece a este docente';
    END IF;

    RETURN QUERY
    SELECT a.idasistencia::INT,
           a.idparticipante::INT,
           CONCAT(u.nombres, ' ', u.apellidos)::TEXT AS student_name,
           a.asistencia
    FROM reforzamiento.tbasistenciasrefuerzos a
    JOIN reforzamiento.tbparticipantes p ON a.idparticipante = p.idparticipante
    JOIN academico.tbestudiantes e ON p.idestudiante = e.idestudiante
    JOIN general.tbusuarios u ON e.idusuario = u.idusuario
    WHERE a.idrefuerzoprogramado = p_scheduled_id
    ORDER BY u.apellidos, u.nombres;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_session_attendance(p_user_id integer, p_scheduled_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict s9wmmmr0zp4TAmw2PIGCgnowJ0QMaYNYAvMknZPIbgI47RQVP7P6zvtC1H04x4S

