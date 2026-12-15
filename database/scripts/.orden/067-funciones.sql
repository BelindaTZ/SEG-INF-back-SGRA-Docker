-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict tOxpzDO1RWQsL8czQrsCNqVdesbkRpiUTsYBtpo7cV35Qs7mH2rZ9PIH9rA78WM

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
-- Name: fn_sl_detalle_solicitud_estudiante(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_detalle_solicitud_estudiante(p_user_id integer, p_request_id integer) RETURNS TABLE(request_id integer, request_datetime timestamp without time zone, subject_name text, subject_code text, teacher_name text, session_type text, status_name text, scheduled_date text, start_time text, end_time text, estimated_duration text, modality text, work_area_type text, teacher_observation text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        sr.idsolicitudrefuerzo,
        sr.fechahoracreacion,
        a.asignatura::TEXT,
        a.idasignatura::TEXT,
        (u.nombres || ' ' || u.apellidos)::TEXT,
        tts.tiposesion::TEXT,
        est.nombreestado::TEXT,
        -- Sesión programada por el docente (NULL si aún no acepta)
        TO_CHAR(rfp.fechaprogramadarefuerzo, 'YYYY-MM-DD')::TEXT,
        TO_CHAR(fh.horainicio,  'HH24:MI')::TEXT,
        TO_CHAR(fh.horariofin,  'HH24:MI')::TEXT,
        rfp.duracionestimado::TEXT,
        modi.modalidad::TEXT,
        wat.tipoareatrabajo::TEXT,
        rfp.motivo::TEXT
    FROM reforzamiento.tbsolicitudesrefuerzos sr
    JOIN  academico.tbasignaturas                       a    ON a.idasignatura                  = sr.idasignatura
    JOIN  general.tbusuarios                            u    ON u.idusuario                     = sr.iddocente
    JOIN  reforzamiento.tbtipossesiones                 tts  ON tts.idtiposesion               = sr.idtiposesion
    JOIN  reforzamiento.tbestadossolicitudesrefuerzos   est  ON est.idestadosolicitudrefuerzo  = sr.idestadosolicitudrefuerzo
	JOIN  academico.tbestudiantes                       e    ON e.idusuario = u.idusuario
    -- LEFT JOIN: solicitudes pendientes (sin sesión) también deben aparecer
    LEFT JOIN reforzamiento.tbdetallesrefuerzosprogramadas dsp ON dsp.idsolicitudrefuerzo      = sr.idsolicitudrefuerzo
    LEFT JOIN reforzamiento.tbrefuerzosprogramados          rfp ON rfp.idrefuerzoprogramado    = dsp.idrefuerzoprogramado
    LEFT JOIN academico.tbfranjashorarias                   fh  ON fh.idfranjahoraria          = rfp.idfranjahoraria
    LEFT JOIN academico.tbmodalidades                       modi ON modi.idmodalidad            = rfp.idmodalidad
    LEFT JOIN reforzamiento.tbrefuerzospresenciales         rp  ON rp.idrefuerzoprogramado     = dsp.idrefuerzoprogramado
    LEFT JOIN reforzamiento.tbtiposareastrabajos            wat ON wat.idtipoareatrabajo        = rp.idtipoareatrabajo
    WHERE sr.idsolicitudrefuerzo = p_request_id
      AND e.idusuario        = p_user_id;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_detalle_solicitud_estudiante(p_user_id integer, p_request_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict tOxpzDO1RWQsL8czQrsCNqVdesbkRpiUTsYBtpo7cV35Qs7mH2rZ9PIH9rA78WM

