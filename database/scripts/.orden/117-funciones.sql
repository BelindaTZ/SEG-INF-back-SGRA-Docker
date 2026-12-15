-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict wJTx8crdL2PJ6jVvIuqca9D4lXa6CxYP3q4ObS3ctW6h2miNxJiTQpI3cRUN6Ao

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
-- Name: fn_sl_teacher_incoming_requests_page(integer, integer, integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_incoming_requests_page(p_user_id integer, p_status_id integer, p_page integer, p_size integer) RETURNS TABLE(request_id integer, student_name text, subject_name text, session_type text, reason text, status_name text, status_id integer, created_at timestamp without time zone, session_type_id integer, participant_count integer, preferred_day_name text, preferred_start_time time without time zone, preferred_end_time time without time zone)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_teacher_id INT;
    v_offset     INT;
BEGIN
    SELECT iddocente INTO v_teacher_id
    FROM academico.tbdocentes
    WHERE idusuario = p_user_id AND estado = TRUE
    LIMIT 1;

    IF v_teacher_id IS NULL THEN RETURN; END IF;

    v_offset := GREATEST((p_page - 1) * p_size, 0);

    RETURN QUERY
    SELECT sr.idsolicitudrefuerzo::INT,
           CONCAT(u.nombres, ' ', u.apellidos)::TEXT,
           a.asignatura::TEXT,
           ts.tiposesion::TEXT,
           sr.motivo::TEXT,
           est.nombreestado::TEXT,
           est.idestadosolicitudrefuerzo::INT,
           sr.fechahoracreacion::TIMESTAMP,
           sr.idtiposesion::INT,
           (SELECT COUNT(*)::INT
            FROM reforzamiento.tbparticipantes p
            WHERE p.idsolicitudrefuerzo = sr.idsolicitudrefuerzo)::INT,
           CASE sr.diasemana_preferida
               WHEN 1 THEN 'Lunes'
               WHEN 2 THEN 'Martes'
               WHEN 3 THEN 'Miercoles'
               WHEN 4 THEN 'Jueves'
               WHEN 5 THEN 'Viernes'
               WHEN 6 THEN 'Sabado'
               ELSE NULL
           END::TEXT,
           fh.horainicio,
           fh.horariofin
    FROM reforzamiento.tbsolicitudesrefuerzos sr
             JOIN academico.tbestudiantes e ON sr.idestudiante = e.idestudiante
             JOIN general.tbusuarios u ON e.idusuario = u.idusuario
             JOIN academico.tbasignaturas a ON sr.idasignatura = a.idasignatura
             JOIN reforzamiento.tbtipossesiones ts ON sr.idtiposesion = ts.idtiposesion
             JOIN reforzamiento.tbestadossolicitudesrefuerzos est
                  ON sr.idestadosolicitudrefuerzo = est.idestadosolicitudrefuerzo
             LEFT JOIN academico.tbfranjashorarias fh
                       ON fh.idfranjahoraria = sr.idfranjahoraria_preferida
    WHERE sr.iddocente = v_teacher_id
      AND (p_status_id IS NULL OR sr.idestadosolicitudrefuerzo = p_status_id)
    ORDER BY sr.fechahoracreacion DESC
    LIMIT p_size OFFSET v_offset;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_incoming_requests_page(p_user_id integer, p_status_id integer, p_page integer, p_size integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict wJTx8crdL2PJ6jVvIuqca9D4lXa6CxYP3q4ObS3ctW6h2miNxJiTQpI3cRUN6Ao

