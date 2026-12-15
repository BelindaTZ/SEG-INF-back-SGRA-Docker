-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict dU4bb8AcFAZXta2kDMELdgtdPyReAZtMdMhVxZ6mbjArnIQegtnyaFihtfdb3RR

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
-- Name: fn_sl_reporte_preview_estudiante(integer, timestamp without time zone, timestamp without time zone); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_preview_estudiante(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) RETURNS TABLE(estudiante text, solicitudes bigint, materia_refuerzo text, asistencia text)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        CONCAT(v.nombres, ' ', v.apellidos)::TEXT AS estudiante,
        COUNT(DISTINCT v.idsolicitudrefuerzo)::BIGINT AS solicitudes,
        (SELECT v2.asignatura::TEXT
         FROM reforzamiento.vw_sl_base_solicitudes_completa v2
         WHERE v2.idestudiante = v.idestudiante
           AND v2.idperiodo = p_periodo_id
         GROUP BY v2.idasignatura, v2.asignatura
         ORDER BY COUNT(*) DESC LIMIT 1) AS materia_refuerzo,
        COALESCE(CONCAT(ROUND(100.0 * COUNT(CASE WHEN v.asistencia = true THEN 1 END)
            / NULLIF(COUNT(v.idasistencia), 0), 1)::text, '%'), '0%')::TEXT AS asistencia
    FROM reforzamiento.vw_sl_base_preview_general v
    WHERE v.idperiodo = p_periodo_id
      AND (p_date_from IS NULL OR v.fechahoracreacion >= p_date_from)
      AND (p_date_to IS NULL OR v.fechahoracreacion <= p_date_to)
    GROUP BY v.idestudiante, v.nombres, v.apellidos
    ORDER BY solicitudes DESC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_preview_estudiante(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict dU4bb8AcFAZXta2kDMELdgtdPyReAZtMdMhVxZ6mbjArnIQegtnyaFihtfdb3RR

