-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict ZUtOZ1qpW8FGQDZfBiZA3IFUuaa0hcZpTkad1ISdzhdltzrhzeKVeStCZS1VMDQ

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
-- Name: fn_tx_teacher_delete_link(integer, integer, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_delete_link(p_user_id integer, p_scheduled_id integer, p_url text) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_rows INT;
BEGIN
    IF NOT reforzamiento.fn_teacher_owns_session(p_user_id, p_scheduled_id) THEN
        RAISE EXCEPTION 'Sesion no encontrada o no pertenece a este docente';
    END IF;

    DELETE FROM reforzamiento.tbrecursosrefuerzosprogramados
    WHERE idrefuerzoprogramado = p_scheduled_id
      AND (
          urlarchivorefuerzoprogramado = p_url
          OR urlarchivorefuerzoprogramado = ('link:' || p_url)
          OR urlarchivorefuerzoprogramado = ('virtual_link:' || p_url)
      );

    GET DIAGNOSTICS v_rows = ROW_COUNT;
    RETURN v_rows > 0;
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_delete_link(p_user_id integer, p_scheduled_id integer, p_url text) OWNER TO sgra_backup;

--
-- Name: fn_tx_teacher_delete_resource(integer, integer, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_delete_resource(p_user_id integer, p_scheduled_id integer, p_file_url text) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_rows INT;
BEGIN
    IF NOT reforzamiento.fn_teacher_owns_session(p_user_id, p_scheduled_id) THEN
        RAISE EXCEPTION 'Sesion no encontrada o no pertenece a este docente';
    END IF;

    DELETE FROM reforzamiento.tbrecursosrefuerzosprogramados
    WHERE idrefuerzoprogramado = p_scheduled_id
      AND urlarchivorefuerzoprogramado = p_file_url;

    GET DIAGNOSTICS v_rows = ROW_COUNT;
    RETURN v_rows > 0;
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_delete_resource(p_user_id integer, p_scheduled_id integer, p_file_url text) OWNER TO sgra_backup;

--
-- Name: fn_tx_teacher_mark_attendance(integer, integer, integer, jsonb); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_mark_attendance(p_user_id integer, p_scheduled_id integer, p_performed_id integer, p_attendances jsonb) RETURNS TABLE(entity_id integer, status text, message text)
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
        IF EXISTS (
            SELECT 1
            FROM reforzamiento.tbasistenciasrefuerzos
            WHERE idparticipante = r.participantId
              AND idrefuerzorealizado = p_performed_id
        ) THEN
            UPDATE reforzamiento.tbasistenciasrefuerzos
               SET asistencia = COALESCE(r.attended, FALSE)
             WHERE idparticipante = r.participantId
               AND idrefuerzorealizado = p_performed_id;
        ELSE
            INSERT INTO reforzamiento.tbasistenciasrefuerzos (
                asistencia,
                idparticipante,
                idrefuerzorealizado
            ) VALUES (
                COALESCE(r.attended, FALSE),
                r.participantId,
                p_performed_id
            );
        END IF;
    END LOOP;

    RETURN QUERY SELECT p_performed_id, 'ATTENDANCE_MARKED', 'Asistencia registrada correctamente';
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_mark_attendance(p_user_id integer, p_scheduled_id integer, p_performed_id integer, p_attendances jsonb) OWNER TO sgra_backup;

--
-- Name: fn_tx_teacher_register_result(integer, integer, text, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_register_result(p_user_id integer, p_scheduled_id integer, p_observation text, p_duration text) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_performed_id INT;
    v_completed_id INT;
    v_request_id INT;
BEGIN
    IF NOT reforzamiento.fn_teacher_owns_session(p_user_id, p_scheduled_id) THEN
        RAISE EXCEPTION 'Sesion no encontrada o no pertenece a este docente';
    END IF;

    IF EXISTS (
        SELECT 1
        FROM reforzamiento.tbrefuerzosrealizados
        WHERE idrefuerzoprogramado = p_scheduled_id
    ) THEN
        UPDATE reforzamiento.tbrefuerzosrealizados
           SET observacion = p_observation,
               duracion = p_duration::time,
               estado = 'F'
         WHERE idrefuerzoprogramado = p_scheduled_id
        RETURNING idrefuerzorealizado INTO v_performed_id;
    ELSE
        INSERT INTO reforzamiento.tbrefuerzosrealizados (
            duracion,
            observacion,
            estado,
            idrefuerzoprogramado
        ) VALUES (
            p_duration::time,
            p_observation,
            'F',
            p_scheduled_id
        )
        RETURNING idrefuerzorealizado INTO v_performed_id;
    END IF;

    UPDATE reforzamiento.tbrefuerzosprogramados
       SET idestadorefuerzoprogramado = reforzamiento.fn_get_scheduled_status_id('Realizado')
     WHERE idrefuerzoprogramado = p_scheduled_id;

    SELECT idsolicitudrefuerzo
    INTO v_request_id
    FROM reforzamiento.tbdetallesrefuerzosprogramadas
    WHERE idrefuerzoprogramado = p_scheduled_id
    LIMIT 1;

    IF v_request_id IS NOT NULL THEN
        v_completed_id := reforzamiento.fn_get_request_status_id('Completada');
        UPDATE reforzamiento.tbsolicitudesrefuerzos
           SET idestadosolicitudrefuerzo = v_completed_id
         WHERE idsolicitudrefuerzo = v_request_id;
    END IF;

    RETURN v_performed_id;
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_register_result(p_user_id integer, p_scheduled_id integer, p_observation text, p_duration text) OWNER TO sgra_backup;

--
-- Name: fn_tx_teacher_reject_request(integer, integer, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_reject_request(p_user_id integer, p_request_id integer, p_reason text) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_teacher_id INT;
    v_pending_id INT;
    v_rejected_id INT;
BEGIN
    SELECT iddocente
    INTO v_teacher_id
    FROM academico.tbdocentes
    WHERE idusuario = p_user_id
      AND estado = TRUE
    LIMIT 1;

    IF v_teacher_id IS NULL THEN
        RETURN QUERY SELECT p_request_id, 'ERROR', 'No se encontro docente activo para el usuario indicado';
        RETURN;
    END IF;

    v_pending_id := reforzamiento.fn_get_request_status_id('Pendiente');

    IF NOT EXISTS (
        SELECT 1
        FROM reforzamiento.tbsolicitudesrefuerzos
        WHERE idsolicitudrefuerzo = p_request_id
          AND iddocente = v_teacher_id
          AND idestadosolicitudrefuerzo = v_pending_id
    ) THEN
        RETURN QUERY SELECT p_request_id, 'ERROR',
            'Solicitud no encontrada, no pertenece a este docente o no esta en estado Pendiente';
        RETURN;
    END IF;

    v_rejected_id := reforzamiento.fn_get_request_status_id('Rechazada');

    UPDATE reforzamiento.tbsolicitudesrefuerzos
       SET idestadosolicitudrefuerzo = v_rejected_id
     WHERE idsolicitudrefuerzo = p_request_id;

    RETURN QUERY SELECT p_request_id, 'REJECTED', 'Solicitud rechazada';
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_reject_request(p_user_id integer, p_request_id integer, p_reason text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict ZUtOZ1qpW8FGQDZfBiZA3IFUuaa0hcZpTkad1ISdzhdltzrhzeKVeStCZS1VMDQ

