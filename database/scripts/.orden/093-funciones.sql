-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict PTnfbLgQWNbKwRDvNEMJTobzrttH6SIfHVJW3BLiJkxqLXT7HuxTNkXj4eoId6D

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
-- Name: fn_sl_reporte_preview_curso(integer, timestamp without time zone, timestamp without time zone); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_preview_curso(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) RETURNS TABLE(curso text, solicitudes bigint, asistencia numeric, inasistencia numeric)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        (CASE v.semestre
            WHEN 1 THEN '1er Semestre' WHEN 2 THEN '2do Semestre'
            WHEN 3 THEN '3er Semestre' WHEN 4 THEN '4to Semestre'
            WHEN 5 THEN '5to Semestre' WHEN 6 THEN '6to Semestre'
            WHEN 7 THEN '7mo Semestre' WHEN 8 THEN '8vo Semestre'
            WHEN 9 THEN '9no Semestre' WHEN 10 THEN '10mo Semestre'
            ELSE CONCAT(v.semestre::text, 'to Semestre')
        END)::TEXT AS curso,
        COUNT(DISTINCT v.idsolicitudrefuerzo)::BIGINT AS solicitudes,
        COALESCE(ROUND(100.0 * COUNT(CASE WHEN v.asistencia = true  THEN 1 END) / NULLIF(COUNT(v.idasistencia), 0), 1), 0)::NUMERIC AS asistencia,
        COALESCE(ROUND(100.0 * COUNT(CASE WHEN v.asistencia = false THEN 1 END) / NULLIF(COUNT(v.idasistencia), 0), 1), 0)::NUMERIC AS inasistencia
    FROM reforzamiento.vw_sl_base_preview_general v
    WHERE v.idperiodo = p_periodo_id
      AND (p_date_from IS NULL OR v.fechahoracreacion >= p_date_from)
      AND (p_date_to IS NULL OR v.fechahoracreacion <= p_date_to)
    GROUP BY v.semestre
    ORDER BY v.semestre;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_preview_curso(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict PTnfbLgQWNbKwRDvNEMJTobzrttH6SIfHVJW3BLiJkxqLXT7HuxTNkXj4eoId6D

