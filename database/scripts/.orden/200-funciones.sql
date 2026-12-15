-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict kuZe69mrICPncgxJZOBFlD4cZaszpMFDZGCfsguq9gFFNXUy8LoQTyCgPgODaM5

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
-- Name: fn_sl_privilegios_tablas_roles(text); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_sl_privilegios_tablas_roles(rol text) RETURNS TABLE(pesquema name, ptabla name, pesquematabla text, pnombre text, pdescripcion text, ppselect boolean, ppinsert boolean, ppupdate boolean, ppdelete boolean)
    LANGUAGE plpgsql
    AS $$
begin
    return query
        select esquema,
               tabla,
               esquematabla,
               nombre,
               descripcion,
               pselect,
               pinsert,
               pupdate,
               pdelete
        from seguridad.vw_vw_privilegios_tablas_roles
        where rolmostrar = rol
          and rolservidor = concat('role_', lower(rol));
end
$$;


ALTER FUNCTION seguridad.fn_sl_privilegios_tablas_roles(rol text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict kuZe69mrICPncgxJZOBFlD4cZaszpMFDZGCfsguq9gFFNXUy8LoQTyCgPgODaM5

