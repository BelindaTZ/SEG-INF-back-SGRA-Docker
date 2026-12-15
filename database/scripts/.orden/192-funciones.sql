-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 7rU673ZZRkUtg9Hb5Sj8z5hz6gjTY2ZZHrwiQ83Aaw2NmU01PO0b0QOXk3vkFvZ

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
-- Name: fn_sl_gconfiguracioncorreo(text, boolean); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_sl_gconfiguracioncorreo(p_filtro_texto text, p_estado boolean) RETURNS TABLE(pidconfiguracioncorreo integer, pfechahoracreacion timestamp without time zone, pservidorsmtp character varying, ppuertosmtp integer, pssl boolean, pnombreremitente character varying, pcorreoemisor text, pestadop text)
    LANGUAGE plpgsql
    AS $$
begin
return query
select idconfiguracioncorreo,
       fechahoracreacion,
       servidorsmtp,
	   puertosmtp,
       ssl,
       nombreremitente,
       correoemisor,
       case when estado = true then 'Activo' else 'Inactivo' end estadop
from seguridad.tbconfiguracionescorreos
where (correoemisor ilike coalesce(concat('%', p_filtro_texto, '%'), correoemisor))
  and (p_estado is null or estado = p_estado);
end;
$$;


ALTER FUNCTION seguridad.fn_sl_gconfiguracioncorreo(p_filtro_texto text, p_estado boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 7rU673ZZRkUtg9Hb5Sj8z5hz6gjTY2ZZHrwiQ83Aaw2NmU01PO0b0QOXk3vkFvZ

