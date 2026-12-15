-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict vgD56ns98dPXmYYQ9n6nueeHxkiBGEuNfJ0agJaxtp7ucd1oewsnZkX5iUxhIxH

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
-- Name: fn_sl_reporte_preview_paralelo(integer, timestamp without time zone, timestamp without time zone); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_preview_paralelo(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) RETURNS TABLE(paralelo text, materia text, solicitudes bigint, asistencia numeric, inasistencia numeric)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        v.paralelo::TEXT AS paralelo,
        v.asignatura::TEXT AS materia,
        COUNT(DISTINCT v.idsolicitudrefuerzo)::BIGINT AS solicitudes,
        COALESCE(ROUND(100.0 * COUNT(CASE WHEN v.asistencia = true  THEN 1 END) / NULLIF(COUNT(v.idasistencia), 0), 1), 0)::NUMERIC AS asistencia,
        COALESCE(ROUND(100.0 * COUNT(CASE WHEN v.asistencia = false THEN 1 END) / NULLIF(COUNT(v.idasistencia), 0), 1), 0)::NUMERIC AS inasistencia
    FROM reforzamiento.vw_sl_base_asistencias_completa v
    WHERE v.idperiodo = p_periodo_id AND v.paralelo IS NOT NULL
      AND (p_date_from IS NULL OR v.fechahoracreacion >= p_date_from)
      AND (p_date_to IS NULL OR v.fechahoracreacion <= p_date_to)
    GROUP BY v.idparalelo, v.paralelo, v.idasignatura, v.asignatura
    ORDER BY v.paralelo, v.asignatura;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_preview_paralelo(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict vgD56ns98dPXmYYQ9n6nueeHxkiBGEuNfJ0agJaxtp7ucd1oewsnZkX5iUxhIxH

