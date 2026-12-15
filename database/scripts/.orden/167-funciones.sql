-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict XxpiamDh32ufZzeujNwFVPjopZwVFQLyXcnsQyqNyoTVEqjZQkO523ZaJHPn3p6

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
-- Name: fn_up_confirmar_disponibilidad_estudiante(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_up_confirmar_disponibilidad_estudiante(p_user_id integer, p_request_id integer) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_status_id INT;
    v_student_id INT;
    v_updated_rows INT;
BEGIN

    SELECT idestudiante INTO v_student_id
    FROM academico.tbestudiantes 
    WHERE idusuario = p_user_id LIMIT 1;

    IF v_student_id IS NULL THEN
        v_student_id := p_user_id;
    END IF;

    SELECT esr.idestadosolicitudrefuerzo INTO v_status_id
    FROM reforzamiento.tbestadossolicitudesrefuerzos esr
    WHERE esr.nombreestado = 'Aceptada' 
      AND esr.estado = true
    LIMIT 1;

    IF v_status_id IS NULL THEN
        RAISE EXCEPTION 'No se encontró el estado "Confirmada" en la tabla de estados.';
    END IF;

    UPDATE reforzamiento.tbsolicitudesrefuerzos
    SET idestadosolicitudrefuerzo = v_status_id
    WHERE idsolicitudrefuerzo = p_request_id
      AND idestudiante = v_student_id;

    GET DIAGNOSTICS v_updated_rows = ROW_COUNT;

    RETURN v_updated_rows > 0;
END;
$$;


ALTER FUNCTION reforzamiento.fn_up_confirmar_disponibilidad_estudiante(p_user_id integer, p_request_id integer) OWNER TO sgra_backup;

--
-- Name: fn_up_rechazar_disponibilidad_estudiante(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_up_rechazar_disponibilidad_estudiante(p_user_id integer, p_request_id integer) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_status_id INT;
    v_student_id INT;
    v_updated_rows INT;
BEGIN

    SELECT idestudiante INTO v_student_id
    FROM academico.tbestudiantes 
    WHERE idusuario = p_user_id LIMIT 1;

    IF v_student_id IS NULL THEN
        v_student_id := p_user_id;
    END IF;

    SELECT esr.idestadosolicitudrefuerzo INTO v_status_id
    FROM reforzamiento.tbestadossolicitudesrefuerzos esr
    WHERE esr.nombreestado = 'Rechazada'
      AND esr.estado = true
    LIMIT 1;

    IF v_status_id IS NULL THEN
        RAISE EXCEPTION 'No se encontró el estado "Rechazada" en la tabla de estados.';
    END IF;

    UPDATE reforzamiento.tbsolicitudesrefuerzos
    SET idestadosolicitudrefuerzo = v_status_id
    WHERE idsolicitudrefuerzo = p_request_id
      AND idestudiante = v_student_id;

    GET DIAGNOSTICS v_updated_rows = ROW_COUNT;

    RETURN v_updated_rows > 0;
END;
$$;


ALTER FUNCTION reforzamiento.fn_up_rechazar_disponibilidad_estudiante(p_user_id integer, p_request_id integer) OWNER TO sgra_backup;

--
-- Name: fn_up_responder_invitacion_grupal(integer, integer, boolean); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_up_responder_invitacion_grupal(p_user_id integer, p_participant_id integer, p_accept boolean) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
    v_rows       INTEGER;
BEGIN
    -- Obtener el ID del estudiante
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN
        RETURN false;
    END IF;

    -- Verificar que el registro existe, pertenece al estudiante y está pendiente
    IF NOT EXISTS (
        SELECT 1
        FROM reforzamiento.tbparticipantes p
        WHERE p.idparticipante = p_participant_id
          AND p.idestudiante = v_student_id
          AND p.participacion = false
    ) THEN
        RETURN false;
    END IF;

    IF p_accept THEN
        -- Aceptar: marcar participacion = true
        UPDATE reforzamiento.tbparticipantes
        SET participacion = true
        WHERE idparticipante = p_participant_id
          AND idestudiante = v_student_id;

        GET DIAGNOSTICS v_rows = ROW_COUNT;
        RETURN v_rows > 0;
    ELSE
        -- Rechazar: eliminar el registro
        DELETE FROM reforzamiento.tbparticipantes
        WHERE idparticipante = p_participant_id
          AND idestudiante = v_student_id;

        GET DIAGNOSTICS v_rows = ROW_COUNT;
        RETURN v_rows > 0;
    END IF;
END;
$$;


ALTER FUNCTION reforzamiento.fn_up_responder_invitacion_grupal(p_user_id integer, p_participant_id integer, p_accept boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict XxpiamDh32ufZzeujNwFVPjopZwVFQLyXcnsQyqNyoTVEqjZQkO523ZaJHPn3p6

