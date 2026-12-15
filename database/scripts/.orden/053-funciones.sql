-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict M72Qcgm9773dh13CA6CHKNXfo3I5BKHfl9mmjw1e4aajWTvJ2l0R1UaNpcQ2jiz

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
-- Name: fn_get_ids_sesiones_proximas(); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_get_ids_sesiones_proximas() RETURNS SETOF integer
    LANGUAGE sql STABLE
    AS $$                                                                                                                                                                                               
      SELECT DISTINCT sr.idrefuerzoprogramado
      FROM reforzamiento.tbrefuerzosprogramados sr
      INNER JOIN reforzamiento.tbdetallesrefuerzosprogramadas srd
          ON srd.idrefuerzoprogramado = sr.idrefuerzoprogramado
      WHERE sr.fechaprogramadarefuerzo >= CURRENT_DATE
        AND srd.estado = true;
  $$;


ALTER FUNCTION reforzamiento.fn_get_ids_sesiones_proximas() OWNER TO sgra_backup;

--
-- Name: fn_get_request_status_id(text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_get_request_status_id(p_status_name text) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_status_id INT;
BEGIN
    SELECT idestadosolicitudrefuerzo
    INTO v_status_id
    FROM reforzamiento.tbestadossolicitudesrefuerzos
    WHERE LOWER(nombreestado) = LOWER(p_status_name)
    LIMIT 1;

    IF v_status_id IS NULL THEN
        RAISE EXCEPTION 'Estado de solicitud % no encontrado', p_status_name;
    END IF;

    RETURN v_status_id;
END;
$$;


ALTER FUNCTION reforzamiento.fn_get_request_status_id(p_status_name text) OWNER TO sgra_backup;

--
-- Name: fn_get_scheduled_status_id(text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_get_scheduled_status_id(p_status_name text) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_status_id INT;
BEGIN
    SELECT idestadorefuerzoprogramado
    INTO v_status_id
    FROM reforzamiento.tbestadosrefuerzosprogramados
    WHERE LOWER(estadorefuerzoprogramado) = LOWER(p_status_name)
    LIMIT 1;

    IF v_status_id IS NULL THEN
        RAISE EXCEPTION 'Estado de refuerzo programado % no encontrado', p_status_name;
    END IF;

    RETURN v_status_id;
END;
$$;


ALTER FUNCTION reforzamiento.fn_get_scheduled_status_id(p_status_name text) OWNER TO sgra_backup;

--
-- Name: fn_get_teacher_id(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_get_teacher_id(p_user_id integer) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_teacher_id INT;
BEGIN
    SELECT iddocente
    INTO v_teacher_id
    FROM academico.tbdocentes
    WHERE idusuario = p_user_id AND estado = TRUE
    LIMIT 1;

    IF v_teacher_id IS NULL THEN
        RAISE EXCEPTION 'No se encontro docente activo para el usuario %', p_user_id;
    END IF;

    RETURN v_teacher_id;
END;
$$;


ALTER FUNCTION reforzamiento.fn_get_teacher_id(p_user_id integer) OWNER TO sgra_backup;

--
-- Name: fn_in_nueva_solicitud_estudiante_v2(integer, integer, integer, integer, character varying, integer, smallint, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_in_nueva_solicitud_estudiante_v2(p_user_id integer, p_subject_id integer, p_teacher_id integer, p_session_type_id integer, p_reason character varying, p_period_id integer, p_preferred_day smallint DEFAULT NULL::smallint, p_preferred_slot integer DEFAULT NULL::integer) RETURNS integer
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id     INTEGER;
    v_request_id     INTEGER;
    v_status_id      INTEGER;
    v_existing       INTEGER;
    v_participant_id INTEGER;
BEGIN
    -- Obtener estudiante
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN
        RAISE EXCEPTION 'Estudiante no encontrado para el usuario %', p_user_id;
    END IF;

    -- Validar que no exista otra solicitud activa para la misma asignatura
    SELECT sr.idsolicitudrefuerzo INTO v_existing
    FROM reforzamiento.tbsolicitudesrefuerzos sr
             INNER JOIN reforzamiento.tbestadossolicitudesrefuerzos esr
                        ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
    WHERE sr.idestudiante = v_student_id
      AND sr.idasignatura = p_subject_id
      AND sr.idperiodo = p_period_id
      AND esr.nombreestado NOT IN ('Cancelada', 'Rechazada', 'Completada')
    LIMIT 1;

    IF v_existing IS NOT NULL THEN
        RAISE EXCEPTION 'Ya existe una solicitud en proceso para esta asignatura. Solo puedes crear una nueva cuando la anterior este cancelada o finalizada.';
    END IF;

    -- Obtener estado inicial "Pendiente"
    SELECT esr.idestadosolicitudrefuerzo INTO v_status_id
    FROM reforzamiento.tbestadossolicitudesrefuerzos esr
    WHERE esr.estado = true
    ORDER BY esr.idestadosolicitudrefuerzo
    LIMIT 1;

    -- Insertar solicitud con franja preferida opcional
    INSERT INTO reforzamiento.tbsolicitudesrefuerzos (
        idestudiante,
        idasignatura,
        iddocente,
        idtiposesion,
        idestadosolicitudrefuerzo,
        idperiodo,
        motivo,
        fechahoracreacion,
        diasemana_preferida,
        idfranjahoraria_preferida
    ) VALUES (
        v_student_id,
        p_subject_id,
        p_teacher_id,
        p_session_type_id,
        v_status_id,
        p_period_id,
        p_reason,
        NOW(),
        p_preferred_day,
        p_preferred_slot
    )
    RETURNING idsolicitudrefuerzo INTO v_request_id;

    -- Registrar al creador como participante y aceptarlo automaticamente
    v_participant_id := reforzamiento.fn_in_participante_solicitud(v_request_id, v_student_id);

    UPDATE reforzamiento.tbparticipantes
    SET participacion = true
    WHERE idparticipante = v_participant_id;

    RETURN v_request_id;
END;
$$;


ALTER FUNCTION reforzamiento.fn_in_nueva_solicitud_estudiante_v2(p_user_id integer, p_subject_id integer, p_teacher_id integer, p_session_type_id integer, p_reason character varying, p_period_id integer, p_preferred_day smallint, p_preferred_slot integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict M72Qcgm9773dh13CA6CHKNXfo3I5BKHfl9mmjw1e4aajWTvJ2l0R1UaNpcQ2jiz

