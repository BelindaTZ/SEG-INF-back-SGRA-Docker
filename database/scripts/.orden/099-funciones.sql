-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict FvITTJ5fm8Kcbj0oapORcXWuw1S8fyA22nCX9L2PZM332hlgYcWcRLLUW9Ul2HJ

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
-- Name: fn_sl_reporte_preview_estudiante_por_materia(integer, text, timestamp without time zone, timestamp without time zone); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_preview_estudiante_por_materia(p_periodo_id integer, p_asignatura text, p_date_from timestamp without time zone DEFAULT NULL::timestamp without time zone, p_date_to timestamp without time zone DEFAULT NULL::timestamp without time zone) RETURNS TABLE(estudiante text, solicitudes bigint, materia_refuerzo text, asistencia text)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        CONCAT(v.nombres, ' ', v.apellidos)::TEXT,
        COUNT(DISTINCT v.idsolicitudrefuerzo)::BIGINT,
        p_asignatura::TEXT,
        COALESCE(
            CONCAT(
                ROUND(
                    100.0 * COUNT(CASE WHEN v.asistencia = true THEN 1 END)
                    / NULLIF(COUNT(v.idasistencia), 0),
                1)::text,
            '%'),
        '0%')::TEXT
    FROM reforzamiento.vw_sl_base_preview_general v
    WHERE v.idperiodo = p_periodo_id
      AND UPPER(v.asignatura) = UPPER(p_asignatura)
      AND (p_date_from IS NULL OR v.fechahoracreacion >= p_date_from)
      AND (p_date_to   IS NULL OR v.fechahoracreacion <= p_date_to)
    GROUP BY v.idestudiante, v.nombres, v.apellidos
    ORDER BY solicitudes DESC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_preview_estudiante_por_materia(p_periodo_id integer, p_asignatura text, p_date_from timestamp without time zone, p_date_to timestamp without time zone) OWNER TO sgra_backup;

--
-- Name: fn_sl_reporte_preview_materia(integer, timestamp without time zone, timestamp without time zone); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_preview_materia(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) RETURNS TABLE(asignatura text, "totalMateria" bigint, pendientes bigint, gestionadas bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        v.asignatura::TEXT AS asignatura,
        COUNT(v.idsolicitudrefuerzo)::BIGINT AS "totalMateria",
        COUNT(CASE WHEN v.estado_solicitud ILIKE '%pendiente%' THEN 1 END)::BIGINT AS pendientes,
        COUNT(CASE WHEN v.estado_solicitud NOT ILIKE '%pendiente%' THEN 1 END)::BIGINT AS gestionadas
    FROM reforzamiento.vw_sl_base_solicitudes_completa v
    WHERE v.idperiodo = p_periodo_id
      AND (p_date_from IS NULL OR v.fechahoracreacion >= p_date_from)
      AND (p_date_to IS NULL OR v.fechahoracreacion <= p_date_to)
    GROUP BY v.idasignatura, v.asignatura
    ORDER BY "totalMateria" DESC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_preview_materia(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict FvITTJ5fm8Kcbj0oapORcXWuw1S8fyA22nCX9L2PZM332hlgYcWcRLLUW9Ul2HJ

