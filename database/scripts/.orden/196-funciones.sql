-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict H8SHpahZ7N34NrI0wyEfEFiLpbdCKMuaosRUd5epBa22olXTYiSWcx2mp9St30I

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
-- Name: fn_sl_gusuarios(text, date, boolean); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_sl_gusuarios(p_filtro_usuario text, p_fecha date, p_estado boolean) RETURNS TABLE(idgu integer, usuariogu text, rolesasignadosgu bigint, fechacreaciongu date, estadogu text)
    LANGUAGE plpgsql
    AS $$
begin
    return query
        select idgusuario, usuario, count(idgrol) rolesasignados, fechahoracreacion, estadousuario
		from seguridad.vw_gusuariosgroles
		where usuario ilike concat('%',coalesce(p_filtro_usuario,usuario),'%') and fechahoracreacion = coalesce(p_fecha,fechahoracreacion) and 
		(p_estado is null or lower(estadousuario) = case when p_estado = true then 'activo' else 'inactivo' end)
		group by idgusuario, usuario, fechahoracreacion, estadousuario
		order by fechahoracreacion desc;
end;
$$;


ALTER FUNCTION seguridad.fn_sl_gusuarios(p_filtro_usuario text, p_fecha date, p_estado boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict H8SHpahZ7N34NrI0wyEfEFiLpbdCKMuaosRUd5epBa22olXTYiSWcx2mp9St30I

