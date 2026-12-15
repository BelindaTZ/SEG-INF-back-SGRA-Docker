-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict Is517Kyqkc2HPdzMYO0DBJMy29ygsp50oj9z5DIAJtYayQgUXFVVdaROC4aHUww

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
-- Name: fn_vltext_sesion(integer); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_vltext_sesion(p_idauditoriaacceso integer) RETURNS text
    LANGUAGE plpgsql
    AS $$
declare
    v_sesion text;
begin
    Select public.pgp_sym_decrypt(public.dearmor(sesion), '0147852369')::text
    into v_sesion
    from seguridad.tbauditoriaacceso
    where idauditoriaacceso = p_idauditoriaacceso and accion = 'Acceso';

    return v_sesion;
end;
$$;


ALTER FUNCTION seguridad.fn_vltext_sesion(p_idauditoriaacceso integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Is517Kyqkc2HPdzMYO0DBJMy29ygsp50oj9z5DIAJtYayQgUXFVVdaROC4aHUww

