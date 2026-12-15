-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict wjR97pjnYxgxHh5MJOCv30iqegClDwFF1Ca32S8YwM3cIXj6ye0GVKKcPc7F0T1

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
-- Name: fn_sl_teacher_session_history_detail_base(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_base(p_user_id integer, p_scheduled_id integer) RETURNS TABLE(scheduled_id integer, subject_name text, scheduled_date date, modalidad text, time_slot text, session_type text, status_name text, estimated_duration time without time zone)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT DISTINCT ON (rp.idrefuerzoprogramado)
           rp.idrefuerzoprogramado::INT,
           a.asignatura::TEXT,
           rp.fechaprogramadarefuerzo::DATE,
           m.modalidad::TEXT,
           CONCAT(fh.horainicio::text, ' - ', fh.horariofin::text)::TEXT,
           ts.tiposesion::TEXT,
           est.estadorefuerzoprogramado::TEXT,
           rp.duracionestimado::TIME
    FROM reforzamiento.tbrefuerzosprogramados rp
    JOIN reforzamiento.tbestadosrefuerzosprogramados est ON rp.idestadorefuerzoprogramado = est.idestadorefuerzoprogramado
    JOIN academico.tbmodalidades m ON rp.idmodalidad = m.idmodalidad
    JOIN academico.tbfranjashorarias fh ON rp.idfranjahoraria = fh.idfranjahoraria
    JOIN reforzamiento.tbtipossesiones ts ON rp.idtiposesion = ts.idtiposesion
    JOIN reforzamiento.tbdetallesrefuerzosprogramadas d ON rp.idrefuerzoprogramado = d.idrefuerzoprogramado
    JOIN reforzamiento.tbsolicitudesrefuerzos sr ON d.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
    JOIN academico.tbasignaturas a ON sr.idasignatura = a.idasignatura
    JOIN academico.tbdocentes doc ON sr.iddocente = doc.iddocente
    WHERE rp.idrefuerzoprogramado = p_scheduled_id
      AND doc.idusuario = p_user_id;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_base(p_user_id integer, p_scheduled_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict wjR97pjnYxgxHh5MJOCv30iqegClDwFF1Ca32S8YwM3cIXj6ye0GVKKcPc7F0T1

