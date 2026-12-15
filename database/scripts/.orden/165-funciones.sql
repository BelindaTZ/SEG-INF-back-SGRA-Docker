-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict dBNbuBJT0ZKmSJkcIWGwGcaiRpjyfOrNmj0I0oPDf6kvdpIciposkzuNL1iF8p9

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
-- Name: fn_tx_teacher_update_session_attendance(integer, integer, jsonb); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_update_session_attendance(p_user_id integer, p_scheduled_id integer, p_attendances jsonb) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    r RECORD;
BEGIN
    IF NOT reforzamiento.fn_teacher_owns_session(p_user_id, p_scheduled_id) THEN
        RETURN QUERY SELECT p_scheduled_id, 'ERROR', 'Sesion no encontrada o no pertenece a este docente';
        RETURN;
    END IF;

    FOR r IN
        SELECT *
        FROM jsonb_to_recordset(p_attendances) AS x(participantId INT, attended BOOLEAN)
    LOOP
        UPDATE reforzamiento.tbasistenciasrefuerzos
           SET asistencia = COALESCE(r.attended, FALSE)
         WHERE idrefuerzoprogramado = p_scheduled_id
           AND idparticipante = r.participantId;
    END LOOP;

    RETURN QUERY SELECT p_scheduled_id, 'ATTENDANCE_UPDATED', 'Asistencia actualizada correctamente';
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_update_session_attendance(p_user_id integer, p_scheduled_id integer, p_attendances jsonb) OWNER TO sgra_backup;

--
-- Name: fn_up_cancelar_solicitud_estudiante(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_up_cancelar_solicitud_estudiante(p_user_id integer, p_request_id integer) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER; v_status_name TEXT; v_cancel_status_id INTEGER; v_rows INTEGER;
BEGIN
    SELECT e.idestudiante INTO v_student_id FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;
    IF v_student_id IS NULL THEN RAISE EXCEPTION 'Estudiante no encontrado para el usuario %', p_user_id; END IF;

    IF NOT EXISTS (SELECT 1 FROM reforzamiento.tbsolicitudesrefuerzos sr
        WHERE sr.idsolicitudrefuerzo = p_request_id AND sr.idestudiante = v_student_id) THEN
        RAISE EXCEPTION 'La solicitud no pertenece al estudiante';
    END IF;

    SELECT esr.nombreestado INTO v_status_name
    FROM reforzamiento.tbsolicitudesrefuerzos sr
    JOIN reforzamiento.tbestadossolicitudesrefuerzos esr ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
    WHERE sr.idsolicitudrefuerzo = p_request_id;

    IF v_status_name NOT IN ('Pendiente') THEN
        RAISE EXCEPTION 'No se puede cancelar una solicitud en estado "%"', v_status_name;
    END IF;

    SELECT esr.idestadosolicitudrefuerzo INTO v_cancel_status_id
    FROM reforzamiento.tbestadossolicitudesrefuerzos esr
    WHERE esr.nombreestado = 'Cancelada' AND esr.estado = true LIMIT 1;

    UPDATE reforzamiento.tbsolicitudesrefuerzos
    SET idestadosolicitudrefuerzo = v_cancel_status_id
    WHERE idsolicitudrefuerzo = p_request_id AND idestudiante = v_student_id;

    GET DIAGNOSTICS v_rows = ROW_COUNT;
    RETURN v_rows > 0;
END;
$$;


ALTER FUNCTION reforzamiento.fn_up_cancelar_solicitud_estudiante(p_user_id integer, p_request_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict dBNbuBJT0ZKmSJkcIWGwGcaiRpjyfOrNmj0I0oPDf6kvdpIciposkzuNL1iF8p9

