-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict N62OZqGIRzZFzcV7PTgqfC08PS4kq8YN9rOg38QeeNUly3uMbedhXvKWvDWh4wC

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
-- Name: fn_sl_teacher_session_resources(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_session_resources(p_user_id integer, p_scheduled_id integer) RETURNS TABLE(resource_url text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF NOT reforzamiento.fn_teacher_owns_session(p_user_id, p_scheduled_id) THEN
        RAISE EXCEPTION 'Sesion no encontrada o no pertenece a este docente';
    END IF;

    RETURN QUERY
    SELECT r.urlarchivorefuerzoprogramado::TEXT
    FROM reforzamiento.tbrecursosrefuerzosprogramados r
    WHERE r.idrefuerzoprogramado = p_scheduled_id
      AND r.urlarchivorefuerzoprogramado NOT LIKE 'virtual_link:%'
      AND r.urlarchivorefuerzoprogramado NOT LIKE 'link:%'
    ORDER BY r.idrecursorefuerzoprogramado DESC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_session_resources(p_user_id integer, p_scheduled_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict N62OZqGIRzZFzcV7PTgqfC08PS4kq8YN9rOg38QeeNUly3uMbedhXvKWvDWh4wC

