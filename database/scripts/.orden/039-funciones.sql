-- funciones; esquema: general
--
-- PostgreSQL database dump
--

\restrict JZ165Av8f1sNjwDjsGIwTQZFjWY7QM9X75eizdHlsZt6CNYF7tlfJ3lCyfTh2ew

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
-- Name: fn_sl_configrespaldolocal(text); Type: FUNCTION; Schema: general; Owner: sgra_backup
--

CREATE FUNCTION general.fn_sl_configrespaldolocal(p_master_key text) RETURNS TABLE(idconfigrespaldolocal integer, ruta text, idusuario integer, fecha_configuracion timestamp without time zone)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        c.idconfigrespaldolocal,
        CASE
            WHEN c.ruta IS NOT NULL
            THEN public.pgp_sym_decrypt(c.ruta, p_master_key)
            ELSE NULL
        END AS ruta,
        c.idusuario,
        c.fecha_configuracion
    FROM general.tbconfigrespaldolocal c
    WHERE c.idconfigrespaldolocal = 1;
END;
$$;


ALTER FUNCTION general.fn_sl_configrespaldolocal(p_master_key text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict JZ165Av8f1sNjwDjsGIwTQZFjWY7QM9X75eizdHlsZt6CNYF7tlfJ3lCyfTh2ew

