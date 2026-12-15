-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict qBhTfCZPgTTcjDQSnTaLXFJfsacTa5hftSOqlL1jtdsrbh6FuIUNt6g9hcwRJg1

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
-- Name: fn_sl_teacher_session_history_page(integer, integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_session_history_page(p_user_id integer, p_page integer, p_size integer) RETURNS TABLE(scheduled_id integer, subject_name text, scheduled_date date, modalidad text, estimated_duration time without time zone, time_slot text, status_name text, session_type text, request_count integer, total_participants integer, attended_count integer, resource_count integer)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_offset INT;
BEGIN
    v_offset := GREATEST((p_page - 1) * p_size, 0);

    RETURN QUERY
    SELECT q.scheduled_id,
           q.subject_name,
           q.scheduled_date,
           q.modalidad,
           q.estimated_duration,
           q.time_slot,
           q.status_name,
           q.session_type,
           q.request_count,
           q.total_participants,
           q.attended_count,
           q.resource_count
    FROM (
        SELECT DISTINCT ON (rp.idrefuerzoprogramado)
               rp.idrefuerzoprogramado::INT AS scheduled_id,
               a.asignatura::TEXT AS subject_name,
               rp.fechaprogramadarefuerzo::DATE AS scheduled_date,
               m.modalidad::TEXT AS modalidad,
               rp.duracionestimado::TIME AS estimated_duration,
               CONCAT(fh.horainicio::text, ' - ', fh.horariofin::text)::TEXT AS time_slot,
               est.estadorefuerzoprogramado::TEXT AS status_name,
               ts.tiposesion::TEXT AS session_type,
               (SELECT COUNT(*)::INT
                  FROM reforzamiento.tbdetallesrefuerzosprogramadas dd
                 WHERE dd.idrefuerzoprogramado = rp.idrefuerzoprogramado)::INT AS request_count,
               (SELECT COUNT(*)::INT
                  FROM reforzamiento.tbasistenciasrefuerzos att
                 WHERE att.idrefuerzoprogramado = rp.idrefuerzoprogramado)::INT AS total_participants,
               (SELECT COUNT(*)::INT
                  FROM reforzamiento.tbasistenciasrefuerzos att
                 WHERE att.idrefuerzoprogramado = rp.idrefuerzoprogramado
                   AND att.asistencia = TRUE)::INT AS attended_count,
               (SELECT COUNT(*)::INT
                  FROM reforzamiento.tbrecursosrefuerzosprogramados r
                 WHERE r.idrefuerzoprogramado = rp.idrefuerzoprogramado
                   AND r.urlarchivorefuerzoprogramado NOT LIKE 'virtual_link:%'
                   AND r.urlarchivorefuerzoprogramado NOT LIKE 'link:%')::INT AS resource_count
        FROM reforzamiento.tbrefuerzosprogramados rp
        JOIN reforzamiento.tbestadosrefuerzosprogramados est ON rp.idestadorefuerzoprogramado = est.idestadorefuerzoprogramado
        JOIN academico.tbmodalidades m ON rp.idmodalidad = m.idmodalidad
        JOIN academico.tbfranjashorarias fh ON rp.idfranjahoraria = fh.idfranjahoraria
        JOIN reforzamiento.tbtipossesiones ts ON rp.idtiposesion = ts.idtiposesion
        JOIN reforzamiento.tbdetallesrefuerzosprogramadas d ON rp.idrefuerzoprogramado = d.idrefuerzoprogramado
        JOIN reforzamiento.tbsolicitudesrefuerzos sr ON d.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
        JOIN academico.tbasignaturas a ON sr.idasignatura = a.idasignatura
        JOIN academico.tbdocentes doc ON sr.iddocente = doc.iddocente
        WHERE doc.idusuario = p_user_id
          AND LOWER(est.estadorefuerzoprogramado) = 'realizado'
        ORDER BY rp.idrefuerzoprogramado DESC, rp.fechaprogramadarefuerzo DESC
    ) q
    LIMIT p_size OFFSET v_offset;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_session_history_page(p_user_id integer, p_page integer, p_size integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict qBhTfCZPgTTcjDQSnTaLXFJfsacTa5hftSOqlL1jtdsrbh6FuIUNt6g9hcwRJg1

