-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict jWCvH47LKUYR968g4ufkrzGo86lNjhXkLtiWWmcXc9s4wh4RMpCBX1w7FPgJDfh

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
-- Name: fn_sl_teacher_active_sessions(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_active_sessions(p_user_id integer) RETURNS TABLE(scheduled_id integer, subject_name text, scheduled_date date, start_time time without time zone, end_time time without time zone, modality text, estimated_duration time without time zone, status_name text, session_type text, participant_count integer, virtual_link text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT DISTINCT ON (rp.idrefuerzoprogramado)
           rp.idrefuerzoprogramado::INT,
           a.asignatura::TEXT,
           rp.fechaprogramadarefuerzo::DATE,
           fh.horainicio::TIME,
           fh.horariofin::TIME,
           m.modalidad::TEXT,
           rp.duracionestimado::TIME,
           est.estadorefuerzoprogramado::TEXT,
           ts.tiposesion::TEXT,
           (SELECT COUNT(*)::INT
              FROM reforzamiento.tbdetallesrefuerzosprogramadas dd
             WHERE dd.idrefuerzoprogramado = rp.idrefuerzoprogramado)::INT,
           (
               SELECT CASE
                        WHEN r.urlarchivorefuerzoprogramado LIKE 'virtual_link:%' THEN TRIM(REPLACE(r.urlarchivorefuerzoprogramado, 'virtual_link:', ''))
                        WHEN r.urlarchivorefuerzoprogramado LIKE 'link:%' THEN TRIM(REPLACE(r.urlarchivorefuerzoprogramado, 'link:', ''))
                        ELSE r.urlarchivorefuerzoprogramado
                      END::TEXT
               FROM reforzamiento.tbrecursosrefuerzosprogramados r
               WHERE r.idrefuerzoprogramado = rp.idrefuerzoprogramado
                 AND (r.urlarchivorefuerzoprogramado LIKE 'virtual_link:%' OR r.urlarchivorefuerzoprogramado LIKE 'link:%')
               LIMIT 1
           )
    FROM reforzamiento.tbrefuerzosprogramados rp
    JOIN reforzamiento.tbestadosrefuerzosprogramados est
      ON rp.idestadorefuerzoprogramado = est.idestadorefuerzoprogramado
    JOIN academico.tbmodalidades m ON rp.idmodalidad = m.idmodalidad
    JOIN academico.tbfranjashorarias fh ON rp.idfranjahoraria = fh.idfranjahoraria
    JOIN reforzamiento.tbtipossesiones ts ON rp.idtiposesion = ts.idtiposesion
    JOIN reforzamiento.tbdetallesrefuerzosprogramadas d ON rp.idrefuerzoprogramado = d.idrefuerzoprogramado
    JOIN reforzamiento.tbsolicitudesrefuerzos sr ON d.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
    JOIN academico.tbasignaturas a ON sr.idasignatura = a.idasignatura
    JOIN academico.tbdocentes doc ON sr.iddocente = doc.iddocente
    WHERE doc.idusuario = p_user_id
      AND LOWER(est.estadorefuerzoprogramado) IN ('espera espacio', 'reprogramado', 'programado')
    ORDER BY rp.idrefuerzoprogramado DESC, rp.fechaprogramadarefuerzo ASC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_active_sessions(p_user_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict jWCvH47LKUYR968g4ufkrzGo86lNjhXkLtiWWmcXc9s4wh4RMpCBX1w7FPgJDfh

