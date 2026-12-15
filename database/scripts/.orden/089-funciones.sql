-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict qnpX6H4LVzLsQQAri94MTN5QBwim6q3UDd1yfSJyftcFASZW0CGNN73lhJVyjns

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
-- Name: fn_sl_reporte_detalles_solicitudes(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_detalles_solicitudes(p_periodo_id integer) RETURNS TABLE(request_id integer, created_at text, student_name text, subject_name text, teacher_name text, session_type text, status_name text, reason text)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        v.idsolicitudrefuerzo AS request_id,
        v.fechahoracreacion::TEXT AS created_at,
        v.nombre_estudiante::TEXT AS student_name,
        v.asignatura::TEXT AS subject_name,
        v.nombre_docente::TEXT AS teacher_name,
        v.tiposesion::TEXT AS session_type,
        v.estado_solicitud::TEXT AS status_name,
        v.motivo::TEXT AS reason
    FROM reforzamiento.vw_sl_base_solicitudes_completa v
    WHERE v.idperiodo = p_periodo_id
    ORDER BY v.fechahoracreacion DESC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_detalles_solicitudes(p_periodo_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict qnpX6H4LVzLsQQAri94MTN5QBwim6q3UDd1yfSJyftcFASZW0CGNN73lhJVyjns

