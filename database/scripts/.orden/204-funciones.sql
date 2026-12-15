-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict J7iPCrkP83v7TQ1Vx7d59rIadpqPX95Bsro1KflmA99dIPQWHyQeD7TrGcah2Mx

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
-- Name: fn_sl_tablas_maestras(); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_sl_tablas_maestras() RETURNS TABLE(pesquematabla text, pnombre text, pdescripcion text)
    LANGUAGE plpgsql
    AS $$
begin
    return query
        select distinct esquematabla,
               nombre, descripcion
        from seguridad.vw_vw_privilegios_tablas_roles
		where tipo = 'maestra';
end
$$;


ALTER FUNCTION seguridad.fn_sl_tablas_maestras() OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict J7iPCrkP83v7TQ1Vx7d59rIadpqPX95Bsro1KflmA99dIPQWHyQeD7TrGcah2Mx

