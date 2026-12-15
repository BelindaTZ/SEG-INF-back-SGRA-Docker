-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict woNpdgvMHjawthN8TwsMet8kB5XHGo5P43ZwSdTfgksdeX1xNSRTBBU4vHfz10N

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
-- Name: fn_teacher_owns_session(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_teacher_owns_session(p_user_id integer, p_scheduled_id integer) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_teacher_id INT;
    v_count INT;
BEGIN
    SELECT iddocente
    INTO v_teacher_id
    FROM academico.tbdocentes
    WHERE idusuario = p_user_id
      AND estado = TRUE
    LIMIT 1;

    IF v_teacher_id IS NULL THEN
        RETURN FALSE;
    END IF;

    SELECT COUNT(*)
    INTO v_count
    FROM reforzamiento.tbdetallesrefuerzosprogramadas d
    JOIN reforzamiento.tbsolicitudesrefuerzos sr
      ON d.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
    WHERE d.idrefuerzoprogramado = p_scheduled_id
      AND sr.iddocente = v_teacher_id;

    RETURN COALESCE(v_count, 0) > 0;
END;
$$;


ALTER FUNCTION reforzamiento.fn_teacher_owns_session(p_user_id integer, p_scheduled_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict woNpdgvMHjawthN8TwsMet8kB5XHGo5P43ZwSdTfgksdeX1xNSRTBBU4vHfz10N

