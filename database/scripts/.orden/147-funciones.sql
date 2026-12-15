-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 9pbNoS88hIPTeAG2aKxbN0pIhgdXXZASIFPA5Vx1BdO0xQ05ax6YvpJ9k96fiIA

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
-- Name: fn_tx_teacher_accept_request(integer, integer, date, integer, integer, time without time zone, text, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text, p_work_area_type_id integer) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_teacher_id INT;
    v_pending_id INT;
    v_accepted_id INT;
    v_modality_name TEXT;
    v_scheduled_status_id INT;
    v_session_type_id INT;
    v_scheduled_id INT;
    v_participant_id INT;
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

    v_accepted_id := reforzamiento.fn_get_request_status_id('Aceptada');

    SELECT LOWER(modalidad)
    INTO v_modality_name
    FROM academico.tbmodalidades
    WHERE idmodalidad = p_modality_id;

    IF v_modality_name LIKE '%virtual%' THEN
        v_scheduled_status_id := reforzamiento.fn_get_scheduled_status_id('Programado');
    ELSE
        v_scheduled_status_id := reforzamiento.fn_get_scheduled_status_id('Espera espacio');
    END IF;

    SELECT idtiposesion
    INTO v_session_type_id
    FROM reforzamiento.tbsolicitudesrefuerzos
    WHERE idsolicitudrefuerzo = p_request_id;

    UPDATE reforzamiento.tbsolicitudesrefuerzos
       SET idestadosolicitudrefuerzo = v_accepted_id
     WHERE idsolicitudrefuerzo = p_request_id;

    INSERT INTO reforzamiento.tbrefuerzosprogramados (
        idtiposesion,
        idmodalidad,
        idfranjahoraria,
        fechaprogramadarefuerzo,
        duracionestimado,
        motivo,
        fechacreacion,
        idestadorefuerzoprogramado
    )
    VALUES (
        v_session_type_id,
        p_modality_id,
        p_time_slot_id,
        p_scheduled_date,
        p_estimated_duration,
        p_reason,
        NOW(),
        v_scheduled_status_id
    )
    RETURNING idrefuerzoprogramado INTO v_scheduled_id;

    INSERT INTO reforzamiento.tbdetallesrefuerzosprogramadas (
        idsolicitudrefuerzo,
        idrefuerzoprogramado,
        estado
    ) VALUES (
        p_request_id,
        v_scheduled_id,
        TRUE
    );

    FOR v_participant_id IN
        SELECT idparticipante
        FROM reforzamiento.tbparticipantes
        WHERE idsolicitudrefuerzo = p_request_id
          AND participacion = TRUE
    LOOP
        INSERT INTO reforzamiento.tbasistenciasrefuerzos (
            idrefuerzoprogramado,
            idparticipante,
            asistencia
        ) VALUES (
            v_scheduled_id,
            v_participant_id,
            FALSE
        );
    END LOOP;

    IF p_work_area_type_id IS NOT NULL THEN
        INSERT INTO reforzamiento.tbrefuerzospresenciales (
            idrefuerzoprogramado,
            idtipoareatrabajo,
            estado
        ) VALUES (
            v_scheduled_id,
            p_work_area_type_id,
            TRUE
        );
    END IF;

    RETURN QUERY SELECT v_scheduled_id, 'ACCEPTED', 'Solicitud aceptada y sesion programada correctamente';
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_accept_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text, p_work_area_type_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 9pbNoS88hIPTeAG2aKxbN0pIhgdXXZASIFPA5Vx1BdO0xQ05ax6YvpJ9k96fiIA

