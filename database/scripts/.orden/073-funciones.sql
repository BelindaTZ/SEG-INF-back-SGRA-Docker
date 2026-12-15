-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict gz7FfsRGz67QZqpe5YeUTj6Ykuhf1i7cFyjvorI3E5P72a76CxfG3xKfeUvehH2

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
-- Name: fn_sl_historial_solicitudes_estudiante_ui(integer, integer, integer, integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_historial_solicitudes_estudiante_ui(p_user_id integer, p_period_id integer DEFAULT NULL::integer, p_page integer DEFAULT 1, p_size integer DEFAULT 10, p_status_id integer DEFAULT NULL::integer) RETURNS TABLE(idsolicitudrefuerzo integer, fechahoracreacion timestamp without time zone, asignatura text, temario text, unidad smallint, docente text, tipo text, estado_id integer, estado text, motivo text, diasolicitado smallint, total_count bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
    v_period_id  INTEGER;
    v_offset     INTEGER;
BEGIN
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN RETURN; END IF;

    IF p_period_id IS NOT NULL THEN
        v_period_id := p_period_id;
    ELSE
        -- Si no se indica periodo, mostrar todos
        v_period_id := NULL;
    END IF;

    v_offset := (p_page - 1) * p_size;

    RETURN QUERY
    WITH filtered AS (
        SELECT
            sr.idsolicitudrefuerzo,
            sr.fechahoracreacion,
            a.asignatura::TEXT                                  AS asignatura,
            sr.motivo::TEXT                                     AS temario,
            a.semestre                                          AS unidad,
            CONCAT(u.nombres, ' ', u.apellidos)::TEXT          AS docente,
            ts.tiposesion::TEXT                                 AS tipo,
            esr.idestadosolicitudrefuerzo                       AS estado_id,
            esr.nombreestado::TEXT                              AS estado,
            sr.motivo::TEXT                                     AS motivo,
            0::SMALLINT                                        AS diasolicitado
        FROM reforzamiento.tbsolicitudesrefuerzos sr
        JOIN reforzamiento.tbestadossolicitudesrefuerzos esr
            ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
        JOIN reforzamiento.tbtipossesiones ts
            ON ts.idtiposesion = sr.idtiposesion
        JOIN academico.tbasignaturas a
            ON a.idasignatura = sr.idasignatura
        JOIN academico.tbdocentes d
            ON d.iddocente = sr.iddocente
        JOIN general.tbusuarios u
            ON u.idusuario = d.idusuario
        WHERE sr.idestudiante = v_student_id
          AND (v_period_id IS NULL OR sr.idperiodo = v_period_id)
          AND (p_status_id IS NULL OR sr.idestadosolicitudrefuerzo = p_status_id)
    )
    SELECT
        f.idsolicitudrefuerzo,
        f.fechahoracreacion,
        f.asignatura,
        f.temario,
        f.unidad,
        f.docente,
        f.tipo,
        f.estado_id,
        f.estado,
        f.motivo,
        f.diasolicitado,
        COUNT(*) OVER()::BIGINT AS total_count
    FROM filtered f
    ORDER BY f.fechahoracreacion DESC
    LIMIT p_size OFFSET v_offset;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_historial_solicitudes_estudiante_ui(p_user_id integer, p_period_id integer, p_page integer, p_size integer, p_status_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict gz7FfsRGz67QZqpe5YeUTj6Ykuhf1i7cFyjvorI3E5P72a76CxfG3xKfeUvehH2

