-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict gtipzTZBLolKiSICkmDej1r3B7DHDYqhpx74hrE7tBdoaTmfXOnXbAlutsZ6F2Y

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
-- Name: fn_sl_asignaturas_estudiante(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_asignaturas_estudiante(p_user_id integer) RETURNS TABLE(idasignatura integer, asignatura text, semestre smallint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
    v_period_id  INTEGER;
BEGIN
    -- Obtener el ID del estudiante a partir del usuario
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN
        RETURN;
    END IF;

    -- Obtener el periodo activo
    SELECT p.idperiodo INTO v_period_id
    FROM academico.tbperiodos p
    WHERE p.estado = true
      AND CURRENT_DATE BETWEEN p.fechainicio AND p.fechafin
    LIMIT 1;

    IF v_period_id IS NULL THEN
        RETURN;
    END IF;

    -- Listar asignaturas matriculadas en el periodo activo
    RETURN QUERY
    SELECT DISTINCT
        a.idasignatura,
        a.asignatura,
        a.semestre
    FROM academico.tbdetallematricula dm
    JOIN academico.tbmatriculas m ON m.idmatricula = dm.idmatricula
    JOIN academico.tbasignaturas a ON a.idasignatura = dm.idasignatura
    WHERE m.idestudiante = v_student_id
      AND m.idperiodo = v_period_id
      AND dm.estado = true
      AND m.estado = true
      AND a.estado = true
    ORDER BY a.semestre, a.asignatura;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_asignaturas_estudiante(p_user_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict gtipzTZBLolKiSICkmDej1r3B7DHDYqhpx74hrE7tBdoaTmfXOnXbAlutsZ6F2Y

