-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict eNcHHWc2VVG9PXu7nKayPjJXa9zmgNIP8jggG1BF5RhikMntb8BmdlV6yo7bk8D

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
-- Name: fn_tx_teacher_reschedule_request(integer, integer, date, integer, integer, time without time zone, text); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT *
    FROM reforzamiento.fn_tx_teacher_reschedule_request(
        p_user_id,
        p_request_id,
        p_scheduled_date,
        p_time_slot_id,
        p_modality_id,
        p_estimated_duration,
        p_reason,
        NULL
    );
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_reschedule_request(p_user_id integer, p_request_id integer, p_scheduled_date date, p_time_slot_id integer, p_modality_id integer, p_estimated_duration time without time zone, p_reason text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict eNcHHWc2VVG9PXu7nKayPjJXa9zmgNIP8jggG1BF5RhikMntb8BmdlV6yo7bk8D

