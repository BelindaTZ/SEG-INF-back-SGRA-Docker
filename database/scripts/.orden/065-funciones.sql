-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 8bmcAQQX0cL7NUG4t2SjPKVycxcXEMXWObqYa8XXU8VeEcpxNzCI8ppaHgL5muV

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
-- Name: fn_sl_dashboard_estudiante_ui(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_dashboard_estudiante_ui(p_user_id integer, p_period_id integer DEFAULT NULL::integer) RETURNS TABLE(pendientes bigint, aceptadas bigint, proximas bigint, realizadas bigint, canceladas bigint, invitaciones_grupales bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
    v_period_id  INTEGER;
BEGIN
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN
        RETURN QUERY SELECT 0::BIGINT, 0::BIGINT, 0::BIGINT, 0::BIGINT, 0::BIGINT, 0::BIGINT;
        RETURN;
    END IF;

    -- Resolver periodo
    IF p_period_id IS NOT NULL THEN
        v_period_id := p_period_id;
    ELSE
        SELECT p.idperiodo INTO v_period_id
        FROM academico.tbperiodos p
        WHERE p.estado = true
          AND CURRENT_DATE BETWEEN p.fechainicio AND p.fechafin
        LIMIT 1;
    END IF;

    RETURN QUERY
    SELECT
        COALESCE(SUM(CASE WHEN esr.nombreestado = 'Pendiente'  THEN 1 ELSE 0 END), 0)::BIGINT AS pendientes,
        COALESCE(SUM(CASE WHEN esr.nombreestado = 'Aceptada'   THEN 1 ELSE 0 END), 0)::BIGINT AS aceptadas,
        COALESCE(SUM(CASE WHEN esr.nombreestado = 'Programada' THEN 1 ELSE 0 END), 0)::BIGINT AS proximas,
        COALESCE(SUM(CASE WHEN esr.nombreestado = 'Completada'  THEN 1 ELSE 0 END), 0)::BIGINT AS realizadas,
        COALESCE(SUM(CASE WHEN esr.nombreestado = 'Cancelada'  THEN 1 ELSE 0 END), 0)::BIGINT AS canceladas,
        -- Invitaciones grupales pendientes de respuesta
        (
            SELECT COUNT(*)
            FROM reforzamiento.tbparticipantes p
            JOIN reforzamiento.tbsolicitudesrefuerzos sr2
                ON sr2.idsolicitudrefuerzo = p.idsolicitudrefuerzo
            JOIN reforzamiento.tbestadossolicitudesrefuerzos esr2
                ON esr2.idestadosolicitudrefuerzo = sr2.idestadosolicitudrefuerzo
            WHERE p.idestudiante = v_student_id
              AND sr2.idestudiante <> v_student_id
              AND p.participacion IS FALSE
              AND esr2.nombreestado = 'Pendiente'
              AND (v_period_id IS NULL OR sr2.idperiodo = v_period_id)
        )::BIGINT AS invitaciones_grupales
    FROM reforzamiento.tbsolicitudesrefuerzos sr
    JOIN reforzamiento.tbestadossolicitudesrefuerzos esr
        ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
    WHERE sr.idestudiante = v_student_id
      AND sr.idperiodo = v_period_id;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_dashboard_estudiante_ui(p_user_id integer, p_period_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 8bmcAQQX0cL7NUG4t2SjPKVycxcXEMXWObqYa8XXU8VeEcpxNzCI8ppaHgL5muV

