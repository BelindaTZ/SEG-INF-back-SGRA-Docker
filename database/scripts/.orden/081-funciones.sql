-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict TjvUqbzkwqNV2eN5hlgrRdqQ0iPHB6bhb6TpbU8pam1eUdigCIuAjgLYKmSqvld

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
-- Name: fn_sl_mis_solicitudes_ui(integer, integer, integer, integer, integer, character varying, integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_mis_solicitudes_ui(p_user_id integer, p_period_id integer DEFAULT NULL::integer, p_status_id integer DEFAULT NULL::integer, p_session_type_id integer DEFAULT NULL::integer, p_subject_id integer DEFAULT NULL::integer, p_search character varying DEFAULT NULL::character varying, p_page integer DEFAULT 1, p_size integer DEFAULT 10) RETURNS TABLE(idsolicitudrefuerzo integer, fecha_hora timestamp without time zone, asignatura_codigo text, asignatura_nombre text, tema text, docente text, tipo text, estado text, total_count bigint, franja_dia text, franja_inicio time without time zone, franja_fin time without time zone)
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
        SELECT p.idperiodo INTO v_period_id
        FROM academico.tbperiodos p
        WHERE p.estado = true AND CURRENT_DATE BETWEEN p.fechainicio AND p.fechafin
        LIMIT 1;
    END IF;

    v_offset := (p_page - 1) * p_size;

    RETURN QUERY
    WITH filtered AS (
        SELECT sr.idsolicitudrefuerzo,
               sr.fechahoracreacion                   AS fecha_hora,
               sr.idasignatura::TEXT                  AS asignatura_codigo,
               a.asignatura::TEXT                     AS asignatura_nombre,
               sr.motivo::TEXT                        AS tema,
               CONCAT(u.nombres, ' ', u.apellidos)::TEXT AS docente,
               ts.tiposesion::TEXT                    AS tipo,
               esr.nombreestado::TEXT                 AS estado,
               CASE sr.diasemana_preferida
                   WHEN 1 THEN 'Lunes'
                   WHEN 2 THEN 'Martes'
                   WHEN 3 THEN 'Miercoles'
                   WHEN 4 THEN 'Jueves'
                   WHEN 5 THEN 'Viernes'
                   WHEN 6 THEN 'Sabado'
                   ELSE NULL
               END::TEXT                              AS franja_dia,
               fh.horainicio                          AS franja_inicio,
               fh.horariofin                          AS franja_fin
        FROM reforzamiento.tbsolicitudesrefuerzos sr
                 JOIN reforzamiento.tbestadossolicitudesrefuerzos esr
                      ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
                 JOIN reforzamiento.tbtipossesiones ts ON ts.idtiposesion = sr.idtiposesion
                 JOIN academico.tbasignaturas a ON a.idasignatura = sr.idasignatura
                 JOIN academico.tbdocentes d ON d.iddocente = sr.iddocente
                 JOIN general.tbusuarios u ON u.idusuario = d.idusuario
                 LEFT JOIN academico.tbfranjashorarias fh
                           ON fh.idfranjahoraria = sr.idfranjahoraria_preferida
        WHERE sr.idestudiante = v_student_id
          AND (v_period_id IS NULL OR sr.idperiodo = v_period_id)
          AND (p_status_id IS NULL OR sr.idestadosolicitudrefuerzo = p_status_id)
          AND (p_session_type_id IS NULL OR sr.idtiposesion = p_session_type_id)
          AND (p_subject_id IS NULL OR sr.idasignatura = p_subject_id)
          AND (p_search IS NULL OR p_search = ''
              OR a.asignatura ILIKE '%' || p_search || '%'
              OR sr.motivo ILIKE '%' || p_search || '%')
    )
    SELECT f.idsolicitudrefuerzo, f.fecha_hora, f.asignatura_codigo, f.asignatura_nombre,
           f.tema, f.docente, f.tipo, f.estado,
           COUNT(*) OVER()::BIGINT AS total_count,
           f.franja_dia, f.franja_inicio, f.franja_fin
    FROM filtered f
    ORDER BY f.fecha_hora DESC
    LIMIT p_size OFFSET v_offset;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_mis_solicitudes_ui(p_user_id integer, p_period_id integer, p_status_id integer, p_session_type_id integer, p_subject_id integer, p_search character varying, p_page integer, p_size integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict TjvUqbzkwqNV2eN5hlgrRdqQ0iPHB6bhb6TpbU8pam1eUdigCIuAjgLYKmSqvld

