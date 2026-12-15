-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict cZ1OQ09aeOfhsP3DZNpcTIS9zMderD1ungNqveMYbwJH1fr2zwHlLoCME6qwNa6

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
-- Name: fn_sl_up_gusuariosroles(integer); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_sl_up_gusuariosroles(p_iduserg integer) RETURNS TABLE("idgu " integer, "usuariogu " text, contrasena text, rolesasignadosgu text, "estadogu " text)
    LANGUAGE plpgsql
    AS $$
begin
    return query
        select VGU.idgusuario,
               VGU.usuario::text,
               public.pgp_sym_decrypt(public.dearmor(gu.contrasena::text), '0147852369'::text)::text as contrasena,
               string_agg(VGU.idgrol::text, ','),
               VGU.estadousuario::text
        from seguridad.vw_gusuariosgroles VGU
                 inner join seguridad.tbgestionusuarios GU on VGU.idgusuario = GU.idgusuario
        where VGU.idgusuario = p_iduserg
        group by VGU.idgusuario, VGU.usuario, GU.contrasena, VGU.estadousuario;
end;
$$;


ALTER FUNCTION seguridad.fn_sl_up_gusuariosroles(p_iduserg integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict cZ1OQ09aeOfhsP3DZNpcTIS9zMderD1ungNqveMYbwJH1fr2zwHlLoCME6qwNa6

