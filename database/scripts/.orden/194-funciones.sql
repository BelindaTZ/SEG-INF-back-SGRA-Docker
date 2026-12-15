-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict e4BNJwWBCYVbYI9QiQ2QryNGk67J8xhOsTiNchaUv7sWGEqLlPc41HmYUbRktJK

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
-- Name: fn_sl_groles(text, boolean); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_sl_groles(p_filtro_texto text, p_estado boolean) RETURNS TABLE(idg integer, nombreg character varying, descripciong text, estadog text, permisosg bigint, fechacreaciong date)
    LANGUAGE plpgsql
    AS $$
begin
    return query
        select idgrol id, nombre, descripcion, case when estado = true then 'Activo' else 'Inactivo' end estadop, permisos, fechahoracreacion
        from seguridad.vw_groles
        where (nombre ilike coalesce(concat('%', p_filtro_texto, '%'), nombre)
           or descripcion ilike coalesce(concat('%', p_filtro_texto, '%'), descripcion))
            and (p_estado is null or estado = p_estado)
			order by nombre asc;
end;
$$;


ALTER FUNCTION seguridad.fn_sl_groles(p_filtro_texto text, p_estado boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict e4BNJwWBCYVbYI9QiQ2QryNGk67J8xhOsTiNchaUv7sWGEqLlPc41HmYUbRktJK

