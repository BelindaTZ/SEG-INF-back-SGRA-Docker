-- funciones; esquema: academico
--
-- PostgreSQL database dump
--

\restrict ntqPNObFz2eg4tM8caZ7bne4FieAfGDLnhK9IhFPHvjeTYXvP6IhkfaWXRyuWFw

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
-- Name: fn_vlinteger_id_paralelo(character varying); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_vlinteger_id_paralelo(p_nombre_paralelo character varying) RETURNS integer
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idparalelo integer;
BEGIN
    -- Buscamos el ID (ej: Paralelo 'A' -> ID 1)
    SELECT idparalelo INTO v_idparalelo
    FROM academico.tbparalelos
    WHERE trim(upper(paralelo)) = trim(upper(p_nombre_paralelo))
      AND estado = true
    LIMIT 1;
    
    RETURN v_idparalelo; -- Retorna NULL si no existe (Error de formato en Excel)
END;
$$;


ALTER FUNCTION academico.fn_vlinteger_id_paralelo(p_nombre_paralelo character varying) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict ntqPNObFz2eg4tM8caZ7bne4FieAfGDLnhK9IhFPHvjeTYXvP6IhkfaWXRyuWFw

