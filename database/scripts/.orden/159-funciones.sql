-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict PgcPMur3n8MVRRHj42nRMIyN8xKOT4sk6MgtJrmz6OGpy4TAGANemq7P9xhpTsX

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
-- Name: fn_tx_teacher_reschedule_request(integer, integer, date, integer, integer, time without time zone, text, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text, p_work_area_type_id integer) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$

DECLARE
    v_teacher_id INT;
    v_accepted_id INT;
    v_scheduled_id INT;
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

    v_accepted_id := reforzamiento.fn_get_request_status_id('Aceptada');

    IF NOT EXISTS (
        SELECT 1
        FROM reforzamiento.tbsolicitudesrefuerzos
        WHERE idsolicitudrefuerzo = p_request_id
          AND iddocente = v_teacher_id
          AND idestadosolicitudrefuerzo = v_accepted_id
    ) THEN
        RETURN QUERY SELECT p_request_id, 'ERROR',
            'Solicitud no encontrada, no pertenece a este docente o no esta en estado Aceptada';
        RETURN;
    END IF;

    SELECT d.idrefuerzoprogramado
    INTO v_scheduled_id
    FROM reforzamiento.tbdetallesrefuerzosprogramadas d
    WHERE d.idsolicitudrefuerzo = p_request_id
      AND d.estado = TRUE
    LIMIT 1;

    IF v_scheduled_id IS NULL THEN
        RETURN QUERY SELECT p_request_id, 'ERROR', 'No se encontro sesion programada para esta solicitud';
        RETURN;
    END IF;

    UPDATE reforzamiento.tbrefuerzosprogramados
       SET idfranjahoraria = p_time_slot_id,
           idmodalidad = p_modality_id,
           fechaprogramadarefuerzo = p_scheduled_date,
           duracionestimado = p_estimated_duration,
           motivo = p_reason
     WHERE idrefuerzoprogramado = v_scheduled_id;

    IF p_work_area_type_id IS NOT NULL THEN
        IF EXISTS (
            SELECT 1
            FROM reforzamiento.tbrefuerzospresenciales
            WHERE idrefuerzoprogramado = v_scheduled_id
        ) THEN
            UPDATE reforzamiento.tbrefuerzospresenciales
               SET idtipoareatrabajo = p_work_area_type_id,
			   idareatrabajo = null
             WHERE idrefuerzoprogramado = v_scheduled_id;

			 UPDATE reforzamiento.tbrefuerzosprogramados
			 set idestadorefuerzoprogramado = 1
			 WHERE idrefuerzoprogramado = v_scheduled_id;
        ELSE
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
    END IF;

    RETURN QUERY SELECT v_scheduled_id, 'RESCHEDULED', 'Sesion reprogramada correctamente';
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text, p_work_area_type_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict PgcPMur3n8MVRRHj42nRMIyN8xKOT4sk6MgtJrmz6OGpy4TAGANemq7P9xhpTsX

