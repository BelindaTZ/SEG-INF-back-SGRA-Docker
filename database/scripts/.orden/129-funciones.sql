-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict ZzeZ6qFpEt9um5Tjos6CGgcVSvdYZaMYiPKSO9C12pC6m4mXH5zSFvEWWot5Hzd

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
-- Name: fn_sl_teacher_session_history_detail_resources(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_resources(p_scheduled_id integer) RETURNS TABLE(resource_url text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT r.urlarchivorefuerzoprogramado
    FROM reforzamiento.tbrecursosrefuerzosprogramados r
    WHERE r.idrefuerzoprogramado = p_scheduled_id
      AND r.urlarchivorefuerzoprogramado NOT LIKE 'virtual_link:%'
      AND r.urlarchivorefuerzoprogramado NOT LIKE 'link:%';
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_teacher_session_history_detail_resources(p_scheduled_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict ZzeZ6qFpEt9um5Tjos6CGgcVSvdYZaMYiPKSO9C12pC6m4mXH5zSFvEWWot5Hzd

