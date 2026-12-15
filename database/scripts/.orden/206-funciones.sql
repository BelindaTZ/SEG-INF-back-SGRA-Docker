-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict BVH97tOIfsgsHThSm5bYIK8TlZhOLBR6m1RXCYhcVZoTRgeG9lMsamiCyaT6pwk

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
-- Name: fn_sl_up_configuracioncorreo(integer); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_sl_up_configuracioncorreo(p_idconfiguracioncorreo integer) RETURNS TABLE(pidconfiguracioncorreo integer, pcorreoemisor text, paplicacionsontrasena text, pservidorsmtp character varying, ppuertosmtp integer, pssl boolean, pnombreremitente character varying, pestadop boolean)
    LANGUAGE plpgsql
    AS $$
begin
    return query
        select idconfiguracioncorreo,
               correoemisor,
               public.pgp_sym_decrypt(public.dearmor(contrasenaaplicacion), '0147852369')::text,
               servidorsmtp,
               puertosmtp,
               ssl,
               nombreremitente,
               estado
        from seguridad.tbconfiguracionescorreos
		where idconfiguracioncorreo = p_idconfiguracioncorreo;
end;
$$;


ALTER FUNCTION seguridad.fn_sl_up_configuracioncorreo(p_idconfiguracioncorreo integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict BVH97tOIfsgsHThSm5bYIK8TlZhOLBR6m1RXCYhcVZoTRgeG9lMsamiCyaT6pwk

