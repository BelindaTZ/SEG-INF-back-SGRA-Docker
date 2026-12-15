-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict SckespXK6w2R9w9UN92E1O0cg8wv0PVx72A6TzI0NqoSBZ9BxLblg8PRnPEXQ8E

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
-- Name: fn_sl_teacher_session_history_detail_performed(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_performed(p_scheduled_id integer) RETURNS TABLE(observacion text, duracion time without time zone)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT rr.observacion, rr.duracion
    FROM reforzamiento.tbrefuerzosrealizados rr
    WHERE rr.idrefuerzoprogramado = p_scheduled_id
    ORDER BY rr.idrefuerzorealizado DESC
    LIMIT 1;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_performed(p_scheduled_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict SckespXK6w2R9w9UN92E1O0cg8wv0PVx72A6TzI0NqoSBZ9BxLblg8PRnPEXQ8E

