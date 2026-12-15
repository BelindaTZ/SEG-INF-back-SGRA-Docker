-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict SVHGxSK5wfiqsGG79N6e8JLuakTbCAfKceFKz9QkSCKZq8geaaf1yeeoDhphEBC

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
-- Name: fn_normalizar_texto(text); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_normalizar_texto(p_texto text) RETURNS text
    LANGUAGE plpgsql IMMUTABLE
    AS $$
BEGIN
    RETURN lower(
        translate(
            trim(p_texto),
            'áàäâãÁÀÄÂÃéèëêÉÈËÊíìïîÍÌÏÎóòöôõÓÒÖÔÕúùüûÚÙÜÛñÑçÇ ',
            'aaaaaaaaaaaeeeeeeeeiiiiiiiioooooooooouuuuuuuunncc_'
        )
    );
END;
$$;


ALTER FUNCTION seguridad.fn_normalizar_texto(p_texto text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict SVHGxSK5wfiqsGG79N6e8JLuakTbCAfKceFKz9QkSCKZq8geaaf1yeeoDhphEBC

