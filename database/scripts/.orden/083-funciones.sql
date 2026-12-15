-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict xwMAwzsP25BA6kJgRh2qbdigCccKT34JtLlX627ySlncaIzfG3YPgYXO4ptrf20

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
-- Name: fn_sl_ocupacion_horarios(text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_ocupacion_horarios(p_filtro_texto text) RETURNS TABLE(pidocupacion integer, pidareatrabajo integer, pareatrabajo character varying, pnumeroarea character, pdiasemana text, pfecha date, phorainicio time without time zone, phorafin time without time zone, pdocente text, pmateria text, ptiposesion character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
        SELECT 
            v.pidocupacion,
            v.pidareatrabajo,
            v.pareatrabajo,
            v.pnumeroarea,
            v.pdiasemana,
            v.pfecha,
            v.phorainicio,
            v.phorafin,
            v.pdocente,
            v.pmateria,
            v.ptiposesion
        FROM reforzamiento.vw_ocupacion_horarios v
        WHERE (v.pareatrabajo ILIKE COALESCE(CONCAT('%', p_filtro_texto, '%'), v.pareatrabajo)
           OR v.pdocente ILIKE COALESCE(CONCAT('%', p_filtro_texto, '%'), v.pdocente)
           OR v.pmateria ILIKE COALESCE(CONCAT('%', p_filtro_texto, '%'), v.pmateria))
        ORDER BY v.pfecha DESC, v.phorainicio ASC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_ocupacion_horarios(p_filtro_texto text) OWNER TO sgra_backup;

--
-- Name: fn_sl_periodo_activo(); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_periodo_activo() RETURNS TABLE(idperiodo integer, periodo character varying)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT p.idperiodo, p.periodo::VARCHAR
    FROM academico.tbperiodos p
    WHERE p.estado = true
      AND CURRENT_DATE BETWEEN p.fechainicio AND p.fechafin
    ORDER BY p.fechainicio DESC
    LIMIT 1;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_periodo_activo() OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict xwMAwzsP25BA6kJgRh2qbdigCccKT34JtLlX627ySlncaIzfG3YPgYXO4ptrf20

