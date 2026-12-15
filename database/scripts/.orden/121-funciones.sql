-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict FN5EaovtU7INhJ5IlWlIPb8usMTs2j1bqZreAhUwyuigW3SvSaXESagDOaLzDKy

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
-- Name: fn_sl_teacher_session_history_count(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_session_history_count(p_user_id integer) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_total BIGINT;
BEGIN
    SELECT COUNT(DISTINCT rp.idrefuerzoprogramado)
    INTO v_total
    FROM reforzamiento.tbrefuerzosprogramados rp
    JOIN reforzamiento.tbestadosrefuerzosprogramados est ON rp.idestadorefuerzoprogramado = est.idestadorefuerzoprogramado
    JOIN reforzamiento.tbdetallesrefuerzosprogramadas d ON rp.idrefuerzoprogramado = d.idrefuerzoprogramado
    JOIN reforzamiento.tbsolicitudesrefuerzos sr ON d.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
    JOIN academico.tbdocentes doc ON sr.iddocente = doc.iddocente
    WHERE doc.idusuario = p_user_id
      AND LOWER(est.estadorefuerzoprogramado) = 'realizado';

    RETURN COALESCE(v_total, 0);
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_session_history_count(p_user_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict FN5EaovtU7INhJ5IlWlIPb8usMTs2j1bqZreAhUwyuigW3SvSaXESagDOaLzDKy

