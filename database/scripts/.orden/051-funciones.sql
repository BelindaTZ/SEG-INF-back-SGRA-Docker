-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict G4Ezqowoil02iiTBzralVwZRgqy6rSx6egHDIiwqqtcSMpqII1reKlg2p9efDNl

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
-- Name: fn_get_estudiante_session_context(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_get_estudiante_session_context(p_session_id integer, p_user_id integer) RETURNS json
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
    v_result     JSON;
BEGIN
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN RETURN '{}'::json; END IF;

    -- Validar que el estudiante es solicitante principal o participante de esta sesión
    IF NOT EXISTS (
        SELECT 1 FROM reforzamiento.tbdetallesrefuerzosprogramadas drp
        JOIN reforzamiento.tbsolicitudesrefuerzos sr
            ON sr.idsolicitudrefuerzo = drp.idsolicitudrefuerzo
        WHERE drp.idrefuerzoprogramado = p_session_id
          AND drp.estado = true
          AND (
              sr.idestudiante = v_student_id
              OR EXISTS (
                  SELECT 1 FROM reforzamiento.tbparticipantes p2
                  WHERE p2.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
                    AND p2.idestudiante = v_student_id
              )
          )
    ) THEN RETURN '{}'::json; END IF;

    SELECT json_build_object(

        'sesion', json_build_object(
            'id',               rp.idrefuerzoprogramado,
            'fecha',            TO_CHAR(rp.fechaprogramadarefuerzo, 'DD/MM/YYYY'),
            'horaInicio',       TO_CHAR(fh.horainicio, 'HH24:MI'),
            'horaFin',          TO_CHAR(fh.horariofin, 'HH24:MI'),
            'duracionEstimada', TO_CHAR(rp.duracionestimado, 'HH24:MI'),
            'modalidad',        m.modalidad,
            'estado',           erp.estadorefuerzoprogramado
        ),

        'asignatura',       a.asignatura,
        'docente',          CONCAT(u.nombres, ' ', u.apellidos),
        'motivoOriginal',   sr.motivo,
        'tipoSesion',       ts.tiposesion,

        -- Null si la sesión aún no se realizó (usado en session-prep)
        -- Populated si ya finalizó (usado en post-session)
        'observacionDocente', (
            SELECT rr.observacion
            FROM reforzamiento.tbrefuerzosrealizados rr
            WHERE rr.idrefuerzoprogramado = p_session_id
              AND rr.estado = 'F'
            ORDER BY rr.idrefuerzorealizado DESC
            LIMIT 1
        ),

        -- F=Finalizado, E=En proceso, I=Interrumpido, null=sin registro aún
        'estadoRefuerzo', (
            SELECT rr.estado::TEXT
            FROM reforzamiento.tbrefuerzosrealizados rr
            WHERE rr.idrefuerzoprogramado = p_session_id
            ORDER BY rr.idrefuerzorealizado DESC
            LIMIT 1
        ),

        -- Asistencia del propio estudiante a esta sesión
        'asistenciaEstudiante', (
            SELECT ar.asistencia
            FROM reforzamiento.tbasistenciasrefuerzos ar
            JOIN reforzamiento.tbparticipantes p3
                ON p3.idparticipante = ar.idparticipante
            WHERE ar.idrefuerzoprogramado = p_session_id
              AND p3.idestudiante = v_student_id
            LIMIT 1
        )

    ) INTO v_result
    FROM reforzamiento.tbrefuerzosprogramados rp
    JOIN reforzamiento.tbestadosrefuerzosprogramados erp
        ON erp.idestadorefuerzoprogramado = rp.idestadorefuerzoprogramado
    JOIN academico.tbmodalidades m ON m.idmodalidad = rp.idmodalidad
    JOIN academico.tbfranjashorarias fh ON fh.idfranjahoraria = rp.idfranjahoraria
    JOIN reforzamiento.tbdetallesrefuerzosprogramadas drp
        ON drp.idrefuerzoprogramado = rp.idrefuerzoprogramado AND drp.estado = true
    JOIN reforzamiento.tbsolicitudesrefuerzos sr
        ON sr.idsolicitudrefuerzo = drp.idsolicitudrefuerzo
    JOIN reforzamiento.tbtipossesiones ts ON ts.idtiposesion = sr.idtiposesion
    JOIN academico.tbasignaturas a ON a.idasignatura = sr.idasignatura
    JOIN academico.tbdocentes d ON d.iddocente = sr.iddocente
    JOIN general.tbusuarios u ON u.idusuario = d.idusuario
    WHERE rp.idrefuerzoprogramado = p_session_id
      AND (
          sr.idestudiante = v_student_id
          OR EXISTS (
              SELECT 1 FROM reforzamiento.tbparticipantes p4
              WHERE p4.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
                AND p4.idestudiante = v_student_id
          )
      )
    LIMIT 1;

    RETURN COALESCE(v_result, '{}'::json);
END;
$$;


ALTER FUNCTION reforzamiento.fn_get_estudiante_session_context(p_session_id integer, p_user_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict G4Ezqowoil02iiTBzralVwZRgqy6rSx6egHDIiwqqtcSMpqII1reKlg2p9efDNl

