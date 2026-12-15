-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict Be3W0gCpAFcqYNE4Rtel8EDTQq2Yhppfy73oIvXI7YFCw3jBuVFtNV7izx5I8OA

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
-- Name: fn_sl_reporte_preview_paralelo_curso(integer, timestamp without time zone, timestamp without time zone); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_preview_paralelo_curso(p_periodo_id integer, p_date_from timestamp without time zone DEFAULT NULL::timestamp without time zone, p_date_to timestamp without time zone DEFAULT NULL::timestamp without time zone) RETURNS TABLE(curso text, paralelo text, solicitudes bigint, asistencia numeric, inasistencia numeric)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        a.semestre::TEXT AS curso,
        pr.paralelo::TEXT AS paralelo,
        COUNT(DISTINCT sr.idsolicitudrefuerzo)::BIGINT AS solicitudes,
        
        -- Cálculo de % de Asistencia
        ROUND(
            COALESCE(
                (COUNT(CASE WHEN ar.asistencia = TRUE THEN 1 END) * 100.0) 
                / NULLIF(COUNT(ar.idasistencia), 0), 
                0
            ), 2
        ) AS asistencia,
        
        -- Cálculo de % de Inasistencia
        ROUND(
            COALESCE(
                (COUNT(CASE WHEN ar.asistencia = FALSE THEN 1 END) * 100.0) 
                / NULLIF(COUNT(ar.idasistencia), 0), 
                0
            ), 2
        ) AS inasistencia

    FROM reforzamiento.tbsolicitudesrefuerzos sr
    
    -- Unir con asignaturas para obtener el semestre (curso)
    JOIN academico.tbasignaturas a 
        ON a.idasignatura = sr.idasignatura
        
    -- Unir con matrículas y detalle para ubicar el paralelo exacto del estudiante en esa asignatura
    JOIN academico.tbmatriculas m 
        ON m.idestudiante = sr.idestudiante 
       AND m.idperiodo = sr.idperiodo 
       AND m.estado = true
    JOIN academico.tbdetallematricula dm 
        ON dm.idmatricula = m.idmatricula 
       AND dm.idasignatura = sr.idasignatura 
       AND dm.estado = true
    JOIN academico.tbparalelos pr 
        ON pr.idparalelo = dm.idparalelo
        
    -- Unir con participantes y sus asistencias para el cálculo final
    LEFT JOIN reforzamiento.tbparticipantes part 
        ON part.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
    LEFT JOIN reforzamiento.tbasistenciasrefuerzos ar 
        ON ar.idparticipante = part.idparticipante

    -- Filtros
    WHERE sr.idperiodo = p_periodo_id
      AND (p_date_from IS NULL OR sr.fechahoracreacion >= p_date_from)
      AND (p_date_to   IS NULL OR sr.fechahoracreacion <= p_date_to)

    -- Agrupación por curso (semestre) y paralelo
    GROUP BY 
        a.semestre, 
        pr.paralelo
    ORDER BY 
        a.semestre, 
        pr.paralelo;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_preview_paralelo_curso(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Be3W0gCpAFcqYNE4Rtel8EDTQq2Yhppfy73oIvXI7YFCw3jBuVFtNV7izx5I8OA

