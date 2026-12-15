-- procedimientos; esquema: general
--
-- PostgreSQL database dump
--

\restrict SB6jD2C8m273uXOp6xG8BIp1DcdcVpvKaN0cgFeyGFzks4Tn8OHhOFqxxp11BUi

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
-- Name: sp_bk_limpiar_schemas_bak(); Type: PROCEDURE; Schema: general; Owner: sgra_backup
--

CREATE PROCEDURE general.sp_bk_limpiar_schemas_bak()
    LANGUAGE plpgsql
    AS $$
DECLARE
    r RECORD;
BEGIN
    FOR r IN
        SELECT nspname
        FROM   pg_namespace
        WHERE  nspname LIKE '%_bak'
    LOOP
        EXECUTE 'DROP SCHEMA IF EXISTS ' || quote_ident(r.nspname) || ' CASCADE';
    END LOOP;
END;
$$;


ALTER PROCEDURE general.sp_bk_limpiar_schemas_bak() OWNER TO sgra_backup;

--
-- Name: sp_bk_renombrar_schemas(); Type: PROCEDURE; Schema: general; Owner: sgra_backup
--

CREATE PROCEDURE general.sp_bk_renombrar_schemas()
    LANGUAGE plpgsql
    AS $$
DECLARE
    r RECORD;
BEGIN
    FOR r IN
        SELECT nspname
        FROM   pg_namespace
        WHERE  nspname NOT LIKE 'pg_%'
          AND  nspname NOT IN ('information_schema', 'public')
          AND  nspname NOT LIKE '%_bak'
    LOOP
        EXECUTE 'ALTER SCHEMA ' || quote_ident(r.nspname)
             || ' RENAME TO '   || quote_ident(r.nspname || '_bak');
    END LOOP;
END;
$$;


ALTER PROCEDURE general.sp_bk_renombrar_schemas() OWNER TO sgra_backup;

--
-- Name: sp_bk_rollback_schemas(); Type: PROCEDURE; Schema: general; Owner: sgra_backup
--

CREATE PROCEDURE general.sp_bk_rollback_schemas()
    LANGUAGE plpgsql
    AS $$
DECLARE
    r RECORD;
BEGIN
    -- Elimina schemas parciales del restore fallido
    FOR r IN
        SELECT nspname
        FROM   pg_namespace
        WHERE  nspname NOT LIKE 'pg_%'
          AND  nspname NOT IN ('information_schema', 'public')
          AND  nspname NOT LIKE '%_bak'
    LOOP
        EXECUTE 'DROP SCHEMA IF EXISTS ' || quote_ident(r.nspname) || ' CASCADE';
    END LOOP;

    -- Renombra _bak de vuelta a los nombres originales
    FOR r IN
        SELECT nspname
        FROM   pg_namespace
        WHERE  nspname LIKE '%_bak'
    LOOP
        EXECUTE 'ALTER SCHEMA ' || quote_ident(r.nspname)
             || ' RENAME TO '   || quote_ident(replace(r.nspname, '_bak', ''));
    END LOOP;
END;
$$;


ALTER PROCEDURE general.sp_bk_rollback_schemas() OWNER TO sgra_backup;

--
-- Name: sp_sv_configrespaldolocal(text, integer, text); Type: PROCEDURE; Schema: general; Owner: sgra_backup
--

CREATE PROCEDURE general.sp_sv_configrespaldolocal(IN p_ruta text, IN p_idusuario integer, IN p_master_key text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM general.tbconfigrespaldolocal WHERE idconfigrespaldolocal = 1) THEN
        UPDATE general.tbconfigrespaldolocal
        SET    ruta                = public.pgp_sym_encrypt(p_ruta, p_master_key),
               idusuario           = p_idusuario,
               fecha_configuracion = NOW()
        WHERE  idconfigrespaldolocal = 1;
    ELSE
        INSERT INTO general.tbconfigrespaldolocal
               (idconfigrespaldolocal, ruta, idusuario, fecha_configuracion)
        VALUES (1, public.pgp_sym_encrypt(p_ruta, p_master_key), p_idusuario, NOW());
    END IF;
END;
$$;


ALTER PROCEDURE general.sp_sv_configrespaldolocal(IN p_ruta text, IN p_idusuario integer, IN p_master_key text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict SB6jD2C8m273uXOp6xG8BIp1DcdcVpvKaN0cgFeyGFzks4Tn8OHhOFqxxp11BUi

