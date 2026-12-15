-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict Sddrdk6ftMDFwX3hFQWT23Rdfw9ApxAc3WQpXX0BsMP3kbo2kfrGiXKuMjbamA5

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
-- Name: fn_sl_invitaciones_grupales_estudiante(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_invitaciones_grupales_estudiante(p_user_id integer) RETURNS TABLE(idparticipante integer, idsolicitudrefuerzo integer, asignatura text, semestre smallint, solicitante text, correo_solicitante character varying, docente text, tipo_sesion character varying, motivo character varying, fecha_solicitud timestamp without time zone, total_invitados bigint, total_aceptados bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
BEGIN
    -- Obtener el ID del estudiante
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
        -- Conteo de invitados totales en esta solicitud
        (SELECT COUNT(*) FROM reforzamiento.tbparticipantes px
         WHERE px.idsolicitudrefuerzo = sr.idsolicitudrefuerzo)  AS total_invitados,
        -- Conteo de aceptados
        (SELECT COUNT(*) FROM reforzamiento.tbparticipantes px
         WHERE px.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
           AND px.participacion = true)                          AS total_aceptados
    FROM reforzamiento.tbparticipantes p
    JOIN reforzamiento.tbsolicitudesrefuerzos sr
        ON sr.idsolicitudrefuerzo = p.idsolicitudrefuerzo
    JOIN reforzamiento.tbestadossolicitudesrefuerzos esr
        ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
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
    WHERE p.idestudiante = v_student_id
      AND p.participacion = false          -- solo invitaciones pendientes
      AND esr.nombreestado = 'Pendiente'   -- solo si la solicitud aún está pendiente
    ORDER BY sr.fechahoracreacion DESC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_invitaciones_grupales_estudiante(p_user_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Sddrdk6ftMDFwX3hFQWT23Rdfw9ApxAc3WQpXX0BsMP3kbo2kfrGiXKuMjbamA5

