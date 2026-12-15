-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict HyVOQcApuJdEe5wkEB5oTuZ49mPjdp3VM3Ulg9gCtirIbUekPtGnNTJeIGAEIt3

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
-- Name: fn_sl_mis_solicitudes_resumen(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_mis_solicitudes_resumen(p_user_id integer, p_period_id integer DEFAULT NULL::integer) RETURNS TABLE(estado_id integer, estado text, total bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE v_student_id INTEGER; v_period_id INTEGER;
BEGIN
    SELECT e.idestudiante INTO v_student_id FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;
    IF v_student_id IS NULL THEN RETURN; END IF;

    IF p_period_id IS NOT NULL THEN v_period_id := p_period_id;
    ELSE SELECT p.idperiodo INTO v_period_id FROM academico.tbperiodos p
         WHERE p.estado = true AND CURRENT_DATE BETWEEN p.fechainicio AND p.fechafin LIMIT 1;
    END IF;

    RETURN QUERY
    SELECT esr.idestadosolicitudrefuerzo, esr.nombreestado::TEXT,
           COUNT(sr.idsolicitudrefuerzo)::BIGINT
    FROM reforzamiento.tbestadossolicitudesrefuerzos esr
    LEFT JOIN reforzamiento.tbsolicitudesrefuerzos sr
        ON sr.idestadosolicitudrefuerzo = esr.idestadosolicitudrefuerzo
       AND sr.idestudiante = v_student_id
       AND (v_period_id IS NULL OR sr.idperiodo = v_period_id)
    WHERE esr.estado = true
    GROUP BY esr.idestadosolicitudrefuerzo, esr.nombreestado
    ORDER BY esr.idestadosolicitudrefuerzo;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_mis_solicitudes_resumen(p_user_id integer, p_period_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict HyVOQcApuJdEe5wkEB5oTuZ49mPjdp3VM3Ulg9gCtirIbUekPtGnNTJeIGAEIt3

