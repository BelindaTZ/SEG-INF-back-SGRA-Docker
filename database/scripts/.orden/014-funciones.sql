-- funciones; esquema: academico
--
-- PostgreSQL database dump
--

\restrict Uhk2YadKw8LU0gKLWwGvU8JeSCS9yz4icMdK0abRY5IKgeEqyaGCvolMQrTl5Bt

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
-- Name: fn_get_validation_context_class_schedules(); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_get_validation_context_class_schedules() RETURNS json
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN JSON_BUILD_OBJECT(
        'cedulasDocentes', (
            SELECT COALESCE(JSON_AGG(u.identificador), '[]'::JSON)
            FROM academico.tbdocentes d
            JOIN general.tbusuarios u ON u.idusuario = d.idusuario
            WHERE d.estado = true
        ),
        'asignaturas', (
            SELECT COALESCE(JSON_AGG(DISTINCT asignatura ORDER BY asignatura), '[]'::JSON)
            FROM academico.tbasignaturas
            WHERE estado = true
        ),
        'paralelos', (
            SELECT COALESCE(JSON_AGG(DISTINCT TRIM(paralelo) ORDER BY TRIM(paralelo)), '[]'::JSON)
            FROM academico.tbparalelos
            WHERE estado = true
        ),
        'periodosActivos', (
            SELECT COALESCE(JSON_AGG(periodo), '[]'::JSON)
            FROM academico.tbperiodos
            WHERE estado = true
        )
    );
END;
$$;


ALTER FUNCTION academico.fn_get_validation_context_class_schedules() OWNER TO sgra_backup;

--
-- Name: fn_get_validation_context_registrations(); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_get_validation_context_registrations() RETURNS json
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN JSON_BUILD_OBJECT(
        'paralelos', (
            SELECT COALESCE(JSON_AGG(DISTINCT TRIM(paralelo) ORDER BY TRIM(paralelo)), '[]'::JSON)
            FROM academico.tbparalelos
            WHERE estado = true
        )
    );
END;
$$;


ALTER FUNCTION academico.fn_get_validation_context_registrations() OWNER TO sgra_backup;

--
-- Name: fn_get_validation_context_teachers(); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_get_validation_context_teachers() RETURNS json
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN JSON_BUILD_OBJECT(
        'carreras', (
            SELECT COALESCE(JSON_AGG(nombrecarrera ORDER BY nombrecarrera), '[]'::JSON)
            FROM academico.tbcarreras
            WHERE estado = true
        ),
        'materias', (
            SELECT COALESCE(JSON_AGG(DISTINCT asignatura ORDER BY asignatura), '[]'::JSON)
            FROM academico.tbasignaturas
            WHERE estado = true
        )
    );
END;
$$;


ALTER FUNCTION academico.fn_get_validation_context_teachers() OWNER TO sgra_backup;

--
-- Name: fn_sl_id_periodo_activo(); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_sl_id_periodo_activo() RETURNS integer
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    RETURN COALESCE(
        (SELECT idperiodo 
         FROM academico.tbperiodos 
         WHERE estado = true 
         ORDER BY idperiodo DESC 
         LIMIT 1),
        (SELECT MAX(idperiodo) FROM academico.tbperiodos)
    );
END;
$$;


ALTER FUNCTION academico.fn_sl_id_periodo_activo() OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Uhk2YadKw8LU0gKLWwGvU8JeSCS9yz4icMdK0abRY5IKgeEqyaGCvolMQrTl5Bt

