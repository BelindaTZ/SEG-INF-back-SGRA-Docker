-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict R0IFfwxIQmchpP3F8Li1CfhV2HGISfnt93qcixBTrfQBbBz4Xbax2ls35vigHd7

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
-- Name: fn_sl_resumen_solicitud_notif(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_resumen_solicitud_notif(p_request_id integer) RETURNS TABLE(request_id integer, student_name text, student_email text, teacher_name text, teacher_email text, subject_name text, course_name text, parallel_name text, reason text)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        sr.idsolicitudrefuerzo                                     AS request_id,
        CONCAT(us.nombres,' ',us.apellidos)::text                  AS student_name,
        us.correo::text                                            AS student_email,
        CONCAT(ud.nombres,' ',ud.apellidos)::text                  AS teacher_name,
        ud.correo::text                                            AS teacher_email,
        a.asignatura::text                                         AS subject_name,
        a.semestre::text                                           AS course_name,   -- ajusta si difiere
        par.paralelo::text                                   AS parallel_name, -- ajusta si difiere
        COALESCE(sr.motivo,'')::text                               AS reason
    FROM reforzamiento.tbsolicitudesrefuerzos sr
    JOIN academico.tbestudiantes e      ON sr.idestudiante = e.idestudiante
    JOIN general.tbusuarios us          ON e.idusuario = us.idusuario
    JOIN academico.tbdocentes d         ON sr.iddocente = d.iddocente
    JOIN general.tbusuarios ud          ON d.idusuario = ud.idusuario
    JOIN academico.tbasignaturas a      ON sr.idasignatura = a.idasignatura
	JOIN academico.tbclases clas        ON a.idasignatura = clas.idasignatura
    JOIN academico.tbparalelos par      ON clas.idparalelo = par.idparalelo      -- ajusta si corresponde
    WHERE sr.idsolicitudrefuerzo = p_request_id
    LIMIT 1;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_resumen_solicitud_notif(p_request_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict R0IFfwxIQmchpP3F8Li1CfhV2HGISfnt93qcixBTrfQBbBz4Xbax2ls35vigHd7

