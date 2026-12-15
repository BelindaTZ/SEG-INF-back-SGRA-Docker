-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict vHaH8xXosQJ79pPfwO0ZS4ccUQAkSczNoswik606A16tibMXyc9rsY3UDYn4gkG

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
-- Name: fn_sl_companeros_por_asignatura(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_companeros_por_asignatura(p_subject_id integer, p_current_user_id integer) RETURNS TABLE(student_id integer, full_name text, email character varying)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_period_id INTEGER;
	v_paralelo_id INTEGER;
BEGIN
    -- Obtener periodo activo
    SELECT p.idperiodo INTO v_period_id
    FROM academico.tbperiodos p
    WHERE p.estado = true
      AND CURRENT_DATE BETWEEN p.fechainicio AND p.fechafin
    LIMIT 1;

	-- Obtener el paralelo del estudiante
	SELECT dm.idparalelo INTO v_paralelo_id
	FROM academico.tbmatriculas m
	JOIN academico.tbdetallematricula dm ON m.idmatricula = dm.idmatricula
	JOIN academico.tbestudiantes e ON e.idestudiante = m.idestudiante
	JOIN general.tbusuarios g ON g.idusuario = e.idusuario
	WHERE dm.idasignatura = p_subject_id
	AND g.idusuario = p_current_user_id
	AND m.idperiodo = v_period_id;

    IF v_period_id IS NULL THEN RETURN; END IF;
	IF v_paralelo_id IS NULL THEN RETURN; END IF;
	
    RETURN QUERY
    SELECT DISTINCT
        e.idestudiante AS student_id,
        CONCAT(u.nombres, ' ', u.apellidos)::TEXT AS full_name,
        u.correo::VARCHAR AS email
    FROM academico.tbdetallematricula dm
    JOIN academico.tbmatriculas m ON m.idmatricula = dm.idmatricula
    JOIN academico.tbestudiantes e ON e.idestudiante = m.idestudiante
    JOIN general.tbusuarios u ON u.idusuario = e.idusuario
    WHERE dm.idasignatura = p_subject_id
      AND m.idperiodo = v_period_id
      AND dm.estado = true
      AND m.estado = true
      AND e.estado = true
	  AND dm.idparalelo = v_paralelo_id
      AND e.idusuario != p_current_user_id
    ORDER BY full_name;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_companeros_por_asignatura(p_subject_id integer, p_current_user_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict vHaH8xXosQJ79pPfwO0ZS4ccUQAkSczNoswik606A16tibMXyc9rsY3UDYn4gkG

