-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 4lDmB1hcsM0PG5wZIbxrELMyYkxJu48u6UeMzO4PKtSrTIHe4w5qLXYpN6FaHCn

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
-- Name: fn_sl_docente_por_asignatura_estudiante(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_docente_por_asignatura_estudiante(p_user_id integer, p_subject_id integer) RETURNS TABLE(iddocente integer, nombre_completo text, correo character varying)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id  INTEGER;
    v_period_id   INTEGER;
    v_parallel_id INTEGER;
BEGIN
    -- Obtener estudiante
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN RETURN; END IF;

    -- Obtener periodo activo
    SELECT p.idperiodo INTO v_period_id
    FROM academico.tbperiodos p
    WHERE p.estado = true
      AND CURRENT_DATE BETWEEN p.fechainicio AND p.fechafin
    LIMIT 1;

    IF v_period_id IS NULL THEN RETURN; END IF;

    -- Obtener el paralelo del estudiante para esta asignatura
    SELECT dm.idparalelo INTO v_parallel_id
    FROM academico.tbdetallematricula dm
    JOIN academico.tbmatriculas m ON m.idmatricula = dm.idmatricula
    WHERE m.idestudiante = v_student_id
      AND dm.idasignatura = p_subject_id
      AND m.idperiodo = v_period_id
      AND dm.estado = true
      AND m.estado = true
    LIMIT 1;

    IF v_parallel_id IS NULL THEN RETURN; END IF;

    -- Buscar el docente asignado a ese paralelo + asignatura + periodo
    RETURN QUERY
    SELECT
        d.iddocente,
        CONCAT(u.nombres, ' ', u.apellidos)::TEXT AS nombre_completo,
        u.correo::VARCHAR
    FROM academico.tbclases c
    JOIN academico.tbdocentes d ON d.iddocente = c.iddocente
    JOIN general.tbusuarios u ON u.idusuario = d.idusuario
    WHERE c.idasignatura = p_subject_id
      AND c.idparalelo = v_parallel_id
      AND c.idperiodo = v_period_id
      AND c.estado = true
      AND d.estado = true
    LIMIT 1;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_docente_por_asignatura_estudiante(p_user_id integer, p_subject_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 4lDmB1hcsM0PG5wZIbxrELMyYkxJu48u6UeMzO4PKtSrTIHe4w5qLXYpN6FaHCn

