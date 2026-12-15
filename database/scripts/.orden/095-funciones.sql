-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict GNwpOCecHGtkvfuPOh9RCRE15S0RVqaz7loeCRoYf4i6frlFihB35EbisdZxOZs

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
-- Name: fn_sl_reporte_preview_docente(integer, timestamp without time zone, timestamp without time zone); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_preview_docente(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) RETURNS TABLE(docente text, sesiones bigint, estudiantes bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        TRIM(u.nombres || ' ' || u.apellidos)::TEXT        AS docente,
        COUNT(DISTINCT rp.idrefuerzoprogramado)::BIGINT    AS sesiones,
        COUNT(DISTINCT sr.idestudiante)::BIGINT            AS estudiantes
    FROM reforzamiento.tbsolicitudesrefuerzos sr
    JOIN academico.tbdocentes d
        ON d.iddocente = sr.iddocente
    JOIN general.tbusuarios u
        ON u.idusuario = d.idusuario
    JOIN reforzamiento.tbdetallesrefuerzosprogramadas drp
        ON drp.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
    JOIN reforzamiento.tbrefuerzosprogramados rp
        ON rp.idrefuerzoprogramado = drp.idrefuerzoprogramado
    WHERE (p_periodo_id IS NULL OR sr.idperiodo = p_periodo_id)
      AND (p_date_from IS NULL OR rp.fechaprogramadarefuerzo::timestamp >= p_date_from)
      AND (p_date_to   IS NULL OR rp.fechaprogramadarefuerzo::timestamp <= p_date_to)
    GROUP BY d.iddocente, u.nombres, u.apellidos
    ORDER BY docente;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_preview_docente(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict GNwpOCecHGtkvfuPOh9RCRE15S0RVqaz7loeCRoYf4i6frlFihB35EbisdZxOZs

