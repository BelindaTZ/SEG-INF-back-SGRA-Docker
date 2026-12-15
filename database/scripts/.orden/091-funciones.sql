-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 2JdnKjH4dAoo6puRTk91qWcybs8egkze6VjEBeepGbeFRzheU1YgYQMLaVFI2gf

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
-- Name: fn_sl_reporte_preview_asignatura(integer, timestamp without time zone, timestamp without time zone); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_preview_asignatura(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) RETURNS TABLE(asignatura text, "totalMateria" bigint, pendientes bigint, gestionadas bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        v.asignatura::TEXT,
        COUNT(v.idsolicitudrefuerzo)::BIGINT AS "totalMateria",
        COALESCE(SUM(CASE WHEN v.estado_solicitud = 'Pendiente' THEN 1 ELSE 0 END), 0)::BIGINT AS pendientes,
        COALESCE(SUM(CASE WHEN v.estado_solicitud != 'Pendiente' THEN 1 ELSE 0 END), 0)::BIGINT AS gestionadas
    FROM reforzamiento.vw_sl_base_solicitudes v
    WHERE v.idperiodo = p_periodo_id
      -- Aquí se aplican los filtros dinámicos que envíe tu backend
      AND (p_date_from IS NULL OR v.fechahoracreacion >= p_date_from)
      AND (p_date_to IS NULL OR v.fechahoracreacion <= p_date_to)
    GROUP BY v.idasignatura, v.asignatura 
    ORDER BY "totalMateria" DESC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_preview_asignatura(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 2JdnKjH4dAoo6puRTk91qWcybs8egkze6VjEBeepGbeFRzheU1YgYQMLaVFI2gf

