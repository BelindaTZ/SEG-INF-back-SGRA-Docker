-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict LsKEujWLItlGGxF2WgstsQLDt2fqZIe9X0M3g5Uy5RgDURAgHy7UDDF5EFEiUbl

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
-- Name: fn_get_config_correo_activa(text); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_get_config_correo_activa(p_master_key text) RETURNS TABLE(servidorsmtp text, puertosmtp integer, ssl boolean, correoemisor text, contrasenaaplicacion text, nombreremitente text)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        c.servidorsmtp::text,
        c.puertosmtp,
        c.ssl,
        c.correoemisor::text,
        pgp_sym_decrypt(dearmor(c.contrasenaaplicacion), p_master_key)::text,
        c.nombreremitente::text
    FROM seguridad.tbconfiguracionescorreos c
    WHERE c.estado = true
    LIMIT 1;
END;
$$;


ALTER FUNCTION seguridad.fn_get_config_correo_activa(p_master_key text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict LsKEujWLItlGGxF2WgstsQLDt2fqZIe9X0M3g5Uy5RgDURAgHy7UDDF5EFEiUbl

