-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 7vBAzdngdxfKWnfL2XoCGiHm6dcEodoeJVP3RshecAgbspY0nZswXA41vcpya59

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
-- Name: fn_sl_historial_invitaciones_estudiante(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_historial_invitaciones_estudiante(p_user_id integer) RETURNS TABLE(idparticipante integer, idsolicitudrefuerzo integer, asignatura text, semestre smallint, solicitante text, correo_solicitante character varying, docente text, tipo_sesion character varying, motivo character varying, fecha_solicitud timestamp without time zone, estado_invitacion text, estado_solicitud text, total_invitados bigint, total_aceptados bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
BEGIN
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN RETURN; END IF;

    RETURN QUERY
    SELECT
        p.idparticipante,
        sr.idsolicitudrefuerzo,
        a.asignatura,
        a.semestre,
        CONCAT(u_sol.nombres, ' ', u_sol.apellidos)::TEXT       AS solicitante,
        u_sol.correo::VARCHAR                                    AS correo_solicitante,
        CONCAT(u_doc.nombres, ' ', u_doc.apellidos)::TEXT       AS docente,
        ts.tiposesion::VARCHAR                                   AS tipo_sesion,
        sr.motivo::VARCHAR,
        sr.fechahoracreacion                                     AS fecha_solicitud,
        CASE
            WHEN p.participacion = true THEN 'Aceptada'
            ELSE 'Rechazada'
        END::TEXT                                                 AS estado_invitacion,
        esr.nombreestado::TEXT                                    AS estado_solicitud,  -- ← NUEVO
        (SELECT COUNT(*) FROM reforzamiento.tbparticipantes px
         WHERE px.idsolicitudrefuerzo = sr.idsolicitudrefuerzo)  AS total_invitados,
        (SELECT COUNT(*) FROM reforzamiento.tbparticipantes px
         WHERE px.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
           AND px.participacion = true)                          AS total_aceptados
    FROM reforzamiento.tbparticipantes p
    JOIN reforzamiento.tbsolicitudesrefuerzos sr
        ON sr.idsolicitudrefuerzo = p.idsolicitudrefuerzo
    JOIN academico.tbasignaturas a
        ON a.idasignatura = sr.idasignatura
    JOIN academico.tbestudiantes e_sol
        ON e_sol.idestudiante = sr.idestudiante
    JOIN general.tbusuarios u_sol
        ON u_sol.idusuario = e_sol.idusuario
    JOIN academico.tbdocentes d
        ON d.iddocente = sr.iddocente
    JOIN general.tbusuarios u_doc
        ON u_doc.idusuario = d.idusuario
    JOIN reforzamiento.tbtipossesiones ts
        ON ts.idtiposesion = sr.idtiposesion
    JOIN reforzamiento.tbestadossolicitudesrefuerzos esr          -- ← NUEVO JOIN
        ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
    WHERE p.idestudiante = v_student_id
      AND sr.idestudiante <> v_student_id
      AND p.participacion IS NOT NULL
      AND NOT (p.participacion = false AND EXISTS (
          SELECT 1 FROM reforzamiento.tbestadossolicitudesrefuerzos esr2
          WHERE esr2.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
            AND esr2.nombreestado = 'Pendiente'
      ) AND p.participacion = false)
    ORDER BY sr.fechahoracreacion DESC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_historial_invitaciones_estudiante(p_user_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 7vBAzdngdxfKWnfL2XoCGiHm6dcEodoeJVP3RshecAgbspY0nZswXA41vcpya59

