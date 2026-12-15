-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 7Wzel8kuvSvRnO7aGKRFh8yJ02oMLtkOy5MRqaJ14ch6sVyyPp0tzz7J5zkTS4C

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
-- Name: fn_sl_logoinstitucion(); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_sl_logoinstitucion() RETURNS TABLE(iidinstitucion integer, inombreinstitucion text, iestado boolean, iurllogo text)
    LANGUAGE plpgsql
    AS $$
begin
    return query
        select I.idinstitucion, I.nombreinstitucion, I.estado, public.pgp_sym_decrypt(public.dearmor(LI.urllogo), '0147852369')::text url
        from general.tbinstituciones I
                 left join seguridad.tblogoinstituciones LI on I.idinstitucion = LI.idinstitucion;
end;
$$;


ALTER FUNCTION seguridad.fn_sl_logoinstitucion() OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 7Wzel8kuvSvRnO7aGKRFh8yJ02oMLtkOy5MRqaJ14ch6sVyyPp0tzz7J5zkTS4C

