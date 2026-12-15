-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 34Qwax4uOk8AyApfWUWY9uQ2vcdav32vsC5ieaOTUi5gl1trgQk2BVFtBJ4JMZO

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
-- Name: fn_sl_rolservidor_rolapp(); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_sl_rolservidor_rolapp() RETURNS TABLE(pidrol integer, prol character varying, pidgrol integer, pgrol character varying, pgdescripcion text, prelacion boolean)
    LANGUAGE plpgsql
    AS $$
begin
    return query
        select idrol, rol, idgrol, grol, descripcion, relacion
        from seguridad.vw_conexion_rol_grol
        where estadorolg = true;
end
$$;


ALTER FUNCTION seguridad.fn_sl_rolservidor_rolapp() OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 34Qwax4uOk8AyApfWUWY9uQ2vcdav32vsC5ieaOTUi5gl1trgQk2BVFtBJ4JMZO

