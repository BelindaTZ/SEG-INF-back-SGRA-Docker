-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict sMPXPOHn34r3qteoZtP0Lc9PqzIQL1IK2QdTvKHQcCWuG0NWXlaul3tZWvKvCyB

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
-- Name: fn_sl_sesiones_anteriores_estudiante_ui(integer, integer, integer, boolean); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_sesiones_anteriores_estudiante_ui(p_user_id integer, p_page integer DEFAULT 1, p_size integer DEFAULT 10, p_only_attended boolean DEFAULT false) RETURNS TABLE(idrefuerzorealizado integer, asistencia boolean, duracion time without time zone, observacion text, idsolicitudrefuerzo integer, fecha_solicitud timestamp without time zone, asignatura text, temario text, unidad smallint, docente text, tipo text, total_count bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
    v_offset     INTEGER;
BEGIN
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN RETURN; END IF;

    v_offset := (p_page - 1) * p_size;

    RETURN QUERY
    WITH filtered AS (
        SELECT
            rr.idrefuerzorealizado,
            ar.asistencia,
            rr.duracion,
            rr.observacion::TEXT                                AS observacion,
            sr.idsolicitudrefuerzo,
            sr.fechahoracreacion                                AS fecha_solicitud,
            a.asignatura::TEXT                                  AS asignatura,
            sr.motivo::TEXT                                     AS temario,
            a.semestre                                          AS unidad,
            CONCAT(u.nombres, ' ', u.apellidos)::TEXT          AS docente,
            ts.tiposesion::TEXT                                 AS tipo
FROM reforzamiento.tbasistenciasrefuerzos ar
JOIN reforzamiento.tbparticipantes p
    ON p.idparticipante = ar.idparticipante
JOIN reforzamiento.tbrefuerzosprogramados rp
    ON rp.idrefuerzoprogramado = ar.idrefuerzoprogramado   -- ✅ ar SÍ tiene idrefuerzoprogramado
JOIN reforzamiento.tbrefuerzosrealizados rr
    ON rr.idrefuerzoprogramado = rp.idrefuerzoprogramado   -- ✅ relación indirecta

        JOIN reforzamiento.tbdetallesrefuerzosprogramadas drp
            ON drp.idrefuerzoprogramado = rp.idrefuerzoprogramado
        JOIN reforzamiento.tbsolicitudesrefuerzos sr
            ON sr.idsolicitudrefuerzo = drp.idsolicitudrefuerzo
        JOIN academico.tbasignaturas a
            ON a.idasignatura = sr.idasignatura
        JOIN academico.tbdocentes d
            ON d.iddocente = sr.iddocente
        JOIN general.tbusuarios u
            ON u.idusuario = d.idusuario
        JOIN reforzamiento.tbtipossesiones ts
            ON ts.idtiposesion = sr.idtiposesion
        WHERE p.idestudiante = v_student_id
          AND rr.estado = 'F'
          AND drp.estado = true
          AND (NOT p_only_attended OR ar.asistencia = true)
    )
    SELECT
        f.idrefuerzorealizado,
        f.asistencia,
        f.duracion,
        f.observacion,
        f.idsolicitudrefuerzo,
        f.fecha_solicitud,
        f.asignatura,
        f.temario,
        f.unidad,
        f.docente,
        f.tipo,
        COUNT(*) OVER()::BIGINT AS total_count
    FROM filtered f
    ORDER BY f.fecha_solicitud DESC
    LIMIT p_size OFFSET v_offset;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_sesiones_anteriores_estudiante_ui(p_user_id integer, p_page integer, p_size integer, p_only_attended boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict sMPXPOHn34r3qteoZtP0Lc9PqzIQL1IK2QdTvKHQcCWuG0NWXlaul3tZWvKvCyB

