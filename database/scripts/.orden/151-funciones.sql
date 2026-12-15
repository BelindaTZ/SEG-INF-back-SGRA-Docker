-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict LwKgHR8qg7uuFDRdfTGlnexRmoo90Tv85POicgJY6FFZP5T40Qz0qf2iBlgBbke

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
-- Name: fn_tx_teacher_add_link(integer, integer, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_add_link(p_user_id integer, p_scheduled_id integer, p_url text) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF NOT reforzamiento.fn_teacher_owns_session(p_user_id, p_scheduled_id) THEN
        RETURN QUERY SELECT p_scheduled_id, 'ERROR', 'Sesion no encontrada o no pertenece a este docente';
        RETURN;
    END IF;

    INSERT INTO reforzamiento.tbrecursosrefuerzosprogramados (
        idrefuerzoprogramado,
        urlarchivorefuerzoprogramado
    ) VALUES (
        p_scheduled_id,
        p_url
    );

    RETURN QUERY SELECT p_scheduled_id, 'LINK_ADDED', 'Enlace agregado correctamente';
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_add_link(p_user_id integer, p_scheduled_id integer, p_url text) OWNER TO sgra_backup;

--
-- Name: fn_tx_teacher_add_resource(integer, integer, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_add_resource(p_user_id integer, p_scheduled_id integer, p_file_url text) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF NOT reforzamiento.fn_teacher_owns_session(p_user_id, p_scheduled_id) THEN
        RETURN QUERY SELECT p_scheduled_id, 'ERROR', 'Sesion no encontrada o no pertenece a este docente';
        RETURN;
    END IF;

    INSERT INTO reforzamiento.tbrecursosrefuerzosprogramados (
        idrefuerzoprogramado,
        urlarchivorefuerzoprogramado
    ) VALUES (
        p_scheduled_id,
        p_file_url
    );

    RETURN QUERY SELECT p_scheduled_id, 'RESOURCE_ADDED', 'Recurso adjuntado correctamente';
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_add_resource(p_user_id integer, p_scheduled_id integer, p_file_url text) OWNER TO sgra_backup;

--
-- Name: fn_tx_teacher_cancel_session(integer, integer, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_cancel_session(p_user_id integer, p_request_id integer, p_reason text) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_teacher_id INT;
    v_scheduled_id INT;
    v_cancel_scheduled_id INT;
    v_cancel_request_id INT;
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

    IF NOT EXISTS (
        SELECT 1
        FROM reforzamiento.tbsolicitudesrefuerzos
        WHERE idsolicitudrefuerzo = p_request_id
          AND iddocente = v_teacher_id
    ) THEN
        RETURN QUERY SELECT p_request_id, 'ERROR', 'Solicitud no encontrada o no pertenece a este docente';
        RETURN;
    END IF;

    SELECT d.idrefuerzoprogramado
    INTO v_scheduled_id
    FROM reforzamiento.tbdetallesrefuerzosprogramadas d
    WHERE d.idsolicitudrefuerzo = p_request_id
      AND d.estado = TRUE
    LIMIT 1;

    IF v_scheduled_id IS NULL THEN
        RETURN QUERY SELECT p_request_id, 'ERROR', 'No se encontro sesion programada activa para esta solicitud';
        RETURN;
    END IF;

    v_cancel_scheduled_id := reforzamiento.fn_get_scheduled_status_id('Cancelado');
    v_cancel_request_id := reforzamiento.fn_get_request_status_id('Cancelada');

    UPDATE reforzamiento.tbrefuerzosprogramados
       SET idestadorefuerzoprogramado = v_cancel_scheduled_id
     WHERE idrefuerzoprogramado = v_scheduled_id;

    UPDATE reforzamiento.tbsolicitudesrefuerzos
       SET idestadosolicitudrefuerzo = v_cancel_request_id
     WHERE idsolicitudrefuerzo IN (
         SELECT d.idsolicitudrefuerzo
         FROM reforzamiento.tbdetallesrefuerzosprogramadas d
         WHERE d.idrefuerzoprogramado = v_scheduled_id
     );

    RETURN QUERY SELECT v_scheduled_id, 'CANCELLED', 'Sesion cancelada correctamente';
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_cancel_session(p_user_id integer, p_request_id integer, p_reason text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict LwKgHR8qg7uuFDRdfTGlnexRmoo90Tv85POicgJY6FFZP5T40Qz0qf2iBlgBbke

