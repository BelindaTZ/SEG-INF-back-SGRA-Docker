-- funciones; esquema: academico
--
-- PostgreSQL database dump
--

\restrict Bx4E2I8PUJv3ByyN4FfBbvj15E7g2qv4KCDM1bQMtpReXcrYccL2jedQM6veabe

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
-- Name: fn_sl_ids_academicos(character varying, character varying, character varying); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_sl_ids_academicos(p_nombre_carrera character varying, p_nombre_modalidad character varying, p_nombre_periodo character varying) RETURNS TABLE(id_carrera_encontrado integer, id_modalidad_encontrado integer, id_periodo_encontrado integer, es_periodo_vigente boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idcarrera integer;
    v_idmodalidad integer;
    v_idperiodo integer;
    v_vigente boolean;
BEGIN
    -- 1. Buscar Carrera (Coincidencia exacta de caracteres y tildes, ignorando mayúsculas/minúsculas)
    SELECT idcarrera INTO v_idcarrera 
    FROM academico.tbcarreras 
    WHERE lower(nombrecarrera) = lower(p_nombre_carrera) 
    LIMIT 1;
    
    -- 2. Buscar Modalidad
    SELECT idmodalidad INTO v_idmodalidad 
    FROM academico.tbmodalidades 
    WHERE lower(modalidad) = lower(p_nombre_modalidad)
    LIMIT 1;
    
    -- 3. Buscar Periodo y validar vigencia (Búsqueda exacta)
    SELECT idperiodo, estado INTO v_idperiodo, v_vigente
    FROM academico.tbperiodos 
    WHERE periodo = p_nombre_periodo
    LIMIT 1;

    RETURN QUERY SELECT v_idcarrera, v_idmodalidad, v_idperiodo, COALESCE(v_vigente, false);
END;
$$;


ALTER FUNCTION academico.fn_sl_ids_academicos(p_nombre_carrera character varying, p_nombre_modalidad character varying, p_nombre_periodo character varying) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Bx4E2I8PUJv3ByyN4FfBbvj15E7g2qv4KCDM1bQMtpReXcrYccL2jedQM6veabe

