-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict SsubB3WTSU06iM1NbAU9ncmbVkhcBEBwjzxmsU0XuxUdO48EBgrqN9kdsnkf2cP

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
-- Name: fn_sl_teacher_availability(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_availability(p_userid integer, p_periodid integer) RETURNS TABLE(availability_id integer, day_of_week smallint, time_slot_id integer, start_time time without time zone, end_time time without time zone)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_docente_id INTEGER;
BEGIN
    SELECT iddocente INTO v_docente_id
    FROM academico.tbdocentes
    WHERE idusuario = p_userid AND estado = TRUE
    LIMIT 1;

    IF v_docente_id IS NULL THEN
        RETURN;
    END IF;

    RETURN QUERY
    SELECT
        d.iddisponibilidad,
        d.diasemana,
        d.idfranjahoraria,
        f.horainicio,
        f.horariofin
    FROM reforzamiento.tbdisponibilidaddocente d
    JOIN academico.tbfranjashorarias f ON f.idfranjahoraria = d.idfranjahoraria
    WHERE d.iddocente = v_docente_id
      AND d.idperiodo = p_periodid
      AND d.estado = TRUE
    ORDER BY d.diasemana, f.horainicio;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_availability(p_userid integer, p_periodid integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict SsubB3WTSU06iM1NbAU9ncmbVkhcBEBwjzxmsU0XuxUdO48EBgrqN9kdsnkf2cP

