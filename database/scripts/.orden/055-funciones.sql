-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict FHNdeTh8w8q6maveumXM2lhMpWFYYUV241TS9tyLFWSAmZRMMyiRwuf8sXdDsAp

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
-- Name: fn_in_participante_solicitud(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_in_participante_solicitud(p_request_id integer, p_student_id integer) RETURNS integer
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_id INTEGER;
BEGIN
    INSERT INTO reforzamiento.tbparticipantes (
        idsolicitudrefuerzo,
        idestudiante,
        participacion
    ) VALUES (
        p_request_id,
        p_student_id,
        false  -- invitado, pendiente de aceptar
    )
    RETURNING idparticipante INTO v_id;

    RETURN v_id;
END;
$$;


ALTER FUNCTION reforzamiento.fn_in_participante_solicitud(p_request_id integer, p_student_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict FHNdeTh8w8q6maveumXM2lhMpWFYYUV241TS9tyLFWSAmZRMMyiRwuf8sXdDsAp

